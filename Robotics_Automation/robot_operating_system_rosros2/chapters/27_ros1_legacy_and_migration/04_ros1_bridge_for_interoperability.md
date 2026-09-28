## ros1_bridge for Interoperability

### Overview

`ros1_bridge` is a package that enables bidirectional communication between ROS 1 and ROS 2 systems running simultaneously, translating messages, services, and (with limitations) actions across the fundamentally different underlying architectures — ROS 1's master-mediated TCPROS and ROS 2's DDS-based middleware. It is a migration-enabling tool rather than a permanent architecture: its intended use is bridging during an incremental transition, allowing legacy ROS 1 nodes and new ROS 2 nodes to interoperate while a system is progressively ported.

### Why a Bridge Is Necessary

ROS 1 and ROS 2 nodes cannot communicate directly — there is no shared wire protocol between TCPROS/UDPROS and DDS, and no shared discovery mechanism between `roscore`'s XML-RPC registry and DDS's decentralized discovery. `ros1_bridge` runs as a standalone process with one foot in each world: it participates as a ROS 1 node (registering with `roscore`) and simultaneously as a ROS 2 node (participating in DDS discovery), translating matched message types between the two systems.

```mermaid
flowchart LR
    subgraph ROS1_SIDE["ROS 1 System"]
        A[roscore] 
        B[ROS 1 Node] -->|TCPROS| A
    end
    subgraph BRIDGE["ros1_bridge process"]
        C[ROS 1 Interface] --> D[Message Translation]
        D --> E[ROS 2 Interface]
    end
    subgraph ROS2_SIDE["ROS 2 System"]
        F[ROS 2 Node] -->|DDS| G[DDS Domain]
    end
    B -.->|register| C
    C <-->|bridged topic| E
    E <-->|DDS discovery| F
```

### Prerequisites

`ros1_bridge` requires **both** a ROS 1 and a ROS 2 installation present and sourced on the same host (or reachable network configuration), since the bridge process itself links against both client libraries simultaneously:

```bash
source /opt/ros/noetic/setup.bash
source /opt/ros/humble/setup.bash
```

[Unverified: exact supported ROS 1/ROS 2 distribution combinations change over time as ROS 1 (Noetic) reaches and passes its end-of-life support window; consult the `ros1_bridge` repository's current compatibility notes for the specific distribution pairing intended before relying on a given combination.]

### Dynamic Bridging

By default, `ros1_bridge` operates in dynamic mode: it inspects currently active ROS 1 and ROS 2 topics at runtime and automatically bridges any topic pair whose message types have a known translation mapping, without requiring explicit configuration for each topic:

```bash
ros2 run ros1_bridge dynamic_bridge
```

This mode is convenient for straightforward setups but bridges every matching topic indiscriminately, which can be wasteful or unintended in systems with many topics that don't actually need cross-version visibility.

To restrict dynamic bridging to only topics with active publishers/subscribers on both sides (rather than bridging speculatively):

```bash
ros2 run ros1_bridge dynamic_bridge --bridge-all-topics
```

### Static/Explicit Bridging via YAML Configuration

For production or more controlled setups, a YAML configuration file explicitly lists which topics, services, and their types should be bridged, avoiding the overhead and unpredictability of bridging every possible match:

```yaml
topics:
  - topic: /sensor_data
    type: std_msgs/msg/Float32
    queue_size: 10

  - topic: /robot/cmd_vel
    type: geometry_msgs/msg/Twist
    queue_size: 1

services_1_to_2:
  - service: /trigger_calibration
    type: std_srvs/srv/Trigger
```

```bash
ros2 run ros1_bridge parameter_bridge __params:=bridge_config.yaml
```

This explicit approach is generally preferred for production interop scenarios, since it makes the bridged surface auditable and avoids inadvertently exposing internal topics across the version boundary.

### Message Type Compatibility

`ros1_bridge` relies on a build-time mapping between equivalent ROS 1 and ROS 2 message definitions — this mapping must be generated for any message package used across the bridge, including custom (non-standard) message types:

- **Standard message packages** (`std_msgs`, `geometry_msgs`, `sensor_msgs`, and similar commonly-used interface packages) generally have pre-established bridging support since both ROS 1 and ROS 2 releases maintain structurally compatible definitions for them.
- **Custom message packages** require the bridge to be built with both the ROS 1 and ROS 2 versions of the custom message package available, so it can generate the corresponding C++ translation code at build time — this is not automatic for arbitrary user-defined types without an explicit build step incorporating both definitions.

```mermaid
flowchart TD
    A[Custom .msg Definition] --> B[Build ROS 1 Version<br/>catkin]
    A --> C[Build ROS 2 Version<br/>ament_cmake]
    B --> D[ros1_bridge Build<br/>Detects Matching Types]
    C --> D
    D --> E[Generated Translation Code]
    E --> F[Bridge Can Translate<br/>This Message Type]
```

### Building the Bridge for Custom Messages

Building `ros1_bridge` from source with custom message support requires both workspaces sourced simultaneously during the bridge's own build process:

```bash
source /opt/ros/noetic/setup.bash
source ~/catkin_ws/devel/setup.bash   # custom ROS 1 messages
source /opt/ros/humble/setup.bash
source ~/ros2_ws/install/setup.bash   # custom ROS 2 messages

colcon build --packages-select ros1_bridge --cmake-force-configure
```

The `--cmake-force-configure` flag ensures CMake re-scans for newly available message packages rather than using a cached configuration from a previous build that may not have detected the custom types.

### Service Bridging Directions

Services can be bridged in either direction, specified explicitly in the YAML configuration since (unlike topics) a service has a clear directional client/server relationship:

- **`services_1_to_2`**: A ROS 1 service server is exposed as a callable ROS 2 service to ROS 2 clients.
- **`services_2_to_1`**: A ROS 2 service server is exposed as a callable ROS 1 service to ROS 1 clients.

### Limitations

- **Actions are not natively bridged**: Since ROS 1 actions (`actionlib`) are implemented as a composition of topics rather than a first-class primitive, and ROS 2 actions are a distinct native primitive, `ros1_bridge` does not provide seamless action bridging out of the box; action interoperability typically requires bridging the underlying topics `actionlib` uses, with careful manual configuration, or avoiding action bridging in favor of migrating the action-based component entirely.
- **Performance overhead**: Every bridged message undergoes a translation/copy step, adding latency compared to native same-version communication; this overhead is more consequential for high-frequency or large-payload topics (e.g., raw camera or point cloud streams).
- **QoS translation is approximate**: Since ROS 1 has no rich QoS concept, bridged ROS 2 topics typically receive a default/generic QoS profile rather than a precisely translated equivalent of whatever QoS the ROS 2 side was designed around, which can produce subtly different behavior (e.g., message loss patterns) compared to a native ROS 2 subscriber.
- **Dynamic discovery latency**: In dynamic bridging mode, there is a delay between a new topic appearing and the bridge detecting and establishing the bridged connection, which may not suit latency-sensitive bring-up sequences.

### Typical Migration Usage Pattern

```mermaid
flowchart TD
    A[Start: All ROS 1 Nodes] --> B[Introduce ros1_bridge]
    B --> C[Port Node 1 to ROS 2<br/>Bridge Handles Interop]
    C --> D[Port Node 2 to ROS 2<br/>Bridge Handles Interop]
    D --> E[Continue Incrementally]
    E --> F[All Nodes Ported to ROS 2]
    F --> G[Remove ros1_bridge]
```

A common migration strategy ports nodes one at a time, relying on `ros1_bridge` to maintain communication between not-yet-ported ROS 1 nodes and already-ported ROS 2 nodes throughout the transition, rather than requiring an all-at-once cutover.

### Common Pitfalls

- Assuming all custom message types are automatically bridgeable without an explicit dual-workspace build step incorporating both ROS 1 and ROS 2 versions of the message definitions.
- Leaving dynamic bridging enabled in a production interop deployment, bridging unintended topics and adding unnecessary translation overhead across the entire topic surface rather than a curated subset.
- Expecting seamless, zero-configuration action bridging, given `ros1_bridge`'s lack of native action support.
- Treating the bridge as a permanent architectural component rather than a transitional migration tool, leading to unnecessary long-term translation overhead and dual-installation maintenance burden after migration could otherwise have been completed.
- Not accounting for translation-induced latency when bridging high-frequency sensor topics, which can materially affect real-time-sensitive downstream consumers.

**Related Topics**

- ROS1 Architecture and roscore
- ROS1 to ROS2 Migration Strategies
- ROS1 Communication Patterns
- Message and Service Interface Definition
- QoS Policies in ROS 2
- Incremental Migration Planning for Large ROS Systems
- ROS1 catkin Build System
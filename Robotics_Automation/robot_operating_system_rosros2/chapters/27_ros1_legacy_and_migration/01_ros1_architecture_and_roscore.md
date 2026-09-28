## ROS1 Architecture and roscore

### Overview

ROS 1 (the original Robot Operating System, versus ROS 2) uses a centralized master/node architecture fundamentally different from ROS 2's decentralized DDS-based design. Understanding this architecture is a prerequisite for migration work, since many of the design decisions in ROS 2 — decentralization, QoS, DDS discovery — are direct responses to ROS 1 architectural limitations. This item covers ROS 1's `roscore` master process, its topic/service registration model, and the resulting single-point-of-failure characteristics that motivated ROS 2's redesign.

### The roscore Process

`roscore` is a bundled launcher that starts three cooperating processes required for any ROS 1 system to function:

- **ROS Master (`rosmaster`)**: An XML-RPC server acting as a name registration and lookup service — nodes register their published topics, subscribed topics, and offered services with the master, and query it to discover peers.
- **Parameter Server**: A centralized key-value store (also accessed via XML-RPC) holding shared configuration data accessible to any node by name.
- **`rosout` node**: The default logging aggregation node, subscribing to the `/rosout` topic that all ROS 1 nodes publish log messages to.

```bash
roscore
# Starts master on default port 11311
# ROS_MASTER_URI=http://localhost:11311
```

Every node in a ROS 1 system must know the master's URI (via the `ROS_MASTER_URI` environment variable) to register itself and discover peers; without a running, reachable `roscore`, no node can start or communicate.

### Master/Node Communication Model

```mermaid
flowchart TD
    A[roscore / ROS Master<br/>XML-RPC Registry] 
    B[Publisher Node] -->|1. Register topic| A
    C[Subscriber Node] -->|2. Query for publishers| A
    A -->|3. Return publisher address| C
    C -->|4. Direct TCPROS/UDPROS connection| B
```

The master itself does not relay any actual message data — it functions purely as a registry and matchmaker:

1. A publisher node registers its advertised topic (name, type) with the master via XML-RPC.
2. A subscriber node queries the master for publishers of a topic it wants.
3. The master returns the publisher's network address.
4. The subscriber connects **directly** to the publisher over TCPROS (or UDPROS) for actual message transport — the master is not in this data path.

This means the master is a discovery/registration bottleneck and single point of failure (if `roscore` dies, no new connections can be established, though already-connected publisher/subscriber pairs continue exchanging messages directly), but it is not a data-plane bottleneck for already-established connections.

### Topics, Services, and the Parameter Server

- **Topics**: Asynchronous, many-to-many publish/subscribe communication, registered and resolved through the master exactly as described above — architecturally similar in concept to ROS 2 topics, but without DDS's decentralized discovery or configurable QoS.
- **Services**: Synchronous request/response communication; the master facilitates service lookup (mapping a service name to the providing node's address) but, like topics, the actual call is made directly between client and server.
- **Parameter Server**: A flat or namespaced key-value store, queried and set via `rosparam` or programmatically via `rospy`/`roscpp` parameter APIs. Unlike ROS 2's per-node parameter model, ROS 1 parameters live centrally on the master and can be read/written by any node, with no built-in access control distinguishing which node "owns" a given parameter.

```bash
rosparam set /robot/max_velocity 1.5
rosparam get /robot/max_velocity
rosnode list
rostopic list
rosservice list
```

### TCPROS and UDPROS Transport

- **TCPROS**: The default transport for both topics and services — a persistent TCP connection per publisher/subscriber pair, providing reliable, ordered delivery but with connection setup overhead per pair (unlike DDS's more flexible transport and QoS negotiation).
- **UDPROS**: An alternative transport for topics prioritizing lower latency over reliability, less commonly used than TCPROS in practice, roughly analogous in purpose to `BEST_EFFORT` QoS in ROS 2 but implemented as a distinct transport rather than a QoS policy on a unified transport layer.

### Namespaces and Remapping

ROS 1 uses a filesystem-like namespace convention for node, topic, and parameter names (`/robot1/camera/image_raw`), with remapping arguments allowing a node's default names to be redirected at launch time without modifying source code:

```bash
rosrun my_package my_node camera:=front_camera
```

This concept carries over directly into ROS 2's namespace and remapping model, making it one of the more portable architectural elements during migration.

### Key Architectural Contrasts with ROS 2

| Aspect | ROS 1 | ROS 2 |
| --- | --- | --- |
| Discovery | Centralized master (`roscore`) | Decentralized DDS discovery (typically multicast-based) |
| Single point of failure | Yes — no new connections without master | No — no central discovery process required by default |
| Transport | TCPROS/UDPROS | DDS-vendor transport (typically UDP-based with reliability layered on top) |
| QoS | Minimal (reliable topics vs. UDPROS) | Rich, configurable QoS policies per publisher/subscriber |
| Real-time support | Not designed for real-time constraints | Designed with real-time and embedded use cases in mind |
| Security | No built-in security model | SROS 2 provides DDS-Security-based authentication/encryption |
| Multi-robot networking | Requires careful, often fragile, multi-master workarounds | Native support via DDS domains and discovery configuration |

### Launch System (roslaunch)

ROS 1's `roslaunch` starts `roscore` automatically if one is not already running, along with a set of nodes defined in an XML launch file:

```xml
<launch>
    <node pkg="my_package" type="my_node" name="my_node_instance" output="screen">
        <param name="rate" value="10"/>
        <remap from="input" to="/sensor/data"/>
    </node>
</launch>
```

This XML-based launch format is architecturally distinct from ROS 2's Python-based `launch` system (though ROS 2 also supports XML and YAML launch formats for closer migration compatibility), and translating launch files is a common, non-trivial part of ROS 1 to ROS 2 migration work.

### Why This Matters for Migration

Understanding `roscore`'s centralized registry role clarifies several migration realities:

- There is no ROS 2 equivalent to `roscore` to start — DDS discovery happens automatically per-node without a separate master process, which is a conceptual (not just syntactic) change for anyone porting launch infrastructure.
- Multi-master ROS 1 setups (used to work around the single-master limitation for multi-robot systems) generally have no direct ROS 2 equivalent need, since DDS domains and discovery natively support multi-robot scenarios without the workarounds ROS 1 required.
- Centralized Parameter Server usage patterns (arbitrary nodes reading/writing shared global parameters) do not map cleanly onto ROS 2's per-node parameter ownership model and often require redesign rather than direct translation.

### Common Pitfalls (Historical/Migration Context)

- Forgetting to start `roscore` before launching nodes manually (outside `roslaunch`, which handles this automatically) — a frequent ROS 1 beginner error with no ROS 2 equivalent.
- Relying on the centralized Parameter Server for dynamic runtime configuration shared across many nodes, a pattern that needs explicit redesign (e.g., via ROS 2 parameter services or a dedicated configuration node) when migrating.
- Assuming ROS 1 multi-master bridging patterns translate directly to ROS 2's multi-robot discovery configuration; the underlying mechanisms are different enough that a direct port is usually not appropriate.

**Related Topics**

- ROS1 to ROS2 Migration Strategies
- `roslaunch` versus ROS 2 Launch System
- DDS Discovery and ROS_DISCOVERY_SERVER
- TCPROS/UDPROS versus DDS Transport
- SROS2 and DDS-Security
- Parameter Server Migration Patterns
- Multi-Robot Systems in ROS 1 versus ROS 2
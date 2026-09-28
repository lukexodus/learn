## Nodes and the Computation Graph


### Overview

The node and the computation graph are ROS2's foundational organizing concepts: a node is the basic unit of computation (typically one process performing one logical function), and the computation graph is the runtime network formed by all currently-running nodes and the topics, services, and actions connecting them. Understanding this graph model — how nodes discover each other, what constitutes graph membership, and how to introspect it — is prerequisite to reasoning about any ROS2 system's structure or debugging communication failures.

### What Is a Node

**Key Points**

- A node is a single-purpose process (or, under component composition, a single-purpose object within a shared process) responsible for one coherent piece of functionality — a camera driver, a path planner, a single sensor's filter — following a Unix-like philosophy of many small, focused programs rather than one monolithic program.
- Every node has a **name**, unique within its namespace at any given time, used both for human-readable identification (`ros2 node list`) and for resolving relative topic/parameter names.
- A node is instantiated by calling `rclcpp::Node` (C++) or subclassing `rclpy.node.Node` (Python) constructors, and becomes part of the computation graph the moment it initializes its middleware participant — before that, it does not exist from any other node's perspective.

### The Computation Graph Model

The computation graph is not a static configuration file — it is the emergent, dynamic network of all nodes currently running and discoverable on a given `ROS_DOMAIN_ID`, connected via the topics, services, and actions they publish, subscribe to, offer, or call.

```mermaid
flowchart LR
    subgraph Graph["Computation Graph (ROS_DOMAIN_ID=0)"]
        A[camera_driver node] -->|"/image_raw"| B[perception node]
        B -->|"/detected_objects"| C[planner node]
        C -->|"/cmd_vel"| D[motor_driver node]
        D -->|"/joint_states"| E[robot_state_publisher node]
        F[rviz2 node] -.subscribes.-> A
        F -.subscribes.-> B
        F -.subscribes.-> E
    end
```

**Key Points**

- The graph is entirely decentralized: no single node or process holds authoritative knowledge of the whole graph's structure (contrasting with ROS1's centralized `roscore` master). Each node independently discovers others via DDS's built-in discovery protocol, and nodes can join or leave at runtime without any central registration step.
- This decentralization means the graph as observed by `ros2 node list` at any instant is a snapshot, not a fixed topology — nodes appearing and disappearing (crash, restart, planned shutdown) is a normal, expected condition the system should be designed to tolerate, not an exceptional failure mode.

### Node Discovery via DDS

**Key Points**

- ROS2's default middleware (typically Fast DDS or Cyclone DDS, depending on distribution and configuration) implements discovery via periodic multicast (or, in some configurations, unicast) announcements: each participant broadcasts its presence and the topics/services it offers or requires, and other participants on the same network segment and `ROS_DOMAIN_ID` receive and index this information.
- `ROS_DOMAIN_ID` partitions discovery: nodes with different domain IDs simply do not discover each other, even on the same physical network, functioning as a lightweight isolation mechanism between independent ROS2 systems (e.g., two separate robots, or a robot and a simulation, sharing lab network infrastructure).
- [Inference] Discovery traffic itself scales with the number of participants and the topics/services they advertise, since every participant must exchange discovery metadata with every other participant it can reach — this is a documented practical concern in large multi-robot deployments, where discovery overhead has motivated features like Fast DDS's Discovery Server (a more centralized, ROS1-master-like discovery mode) as an alternative to default multicast discovery.

### Introspecting the Graph

**Example — core introspection commands**

```bash
ros2 node list                    # all currently running node names
ros2 node info /camera_driver     # subscriptions, publications, services for one node
ros2 topic list                   # all active topics
ros2 topic info /image_raw        # publisher/subscriber count and message type
ros2 service list                 # all active services
ros2 action list                  # all active actions
```

**Example output — `ros2 node info`**



```
$ ros2 node info /perception
/perception
  Subscribers:
    /image_raw: sensor_msgs/msg/Image
  Publishers:
    /detected_objects: my_msgs/msg/DetectionArray
    /rosout: rcl_interfaces/msg/Log
  Service Servers:
    /perception/get_parameters: rcl_interfaces/srv/GetParameters
  Service Clients:

  Action Servers:

  Action Clients:
```

**Key Points**

- Every node automatically exposes a standard set of parameter-related services (`get_parameters`, `set_parameters`, `list_parameters`, etc.) and publishes to `/rosout`, regardless of what application-specific communication it performs — these appear in `ros2 node info` output for every node and are not evidence of misconfiguration.
- `rqt_graph` provides the same information visually, rendering nodes as boxes and topics as connecting edges — commonly the fastest way to spot an unexpected disconnect (a node that should be publishing to a topic but isn't, visible as a missing edge) without parsing multiple CLI outputs.

### Namespaces

Namespaces allow the same node and topic names to be reused across multiple instances (e.g., multiple robots, or multiple identical sensor rigs) without collision, by prefixing all relative names with a namespace path.

**Example — launching the same node under different namespaces**

```python
Node(
    package='my_robot_pkg',
    executable='camera_driver',
    namespace='robot_1',
),
Node(
    package='my_robot_pkg',
    executable='camera_driver',
    namespace='robot_2',
),
```

This produces two independent nodes, `/robot_1/camera_driver` and `/robot_2/camera_driver`, each publishing to its own `/robot_1/image_raw` and `/robot_2/image_raw` respectively, from otherwise identical code — the node's own source makes no reference to a specific robot number.

**Key Points**

- Relative topic names (`image_raw`, without a leading `/`) are resolved *within* the node's namespace at runtime; absolute names (`/image_raw`, with a leading `/`) bypass namespacing entirely and always refer to the same global topic regardless of which namespace the node runs in — a frequent source of confusion when a developer expects namespace isolation but has inadvertently used an absolute name.
- Namespacing is the standard mechanism enabling multi-robot fleets to run largely identical software stacks side-by-side on a shared network (or in shared simulation) without topic name collisions, rather than requiring per-robot code modification.

### Node Composition (Single-Process Nodes)

**Key Points**

- Component composition allows multiple nodes to run as separate objects within a single OS process (a `rclcpp_components` container), rather than each as its own process — trading process-level isolation for reduced inter-node communication overhead, since intra-process communication can pass shared pointers directly instead of serializing over DDS.
- [Inference] This is primarily a performance optimization for latency- or throughput-sensitive pipelines (e.g., high-resolution image processing chains) where serialization overhead between tightly-coupled nodes would otherwise dominate processing time; it is not the default deployment style for loosely-coupled, independently-developed nodes, where separate processes retain the isolation and independent-restart benefits.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Two nodes on the same machine don't see each other | Different `ROS_DOMAIN_ID` values set in their respective shells | Ensure both shells export the same `ROS_DOMAIN_ID` (or both leave it unset, using the default) |
| Namespaced launch produces unexpected shared topic | Topic name given with a leading `/` (absolute), bypassing the namespace | Use relative topic names (no leading `/`) so namespacing applies as intended |
| `ros2 node list` shows a node that was supposedly shut down | Stale discovery information not yet expired, or process not actually terminated | Confirm the OS process is gone (`ps aux |
| Graph appears fully connected in `rqt_graph` but data isn't flowing | QoS incompatibility between publisher and subscriber (e.g., mismatched reliability/durability settings) despite matching topic name and type | Check `ros2 topic info --verbose` for QoS profile mismatches |
| Multi-robot deployment has cross-talk between robots | Same `ROS_DOMAIN_ID` and no namespacing distinguishing robots | Assign distinct `ROS_DOMAIN_ID` per robot, or namespace consistently, or both |

**Related Topics**

- **Topics, Publishers, and Subscribers in Depth**
- **Quality of Service (QoS) Policies and Compatibility Rules**
- **Services and Actions: Request/Response and Long-Running Task Patterns**
- **`ROS_DOMAIN_ID` and Discovery Server Configuration for Multi-Robot Networks**
- **Component Composition with `rclcpp_components`**
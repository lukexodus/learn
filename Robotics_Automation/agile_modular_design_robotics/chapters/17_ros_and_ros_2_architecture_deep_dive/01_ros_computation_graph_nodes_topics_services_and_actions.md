## ROS Computation Graph: Nodes, Topics, Services, and Actions


### Overview

The ROS computation graph is the network of interconnected processes—nodes—and the communication primitives connecting them, that together form a running robotic system. Rather than a monolithic program, a ROS-based robot control system is decomposed into many independently-running node processes communicating over topics, services, and actions, making the ROS computation graph a direct, concrete implementation of the component-based software design principles and publish-subscribe/service-oriented patterns described generally for robotic software: a ROS node is essentially a component, and topics/services/actions are ROS's specific realizations of the publish-subscribe and request-response connector patterns.

**Key Points**

- A node is a single, independently-executable process performing a specific function
- Topics implement asynchronous many-to-many publish-subscribe communication
- Services implement synchronous, point-to-point request-response communication
- Actions implement long-running, goal-based communication with feedback and cancellation
- ROS 2 (unlike ROS 1) has no central master process; node discovery is peer-to-peer, built on DDS (Data Distribution Service)

### Nodes

**Definition**

A node is a single-purpose process that performs computation—reading sensor data, running a control algorithm, planning a path—and communicates with other nodes via the graph's communication primitives. Each node typically encapsulates one cohesive responsibility, directly reflecting the high-cohesion design principle from general component-based design.

**Key Properties**

- Nodes are typically organized under a package (a ROS build/distribution unit) and given a unique name within a namespace, used for addressing and for the `ros2 node` command-line introspection tools
- A single executable can contain multiple nodes (composable nodes/component containers in ROS 2), allowing multiple logical nodes to run within one OS process for efficiency (avoiding inter-process communication overhead) while retaining the graph-level abstraction of separate nodes
- Nodes can be written in multiple languages (`rclcpp` for C++, `rclpy` for Python being the most common client libraries), with the underlying communication layer language-agnostic

```mermaid
graph TD
    N1["Node: lidar_driver (svg_diagram)"] -->|publishes| T1["/scan"]
    N2["Node: obstacle_detector"] -->|subscribes| T1
    N2 -->|publishes| T2["/obstacles"]
    N3["Node: path_planner"] -->|subscribes| T2
```

### Topics

**Mechanism**

Topics are the ROS realization of the publish-subscribe pattern described generally for robotic component communication: a node publishes messages of a defined type to a named topic, and any number of other nodes may subscribe to receive those messages, with publishers and subscribers unaware of each other's specific identities. In ROS 2, topic communication is built on DDS, which provides configurable Quality-of-Service (QoS) policies per topic connection.

**Message Types**

Every topic has an associated message type, defined via `.msg` files specifying a fixed structure of typed fields (e.g., `sensor_msgs/msg/LaserScan`, `geometry_msgs/msg/Twist`). This corresponds directly to the interface definition language concept from general CBSD principles—the message type *is* the formal interface contract for that topic.

**QoS Policies**

ROS 2's DDS foundation exposes configurable QoS settings per publisher/subscriber, most notably:

- **Reliability**: `RELIABLE` (guaranteed delivery, with retransmission) versus `BEST_EFFORT` (no delivery guarantee, lower overhead)—directly the QoS-configurability concept referenced in general publish-subscribe pattern design
- **History/Depth**: how many past messages are retained for late-joining subscribers
- **Durability**: whether messages persist for subscribers that join after publication (`TRANSIENT_LOCAL`) or only for currently-active subscribers (`VOLATILE`)

A QoS mismatch between a publisher and subscriber (e.g., a `BEST_EFFORT` publisher paired with a subscriber requiring `RELIABLE`) can silently prevent the connection from being established—a concrete instance of the QoS mismatch pitfall described generally for publish-subscribe patterns.

**Command-line Introspection**



```
ros2 topic list                    # list all active topics
ros2 topic echo /scan              # print messages as they arrive
ros2 topic info /scan              # show publisher/subscriber count, message type
ros2 topic hz /scan                # measure publishing rate
```

### Services

**Mechanism**

Services are the ROS realization of the service-oriented, synchronous request-response pattern: a client node sends a request to a named service, and a server node processes it and returns a response, with the interaction correlated to that specific request rather than broadcast to unrelated listeners.

**Service Types**

Defined via `.srv` files specifying a request message structure and a response message structure (e.g., a request containing a target pose, a response containing a boolean success flag and computed joint angles for an inverse-kinematics service), analogous to the request/response interface contract described generally for service-oriented patterns.

**Appropriate Use**

Following the general guidance on choosing communication patterns, ROS services suit bounded, on-demand computations expecting a definite single reply—querying a map region, triggering a mode switch, computing a coordinate transform—rather than continuous data streams (topics) or long-running tasks (actions).

**Command-line Introspection**



```
ros2 service list                        # list all active services
ros2 service type /compute_ik            # show request/response type
ros2 service call /compute_ik <type> "{pose: {...}}"   # invoke directly
```

### Actions

**Mechanism**

Actions are ROS's realization of the action/goal-based pattern described generally for long-running task coordination: a client sends a goal, receives periodic feedback messages during execution, and eventually receives a final result, with an explicit cancellation mechanism (`cancel_goal`) available throughout execution. Internally, ROS 2 actions are implemented as a composition of topics and services—goal submission and result retrieval use service-like calls, while feedback streaming uses a topic—illustrating that actions are not a wholly separate primitive but a structured combination of the other two.

**Action Types**

Defined via `.action` files specifying three message structures: goal, result, and feedback (e.g., a `NavigateToPose` action with a goal pose, periodic feedback on distance remaining, and a final result indicating success/failure).

**Appropriate Use**

Following the general guidance on long-running task patterns, actions suit navigation goals, multi-step reconfiguration sequences (directly applicable to the sequential-reconfiguration locomotion action sequences described for modular robots), or any operation where the client benefits from progress feedback and the ability to cancel.

**Command-line Introspection**



```
ros2 action list                         # list all active actions
ros2 action info /navigate_to_pose       # show client/server count, type
ros2 action send_goal /navigate_to_pose <type> "{pose: {...}}"  # send and monitor
```

### Comparative Summary

| Primitive | Communication Style | Cardinality | Typical Robotics Use |
| --- | --- | --- | --- |
| Topic | Asynchronous publish-subscribe | Many publishers, many subscribers | Sensor streams, state broadcasts |
| Service | Synchronous request-response | One client, one server, per call | On-demand bounded computation |
| Action | Asynchronous goal + feedback + result | One client, one server, per goal | Long-running tasks with progress/cancellation |

### Node Discovery in ROS 2 (No Central Master)

Unlike ROS 1, which required a central `roscore` master process that all nodes registered with, ROS 2 has no equivalent central registry: nodes discover each other through DDS's built-in peer-to-peer discovery protocol, in which nodes broadcast their presence and capabilities (published/subscribed topics, offered/requested services) on the local network, and other nodes on the same DDS domain automatically learn of them. This eliminates the single point of failure a central master would represent—directly consistent with the distributed-redundancy fault-tolerance principle discussed generally for modular robotic systems—though it introduces its own configuration surface (DDS domain IDs, discovery server configurations for constrained or multi-machine networks) that a ROS 1-style central-master architecture did not have.

```mermaid
graph TD
    subgraph ROS1["ROS 1 (svg_diagram)"]
    Master["roscore Master"] --- N1a["Node A"]
    Master --- N1b["Node B"]
    end
    subgraph ROS2["ROS 2"]
    N2a["Node A"] -.DDS peer discovery.- N2b["Node B"]
    N2a -.DDS peer discovery.- N2c["Node C"]
    end
```

### Worked Example: Mapping a Modular Robot Control Stack onto the ROS Graph

Extending the software-to-hardware mapping principle for modular robots to a concrete ROS 2 implementation:



```
Node: neighbor_sensing_node (one instance per physical module)
  Publishes: /module_N/neighbor_state (topic, custom NeighborState.msg)
  Subscribes: (hardware driver topics)

Node: gradient_propagation_node (one instance per physical module)
  Publishes: /module_N/gradient_field (topic, custom GradientField.msg)
  Subscribes: /module_N/neighbor_state, and each neighbor's /module_M/gradient_field

Node: local_move_decision_node (one instance per physical module)
  Calls service: /module_N/connectivity_check (ConnectivityCheck.srv)
  Publishes: /module_N/move_command (topic)

Node: supervisor_node (single, system-wide)
  Sends goal: /execute_reconfiguration_sequence (ExecuteReconfiguration.action)
  Receives: step-by-step feedback, final success/failure result
```

This mirrors the earlier abstract component decomposition exactly, but now expressed in ROS's concrete node/topic/service/action vocabulary—demonstrating that the ROS computation graph is not a new architectural concept but a specific, widely-adopted implementation of the general publish-subscribe and service-oriented patterns already established for robotic component communication.

### Related Topics

- Publish-subscribe and service-oriented patterns
- Principles of component-based software design
- Quality-of-service (QoS) profiles and DDS configuration
- ROS 2 launch systems and parameter management
- Composable nodes and component containers
- Software modularity mapped to hardware modularity
- Distributed control architectures for modular robots
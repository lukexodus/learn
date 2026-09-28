## ROS2 Architecture, Nodes, and Topics


### Overview

ROS 2 (Robot Operating System 2) is the dominant open-source middleware framework for robotics software development, providing the communication infrastructure, tooling, and conventions that underlie the layered, modular, publish-subscribe architectures discussed throughout this curriculum. Unlike its name suggests, ROS 2 is not an operating system but a middleware and application framework layered atop a conventional OS (Linux, Windows, RTOS variants), built specifically to address production-grade requirements—real-time support, security, multi-robot/distributed operation—that its predecessor, ROS 1, did not natively provide.

### ROS 2 vs. ROS 1: The Architectural Motivation

**Key Points**

- ROS 1 relied on a **centralized master node (`roscore`)** for node discovery—every node registered with and discovered peers through this single point, creating both a single point of failure and a practical ceiling on multi-machine, production-grade deployment.
- ROS 2 was architected around **decentralized, peer-to-peer discovery** built on DDS (Data Distribution Service), eliminating the master-node single point of failure and natively supporting multi-machine, distributed deployment, along with built-in security (authentication, encryption) and substantially improved real-time capability that ROS 1 lacked.

### Core Architectural Concept: Nodes

**Key Points**

- A **node** is a single-purpose, independently executable process (or, in the composable-node model, a component loadable into a shared process) performing one logical function—a camera driver node, a path planning node, a motion control node. This maps directly to the modular, component-based decomposition principles discussed for layered architecture and component-based software engineering.
- Nodes are the unit of independent deployment, testing, and process-level fault isolation: a crash in one node does not, by itself, crash unrelated nodes running as separate processes—though a crash in a node providing safety-relevant function still requires the system-level fault handling (watchdogs, safety monitors) discussed in layered architecture's cross-cutting safety concerns.
- Nodes can be **composed** into a single process (intra-process composition) for latency-critical, tightly-coupled node pairs, or run as **separate processes**, potentially across separate physical machines, for looser coupling or fault isolation—this is the same intra-process vs. distributed deployment trade-off discussed for component-based software engineering, since ROS 2's composable node model is the concrete mechanism implementing that trade-off.

### Core Architectural Concept: Topics

**Key Points**

- A **topic** is a named, typed communication channel implementing the publish-subscribe pattern—nodes publish messages to a topic without knowledge of subscribers, and subscribe to topics without knowledge of publishers, exactly the decoupled communication structure discussed in publish-subscribe and message-passing architectures.
- Topics are strongly typed: each topic is associated with a specific message definition (e.g., `sensor_msgs/msg/Image`, `geometry_msgs/msg/Twist`), and publishers/subscribers must agree on this type for communication to succeed—this typed-contract nature is what makes message schema versioning a genuine API-compatibility concern rather than an informal convention.

```mermaid
graph TD
    N1[Lidar Driver Node] -->|publishes| T1((/scan))
    N2[Camera Driver Node] -->|publishes| T2((/image_raw))
    T1 --> N3[Obstacle Detection Node]
    T1 --> N4[SLAM Node]
    T2 --> N4
    T2 --> N5[Object Classifier Node]
    N3 -->|publishes| T3((/cmd_vel))
    T3 --> N6[Motion Control Node]
```

### DDS as the Underlying Communication Layer

**Key Points**

- ROS 2's node discovery and topic communication are implemented atop **DDS (Data Distribution Service)**, an OMG industry standard for real-time, decentralized publish-subscribe communication—ROS 2 does not implement its own custom transport, instead abstracting over a pluggable DDS (or DDS-like) implementation via the **RMW (ROS Middleware) abstraction layer**.
- Multiple DDS implementations are supported and swappable at the RMW layer (Eclipse Cyclone DDS, eProsima Fast DDS, RTI Connext DDS, GurumNetworks GurumDDS), along with a non-DDS Zenoh implementation, allowing a deployment to select the implementation best suited to its licensing, performance, or certification needs without changing application-level node/topic code. [ros](https://docs.ros.org/en/rolling/Guides/DDS-tuning.html)
- This DDS foundation is what provides ROS 2's per-topic Quality of Service (QoS) configurability (reliability, durability, history, deadline)—directly the QoS mechanism discussed in publish-subscribe architecture design, since ROS 2's QoS API is essentially a structured exposure of the underlying DDS QoS policies.

### The ROS Graph

**Key Points**

- The collective structure of all currently running nodes and the topics (and services, actions, parameters) connecting them is referred to as the **ROS graph**—a runtime, introspectable structure rather than a static design-time artifact, queryable via CLI tools (`ros2 node list`, `ros2 topic list`, `ros2 node info`) and visualization tools (`rqt_graph`).
- Because discovery is decentralized (no master node), the graph is dynamically assembled as nodes come online and discover each other via DDS's discovery protocol—this dynamic assembly is what enables nodes to be started, stopped, or restarted independently without requiring a central registration step, but also means graph state should be actively introspected/monitored in production rather than assumed static.

### Additional Communication Patterns Beyond Topics

**Key Points**

- ROS 2 provides **services** (synchronous request-response) and **actions** (long-running, cancelable, with feedback) as complementary communication patterns to topics—directly the same three-pattern structure (topic/service/action) discussed in client-server and service-oriented patterns in automation, since ROS 2 is the concrete middleware implementing that pattern taxonomy.
- **Parameters** provide a node-scoped configuration mechanism (get/set named, typed values at runtime), distinct from topics/services/actions in that they represent a node's own configuration state rather than inter-node data flow—relevant to the configuration/calibration versioning practices discussed for firmware/software/config versioning, since ROS 2 parameters are a common mechanism through which that versioned configuration data is actually loaded into a running node.

### Workspace and Build System Context

**Key Points**

- A ROS 2 workspace (conventionally `ros2_ws`) organizes source code, with a `src/` directory as the only location developers directly edit, built via `colcon` (the standard ROS 2 build tool, wrapping `ament`/CMake or Python package builds)—this build/workspace structure is the practical substrate on which the monorepo-vs-polyrepo and selective-build considerations discussed for robotics version control apply, since `colcon`'s package-graph-aware build (`--packages-select`) is the concrete tool implementing selective/incremental builds for a ROS 2-based monorepo. [medium](https://dilipkumar.medium.com/ros2-robot-operating-system-5978dcfd73f3)

### Lifecycle Nodes

**Key Points**

- Beyond plain nodes, ROS 2 provides a **Managed/Lifecycle Node** model with explicit configured/inactive/active/error states and defined transition callbacks—this is the concrete ROS 2 implementation of the component lifecycle management pattern discussed in component-based software engineering, allowing deterministic startup sequencing and explicit fault-state handling rather than an implicit "process is running or not" model.

### Distribution and Release Model

**Key Points**

- ROS 2 follows a distribution model with regular named releases (e.g., current and recent distributions include Jazzy Jalisco and Kilted Kaiju, with Rolling Ridley as a continuously-updated development distribution and further releases in development) , each with its own supported platforms and changelog. [Unverified: exact current-recommended LTS distribution and its end-of-life date should be confirmed against the official ROS 2 documentation at time of adoption, since this changes on a regular release cadence] [ros](https://docs.ros.org/en/rolling/Guides/DDS-tuning.html)
- Because distributions have defined support windows, the choice of which distribution to target is itself a versioning decision that should be captured in the same bundle/compatibility-matrix discipline discussed for firmware/software/config versioning—a robot fleet's ROS 2 distribution is effectively part of its software bundle version.

### Security Architecture

**Key Points**

- ROS 2 provides built-in security support, in contrast to ROS 1's lack of native security features, implemented via DDS-Security (authentication, encryption, access control at the DDS layer)—directly relevant to the security implications discussed for edge/onboard/cloud partitioning and OTA update mechanisms, since a fleet's inter-node and inter-robot communication security posture depends on this DDS-Security configuration being deliberately enabled and correctly configured, not merely assumed present by default. [pcz](https://iisi.pcz.pl/File/14cbe20d-0568-4e5b-9ad2-07ee010801d5)

### Common Anti-Patterns

- **Treating ROS 2 as a full operating system** rather than a middleware/application framework layered on a host OS—leading to confusion about where OS-level real-time guarantees (a real-time kernel) end and ROS 2's own scheduling/communication guarantees begin.
- **Using services or topics for the wrong interaction shape** (see client-server and service-oriented patterns in automation)—e.g., polling a topic in a service-like request-response loop rather than using an actual ROS 2 service.
- **Ignoring QoS compatibility when connecting publishers and subscribers**, resulting in the silent connection failures discussed in publish-subscribe architecture design.
- **Treating the ROS graph as static** rather than actively monitoring it in production, missing nodes that failed to start or lost discovery connectivity.
- **Assuming DDS-Security is enabled by default** without explicit configuration, leaving inter-node communication unauthenticated/unencrypted in a production deployment.

**Conclusion**

ROS 2's architecture—decentralized DDS-based discovery, strongly-typed topics implementing publish-subscribe, and nodes as the unit of independent process/component deployment—directly implements the layered, modular, message-passing architectural principles discussed throughout this curriculum, providing the concrete middleware substrate (RMW abstraction, QoS configuration, lifecycle node model, services/actions/parameters) on which production robotics software is built. Understanding ROS 2 as a middleware and application framework atop a host OS, rather than an operating system itself, clarifies where its guarantees (communication, discovery, lifecycle management) end and where host OS and hardware-level real-time/safety guarantees must come from instead.

**Related Topics**

- Publish-Subscribe and Message-Passing Architectures
- Client-Server and Service-Oriented Patterns in Automation
- Component-Based Software Engineering for Robots
- Layered and Modular Architectures for Robotic Systems
- Monorepo Versus Polyrepo Structures in Robotics Projects
- DDS Quality of Service configuration and security (DDS-Security)
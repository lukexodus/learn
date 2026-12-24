## Robot Operating System (ROS) and ROS2 Architecture


### Overview

ROS (Robot Operating System) is not an operating system in the kernel sense, but a middleware framework and toolset that provides communication infrastructure, hardware abstraction, and reusable libraries for building robotic software. It functions as a standard way for disparate hardware components — cameras, motors, and custom control code — to communicate with each other despite being built by different manufacturers. ROS 2 is a ground-up redesign of the original ROS (ROS 1) intended to address production-deployment requirements that ROS 1's architecture did not support. For Verification & Validation (V&V), the choice between ROS 1 and ROS 2 — and the specific architectural mechanisms each provides — directly shapes what failure modes must be tested for, since the two generations differ fundamentally in discovery, transport, and timing guarantees. [medium](https://dilipkumar.medium.com/ros2-robot-operating-system-5978dcfd73f3)

### Why ROS 2 Exists: Architectural Motivation

ROS 2 was redesigned from the ground up to preserve the modularity and ecosystem advantages of ROS 1 while addressing production-grade requirements such as security, real-time and embedded support, multi-robot deployment, robust networking, cross-platform operation, and higher software quality. Reported limitations of ROS 1 included the central master as a single point of failure, weak robustness on lossy links such as Wi-Fi or satellite connections, no built-in security, limited support for large-scale embedded systems, and Linux-only platform support. [emergentmind](https://www.emergentmind.com/topics/ros2)[emergentmind](https://www.emergentmind.com/topics/ros2)

### ROS 1 vs. ROS 2: Core Architectural Differences

| Property | ROS 1 | ROS 2 |
| --- | --- | --- |
| Discovery mechanism | Central master process (roscore) | Decentralized discovery via DDS middleware |
| Single point of failure | Yes — master crash halts the system | No — no central master |
| Transport | Custom TCP/UDP protocols (TCPROS/UDPROS) | DDS-based, standardized pub-sub |
| Real-time support | Limited support for real-time computing | Improved real-time capabilities |
| Security | Insufficient/no built-in security features | Enhanced security via encryption and authentication |
| Platform support | Primarily Linux | Cross-platform support (Linux, macOS, Windows) |
| Per-topic tuning | None | Quality of Service (QoS) configurable per topic |
| Multi-robot scalability | Scalability issues as node count grows | Designed for multi-machine, multi-robot deployment |

### Core Architectural Concepts

**Nodes and Processes**

ROS 2 runs many specialized, independent processes, each doing exactly one thing, with the operating system assigning each process its own isolated memory space, process ID, and CPU time allocation. A "node" is a single-purpose ROS 2 process responsible for one piece of functionality (a sensor driver, a planner, a controller), communicating with other nodes rather than sharing memory or state directly. [readthedocs](https://enpm605-spring-2026-docs.readthedocs.io/en/latest/lectures/lecture8/l8_lecture.html)

**Node Graph and Topics**

The Node Graph is a visual representation of a robot's software as a network of nodes and the connections between them, where data flows through specific "topics" from one node to another. ROS 2 is designed so that nodes do not need to know where data comes from — they only need to know the topic on which it arrives, which decouples publishers from subscribers entirely. [medium](https://dilipkumar.medium.com/ros2-robot-operating-system-5978dcfd73f3)

```mermaid
flowchart LR
    subgraph Nodes
        CAM[Camera Driver Node] -->|/image_raw| PERC[Perception Node]
        PERC -->|/detected_objects| PLAN[Planner Node]
        PLAN -->|/cmd_vel| MOT[Motor Controller Node]
        IMU[IMU Driver Node] -->|/imu_data| PERC
    end
```

**DDS: The Communication Layer**

DDS (Data Distribution Service) is often described as the "secret sauce" of ROS 2. Where ROS 1 relied on a central master node acting like a switchboard operator that, if it failed, left no way for other nodes to communicate, ROS 2's DDS is fully decentralized, with no master required. ROS 2 itself is best understood as a middleware framework for robotics rather than an operating system — a communication abstraction and hardware abstraction layer built on top of DDS and designed specifically for distributed systems. [medium](https://dilipkumar.medium.com/ros2-robot-operating-system-5978dcfd73f3)[pcz](https://iisi.pcz.pl/File/14cbe20d-0568-4e5b-9ad2-07ee010801d5)

### Quality of Service (QoS)

A key ROS 2 capability absent from ROS 1 is per-topic **Quality of Service** configuration, allowing each publisher-subscriber pair to negotiate delivery guarantees (reliability, durability, history depth) suited to that specific data stream — e.g., best-effort delivery for a high-rate camera feed versus reliable delivery for a safety-critical command topic.

**Key Points for V&V**

- Mismatched QoS settings between a publisher and a subscriber can silently prevent a connection from forming, with no explicit error — this is a specific integration-test target when validating a ROS 2 node graph.
- Because DDS discovery is decentralized, verifying correct node discovery and topic matching under realistic network conditions (multicast restrictions, firewalled subnets) is a distinct V&V activity from application-logic testing.

### Development and Build Tooling

A typical ROS 2 development workflow includes the ament/colcon workspace and build system, launch files for starting multiple coordinated nodes, and simulation environments such as Gazebo or Isaac Sim for testing before hardware deployment. [miami](https://www.cs.miami.edu/home/visser/csc398-files/ROS2-1.pdf)

### Current Distribution Landscape

ROS1 (Noetic) reached its official end-of-life in May 2025, making ROS2 the actively maintained line for new projects. Key ROS 2 distribution milestones include Humble Hawksbill (2022, a widely used LTS release with support until 2027) and Jazzy Jalisco (2024, the current LTS with support until 2029), with a Kilted Kaiju release reported for 2026 under the ongoing rolling distribution cycle. [Unverified] Exact end-of-life dates and the current recommended distribution should be re-checked against the official ROS 2 documentation at time of use, since LTS support windows and rolling releases change on a fixed but evolving schedule. [zbotic](https://zbotic.in/?p=597839)[zbotic](https://zbotic.in/?p=597839)

### V&V Implications of the ROS 2 Architecture

- **Decentralized discovery testing**: Since there is no central master, node graph formation must be validated directly (e.g., verifying all expected nodes and topics appear via introspection tools) rather than assumed from a single registration point.
- **QoS compatibility validation**: Explicitly test publisher/subscriber QoS pairings for every safety- or timing-critical topic, since incompatible QoS produces silent non-connection rather than an error.
- **Cross-platform behavior**: Because ROS 2 supports multiple operating systems, timing and dependency behavior validated on one platform (e.g., Linux with `PREEMPT_RT`) may not transfer directly to another (e.g., Windows), requiring platform-specific timing re-validation for real-time-sensitive nodes.
- **Bag-file based regression testing**: Recorded topic data can be replayed against updated node implementations to detect behavioral regressions without requiring live sensors or hardware.
- **Security configuration testing**: Since ROS 2 introduces encryption and authentication features absent in ROS 1, V&V for deployed systems should verify that security policies are correctly enforced (e.g., unauthorized nodes cannot subscribe to sensitive topics) rather than assuming default configuration is secure. [readthedocs](https://enpm605-spring-2026-docs.readthedocs.io/en/latest/_sources/lectures/lecture8/l8_lecture.rst.txt)

[Inference] Because ROS 2's DDS-based transport supports multiple vendor implementations (e.g., Fast DDS, Cyclone DDS), cross-vendor interoperability and QoS behavior consistency is a plausible additional V&V concern in systems that mix DDS implementations, though the specific compatibility matrix should be verified against the DDS vendor documentation in use.

**Next Steps**

- ROS 2 Node Lifecycle Management (Managed Nodes)
- DDS Vendor Implementations and Interoperability (Fast DDS, Cyclone DDS)
- Launch Files and Multi-Node System Composition
- ROS 2 Security (SROS2) Configuration and Testing
- Bag File Recording and Replay for Regression Testing
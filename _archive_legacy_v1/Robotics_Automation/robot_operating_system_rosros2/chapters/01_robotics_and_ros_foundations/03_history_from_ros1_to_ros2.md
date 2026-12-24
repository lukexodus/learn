## History From ROS1 to ROS2

### Origins

ROS originated at Stanford University's Artificial Intelligence Laboratory in the mid-2000s (as the "Switchyard" project) and was subsequently developed and released publicly by Willow Garage, a robotics research lab and incubator founded in 2006. The first official ROS distribution was released in 2010. Willow Garage's PR2 robot served as the primary reference hardware platform used to develop and validate ROS's early architecture, driving design decisions around modularity, hardware abstraction, and code reuse across a physically complex, multi-sensor humanoid-scale platform. Willow Garage subsequently spun out the Open Source Robotics Foundation (OSRF, later reorganized as Open Robotics) to steward ROS as an open-source project independent of any single company.

### ROS 1 Distribution Timeline (Representative)

ROS 1 followed a rolling series of named distributions, generally released annually or biennially, each tied to a specific Ubuntu LTS release:

| Distribution | Approx. Release Era | Notes |
| --- | --- | --- |
| ROS Box Turtle | 2010 | First public distribution |
| ROS Groovy Galapagos | 2012 | Introduced catkin as build system (replacing rosbuild) |
| ROS Indigo Igloo | 2014 | Long-lived LTS release, widely adopted |
| ROS Kinetic Kame | 2016 |  |
| ROS Melodic Morenia | 2018 |  |
| ROS Noetic Ninjemys | 2020 | Final ROS 1 distribution; Python 3 support; declared EOL |

[Inference] Exact release dates and specific feature sets per distribution may vary slightly from secondary sources; the general progression and final-release status of Noetic Ninjemys is well documented and stable.

### Why ROS 1 Needed Replacing

ROS 1's architecture, while transformative for its era, accumulated structural limitations that became increasingly problematic as robotics moved from single-robot research platforms toward commercial, safety-critical, and multi-robot deployments:

**Single point of failure — the master (`roscore`)**

ROS 1 required a centralized process (`roscore`) to handle node discovery and naming. If `roscore` crashed, the entire communication graph collapsed, even though individual nodes might otherwise continue functioning.

**No real-time support**

ROS 1's transport layer (TCPROS/UDPROS) was not designed with real-time guarantees, making it unsuitable for hard real-time control loops without significant custom engineering (e.g., separate real-time control layers outside ROS proper).

**Poor multi-robot support**

Because discovery was centralized and topic namespaces were flat, coordinating multiple robots or multiple independent ROS graphs required cumbersome network-level workarounds (careful `ROS_MASTER_URI` and namespace management).

**No built-in security**

ROS 1 had no native authentication, authorization, or encryption for inter-node communication, making it unsuitable, by default, for production or safety-relevant deployment without significant custom hardening.

**Limited platform support**

ROS 1 was designed primarily for Linux (Ubuntu specifically), constraining its use on embedded, real-time operating systems, or non-Linux platforms common in commercial products.

**Non-deterministic message delivery guarantees**

ROS 1's transport did not provide configurable Quality of Service (QoS) — all communication was effectively best-effort over TCP or lossy over UDP, with no fine-grained control over reliability, durability, or deadline semantics per topic.

### The Transition to ROS 2

Open Robotics began the ROS 2 initiative around 2014–2015, driven substantially by direct requirements from industrial partners (Open Robotics' work with companies including Amazon Robotics, ROS-Industrial members, and others) for production-grade reliability, real-time capability, and multi-robot/multi-platform operation. ROS 2's architecture was designed from first principles rather than as an incremental patch to ROS 1.

**Key architectural decision: DDS as the communication middleware**

The central design decision in ROS 2 was to build the communication layer atop **DDS (Data Distribution Service)**, an existing, mature, standardized publish-subscribe middleware used in industries such as defense, aerospace, and industrial automation, where reliability and real-time behavior were already well-established requirements.

```mermaid
graph TB
    subgraph ROS1["ROS 1 Architecture"]
        M[roscore<br/>Centralized Master] --> N1[Node A]
        M --> N2[Node B]
        M --> N3[Node C]
        N1 -.TCPROS.-> N2
    end
    subgraph ROS2["ROS 2 Architecture"]
        D1[Node A<br/>DDS Participant] <-->|DDS Discovery<br/>Peer-to-Peer| D2[Node B<br/>DDS Participant]
        D2 <--> D3[Node C<br/>DDS Participant]
        D1 <--> D3
    end
```

Adopting DDS gave ROS 2, largely "for free" from the underlying standard:

- **Decentralized discovery**: no master process; nodes discover each other via a peer-to-peer protocol.
- **Configurable Quality of Service (QoS)**: per-topic policies for reliability (best-effort vs. reliable), durability (whether late-joining subscribers receive prior messages), history depth, and deadline.
- **DDS-Security**: standardized authentication, access control, and encryption.
- **Vendor choice**: multiple DDS implementations (e.g., Fast DDS, Cyclone DDS, Connext) can be swapped via ROS 2's middleware abstraction layer (`rmw`), avoiding lock-in to a single vendor's implementation.

**Other major architectural shifts in ROS 2:**

- **Build system**: `catkin` replaced by `ament`, orchestrated via the `colcon` build tool.
- **Client libraries**: `roscpp`/`rospy` replaced by `rclcpp`/`rclpy`, built on a common underlying `rcl` (ROS Client Library) core shared across languages.
- **Lifecycle management**: introduction of **managed nodes** (lifecycle nodes) with well-defined states (unconfigured, inactive, active, finalized) for more predictable startup/shutdown, particularly relevant for production systems.
- **Launch system**: the XML/YAML-based `roslaunch` was replaced by a Python-based `ros2 launch` system, enabling more programmatic and composable launch configurations.
- **Platform support**: extended to Windows, macOS, and (via micro-ROS) microcontroller/RTOS targets, in addition to Linux.

### ROS 2 Distribution Timeline (Representative)

| Distribution | Approx. Release Era | Notes |
| --- | --- | --- |
| ROS 2 Ardent Apalone | 2017 | First ROS 2 release |
| ROS 2 Bouncy Bolson | 2018 |  |
| ROS 2 Dashing Diademata | 2019 | First LTS-adjacent widely adopted release |
| ROS 2 Foxy Fitzroy | 2020 | LTS |
| ROS 2 Galactic Geochelone | 2021 |  |
| ROS 2 Humble Hawksbill | 2022 | LTS, widely adopted |
| ROS 2 Iron Irwini | 2023 |  |
| ROS 2 Jazzy Jalisco | 2024 | LTS |

[Unverified] Distributions released after this list may exist depending on when this content is consulted; consult the official ROS 2 documentation index for the current and upcoming distribution schedule.

### Coexistence and Migration Period

ROS 1 and ROS 2 were not designed to be wire-compatible; nodes cannot communicate directly across the two systems without a bridging layer. Open Robotics provided **`ros1_bridge`**, a package that translates messages between a running ROS 1 graph and a running ROS 2 graph, enabling incremental migration of large codebases rather than requiring an all-at-once rewrite. This bridge was a deliberate transitional tool, reflecting the recognition that large, established ROS 1 codebases (particularly in industrial and research settings) could not realistically be ported instantaneously.

ROS 1's final distribution, Noetic Ninjemys, was explicitly positioned as a bridge release: it supported Python 3 (aligning with ROS 2's language runtime) specifically to ease migration, and Open Robotics committed to supporting it as ROS 1's terminal release rather than continuing indefinite parallel development of both major versions.

### Key Points

- ROS originated from Stanford research and was matured and released by Willow Garage, validated on the PR2 platform, and later stewarded by Open Robotics.
- ROS 1's centralized master, lack of real-time support, weak multi-robot capability, absent security, and Linux-only focus were the primary motivations for a ground-up redesign.
- ROS 2's foundational architectural decision was adopting DDS as the communication middleware, which provided decentralized discovery, configurable QoS, and standardized security as inherited properties of the underlying standard rather than custom ROS engineering.
- ROS 1 and ROS 2 are not directly interoperable; `ros1_bridge` was provided to support incremental, rather than atomic, migration.
- Noetic Ninjemys was ROS 1's deliberate final release, designed to ease the transition to ROS 2.

### Conclusion

The transition from ROS 1 to ROS 2 represents a deliberate architectural re-foundation rather than an incremental version upgrade: nearly every core subsystem (discovery, transport, build system, client libraries, launch tooling) was redesigned to meet requirements — real-time performance, multi-robot operation, security, and cross-platform support — that ROS 1's original architecture could not accommodate without extensive external patching. This history explains why ROS 2 concepts (QoS profiles, lifecycle nodes, `rmw` middleware abstraction) have no direct ROS 1 analog: they exist specifically because DDS was chosen as the substrate.

### Related Topics

- DDS (Data Distribution Service) and Quality of Service (QoS) Policies in ROS 2
- The `rmw` Middleware Abstraction Layer and DDS Vendor Selection
- ROS 2 Lifecycle (Managed) Nodes
- Migrating ROS 1 Packages to ROS 2 with `ros1_bridge`
- ROS 2 Launch System Architecture
- ROS 2 Security (SROS2 and DDS-Security)
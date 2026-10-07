## ROS 2 Architectural Improvements and DDS Middleware

### Overview

ROS 2 is a ground-up redesign of the original Robot Operating System, undertaken specifically to address production-grade requirements that ROS 1's architecture could not adequately meet: real-time performance, multi-robot networked operation, embedded/resource-constrained deployment, security, and elimination of the single-point-of-failure central master process. The centerpiece of this redesign is ROS 2's adoption of DDS (Data Distribution Service), an OMG (Object Management Group) standard for data-centric publish-subscribe middleware, as the underlying transport and discovery layer, accessed through an abstraction interface called RMW (ROS MiddleWare interface) that allows multiple DDS vendor implementations—and, more recently, non-DDS transports—to be used interchangeably beneath the same ROS 2 API.

**Key Points**

- ROS 2 eliminates the ROS 1 central master (`roscore`), replacing it with DDS's peer-to-peer discovery protocol
- The RMW abstraction layer decouples ROS 2's API from any single middleware vendor, enabling pluggable DDS implementations
- DDS provides configurable Quality-of-Service (QoS) policies per communication endpoint, directly supporting real-time and lossy-network requirements
- ROS 2 supports composable nodes (multiple nodes in one process) for reduced inter-process communication overhead
- Non-DDS middleware options (such as Zenoh) have emerged as pluggable RMW alternatives for scenarios where DDS's discovery overhead is undesirable

### Motivation for the ROS 2 Redesign

ROS 1's architecture centered on a single `roscore` master process that all nodes registered with via XML-RPC (a stateless, HTTP-based remote procedure call protocol), which every node depended on for discovering peers—creating a single point of failure directly analogous to the centralized-control weaknesses discussed generally for distributed robotic systems. ROS 1 additionally lacked native support for real-time deterministic communication, had no standardized security model, and was not designed with multi-robot or embedded/microcontroller deployment as first-class use cases. ROS 2 was redesigned specifically to preserve ROS 1's ecosystem and modularity strengths (the node/topic/service computation graph model) while addressing these production-readiness gaps.

```mermaid
graph TD
    subgraph ROS1["ROS 1 Limitations (svg_diagram)"]
    L1["Central master: single point of failure"]
    L2["XML-RPC: no native QoS control"]
    L3["No standardized security model"]
    L4["Limited real-time support"]
    end
    subgraph ROS2["ROS 2 Responses"]
    R1["DDS peer-to-peer discovery"]
    R2["Configurable QoS per endpoint"]
    R3["DDS-Security / SROS2"]
    R4["Real-time-oriented executor design"]
    end
    L1 --> R1
    L2 --> R2
    L3 --> R3
    L4 --> R4
```

### The RMW Abstraction Layer

**Purpose**

RMW (ROS MiddleWare interface) is a language-agnostic C abstraction layer sitting between ROS 2's client libraries (`rclcpp`, `rclpy`) and the underlying middleware implementation. This mirrors the general software engineering principle of separating interface from implementation described for component-based design: ROS 2 application code is written against the stable RMW/`rcl` API, and the actual middleware vendor underneath can be swapped without modifying application code—directly analogous to the hardware-abstraction-layer pattern described for encapsulating platform-specific details in robotic components.

**Pluggable Implementations**

Multiple RMW implementations exist, each wrapping a different underlying DDS (or non-DDS) middleware:

- `rmw_fastrtps_cpp` (eProsima Fast DDS) — the historically default implementation in most ROS 2 distributions
- `rmw_cyclonedds_cpp` (Eclipse Cyclone DDS)
- `rmw_connextdds` (RTI Connext DDS) — a commercial DDS implementation often used in safety-certified or highly regulated deployments
- GurumDDS-based RMW implementations
- Non-DDS RMW implementations, including Zenoh-based middleware, which has emerged as an alternative transport layer for scenarios where DDS's discovery-broadcast overhead is undesirable, such as constrained or large-scale networks

Switching implementations is typically done via an environment variable:



```
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
```

**Why Pluggability Matters**

Different DDS vendors offer different trade-offs in memory footprint, discovery latency, real-time determinism guarantees, and licensing (open-source versus commercial), and different deployment contexts (a resource-constrained embedded module in a modular robot fleet versus a data-center-connected supervisory system) may favor different implementations. The RMW abstraction means this choice does not require rewriting application-level node code, directly extending the substitutability principle from general component-based design to the middleware layer itself.

### DDS as the Communication Foundation

**Data-Centric Publish-Subscribe Model**

DDS implements a data-centric variant of the publish-subscribe pattern (as described generally for robotic communication patterns): rather than publishers and subscribers exchanging opaque messages through a broker, DDS maintains a distributed, strongly-typed "global data space" concept where topics are named, typed data streams, and QoS policies govern precisely how data flows between matched publishers and subscribers.

**Peer-to-Peer Discovery**

DDS implementations use a discovery protocol (commonly based on the Real-Time Publish-Subscribe protocol, RTPS) in which participants broadcast their presence and their offered/requested topics on the local network segment; matching publishers and subscribers establish direct connections without any central registry, which is the specific mechanism replacing ROS 1's `roscore` master.

**QoS Policies as First-Class Architectural Features**

DDS's QoS system is significantly more granular than a typical publish-subscribe broker, exposing policies including:

- **Reliability**: `RELIABLE` versus `BEST_EFFORT`, directly supporting the reliability trade-off described generally for publish-subscribe patterns
- **Deadline**: the maximum allowable latency between successive messages, useful for detecting stale data in control loops
- **Liveliness**: mechanisms for participants to assert they remain active, supporting the heartbeat/liveness fault-detection concepts described generally for distributed fault tolerance, now available as a built-in middleware feature rather than requiring bespoke application-level implementation
- **History and Durability**: message retention behavior for late-joining subscribers, as introduced under the general ROS computation graph coverage of topics

```mermaid
graph LR
    App["rclcpp / rclpy (svg_diagram)"] --> RCL["rcl (common client library)"]
    RCL --> RMW["RMW Abstraction Interface"]
    RMW --> FastDDS["rmw_fastrtps"]
    RMW --> CycloneDDS["rmw_cyclonedds"]
    RMW --> Connext["rmw_connextdds"]
    RMW --> Zenoh["Non-DDS: Zenoh RMW"]
```

### Architectural Improvements Enabled by the DDS Foundation

**Elimination of the Single-Point-of-Failure Master**

Because discovery is peer-to-peer, the loss of any single node (including whichever node might have played a coordinating role) does not prevent remaining nodes from discovering and communicating with each other, directly paralleling the fault-tolerance-through-redundancy principle discussed generally for distributed robotic systems.

**Real-Time-Oriented Design**

ROS 2's executor model (the mechanism by which callbacks—subscription handlers, service handlers, timers—are scheduled and invoked within a node) was designed with real-time determinism as an explicit goal, including support for callback groups that control which callbacks can execute concurrently versus must execute mutually exclusively, and compatibility with real-time Linux kernel configurations. [Inference: achieving genuine hard real-time guarantees additionally requires careful configuration of the underlying OS, DDS implementation, and application code; ROS 2's architecture provides the necessary hooks but does not guarantee hard real-time behavior by default without this additional configuration.]

**Composable Nodes / Component Containers**

ROS 2 allows multiple logical nodes to be loaded into a single OS process (a "component container"), enabling intra-process communication that bypasses the network/serialization stack entirely for nodes running together, while still presenting each as a distinct node in the computation graph for introspection and communication with nodes in other processes. Published benchmarking of a camera-processing pipeline on an Odroid-XU4 found a median end-to-end processing time of 28.7 ms when nodes ran as stand-alone executables, 28.4 ms when composed without intra-process communication, and 20.7 ms when composed with intra-process communication enabled, with the intra-process case also showing a narrower timing distribution, illustrating the latency benefit composition can provide for tightly-coupled processing pipelines. [Unverified: the magnitude of this benefit is workload- and hardware-specific and should not be assumed to generalize uniformly across all node compositions.] [emergentmind](https://www.emergentmind.com/topics/ros2)

**Security (SROS2 / DDS-Security)**

ROS 2 incorporates a security framework (SROS2) built atop the DDS-Security specification, providing authentication, access control, and encryption for inter-node communication—a capability with no direct equivalent in ROS 1's architecture, and particularly relevant for multi-robot or networked deployments where communication may traverse untrusted network segments.

**Managed Node Lifecycle**

ROS 2 introduces an optional formal node lifecycle (unconfigured → inactive → active → finalized states, with defined transitions), allowing supervisory software to deterministically bring nodes up, activate/deactivate them, and shut them down in a coordinated, predictable sequence—addressing a gap in ROS 1 where node startup/shutdown ordering was not formally managed by the framework itself.

### Worked Example: RMW Selection Trade-off for a Modular Robot Fleet

Consider deploying the per-module ROS 2 computation graph described for modular robot control (the `neighbor_sensing_node`, `gradient_propagation_node`, `local_move_decision_node` stack referenced under the ROS computation graph coverage) across a 40-module fleet with resource-constrained onboard computers.

**Consideration 1 — Discovery overhead at scale**: With 40 modules each running several nodes, DDS's default peer-to-peer discovery (all participants broadcasting to all others) can generate substantial discovery traffic as module count grows. A discovery-server-based DDS configuration (a designated participant that other nodes register with, reducing broadcast traffic) or a non-DDS RMW implementation with lighter discovery overhead may be preferable at this scale over the fully decentralized default. [Inference: the specific threshold at which discovery overhead becomes a practical concern depends on network conditions, DDS implementation, and configuration, and should be validated empirically for a given deployment rather than assumed from module count alone.]

**Consideration 2 — QoS tuning for local-only communication**: Because each module's `neighbor_sensing_node` only needs to communicate with graph-adjacent modules (matching the communication topology constraint described generally for distributed modular robot control), QoS policies and DDS domain/partition configuration can be scoped to limit discovery and data traffic to physically-relevant neighbors rather than broadcasting fleet-wide, reducing both network load and the risk of a module inadvertently subscribing to a non-adjacent module's topic.

**Consideration 3 — RMW implementation choice**: A commercial DDS implementation (e.g., RTI Connext) might be selected for the safety-critical `local_move_decision_node`'s connectivity-check service calls, where certified real-time behavior matters, while a lighter open-source implementation (Cyclone DDS) suffices for less critical logging or diagnostic topics—illustrating that RMW's pluggability allows implementation choice to be tuned per deployment need rather than fixed system-wide by the framework.

### Related Topics

- ROS computation graph: nodes, topics, services, and actions
- Quality-of-service (QoS) policy design and tuning
- SROS2 security framework and DDS-Security
- Managed node lifecycle and deterministic startup sequencing
- Composable nodes and intra-process communication
- Real-time executor design and callback group scheduling
- Distributed control architectures for modular robots
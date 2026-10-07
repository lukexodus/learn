## ROS2 Architecture and DDS Communication


### Architectural Overview

ROS 2 is structured as a layered stack that deliberately separates application-level robotics logic from the underlying network transport, in contrast to ROS 1's centralized, bespoke communication model. Unlike ROS 1, which utilized a bespoke and centrally managed protocol, ROS 2 decouples high-level framework logic from low-level mechanisms of discovery, matching, and transport.

The stack, from application down to wire, is composed of:

1. **User application code** — nodes written against the ROS Client Library (RCL) and its language-specific bindings (`rclcpp`, `rclpy`).
2. **RCL (ROS Client Library)** — defines endpoints (publishers, subscriptions, service clients, service servers) and exposes the programming model developers write against.
3. **RMW (ROS Middleware Interface)** — an abstraction and translation layer between the RCL and the underlying middleware implementation.
4. **Concrete middleware implementation** — DDS vendors (Fast DDS, Cyclone DDS, Connext, GurumDDS) or, more recently, non-DDS alternatives such as Zenoh.

### The Role of the RMW Abstraction Layer

The RMW interface exists specifically to prevent vendor lock-in and allow the same ROS 2 application code to run over different underlying transports without modification.

The ROS middleware interface acts as an abstraction layer between ROS 2 applications and the underlying DDS implementation. It provides a unified interface that simplifies the development process and allows seamless switching between different DDS implementations without code changes.

This design enables various external implementations, such as eProsima Fast DDS, Eclipse Cyclone DDS, or Zenoh, to integrate seamlessly beneath a uniform application programming interface. This approach delegates connectivity and reliability management to the middleware while preserving a consistent programming model.

At the RCL layer, endpoints correspond to publishers, subscriptions, service clients, and service servers, which the RMW interface layer maps to concrete middleware constructs such as DDS DataWriter/DataReader entities or Zenoh publishers, subscribers, queriers, and queryables. Through this mapping, endpoints function as event-generating entities within the middleware layer, triggering RCL callbacks upon entity readiness propagated via the WaitSet in the RMW layer, thereby enabling reactive execution in ROS 2 applications.

In practice, the concrete middleware implementation is selected through the `RMW_IMPLEMENTATION` environment variable, and ROS 2 uses the associated shared library to handle all wire-level communication.

### DDS Fundamentals

DDS (Data Distribution Service) is a standardized publish-subscribe middleware designed for distributed, real-time, and safety-critical systems. DDS uses the Quality of Service (QoS) profile to provide real-time communication, scalability, performance enhancement, and security benefits to ensure efficient and reliable data exchange in a decentralized manner.

Topic-based matching is central to how DDS establishes communication paths: the middleware forms logical associations between endpoints based on matching topic names and type definitions. Each endpoint operates under QoS policies that govern reliability, durability, and delivery semantics, and maintains internal state as required to realize these QoS guarantees. Each endpoint is instantiated within a specific OS process and assigned a unique identifier within the middleware domain.

### QoS Policies

Quality of Service in ROS 2 is a set of policies that define how nodes communicate data between themselves, allowing developers to fine-tune the behavior of ROS 2 communication to meet the specific needs of their applications. QoS policies address various aspects of data communication, including history, depth, reliability, durability, deadline, lifespan, liveliness, and lease duration.

| Policy | Purpose | Practical Use Case |
| --- | --- | --- |
| **Reliability** | Determines whether the middleware guarantees message delivery | Reliable for control commands; Best Effort for high-rate sensor streams |
| **History / Depth** | Defines the number of past data samples that a subscriber can access | Bounding memory for late-joining subscribers |
| **Durability** | Whether late-joining subscribers receive previously published data | Transient-local for static configuration/map data |
| **Deadline** | Maximum expected interval between successive samples | Detecting a stalled sensor publisher |
| **Liveliness** | Whether a publisher is still considered active | Fault detection in safety-critical nodes |
| **Lifespan** | How long a sample remains valid after publication | Discarding stale sensor readings |
| **Lease Duration** | Time window in which liveliness must be reasserted | Paired with the Liveliness policy for timeout behavior |

The Reliability policy carries a concrete real-time trade-off that is one of the most frequently tested design decisions in ROS 2 systems:

Reliable: the publisher demands an acknowledgment (ACK) from the subscriber, and if a packet drops, it is retransmitted — this increases latency and network traffic. Best Effort: the publisher sends data once ("fire and forget") with no ACKs required. Best Effort is the appropriate choice for high-frequency sensor streams, such as a 60Hz LiDAR point cloud or a 1000Hz IMU, because if an IMU packet drops, retransmitting it 10ms later is useless — and potentially dangerous — since the robot has already moved by the time the retransmission would arrive; the newest data is what's needed, not the missing data.

A further architectural constraint on ordering guarantees is built directly into the RMW contract rather than exposed as a QoS knob:

There is no QoS setting that affects the order messages may be received — instead an RMW implementation must implement the same behavior as DDS. Once a subscriber takes a message from the RMW implementation it must not be allowed to take an earlier message from the same publisher. If the connection is Reliable, newer messages should be kept in the History until all older messages are received; a Best Effort connection should drop an older message if a subscriber has taken a newer one.

For teams that want to defer entirely to vendor-level configuration rather than the ROS 2 API surface, a system-default escape hatch exists: developers can use the `rmw_qos_profile_system_default` QoS profile, which delegates the responsibility of the QoS machinery to the underlying DDS vendor, allowing DDS vendor tools to configure QoS settings directly.

### Architecture Diagram

```mermaid
flowchart TB
    subgraph App["Application Layer"]
        N1[Node A: rclcpp/rclpy]
        N2[Node B: rclcpp/rclpy]
    end

    subgraph RCL["RCL - ROS Client Library"]
        P1[Publisher Endpoint]
        S1[Subscription Endpoint]
        C1[Service Client]
        C2[Service Server]
    end

    subgraph RMW["RMW - ROS Middleware Interface"]
        Q[QoS Negotiation and Matching Logic]
        W[WaitSet: readiness events to RCL callbacks]
    end

    subgraph MW["Concrete Middleware Implementation - selected via RMW_IMPLEMENTATION"]
        direction LR
        M1[eProsima Fast DDS]
        M2[Eclipse Cyclone DDS]
        M3[RTI Connext DDS]
        M4[Eclipse Zenoh - non-DDS alternative]
    end

    N1 --> P1
    N2 --> S1
    N1 --> C1
    N2 --> C2

    P1 --> RMW
    S1 --> RMW
    C1 --> RMW
    C2 --> RMW

    RMW --> M1
    RMW --> M2
    RMW --> M3
    RMW --> M4

    M1 -.DataWriter/DataReader RTPS.-> Network[(Network / Discovery Domain)]
    M2 -.DataWriter/DataReader RTPS.-> Network
    M3 -.DataWriter/DataReader RTPS.-> Network
    M4 -.Zenoh pub/sub, queryables.-> Network
```

### Security: DDS-Security and SROS2

The DDS-Security specification provides mTLS authentication, payload encryption, and per-node access control without a central auth server via SROS2. This decentralized security model is consistent with DDS's broader decentralized discovery architecture, but it is not free: SROS2 adds 0.5 to 2 ms per hop, a measurable overhead that must be budgeted for in latency-sensitive control loops.

### Real-Time Behavior and Determinism

Achieving deterministic, real-time behavior in ROS 2 depends on more than middleware choice alone. While executors, QoS policies, and PREEMPT_RT integration improve predictability, end-to-end determinism depends on OS configuration, DDS vendor, and executor design — meaning real-time guarantees are a property of the whole deployed system, not a single configuration flag.

**[Inference]** Because determinism depends jointly on OS scheduling, DDS vendor implementation details, and executor design, teams should expect to validate real-time behavior empirically on their specific deployment stack rather than assuming it transfers from benchmark figures published for a different hardware/OS/vendor combination.

### Emerging Alternative: rmw_zenoh

A significant recent development addresses a longstanding DDS limitation around multicast-based discovery in WAN and cloud-connected deployments.

`rmw_zenoh` is an experimental RMW implementation using the Eclipse Zenoh protocol instead of DDS, offering dramatically simpler configuration for cloud-connected and WAN-routed robot deployments — addressing a key limitation of traditional DDS multicast discovery. As of the most recent documented ROS 2 LTS release (Jazzy Jalisco, supported until 2029), this remains an alternative RMW option rather than a replacement for the DDS-based default.

**[Unverified]** Whether Zenoh-based RMW implementations will eventually supersede DDS as the default transport for cloud/fleet-scale deployments, versus remaining a specialized alternative for WAN scenarios, is not yet established in current documentation.

### Network-Layer QoS Limitations

DDS's application-level QoS model does not automatically map onto network-layer QoS mechanisms used by routers and switches, which creates a gap for deployments needing end-to-end traffic prioritization.

ROS 2 lacks an API to specify Differentiated Services (DS)-based QoS for publishers and subscriptions; the DSCP value in their flows is therefore set to 0x00 (default forwarding), even though DDS itself provides a Transport Priority QoS policy to specify DS-based QoS. A further complication is that intermediate routers can reset or alter the DSCP value within flows, undermining end-to-end prioritization guarantees even where they are configured.

### Practical Vendor Selection Considerations

| Vendor | Notes |
| --- | --- |
| eProsima Fast DDS | Common default in many ROS 2 distributions; broad community support |
| Eclipse Cyclone DDS | Frequently used alternative default; noted for straightforward configuration |
| RTI Connext DDS | Commercial-grade, used in safety-critical and certified deployments |
| GurumDDS | Additional vendor option supported by the RMW abstraction |
| Eclipse Zenoh (via rmw_zenoh) | Non-DDS alternative targeting WAN/cloud deployment simplicity |

Avoiding vendor lock-in allows roboticists to optimize for specific deployment hardware — for example, selecting a vendor with better resource-constrained performance for embedded platforms versus one with stronger WAN traversal for cloud-connected fleets.

**Related Topics / Next Steps:**

- QoS policy matching rules and publisher/subscriber compatibility semantics
- SROS2 security architecture: certificate provisioning and access control governance
- Executor models and callback scheduling in ROS 2 (single-threaded vs. multi-threaded executors)
- PREEMPT_RT kernel integration for deterministic real-time performance
- micro-ROS for microcontroller-class deployments
- DDS discovery mechanisms at scale (multicast vs. discovery servers)
- rmw_zenoh configuration and WAN-routed fleet deployment patterns
- Open-RMF and multi-robot fleet management atop ROS 2 middleware
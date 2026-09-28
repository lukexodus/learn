## ROS2 Design Goals and Architecture


### Definition

ROS 2's design goals refer to the explicit set of requirements Open Robotics and the broader community established to guide a ground-up redesign of ROS, targeting production robotics, multi-robot systems, real-time control, and cross-platform deployment. Its architecture is the concrete layered system of abstractions — built on DDS as the communication substrate — that realizes these goals.

### Primary Design Goals

**Production readiness**

Move beyond ROS 1's research-lab origins toward requirements suitable for commercial products: reliability, testability, and long-term maintainability.

**Multi-robot support**

Enable multiple robots (and multiple independent ROS graphs) to coexist and communicate on the same network without the centralized-master constraints of ROS 1.

**Real-time capability**

Support deterministic, bounded-latency execution paths suitable for control loops, by relying on real-time-capable DDS implementations and careful design of the client library's execution model (avoiding unnecessary dynamic memory allocation in critical paths, for example).

**Small and embedded platform support**

Extend ROS beyond Linux workstations to microcontrollers and RTOS targets (realized via micro-ROS) and to Windows and macOS (realized via the cross-platform `rcl`/`rmw` design).

**Security**

Provide authentication, access control, and encryption as first-class, standardized capabilities rather than requiring bespoke solutions per deployment (realized via SROS2 and DDS-Security).

**Flexible communication guarantees**

Allow per-topic configuration of communication behavior (reliable vs. best-effort delivery, message history depth, durability for late-joining subscribers) rather than a single fixed transport behavior for all data.

**Modularity and vendor independence**

Avoid locking the framework to a single implementation of any given layer (e.g., support multiple DDS vendors, multiple client language bindings) through clean abstraction boundaries.

### Layered Architecture

ROS 2's architecture is organized as a set of layers, each building on the one beneath it:

```mermaid
graph TB
    A[User Application Code] --> B["rclcpp / rclpy<br/>(Language-Specific Client Libraries)"]
    B --> C["rcl<br/>(Common ROS Client Library, written in C)"]
    C --> D["rmw<br/>(ROS Middleware Interface - abstract API)"]
    D --> E["rmw Implementation<br/>(e.g. rmw_fastrtps, rmw_cyclonedds)"]
    E --> F["DDS / RTPS Implementation<br/>(Fast DDS, Cyclone DDS, Connext, etc.)"]
    F --> G["Network Transport<br/>(UDP/IP typically)"]
```

**Application layer**

User-written nodes containing robot-specific logic (drivers, algorithms, planners).

**Client library layer (`rclcpp`, `rclpy`, `rclc`, etc.)**

Language-specific APIs that developers use directly. `rclcpp` (C++) and `rclpy` (Python) are the most widely used; `rclc` targets constrained/embedded environments. Each language client library wraps the common `rcl` layer, ensuring consistent behavior across languages.

**`rcl` (ROS Client Library)**

A language-agnostic C library implementing core ROS concepts (node lifecycle, topic/service/action mechanics, parameter handling, graph introspection) exactly once, so that language-specific client libraries do not each reimplement this logic independently and risk behavioral divergence.

**`rmw` (ROS Middleware Interface)**

An abstract API that decouples `rcl` from any specific middleware implementation. This is the layer that makes ROS 2 middleware-agnostic: swapping the underlying DDS vendor requires only swapping the `rmw` implementation, not changing application code.

**`rmw` implementations**

Concrete bindings to specific DDS (or DDS-like) implementations — for example `rmw_fastrtps_cpp` (eProsima Fast DDS, the historical default), `rmw_cyclonedds_cpp` (Eclipse Cyclone DDS), and vendor implementations such as RTI Connext. [Inference] The specific default `rmw` implementation has varied across ROS 2 distributions; consult the documentation for the distribution in use to confirm the current default.

**DDS/RTPS layer**

The actual publish-subscribe transport, implementing the DDS specification (or the underlying RTPS wire protocol) for discovery, serialization, and message delivery.

### Quality of Service (QoS)

A central architectural feature enabled by DDS is per-topic **QoS policies**, allowing communication behavior to be tuned to the nature of the data rather than using one-size-fits-all delivery semantics.

| QoS Policy | Options | Typical Use Case |
| --- | --- | --- |
| Reliability | Reliable / Best Effort | Reliable for commands and critical state; best-effort for high-rate sensor streams (e.g., raw camera frames) where late data is useless |
| Durability | Volatile / Transient Local | Transient local for late-joining subscribers to receive the last published message (e.g., a static map) |
| History | Keep Last (N) / Keep All | Keep Last with small depth for high-frequency streams; Keep All when no message can be dropped |
| Deadline | Duration-based | Detecting when expected periodic data fails to arrive within a bound |
| Liveliness | Automatic / Manual | Detecting node or publisher failure |

Publisher and subscriber QoS profiles must be **compatible** for communication to occur; for example, a "best effort" publisher generally cannot connect to a subscriber that strictly requires "reliable" delivery, since the DDS layer treats this as an incompatible QoS match.

### Node Composition and Lifecycle

**Component-based composition**: ROS 2 supports running multiple nodes within a single process (intra-process composition), which avoids serialization/deserialization and inter-process communication overhead when nodes are co-located, improving latency for tightly coupled pipelines.

**Lifecycle (managed) nodes**: Nodes can optionally implement a formal state machine — `Unconfigured → Inactive → Active → Finalized` — with well-defined transition callbacks (`on_configure`, `on_activate`, `on_deactivate`, `on_cleanup`, `on_shutdown`). This provides deterministic startup/shutdown ordering across a system, which is particularly valuable in production deployments where uncoordinated node startup can cause transient errors.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
    Unconfigured --> Finalized: shutdown
    Finalized --> [*]
```

### Security Architecture (SROS2)

ROS 2 security builds on **DDS-Security**, providing:

- **Authentication**: verifying node identity via X.509 certificates.
- **Access control**: governance and permissions files specifying which nodes may publish/subscribe to which topics.
- **Encryption**: securing message payloads and discovery traffic.

`SROS2` provides tooling to generate keystores, certificates, and security policy files, integrating this DDS-Security machinery into standard ROS 2 workflows.

### Executors and Concurrency Model

ROS 2 introduces the concept of an **executor**, which manages how callbacks (subscriptions, timers, services, actions) are scheduled and invoked on available threads. The default `SingleThreadedExecutor` processes callbacks one at a time; a `MultiThreadedExecutor` allows concurrent callback execution across a thread pool. Callback groups (`MutuallyExclusive` or `Reentrant`) give fine-grained control over which callbacks may run concurrently, relevant for correctly handling shared state.

### Key Points

- ROS 2's design goals — production readiness, multi-robot support, real-time capability, embedded platform support, security, and flexible QoS — directly address ROS 1's documented architectural limitations.
- The layered architecture (`rclcpp`/`rclpy` → `rcl` → `rmw` → DDS implementation) isolates application code from any specific middleware vendor, enabling vendor swapping without changing user code.
- QoS policies are a first-class architectural feature inherited from DDS, allowing per-topic tuning of reliability, durability, and history semantics.
- Lifecycle nodes provide a formal state machine for deterministic node startup/shutdown, addressing production reliability requirements absent in ROS 1.
- Security is built on the DDS-Security standard via the SROS2 tooling layer, rather than being a ROS-specific invention.

### Conclusion

ROS 2's architecture is best understood as a direct engineering response to a specific list of design goals, with nearly every major structural feature — the `rmw` abstraction, QoS profiles, lifecycle nodes, SROS2 security — traceable to one of those stated goals rather than being an arbitrary implementation choice. Understanding this goals-to-architecture mapping clarifies why ROS 2 introduces additional complexity relative to ROS 1: that complexity is the direct cost of meeting requirements (real-time behavior, multi-robot operation, security, embedded support) that ROS 1 was never designed to satisfy.

### Related Topics

- DDS (Data Distribution Service) Fundamentals and RTPS Wire Protocol
- QoS Policy Compatibility and Common Profiles (Sensor Data, Services, Parameters)
- ROS 2 Executors, Callback Groups, and Multi-Threading
- Node Composition and Intra-Process Communication
- SROS2 Security Configuration and Keystore Management
- micro-ROS Architecture for Microcontroller Targets
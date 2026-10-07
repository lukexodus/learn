## Distributed and Networked Robot Architectures


### Overview

Distributed and networked robot architectures organize robotic computation, sensing, and control across multiple interconnected processing nodes rather than a single monolithic controller. This spans single-robot systems where subsystems (sensing, planning, actuation) run as separate communicating processes/nodes, and multi-robot systems where several physical robots coordinate over a network. From a Verification & Validation (V&V) perspective, distribution introduces failure modes absent from single-process systems — message loss, ordering violations, clock skew, and partial failures — that require dedicated test strategies beyond those used for monolithic control software.

### Motivations for Distribution

- **Modularity**: independent development, testing, and replacement of subsystems (e.g., swapping a perception module without touching motor control).
- **Computational offloading**: heavy processing (e.g., deep-learning inference, SLAM) run on more capable hardware, potentially off-board.
- **Fault isolation**: a crash in one node need not bring down the entire system, if designed correctly.
- **Multi-robot coordination**: fleets of robots sharing state, tasks, or maps.

### Middleware Architectures

**Publish-Subscribe Messaging** is the dominant pattern in modern robotics middleware, decoupling data producers from consumers via named topics.

```mermaid
flowchart LR
    subgraph Nodes
        SENS[Sensor Driver Node] -->|Publishes /scan| BUS((Message Bus))
        BUS -->|Subscribes /scan| PERC[Perception Node]
        PERC -->|Publishes /obstacles| BUS
        BUS -->|Subscribes /obstacles| PLAN[Planner Node]
        PLAN -->|Publishes /cmd_vel| BUS
        BUS -->|Subscribes /cmd_vel| MOT[Motor Controller Node]
    end
```

- **ROS 1** (Robot Operating System): centralized master-based discovery, TCP/UDP-based topic transport (TCPROS/UDPROS). [Unverified] ROS 1 is widely reported to be in a maintenance/end-of-life phase as of recent years in favor of ROS 2, but current lifecycle status should be checked against the official ROS documentation for the most up-to-date support timeline.
- **ROS 2**: built on DDS (Data Distribution Service), providing decentralized discovery (no single master point of failure), configurable Quality of Service (QoS) policies (reliability, durability, history depth), and support for real-time-capable communication.
- **DDS** (used directly or underlying ROS 2): a standardized pub-sub middleware with fine-grained QoS control, widely used in defense and industrial contexts requiring deterministic, high-reliability messaging.
- **ZeroMQ / custom sockets**: lightweight alternatives for simpler or resource-constrained distributed systems, at the cost of needing to hand-build discovery, serialization, and QoS semantics.

### Quality of Service (QoS) Considerations

QoS policies determine how the middleware handles delivery guarantees, which directly affects system correctness under network stress:

| QoS Dimension | Options | V&V Relevance |
| --- | --- | --- |
| Reliability | Best-effort vs. Reliable (retransmission) | Determines whether dropped messages are silently lost or retried — safety-critical commands typically require Reliable |
| Durability | Volatile vs. Transient-local (late-joiner receives last message) | Affects whether a late-starting node has access to prior state |
| History | Keep-last(N) vs. Keep-all | Affects buffering behavior under burst traffic or slow subscribers |
| Deadline | Maximum expected inter-message period | Enables automatic detection of a node failing to publish on schedule |

[Inference] Mismatched QoS settings between a publisher and subscriber (e.g., a Best-effort publisher paired with a Reliable-only subscriber) is a common source of silent communication failure that is difficult to detect without explicit QoS-compatibility testing, since no error may be raised — the connection simply does not form.

### Distributed System Failure Modes

- **Network partition**: nodes become unable to communicate, potentially causing divergent state (e.g., two robots independently claiming the same task).
- **Message reordering/loss**: particularly relevant over unreliable transports (UDP, wireless links); out-of-order sensor data can corrupt state estimation if not timestamped and buffered correctly.
- **Clock skew**: distributed nodes without synchronized clocks (e.g., via NTP or PTP) can produce inconsistent timestamps, breaking time-dependent fusion or causality assumptions.
- **Partial failure**: one node crashes or hangs while others continue operating, potentially leaving the system in an inconsistent or unsafe state if not explicitly handled (e.g., a planner continuing to command motion after losing its perception feed).
- **Bandwidth saturation**: high-volume data (e.g., raw camera streams) competing with low-latency control messages on a shared network link.

### Multi-Robot Coordination Architectures

- **Centralized**: a single coordinator (or fleet manager) assigns tasks and resolves conflicts — simple to reason about and verify, but represents a single point of failure and a scalability bottleneck.
- **Decentralized**: robots communicate peer-to-peer and negotiate tasks/behaviors without central authority (e.g., market-based task allocation, consensus algorithms) — more robust to individual node failure, but significantly harder to verify globally since correctness is an emergent property of local interactions.
- **Hierarchical**: combines centralized high-level coordination (e.g., regional task assignment) with decentralized local execution (e.g., local collision avoidance between nearby robots).

```mermaid
flowchart TD
    subgraph Centralized
        C1[Fleet Manager] --> R1[Robot 1]
        C1 --> R2[Robot 2]
        C1 --> R3[Robot 3]
    end
    subgraph Decentralized
        D1[Robot 1] <--> D2[Robot 2]
        D2 <--> D3[Robot 3]
        D1 <--> D3
    end
```

### V&V Strategies for Distributed Robot Systems

- **Fault injection testing**: deliberately introduce dropped messages, added latency, node crashes, and clock skew (e.g., via network emulation tools) to verify the system degrades safely rather than failing silently.
- **Timing and latency profiling**: measure end-to-end message latency across the full pipeline under realistic network load, not just isolated node benchmarks.
- **Message contract/schema validation**: verify that message definitions (topic names, data types, units) are consistent across all publishers and subscribers — a common integration bug source when nodes are developed independently.
- **Replay-based regression testing**: record real sensor/message traffic (e.g., ROS bag files) and replay it against updated software versions to detect behavioral regressions without requiring live hardware.
- **Chaos/partition testing for multi-robot fleets**: verify that decentralized coordination logic converges to a safe, consistent state after a simulated network partition heals, and does not leave robots with conflicting task assignments.

[Unverified] The specific tools and emulation techniques available for fault injection (e.g., network namespace manipulation, dedicated chaos-engineering frameworks) vary by platform and middleware, and the most appropriate choice should be evaluated against the specific middleware and deployment environment in use.

**Next Steps**

- ROS 2 Architecture and DDS Quality of Service Deep Dive
- Fault Injection and Chaos Testing for Robotic Middleware
- Multi-Robot Task Allocation Algorithms (Market-Based, Consensus)
- Time Synchronization in Distributed Robotic Systems (NTP/PTP)
- Recording and Replay-Based Regression Testing (Bag Files)
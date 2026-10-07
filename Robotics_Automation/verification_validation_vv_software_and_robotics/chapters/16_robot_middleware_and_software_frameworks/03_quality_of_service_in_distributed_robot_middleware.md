## Quality of Service in Distributed Robot Middleware

### Overview

Quality of Service (QoS) in distributed robot middleware refers to a set of configurable policies that govern how messages are delivered between communicating nodes — reliability guarantees, buffering behavior, delivery timing, and late-joiner handling. Introduced as a per-topic capability in ROS 2 (absent in ROS 1's simpler always-reliable-TCP model) and inherited from the underlying DDS (Data Distribution Service) standard, QoS lets each communication link be tuned to its actual requirements rather than forcing every message onto a single delivery policy. For Verification & Validation (V&V), QoS is a first-class correctness concern: two nodes with incompatible QoS settings can fail to connect at all, silently, with no application-level error.

### Why QoS Exists

Different data streams in a robot have fundamentally different delivery requirements. A high-rate camera feed can tolerate occasional dropped frames in exchange for low latency and reduced network load, while a safety-critical emergency-stop command cannot tolerate any silent loss. A single fixed delivery policy for all traffic forces every stream into a one-size-fits-all trade-off; per-topic QoS instead lets each publisher-subscriber pair negotiate the policy appropriate to its data.

### Core QoS Policies

**Reliability**

- **Best Effort**: messages are sent without retransmission guarantees; a dropped message is simply lost. Lower overhead, lower latency.
- **Reliable**: the middleware guarantees delivery via acknowledgment and retransmission, at the cost of additional latency and bandwidth under lossy network conditions.

**Durability**

- **Volatile**: only messages published after a subscriber joins are delivered; a late-joining subscriber receives nothing from before it connected.
- **Transient Local**: the publisher retains the last N messages so that a late-joining subscriber immediately receives recent state (e.g., a robot's current configuration or a static map) without needing to wait for the next publish cycle.

**History**

- **Keep Last(N)**: only the most recent N messages are buffered; older messages are discarded once the buffer is full.
- **Keep All**: every message is retained (up to resource limits) — rarely appropriate for high-rate streams, since it can lead to unbounded memory growth if a subscriber falls behind.

**Deadline**

- Specifies the maximum expected period between successive messages on a topic, allowing the middleware (or application) to detect automatically when a publisher fails to publish on schedule.

**Lifespan**

- Specifies how long a message remains valid after publication; expired messages are not delivered to late-arriving processing, useful for time-sensitive data (e.g., a sensor reading that would be meaningless if delivered after too long a delay).

```mermaid
flowchart TD
    subgraph Publisher["Publisher QoS Profile"]
        P_REL[Reliability: Reliable]
        P_DUR[Durability: Transient Local]
        P_HIST[History: Keep Last 10]
    end
    subgraph Subscriber["Subscriber QoS Profile"]
        S_REL[Reliability: Reliable]
        S_DUR[Durability: Transient Local]
        S_HIST[History: Keep Last 5]
    end
    Publisher -->|Compatible - Connection Forms| MATCH{QoS Compatibility Check}
    Subscriber --> MATCH
    MATCH -->|Match| CONN[Topic Connection Established]
```

### QoS Compatibility Rules

Not every combination of publisher and subscriber QoS settings is compatible. As a general rule, a subscriber requesting a *stricter* guarantee than the publisher offers will fail to connect:

| Publisher Setting | Subscriber Setting | Result |
| --- | --- | --- |
| Best Effort | Best Effort | Compatible |
| Reliable | Best Effort | Compatible (subscriber accepts a weaker guarantee) |
| Best Effort | Reliable | **Incompatible** — subscriber demands a guarantee the publisher does not provide |
| Volatile | Volatile | Compatible |
| Transient Local | Volatile | Compatible |
| Volatile | Transient Local | **Incompatible** — subscriber expects historical data the publisher does not retain |

**Key Points**

- An incompatible QoS pairing typically produces **no explicit error** — the two endpoints simply never establish a connection, and no messages flow. This makes QoS mismatches a notoriously silent failure mode.
- QoS is configured independently per topic, so a single node can simultaneously use Reliable/Transient Local for one topic (e.g., a static map) and Best Effort/Volatile for another (e.g., a raw video stream).

### Common QoS Profiles by Use Case

| Use Case | Reliability | Durability | History | Rationale |
| --- | --- | --- | --- | --- |
| Raw camera/LiDAR stream | Best Effort | Volatile | Keep Last (small N) | High rate; occasional drops acceptable; low latency preferred over completeness |
| Robot state/odometry | Reliable | Volatile | Keep Last (small N) | Downstream control depends on this; drops should be minimized |
| Static map or URDF description | Reliable | Transient Local | Keep Last (1) | Late-joining nodes need immediate access without waiting for republish |
| Safety-critical command (e.g., e-stop) | Reliable | Volatile | Keep Last (1) | Delivery must be guaranteed; historical values are irrelevant |
| Parameter/configuration updates | Reliable | Transient Local | Keep Last (1) | Late joiners need current configuration state immediately |

[Inference] Selecting Best Effort for a safety-relevant topic is a plausible root cause of intermittent, hard-to-reproduce command loss in field testing, since the failure is probabilistic and network-condition-dependent rather than deterministic, making it easy to miss in low-traffic bench testing and only surface under real network load.

### V&V Strategies for QoS-Dependent Systems

- **Static QoS audit**: for every safety- or timing-critical topic, explicitly review and document the intended QoS profile and verify the actual configured profile in code matches it — QoS mismatches are a configuration-drift risk as codebases evolve.
- **Connection-formation testing**: use middleware introspection tools to verify that all expected publisher-subscriber pairs actually establish a connection at system startup, rather than assuming a topic name match guarantees connectivity.
- **Network stress testing under Reliable QoS**: verify that Reliable delivery's retransmission behavior does not introduce unacceptable latency under degraded network conditions (packet loss, high latency links), since "reliable" does not mean "instant."
- **Late-joiner testing**: for topics using Transient Local durability, explicitly test the scenario where a subscriber node starts after the publisher and verify it receives the expected historical state.
- **Deadline violation testing**: where Deadline QoS is used, deliberately induce a publisher delay exceeding the configured deadline and verify the expected fault-handling behavior (e.g., a monitoring node flags the missed deadline) actually triggers.

**Next Steps**

- DDS Discovery and Network Configuration for Robot Fleets
- Designing QoS Profiles for Safety-Critical Robotic Topics
- Middleware Introspection and Diagnostic Tooling
- Network Fault Injection Testing for Distributed Robot Systems
- Deadline and Liveliness QoS Policies for Fault Detection
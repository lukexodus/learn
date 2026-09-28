## Latency, Bandwidth, and Determinism Requirements

### Overview

Selecting and designing industrial communication networks requires quantifying three distinct performance characteristics — latency, bandwidth, and determinism — each governed by different physical and architectural constraints. Confusing these properties is a common source of poor network design in Industry 4.0 deployments, since a network can be low-latency but non-deterministic, or high-bandwidth but unsuitable for real-time control.

### Defining the Three Properties

**Key Points**

- **Latency**: The time delay between a signal being sent and received (or a stimulus and the corresponding response). Usually measured in milliseconds (ms) or microseconds (µs) for industrial contexts.
- **Bandwidth**: The maximum data throughput capacity of a link, measured in bits per second (e.g., Mbps, Gbps). High bandwidth does not imply low latency — a satellite link can have enormous bandwidth but latency measured in hundreds of milliseconds.
- **Determinism**: The guarantee that latency remains within a bounded, predictable range on every cycle — i.e., low **jitter** (variance in latency). A network can have acceptable average latency but be non-deterministic if occasional packets are significantly delayed, which is often more damaging to control loop stability than a higher-but-consistent latency.

$\text{Jitter} = \max(\text{Latency}) - \min(\text{Latency})$ over a defined observation window.

### Why Determinism Matters More Than Raw Speed for Control

**Key Points**

- Closed-loop control systems (e.g., PID control of motor position) execute at a fixed cycle time; each cycle must receive fresh sensor data and deliver an updated actuator command within that window, or the control loop's stability margin degrades.
- A single late packet in a motion control loop can cause a servo drive to briefly operate on stale data, producing mechanical jerk, following error, or in severe cases, a safety fault/trip.
- This is why industrial protocols emphasize **worst-case latency and jitter bounds** as the primary specification, rather than average or best-case throughput — a metric more familiar from IT/enterprise networking.

### Typical Requirements by Application Class

| Application | Cycle Time | Jitter Tolerance | Bandwidth Need |
| --- | --- | --- | --- |
| Motion control / servo drives | 31.25 µs – 1 ms | <1 µs | Low (small, frequent packets) |
| PLC discrete I/O control | 1–10 ms | <10 µs – 1 ms | Low–moderate |
| Process control (temperature, flow loops) | 100 ms – 1 s | Tens of ms acceptable | Low |
| SCADA supervisory polling | 1–10 s | Seconds acceptable | Low–moderate |
| Machine vision (inspection) | N/A (throughput-bound) | Moderate | High (10s–100s of Mbps per camera) |
| Video/AR for remote maintenance | N/A (throughput-bound) | Moderate–high tolerance | High (Mbps range, sustained) |
| IIoT sensor telemetry (condition monitoring) | Seconds to minutes | High tolerance | Low per-device, aggregated can be significant |
| Digital Twin real-time sync | Sub-second to seconds, use-case dependent | Moderate | Variable, depends on data density |

[Inference] Exact cycle-time and jitter figures vary by vendor implementation, controller model, and specific application tuning; the ranges above reflect general industry-typical values rather than a fixed specification applicable to every system.

### Sources of Latency in a Network Path

```mermaid
graph LR
    A[Sensor/Device] -->|Propagation delay| B[Transmission medium]
    B -->|Processing delay| C[Switch/Router]
    C -->|Queuing delay| D[Next hop or destination]
    D -->|Serialization delay| E[Controller/PLC processing]
    E --> F[Application-layer response]
```

- **Propagation delay**: Time for the signal to physically traverse the medium (negligible for copper/fiber over short industrial distances, but non-trivial over long-haul or satellite links).
- **Transmission/serialization delay**: Time to push all bits of a frame onto the wire, dependent on frame size and link speed.
- **Processing delay**: Time a switch/router takes to inspect and forward a frame — store-and-forward switching (buffering the entire frame before forwarding) adds more delay than cut-through switching.
- **Queuing delay**: Time a frame waits in a switch's buffer due to congestion — this is the primary source of *jitter* in shared, non-deterministic networks, since queue depth varies with instantaneous traffic load.
- **Application/processing delay**: Time for the receiving device's software/firmware stack to parse the frame and generate a response.

### How Different Network Classes Address Determinism

| Approach | Mechanism | Determinism Level |
| --- | --- | --- |
| Best-effort Ethernet/Wi-Fi | CSMA/CD or CSMA/CA, no reserved bandwidth | None guaranteed; queuing delay unbounded under load |
| QoS-prioritized (802.1p/DSCP) | Priority queuing, higher-priority traffic served first | Improved but not hard-guaranteed; still shares medium |
| TDMA-based (EtherCAT, SERCOS III, PROFINET IRT) | Fixed time slots per cycle, no contention | Hard real-time, sub-microsecond jitter achievable |
| TSN (IEEE 802.1Qbv Time-Aware Shaper) | Scheduled gating windows on standard Ethernet | Hard real-time on unmodified Ethernet hardware |
| Circuit-switched/dedicated link | Physically or logically isolated path | Deterministic by construction, but inflexible/costly |

### Bandwidth Planning Considerations

**Key Points**

- Aggregate bandwidth requirements must account for **all** traffic sharing a link or switch backplane, not just the largest individual flow — a common design error is sizing a network for one camera's data rate while ignoring cumulative load from a dozen cameras on the same switch uplink.
- **Broadcast/multicast traffic** (common in industrial protocols using publish-subscribe patterns) can consume disproportionate bandwidth if not properly scoped with VLANs or multicast filtering (IGMP snooping), since naive flooding sends every packet to every port.
- Bandwidth headroom should be reserved for diagnostic, firmware update, and commissioning traffic, which can spike well above steady-state operational load.
- For machine vision and video-heavy Industry 4.0 applications (AI-based visual inspection, AR-assisted maintenance), bandwidth — not latency — is typically the binding constraint, shifting network design priorities toward high-throughput switching (often Gigabit or multi-Gigabit backbone) rather than microsecond-level determinism.

### Measuring and Validating Network Performance

| Metric | Typical Measurement Method |
| --- | --- |
| Round-trip latency | ICMP ping (coarse), protocol-specific diagnostic tools (fine-grained) |
| One-way latency | Requires synchronized clocks at both endpoints (e.g., via PTP/IEEE 1588) |
| Jitter | Statistical analysis (min/max/std deviation) of repeated latency samples over time |
| Packet loss | Sustained traffic generation with sequence-number tracking |
| Available bandwidth | Throughput testing tools (e.g., iperf) under controlled load conditions |

[Inference] Standard IT tools like ping and iperf provide useful baseline diagnostics but do not natively measure protocol-specific cycle-time jitter (e.g., EtherCAT's actual process data cycle jitter); dedicated protocol analyzers or vendor diagnostic tools are typically required for true determinism validation in a live industrial network.

### Latency Budget Example: Closed-Loop Control Over a Network

For a control loop with a 1 ms cycle time, the total round-trip latency budget must fit within that window:

$$T_{cycle} \geq T_{sensor\_read} + T_{network\_out} + T_{controller\_compute} + T_{network\_return} + T_{actuator\_write}$$

If `$T_{cycle}$` = 1 ms and controller compute time is fixed at 200 µs, the remaining ~800 µs must be allocated across both network legs and I/O read/write — illustrating why TDMA-based protocols with sub-100 µs network transit times (e.g., EtherCAT) are chosen for tight-cycle applications, while a best-effort network with unpredictable queuing delay could not reliably meet this budget on every cycle.

### Relevance to Digital Twin Synchronization

- A Digital Twin's fidelity — how accurately it reflects the real-time state of the physical asset — is directly bounded by the latency and update rate of its underlying data feed; a twin intended for real-time process monitoring requires a materially different network design than one used for historical/batch analytics.
- Determinism matters less for most Digital Twin *analytics* use cases (which tolerate seconds-level latency) than for the *control* systems the twin may eventually feed back into (e.g., closed-loop optimization) — architects should distinguish between "monitoring twins" (loose latency tolerance) and "control-integrated twins" (requiring the same determinism guarantees as the underlying control loop).

### Related Topics

- IEEE 1588 Precision Time Protocol (PTP) for network-wide clock synchronization
- Time-Sensitive Networking (TSN) Time-Aware Shaper (802.1Qbv) configuration
- Quality of Service (QoS) design in converged IT/OT networks
- Edge computing placement strategies to minimize control-loop latency
- Network capacity planning for machine vision and AI inference workloads
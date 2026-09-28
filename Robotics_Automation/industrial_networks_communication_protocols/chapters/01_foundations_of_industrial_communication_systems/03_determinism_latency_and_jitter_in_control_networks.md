## Determinism, Latency, and Jitter in Control Networks

### Core Definitions

**Key Points**

- **Determinism** describes whether a system's timing behavior is *predictable and guaranteed* — not necessarily fast, but bounded within a known worst case regardless of network load.
- **Latency** is the time delay between an event occurring (e.g., a sensor value changing) and the corresponding response being observed (e.g., a controller output updating).
- **Jitter** is the variation in latency across repeated cycles — the difference between the maximum and minimum observed delay for a periodic transaction.

$$\text{Jitter} = t_{\max} - t_{\min}$$

A network can have low average latency but still be unsuitable for control if jitter is high, because control algorithms — particularly PID loops — assume a fixed sampling interval; inconsistent timing introduces error into derivative and integral calculations.

### Why Determinism Matters More Than Raw Speed

A common misconception equates "fast network" with "suitable for control." In reality, a control system needs **bounded worst-case latency**, not merely low average latency.

Consider two networks: Network A guarantees a maximum of 2 ms latency on every cycle (worst-case = average). Network B averages 0.5 ms latency but occasionally spikes to 15 ms under load. For most closed-loop control applications, Network A is preferable despite the higher typical delay, because the controller can be designed around a known worst case, whereas Network B's occasional spike can violate stability margins or trigger safety faults.

### Sources of Latency and Jitter

#### 1. Medium Access Contention

Traditional Ethernet uses **CSMA/CD** (Carrier Sense Multiple Access with Collision Detection), where devices listen before transmitting and back off randomly on collision. This introduces variable delay that grows unpredictably under load — fundamentally incompatible with hard real-time guarantees.

Switched full-duplex Ethernet eliminates collisions between a device and its switch port, but queuing delay at switches remains a jitter source when multiple traffic flows compete for the same egress port.

#### 2. Switch Store-and-Forward Delay

Standard Ethernet switches typically use **store-and-forward** switching: the entire frame is received and validated (CRC checked) before forwarding begins. For a 1500-byte frame at 100 Mbps:

$$t_{\text{store-forward}} = \frac{1500 \times 8 \text{ bits}}{100 \times 10^6 \text{ bits/s}} = 120\ \mu s$$

Each hop through a store-and-forward switch adds this delay, so a topology with many cascaded switches accumulates latency linearly with hop count. **Cut-through switching**, used in some industrial Ethernet variants, begins forwarding after reading only the destination address, reducing per-hop delay substantially, at the cost of not filtering corrupted frames before forwarding.

#### 3. Protocol Stack Processing

Software-based TCP/IP stacks introduce non-deterministic delay from operating system scheduling, interrupt handling, and buffer management. Real-time industrial protocols often bypass parts of the standard stack (e.g., operating directly on Ethernet frames rather than through TCP/IP) specifically to avoid this variability.

#### 4. Clock Drift and Synchronization Error

In distributed control (e.g., coordinated multi-axis motion across several controllers), each device's local clock drifts independently. Without synchronization, timestamps and coordinated actions between devices accumulate error proportional to drift rate and elapsed time.

### Mitigation Techniques

| Technique | Mechanism | Effect |
| --- | --- | --- |
| Time-slot scheduling | Reserves fixed time windows for cyclic traffic | Eliminates contention-based jitter |
| Cut-through switching | Forwards frames before full receipt | Reduces per-hop latency |
| Priority queuing / 802.1Q | Tags real-time frames for expedited forwarding | Reduces queuing delay for critical traffic |
| IEEE 1588 PTP | Synchronizes device clocks to sub-microsecond accuracy | Enables coordinated timestamped actions |
| Dedicated real-time frame types | Bypasses TCP/IP stack overhead | Removes OS scheduling jitter |
| Time-Aware Shaping (IEEE 802.1Qbv, part of TSN) | Gates traffic classes into scheduled time windows on shared Ethernet | Allows real-time and best-effort traffic to coexist deterministically |

### Time-Sensitive Networking (TSN) Time-Aware Shaping

```mermaid
gantt
    title TSN Time-Aware Shaper - Example Schedule Cycle (dateFormat X, axisFormat %L ms)
    section Gate States
    Critical Traffic Window   :done, 0, 200
    Best-Effort Traffic Window :active, 200, 800
    Critical Traffic Window   :done, 800, 1000
```

### Illustration: Latency Budget Breakdown (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">End-to-End Latency Budget (svg_diagram)</text>
<rect x="40" y="60" width="560" height="40" fill="#dbe9ff" stroke="#2b5797" />
<text x="320" y="85" text-anchor="middle" font-size="12">Sensor sampling delay (~20 µs)</text>
<rect x="40" y="110" width="560" height="40" fill="#cfe3ff" stroke="#2b5797" />
<text x="320" y="135" text-anchor="middle" font-size="12">Network transmission + switch hops (~50-500 µs)</text>
<rect x="40" y="160" width="560" height="40" fill="#b9d6ff" stroke="#2b5797" />
<text x="320" y="185" text-anchor="middle" font-size="12">Controller processing / scan cycle (~1-10 ms)</text>
<rect x="40" y="210" width="560" height="40" fill="#a2c9ff" stroke="#2b5797" />
<text x="320" y="235" text-anchor="middle" font-size="12">Output network transmission (~50-500 µs)</text>
<rect x="40" y="260" width="560" height="40" fill="#8bbcff" stroke="#2b5797" />
<text x="320" y="285" text-anchor="middle" font-size="12">Actuator response delay (variable, mechanical)</text>
</svg>

### Practical Example: Jitter Impact on a PID Loop

A discrete PID controller approximates the derivative term using successive error samples:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{e(t) - e(t-1)}{\Delta t}$$

If $\Delta t$ (the actual sampling interval) varies due to jitter rather than remaining constant, the derivative term becomes inaccurate, since the calculation implicitly assumes a fixed $\Delta t$. High jitter can therefore introduce control instability even when the underlying algorithm and gains are correctly tuned. This is a key reason motion control applications specify jitter tolerances in the sub-microsecond to low-microsecond range rather than relying on average latency figures alone.

### Measuring Determinism

Industrial network qualification typically reports:

- **Cycle time**: the nominal repetition interval of cyclic data exchange
- **Jitter**: measured as max-min deviation over a statistically significant sample window
- **Update time**: total time from data production to consumption, including all processing stages

[Unverified] Specific jitter figures quoted in vendor datasheets (e.g., "< 1 µs jitter") are typically measured under defined test conditions (specific topology, frame size, device count) and may not directly transfer to a different installation's configuration.

### Common Pitfalls

- Conflating low average latency with determinism; a network must be evaluated on worst-case bounds, not typical-case performance.
- Ignoring accumulated jitter across multiple hops in a chained topology, where per-switch jitter can compound.
- Assuming that adding bandwidth alone resolves jitter issues caused by contention-based access methods; bandwidth increases reduce transmission time but do not eliminate non-deterministic access delay unless the access method itself changes.

**Related Topics**

- IEEE 1588 Precision Time Protocol (PTP) Mechanics
- Time-Sensitive Networking (TSN) Standards Overview
- Cut-Through vs. Store-and-Forward Switching
- PID Control Loop Fundamentals
- Network Redundancy and Reconvergence Timing
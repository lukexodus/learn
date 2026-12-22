## Latency, Bandwidth, Jitter and Determinism


### Introduction

Four properties characterize how well a communication system serves a robotic or automation application: **latency** (how long data takes to arrive), **bandwidth** (how much data can be carried per unit time), **jitter** (how much the latency varies), and **determinism** (whether timing behavior can be predicted and bounded). They are related but independent. A link can offer very high bandwidth and still have unpredictable latency, and a low-bandwidth fieldbus can be perfectly deterministic.

In robotics these properties directly affect physical behavior:

- A **control loop** closed over a network treats latency as phase lag, which reduces stability margins.
- **Jitter** in sampling or actuation times appears as noise injected into the controller.
- **Bandwidth** limits how many sensors, at what resolution and rate, can share a link.
- **Determinism** is what allows a designer to *prove* that deadlines are met, instead of hoping they are.

**Key Points**

- **Averages are not enough.** Real-time and safety arguments depend on tail behavior (99.9th percentile, maximum), not on mean values.
- **Throughput is not latency.** Adding bandwidth reduces serialization time but does nothing for queueing, scheduling, or propagation delay.
- **Determinism is a design property**, achieved through scheduling, resource reservation, and isolation. It is not a measured outcome of a lightly loaded network.
- Measurements depend on hardware, drivers, kernel configuration, and traffic conditions. [Unverified] Typical figures quoted in this material are illustrative and must be re-measured on the target system.

---

### Relationship Between the Four Properties

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" font-family="sans-serif" font-size="13">
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">Timing Properties of a Communication Path (svg_diagram)</text>
<rect x="30" y="45" width="300" height="110" fill="#e8f0fe" stroke="#3c5a99" />
<text x="180" y="68" text-anchor="middle" font-weight="bold">Latency</text>
<text x="180" y="90" text-anchor="middle">Time from send to receive</text>
<text x="180" y="110" text-anchor="middle">One-way or round-trip</text>
<text x="180" y="130" text-anchor="middle">Unit: seconds</text>
<rect x="370" y="45" width="300" height="110" fill="#e6f4ea" stroke="#2e7d32" />
<text x="520" y="68" text-anchor="middle" font-weight="bold">Bandwidth / Throughput</text>
<text x="520" y="90" text-anchor="middle">Data volume per unit time</text>
<text x="520" y="110" text-anchor="middle">Capacity versus achieved rate</text>
<text x="520" y="130" text-anchor="middle">Unit: bit/s</text>
<rect x="30" y="175" width="300" height="110" fill="#fff4e5" stroke="#b26a00" />
<text x="180" y="198" text-anchor="middle" font-weight="bold">Jitter</text>
<text x="180" y="220" text-anchor="middle">Variation of latency</text>
<text x="180" y="240" text-anchor="middle">Spread, not average</text>
<text x="180" y="260" text-anchor="middle">Unit: seconds</text>
<rect x="370" y="175" width="300" height="110" fill="#fde7f3" stroke="#a02060" />
<text x="520" y="198" text-anchor="middle" font-weight="bold">Determinism</text>
<text x="520" y="220" text-anchor="middle">Bounded, predictable timing</text>
<text x="520" y="240" text-anchor="middle">Guaranteed worst case</text>
<text x="520" y="260" text-anchor="middle">Property of the design</text>
<line x1="330" y1="100" x2="370" y2="100" stroke="#333" stroke-width="2" />
<line x1="180" y1="155" x2="180" y2="175" stroke="#333" stroke-width="2" />
<line x1="330" y1="230" x2="370" y2="230" stroke="#333" stroke-width="2" />
<text x="350" y="312" text-anchor="middle">Determinism = a bound on latency and jitter that holds under all permitted load</text>
</svg>

| Property | Question it answers | Typical metric | Typical failure when ignored |
| --- | --- | --- | --- |
| **Latency** | How late does the data arrive? | One-way delay, round-trip time (RTT), end-to-end delay | Stale sensor data, phase lag in loops |
| **Bandwidth** | How much can be sent? | Link rate, goodput, utilization | Saturated links, dropped frames |
| **Jitter** | How consistent is the delay? | Standard deviation, peak-to-peak, percentile spread | Noisy control, sampling errors |
| **Determinism** | Can the worst case be guaranteed? | Bounded maximum latency, schedulability proof | Rare, unexplained deadline misses |

---

### Latency

#### Definition and Variants

**Latency** is the elapsed time between an event at the source and the corresponding effect at the destination. The precise definition must always state the **reference points**:

| Variant | Definition | Notes |
| --- | --- | --- |
| **One-way delay** | Time from transmission at the sender to reception at the receiver | Requires synchronized clocks to measure directly |
| **Round-trip time (RTT)** | Time for a request to reach the peer and the reply to return | Measurable with one clock, and often approximated as twice the one-way delay (paths may be asymmetric) |
| **Network latency** | From the sender's network interface to the receiver's network interface | Excludes host processing |
| **Application-to-application latency** | From the sender's application call to the receiver's application callback | Includes serialization, OS, middleware, and scheduling |
| **Sensor-to-actuator latency** | From the physical event being sensed to the physical actuation | The quantity that matters for control |
| **Glass-to-glass latency** | From photons entering the camera to photons on the operator's display | Used for teleoperation video |

#### Components of Latency

$$L = t_{\text{proc}} + t_{\text{ser}} + t_{\text{prop}} + t_{\text{switch}} + t_{\text{queue}}$$

| Component | Source | Behavior |
| --- | --- | --- |
| **Processing** $t_{\text{proc}}$ | Application, serialization, middleware, OS network stack, interrupts, drivers | Variable, depends on scheduling and CPU load |
| **Serialization (transmission)** $t_{\text{ser}}$ | Time to clock all bits of a frame onto the link: $L_{\text{bits}}/R$ | Deterministic, proportional to frame size, inversely proportional to link rate |
| **Propagation** $t_{\text{prop}}$ | Signal travel time: $d / v$ | Deterministic, about $5\ \mu\text{s}$ per kilometer in fiber or copper |
| **Switching / forwarding** $t_{\text{switch}}$ | Per-hop processing, plus store-and-forward waiting for the entire frame | Mostly deterministic per switch design |
| **Queueing** $t_{\text{queue}}$ | Waiting behind other packets for a shared resource | The dominant source of variability |

**Serialization time** for a frame of $L_{\text{bits}}$ on a link of rate $R$:

$$t_{\text{ser}} = \frac{L_{\text{bits}}}{R}$$

**Example:** a 1538-byte-time Ethernet frame (maximum frame plus preamble and inter-frame gap) at 100 Mbit/s takes $1538 \times 8 / 10^{8} \approx 123\ \mu\text{s}$. At 1 Gbit/s it takes about $12.3\ \mu\text{s}$.

**Propagation time:**

$$t_{\text{prop}} = \frac{d}{v}, \qquad v \approx \tfrac{2}{3}c \approx 2\times 10^{8}\ \text{m/s}$$

For a 100 m cable, $t_{\text{prop}} \approx 0.5\ \mu\text{s}$. For a WAN link to a cloud region 2000 km away, propagation alone is at least about 10 ms one way (fiber routes are longer than the straight-line distance).

**Store-and-forward versus cut-through.** A store-and-forward switch receives the whole frame before forwarding, adding one serialization time per hop. A cut-through switch begins forwarding after reading the destination address, which reduces per-hop delay but cannot filter frames that fail the CRC check until after forwarding has begun. Many fieldbuses (EtherCAT) process frames **on the fly** in hardware, adding only tens to a few hundred nanoseconds per device. [Unverified] Exact per-device delays are device-specific, so consult the datasheet.

#### Multi-Hop Worked Example

A setpoint message with a 64-byte payload travels from a motion controller to a drive through two store-and-forward switches over 100 Mbit/s links. The frame on the wire carries the payload plus 8 (UDP) + 20 (IPv4) + 18 (Ethernet header and FCS) + 20 (preamble and gap) = 130 bytes.

- Serialization per link: $130 \times 8 / 10^{8} = 10.4\ \mu\text{s}$
- Three links (controller to switch 1, switch 1 to switch 2, switch 2 to drive): $3 \times 10.4 = 31.2\ \mu\text{s}$
- Propagation over short cables: about $1\ \mu\text{s}$
- Switch internal forwarding (assumed): $2 \times 5 = 10\ \mu\text{s}$
- Sender and receiver software stacks (assumed): $2 \times 30 = 60\ \mu\text{s}$

An idle-network total of roughly $100\ \mu\text{s}$. Software stack time (the assumed values here depend heavily on kernel and driver configuration) dominates the hardware transmission time in this example. This pattern is common on fast links, and it is why kernel bypass, real-time kernels, and hardware-offloaded protocols are used for the tightest loops.

#### Worst-Case Queueing Delay

A frame can be delayed by frames already queued or being transmitted. For a single priority level with $n$ other flows sending at most one maximum-size frame each into the same output port, a simple bound on queueing delay at one hop is

$$t_{\text{queue}} \le \frac{\sum_{k=1}^{n} L_k}{R}$$

where $L_k$ is the size in bits of the largest frame from flow $k$. A high-priority frame in a strict-priority switch can still be **blocked** by a lower-priority frame that has already begun transmission:

$$t_{\text{block}} \le \frac{L_{\max,\text{low}}}{R}$$

At 100 Mbit/s a 1538-byte-time blocking frame costs $123\ \mu\text{s}$, which may exceed the entire latency budget of a fast loop. Mitigations are frame preemption (IEEE 802.1Qbu with 802.3br), limiting the maximum frame size of low-priority traffic, and time-aware scheduling with guard bands (IEEE 802.1Qbv).

#### Latency and Control Stability

A delay $T_d$ in a feedback loop contributes phase lag that grows with frequency:

$$\phi_{\text{delay}}(\omega) = -\omega T_d \quad \text{(radians)}$$

If the loop's gain crossover frequency is $\omega_c$, the delay reduces the phase margin by $\omega_c T_d$ radians. A loop with phase margin $PM$ (in radians) remains stable only if

$$T_d < \frac{PM}{\omega_c}$$

**Example:** a position loop with crossover $\omega_c = 2\pi \times 50 \approx 314$ rad/s and phase margin $45^\circ = 0.785$ rad tolerates at most $0.785 / 314 \approx 2.5$ ms of additional delay before reaching instability. A practical design keeps total loop delay well below this limit, because performance degrades (overshoot, ringing) long before instability. For a sampled system, there is also a one-half sample period delay from the zero-order hold and a delay for computation, which count against the same budget.

---

### Bandwidth

#### Definitions

| Term | Meaning |
| --- | --- |
| **Link rate / line rate** | Nominal signaling rate of the physical link (for example 1 Gbit/s) |
| **Capacity** | Maximum rate the path could carry (limited by the slowest link on the path) |
| **Throughput** | Actual rate of data delivered over a period |
| **Goodput** | Throughput of *useful application data*, excluding headers, retransmissions, and protocol overhead |
| **Utilization** $\rho$ | Fraction of capacity in use: $\rho = \text{offered load} / \text{capacity}$ |
| **Bandwidth-delay product (BDP)** | The amount of data "in flight" on a path |

**Bandwidth-delay product:**

$$\text{BDP} = R \times \text{RTT}$$

A 1 Gbit/s path with 20 ms RTT holds $10^{9} \times 0.02 = 2\times 10^{7}$ bits (2.5 MB) in flight. A reliable window-based transport needs a window at least this large to keep the link full.

#### Estimating Sensor Bandwidth

Bandwidth planning starts with data rates of the sources.

| Source | Calculation | Approximate rate |
| --- | --- | --- |
| **Camera**, 1920 x 1080, 3 bytes per pixel (RGB8), 30 frames/s, uncompressed | $1920 \times 1080 \times 3 \times 30 \times 8$ | about 1.49 Gbit/s |
| **Same camera**, mono 8-bit, uncompressed | $1920 \times 1080 \times 1 \times 30 \times 8$ | about 0.50 Gbit/s |
| **Same camera**, compressed (for example H.264) | Depends on codec settings and content | Commonly a few to tens of Mbit/s |
| **3D lidar**, 300,000 points/s, 16 bytes per point | $300000 \times 16 \times 8$ | about 38 Mbit/s |
| **IMU**, 6 axes, 4 bytes each, 1 kHz | $6 \times 4 \times 8 \times 1000$ | 192 kbit/s (payload only) |
| **Joint state**, 7 joints x 3 values x 8 bytes, 1 kHz | $7 \times 3 \times 8 \times 8 \times 1000$ | about 1.34 Mbit/s (payload only) |
| **Control command**, 4-byte setpoint, 1 kHz, one axis | Payload $4 \times 8 \times 1000$ | 32 kbit/s payload, but each frame occupies at least 84 bytes on Ethernet |

The final row shows why **per-packet overhead** matters. A 4-byte setpoint sent over UDP/IPv4/Ethernet occupies 84 bytes on the wire (the 46-byte minimum payload plus 18 bytes of frame overhead plus 20 bytes of preamble and gap), so 1 kHz uses $84 \times 8 \times 1000 = 672$ kbit/s, which is 21 times the payload rate. Protocols that aggregate many devices' data into one frame (EtherCAT) or batch messages recover much of this inefficiency.

**Overhead-aware rate:**

$$R_{\text{wire}} = f \times 8 \times \left(\max(P + H,\; P_{\min}) + H_{\text{link}}\right)$$

where $f$ is the message rate, $P$ the payload bytes, $H$ the upper-layer headers, $P_{\min}$ the minimum link payload, and $H_{\text{link}}$ the link-layer framing and gap bytes.

#### Utilization and Its Effect on Latency

Even when average demand is below capacity, delay grows sharply as utilization approaches 1. For a simple M/M/1 queue model with arrival rate $\lambda$ and service rate $\mu$ (so $\rho = \lambda/\mu$), the mean time in the system is

$$W = \frac{1}{\mu - \lambda} = \frac{1/\mu}{1 - \rho}$$

| Utilization $\rho$ | Mean time in system relative to service time $1/\mu$ |
| --- | --- |
| 0.1 | 1.11 |
| 0.5 | 2 |
| 0.8 | 5 |
| 0.9 | 10 |
| 0.95 | 20 |

Real traffic is rarely M/M/1 (control traffic is periodic, video is bursty), so these numbers are intuition and not predictions. The general lesson holds: **keeping utilization of real-time links low, or isolating real-time traffic, is a prerequisite for low latency**. A common engineering practice is to budget substantial headroom (for example, targeting well under 50% utilization on a shared best-effort link) and to measure bursts, not only averages.

#### Throughput Limits from the Transport

For TCP, a single connection's throughput is bounded by the window and round-trip time:

$$\text{Throughput} \le \frac{W}{\text{RTT}}$$

and by loss, approximately (the Mathis model, for loss rate $p$ and maximum segment size MSS):

$$\text{Throughput} \lesssim \frac{\text{MSS}}{\text{RTT}}\cdot\frac{C}{\sqrt{p}}, \quad C \approx 1.22$$

Both are approximations that apply to classic loss-based congestion control. Wireless links with random loss can therefore deliver much less than their rated capacity over TCP. Newer congestion-control algorithms behave differently, so measure on the actual path.

#### Capacity Planning Procedure

1. List every flow with message size, rate, direction, and criticality.
2. Add protocol overhead for each layer to get wire rates.
3. Sum per link, including both directions on shared uplinks and switch trunk ports.
4. Include bursts (for example image frames that arrive as a train of back-to-back packets at line rate).
5. Add margin for retransmissions, discovery traffic, diagnostics, and growth.
6. Verify the worst-case burst against switch buffer sizes.

```python
# Simple link budget check
flows = [
    # name, payload_bytes, rate_hz, header_bytes (UDP+IP), link_overhead (eth hdr+FCS+preamble+gap)
    ("setpoint",  4,      1000, 28, 38),
    ("joint_state", 168,  1000, 28, 38),
    ("lidar_pkt", 1200,   250,  28, 38),
    ("camera_h264", 15000, 120, 28, 38),   # fragments ignored for simplicity
]
MIN_ETH_PAYLOAD = 46
link_bps = 1_000_000_000

total = 0.0
for name, p, f, h, l in flows:
    wire_bytes = max(p + h, MIN_ETH_PAYLOAD) + l
    bps = wire_bytes * 8 * f
    total += bps
    print(f"{name:12s} {bps/1e6:8.3f} Mbit/s")
print(f"total {total/1e6:.3f} Mbit/s, utilization {total/link_bps:.1%}")
```

This simplified model ignores fragmentation of the large camera message into multiple frames, which adds per-frame overhead.

---

### Jitter

#### Definition

**Jitter** is the variation in the timing of events relative to an ideal or expected schedule. The term has several related meanings, so state which one is meant:

| Type | Definition | Example |
| --- | --- | --- |
| **Latency jitter / packet delay variation (PDV)** | Variation of one-way delay between packets | Packet 1 takes 200 µs, packet 2 takes 450 µs |
| **Inter-arrival jitter** | Variation in the spacing between received packets compared to the spacing at transmission | Used in RTP (RFC 3550) |
| **Period jitter / cycle jitter** | Deviation of actual cycle start times from the nominal period | A 1 ms loop that starts at 1.00, 2.03, 2.98 ms |
| **Wake-up latency jitter** | Variation in the delay between a timer expiring and the task running | Measured by `cyclictest` |
| **Clock jitter** | Short-term variation of a clock signal edge | Hardware oscillators, relevant to synchronization |

#### Quantifying Jitter

For $n$ measured delays $d_1, \dots, d_n$:

| Measure | Formula | Comment |
| --- | --- | --- |
| **Peak-to-peak** | $d_{\max} - d_{\min}$ | Captures the full spread, and sensitive to a single outlier |
| **Standard deviation** | $\sigma = \sqrt{\tfrac{1}{n-1}\sum (d_i - \bar{d})^2}$ | Appropriate when the distribution is roughly symmetric |
| **Mean absolute deviation** | $\tfrac{1}{n}\sum \lvert d_i - \bar{d}\rvert$ | Less sensitive to outliers |
| **Percentile spread** | $d_{99.9} - d_{50}$ | Describes the tail |
| **Maximum** | $d_{\max}$ | Observed worst case, and a lower bound on the true worst case |

**RFC 3550 interarrival jitter estimator.** For consecutive packets $i-1$ and $i$ with send timestamps $S$ and arrival times $R$, define the transit-time difference

$$D(i-1,i) = (R_i - R_{i-1}) - (S_i - S_{i-1})$$

and update a smoothed estimate

$$J_i = J_{i-1} + \frac{\lvert D(i-1,i)\rvert - J_{i-1}}{16}$$

This exponentially weighted estimator needs no clock synchronization between sender and receiver, because only differences of transit times appear.

```python
import numpy as np

def jitter_stats(delays_us):
    d = np.asarray(delays_us, dtype=float)
    return {
        "mean_us":   d.mean(),
        "std_us":    d.std(ddof=1),
        "p50_us":    np.percentile(d, 50),
        "p99_us":    np.percentile(d, 99),
        "p99_9_us":  np.percentile(d, 99.9),
        "max_us":    d.max(),
        "p2p_us":    d.max() - d.min(),
    }
```

Always plot a **histogram and a time series** in addition to summary numbers. Periodic spikes (for example every 10 ms from a background task) and bimodal distributions are invisible in a mean and standard deviation.

#### Sources of Jitter

| Layer or domain | Source |
| --- | --- |
| **Application** | Variable computation time, garbage collection, dynamic allocation, lock contention |
| **Operating system** | Scheduler preemption, interrupt handling, timer resolution, page faults, CPU frequency scaling, C-state wake-up, SMIs (system management interrupts) |
| **Network stack and driver** | Interrupt coalescing, softirq processing, buffering, NIC queue configuration |
| **Link layer** | Medium-access contention (Wi-Fi), retransmissions, arbitration |
| **Switch** | Queueing behind other traffic, shared buffers, microbursts |
| **Network path** | Route changes, load balancing across paths with different delays |
| **Wireless** | Fading, interference, rate adaptation, roaming |
| **Clock** | Oscillator drift, synchronization servo noise |

#### Effects of Jitter

| Effect | Mechanism |
| --- | --- |
| **Control degradation** | Variable sampling interval means the discrete controller's assumed $T_s$ is wrong, and derivative and integral terms are computed with inexact time steps |
| **State-estimation errors** | A sensor measurement is applied at the wrong time, which introduces position error equal to velocity times timing error |
| **Missed deadlines** | Occasional large delays exceed the allowed bound |
| **Buffer underrun or overrun** | Streaming consumers run out of data or overflow |
| **Audio and video artifacts** | Stutter and dropouts in teleoperation streams |

**Timing error to physical error.** A timestamp error $\delta t$ on a measurement of a body moving at speed $v$ produces a position error of about

$$\delta x \approx v \, \delta t$$

**Example:** a mobile robot at 2 m/s with 20 ms of unmodeled timestamp jitter has a position error of up to 4 cm. A fast conveyor tracking application at 1 m/s with 1 ms timing error has 1 mm of position error. These quantities set the timing accuracy that the system must provide.

For a discrete controller sampled at nominal period $T_s$ with jitter bounded by $\pm\Delta$, relative jitter is $\Delta/T_s$. A common engineering target is to keep it to a small percentage of the period, with the acceptable level depending on the controller design and the plant dynamics.

#### Jitter Mitigation

| Technique | How it helps | Trade-off |
| --- | --- | --- |
| **De-jitter (playout) buffer** | Receiver delays consumption by a fixed or adaptive amount so that late packets still arrive in time | Adds latency equal to the buffer depth |
| **Timestamped data and time-aware processing** | Use the sample's own timestamp for estimation and control, not the arrival time | Requires synchronized clocks |
| **Real-time scheduling and CPU isolation** | Reduces OS-induced wake-up jitter | Needs system tuning and a suitable kernel |
| **Interrupt affinity and NIC tuning** | Moves interrupts away from real-time cores, and adjusts coalescing | Reduced throughput efficiency for lower latency |
| **Traffic prioritization and shaping** | Limits queueing behind bulk traffic | Requires configuration and switch support |
| **Time-triggered transmission** | Sends at scheduled instants so that frames never contend | Needs network-wide schedule and synchronization |
| **Hardware timestamping and offload** | Removes software stack variation | Requires NIC and driver support |
| **Avoiding dynamic allocation and unbounded locks** in the real-time path | Removes software execution-time variability | Design discipline |
| **Dedicated or isolated links** | Eliminates contention | Cost, cabling |

**De-jitter buffer sizing.** If one-way delay lies in $[d_{\min}, d_{\max}]$, a fixed playout delay of

$$D_{\text{play}} \ge d_{\max} - d_{\min}$$

ensures every packet that arrives within the observed range is available at its scheduled playout time, at the price of added latency $D_{\text{play}}$. Adaptive buffers track the jitter estimate and adjust, trading occasional late-packet loss against delay.

---

### Determinism

#### Definition

A communication system is **deterministic** (in the real-time engineering sense) when the time at which a message is delivered can be **predicted and bounded** in advance, for all permitted operating conditions. It does not mean zero jitter or low latency. It means a guaranteed upper bound (and often a guaranteed lower bound, or tightly bounded jitter) that can be established by analysis or by construction.

| Term | Meaning |
| --- | --- |
| **Hard real-time** | Missing a deadline is a system failure and may be unsafe |
| **Firm real-time** | A late result has no value but the system continues (the sample is discarded) |
| **Soft real-time** | A late result has reduced value, and occasional misses are tolerated |
| **Bounded latency** | A proven maximum latency $L_{\max}$ exists |
| **Isochronous** | Messages are delivered at strict, regular intervals with bounded jitter |
| **Time-triggered** | Actions and transmissions occur at predetermined instants on a synchronized time base |
| **Event-triggered** | Actions and transmissions occur in response to events, so timing depends on event arrival patterns |

#### Determinism Versus Performance

```mermaid
flowchart LR
    A[Low average latency<br/>no guarantee] -.different goals.- B[Bounded worst-case latency<br/>guaranteed]
    A --> A1[Best-effort Ethernet,<br/>lightly loaded]
    B --> B1[Scheduled or reserved resources:<br/>TSN, EtherCAT, TDMA]
    A1 --> A2[Fast typically,<br/>occasional large spikes]
    B1 --> B2[Predictable always,<br/>capacity reserved in advance]
```

A lightly loaded standard Ethernet network may show lower *average* latency than a scheduled network, but it provides no *proof* that spikes will not occur when load changes. Determinism is judged by the **worst case under all permitted conditions**.

#### Mechanisms That Create Determinism

| Mechanism | Principle | Examples |
| --- | --- | --- |
| **Master-controlled access** | A single master decides who transmits and when, so no contention exists | Modbus RTU, EtherCAT, PROFIBUS DP |
| **Summation-frame / on-the-fly processing** | One frame traverses all devices, each reading and inserting data as it passes | EtherCAT |
| **Time-division multiple access (TDMA)** | Time is divided into slots assigned to senders | PROFINET IRT, TTEthernet, FlexRay |
| **Priority arbitration** | Highest-priority message always wins the bus | CAN (bounded for the highest priorities under analyzable load) |
| **Time-aware shaping** | Gates open and close on a cyclic schedule per traffic class | IEEE 802.1Qbv (TSN) |
| **Frame preemption** | Express frames interrupt lower-priority frames | IEEE 802.1Qbu / 802.3br |
| **Credit-based shaping** | Limits burstiness of reserved streams | IEEE 802.1Qav |
| **Per-stream filtering and policing** | Prevents a misbehaving stream from consuming others' resources | IEEE 802.1Qci |
| **Admission control and resource reservation** | New flows are admitted only if the schedule can still be met | IEEE 802.1Qcc configuration, SRP |
| **Common time base** | All nodes share a synchronized clock | IEEE 802.1AS (gPTP), IEEE 1588 PTP |
| **Redundancy with bounded recovery** | Alternate paths keep latency bounded after failure | PRP, HSR, IEEE 802.1CB (FRER), MRP |
| **Real-time OS and CPU partitioning** | Bounds software latency | `PREEMPT_RT`, isolated cores, hypervisor partitioning |

#### Time-Triggered Scheduling Example

A cycle of period $T_c = 1$ ms is divided into windows:

```plaintext
|<------------------------ 1000 µs cycle ------------------------>|
| Critical (RT) window |  Guard band  |   Best-effort window     |
|      0 - 300 µs     | 300 - 330 µs |      330 - 1000 µs       |
```

- During the critical window only the real-time traffic class's gate is open, so it cannot be blocked.
- The **guard band** is closed to *all* traffic that cannot finish before the window ends, which prevents a long best-effort frame from spilling into the critical window. Its minimum length equals the longest frame's serialization time unless frame preemption is used.

For a guard band without preemption:

$$t_{\text{guard}} \ge \frac{L_{\max}}{R}$$

At 100 Mbit/s with a 1538-byte-time frame this is about $123\ \mu\text{s}$, but at 1 Gbit/s about $12.3\ \mu\text{s}$. Guard bands consume bandwidth, so with a fast cycle at a low link rate the overhead can be substantial. Preemption reduces the guard band to roughly the serialization time of a small fragment.

The achievable latency bound for a stream that has a dedicated slot, assuming perfect synchronization, is approximately

$$L_{\max} \approx T_{\text{wait for slot}} + t_{\text{ser}} + \sum_{\text{hops}} (t_{\text{switch}} + t_{\text{prop}})$$

where $T_{\text{wait for slot}} \le T_c$ if the application is not aligned with the schedule, and near zero if the application transmission is aligned with the slot.

#### Worst-Case Analysis Methods

| Method | Description | Typical use |
| --- | --- | --- |
| **Network calculus** | Represents traffic by arrival curves $\alpha(t)$ and service by service curves $\beta(t)$, then derives bounds on delay and backlog | Switched networks, AFDX, TSN |
| **Response-time analysis for CAN** | Computes worst-case response time of each message considering blocking and interference from higher priorities | CAN and CAN-FD design |
| **Schedulability analysis for tasks** | Rate-monotonic and EDF analysis for periodic tasks | Controller software |
| **Simulation** | Explores specific scenarios | Design exploration, not proof |
| **Measurement-based analysis** | Observes latency under stress | Validation, with the caveat that the observed maximum is only a lower bound on the true worst case |

**Network calculus bounds.** If a flow has an arrival curve of the leaky-bucket form $\alpha(t) = b + r\,t$ (burst $b$ and sustained rate $r$) and a node offers a rate-latency service curve $\beta(t) = R\,(t - T)^{+}$ with $r \le R$, then the delay and backlog bounds are

$$d_{\max} \le T + \frac{b}{R}, \qquad x_{\max} \le b + r\,T$$

**Example:** a stream with burst $b = 12{,}000$ bits (one 1500-byte frame) and rate $r = 2$ Mbit/s crosses a port with $R = 100$ Mbit/s and a latency term $T = 20\ \mu\text{s}$ (for example, switch processing plus blocking by lower-priority traffic):

$$d_{\max} \le 20\ \mu\text{s} + \frac{12000}{10^{8}}\ \text{s} = 20 + 120 = 140\ \mu\text{s}$$

The end-to-end bound over several hops is obtained by concatenating the service curves (the burst grows through each hop, which the full analysis accounts for). Network calculus gives *guaranteed* bounds that tend to be conservative.

**Worst-case end-to-end latency for a CAN message** (classic response-time analysis): for message $m$ with transmission time $C_m$, blocking $B_m$, and higher-priority message set $hp(m)$ with periods $T_j$ and jitters $J_j$, the queuing delay $w_m$ solves the fixed-point equation

$$w_m = B_m + \sum_{j \in hp(m)} \left\lceil \frac{w_m + J_j + \tau_{\text{bit}}}{T_j} \right\rceil C_j$$

with response time $R_m = J_m + w_m + C_m$. Iterate starting from $w_m = B_m$ until convergence. The message meets its deadline if $R_m \le D_m$. The equation is a standard result for fixed-priority non-preemptive scheduling, and implementation details (error-frame overhead, bit stuffing) refine it.

#### Determinism in the Host

Network-level determinism is wasted if the endpoint software is not deterministic. Both ends must bound:

- **Interrupt-to-task latency** (real-time kernel, interrupt affinity).
- **Network stack processing time** (bounded queue sizes, avoiding unbounded work in softirq context).
- **Application execution time** (no dynamic allocation or blocking I/O in the real-time path).
- **Timer accuracy** (high-resolution timers, hardware timestamping).
- **Memory behavior** (locked, pre-faulted memory).

The end-to-end bound is the sum of the host bounds and the network bound:

$$L_{\max}^{\text{e2e}} = L_{\max}^{\text{host,tx}} + L_{\max}^{\text{net}} + L_{\max}^{\text{host,rx}}$$



---

### Comparison of Technologies

| Technology | Latency character | Jitter | Determinism | Bandwidth | Typical use |
| --- | --- | --- | --- | --- | --- |
| **Standard switched Ethernet (best effort)** | Low when idle, rises with load | Moderate to high under load | None guaranteed | 100 Mbit/s to 100 Gbit/s | IT traffic, non-critical data |
| **Ethernet with VLAN priorities (802.1p)** | Lower for high-priority class | Reduced, but blocking remains | Partial (bounded with analysis) | As above | Mixed-criticality networks |
| **TSN (802.1Qbv, Qbu, AS, Qci, CB)** | Bounded, microsecond-scale cycles possible | Low, bounded | Yes, by schedule | 100 Mbit/s to multi-gigabit | Converged industrial and automotive networks |
| **EtherCAT** | Very low per-device delay, cycle times down to tens of microseconds in suitable configurations | Very low (distributed clocks give sub-microsecond synchronization in typical setups) | Yes | 100 Mbit/s line rate, high efficiency for small data | Motion control, I/O |
| **PROFINET RT / IRT** | RT in the millisecond range, IRT sub-millisecond cycles | Low (IRT very low) | RT soft-bounded, IRT deterministic | 100 Mbit/s and up | Factory automation |
| **EtherNet/IP (CIP) implicit I/O** | Millisecond range | Moderate | Soft real-time (CIP Sync and TSN extend it) | Standard Ethernet | Factory automation |
| **CAN / CAN-FD** | Bounded for high priorities via response-time analysis | Dependent on arbitration | Analyzable | 1 Mbit/s (classic), up to several Mbit/s in the CAN-FD data phase | Vehicles, small robots, motor drives |
| **Modbus RTU / RS-485** | Slow, polling-based | Low if the master is well-timed | Master-driven | 9.6 to 115 kbit/s typical | Legacy sensors |
| **Wi-Fi (802.11)** | Low to moderate, unpredictable under contention | High | None guaranteed | Tens of Mbit/s to several Gbit/s, shared among clients | Mobile robots, non-critical control |
| **5G / private cellular** | Low to moderate, with URLLC features targeting tight bounds | Moderate, can be reduced with configuration | Improving, depends on configuration | Variable | Mobile robots, AGV fleets |
| **WAN / Internet** | Tens to hundreds of ms | High | None | Variable | Cloud, supervision |
| **ROS 2 / DDS over UDP** | Depends on the underlying network and middleware configuration | Depends on host scheduling and network | Soft real-time at best without a deterministic network and an RT host | Underlying link | Software-component communication |

The values for each technology depend on the specific configuration, device implementations, topology, and traffic. [Unverified] The qualitative ranking is generally accepted, but specific microsecond or millisecond figures must be taken from vendor specifications and measured.

---

### Measurement Methodology

#### What to Measure and Where

```mermaid
flowchart LR
    APP1[Sender application<br/>timestamp T1] --> STACK1[Sender stack<br/>timestamp T2]
    STACK1 --> NIC1[Sender NIC<br/>hardware timestamp T3]
    NIC1 --> NET[Network path]
    NET --> NIC2[Receiver NIC<br/>hardware timestamp T4]
    NIC2 --> STACK2[Receiver stack<br/>timestamp T5]
    STACK2 --> APP2[Receiver application<br/>timestamp T6]
```

| Interval | Meaning |
| --- | --- |
| $T_3 \to T_4$ | Network latency (requires hardware timestamps and synchronized clocks) |
| $T_1 \to T_3$ and $T_4 \to T_6$ | Host contribution on each side |
| $T_1 \to T_6$ | Application-to-application latency |

#### Measuring One-Way Versus Round-Trip

| Approach | Requirement | Limitation |
| --- | --- | --- |
| **Round-trip (ping-pong)** | One clock only | Cannot separate directions, and asymmetry is hidden |
| **One-way with synchronized clocks** | PTP or hardware-synchronized clocks, preferably hardware timestamps | Clock error becomes measurement error |
| **Loopback measurement** | Send and receive on the same machine through external hardware | Excludes network clock issues, and requires a physical loop |
| **Passive tap and capture** | Network tap with precise timestamping | Measures the wire, not the endpoints |

#### Practical Tools

| Tool | Use |
| --- | --- |
| `ping` | Basic RTT, ICMP, which may be handled differently from application traffic |
| `iperf3` | Throughput (TCP and UDP) and UDP jitter and loss reporting |
| `cyclictest` | OS scheduling and timer wake-up latency |
| `ptp4l`, `phc2sys`, `pmc` | Clock synchronization and monitoring |
| `tcpdump`, Wireshark with hardware timestamps | Packet-level timing, inter-arrival analysis |
| `ethtool -T`, `ethtool -S` | NIC timestamping capabilities and statistics |
| `tc` (traffic control), `taprio`, `etf` qdiscs | Configure and observe shaping, scheduling on Linux |
| Industrial protocol analyzers and cycle diagnostics | Cycle time and jitter of fieldbuses |
| ROS 2 tools (`ros2 topic hz`, `ros2 topic delay`, `ros2_tracing`) | Message rate, header-stamp age, callback timing |
| `owamp` / `twamp` | One-way and two-way active measurement protocols |

```bash
# UDP throughput and jitter between two hosts (server on one side, client on the other)
iperf3 -s
iperf3 -c 192.168.10.20 -u -b 50M -l 1200 -t 30      # 50 Mbit/s, 1200-byte datagrams, 30 s

# Scheduling latency under load (needs root, run on the target)
sudo cyclictest --mlockall --priority=80 --interval=1000 --threads=1 --duration=10m --histogram=400

# Check NIC hardware timestamping support
ethtool -T eth0
```

#### Measurement Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Reporting only the mean | Hides tails that cause failures | Report percentiles, maximum, and a histogram |
| Short test duration | Misses rare events | Run long tests (hours or days) with stress load |
| Unrealistic background load | Underestimates contention | Generate representative and worst-case traffic |
| Software timestamps only | Include host scheduling noise | Use hardware timestamps for network measurements |
| Unsynchronized clocks in one-way measurement | Offset appears as latency | Synchronize with PTP, or use round-trip |
| Coordinated omission | Load generators that wait for a late reply do not send during the delay, hiding the latency that would have been experienced by requests scheduled during it | Use a fixed-schedule sender and record intended send times |
| Measurement perturbs the system | Logging or capture changes the timing | Use low-overhead tracing and verify the effect |
| Ignoring warm-up | Initial transients (ARP, caches, JIT) skew results | Discard an initial period or measure it separately |
| Treating the observed maximum as the bound | Rare worst cases may not have occurred | Combine measurement with analysis |

**Confidence in tail estimates.** To observe an event with probability $p$ per sample at least once with confidence $1 - \delta$, the required number of samples is

$$n \ge \frac{\ln \delta}{\ln (1 - p)} \approx \frac{\ln(1/\delta)}{p}$$

**Example:** to observe a $10^{-6}$-probability event with 95% confidence needs about $\ln(20)/10^{-6} \approx 3\times 10^{6}$ samples, which is about 50 minutes at 1 kHz. Truly rare worst cases are therefore difficult to establish by measurement alone, and analysis is required.

---

### Design and Budgeting

#### Latency Budget

A latency budget allocates the permitted end-to-end delay across stages. For a camera-guided pick:

| Stage | Budget (example) |
| --- | --- |
| Exposure and sensor readout | 12 ms |
| Camera driver and transport | 4 ms |
| Image processing and detection | 20 ms |
| Planning and trajectory generation | 8 ms |
| Network to controller | 1 ms |
| Controller execution and actuator command | 2 ms |
| **Total** | **47 ms** |

The sum must be compared with the dynamics of the task, for example the distance an object moves on a conveyor during the total delay: at 0.5 m/s, 47 ms corresponds to about 2.4 cm, which must be compensated by prediction using timestamps, or the delay must be reduced.

Report budgets with a **statistic** attached (typical, 99th percentile, or worst-case) for each stage, since adding worst cases yields a conservative bound while adding typical values yields an optimistic one.

#### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| **Classify traffic by timing criticality** (control, safety, sensor streams, bulk, management) | Different classes need different guarantees |
| **Isolate or schedule critical traffic** (separate network, VLAN with priority, TSN, fieldbus) | Prevents interference by bulk data |
| **Keep control loops local.** Close fast loops on the device or within one deterministic domain, and use networks for setpoints and supervision | Reduces loop delay and jitter exposure |
| **Use timestamps from the source and a common time base** | Allows latency compensation and correct sensor fusion |
| **Choose message size and rate deliberately.** Aggregate small messages where latency allows | Reduces overhead, but aggregation adds delay |
| **Prefer fresh data over complete data for streams.** Use small queues (depth 1 to a few), and drop stale samples | Prevents queues from converting overload into latency |
| **Bound every queue.** Use explicit queue depths and overflow policies | Unbounded queues turn temporary overload into unbounded latency |
| **Apply back-pressure or rate limiting at sources** | Avoids overload downstream |
| **Reserve headroom** in bandwidth and CPU | Utilization near 100% produces large delays |
| **Define behavior on late or missing data** (hold last value, extrapolate, decay to zero, safe stop) | Delays and loss will occur |
| **Use watchdogs and timeouts** with defined safe states | Detects communication failure |
| **Test under stress and fault injection** (bursts, loss, delay, jitter, link failure) | Verifies robustness beyond the nominal case |
| **Monitor in operation** (latency histograms, loss counters, queue depths, clock offset) | Detects degradation early |

#### Compensation Techniques for Delayed Data

| Technique | Description |
| --- | --- |
| **State prediction** | Extrapolate the measured state forward by the known delay using a model: $\hat{x}(t) = x(t - \tau) + \dot{x}\,\tau$ |
| **Smith predictor** | Control structure that uses a plant model to cancel the effect of a known, fixed delay in the loop |
| **Time-stamped fusion** | A state estimator applies each measurement at its capture time (with a buffer or smoothing of past states) |
| **Wave-variable and passivity-based teleoperation** | Preserves stability of bilateral teleoperation under delay |
| **Local autonomy** | The remote system carries out short-horizon behavior without waiting for the network, and receives goals instead of commands |
| **Command buffering with timestamps** | Execute commands at their intended time to remove jitter, at the cost of fixed added delay |

These techniques address known and approximately constant delay. They are less effective against large, unpredictable jitter, which should be reduced at its source.

---

### Special Considerations for Wireless and WAN Links

| Aspect | Wired deterministic network | Wireless / WAN |
| --- | --- | --- |
| Latency | Bounded, often microseconds to low milliseconds | Variable, milliseconds to hundreds of milliseconds |
| Loss | Very rare, mostly from faults | Common, fading, interference, congestion |
| Jitter | Low and bounded | High and bursty |
| Bandwidth | Stable | Fluctuating, shared, rate adaptation |
| Mobility effects | None | Handover and roaming interruptions |
| Design approach | Schedule and guarantee | Tolerate and adapt |

For mobile robots on Wi-Fi or cellular links, designs commonly keep safety and fast control onboard, use the wireless link for goals, maps, and telemetry, adapt video bitrate to measured conditions, and implement timeouts that trigger a safe behavior (stop or hold) when the link degrades. TCP retransmissions on lossy links can inflate latency (head-of-line blocking), so latency-sensitive streams often use UDP-based protocols with application-level handling of loss.

---

### Common Pitfalls

- **Equating high bandwidth with low latency.** A 10 Gbit/s link still shows queueing delay and software-stack delay.
- **Using averages to claim real-time capability.** One outlier in a million samples can still cause a failure.
- **Ignoring queue depth.** Deep buffers hide loss but create large latency under load (a phenomenon known as bufferbloat).
- **Assuming symmetric paths.** Upstream and downstream delays can differ, which breaks half-RTT estimates.
- **Mixing clock domains.** Comparing timestamps from unsynchronized clocks yields meaningless latency values.
- **Overlooking host contribution.** In fast networks, kernel and application delay often exceed wire time.
- **Letting discovery and diagnostic traffic share the critical path.** Periodic bursts from discovery, logging, and management can cause periodic latency spikes.
- **Over-reliance on a single measurement session.** Conditions change with temperature, load, firmware, and topology.
- **Assuming determinism survives topology changes.** Adding a device or a new flow can invalidate a schedule or violate a bound unless admission control or re-analysis happens.
- **Treating packet loss as only a reliability problem.** In a streaming control context, loss shows up as jitter and staleness as well.

---

**Conclusion**

Latency, bandwidth, jitter, and determinism describe different aspects of communication quality, and robotic systems depend on all four. Latency is the sum of processing, serialization, propagation, switching, and queueing delays, with queueing and host software typically providing the variable part. Bandwidth must be budgeted with protocol overhead and bursts in mind, and utilization must be kept low enough that queueing delay stays small. Jitter, the variation of delay, degrades control and estimation and is reduced through scheduling, isolation, hardware timestamping, and buffering. Determinism, the guarantee of a bounded worst case, is obtained through master-controlled access, time-triggered scheduling, priority and shaping mechanisms, a common time base, and rigorous analysis, and it must hold in both the network and the endpoint software. Measuring percentiles and maxima under realistic stress, budgeting latency per stage, and defining safe behavior for late or missing data turn these concepts into a communication architecture that supports reliable physical operation.

**Related Topics**

- Time-Sensitive Networking (IEEE 802.1Qbv, Qbu, Qci, CB, AS) configuration
- Network calculus and worst-case delay analysis
- Time synchronization: IEEE 1588 PTP, gPTP, and clock servo design
- Real-time Linux networking: `PREEMPT_RT`, XDP, kernel bypass, and NIC tuning
- Fieldbus timing: EtherCAT distributed clocks, PROFINET IRT, CAN response-time analysis
- Control over networks: delay compensation, Smith predictor, and teleoperation stability
- Queue management and bufferbloat mitigation
- Wireless performance engineering: Wi-Fi roaming, 5G URLLC, and private cellular
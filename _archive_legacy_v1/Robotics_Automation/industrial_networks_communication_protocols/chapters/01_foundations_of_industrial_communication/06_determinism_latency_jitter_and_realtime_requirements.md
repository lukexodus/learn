## Determinism, Latency, Jitter, and Real-Time Requirements


### Overview

Industrial communication differs from general-purpose networking in one fundamental respect: **when** data arrives matters as much as **whether** it arrives. A control command that arrives correctly but late can destabilize a loop, misalign a robot axis, or leave a safety function unable to act in time. Four related concepts capture this timing dimension:

- **Latency**: the time a message takes to travel from source to destination.
- **Jitter**: the variation in that time from one message to the next.
- **Determinism**: the property that latency and jitter are *bounded and predictable*, not merely low on average.
- **Real-time requirements**: application-level deadlines that the communication system must meet, classified as *hard*, *firm*, or *soft*.

**Key Points**

- A *fast* network is not automatically a *deterministic* network. Average latency says little about worst-case behavior.
- Control performance is governed by **worst-case** delay and jitter, not by mean throughput.
- Determinism is an end-to-end property. It depends on the application, the operating system or firmware, the network interface, every switch on the path, the physical medium, and the traffic mix.
- Different traffic classes in the same plant have requirements that differ by several orders of magnitude.

### Core Definitions

#### Latency

Latency is the elapsed time between an event at the sender (for example, a controller writing an output value) and the corresponding event at the receiver (for example, the actuator applying it). For a single message it decomposes into contributions along the path.

$$T_{e2e} = T_{app,tx} + T_{stack,tx} + T_{nic,tx} + \sum_{k=1}^{H}\left(T_{ser,k} + T_{prop,k} + T_{sw,k} + T_{q,k}\right) + T_{nic,rx} + T_{stack,rx} + T_{app,rx}$$

where $H$ is the number of hops, and:

| Term | Meaning | Typical Nature |
| --- | --- | --- |
| $T_{app}$ | Application processing and scheduling delay | Software-dependent, can dominate |
| $T_{stack}$ | Protocol stack traversal (drivers, OS network stack) | Variable in general-purpose OSs |
| $T_{nic}$ | Network interface processing and DMA | Small, hardware-dependent |
| $T_{ser}$ | Serialization (transmission) delay | Deterministic, size and rate dependent |
| $T_{prop}$ | Propagation delay | Deterministic, distance dependent |
| $T_{sw}$ | Switch forwarding (processing) delay | Small, mostly fixed |
| $T_q$ | Queuing delay | Variable, the main source of nondeterminism |

**Serialization delay** for a frame of $L$ bytes on a link of rate $R$:

$$T_{ser} = \frac{8L}{R}$$

**Propagation delay** over length $d$ with signal velocity $v = k\,c$ (velocity factor $k$, commonly around 0.64 to 0.70 for copper Ethernet cable and about 0.67 for optical fiber):

$$T_{prop} = \frac{d}{v}$$

**Example: One-hop delay components**

A 100-byte frame plus 20 bytes of preamble and inter-frame gap (120 bytes on the wire) over 100 m of copper at 100 Mbit/s, with $k \approx 0.65$:

$$T_{ser} = \frac{8 \times 120}{100 \times 10^{6}} = 9.6\ \mu\text{s}$$



$$T_{prop} = \frac{100}{0.65 \times 3 \times 10^{8}} \approx 0.51\ \mu\text{s}$$

Serialization dominates propagation for short industrial links. The same frame at 1 Gbit/s has $T_{ser} = 0.96\ \mu\text{s}$.

#### One-Way Versus Round-Trip Latency

- **One-way latency** requires synchronized clocks at both ends to measure directly.
- **Round-trip time (RTT)** can be measured at one node and is commonly used in practice. Assuming symmetric paths, one-way latency is approximated as $RTT/2$ [Inference: this assumption fails when forward and reverse paths have different queuing, as often occurs in switched networks under load].

#### Jitter

Jitter is the deviation of a timing parameter from its ideal or mean value. Several definitions are in common use, and the choice affects reported numbers.

| Jitter Type | Definition |
| --- | --- |
| Latency jitter (delay variation) | Variation of one-way delay across messages |
| Period (cycle) jitter | Deviation of the interval between successive transmissions from the nominal period |
| Cycle-to-cycle jitter | Difference between consecutive period measurements |
| Peak-to-peak jitter | Maximum minus minimum observed value over a window |
| RMS jitter | Standard deviation of the timing parameter |

For a series of measured delays $d_1, d_2, \dots, d_n$:

$$\bar{d} = \frac{1}{n}\sum_{i=1}^{n} d_i$$



$$\sigma_d = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\left(d_i - \bar{d}\right)^2}$$



$$J_{pp} = \max(d_i) - \min(d_i)$$

The interarrival jitter estimator used in RTP (RFC 3550) is a smoothed running measure:

$$J_i = J_{i-1} + \frac{|D(i-1,i)| - J_{i-1}}{16}$$

where $D(i-1,i)$ is the difference in relative transit times between consecutive packets.

**Example: Computing jitter statistics**

Measured one-way delays (µs) for six consecutive frames: 152, 155, 151, 190, 153, 154.

$$\bar{d} = \frac{152+155+151+190+153+154}{6} = 159.17\ \mu\text{s}$$



$$J_{pp} = 190 - 151 = 39\ \mu\text{s}$$



$$\sigma_d = \sqrt{\frac{(-7.17)^2 + (-4.17)^2 + (-8.17)^2 + (30.83)^2 + (-6.17)^2 + (-5.17)^2}{5}} \approx 13.9\ \mu\text{s}$$

A single outlier (190 µs) dominates both peak-to-peak jitter and standard deviation. For hard real-time systems the **maximum**, not the mean, decides whether a deadline is met.

#### Determinism

A system is **deterministic** with respect to a timing property when that property is guaranteed to fall within a known bound under all specified operating conditions:

$$T_{min} \le T_{e2e} \le T_{max} \quad \text{for all messages and all admissible traffic}$$

Practical determinism is expressed as a combination of:

1. A **bounded worst-case latency** $T_{max}$.
2. A **bounded jitter** $J_{max}$.
3. A **bounded loss probability** (often required to be effectively zero for control traffic, or handled by defined redundancy).
4. **Behavior under fault** that is defined (for example, a watchdog and safe state).

```mermaid
flowchart TD
    D["Determinism"] --> B1["Bounded worst-case latency"]
    D --> B2["Bounded jitter"]
    D --> B3["Bounded loss / defined redundancy"]
    D --> B4["Defined fault behavior"]
    B1 --> S1["Scheduling: time-triggered or priority-based"]
    B2 --> S2["Clock synchronization, hardware timestamping"]
    B3 --> S3["Redundant paths, frame replication"]
    B4 --> S4["Watchdogs, safe states, timeouts"]
```

#### Distinguishing Speed, Latency, and Determinism

| Property | Question It Answers | Example Statement |
| --- | --- | --- |
| Bandwidth | How much data per second? | "The link carries 1 Gbit/s." |
| Latency | How long does one message take? | "Average delay is 200 µs." |
| Jitter | How much does delay vary? | "Delay varies by ±30 µs." |
| Determinism | Is the worst case guaranteed and bounded? | "Delay never exceeds 250 µs under specified load." |

A 10 Gbit/s network with a 50 µs mean delay but occasional 5 ms spikes is fast but not deterministic. A 100 Mbit/s network scheduled with time slots can be slower on average yet fully deterministic.

### Real-Time Classification

#### Hard, Firm, and Soft Real-Time

| Class | Deadline Miss Consequence | Example |
| --- | --- | --- |
| Hard real-time | Catastrophic or unacceptable failure; a late result is worthless or harmful | Emergency stop, safety interlock, high-speed motion synchronization |
| Firm real-time | Late result is discarded; occasional misses are tolerable but degrade quality | Some sampled-data control loops, vision-guided pick and place |
| Soft real-time | Late result still has some value; performance degrades gracefully | HMI refresh, trending, alarm display |

A related concept is **isochronous** operation: data is exchanged at strictly fixed intervals with synchronized producers and consumers, so that all axes or nodes act on data from the same instant.

#### Typical Requirement Ranges by Application

The figures below are commonly quoted orders of magnitude. [Unverified: actual requirements depend on machine dynamics, control algorithm, and the specific safety or process analysis.]

| Application Class | Typical Cycle / Update Time | Typical Jitter Requirement |
| --- | --- | --- |
| Multi-axis servo / CNC / robotics | About 31.25 µs to 1 ms | Sub-microsecond to about 1 µs |
| Printing and packaging machinery synchronization | About 250 µs to 2 ms | Around 1 µs to tens of µs |
| Discrete factory automation I/O | About 1 to 10 ms | Tens of µs to about 1 ms |
| Functional safety communication | Derived from safety response time budget | Bounded by design |
| Process control (flow, pressure) | About 100 ms to 1 s | Relaxed |
| Temperature and slow process loops | Seconds | Very relaxed |
| SCADA polling and supervisory data | Seconds to minutes | Not critical |
| Machine vision handshakes | About 1 to 100 ms | Application-dependent |

### Why Timing Matters: Control-Theoretic View

#### Effect of Delay on Loop Stability

A feedback loop with a pure time delay $\tau$ adds phase lag that grows with frequency:

$$\phi_{delay}(\omega) = -\omega \tau$$

At the loop's gain crossover frequency $\omega_c$, the phase margin $PM$ is reduced by $\omega_c \tau$ (in radians). The maximum tolerable delay before the phase margin is exhausted is:

$$\tau_{max} = \frac{PM}{\omega_c}$$

**Example: Delay budget from phase margin**

A motion loop has crossover frequency $f_c = 200\ \text{Hz}$ and phase margin $PM = 45^\circ$:

$$\omega_c = 2\pi \times 200 \approx 1257\ \text{rad/s}, \qquad PM = 45^\circ = 0.785\ \text{rad}$$



$$\tau_{max} = \frac{0.785}{1257} \approx 625\ \mu\text{s}$$

This is the *total* loop delay budget (sensing, computation, communication, actuation), so communication typically receives only a fraction of it. Using the rule of thumb that a design should consume no more than roughly half of the available margin leaves about 300 µs for the entire chain, which explains why fast motion control requires cycle times of a few hundred microseconds or less.

#### Sampling and Zero-Order Hold Delay

A digital controller sampling at period $T_s$ with a zero-order hold introduces an effective delay of approximately $T_s/2$ on top of any communication delay:

$$\tau_{total} \approx \frac{T_s}{2} + T_{comp} + T_{comm}$$

Delay *variation* (jitter) is harmful in addition to delay itself, because it makes the effective sampling instants irregular. This introduces noise-like disturbances in derivative action and velocity estimates.

**Example: Velocity estimation error from timing jitter**

If position is sampled with timing error $\delta t$ and the true velocity is $v$, the position error is $\delta x = v\,\delta t$. For $v = 2\ \text{m/s}$ and $\delta t = 10\ \mu\text{s}$:

$$\delta x = 2 \times 10 \times 10^{-6} = 20\ \mu\text{m}$$

For precision machining or coordinated multi-axis contouring, an error of tens of micrometers is significant.

#### Synchronization Error Between Axes

For two axes moving at velocity $v$ that receive commands offset by $\Delta t$, the positional mismatch is:

$$\Delta x = v \cdot \Delta t$$

Coordinated motion therefore needs **synchronization accuracy** (a common time base) as well as low latency. Distributed clocks (EtherCAT), IRT scheduling (PROFINET), and IEEE 802.1AS (TSN) address this.

### Sources of Latency and Jitter

```mermaid
flowchart LR
    A["Application<br/>Task scheduling, cycle overrun"] --> B["OS / Firmware<br/>Interrupts, context switches, drivers"]
    B --> C["NIC<br/>DMA, interrupt coalescing, timestamping"]
    C --> D["Cable / PHY<br/>Propagation, encoding delay"]
    D --> E["Switch<br/>Store-and-forward, queuing, contention"]
    E --> F["Next hops ..."]
    F --> G["Receiver NIC / OS / Application"]
```

#### Network-Level Sources

| Source | Mechanism | Determinism Impact |
| --- | --- | --- |
| Queuing at switches | Frames wait behind other frames at egress ports | Primary source of variable delay |
| Head-of-line blocking | A large low-priority frame delays an urgent frame | Adds up to one maximum frame time per hop |
| Store-and-forward switching | The switch buffers the entire frame before forwarding | Adds one serialization time per hop |
| Cut-through switching | Forwarding begins after reading the header | Lower, more constant latency, but errored frames may propagate |
| Broadcast and multicast storms | Unwanted flooding consumes bandwidth and buffers | Severe, unpredictable delay or loss |
| Link retransmission or TCP behavior | Retransmit timers, congestion control, Nagle, delayed ACK | Large latency spikes; unsuited to hard real-time |
| Network reconfiguration | Spanning tree convergence, link failure recovery | Multi-millisecond to second-scale interruptions |
| Half-duplex and hub-based collisions (legacy) | CSMA/CD backoff | Probabilistic delay; eliminated by full-duplex switching |

#### Endpoint-Level Sources

| Source | Mechanism | Mitigation |
| --- | --- | --- |
| General-purpose OS scheduling | Non-real-time kernels preempt tasks unpredictably | Real-time OS or real-time Linux (PREEMPT_RT), CPU isolation, priority scheduling |
| Interrupt latency and coalescing | NIC batches interrupts to reduce CPU load | Disable or tune coalescing for real-time flows |
| Cache and memory effects | Cache misses, page faults, memory allocation | Lock memory, pre-allocate buffers |
| Garbage collection | Managed runtime pauses | Avoid in real-time paths or use real-time-capable runtimes |
| Software timestamping | Timestamps taken after OS delays | Hardware timestamping at the PHY or MAC |
| Cycle time overrun | Application code takes longer than the cycle | Worst-case execution time analysis, watchdogs |
| Shared resources | Bus, memory, and CPU contention with other workloads | Isolation, partitioning, hypervisor with real-time guarantees |

#### Worst-Case Queuing Delay

Consider a high-priority frame that arrives at an egress port just as a maximum-size lower-priority frame begins transmission on a non-preemptive link. The blocking time is:

$$T_{block} = \frac{8 \cdot L_{max}}{R}$$

For $L_{max} = 1542$ bytes (a maximum standard frame with preamble and inter-frame gap):

| Link Rate | $T_{block}$ per Hop |
| --- | --- |
| 10 Mbit/s | About 1.23 ms |
| 100 Mbit/s | About 123 µs |
| 1 Gbit/s | About 12.3 µs |
| 10 Gbit/s | About 1.23 µs |

Across $H$ hops, worst-case blocking accumulates to roughly $H \cdot T_{block}$, and additional high-priority frames ahead in the queue add further delay. A conservative worst-case bound for a high-priority frame is:

$$T_{wc} \approx \sum_{k=1}^{H}\left(T_{ser,k} + T_{prop,k} + T_{sw,k} + T_{block,k} + T_{hp,k}\right)$$

where $T_{hp,k}$ is the delay caused by other frames of equal or higher priority queued at hop $k$.

**Example: Worst-case delay across a switched line topology**

A control frame of 100 bytes (120 bytes on wire) passes 5 switches at 100 Mbit/s. Each switch adds 5 µs internal delay, cable segments total about 2 µs of propagation, and worst-case blocking is one full 1542-byte frame per hop:

- Serialization: $5 \times 9.6 = 48\ \mu\text{s}$ (one per link, plus initial), approximately 58 µs including the first hop
- Switch delay: $5 \times 5 = 25\ \mu\text{s}$
- Propagation: about $2\ \mu\text{s}$
- Blocking: $5 \times 123 = 615\ \mu\text{s}$

$$T_{wc} \approx 58 + 25 + 2 + 615 \approx 700\ \mu\text{s}$$

Without traffic isolation the blocking term dominates. This explains why line topologies with embedded switches need scheduled traffic or preemption to hold sub-millisecond cycle times.

### Mechanisms for Achieving Determinism

#### Approach Comparison

```mermaid
flowchart TD
    G["Goal: Bounded latency and jitter"] --> A1["Isolation<br/>Separate physical or logical networks"]
    G --> A2["Priority-based<br/>802.1p, DSCP queues"]
    G --> A3["Time-triggered / scheduled<br/>TDMA, time-aware shaper"]
    G --> A4["Summation / on-the-fly processing<br/>Single frame through all nodes"]
    G --> A5["Preemption<br/>Interrupt long frames"]
    G --> A6["Over-provisioning<br/>Keep utilization low"]
```

| Approach | Principle | Strength | Limitation |
| --- | --- | --- | --- |
| Dedicated network | Control traffic alone on the network | Simple, predictable | No convergence, extra infrastructure |
| Priority queuing (802.1p) | Higher-priority frames served first | Widely available, no synchronization needed | Bounded only if higher-priority load is bounded; still suffers head-of-line blocking |
| Time-triggered scheduling | Transmission slots assigned in time | Strong, provable bounds | Requires synchronized clocks and schedule engineering |
| On-the-fly processing (EtherCAT) | One frame traverses all nodes, each inserting/extracting data | Very short cycles, high efficiency | Specific topology and hardware |
| Frame preemption | Urgent frames interrupt non-critical frames | Reduces blocking to a few hundred nanoseconds | Requires support at both ends of each link |
| Low utilization | Keep link load small so queues stay short | Simple | Wastes capacity; no formal guarantee |
| Token passing / polling | Only the token holder or polled node transmits | Bounded by protocol design | Cycle time grows with node count |

#### Priority Queuing: IEEE 802.1Q and 802.1p

The 802.1Q VLAN tag contains a 3-bit Priority Code Point (PCP), giving eight traffic classes. Switches map PCP values to egress queues, typically using **strict priority** or **weighted round robin** schedulers.

With strict priority, a high-priority frame is never delayed by lower-priority *queued* frames, but can still be delayed by a lower-priority frame that has already *begun transmission*. Its bound is therefore:

$$T_{wc,hp} \le T_{block} + \frac{\sum \text{(burst sizes of higher/equal-priority streams)}}{R} + \text{fixed delays}$$

#### Time-Aware Shaping: IEEE 802.1Qbv

The time-aware shaper opens and closes transmission gates on each egress queue according to a repeating **gate control list (GCL)** synchronized to a common time base.

**Example: Gate schedule for a 250 µs cycle**

| Window | Time (µs) | Open Gates | Purpose |
| --- | --- | --- | --- |
| W1 | 0 to 60 | Queue 7 (scheduled control) | Cyclic control frames |
| W2 | 60 to 70 | None (guard band) | Ensure no best-effort frame overruns W3 |
| W3 | 70 to 250 | Queues 0 to 6 | Best-effort and other traffic |

The guard band must be at least the transmission time of a maximum-size frame if preemption is not used:

$$T_{guard} \ge \frac{8 \cdot L_{max}}{R}$$

At 100 Mbit/s this is about 123 µs, which is a large fraction of a 250 µs cycle. With **frame preemption** the guard band shrinks to roughly the time to transmit the smallest preemptable fragment plus overhead, on the order of a microsecond or less at gigabit rates [Inference: exact figures depend on the fragment size and hardware implementation].

#### Frame Preemption: IEEE 802.1Qbu and 802.3br

Traffic is split into **express** and **preemptable** classes. An express frame can interrupt a preemptable frame in transmission. The interrupted frame is split into fragments (each with its own CRC, minimum fragment size 64 bytes) and resumed afterward. This reduces the per-hop blocking from $T_{block}(L_{max})$ to approximately the transmission time of a minimal fragment.

#### Time Synchronization

Time-triggered mechanisms require a shared notion of time. **IEEE 1588 (PTP)** and its industrial profile **IEEE 802.1AS (gPTP)** synchronize clocks by exchanging timestamped messages.

The classic two-way exchange (Sync, Delay_Req) yields the slave clock offset and mean path delay:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$



$$\text{mean path delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

where $t_1$ is the master send time of Sync, $t_2$ is the slave receive time, $t_3$ is the slave send time of Delay_Req, and $t_4$ is the master receive time.

**Example: PTP offset computation**

Timestamps (ns): $t_1 = 1000$, $t_2 = 1600$, $t_3 = 2000$, $t_4 = 2450$.

$$\text{offset} = \frac{(1600-1000) - (2450-2000)}{2} = \frac{600 - 450}{2} = 75\ \text{ns}$$



$$\text{mean path delay} = \frac{600 + 450}{2} = 525\ \text{ns}$$

The slave clock is 75 ns ahead of the master and would be corrected accordingly. Accuracy depends on path symmetry: an asymmetry of $\Delta$ between forward and reverse delays causes a systematic error of $\Delta/2$. **Hardware timestamping** at the PHY or MAC and **transparent or boundary clocks** in switches remove most of the variable queuing delay from the estimate.

#### Cyclic Communication and the Producer/Consumer Model

Industrial real-time protocols commonly use **cyclic exchange** with a fixed period $T_c$:

- Each cycle, the controller sends outputs and receives inputs.
- A **watchdog** or **timeout counter** at each device (for example, three missed cycles) detects communication loss and drives outputs to a defined safe state.
- Some protocols distinguish a **real-time (RT) channel** for cyclic data from a **non-real-time channel** for parameters and diagnostics (acyclic services on standard TCP/IP or UDP).

For the cyclic scheme to be valid, the sum of the communication chain must fit inside the cycle:

$$T_{c} \ge T_{comp} + T_{comm,wc} + T_{margin}$$

### Real-Time Ethernet Approaches Compared

| Protocol Family | Real-Time Mechanism | Typical Achievable Cycle | Typical Jitter |
| --- | --- | --- | --- |
| Modbus TCP | Standard TCP/IP, no real-time mechanism | Tens to hundreds of ms in practice | Not bounded |
| EtherNet/IP (CIP implicit I/O) | UDP multicast/unicast with priority tagging | About 1 to 10 ms | Not hard-bounded without TSN |
| PROFINET RT | Optimized stack, 802.1p priority, bypasses IP | About 1 to 10 ms | Typically tens of µs to sub-ms |
| PROFINET IRT | Time-scheduled reserved bandwidth with hardware support | Down to about 31.25 µs | Sub-microsecond class |
| EtherCAT | On-the-fly frame processing, distributed clocks | Down to tens of µs | Sub-microsecond class |
| POWERLINK | Time-slot polling (managed by the managing node) | Around 200 µs to a few ms | Around 1 µs class |
| SERCOS III | Time-division on ring/line with synchronized nodes | Down to about 31.25 µs | Sub-microsecond class |
| TSN-based profiles | 802.1AS + 802.1Qbv + 802.1Qbu, etc. | Sub-100 µs to ms, configurable | Bounded by schedule |

[Unverified: reported figures are vendor and specification-level orders of magnitude; actual results vary with node count, payload size, topology, and device hardware.]

#### EtherCAT Cycle Time Estimate

For a single frame traversing $N$ slaves with per-slave forwarding delay $t_{fwd}$, payload transmission time $t_{frame}$, and return path:

$$t_{cycle} \approx t_{frame} + N\,t_{fwd} + t_{cable} + t_{master}$$

**Example**

With $N = 100$ slaves, $t_{fwd} = 0.5\ \mu\text{s}$ (typical order for 100 Mbit/s PHY-based forwarding), a 1000-byte process image at 100 Mbit/s ($t_{frame} = 80\ \mu\text{s}$ plus overhead), cable total 0.5 µs per 100 m aggregated to about 5 µs, and $t_{master} = 20\ \mu\text{s}$:

$$t_{cycle} \approx 80 + 100 \times 0.5 + 5 + 20 = 155\ \mu\text{s}$$

A conventional polled protocol exchanging one frame per device would need at least 100 separate frames per cycle, illustrating why summation-frame methods reach short cycles with many nodes.

#### Polled Master/Slave Cycle Estimate

For a master polling $N$ slaves with transaction time $t_{tx}$ and turnaround $t_{turn}$:

$$t_{cycle} \approx N\,(t_{tx} + t_{turn})$$

**Example**

For $N = 30$, $t_{tx} = 0.3\ \text{ms}$, $t_{turn} = 0.1\ \text{ms}$:

$$t_{cycle} \approx 30 \times 0.4 = 12\ \text{ms}$$

Cycle time scales linearly with node count, a fundamental limit of simple polling.

### Utilization, Queuing Theory, and Bounds

#### Utilization

Link utilization $U$ is the fraction of capacity in use:

$$U = \frac{\sum_i \frac{8 L_i}{T_i}}{R}$$

where stream $i$ sends frames of $L_i$ bytes every $T_i$ seconds.

**Example**

Twenty cyclic streams of 100 bytes (120 bytes on the wire) every 1 ms on a 100 Mbit/s link:

$$U = \frac{20 \times 8 \times 120 / 0.001}{100 \times 10^{6}} = \frac{19.2 \times 10^{6}}{100 \times 10^{6}} = 0.192 = 19.2\%$$

#### Why Average Utilization Does Not Guarantee Determinism

For a simple M/M/1 queue, mean waiting time grows sharply as $U \to 1$:

$$W_q = \frac{U}{1 - U} \cdot \frac{1}{\mu}$$

where $\mu$ is the service rate (frames per second). Real industrial traffic is not Poisson, since cyclic streams are periodic, but bursts caused by synchronized cycles (many devices sending at the same instant) can create transient queues that momentarily behave like high utilization even when the average is low.

**Key Points**

- Keeping utilization low reduces queuing delay statistically but does not provide a mathematical bound.
- Network calculus and scheduling analysis provide **worst-case** bounds. TSN configuration tools use these ideas to compute schedules.
- **Synchronized bursts** are a common cause of transient delay in cyclic networks. Staggering transmission offsets across devices reduces them.

### Timing Budgeting Methodology

#### Step-by-Step Approach

```mermaid
flowchart TD
    S1["1. Identify the control function and its<br/>dynamic requirement (bandwidth, phase margin)"] --> S2["2. Derive maximum total loop delay<br/>and jitter tolerance"]
    S2 --> S3["3. Allocate budget to sensing, computation,<br/>communication, actuation"]
    S3 --> S4["4. Compute worst-case network latency<br/>for the chosen topology and traffic mix"]
    S4 --> S5{"Budget met?"}
    S5 -- "No" --> S6["Adjust: shorten cycle, reduce hops, add scheduling,<br/>preemption, or isolate traffic"]
    S6 --> S4
    S5 -- "Yes" --> S7["5. Add margin and define watchdog / safe state"]
    S7 --> S8["6. Validate by measurement under peak load"]
```

**Example: Complete budget for a packaging machine axis**

Requirement: total loop delay $\le 1\ \text{ms}$, with jitter $\le 50\ \mu\text{s}$.

| Element | Budget (µs) | Notes |
| --- | --- | --- |
| Sensor sampling and encoder interface | 100 | Includes conversion |
| Drive input processing | 50 | Fieldbus interface to control loop |
| Network worst-case (both directions) | 300 | Scheduled traffic on 100 Mbit/s line topology |
| Controller cycle (half-period average) | 250 | Cycle time 500 µs, sampling delay $T_s/2$ |
| Control algorithm execution | 100 | Worst-case execution time |
| Output update and actuator interface | 100 | Power stage latency |
| **Total** | **900** | Leaves about 100 µs margin |

The design passes if measurements confirm each element stays within its allocation, including the network under peak background load.

### Measurement and Verification

Determinism must be measured, not assumed. Datasheet claims apply under specific conditions that may differ from the installation.

#### Measurement Methods

| Method | What It Measures | Notes |
| --- | --- | --- |
| Hardware-timestamped packet capture (TAP with precision timestamps) | One-way latency and jitter between two points | Requires synchronized capture clocks |
| Round-trip ping-pong test | RTT distribution, approximates two-way delay | Simple; assumes symmetry for one-way estimates |
| Oscilloscope or logic analyzer on I/O | End-to-end from input signal to output response | Includes the entire chain including device I/O |
| Cycle time monitoring in the controller | Actual cycle period and overruns | Vendor diagnostics; reveals task jitter |
| Network calculus / simulation | Predicted worst-case bounds | Validates design before deployment |
| Stress testing | Behavior under background load, broadcasts, faults | Reveals worst-case tail latencies |

#### Statistics That Matter

| Statistic | Why It Matters |
| --- | --- |
| Maximum | Determines hard deadline compliance |
| 99.9th / 99.99th / 99.999th percentile | Captures rare tail events relevant to long-running systems |
| Standard deviation | Characterizes typical spread |
| Histogram | Reveals multimodal behavior, for example periodic spikes from a background task |
| Packet loss count | Confirms loss remains zero or within tolerance |
| Missed-deadline counter | Direct measure of real-time violations |

Because rare events matter over long operating times, the number of cycles is large. A 1 ms cycle runs about $8.64 \times 10^{7}$ times per day:

$$N_{cycles/day} = \frac{86{,}400\ \text{s}}{0.001\ \text{s}} = 8.64 \times 10^{7}$$

A tail event with probability $10^{-6}$ per cycle would occur about 86 times per day, so a hard real-time design requires *provable bounds* or extremely small violation probabilities, not just good averages.

**Example: Detecting a periodic spike**

Suppose a histogram of 1,000,000 cycle-time measurements shows 99.9% between 495 and 505 µs, with a small cluster near 900 µs occurring exactly every 5 seconds. This periodicity suggests a background task (for example a diagnostic or logging routine) is preempting the real-time task. The fix is to reassign priorities, isolate CPU cores, or reschedule the background task, rather than to increase network bandwidth.

### Handling Faults and Timing Violations

Determinism includes defined behavior when timing guarantees fail.

| Mechanism | Function |
| --- | --- |
| Watchdog timers | Detect missing cyclic data and trigger a safe state |
| Timeout counters | Tolerate a defined number of missed cycles before declaring failure |
| Sequence counters | Detect lost, duplicated, or reordered messages |
| Fail-safe or fail-hold output states | Define outputs on communication loss |
| Redundant paths | Continue operation on link failure (PRP, HSR, 802.1CB) |
| Ring redundancy protocols | Recover in bounded time (MRP, DLR) |
| Safety protocols (black channel) | PROFIsafe, CIP Safety, FSoE add CRC, counters, and time expectation on top of any transport |

The **black channel** principle used by functional safety protocols treats the underlying network as untrusted: safety is ensured by end-to-end mechanisms (CRC, consecutive numbering, watchdog time, connection authentication codes) in the safety layer, so the standard network need not itself be certified. The **safety response time** includes communication delay, watchdog time, and the device's reaction time, so latency and jitter bounds feed directly into safety calculations.

### Latency, Jitter, and Determinism in Wireless Networks

Wireless links add contention, interference, and retransmission that make strict determinism harder.

| Technology | Timing Characteristics | Notes |
| --- | --- | --- |
| Wi-Fi (802.11) | Contention-based access (CSMA/CA); latency varies with load | Wi-Fi 6/7 features (OFDMA, Target Wake Time, multi-link operation) improve scheduling, but bounded latency is difficult |
| Private 5G (URLLC) | Scheduled access with configured grants, short transmission time intervals | Targets around 1 ms latency with very high reliability [Unverified: real deployments depend on release, spectrum, configuration, and radio conditions] |
| IO-Link Wireless | Time-slotted cyclic protocol with frequency hopping | Designed for cyclic sensor/actuator communication in a local cell |
| WirelessHART / ISA100 | TDMA with channel hopping | Suited to slow process data (hundreds of ms to seconds) |
| Bluetooth Low Energy | Connection intervals of milliseconds | Not intended for hard real-time control |

Wireless reliability is improved through diversity (multiple antennas, frequency hopping, multi-connectivity), redundancy, and careful RF planning. Hard real-time control over wireless remains application-specific and should be validated by site measurements.

### Design Guidelines

1. **Quantify requirements first**: derive required cycle time, maximum latency, and jitter from the control function, not from protocol marketing figures.
2. **Separate traffic classes**: isolate hard real-time traffic through VLANs, priority queues, dedicated links, or TSN schedules, and keep bulk IT traffic away from control paths.
3. **Minimize hops** on time-critical paths, since every hop adds serialization, switching, and potential blocking delay.
4. **Prefer full-duplex switched links** and eliminate hubs or shared media.
5. **Use hardware timestamping** and, where synchronization is required, PTP or gPTP with hardware support in every device on the path.
6. **Control multicast and broadcast** with IGMP snooping, storm control, and VLANs.
7. **Stagger cyclic transmissions** so that many devices do not send at the same instant.
8. **Design the endpoint for real time**: use a real-time operating system or firmware, avoid dynamic memory allocation in cyclic tasks, and analyze worst-case execution time.
9. **Define fault behavior**: watchdogs, timeouts, safe states, and redundancy appropriate to the safety and availability requirements.
10. **Verify by measurement** under peak load and with injected disturbances, and re-verify after network or software changes.
11. **Plan headroom**: keep margin between the computed worst case and the deadline to account for tolerances, cable variations, and future expansion.
12. **Document assumptions**: record traffic profiles, maximum node counts, and schedules so later changes do not silently invalidate the timing analysis.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Judging a network by average latency | Rare spikes cause missed deadlines and intermittent faults |
| Assuming higher bandwidth guarantees determinism | Queuing and blocking behavior still produce jitter |
| Sharing links between control and bulk traffic without prioritization | Head-of-line blocking delays cyclic frames |
| Ignoring endpoint software jitter | Operating system scheduling dominates network delay |
| Enabling unmanaged multicast | Flooding of control traffic and switch buffers |
| Using software timestamps for tight synchronization | Timestamp error hides in OS delays |
| Overlooking asymmetric paths in PTP | Systematic clock offset equal to half the asymmetry |
| Not testing under worst-case load | Design passes in the lab but fails during production peaks |
| Ignoring redundancy recovery time | Ring reconfiguration interrupts hard real-time cycles |
| Adding devices without re-checking the timing budget | Cycle overruns and jitter growth after expansion |

### Conclusion

Determinism, latency, jitter, and real-time requirements form the timing foundation of industrial communication. Latency describes delay, jitter describes its variability, and determinism requires that both be bounded under all specified conditions. Control performance and safety are governed by worst-case behavior, so designers derive delay and jitter budgets from control dynamics, decompose them across sensing, computation, communication, and actuation, and select mechanisms (dedicated networks, priority queuing, time-triggered scheduling, on-the-fly processing, frame preemption, and time synchronization) that provide provable bounds. Endpoint software behavior is as important as network behavior. Finally, timing claims must be verified by measurement under peak load, with watchdogs and safe states defined for the cases where guarantees fail.

### Related Topics

- IEEE 802.1 Time-Sensitive Networking: 802.1AS, 802.1Qbv, 802.1Qbu/802.3br, 802.1CB, 802.1Qci
- IEEE 1588 Precision Time Protocol and industrial profiles
- PROFINET RT and IRT scheduling
- EtherCAT distributed clocks and process data mapping
- POWERLINK and SERCOS III cycle structures
- Network calculus and worst-case delay analysis
- Real-time operating systems and PREEMPT_RT Linux for industrial controllers
- Worst-case execution time analysis
- Functional safety communication and the black channel principle
- Redundancy protocols: MRP, DLR, PRP, HSR, FRER
- Control loop stability, phase margin, and delay compensation
- Multicast management: IGMP snooping and storm control in industrial networks
- Wireless determinism: private 5G URLLC, Wi-Fi 6/7 features, IO-Link Wireless
- Timing measurement tools: hardware timestamping, TAPs, and protocol analyzers
- TSN configuration models (IEEE 802.1Qcc) and IEC/IEEE 60802 profile
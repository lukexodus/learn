## Hard Real-Time versus Soft Real-Time Communication


### Overview

A **real-time system** is one whose correctness depends not only on the logical result of a computation or message exchange but also on the **time** at which the result is delivered. In industrial communication, this translates to a requirement that a message reach its destination within a specified **deadline**.

Real-time requirements are classified by the **consequence of missing a deadline**:

- **Hard real-time**: a missed deadline is a system failure. The late result is worthless or harmful, and the consequences may be catastrophic (injury, equipment destruction, loss of product, safety violation).
- **Firm real-time**: a missed deadline makes the result worthless, but the failure is not catastrophic. An occasional miss is tolerable; frequent misses degrade quality or trigger fault handling.
- **Soft real-time**: a missed deadline degrades the value of the result but does not invalidate it. Performance degrades gracefully as lateness increases.

"Real-time" therefore does **not** mean "fast." A hard real-time network may run at a modest data rate yet still guarantee every deadline, whereas a very fast best-effort network may not guarantee any.

**Key Points**

- The defining question is *what happens when a deadline is missed*, not how short the deadline is.
- Hard real-time requires **provable worst-case bounds**; soft real-time is satisfied by good **average or statistical** behavior.
- Most industrial plants host all classes at once, so architectures must isolate or schedule them.
- The classification is per **function**, not per network. One cable may carry hard, firm, and soft traffic simultaneously.

### Formal Definitions

#### Deadline Types

For a message released at time $r$ (release or generation time) with relative deadline $D$, the absolute deadline is $d = r + D$. Let $c$ be the completion (delivery) time, and define the **lateness**:

$$L = c - d$$

A message meets its deadline if $L \le 0$. The **tardiness** is:

$$\text{tardiness} = \max(0,\, L)$$

#### Value Functions

The distinction between classes is often illustrated by a **value (utility) function** $v(c)$ describing the usefulness of a result as a function of completion time:

```mermaid
flowchart LR
    subgraph HARD["Hard real-time"]
        H1["Value = full until deadline"] --> H2["Value drops to negative / catastrophic after deadline"]
    end
    subgraph FIRM["Firm real-time"]
        F1["Value = full until deadline"] --> F2["Value drops to zero after deadline<br/>Late result discarded"]
    end
    subgraph SOFT["Soft real-time"]
        S1["Value = full until deadline"] --> S2["Value decays gradually after deadline<br/>Late result still partly useful"]
    end
```

| Class | Value Before Deadline | Value After Deadline | Typical Handling of a Miss |
| --- | --- | --- | --- |
| Hard | Full | Zero or negative (harm) | Safe state, shutdown, alarm |
| Firm | Full | Zero | Discard late data, count the miss |
| Soft | Full | Decays gradually | Accept late data, log degradation |

#### Timing Properties Recap

| Property | Meaning |
| --- | --- |
| Latency | Elapsed time from send to receive |
| Jitter | Variation of latency (or of the transmission period) |
| Determinism | Latency and jitter are guaranteed to lie within known bounds |
| Deadline | Latest acceptable delivery time |
| Period | Interval between successive messages of a cyclic stream |
| Response time | Time from a triggering event to the completed reaction |

### Hard Real-Time Communication

#### Characteristics

- Every message must meet its deadline, without exception, under all specified operating conditions including worst-case traffic and defined fault scenarios.
- Timing guarantees must be **provable** through analysis (for example, worst-case delay computation), not merely observed in testing.
- Design targets the **worst case**, not the average.
- Loss of a message or a violated deadline is treated as a **fault** that triggers a defined safe reaction (watchdog, fail-safe state, redundant path activation).
- Typically combined with **redundancy** and **diagnostics**.

#### Typical Applications

| Application | Reason It Is Hard Real-Time |
| --- | --- |
| Emergency stop and safety interlocks | A late stop command may cause injury; safety response time is bounded by standards |
| Multi-axis motion control (CNC, robotics, printing) | Late or jittery setpoints cause path errors, vibration, or mechanical damage |
| Electronic gearing and camming | Axes must remain phase-locked |
| High-speed packaging and pick-and-place | Product position depends on precise timing |
| Power system protection (for example IEC 61850 GOOSE tripping) | Fault clearing times are critical to grid stability [Inference: typical trip message targets are a few milliseconds] |
| Fast closed-loop drive control (current and torque loops) | Loop stability depends on bounded delay |
| Automotive and mobile machinery control (CAN, TTCAN, FlexRay) | Vehicle dynamics and safety functions |

#### Mechanisms Providing Hard Guarantees

```mermaid
flowchart TD
    HRT["Hard real-time guarantee"] --> M1["Time-triggered communication<br/>TDMA slots, gate schedules"]
    HRT --> M2["Reserved bandwidth<br/>IRT reserved phase, TSN scheduled traffic"]
    HRT --> M3["Summation frame / on-the-fly<br/>EtherCAT"]
    HRT --> M4["Bounded polling<br/>Master-controlled access"]
    HRT --> M5["Frame preemption<br/>802.1Qbu / 802.3br"]
    HRT --> M6["Clock synchronization<br/>PTP / 802.1AS, distributed clocks"]
    HRT --> M7["Redundancy with zero recovery<br/>PRP, HSR, 802.1CB"]
    HRT --> M8["Isolation<br/>Dedicated network or VLAN/queue"]
```

| Mechanism | How It Bounds Latency |
| --- | --- |
| Time-triggered scheduling (TDMA) | Each stream owns a transmission window; no contention |
| Reserved bandwidth phases (PROFINET IRT) | A dedicated portion of each cycle is reserved for real-time frames |
| Time-aware shaper (IEEE 802.1Qbv) | Gate control list opens queues only at planned times |
| Frame preemption (IEEE 802.1Qbu / 802.3br) | Removes long-frame blocking |
| Summation frame processing (EtherCAT) | One frame collects and delivers all data on the fly |
| Master/slave polling | Access controlled by the master, cycle time deterministic |
| Token passing with bounded hold time | Worst-case token rotation time is computable |
| Dedicated physical network | Removes contention from other traffic |
| Hardware timestamping and synchronized clocks | Removes software timing variability |

#### Worst-Case Delay Analysis

For a hard real-time stream, the end-to-end worst-case delay across $H$ hops is a sum of bounded terms:

$$T_{wc} = \sum_{k=1}^{H}\left(T_{ser,k} + T_{prop,k} + T_{proc,k} + T_{block,k} + T_{int,k}\right) + T_{endpoints}$$

where $T_{block,k}$ is the blocking due to a lower-priority frame already in transmission, $T_{int,k}$ is interference from other same-or-higher-priority traffic, and $T_{endpoints}$ covers sender and receiver processing.

Blocking without preemption:

$$T_{block} = \frac{8\,L_{max}}{R}$$

**Example: Priority-based worst case on a 100 Mbit/s line**

A control frame (120 bytes on the wire) crosses 4 switches. Other high-priority streams can contribute at most one 120-byte frame ahead of it per hop (worst-case interference), each switch adds 4 µs internal latency, and a 1542-byte best-effort frame may block at each hop.

Per hop:

- Serialization of own frame: $\frac{8 \times 120}{10^{8}} = 9.6\ \mu\text{s}$
- Interference (one extra high-priority frame): $9.6\ \mu\text{s}$
- Switch processing: $4\ \mu\text{s}$
- Blocking: $\frac{8 \times 1542}{10^{8}} = 123.4\ \mu\text{s}$

Per-hop total is about $146.6\ \mu\text{s}$. Over 4 switches (5 links, with the last link's serialization included, plus about 2 µs propagation):

$$T_{wc} \approx 4 \times 146.6 + 9.6 + 2 \approx 598\ \mu\text{s}$$

If the application deadline is 500 µs, this strict-priority design **fails**, and the designer must introduce preemption, scheduled traffic, fewer hops, or a faster link. With 802.1Qbu preemption, the blocking term drops from about 123 µs to roughly the transmission time of a minimum preemptable fragment (on the order of a few microseconds at 100 Mbit/s):

$$T_{wc,preempt} \approx 4 \times (9.6 + 9.6 + 4 + \approx 10) + 9.6 + 2 \approx 144\ \mu\text{s}$$

[Inference: the residual per-hop blocking with preemption depends on fragment size, hardware implementation, and inter-frame gap handling, so the figure of about 10 µs is illustrative.]

#### Schedulability of Cyclic Streams

For a set of periodic streams on a shared link, a necessary condition for feasibility is that utilization does not exceed capacity:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le 1$$

where $C_i = 8L_i/R$ is the transmission time of stream $i$ and $T_i$ its period. For fixed-priority non-preemptive scheduling, response-time analysis gives a stricter test. The worst-case response time of stream $i$ is found iteratively:

$$w_i^{(n+1)} = B_i + \sum_{j \in hp(i)}\left\lceil\frac{w_i^{(n)} + \epsilon}{T_j}\right\rceil C_j, \qquad R_i = w_i + C_i$$

where $B_i$ is the maximum blocking from lower-priority frames, $hp(i)$ is the set of higher-priority streams, and $\epsilon$ is a small positive value (one bit time). The stream is schedulable if $R_i \le D_i$. This is the classic analysis developed for CAN and extended to switched Ethernet.

**Example: CAN-style response-time analysis**

Two streams on a 100 Mbit/s link, non-preemptive strict priority:

| Stream | $C_i$ (µs) | $T_i$ (µs) | $D_i$ (µs) | Priority |
| --- | --- | --- | --- | --- |
| A (high) | 10 | 500 | 300 | 1 |
| B (low) | 10 | 1000 | 800 | 2 |

Lower-priority blocking for A: one maximum frame, $B_A = 123\ \mu\text{s}$. A has no higher-priority interference, so:

$$R_A = B_A + C_A = 123 + 10 = 133\ \mu\text{s} \le 300\ \mu\text{s}$$

For B, blocking from lower-priority frames is zero (B is lowest), and interference comes from A:

$$w_B^{(0)} = 0 \Rightarrow w_B^{(1)} = \left\lceil\frac{0 + \epsilon}{500}\right\rceil \times 10 = 10 \Rightarrow w_B^{(2)} = \left\lceil\frac{10+\epsilon}{500}\right\rceil \times 10 = 10$$



$$R_B = 10 + 10 = 20\ \mu\text{s} \le 800\ \mu\text{s}$$

Both are schedulable. Note the counterintuitive result that the high-priority stream has the *larger* worst-case delay here because of blocking by a maximum-size frame.

#### Time-Triggered versus Event-Triggered Communication

| Aspect | Time-Triggered (TT) | Event-Triggered (ET) |
| --- | --- | --- |
| Transmission initiated by | Global schedule / clock | Occurrence of an event |
| Access to medium | Pre-planned, conflict-free | Arbitrated at run time |
| Latency | Fixed, minimal jitter | Variable, depends on load |
| Bandwidth efficiency | Reserved slots may go unused | Efficient for sporadic data |
| Flexibility | Low; schedule changes need planning | High |
| Fault detection | Easy: absent message at its slot is an error | Requires timeouts |
| Examples | TTEthernet, TTCAN, FlexRay static segment, TSN 802.1Qbv, PROFINET IRT | Standard Ethernet with priorities, CAN, EtherNet/IP explicit messaging |

### Soft Real-Time Communication

#### Characteristics

- Deadlines are **targets**. Occasional or moderate misses degrade performance but do not cause system failure.
- Quality is assessed **statistically** (percentiles, mean, acceptable violation ratio) rather than by proofs.
- Best-effort or priority-based delivery over standard networks is usually adequate.
- Typically no redundancy requirement beyond normal reliability, and the system tolerates retries.

#### Typical Applications

| Application | Why Soft Real-Time Is Adequate |
| --- | --- |
| HMI screen updates and operator displays | A 200 ms delay is noticeable but harmless |
| Trend logging and historians | Data is time-stamped at the source, so late arrival does not corrupt the record |
| SCADA polling of slow processes | Process time constants are seconds to minutes |
| Alarm annunciation | Seconds of delay are usually acceptable (with exceptions for critical alarms) |
| Condition monitoring and analytics | Data is buffered and processed offline or in batches |
| Recipe and batch download | Not time-critical during execution |
| MES and ERP data exchange | Minutes to hours |
| Video streaming for inspection or remote support | Frame drops degrade quality gracefully |

#### Statistical Description

Soft real-time performance is described by the **distribution** of latency rather than a single bound. Common metrics:

| Metric | Meaning |
| --- | --- |
| Mean latency | Average delay |
| Median (p50) | Typical delay |
| Percentiles (p95, p99, p99.9) | Tail behavior; the delay below which the given fraction of messages fall |
| Deadline miss ratio | Fraction of messages later than the deadline |
| Throughput | Delivered messages per second |

The deadline miss ratio over $N$ messages, $M$ of which were late:

$$\rho_{miss} = \frac{M}{N}$$

**Example: Percentile compliance check**

A historian data stream requires that 99% of samples arrive within 2 s. Measurements over 100,000 samples show 99.4% within 2 s.

$$\rho_{miss} = 1 - 0.994 = 0.006 = 0.6\% \le 1\%$$

The soft requirement is met. For a hard real-time requirement, even a single violation in 100,000 samples would represent a failure of the guarantee.

#### Queuing Effects in Soft Real-Time Networks

For a simple M/M/1 model with arrival rate $\lambda$ and service rate $\mu$ (utilization $\rho = \lambda/\mu$), the mean time in system is:

$$W = \frac{1}{\mu - \lambda} = \frac{1}{\mu(1-\rho)}$$

and the probability that the delay exceeds $t$ is:

$$P(T > t) = e^{-(\mu - \lambda)t}$$

**Example**

A link forwards frames at $\mu = 50{,}000$ frames/s with an offered load of $\lambda = 40{,}000$ frames/s ($\rho = 0.8$):

$$W = \frac{1}{50{,}000 - 40{,}000} = 100\ \mu\text{s}$$



$$P(T > 500\ \mu\text{s}) = e^{-10{,}000 \times 0.0005} = e^{-5} \approx 0.0067$$

About 0.67% of frames exceed 500 µs, which may be acceptable for soft real-time traffic but is unacceptable for hard real-time traffic where the bound must always hold. [Inference: real industrial traffic is often periodic or bursty rather than Poisson, so the M/M/1 model is an approximation that illustrates the statistical, non-guaranteed nature of best-effort delay.]

### Firm Real-Time Communication

Firm real-time occupies the middle ground: late messages are useless and discarded, but the system tolerates a bounded number of misses.

- **Typical example**: a sampled-data control loop where a late sensor sample is dropped and the controller uses the previous value or a prediction.
- **Weakly-hard constraints** formalize tolerance to misses, for example "at most $m$ deadline misses in any window of $k$ consecutive messages," written $(m, k)$.

**Example: Weakly-hard constraint**

A control loop tolerates at most 2 missed updates in any 10 consecutive cycles, a $(2, 10)$ constraint. A network showing a 1% random loss probability has probability of more than 2 misses in a 10-message window:

$$P(X > 2) = 1 - \sum_{j=0}^{2}\binom{10}{j}(0.01)^j(0.99)^{10-j} \approx 1.1 \times 10^{-4}$$

That is roughly 1 window in 9,000, and at a 1 ms cycle it occurs about every 9 seconds on average, which may violate a high-availability requirement even though individual losses are rare. [Inference: independence of losses is assumed; correlated (bursty) losses change the result significantly.]

### Comparison of Hard, Firm, and Soft Real-Time

| Attribute | Hard | Firm | Soft |
| --- | --- | --- | --- |
| Consequence of deadline miss | Catastrophic or unacceptable | Result discarded, quality degrades | Reduced value |
| Guarantee type | Deterministic, provable worst case | Bounded miss tolerance | Statistical / best effort |
| Design target | Worst case | Worst case with limited tolerance | Average / percentile |
| Verification | Analysis (network calculus, schedulability) plus measurement | Analysis plus statistical testing | Measurement and monitoring |
| Redundancy | Commonly required | Sometimes | Rarely |
| Typical cycle times | µs to a few ms | ms | 10s of ms to seconds |
| Typical mechanisms | TDMA, IRT, TSN scheduling, summation frame | Priority queuing with margin | Standard TCP/UDP, best effort |
| Cost and complexity | High | Medium | Low |
| Handling of a miss | Safe state or fail-over | Skip and continue | Accept and continue |
| Examples | E-stop, servo synchronization | Sampled control with tolerance | HMI, historian, MES |

### Protocol Mapping

#### Typical Classification of Industrial Protocols

| Protocol / Technology | Real-Time Class Supported | Basis |
| --- | --- | --- |
| EtherCAT | Hard | Summation frame with distributed clocks |
| PROFINET IRT | Hard | Time-scheduled reserved bandwidth |
| SERCOS III | Hard | Cyclic time-division on ring/line |
| POWERLINK | Hard | Time-slot polling managed by a managing node |
| TSN (802.1Qbv/Qbu/AS) | Hard (when configured with a schedule) | Gate control lists, preemption, synchronized time |
| TTEthernet | Hard | Time-triggered traffic class |
| FlexRay static segment | Hard | TDMA in vehicles |
| CAN (with bounded utilization and analysis) | Hard or firm | Priority arbitration with response-time analysis |
| PROFINET RT | Firm to soft (often ms-class) | Priority tagging, optimized stack |
| EtherNet/IP implicit I/O | Firm to soft (harder with TSN) | UDP with priority, CIP |
| PROFIBUS DP | Firm to hard (cyclic master/slave, bounded cycle) | Token/polling with computable cycle |
| Modbus RTU | Soft to firm | Master polling, serial timing |
| Modbus TCP | Soft | TCP/IP, no timing guarantees |
| OPC UA client/server | Soft | Request/response over TCP |
| OPC UA Pub/Sub over UDP | Soft to firm | Depends on the network |
| OPC UA Pub/Sub over TSN | Firm to hard | Combines OPC UA with TSN scheduling |
| MQTT | Soft | TCP-based broker messaging |
| HTTP / REST | Soft | Request/response over TCP |

[Unverified: classification depends on configuration, device implementation, node count, and network design; the table gives typical placements, not absolute categories.]

#### Cyclic Times by Class (Orders of Magnitude)

| Class | Typical Cycle or Response |
| --- | --- |
| Hard, isochronous motion | 31.25 µs to 1 ms |
| Hard, safety and protection | Sub-ms to a few ms, derived from safety response time |
| Firm, discrete I/O control | 1 to 10 ms |
| Soft, process supervision | 100 ms to seconds |
| Soft, enterprise data | Seconds to minutes |

### Why TCP Is Unsuited to Hard Real-Time

TCP provides reliability through acknowledgment, retransmission, and congestion control, all of which introduce **unbounded and variable delay**:

- **Retransmission timeout (RTO)**: after loss, TCP waits for a timer (minimum commonly around 200 ms in many implementations, though tunable) before retransmitting.
- **Congestion control**: throughput and latency vary as the congestion window changes.
- **Head-of-line blocking**: a lost segment delays delivery of all later data in the byte stream, even data that has already arrived.
- **Nagle's algorithm and delayed ACK**: can add tens to hundreds of milliseconds unless disabled (`TCP_NODELAY`).
- **Connection setup**: three-way handshake before data flows.

For cyclic control data, where the freshest sample is more useful than a retransmitted old one, **UDP** or a dedicated Layer 2 real-time protocol is preferred: a lost frame is superseded by the next cycle's frame.

**Example: Effect of head-of-line blocking**

A sensor sends a value every 2 ms over TCP. One segment is lost, and the sender's retransmission timer is 200 ms. During that time, 100 subsequent values queue behind the lost one at the receiver. The control loop receives a burst of stale data after a 200 ms gap, a violation for any application with a deadline below 200 ms. With UDP, the receiver would simply use the next cycle's value 2 ms later.

### Operating System and Endpoint Considerations

Communication timing depends on the endpoints as much as on the network.

| Endpoint Characteristic | Hard Real-Time | Soft Real-Time |
| --- | --- | --- |
| Operating system | RTOS (VxWorks, QNX, FreeRTOS, Zephyr) or Linux with PREEMPT_RT plus isolation; or bare-metal / firmware | General-purpose OS (Windows, standard Linux) |
| Scheduling | Fixed-priority or deadline scheduling, priority inheritance | Time-sharing scheduler |
| Interrupt handling | Bounded interrupt latency, short handlers | Not tightly bounded |
| Memory | Pre-allocated, locked; no page faults in cyclic path | Dynamic allocation acceptable |
| Timestamping | Hardware timestamping at PHY/MAC | Software timestamping acceptable |
| Network stack | Real-time stack or hardware offload (ASIC/FPGA) | Standard kernel stack |
| Verification | Worst-case execution time (WCET) analysis | Load testing |

**Example: OS jitter dominates network jitter**

A soft PLC on a standard PC operating system runs a 1 ms cyclic task. Measurements show a mean cycle time of 1.00 ms but occasional 12 ms overruns caused by kernel activity. Even on a perfectly deterministic network, the application cannot meet a hard 1 ms deadline. Moving the task to a real-time kernel with isolated cores, or to dedicated hardware, is required before improving the network makes any difference.

### Mixed-Criticality Networks

Modern plants converge traffic classes on shared infrastructure. The design challenge is to **protect hard real-time traffic** while allowing soft traffic to use leftover capacity.

```mermaid
flowchart TD
    subgraph LINK["Shared Ethernet link, repeating cycle"]
        direction LR
        W1["Window 1<br/>Scheduled hard real-time<br/>(gates: TC7 open)"] --> W2["Guard band /<br/>preemption margin"] --> W3["Window 2<br/>Firm real-time<br/>(gates: TC5-6 open)"] --> W4["Window 3<br/>Best effort / soft<br/>(gates: TC0-4 open)"]
    end
```

#### Traffic Class Assignment Example

| Traffic Class (PCP) | Traffic | Mechanism |
| --- | --- | --- |
| 7 | Network control and time synchronization (PTP) | Highest priority, express |
| 6 | Scheduled hard real-time control | Time-aware shaper window, express |
| 5 | Safety (black channel) if not scheduled | High priority, bounded |
| 4 | Firm real-time cyclic I/O | Strict priority |
| 3 | Alarms and events | Priority with rate limit |
| 2 | Supervisory (SCADA, OPC UA) | Weighted share |
| 1 | Diagnostics and configuration | Low priority |
| 0 | Best-effort IT (email, file transfer, updates) | Lowest, rate-limited |

#### Protection Mechanisms

| Mechanism | Purpose |
| --- | --- |
| Per-stream filtering and policing (IEEE 802.1Qci) | Drop or limit frames from a stream that exceeds its contract, preventing a faulty talker from harming others |
| Rate limiting and storm control | Bound broadcast, multicast, and bulk traffic |
| Traffic shaping at sources | Smooth bursts before they enter the network |
| Admission control and stream reservation | Refuse new streams that would violate existing guarantees |
| Offline schedule computation and validation | Ensure the schedule is feasible before deployment |
| Monitoring and deviation alarms | Detect timing violations at run time |

**Key Points**

- A guarantee holds only if all traffic obeys its declared contract. A single misbehaving high-priority sender can break the guarantees of others unless ingress policing is applied.
- Adding a device or stream to a hard real-time network requires re-checking the schedule or admission criteria.

### Design Methodology

```mermaid
flowchart TD
    S1["1. List all communication functions"] --> S2["2. Classify each: hard / firm / soft<br/>Based on consequence of a miss"]
    S2 --> S3["3. Quantify deadline, period, jitter, loss tolerance per function"]
    S3 --> S4["4. Choose transport per class<br/>Dedicated RT protocol, TSN, or best effort"]
    S4 --> S5["5. Analyze worst case for hard traffic<br/>Schedulability, network calculus, schedule synthesis"]
    S5 --> S6{"Deadlines met with margin?"}
    S6 -- "No" --> S7["Adjust topology, rate, priorities,<br/>preemption, cycle time, or isolation"]
    S7 --> S5
    S6 -- "Yes" --> S8["6. Define fault behavior<br/>Watchdogs, safe states, redundancy"]
    S8 --> S9["7. Validate by measurement under peak load"]
    S9 --> S10["8. Monitor in operation, control changes"]
```

**Example: Classifying functions in a bottling line**

| Function | Deadline | Miss Consequence | Class | Chosen Approach |
| --- | --- | --- | --- | --- |
| Emergency stop to safe torque off | 20 ms end-to-end | Injury risk | Hard | Safety profile over scheduled TSN or IRT class |
| Filler and capper servo synchronization | 500 µs cycle, 1 µs jitter | Product damage | Hard | EtherCAT or PROFINET IRT |
| Conveyor speed setpoints | 5 ms | Minor product spacing error | Firm | PROFINET RT / EtherNet/IP with priority |
| Fill-level trend to historian | 1 s | None | Soft | OPC UA over standard UDP/TCP |
| Batch recipe download | 30 s | Delayed start | Soft | Standard TCP, best effort |
| Production report to MES | Minutes | None | Soft | Brokered messaging via IDMZ |

The design uses one physical network with a TSN schedule for the hard classes, priority queues for firm traffic, and best effort for the rest, with policing at every ingress port.

### Validation and Measurement

| Activity | Hard Real-Time | Soft Real-Time |
| --- | --- | --- |
| Primary statistic | Maximum (worst case) observed, with an analytical upper bound | Percentiles (p95, p99, p99.9) and miss ratio |
| Test duration | Long enough to expose rare events; supported by analysis | Representative operating periods |
| Load conditions | Worst-case background traffic, fault injection, maximum node count | Typical and peak loads |
| Tools | Hardware-timestamped capture, oscilloscope on I/O, cycle-time diagnostics | Standard monitoring, packet capture, application logs |
| Acceptance | Zero violations plus a valid analytical bound | Miss ratio below the specified threshold |

An observed maximum is only a **lower bound** on the true worst case. Even a very long test cannot prove a hard bound, because the worst-case combination of events may be rare. Analytical methods (for example network calculus, response-time analysis, or schedule verification) supply the proof, and measurements confirm that the model matches reality.

For a run with $N$ cycles and zero observed violations, an approximate 95% upper confidence bound on the true violation probability per cycle (the "rule of three") is:

$$p_{upper} \approx \frac{3}{N}$$

**Example**

After $N = 10^{8}$ error-free cycles (about 28 hours at a 1 ms cycle), the violation probability is bounded by $3 \times 10^{-8}$ per cycle with 95% confidence. At $10^{3}$ cycles per second, this still allows a violation roughly once every 9 hours in the worst credible case. That is not a hard guarantee, which underlines why hard real-time claims rest on analysis, not on testing alone. [Inference: the rule of three assumes independent, identically distributed trials, which may not hold for systematic timing effects.]

### Fault Handling and Degradation

| Aspect | Hard Real-Time | Firm Real-Time | Soft Real-Time |
| --- | --- | --- | --- |
| Response to missed message | Watchdog trip, safe state, alarm | Skip, use last value or estimate, count misses | Wait or retry |
| Loss tolerance | Typically zero or bounded by watchdog (for example 3 cycles) | Weakly-hard $(m,k)$ constraint | Moderate, retransmission acceptable |
| Redundancy | Seamless (PRP, HSR, 802.1CB) where recovery time exceeds the watchdog | Fast ring recovery may suffice | Standard spanning tree adequate |
| Overload behavior | Guaranteed streams unaffected; excess non-critical traffic dropped | Degrades non-critical first | Best-effort degradation |
| Diagnostics | Continuous timing and health monitoring | Counters and alarms | Periodic checks |

**Example: Watchdog configuration**

A drive receives setpoints every 1 ms. The application tolerates one lost frame but not two:

- Watchdog factor: 3 cycles (3 ms) means a loss of two consecutive frames plus margin triggers the safe reaction.
- Ring redundancy protocol recovery must therefore be below 3 ms, or seamless redundancy must be used.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Real-time means fast" | Real-time means *predictable and bounded*; a fast system with unbounded worst-case delay is not hard real-time |
| "A gigabit network is real-time" | Bandwidth reduces serialization time but does not remove queuing and blocking; scheduling or isolation is still needed |
| "Average latency of 100 µs is good enough for hard real-time" | Hard real-time depends on the maximum, not the mean |
| "Ethernet cannot be real-time" | Classic shared-medium CSMA/CD could not; full-duplex switched Ethernet with scheduling (TSN, IRT, EtherCAT) can |
| "Priority queuing gives hard real-time" | Priorities reduce delay but still permit blocking and interference; bounds must be analyzed |
| "Soft real-time means unimportant" | Soft classes still have service targets and can be business-critical (for example traceability or energy reporting) |
| "If tests show no violations, the guarantee holds" | Tests cannot prove worst-case bounds; analysis is required |
| "Redundancy always preserves hard real-time behavior" | Only if recovery time is below the watchdog or the redundancy is seamless |
| "Wireless cannot support any real-time" | Scheduled wireless (for example private 5G URLLC, IO-Link Wireless) can support firm and some hard local real-time [Unverified: depends on configuration and environment] |

### Trends and Convergence

- **TSN** enables hard real-time and best-effort traffic to share standard Ethernet, replacing many proprietary real-time extensions in new designs.
- **OPC UA Pub/Sub over TSN** aims to bring vendor-neutral semantic data exchange to firm and hard real-time controller-to-controller and controller-to-device communication.
- **Private 5G with URLLC features** targets deterministic wireless for mobile assets, with reliability and latency figures that depend on the specification release and deployment.
- **Deterministic edge computing** and real-time virtualization aim to run control workloads as containers or virtual machines while preserving bounded timing.
- **Digital-twin-based schedule validation** allows offline verification of TSN schedules and timing budgets before deployment.

### Conclusion

Hard, firm, and soft real-time communication differ in what a missed deadline *means* and therefore in what must be *guaranteed*. Hard real-time demands provable worst-case bounds on latency and jitter, achieved through time-triggered scheduling, reserved bandwidth, frame preemption, synchronized clocks, on-the-fly processing, redundancy, and isolation, and it requires real-time-capable endpoints. Firm real-time tolerates a limited number of misses under weakly-hard constraints. Soft real-time relies on statistical, best-effort behavior monitored through percentiles and miss ratios. Because plants host all three classes, architects classify each communication function by the consequence of a deadline miss, assign it an appropriate transport and priority or schedule, protect guaranteed streams with policing and admission control, and verify hard guarantees by analysis backed by measurement rather than by testing alone.

### Related Topics

- Time-Sensitive Networking: 802.1AS, 802.1Qbv, 802.1Qbu/802.3br, 802.1Qci, 802.1CB
- Network calculus and worst-case delay bounds
- Response-time analysis for CAN and switched Ethernet
- Weakly-hard real-time systems and $(m,k)$ constraints
- Time-triggered architectures: TTEthernet, TTCAN, FlexRay
- PROFINET RT and IRT, EtherCAT, POWERLINK, SERCOS III mechanisms
- Real-time operating systems, PREEMPT_RT Linux, and worst-case execution time analysis
- Hardware timestamping and IEEE 1588 / 802.1AS clock synchronization
- Redundancy protocols with zero recovery time: PRP, HSR, FRER
- Functional safety communication and safety response time
- Mixed-criticality system design and traffic isolation
- OPC UA Pub/Sub over TSN
- Private 5G URLLC and deterministic wireless
- Real-time virtualization and containerized control
- Schedule synthesis tools and IEEE 802.1Qcc configuration models
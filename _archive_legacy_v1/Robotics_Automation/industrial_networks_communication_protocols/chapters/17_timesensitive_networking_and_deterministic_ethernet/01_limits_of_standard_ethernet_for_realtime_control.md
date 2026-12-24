## Limits of Standard Ethernet for Real-Time Control


### Overview

Standard Ethernet (IEEE 802.3 with IEEE 802.1D/Q bridging) was designed for best-effort data transfer. It delivers frames with high average throughput but offers no built-in bound on latency, no bound on jitter, and no guarantee against loss when links are contended. Real-time control (closed-loop motion, drive synchronization, protection relaying, robotic coordination, safety) requires the opposite: bounded worst-case latency, small and predictable jitter, and time-aligned actions across nodes.

Understanding exactly where standard Ethernet falls short is the basis for choosing between priority-based QoS, protocol-specific real-time extensions (PROFINET IRT, EtherCAT, Sercos III, POWERLINK), and Time-Sensitive Networking (TSN, IEEE 802.1 TSN task group standards).

**Key Points**

- Real-time in control means **deterministic**: the worst-case latency must be known and bounded, not merely low on average.
- Standard Ethernet has no admission control, no time-based scheduling, and no clock distribution. Latency depends on other traffic.
- The dominant sources of non-determinism are queueing delay, head-of-line blocking behind non-preemptable frames, microbursts, multicast/broadcast flooding, spanning-tree reconvergence, and unsynchronized clocks.
- Priority queuing (802.1p) improves statistical behavior but does not eliminate blocking or accumulated per-hop delay.
- Full-duplex switched Ethernet removed CSMA/CD collisions, which was the historical non-determinism source, but shifted the problem to switch queues.

---

### Real-Time Requirements in Control Systems

#### Definitions

| Term | Meaning |
| --- | --- |
| Latency | Time from frame transmission start at the talker to reception at the listener |
| Jitter | Variation in latency between successive frames |
| Cycle time | Period at which cyclic data is exchanged |
| Determinism | Latency and jitter bounded with a known worst case |
| Hard real-time | Missing a deadline is a failure of the function |
| Soft real-time | Occasional deadline misses degrade quality but are tolerated |
| Synchronization accuracy | Maximum time offset between clocks of different nodes |
| Availability | Fraction of time the service meets its requirements |

#### Typical Requirements by Application

| Application | Cycle Time | Jitter Tolerance | Sync Accuracy |
| --- | --- | --- | --- |
| Process automation, supervisory | 100 ms to seconds | Loose | Milliseconds |
| Discrete factory I/O (PLC) | 1 to 10 ms | Tens to hundreds of µs | Not usually required |
| Servo drives, motion control | 31.25 µs to 1 ms | Below 1 µs (often below 100 ns for coordinated axes) | Below 1 µs |
| Printing machines, CNC | 62.5 µs to 250 µs | Below 1 µs | Below 1 µs |
| Substation protection (GOOSE, Sampled Values) | 250 µs samples, GOOSE within 3 to 4 ms | Low | About 1 µs |
| Robotics | 1 to 4 ms | Low | Sub-microsecond for coordinated arms |
| Automotive in-vehicle control | 100 µs to 10 ms | Low | Microseconds |

Values are typical figures and vary by vendor, standard, and application [Unverified: consult the specific application specification for binding limits].

#### Cyclic Deadline Model

A cyclic exchange meets its requirement only if the worst-case end-to-end latency is less than the cycle budget:

$$L_{max} \le T_{cycle} - T_{processing} - T_{margin}$$

If a frame arrives after the consumer's update point, the consumer uses stale data or triggers a watchdog. The **watchdog timeout** is commonly a small multiple of the cycle time:

$$T_{watchdog} = k \cdot T_{cycle}, \quad k \in \{3, 4, \ldots\}$$

Sporadic delays longer than $T_{watchdog}$ cause a connection fault and a safe-state transition.

---

### Historical Context: From CSMA/CD to Switched Ethernet

| Era | Medium Access | Determinism Problem |
| --- | --- | --- |
| 10BASE5 / 10BASE2 bus, hubs | Shared medium, CSMA/CD with binary exponential backoff | Collisions and random backoff give unbounded delay. After 16 attempts a frame is dropped |
| 10/100 switched, full duplex | Dedicated link per port, no collisions | Queueing in switches replaces collisions as the delay source |
| Gigabit and above | Full duplex only | Same queueing behavior, shorter serialization times |

The CSMA/CD backoff after the $n$-th collision chooses a random slot count $K$:

$$K \in \{0, 1, \ldots, 2^{\min(n,10)} - 1\}, \qquad T_{backoff} = K \cdot 512\ \text{bit times}$$

Because $K$ is random, a station's delay is probabilistic and unbounded in principle. This is why early "Ethernet is not deterministic" arguments targeted shared media. Modern switched full-duplex networks remove this component, so the remaining limits described below are the relevant ones.

---

### Sources of Non-Determinism in Standard Switched Ethernet

```mermaid
flowchart TD
    A[Standard Ethernet Latency Variation] --> B[Queueing delay in switches]
    A --> C[Head-of-line blocking by large frames]
    A --> D[Microbursts and converging flows]
    A --> E[Broadcast and multicast flooding]
    A --> F[Topology reconvergence STP/RSTP]
    A --> G[Unsynchronized clocks and no scheduling]
    A --> H[Host stack and NIC variability]
    B --> B1[Store-and-forward at each hop]
    C --> C1[Non-preemptable frame up to 1538 bytes on the wire]
    D --> D1[Fan-in to one egress port]
    H --> H1[Interrupts, OS scheduling, offloads]
```

#### 1. Store-and-Forward and Serialization Delay

A store-and-forward switch receives the whole frame before forwarding. Per-hop delay is:

$$D_{hop} = D_{proc} + D_{queue} + D_{tx} + D_{prop}, \qquad D_{tx} = \frac{L_{wire} \times 8}{R}$$

where $L_{wire}$ includes the preamble (8 bytes) and interframe gap (12 bytes) in the occupancy accounting.

**Example:** A 64-byte frame (84 bytes on the wire) and a maximum 1518-byte frame (1538 bytes on the wire):

| Link Rate | 84 B Frame | 1538 B Frame |
| --- | --- | --- |
| 10 Mbit/s | 67.2 µs | 1230.4 µs |
| 100 Mbit/s | 6.72 µs | 123.04 µs |
| 1 Gbit/s | 0.672 µs | 12.304 µs |
| 10 Gbit/s | 0.0672 µs | 1.2304 µs |

Only $D_{queue}$ is variable. $D_{proc}$, $D_{tx}$, and $D_{prop}$ (about 5 ns per meter in copper or fiber) are effectively constant for a given frame size.

#### 2. Queueing Delay and Contention

When several ingress ports forward to the same egress port, frames wait. With no traffic control, the worst-case queueing delay at one output port is limited by the queue's depth and the drain rate:

$$D_{queue,max} \approx \frac{Q_{bytes} \times 8}{R}$$

**Example:** A 128 KB queue drained at 100 Mbit/s can hold up to about $128 \times 1024 \times 8 / 10^{8} \approx 10.5\ \text{ms}$ of data. A cyclic frame at the tail of a full queue can wait that long, which exceeds many cycle times by orders of magnitude.

Deep buffers avoid loss but increase worst-case delay (a form of bufferbloat). Shallow buffers cap delay but cause loss under bursts. Standard Ethernet provides no mechanism to select the right compromise per traffic class.

#### 3. Head-of-Line Blocking (Non-Preemption)

An Ethernet frame, once its transmission starts, cannot be interrupted. Even with strict-priority scheduling (IEEE 802.1p/Q), a high-priority frame arriving just after a low-priority maximum-size frame begins transmitting must wait for the remainder:

$$D_{block,max} = \frac{1538 \times 8}{R}$$

This is 123 µs at 100 Mbit/s and 12.3 µs at 1 Gbit/s per hop. In a line topology with $N$ hops the worst-case blocking accumulates:

$$D_{block,total} \approx N \cdot \frac{1538 \times 8}{R}$$

**Example:** A daisy chain of 20 switches (each integrated in a drive or I/O module, common in machine construction) at 100 Mbit/s gives up to $20 \times 123\ \mu s = 2.46\ \text{ms}$ of blocking alone, before considering processing and additional priority traffic. For a 250 µs motion cycle this is unusable, and for a 1 ms cycle it is already too large.

#### 4. Microbursts and Converging Flows

Traffic that is smooth on average can arrive in synchronized bursts, particularly with cyclic producers that share a common cycle start. If $M$ producers send simultaneously to one consumer through a single egress port, the last frame waits behind the $M-1$ others:

$$D_{queue,last} = (M - 1) \cdot \frac{L_{wire} \times 8}{R}$$

**Example:** 40 I/O nodes each send an 84-byte frame in the same instant toward a controller on a 100 Mbit/s link. The last frame waits $39 \times 6.72 = 262\ \mu s$. This is a load of only a few percent on average, yet the delay is not negligible for tight cycles. The same effect occurs in the reverse direction when the controller sends to many devices in one burst.

#### 5. Unbounded Interference from Best-Effort Traffic

Best-effort traffic (file transfers, video, backup, firmware updates, engineering tools) fills queues and adds delay if it shares queues with real-time traffic. Without priority separation there is no protection at all. With priority separation, real-time frames are protected from queue buildup of lower classes but not from blocking (see above) or from other traffic in the same priority level.

#### 6. Broadcast, Unknown Unicast, and Multicast Flooding

A switch floods broadcast frames, unknown-destination unicast, and (without IGMP snooping) multicast to all ports. A misbehaving device, a loop, or a discovery burst (for example ARP or LLDP storms, or DCP/ListIdentity scans) can saturate links with frames that real-time endpoints must also process. Storm control and IGMP snooping mitigate this but are optional features that must be configured on every switch.

#### 7. Spanning Tree Reconvergence

Loop prevention with STP/RSTP recomputes the forwarding topology after a link change:

| Protocol | Typical Reconvergence |
| --- | --- |
| STP (802.1D) | 30 to 50 s |
| RSTP (802.1w) | Often 0.1 to a few seconds, depending on topology and timers |
| Ring protocols (MRP, DLR) | 3 ms to 200 ms depending on profile |
| HSR / PRP | Zero (frame duplication) |

A control connection with a 4 ms watchdog does not survive an RSTP recovery event that takes hundreds of milliseconds, so redundancy for real-time control needs faster or seamless mechanisms.

#### 8. No Network-Wide Time Base

Standard bridges do not distribute time. Each node runs its own free-running oscillator, typically accurate to tens of ppm:

$$\Delta t_{drift} = \epsilon \cdot t$$

**Example:** Two nodes with a relative frequency error of 50 ppm ($\epsilon = 50 \times 10^{-6}$) drift apart by 50 µs every second, or 3 ms per minute. Coordinated motion with sub-microsecond requirements cannot rely on unsynchronized clocks and needs IEEE 1588 PTP or IEEE 802.1AS with hardware timestamping. Without synchronization, "simultaneous" actions at different nodes are only approximately aligned to the arrival time of the triggering frame, which itself carries jitter.

#### 9. End-Station Variability

Determinism is limited by the endpoints as well as the network:

| Source | Effect |
| --- | --- |
| General-purpose OS scheduling | Latency spikes from preemption, interrupts, and kernel activity |
| Interrupt coalescing in NICs | Batches frames, adding delay of tens to hundreds of µs |
| TCP/IP stack traversal | Copies, checksum processing, socket buffering |
| Offload features (GRO, LRO, TSO) | Merge or split frames, changing timing |
| Software timestamping | Error of microseconds to milliseconds versus hardware timestamps |
| Power management | CPU frequency and sleep-state transitions add wake-up latency |

Real-time Ethernet systems therefore use dedicated hardware (FPGA/ASIC MACs), real-time kernels, or kernel-bypass techniques, in addition to network-level measures.

---

### Worst-Case Latency Analysis Example

Consider a line topology of $N = 10$ switches at 100 Mbit/s carrying one cyclic frame of 84 bytes on the wire, with strict-priority scheduling for the cyclic class and best-effort background traffic using maximum-size frames. Ignore other cyclic streams.

Per hop, the worst-case delay is:

$$D_{hop,max} = D_{proc} + D_{block} + D_{tx} = D_{proc} + 123.04\ \mu s + 6.72\ \mu s$$

With $D_{proc} = 5\ \mu s$ (store-and-forward switch internal delay, assumed for illustration):

$$D_{hop,max} \approx 5 + 123.04 + 6.72 = 134.76\ \mu s$$



$$D_{total,max} \approx 10 \times 134.76 \approx 1.35\ \text{ms}$$

The best case (empty network) is:

$$D_{hop,min} = 5 + 6.72 = 11.72\ \mu s, \qquad D_{total,min} \approx 117.2\ \mu s$$



$$Jitter_{max} = D_{total,max} - D_{total,min} \approx 1.23\ \text{ms}$$

The jitter is over ten times the minimum latency and is dominated by blocking. This calculation ignores the case where several cyclic frames converge, which adds further delay.

```python
# Worst-case latency along a line topology with strict priority (illustrative model)
def wire_bytes(frame_bytes: int) -> int:
    return frame_bytes + 8 + 12          # preamble + interframe gap

def tx_time_us(frame_bytes: int, rate_bps: float) -> float:
    return wire_bytes(frame_bytes) * 8 / rate_bps * 1e6

def worst_case_latency_us(hops: int, cyclic_bytes: int, rate_bps: float,
                          proc_us: float, preemption: bool = False,
                          max_be_frame: int = 1518) -> dict:
    tx = tx_time_us(cyclic_bytes, rate_bps)
    # Without preemption, a full best-effort frame can block the cyclic frame per hop
    block = 0.0 if preemption else tx_time_us(max_be_frame, rate_bps)
    best = hops * (proc_us + tx)
    worst = hops * (proc_us + block + tx)
    return {"best_us": best, "worst_us": worst, "jitter_us": worst - best}

for rate, label in [(100e6, "100 Mbit/s"), (1e9, "1 Gbit/s")]:
    r = worst_case_latency_us(hops=10, cyclic_bytes=64, rate_bps=rate, proc_us=5.0)
    print(f"{label}: best={r['best_us']:.1f} us, worst={r['worst_us']:.1f} us, jitter={r['jitter_us']:.1f} us")
```

**Output:**



```
100 Mbit/s: best=117.2 us, worst=1348.6 us, jitter=1230.4 us
1 Gbit/s: best=57.2 us, worst=180.2 us, jitter=123.0 us
```

The model shows that raising link speed shrinks blocking proportionally, which helps but does not remove the dependence on other traffic. The results depend on the assumed processing delay and frame sizes, and real switches vary [Inference: the model is a simplified upper-bound estimate, not a substitute for measurement].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="Head-of-line blocking of a cyclic frame">
<title>Head-of-Line Blocking on a Priority Egress Port (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">Head-of-Line Blocking on a Priority Egress Port (svg_diagram)</text>
<line x1="60" y1="120" x2="600" y2="120" stroke="#333" stroke-width="2" />
<text x="30" y="124" font-family="sans-serif" font-size="11" fill="#111">Time</text>
<rect x="100" y="90" width="300" height="30" fill="#d6eaf8" stroke="#1f618d" />
<text x="250" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Best-effort frame in transmission (1538 B)</text>
<rect x="400" y="90" width="40" height="30" fill="#fadbd8" stroke="#c0392b" />
<text x="420" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Cyclic</text>
<line x1="130" y1="60" x2="130" y2="90" stroke="#c0392b" stroke-width="2" />
<polygon points="124,84 130,92 136,84" fill="#c0392b" />
<text x="130" y="52" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">Cyclic frame arrives</text>
<line x1="130" y1="150" x2="400" y2="150" stroke="#c0392b" stroke-width="2" />
<polygon points="394,144 402,150 394,156" fill="#c0392b" />
<text x="265" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">Waiting time (cannot preempt)</text>
<text x="320" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Worst case: 123 us at 100 Mbit/s, 12.3 us at 1 Gbit/s, per hop</text>
<text x="320" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Line topology of N hops: blocking accumulates N times</text>
<text x="320" y="275" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1e8449">Mitigation: frame preemption (802.1Qbu / 802.3br) or time-aware gating (802.1Qbv)</text>
</svg>

---

### Limits of Priority-Based QoS (802.1p and DSCP)

Priority queuing is the first mitigation applied to standard Ethernet and is adequate for many soft real-time cases, but it has structural limits.

| Limit | Explanation |
| --- | --- |
| No preemption | A frame in flight always completes, giving the per-hop blocking term above |
| No admission control | Any station can send at any priority. Excess high-priority traffic starves lower classes and can itself exceed the queue capacity |
| Shared priority levels | All flows in the same class contend with each other, so each flow's latency depends on the others |
| Only eight PCP values, fewer queues | Switches often have 4 or 8 queues, so many streams share a class |
| No per-stream guarantees | Marking indicates relative importance, not a reserved rate or bounded latency |
| Strict priority starvation | Lower classes may receive no bandwidth if higher classes saturate the port |
| Trust and configuration dependence | A single misconfigured hop or an untrusted port can undo the design |
| No time coordination | Queues serve frames in arrival order within a class, not according to a global schedule |

**Delay bound with strict priority (simplified).** For the highest priority class on a port with $n$ other flows of frame size $L$ in the same class, each sending at most one frame per cycle:

$$D_{max} \le \frac{L_{BE,max}}{R} + \frac{n \cdot L}{R} + \frac{L}{R}$$

The first term is blocking by a lower-priority frame, the second is interference from same-class frames ahead in the queue, and the last is the frame's own transmission. This bound grows linearly with the number of competing flows and hops, and it must be evaluated for every port along the path.

**Consequence:** Priority-based QoS can bound latency only when the total high-priority load is known, limited by design, and analyzed per hop. That analysis is a manual, configuration-specific effort and is not enforced by the network.

---

### Limits of Redundancy and Reconfiguration

| Aspect | Limitation in Standard Ethernet |
| --- | --- |
| Loop prevention | Requires spanning tree, which blocks redundant paths and reconverges slowly |
| Path selection | Bridges use a single tree path per VLAN or MST instance, not per-flow routes with reserved resources |
| Failure detection | Link-down detection is fast, but silent failures need protocol timeouts |
| Frame loss during failover | Frames in transit are lost, and there is no built-in duplication |
| Address table flush | After topology changes, MAC address tables are flushed or relearned, causing temporary flooding |

Frame replication and elimination (IEEE 802.1CB FRER, IEC 62439-3 HSR and PRP) is the mechanism that provides zero-loss failover, and it is not part of standard bridging.

---

### Limits in Time Synchronization and Scheduling

Standard Ethernet frames carry no timing or scheduling information. Even with PTP added, accuracy depends on the network path:

- **Software timestamping** in the host stack gives errors of tens of microseconds to milliseconds.
- **Hardware timestamping** at the PHY or MAC removes host variability and reaches sub-microsecond accuracy.
- **Non-PTP-aware bridges** add variable queueing delay to PTP messages, which corrupts offset and delay measurements. The offset error from path asymmetry is:

$$\epsilon_{offset} = \frac{D_{forward} - D_{reverse}}{2}$$

**Example:** If queueing gives a forward delay of 200 µs and a reverse delay of 20 µs, the computed offset error is 90 µs, far above sub-microsecond targets. Transparent clocks or boundary clocks (IEEE 1588, IEEE 802.1AS) correct for residence time in each bridge and are required for accurate distribution.

Even with synchronized clocks, standard bridges cannot **schedule** transmissions. Nodes could send at agreed times, but bridges will delay the frames arbitrarily unless their queues are time-gated (802.1Qbv). Synchronization without scheduling gives common time but not deterministic delivery.

---

### Comparison of Approaches to Overcome the Limits

| Approach | Mechanism | Determinism | Standard Ethernet Compatibility | Notes |
| --- | --- | --- | --- | --- |
| Standard Ethernet with 802.1p QoS | Strict priority or weighted queues | Statistical | Full | Lower latency but no guarantee |
| Overprovisioned network (light load) | Keep utilization low, use Gigabit or faster links | Statistical | Full | Simple, but no bound under faults or bursts |
| Traffic segregation (VLANs, dedicated physical networks) | Isolate control traffic | Improves | Full | Removes interference, not blocking between control flows |
| EtherCAT | Master sends one frame, slaves process on the fly | Hard, cycles down to about 12.5 µs to 100 µs | Standard frames but special slave hardware | Not a standard switched network |
| PROFINET IRT | Time-scheduled bandwidth reservation in dedicated hardware | Hard, cycles down to 31.25 µs | Coexists with standard traffic in the same cable | Requires IRT-capable switches and topology planning |
| Sercos III, POWERLINK | Master-controlled time slots | Hard | Varies | Vendor and protocol specific |
| TSN (802.1 standards) | Time-aware shaper, preemption, stream reservation, FRER, per-stream policing | Hard, bounded latency | Standard Ethernet frames and standard-compliant bridges | Converged, multi-vendor |

```mermaid
flowchart LR
    A[Standard Ethernet: best effort] --> B[+ 802.1p priority queues: statistical improvement]
    B --> C[+ Protocol-specific real-time: EtherCAT, PROFINET IRT, Sercos III]
    B --> D[+ TSN: 802.1AS, Qbv, Qbu, Qci, CB, Qcc]
    C --> E[Deterministic but tied to one protocol ecosystem]
    D --> F[Deterministic, standard-based, multi-protocol convergence]
```

---

### How TSN Addresses Each Limit

| Limit of Standard Ethernet | TSN Mechanism | Standard |
| --- | --- | --- |
| No common time | Generalized precision time protocol with hardware timestamps | IEEE 802.1AS (gPTP) |
| No scheduling of queues | Time-aware shaper with gate control lists | IEEE 802.1Qbv |
| Head-of-line blocking | Frame preemption, express and preemptable MACs | IEEE 802.1Qbu with IEEE 802.3br |
| Burst interference among reserved flows | Credit-based shaper | IEEE 802.1Qav |
| No admission control or resource reservation | Stream Reservation Protocol, centralized configuration model | IEEE 802.1Qat, 802.1Qcc |
| Rogue or misbehaving talkers | Per-stream filtering and policing | IEEE 802.1Qci |
| Slow or lossy failover | Frame replication and elimination | IEEE 802.1CB |
| Fixed per-priority shaping only | Asynchronous traffic shaping | IEEE 802.1Qcr |
| Configuration complexity | YANG-based configuration, centralized network configuration (CNC) and centralized user configuration (CUC) | IEEE 802.1Qcc, 802.1Qdj |

With frame preemption, the blocking term shrinks from a full frame to the minimum preemptable fragment (about 143 bytes on the wire, including overhead, in the commonly cited accounting):

$$D_{block,preempt} \approx \frac{143 \times 8}{R} \approx 11.4\ \mu s\ \text{at}\ 100\ \text{Mbit/s}$$

compared to 123 µs without preemption [Unverified: the exact fragment accounting depends on the implementation and overhead assumptions].

A time-aware shaper removes queueing interference entirely for scheduled traffic when talkers are synchronized to the gate schedule, so worst-case latency becomes the sum of fixed hop delays rather than a function of competing load.

---

### Measuring the Limits in Practice

Determinism cannot be judged from average ping times. Measure the latency distribution, especially the tail.

```bash
# High-rate timing probe (Linux, requires root); 1 kHz for 60 s, 64-byte payload
sudo ping -i 0.001 -c 60000 -s 18 192.168.10.20 | tail -n 3

# Generate congestion while measuring
iperf3 -c 192.168.10.30 -u -b 90M -t 60 &

# Hardware timestamp support and status on a NIC
ethtool -T eth0

# PTP accuracy check with linuxptp (hardware timestamping)
sudo ptp4l -i eth0 -m -H
sudo phc2sys -s eth0 -c CLOCK_REALTIME -O 0 -m
```

**Analysis guidance:**

| Metric | What to Report |
| --- | --- |
| Latency | Minimum, mean, 99th, 99.9th, and maximum percentiles |
| Jitter | Standard deviation and peak-to-peak |
| Loss | Count of missing or late cyclic frames per million |
| Deadline misses | Frames arriving after the cycle deadline |
| PTP offset | Maximum and RMS offset to the grandmaster |

Because worst cases are rare events, long observation windows (hours to days) and deliberately stressed conditions (background load, topology changes, boot storms) are needed. Measured results apply only to the tested configuration, firmware, and load.

**Useful Wireshark filters:**

| Filter | Purpose |
| --- | --- |
| `frame.time_delta > 0.002` | Gaps above 2 ms between consecutive captured frames |
| `tcp.analysis.retransmission` | Retransmissions (TCP-based traffic) |
| `vlan.priority == 6` | Frames carrying high VLAN priority |
| `eth.type == 0x8892` | PROFINET frames |
| `ptp` | PTP synchronization messages |

---

### When Standard Ethernet Is Sufficient

Standard switched Ethernet with sound design is adequate for many industrial cases:

| Condition | Rationale |
| --- | --- |
| Cycle times of 10 ms or longer | Blocking and queueing delays are small compared to the cycle |
| Small networks with few hops | Per-hop accumulation stays low |
| Gigabit or faster links with light utilization | Serialization and blocking times fall by a factor of 10 or more compared to 100 Mbit/s |
| Segregated control network | No interference from IT traffic |
| Soft real-time requirements | Occasional deadline misses are tolerable |
| Supervisory and configuration traffic | Not time-critical (Modbus TCP polling, OPC UA client/server, historians) |

**Design guidance for the standard-Ethernet regime:**

1. Use full-duplex switched links, and prefer Gigabit for aggregation and ring links.
2. Segment control traffic with VLANs, and enable IGMP snooping with a querier and storm control.
3. Apply 802.1p/DSCP prioritization consistently on every hop with policed strict-priority queues.
4. Limit topology depth and the number of cascaded switches in cyclic paths.
5. Use ring redundancy protocols (MRP, DLR) or HSR/PRP rather than RSTP for control traffic.
6. Keep utilization of the priority class low, and calculate the worst-case per-hop bound.
7. Use real-time-capable end stations (hardware MACs, real-time OS, hardware timestamping).
8. Validate with worst-case load tests and failure injection.

---

### Decision Guide

```mermaid
flowchart TD
    A{Cycle time?} -->|10 ms or more| B[Standard switched Ethernet with QoS and segmentation]
    A -->|1 to 10 ms| C{Hop count and load small?}
    C -->|Yes| D[Gigabit + QoS + fast redundancy, validate by test]
    C -->|No| E[TSN or protocol-specific real-time Ethernet]
    A -->|Below 1 ms| F{Sub-microsecond sync needed?}
    F -->|Yes| G[TSN with 802.1AS and 802.1Qbv, or EtherCAT / PROFINET IRT / Sercos III]
    F -->|No| H[Protocol-specific real-time Ethernet or TSN]
```

**Conclusion**

Standard Ethernet is fast and cost-effective but non-deterministic by design. Full-duplex switching eliminated collisions, yet worst-case latency and jitter still depend on queueing, non-preemptable frames, microbursts, unscheduled flooding, slow reconvergence, and the absence of a shared time base. Priority queuing reduces typical delay but does not bound it without careful per-hop analysis and cannot remove head-of-line blocking or provide per-stream guarantees. These limits are acceptable for supervisory and slower cyclic control, particularly on lightly loaded Gigabit networks, but they rule out hard real-time motion and tightly coordinated control. Protocol-specific real-time Ethernet variants and Time-Sensitive Networking address the limits through synchronized time, scheduled transmission, preemption, reservation, policing, and seamless redundancy. Quantitative figures in this material are illustrative and depend on frame sizes, link speeds, switch architecture, and topology, so they should be recomputed and verified by measurement for any specific system.

**Related Topics**

- IEEE 802.1AS Generalized Precision Time Protocol (gPTP)
- Time-Aware Shaper and Gate Control Lists (IEEE 802.1Qbv)
- Frame Preemption (IEEE 802.1Qbu and IEEE 802.3br)
- Stream Reservation and Centralized Network Configuration (IEEE 802.1Qcc)
- Per-Stream Filtering and Policing (IEEE 802.1Qci)
- Frame Replication and Elimination for Reliability (IEEE 802.1CB)
- EtherCAT, PROFINET IRT, Sercos III, and POWERLINK Compared
- Latency and Jitter Measurement Methodology
- OPC UA over TSN and Converged Industrial Networks
- Real-Time Operating Systems and NIC Configuration for Deterministic Communication
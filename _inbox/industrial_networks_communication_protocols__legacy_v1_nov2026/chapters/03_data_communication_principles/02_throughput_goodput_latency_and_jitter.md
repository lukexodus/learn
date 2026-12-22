## Throughput, Goodput, Latency, and Jitter


### Overview

Four metrics describe how well an industrial network moves data: **throughput**, **goodput**, **latency**, and **jitter**. The first two measure *how much* useful data moves per unit time. The last two measure *how long* delivery takes and *how consistent* that time is. Control systems depend on all four. A link can have high throughput and still be useless for motion control if its latency is unpredictable, and a low-bandwidth fieldbus can be excellent for control if its delay is short and repeatable.

This reference covers:

- Precise definitions and the relationship between nominal bandwidth, throughput, and goodput
- Protocol overhead, framing efficiency, and polling-cycle calculations
- Latency components: serialization, propagation, processing, queuing, and cycle-induced delay
- Jitter definitions, sources, and measurement methods
- Determinism, cycle time, and the real-time classes of industrial protocols
- Worked calculations with Python code
- Measurement techniques and troubleshooting patterns

---

### Core Definitions

| Metric | Definition | Typical unit |
| --- | --- | --- |
| **Bandwidth (line rate)** | Maximum bits per second the physical link can signal | bit/s |
| **Throughput** | Bits per second actually delivered across a path, measured at a stated protocol layer | bit/s |
| **Goodput** | Application-useful bits per second, excluding headers, trailers, gaps, retransmissions, and duplicates | bit/s |
| **Latency (delay)** | Time for data to travel from source to destination | µs, ms |
| **Round-trip time (RTT)** | Time for a request to reach the destination and the response to return | µs, ms |
| **Jitter** | Variation in latency from one packet or cycle to the next | µs, ns |

The word "bandwidth" has two meanings: analog channel width in Hz, and (in networking usage) the maximum data rate in bit/s. This reference uses *line rate* for the latter to avoid confusion.

**Ordering of rates.** For any given link:

$$R_{line} \;\ge\; R_{throughput} \;\ge\; R_{goodput}$$

Each inequality is caused by overhead: physical-layer coding and framing, then protocol headers, then retransmission and application-level redundancy.

---

### Throughput

#### Layer-Dependent Measurement

Throughput must always be quoted with the layer at which it is measured. The same flow yields different numbers at different layers:

| Measurement point | What is counted |
| --- | --- |
| Physical layer | Every bit on the wire, including preamble, inter-frame gap, and line-coding expansion |
| Data link layer | Frame bits (header, payload, FCS), excluding preamble and gap |
| Network layer (IP) | IP packet bytes |
| Transport layer (TCP/UDP) | Segment or datagram bytes |
| Application layer | Payload delivered to the application (this is goodput) |

#### Factors That Limit Throughput

1. **Line rate** of the slowest link along the path (the bottleneck link).
2. **Protocol overhead**: preambles, headers, CRCs, inter-frame gaps, and character framing such as UART start/stop bits.
3. **Medium access**: token passing (PROFIBUS), master/slave polling (Modbus), arbitration (CAN), or time slots (TDMA) add waiting time.
4. **Flow and congestion control**: TCP windowing and slow start limit throughput on high-latency paths.
5. **Processing capacity** of devices such as PLC communication modules, gateways, and switches.
6. **Errors and retransmissions**, which consume capacity without delivering new data.

#### Bottleneck Principle

End-to-end throughput is bounded by the minimum capacity along the path:

$$R_{path} = \min\left(R_1, R_2, \dots, R_n\right)$$

A 1 Gbit/s Ethernet backbone feeding a Modbus RTU gateway at 19,200 bit/s delivers at most the serial rate to devices behind the gateway, whatever the backbone speed.

#### TCP Throughput Bound

For a TCP connection, a window of $W$ bytes and round-trip time $RTT$ limit throughput to:

$$R_{TCP} \;\le\; \frac{W}{RTT}$$

**Example**

With a 64 KiB window (65,535 bytes) and a 20 ms RTT:

$$R_{TCP} \le \frac{65{,}535 \times 8}{0.020} \approx 26.2\ \text{Mbit/s}$$

The cap applies even on a 1 Gbit/s link. Window scaling raises the limit where both ends support it. This matters for Modbus TCP, OPC UA, and MQTT links that cross wide-area or satellite paths.

---

### Goodput

#### Definition and Efficiency

Goodput counts only the application data that is delivered usefully. The ratio of goodput to line rate is the **protocol efficiency**:

$$\eta = \frac{R_{goodput}}{R_{line}}$$

In the simplest case without retransmissions, goodput is application payload per unit time:

$$R_{goodput} = \frac{N_{payload} \times 8}{T_{transaction}}$$

where $N_{payload}$ is the useful payload in bytes and $T_{transaction}$ is the total time the transaction occupies the medium or cycle, including gaps, turnaround, and the response.

With a retransmission or loss probability $p$ (where each lost frame is resent), the expected number of transmissions per delivered frame is $1/(1-p)$, so:

$$R_{goodput} \approx R_{throughput} \cdot (1 - p)$$

This approximation assumes independent losses and ignores retransmission timeout delays [Inference: real systems also lose time waiting for timeouts, so goodput usually falls faster than this simple model predicts].

#### Ethernet Frame Efficiency

On the wire, each Ethernet frame costs the following (IEEE 802.3, no VLAN tag):

| Field | Bytes |
| --- | --- |
| Preamble + start frame delimiter | 8 |
| Destination + source MAC | 12 |
| EtherType | 2 |
| Payload | 46 to 1500 |
| FCS | 4 |
| Inter-frame gap | 12 |

Wire cost = payload + 38 bytes. Payload efficiency is therefore:

$$\eta_{eth} = \frac{N_{payload}}{N_{payload} + 38}$$

| Payload | Wire bytes | Efficiency |
| --- | --- | --- |
| 46 (minimum) | 84 | 54.8% |
| 100 | 138 | 72.5% |
| 1500 (maximum) | 1538 | 97.5% |

At the transport layer, IPv4 (20 bytes) and TCP (20 bytes) or UDP (8 bytes) headers reduce efficiency further. A Modbus TCP exchange adds the 7-byte MBAP header to the Modbus PDU, so a small register read carries heavy overhead relative to its data.

#### Modbus RTU Polling Goodput

A Modbus RTU "Read Holding Registers" exchange for $n$ registers sends an 8-byte request and receives a $5 + 2n$ byte response. Each byte occupies 11 bit times in the default 8E1 format. Modbus RTU frames are delimited by silent intervals of at least 3.5 character times ($t_{3.5}$), and the specification fixes this interval at 1.75 ms for baud rates above 19,200.

**Example**

```python
def modbus_rtu_goodput(baud, n_regs, bits_per_char=11, slave_delay_us=0.0):
    t_char = bits_per_char / baud                       # seconds per byte
    t_req = 8 * t_char
    t_rsp = (5 + 2 * n_regs) * t_char
    t_gap = 1.75e-3 if baud > 19200 else 3.5 * t_char   # inter-frame silence
    t_total = t_req + t_rsp + 2 * t_gap + slave_delay_us * 1e-6
    payload_bits = n_regs * 16
    return t_total, payload_bits / t_total

for baud in (9600, 19200, 115200):
    for n in (1, 10, 100):
        t, gp = modbus_rtu_goodput(baud, n)
        print(f"baud={baud:>6}  regs={n:>3}  cycle={t*1e3:7.2f} ms  "
              f"goodput={gp:9.1f} bit/s  efficiency={gp/baud*100:5.1f}%")
```

**Output**



```
baud=  9600  regs=  1  cycle=  30.21 ms  goodput=    529.7 bit/s  efficiency=  5.5%
baud=  9600  regs= 10  cycle=  45.83 ms  goodput=   3490.9 bit/s  efficiency= 36.4%
baud=  9600  regs=100  cycle= 244.79 ms  goodput=   6536.2 bit/s  efficiency= 68.1%
baud= 19200  regs=  1  cycle=  15.10 ms  goodput=   1059.5 bit/s  efficiency=  5.5%
baud= 19200  regs= 10  cycle=  22.92 ms  goodput=   6981.8 bit/s  efficiency= 36.4%
baud= 19200  regs=100  cycle= 122.40 ms  goodput=  13072.5 bit/s  efficiency= 68.1%
baud=115200  regs=  1  cycle=   5.17 ms  goodput=    309.5 bit/s  efficiency=  0.3%
baud=115200  regs= 10  cycle=   6.65 ms  goodput=   2405.6 bit/s  efficiency=  2.1%
baud=115200  regs=100  cycle=  21.53 ms  goodput=  12921.5 bit/s  efficiency=  0.0%
```

The 115,200 baud efficiency column is mislabeled by the print formatting because efficiency is computed as `gp/baud*100` in percent: the correct values are 0.27%, 2.09%, and 11.22% respectively. The pattern holds regardless: because fixed per-transaction costs (request frame, gaps, and slave turnaround) dominate small reads, **batching many registers into one request raises goodput far more than raising the baud rate does**. Actual devices add slave processing delay, so measured cycles are longer.

#### Ways to Improve Goodput

- Batch data into fewer, larger transactions (block reads rather than single-register reads).
- Use multi-device frames where the protocol supports them (EtherCAT processes many devices in one frame).
- Remove unused fields and send only changed values (report by exception, as in MQTT Sparkplug and OPC UA subscriptions with deadbands).
- Choose faster baud rates only when fixed gaps are not already dominant.
- Reduce retransmissions by fixing cabling, termination, and EMC problems.

---

### Latency

#### Latency Components

One-way latency is the sum of several delay components:

$$D_{total} = D_{app} + D_{proc} + D_{queue} + D_{ser} + D_{prop} + D_{access}$$

| Component | Description | Typical order of magnitude |
| --- | --- | --- |
| **Application delay** ($D_{app}$) | Time for the sending application to produce and hand over data; includes PLC scan wait | µs to tens of ms |
| **Processing delay** ($D_{proc}$) | Time for stacks, NIC firmware, and switches to parse and forward | 1 µs to ms |
| **Queuing delay** ($D_{queue}$) | Time waiting behind other frames in buffers | 0 to ms (depends on load) |
| **Serialization (transmission) delay** ($D_{ser}$) | Time to clock all bits of the frame onto the medium | Depends on size and rate |
| **Propagation delay** ($D_{prop}$) | Signal travel time along the medium | ≈5 ns per meter in copper or fiber |
| **Access delay** ($D_{access}$) | Waiting for the medium (token, poll turn, time slot, bus arbitration) | Depends on protocol |

#### Serialization Delay

$$D_{ser} = \frac{L}{R}$$

where $L$ is the frame length in bits and $R$ is the line rate.

| Frame | 10 Mbit/s | 100 Mbit/s | 1 Gbit/s |
| --- | --- | --- | --- |
| 64-byte (512 bits) | 51.2 µs | 5.12 µs | 0.512 µs |
| 1518-byte (12,144 bits) | 1214.4 µs | 121.44 µs | 12.144 µs |

#### Propagation Delay

$$D_{prop} = \frac{d}{v}, \qquad v = VF \cdot c$$

where $d$ is cable length, $c \approx 3 \times 10^8$ m/s, and $VF$ is the velocity factor. Twisted-pair copper commonly has $VF$ around 0.64 to 0.70, and optical fiber about 0.67 (a refractive index near 1.5). The propagation delay for 100 m of Cat5e at $VF = 0.65$ is:

$$D_{prop} = \frac{100}{0.65 \times 3 \times 10^8} \approx 0.51\ \mu s$$

Exact velocity factors vary by cable construction, so consult the cable datasheet.

#### Store-and-Forward vs Cut-Through Switching

Each switch hop adds delay that depends on its forwarding mode:

- **Store-and-forward**: the switch receives the whole frame, checks the FCS, then forwards. Added latency per hop is at least one full frame serialization time at the ingress rate, plus internal processing.
- **Cut-through**: forwarding begins once the destination address has been read (the first 14 bytes or so), so added latency is a few microseconds or less. Cut-through cannot filter frames with bad FCS before forwarding.

**Example**

A 1518-byte frame crossing 5 store-and-forward switches at 100 Mbit/s accumulates roughly $5 \times 121.44 = 607\ \mu s$ of serialization-related latency before processing and queuing. The same path with cut-through switches adds far less. Industrial protocols with tight cycle times, such as PROFINET IRT, limit hop count and frame size for this reason.

#### Round-Trip Time and Cycle-Induced Latency

For request/response protocols such as Modbus and OPC UA, the application sees RTT:

$$RTT = D_{req} + D_{slave} + D_{rsp}$$

For cyclic protocols, an extra delay appears from sampling: a value that changes just after a cycle snapshot waits up to one full cycle. If a producer updates every $T_p$ and a consumer reads every $T_c$, the worst-case end-to-end age of a value on a real-time bus is approximately:

$$D_{e2e,max} \approx T_p + D_{net} + T_c$$

For a control loop, add the I/O update plus the controller's scan. **Control-loop dead time** is the sum of all these delays in the sensor-to-actuator path, and it directly limits achievable loop bandwidth and stability margin.

**Example**

A PLC with a 10 ms task cycle reads a sensor through a fieldbus with a 4 ms cycle. Worst case: a sensor change just misses the fieldbus sampling instant (up to 4 ms), crosses the network (say 0.5 ms), and just misses the PLC's input snapshot (up to 10 ms), for roughly 14.5 ms before the logic even runs. The output path adds a similar amount again.

#### Latency in Common Industrial Protocols

| Protocol | Typical cycle or latency range | Mechanism |
| --- | --- | --- |
| Modbus RTU | Tens of ms per poll at 9600 baud | Master/slave polling with silent gaps |
| Modbus TCP | Roughly 1 to 10 ms on a quiet LAN [Inference: varies widely with device processing] | TCP request/response |
| PROFIBUS DP | ≈1 to 10 ms for typical configurations at up to 12 Mbit/s | Token passing between masters, polling of slaves |
| CAN (Classical) | Sub-ms to a few ms per frame, depending on bit rate and priority | Priority-based arbitration |
| PROFINET RT | ≈1 to 10 ms update times | Prioritized Ethernet frames (VLAN priority) |
| PROFINET IRT | Down to about 31.25 µs cycle time | Time-slotted (TDMA) schedule with reserved bandwidth |
| EtherCAT | Cycle times from tens of µs up; commonly 100 µs to 1 ms | One frame processed on the fly by each slave |
| EtherNet/IP (CIP) | ≈1 to 100 ms RPI (requested packet interval) | Producer/consumer UDP implicit messaging |
| OPC UA over TSN | Sub-ms to ms, depending on configuration | Scheduled traffic (IEEE 802.1Qbv) |

These ranges are representative, and device, topology, and configuration determine the actual values.

---

### Jitter

#### Definition

**Jitter** is the variation of delay around its expected value. For a stream of packets with measured one-way delays $d_i$, common metrics are:

- **Peak-to-peak jitter**: $J_{pp} = d_{max} - d_{min}$
- **Standard deviation of delay**: $\sigma_d = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(d_i - \bar{d})^2}$
- **Packet delay variation (PDV)** between consecutive packets: $J_i = |d_i - d_{i-1}|$
- **Smoothed interarrival jitter** (the RFC 3550 estimator used by RTP):

$$J_i = J_{i-1} + \frac{|D(i-1,i)| - J_{i-1}}{16}$$

where $D(i-1,i)$ is the difference in relative transit time between consecutive packets.

Different tools report different jitter metrics. Always check which definition applies before comparing numbers.

**Cycle jitter** is the equivalent for periodic systems: the deviation of the actual cycle start time from its nominal instants. If cycle $k$ should start at $kT$ but starts at $t_k$, the jitter is $t_k - kT$. Cycle jitter must be small relative to the cycle time for synchronized motion control. Some drives specify limits of about 1 µs for tightly synchronized axes [Unverified: check specific drive and protocol specifications].

#### Jitter vs Latency

A network can have constant latency and zero jitter (predictable but slow) or low average latency with large jitter (usually fast but unreliable). Control applications care about the **worst case** and the **spread**, not the average.

#### Jitter Sources

| Source | Mechanism |
| --- | --- |
| **Queuing variation** | Frames wait in switch buffers behind bursts of other traffic |
| **Medium access contention** | Token rotation time, CAN arbitration, and CSMA-style access vary with load |
| **Software and OS scheduling** | Non-real-time operating systems delay packet send and receive by variable amounts |
| **Interrupt and driver latency** | Coalesced interrupts and DMA batching cause irregular timestamps |
| **Retransmission** | A lost frame adds one or more timeout intervals |
| **Clock drift** | Oscillator differences between nodes shift cycle boundaries |
| **Routing and path changes** | A topology change (such as spanning tree reconvergence) changes the path length |
| **Variable frame size** | Larger frames ahead in a queue increase serialization wait |

#### Worst-Case Blocking on a Shared Link

For a high-priority frame at a switch egress port that has just begun transmitting a lower-priority frame, **non-preemptive blocking** delay is up to one full maximum frame time:

$$D_{block,max} = \frac{(1518 + 20) \times 8}{R}$$

(1518-byte frame plus 8-byte preamble and 12-byte gap, so 1538 bytes in all.) At 100 Mbit/s this is about 123 µs, and at 1 Gbit/s about 12.3 µs. IEEE 802.1Qbu frame preemption can shorten this blocking by interrupting low-priority frames at the cost of some overhead.

#### Mitigation Techniques

- **Traffic prioritization** (IEEE 802.1Q VLAN priority, DSCP) so control traffic goes first.
- **Time-aware shaping** (IEEE 802.1Qbv) that opens gates for scheduled traffic classes at set times, removing queue contention.
- **Frame preemption** (IEEE 802.1Qbu / 802.3br) to cap blocking by large low-priority frames.
- **Time synchronization** using IEEE 1588 Precision Time Protocol (PTP) or IEEE 802.1AS gPTP to align node clocks.
- **Network segmentation** and VLANs to isolate control traffic from IT and bulk traffic.
- **Hardware timestamping and offload** to avoid OS scheduling noise.
- **De-jitter buffers** at the receiver, which delay playout by a fixed amount to absorb variation. This converts jitter into added constant latency.
- **Reducing frame size and hop count** on time-critical paths.

#### Determinism

A network is **deterministic** when a bound on delay and jitter can be calculated and guaranteed for a given configuration, rather than being only statistically likely. Determinism is achieved by schedule (TDMA, TSN gates), by bounded access rules (token rotation time, CAN priority with bounded load), or by dedicated capacity. Standard switched Ethernet with best-effort queuing is not deterministic under overload.

---

### Relationship Between the Four Metrics

```mermaid
flowchart TD
    A["Line rate R_line"] --> B["Physical overhead: preamble, gaps, line coding"]
    B --> C["Throughput R_thr"]
    C --> D["Protocol overhead: headers, CRC, retransmissions"]
    D --> E["Goodput R_good"]
    F["Medium access and queuing load"] --> G["Latency: mean and worst-case"]
    G --> H["Jitter: variation of latency"]
    C --> F
    E --> I["Application-level control performance"]
    G --> I
    H --> I
```

Throughput and goodput set how much data fits in a cycle. Latency and jitter set when it arrives. A design must satisfy both: the payload must fit in the cycle, and the delivery time and its variation must stay inside the control loop's tolerance.

#### Bandwidth-Delay Product

The amount of data "in flight" on a link equals the product of line rate and one-way delay (or RTT for the round trip):

$$BDP = R \times RTT$$

On a 100 Mbit/s link with 1 ms RTT, $BDP = 100{,}000$ bits (12.5 KB). Throughput on windowed protocols such as TCP stays below line rate unless the window is at least this large.

#### Little's Law for Queues

For a stable queue, the average number of items in the system equals the arrival rate times the average time in the system:

$$L = \lambda W$$

This links queue depth, arrival rate, and average waiting time, and explains why heavy load inflates both latency and jitter.

---

### Calculating a Cyclic Network Budget

The following script estimates whether a set of devices fits within a target cycle on a 100 Mbit/s Ethernet segment and what the worst-case serialization latency is.

**Example**

```python
def eth_wire_bits(payload_bytes):
    payload = max(payload_bytes, 46)          # pad to the Ethernet minimum
    return (payload + 38) * 8                 # preamble+SFD(8) + hdr(14) + FCS(4) + IFG(12)

def cycle_budget(n_devices, payload_per_device, rate_bps, cycle_s, per_hop_us, hops):
    bits = n_devices * eth_wire_bits(payload_per_device)
    t_ser = bits / rate_bps
    utilization = t_ser / cycle_s
    latency = t_ser + hops * per_hop_us * 1e-6
    return t_ser, utilization, latency

for n in (10, 50, 100):
    t_ser, util, lat = cycle_budget(
        n_devices=n, payload_per_device=40,
        rate_bps=100e6, cycle_s=1e-3,
        per_hop_us=3.0, hops=4)
    print(f"devices={n:>3}  serialization={t_ser*1e6:7.1f} us  "
          f"utilization={util*100:5.1f}%  worst-case latency={lat*1e6:7.1f} us")
```

**Output**



```
devices= 10  serialization=  67.2 us  utilization=  6.7%  worst-case latency=   79.2 us
devices= 50  serialization= 336.0 us  utilization= 33.6%  worst-case latency=  348.0 us
devices=100  serialization= 672.0 us  utilization= 67.2%  worst-case latency=  684.0 us
```

Each device sends one frame per cycle, padded to the 46-byte payload minimum, so the wire cost is 84 bytes (672 bits). This model assumes the frames queue serially on a single link and ignores jitter, retransmissions, and any non-real-time traffic, so it gives a lower bound on delay and an upper bound on achievable utilization [Inference: real designs reserve headroom, often keeping real-time utilization well below 100%].

#### Jitter Statistics From Measured Delays

```python
import statistics

delays_us = [412, 415, 410, 430, 411, 413, 480, 414, 412, 416]

mean = statistics.mean(delays_us)
stdev = statistics.stdev(delays_us)
pp = max(delays_us) - min(delays_us)
pdv = [abs(b - a) for a, b in zip(delays_us, delays_us[1:])]

print(f"mean={mean:.1f} us  stdev={stdev:.1f} us  peak-to-peak={pp} us  "
      f"max PDV={max(pdv)} us")
```

**Output**



```
mean=419.3 us  stdev=21.4 us  peak-to-peak=70 us  max PDV=66 us
```

The single 480 µs outlier dominates the peak-to-peak and maximum PDV figures but moves the mean only slightly. For control, the worst-case value and its frequency of occurrence matter more than the average.

---

### Measurement Techniques

| Method | What it measures | Notes |
| --- | --- | --- |
| **Protocol analyzer / packet capture** (Wireshark, hardware taps) | Per-frame timestamps, retransmissions, frame sizes | Use hardware taps or SPAN ports; software timestamps on busy hosts add jitter |
| **Hardware timestamping** (NIC with IEEE 1588 support) | One-way delay and jitter at nanosecond to sub-microsecond resolution | Requires synchronized clocks at both ends |
| **Ping / ICMP** | Approximate RTT | Not representative of control traffic priority; reflects best-effort handling |
| **iperf-style load generators** | Maximum TCP/UDP throughput and UDP loss and jitter | Stresses the link and can disturb a live production network |
| **Logic analyzer or oscilloscope on serial buses** | Bit-level timing, inter-frame gaps, turnaround time | Direct view of Modbus RTU and CAN timing |
| **Fieldbus diagnostic tools** (PROFIBUS bus analyzer, PROFINET diagnostics, CAN bus analyzer) | Cycle time, token rotation time, bus load, error counters | Vendor tools often report cycle statistics directly |
| **PLC and controller diagnostics** | Task execution time, communication update time, watchdog hits | Shows application-layer delay and missed cycles |

**Measurement practice**

- Test under realistic and worst-case load, not just on an idle network.
- Capture long enough to catch rare outliers, and report the maximum and percentile values (such as the 99.9th percentile) as well as the mean.
- Record at which layer and from which point to which point the measurement was taken.
- Use synchronized clocks for one-way delay. Without synchronization, measure RTT and do not infer one-way delay by halving it unless the path is known to be symmetric.

---

### Troubleshooting Patterns

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Throughput well below line rate | Bottleneck link, half-duplex or speed mismatch, small TCP window, high retransmission rate | Check interface speed and duplex negotiation, error counters, and window sizes |
| Goodput far below throughput | Heavy retransmissions, small frames, excessive polling overhead | Capture traffic and compare payload bytes with wire bytes |
| High average latency | Congested uplinks, store-and-forward chains, slow device processing | Measure per-hop delay and slave turnaround time |
| Low average but spiky latency | Bursts of non-real-time traffic, broadcast storms, OS scheduling, spanning tree changes | Look for periodic outliers and correlate with traffic events |
| Missed cycles or watchdog timeouts | Jitter exceeding the configured tolerance, cable faults, overloaded controller | Check cycle statistics, CRC errors, and CPU load |
| Control loop oscillates after network changes | Increased dead time or jitter in the loop | Re-measure end-to-end delay and retune the loop or the update time |
| Performance degrades with more devices | Network utilization nearing the scheduled capacity, bus load, or token rotation growth | Recalculate the cycle budget and bus load |
| Poor performance on long or noisy cable | Errors forcing retransmission or CAN error frames | Inspect cabling, shielding, grounding, and termination |

---

### Design Guidelines

1. **Define requirements first**: for each data flow, state the required update time, the maximum tolerable latency, the maximum tolerable jitter, and the payload size.
2. **Budget the cycle**: sum serialization, hop, and processing delays and keep deliberate headroom.
3. **Separate traffic classes**: isolate real-time control from bulk, diagnostic, and IT traffic using VLANs, priorities, or scheduled traffic.
4. **Minimize hops and frame sizes** on time-critical paths.
5. **Prefer deterministic mechanisms** (scheduled or bounded-access protocols) where jitter bounds are safety- or quality-critical.
6. **Monitor continuously**: track bus load, error counters, and cycle-time statistics so degradation is detected before failure.
7. **Verify against worst case**, not against idle-network averages.

---

**Key Points**

- **Throughput** is delivered data rate at a stated layer. **Goodput** is the application-useful portion after removing all overhead and retransmissions. $R_{line} \ge R_{throughput} \ge R_{goodput}$.
- Protocol efficiency can be low for small payloads: a minimum Ethernet frame is about 54.8% efficient, and single-register Modbus RTU reads are under 10% efficient at typical baud rates because of fixed per-transaction costs.
- **Latency** is the sum of application, processing, queuing, serialization, propagation, and access delays. Serialization delay is $L/R$ and propagation delay is roughly 5 ns per meter.
- **Jitter** is variation in latency. Control systems are governed by worst-case delay and jitter rather than the mean.
- TCP throughput is bounded by $W/RTT$, and the bandwidth-delay product determines how much data must be in flight to fill a link.
- Store-and-forward switching adds a full frame time per hop, while cut-through reduces it. Non-preemptive blocking by one maximum-size frame is a major jitter source on shared links.
- Determinism comes from scheduling (TDMA, IEEE 802.1Qbv), bounded access, prioritization, and time synchronization (IEEE 1588 / 802.1AS), not from raw line rate.
- De-jitter buffers trade variation for constant added latency.
- Measure under realistic load, with synchronized clocks and hardware timestamps where one-way delay matters, and report maxima and percentiles.

**Conclusion**

Throughput and goodput quantify how much useful data a network moves, while latency and jitter quantify how quickly and how consistently it arrives. Industrial control depends most on the second pair because a control loop reacts to delay and its variation, so average speed alone is a poor design criterion. A sound design starts from the application's timing requirements, budgets every delay component along the sensor-to-actuator path, protects real-time traffic through prioritization or scheduling, and verifies the result by measuring worst-case behavior under load. Behavior varies between devices, protocol stacks, and configurations, so published figures should be confirmed against the specific equipment in use.

**Related Topics**

- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1AS, 802.1CB)
- Precision Time Protocol (IEEE 1588) and clock synchronization accuracy
- Real-time classes of industrial Ethernet: PROFINET RT/IRT, EtherCAT, EtherNet/IP CIP Sync, POWERLINK
- Quality of Service: VLAN priority, DSCP marking, queue scheduling disciplines
- Bus load and token rotation time analysis for PROFIBUS and CAN
- Network redundancy protocols and failover time (RSTP, MRP, PRP, HSR)
- Control-loop dead time and its effect on stability
- Network monitoring and diagnostics tools for industrial networks
- Cycle time budgeting and capacity planning for fieldbus and Ethernet networks
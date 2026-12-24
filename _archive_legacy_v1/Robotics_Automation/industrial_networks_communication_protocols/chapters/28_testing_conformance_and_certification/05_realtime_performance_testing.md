## Real-Time Performance Testing


### Overview

Real-time performance testing checks that an industrial network, and the devices on it, deliver data **on time, every time**, not merely that data arrives. Conformance testing checks that a device implements a protocol correctly. Performance testing checks that the implementation, in a given topology and under a given load, meets quantitative timing requirements. A device can pass conformance and still miss deadlines in a loaded network.

**Key Points**

- Real-time means bounded and predictable timing, not high average speed.
- Averages hide the failures that matter. Industrial acceptance criteria are worst-case, percentile, or probabilistic bounds.
- A measurement is only as good as its timestamping. Hardware timestamps with a common time base are the reference method.
- Results must be reproducible. The topology, firmware, configuration, load profile, and instrument calibration all belong in the test record.

### Real-Time Classes and Timing Requirements

| Class | Consequence of a missed deadline | Typical industrial example |
| --- | --- | --- |
| Hard real-time | Functional failure or safety hazard | Servo drive synchronization, protection relay trip |
| Firm real-time | The late result is useless but the system survives | Cyclic I/O update in a packaging line |
| Soft real-time | Degraded quality | HMI refresh, condition monitoring |

Indicative requirements follow. Exact values vary by vendor, standard, and application [Inference]:

| Application | Cycle / update time | Jitter expectation |
| --- | --- | --- |
| Motion control (synchronized axes) | ~31.25 µs to 1 ms | Sub-microsecond to ~1 µs |
| Discrete factory I/O (PLC to I/O) | 1 to 10 ms | Tens to hundreds of µs |
| Process automation | 10 to 100+ ms | Relaxed |
| Substation protection messaging | ≤ 3 ms to 10 ms transfer time | Bounded by class |

### Metrics and Definitions

#### Latency and Delay

One-way latency of frame $i$:

$$L_i = t_{rx,i} - t_{tx,i}$$

One-way latency needs both timestamps on a common time base. Round-trip time (RTT) needs only one clock but hides asymmetry between the two directions.

End-to-end delay is the sum of per-hop contributions:

$$D = \sum_{h=1}^{H}\left(d^{h}_{proc} + d^{h}_{queue} + d^{h}_{tx} + d^{h}_{prop}\right)$$

- Transmission delay is $d_{tx} = \frac{\text{frame bits}}{\text{link rate}}$. A 64-byte frame plus 20 bytes of preamble and inter-frame gap is 672 bits, about 6.72 µs at 100 Mbit/s.
- Propagation delay is roughly 5 ns/m in copper or fiber (approximate).
- Queuing delay is the dominant non-deterministic term unless the network enforces scheduling.
- **Blocking delay** comes from a maximum-size frame that has already started transmission. A 1522-byte VLAN-tagged frame plus overhead takes about 12.3 µs at 1 Gbit/s and about 123 µs at 100 Mbit/s.

#### Jitter

Several definitions are in use, so a test report must state which one it uses.

- **Packet delay variation (IPDV, RFC 3393):** $J_i = L_i - L_{i-1}$ for consecutive packets.
- **Delay variation against a reference:** $J_i = L_i - L_{min}$, or $L_i - \tilde{L}$ with $\tilde{L}$ the median.
- **Cycle jitter** for cyclic traffic: with inter-arrival time $T_i = t_{rx,i} - t_{rx,i-1}$ and nominal cycle $T_{nom}$,

$$e_i = T_i - T_{nom}, \qquad J_{pp} = \max_i(T_i) - \min_i(T_i)$$

- **Peak-to-peak, RMS, and percentile jitter** are reported together. Peak-to-peak values grow with test duration because rare events are only captured in long runs.

#### Other Indicators

- **Frame loss ratio:** lost frames divided by transmitted frames.
- **Out-of-order and duplicate count.** Duplicates are expected in seamless redundancy schemes and are validated separately.
- **Time synchronization error:** $TE(t) = t_{slave}(t) - t_{master}(t)$, reported as max $|TE|$, RMS, and standard deviation over a window.
- **Redundancy recovery time:** the interval of lost cyclic data after a link or node failure.
- **Start-up / connection establishment time.**
- **Update time:** the interval between successive refreshes of a process value at the consumer.
- **Watchdog / timeout margin:** the headroom between worst-case observed update interval and the consumer's timeout threshold.

#### IEC 61784-2 Performance Indicators

IEC 61784-2 defines a common set of real-time Ethernet performance indicators for comparing fieldbus profiles:

- Delivery time
- Number of end-stations
- Basic network topology
- Number of switches between end-stations
- Real-time Ethernet throughput
- Non-real-time bandwidth
- Time synchronization accuracy
- Non-time-based synchronization accuracy
- Redundancy recovery time

### Test Taxonomy

| Level | Scope | Typical questions |
| --- | --- | --- |
| Component | Single NIC, PHY, ASIC, or stack | Timestamp accuracy, interrupt latency, stack processing time |
| Device | A drive, I/O block, PLC, or switch | I/O response time, forwarding latency, cycle jitter |
| Network | Topology of switches and links | Latency across hops, isolation from cross-traffic, redundancy recovery |
| System / application | Controller, network, and I/O together | Control loop delay, end-to-end deadline hit rate |

Related test types:

- **Conformance:** protocol behavior matches the specification.
- **Performance / benchmark:** quantitative timing under defined load.
- **Interoperability:** multi-vendor operation.
- **Robustness / stress:** behavior under overload and malformed traffic.
- **Soak / endurance:** long-duration stability.
- **Fault injection:** deliberate loss, delay, or link failure.

### Test Bed Architecture

(svg_diagram) shows the reference arrangement. Passive taps copy traffic to a capture instrument that applies hardware timestamps from a clock disciplined to a common reference.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img">
<title>Real-Time Performance Test Bed (svg_diagram)</title>
<rect width="760" height="320" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Real-Time Performance Test Bed (svg_diagram)</text>
<rect x="20" y="110" width="120" height="60" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="80" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Traffic</text>
<text x="80" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Generator</text>
<rect x="175" y="120" width="70" height="40" rx="6" fill="#fff4d6" stroke="#b58900" />
<text x="210" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tap A</text>
<rect x="280" y="100" width="200" height="80" rx="6" fill="#e9f7ec" stroke="#2e7d32" />
<text x="380" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device / Network</text>
<text x="380" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Under Test</text>
<rect x="515" y="120" width="70" height="40" rx="6" fill="#fff4d6" stroke="#b58900" />
<text x="550" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tap B</text>
<rect x="620" y="110" width="120" height="60" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="680" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Analyzer</text>
<text x="680" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(HW timestamps)</text>
<line x1="140" y1="140" x2="175" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="245" y1="140" x2="280" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="480" y1="140" x2="515" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="585" y1="140" x2="620" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<path d="M210,120 V70 H660 V110" fill="none" stroke="#b58900" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<path d="M550,120 V70" fill="none" stroke="#b58900" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="430" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">mirrored copies of frames</text>
<rect x="300" y="240" width="160" height="50" rx="6" fill="#f3e8fb" stroke="#6a1b9a" />
<text x="380" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Reference Clock</text>
<text x="380" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(PTP GM / GNSS / PPS)</text>
<path d="M300,265 H210 V160" fill="none" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#arrow)" />
<path d="M460,265 H550 V160" fill="none" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#arrow)" />
<text x="255" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">time base</text>
<text x="505" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">time base</text>
</svg>

#### Measurement Rules

- **Timestamp at the wire.** Hardware timestamps taken at the PHY or MAC remove most operating-system and driver jitter. Software timestamps typically add microseconds to hundreds of microseconds of error [Inference, platform-dependent].
- **Common time base.** Both capture points must share a clock, via PTP, a PPS signal, or a single multi-port capture instrument.
- **Calibrate the tap path.** Connect Tap A and Tap B back-to-back with a short cable and measure the residual offset. Subtract this fixed delay from DUT results.
- **Avoid SPAN/mirror ports for precision work.** Mirrored traffic is queued and timestamped by a device that has its own latency and may drop frames under load.
- **Instrument uncertainty.** A common rule of thumb is for measurement uncertainty to be at most one tenth of the requirement being verified.
- **Warm up and stabilize.** Discard the initial transient, since caches, learning tables, and clock servos need time to settle.

### Test Procedure

```mermaid
flowchart TD
    A[Define requirement and pass/fail criteria] --> B[Select metrics and test levels]
    B --> C[Build test bed and select timestamping method]
    C --> D[Calibrate instruments and tap path]
    D --> E[Baseline: idle network]
    E --> F[Load: cyclic plus background traffic]
    F --> G[Stress: worst-case cross-traffic and burst]
    G --> H[Fault injection: link failure and loss]
    H --> I[Soak: 24 to 72 hours]
    I --> J[Analyze: percentiles, max, histogram]
    J --> K{Criteria met?}
    K -- Yes --> L[Report and archive raw data]
    K -- No --> M[Diagnose root cause and retest]
    M --> E
```

### Core Test Cases

| ID | Test | Method | Typical pass criterion |
| --- | --- | --- | --- |
| RT-01 | Idle latency baseline | Single stream, no load | Latency within specification |
| RT-02 | Latency under background load | Cyclic stream plus best-effort traffic at line rate | Cyclic latency unchanged within tolerance |
| RT-03 | Worst-case blocking | Inject maximum-size frames timed to collide with cyclic frames | Max latency within analytical bound |
| RT-04 | Cycle jitter | Capture ≥ $10^6$ cycles, compute $e_i$ | Peak-to-peak and RMS below limit |
| RT-05 | Multi-hop scaling | Repeat RT-01 and RT-02 with 1, 2, ..., N switches | Delay grows linearly and within budget |
| RT-06 | Synchronization accuracy | Log offset of each slave against the grandmaster | max $|TE|$ below limit |
| RT-07 | Redundancy recovery | Pull a link or power off a node during cyclic traffic | Lost frames and recovery time within limit |
| RT-08 | Overload and storm | Broadcast, multicast, and unknown-unicast flood | No deadline misses on real-time class |
| RT-09 | Fault injection | Frame loss, CRC errors, bursts | Controlled degradation, no watchdog trip beyond tolerance |
| RT-10 | Soak | 24 to 72 h at nominal and maximum load | No drift, no rare outliers above limit |
| RT-11 | Start-up time | Power cycle and re-establish connections | Time to first valid cyclic data below limit |

### Protocol-Specific Considerations

#### PROFINET

- Real-time classes are RT (software-scheduled cyclic frames with VLAN priority) and IRT (time-scheduled with reserved bandwidth).
- Update time derives from a send clock (base 31.25 µs) multiplied by a reduction ratio.
- Verify cyclic frame arrival against the configured update time, and check the provider and consumer status bits and data-hold timers.
- PI test labs use certification test specifications, including network-load robustness tests where a device must keep operating under defined background traffic. The precise load classes are defined in PI documents and are not reproduced here.

#### EtherCAT

- A master sends a single frame that passes through every slave "on the fly", so cycle time depends mostly on frame length and slave count.
- Distributed Clocks (DC) synchronize slaves. The slave register for system time difference (0x092C in ESC implementations) exposes the residual DC offset and can be polled to quantify synchronization quality.
- Check the **working counter** in every cycle. A value below the expected total indicates missed or invalid slave processing.
- The EtherCAT Technology Group's conformance test tool covers slave conformance, while cycle and jitter measurement for the master is done at system level with a tap and analyzer.

#### EtherNet/IP and CIP

- Connections use a **requested packet interval (RPI)** and a timeout multiplier. Test the actual packet interval (API) against the RPI, and confirm that jitter stays well below the timeout threshold.
- CIP Sync (IEEE 1588) and CIP Motion add time-synchronization checks on top.
- ODVA conformance testing validates protocol behavior, while latency and jitter targets are verified with system-level tests.

#### Modbus TCP and Other Non-Deterministic Protocols

- These protocols run over standard Ethernet and TCP, so they offer response time but no bounded jitter.
- Test the response-time distribution (median, 99th, 99.9th percentile), not just the mean.
- Do not apply hard-deadline criteria unless the network itself provides determinism, for example through TSN or traffic segregation.

#### CAN and CANopen

For a CAN message $m$, classical worst-case response time analysis gives:

$$R_m = J_m + w_m + C_m$$

- $J_m$ is the queuing jitter of the message.
- $w_m$ is the queuing delay from blocking and higher-priority interference.
- $C_m$ is the transmission time of the frame.

Measured worst-case latencies from bus-load tests should be compared against this bound. Bus load above roughly 50 to 70 % tends to erode margin for low-priority messages [Inference, depends on message set].

#### Time-Sensitive Networking (TSN)

TSN is a set of IEEE 802.1 standards for deterministic Ethernet. The key mechanisms, each with a test focus, are:

| Mechanism | Standard | What it does | What to test |
| --- | --- | --- | --- |
| gPTP time sync | IEEE 802.1AS | Common time across the network | Time error per hop and end to end, grandmaster failover |
| Scheduled traffic | IEEE 802.1Qbv | Gate control lists open and close queues on a cycle | Gate timing accuracy, latency independence from best-effort load, cycle-time alignment |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Interrupts a long frame to send an express frame | Preemption latency, fragment integrity, interaction with Qbv guard bands |
| Per-stream filtering | IEEE 802.1Qci | Policing and gating of individual streams | Dropping of non-conforming frames, stream isolation |
| Frame replication and elimination | IEEE 802.1CB | Sends duplicate frames over disjoint paths | Zero-loss failover, duplicate elimination correctness |
| Credit-based shaper | IEEE 802.1Qav | Bounds burstiness of reserved streams | Credit behavior, per-class delay bounds |

The IEC/IEEE 60802 profile for industrial automation defines TSN configuration and target performance for factory networks. Its numeric targets (for example, synchronization within about 1 µs across the network) should be verified against the current published version [Unverified].

#### OPC UA PubSub

- OPC UA PubSub can run over UDP or directly over Ethernet and TSN.
- Test the publishing interval, jitter at the publisher, and subscriber receive-deadline violations.
- Performance depends heavily on the underlying transport. Over UDP without TSN, there is no network-level bound.

#### IEC 61850 (Substation Automation)

- IEC 61850-5 defines transfer time classes. TT6 requires ≤ 3 ms, and TT5 requires ≤ 10 ms.
- GOOSE messages use repetition with a fast initial retransmission, so test both the first-message latency and the retransmission behavior after a missed frame.
- Conformance testing is covered by IEC 61850-10, while transfer-time verification uses time-synchronized capture at publisher and subscriber.

### Standards and Benchmarks Used in Network Testing

| Reference | Relevance |
| --- | --- |
| RFC 2544 | Benchmarking of throughput, latency, frame loss, and back-to-back frames for network devices. Does not capture jitter under mixed real-time traffic. |
| RFC 2889 | Benchmarking of LAN switching devices, including forwarding and address learning. |
| RFC 3393 | Definition of IP packet delay variation. |
| ITU-T Y.1564 | Service activation testing, with per-flow performance targets. |
| IEEE 1588 / 802.1AS | Time synchronization accuracy testing basis. |
| IEC 61784-2 | Performance indicators for real-time Ethernet profiles. |

**Key Points**

- RFC 2544 style testing is a useful baseline for a switch, but industrial acceptance needs mixed-traffic and worst-case testing.
- A device tested only at idle can look excellent and still fail under production traffic.

### Practical Tooling and Examples

#### Checking Timestamping Support

```bash
# Check hardware timestamping capabilities of a NIC
ethtool -T eth0
```

Look for `hardware-transmit`, `hardware-receive`, and a PTP hardware clock index. Without hardware timestamping, expect larger measurement error.

#### Measuring Synchronization with linuxptp

```bash
# Run a PTP slave with hardware timestamping on a test node
ptp4l -i eth0 -m -H -s

# Discipline the system clock from the PTP hardware clock
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Output** (illustrative):



```
ptp4l[1234.567]: master offset         -9 s2 freq   +1203 path delay       512
ptp4l[1235.567]: master offset         14 s2 freq   +1211 path delay       510
ptp4l[1236.567]: master offset         -3 s2 freq   +1207 path delay       511
```

The `master offset` column is the estimated offset in nanoseconds. Log it over the full test duration and report maximum absolute offset and RMS. Message formats and servo states can vary between software versions.

#### Measuring Scheduling Jitter of a Soft Controller

A software PLC or control application on Linux with a real-time kernel can be characterized with cyclictest from the rt-tests package:

```bash
# 200 us interval, SMP, priority 99, memory locked, histogram to 400 us, 1 hour
cyclictest -m -S -p 99 -i 200 -h 400 -D 1h
```

**Output** (illustrative):



```
T: 0 ( 1234) P:99 I:200 C:18000000 Min:      3 Act:      5 Avg:      6 Max:      42
```

Values are in microseconds. The `Max` figure is the headline worst case. Run under realistic CPU, memory, and I/O load, because idle results are optimistic.

#### Configuring a Time-Aware Schedule on Linux (taprio)

The `taprio` queueing discipline can generate IEEE 802.1Qbv-style gate schedules. Offload and exact behavior depend on the NIC and driver.

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1000000000 \
  sched-entry S 01 300000 \
  sched-entry S 02 300000 \
  sched-entry S 04 400000 \
  clockid CLOCK_TAI
```

This defines a 1 ms cycle with three 300 to 400 µs gate windows (durations in nanoseconds). A test compares the gate windows observed on the wire against this schedule.

#### Capturing and Analyzing Latency from Two Taps

Capture the same stream at Tap A and Tap B, each with nanosecond timestamps:

```bash
tcpdump -i eth1 --time-stamp-precision=nano -w tap_in.pcap  udp port 50000
tcpdump -i eth2 --time-stamp-precision=nano -w tap_out.pcap udp port 50000

tshark -r tap_in.pcap  -Y "udp.dstport == 50000" -T fields -E separator=, \
       -e frame.time_epoch -e udp.payload > tap_in.csv
tshark -r tap_out.pcap -Y "udp.dstport == 50000" -T fields -E separator=, \
       -e frame.time_epoch -e udp.payload > tap_out.csv
```

The test stream carries a 64-bit sequence number in the first 8 payload bytes. Parse timestamps as integers rather than floats, because a double-precision epoch time near $1.7\times10^{9}$ s resolves only about 0.24 µs.

```python
import csv
import numpy as np

def load(path):
    d = {}
    with open(path) as f:
        for row in csv.reader(f):
            sec, frac = row[0].split(".")
            t_ns = int(sec) * 10**9 + int(frac.ljust(9, "0")[:9])
            payload = row[1].replace(":", "")
            seq = int(payload[:16], 16)
            d[seq] = t_ns
    return d

TAP_OFFSET_NS = 0  # measured back-to-back tap-to-tap delay, subtract it

tx, rx = load("tap_in.csv"), load("tap_out.csv")
common = sorted(tx.keys() & rx.keys())
lat = np.array([rx[s] - tx[s] - TAP_OFFSET_NS for s in common])
ipdv = np.diff(lat)

print(f"sent={len(tx)} received={len(common)} lost={len(tx) - len(common)}")
print(f"min={lat.min()} ns  max={lat.max()} ns  mean={lat.mean():.0f} ns")
for p in (50, 99, 99.9, 99.99):
    print(f"p{p}={np.percentile(lat, p):.0f} ns")
print(f"IPDV peak-to-peak={ipdv.max() - ipdv.min()} ns  rms={np.sqrt((ipdv**2).mean()):.0f} ns")
```

**Output** (illustrative):



```
sent=1000000 received=1000000 lost=0
min=18420 ns  max=31890 ns  mean=18650 ns
p50=18610 ns
p99=19240 ns
p99.9=21700 ns
p99.99=27800 ns
IPDV peak-to-peak=13470 ns  rms=420 ns
```

This script assumes sequence numbers are unique and that the two captures share a time base. Without a common clock, the absolute latency values are meaningless, though jitter within each capture remains valid.

### Analysis and Statistical Rigor

#### Percentiles and Histograms

- Report the full distribution on a logarithmic frequency axis so rare outliers are visible.
- Report max, p99.9, p99.99, and the count of samples above the deadline.
- Capture timestamps for every frame rather than sampled frames, otherwise high-latency events can be systematically undercounted (sometimes called coordinated omission when a load generator waits for slow responses).

#### How Many Samples Are Needed

To claim, with confidence $c$, that the deadline-miss probability is at most $p$ after observing **zero** misses in $n$ trials:

$$n \ge \frac{\ln(1-c)}{\ln(1-p)} \approx \frac{-\ln(1-c)}{p}$$

For $c = 0.95$ this is about $3/p$. Demonstrating $p = 10^{-6}$ requires about $3\times10^{6}$ cyclic frames without a miss. At a 1 ms cycle, that is roughly 50 minutes. A single missed deadline in the run invalidates the zero-failure form of this bound, and a different estimate is then needed.

#### Analytical Validation with Network Calculus

Measurement samples behavior, while an analytical bound covers the worst case. Network calculus models a flow with an arrival curve $\alpha(t) = b + r\,t$ (burst $b$, rate $r$) and a node with a rate-latency service curve $\beta(t) = R\,(t - T)^{+}$. The delay bound is:

$$D \le T + \frac{b}{R}$$

For a path of nodes, service curves combine by min-plus convolution, $\beta = \beta_1 \otimes \beta_2 \otimes \dots$. Measured maxima should stay below this bound, and a measurement that exceeds it indicates a modeling error or an implementation fault.

#### Relating Latency to Control Performance

A control loop tolerates a bounded additional delay set by its delay margin:

$$\tau_{max} = \frac{PM_{rad}}{\omega_{gc}}$$

where $PM_{rad}$ is the phase margin in radians and $\omega_{gc}$ is the gain crossover frequency.

**Example**

A loop with a 45° phase margin ($\approx 0.785$ rad) and a 50 Hz crossover ($\omega_{gc} = 2\pi \cdot 50 \approx 314$ rad/s) has:

$$\tau_{max} \approx \frac{0.785}{314} \approx 2.5\ \text{ms}$$

The total network delay plus sampling jitter in this loop should stay well below 2.5 ms, so a 1 ms worst-case network latency would consume 40 % of the margin.

### Common Pitfalls

- **Mirror-port timestamps:** the mirroring device adds queuing delay and may drop frames.
- **Float timestamps:** double-precision epoch values lose sub-microsecond resolution.
- **Interrupt coalescing and offloads** on test NICs distort software-timestamped captures.
- **Unsynchronized clocks:** one-way latency from two free-running clocks is meaningless.
- **Short runs:** rare events appear only in long captures.
- **Idle-only testing:** results at no load do not predict behavior under production traffic.
- **Unrecorded configuration:** firmware versions, switch settings, and schedules must be stored with the results.
- **Confusing average and bound:** a good mean does not satisfy a hard deadline.

### Certification and Reporting

Performance results feed certification and acceptance in several ways:

- **Certification bodies:** PI (PROFINET and PROFIBUS), ODVA (EtherNet/IP and CIP), the EtherCAT Technology Group, CAN in Automation (CANopen), and the Avnu Alliance (TSN) each define test specifications and accredited labs. The depth of timing tests differs by body and by version.
- **Factory and site acceptance tests (FAT/SAT):** customer-specified timing criteria applied to the deployed topology.
- **Regression testing:** automated re-execution of the core cases after firmware or configuration changes.

A complete test report contains:

1. Device or network under test, firmware and hardware versions, and configuration files.
2. Topology diagram and link speeds.
3. Traffic profile (stream definitions, cycle times, frame sizes, background load).
4. Instrument models, firmware, calibration status, and the timestamping method.
5. Time-synchronization method and achieved accuracy.
6. Raw data location, statistical results, and histograms.
7. Pass/fail criteria with the verdict for each test case.
8. Measurement uncertainty and any deviations from the plan.

**Conclusion**

Real-time performance testing turns timing requirements into measurable, repeatable evidence. Its credibility rests on hardware timestamping against a common time base, load profiles that include worst-case cross-traffic and faults, long enough runs to expose rare events, and worst-case or probabilistic reporting. Analytical bounds such as those from network calculus complement the measurements.

**Related Topics**

- Hardware timestamping and PHY-level latency characterization
- IEEE 802.1AS (gPTP) time synchronization conformance testing
- IEEE 802.1Qbv schedule verification and TSN interoperability testing
- Network calculus and worst-case delay analysis
- Fault injection and network emulation for industrial Ethernet
- Redundancy protocol testing (MRP, PRP, HSR, 802.1CB)
- Control-loop co-simulation with network delay and jitter
- Factory and site acceptance test (FAT/SAT) planning for networked systems
- Wireless determinism testing (5G URLLC, Wi-Fi) for industrial use cases
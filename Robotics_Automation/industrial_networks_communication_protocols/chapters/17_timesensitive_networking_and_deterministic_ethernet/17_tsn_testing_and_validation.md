## TSN Testing and Validation


### Introduction

**TSN testing and validation** is the set of methods used to prove that an IEEE 802.1 Time-Sensitive Networking implementation behaves according to its standards (**conformance**), works with other vendors' equipment (**interoperability**), and meets the timing, latency, and reliability targets of a real application (**performance and system validation**).

TSN is a family of standards, so there is no single "TSN test". Each feature has its own observable behavior, measurement method, and failure modes:

| Feature | Standard | What must be verified |
| --- | --- | --- |
| Time synchronization (gPTP) | IEEE 802.1AS | Time error, BMCA, peer delay, rate ratio, failover |
| Scheduled traffic (time-aware shaper) | IEEE 802.1Qbv | Gate timing, guard bands, schedule changes |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Verify handshake, fragmentation, mCRC, latency benefit |
| Per-stream filtering and policing | IEEE 802.1Qci | Filtering, gating, metering, counters |
| Seamless redundancy (FRER) | IEEE 802.1CB | Replication, elimination, recovery under failure |
| Credit-based shaper | IEEE 802.1Qav | Reserved bandwidth, slopes |
| Asynchronous traffic shaping | IEEE 802.1Qcr | Per-flow regulation, residence-time discard |
| Configuration | IEEE 802.1Qcc, YANG models | Stream registration, admission, provisioning |

**Key Points**

- Measurements can only **bound behavior from below**: a test that observes a 52 µs maximum latency has not proven that 52 µs is the worst case. Worst-case claims need analysis (for example network calculus) plus targeted adversarial testing.
- The **measurement instrument must be much more accurate than the limit being tested**. A common rule of thumb is a test accuracy ratio of at least 10:1, so verifying a ±100 ns synchronization limit calls for instruments with roughly ±10 ns uncertainty or better.
- Validation runs at several levels: single-feature conformance on one device, multi-hop performance in a network, and application-level behavior with real controllers and I/O.
- Timestamps must be taken in hardware. Software timestamps add microseconds of noise and are unsuitable for verifying nanosecond-scale behavior.

### Test Levels and Objectives

| Level | Goal | Typical DUT scope | Typical output |
| --- | --- | --- | --- |
| Conformance | Behavior matches the standard's normative text | One device, one feature | Pass/fail per test case |
| Interoperability | Devices from different vendors work together | 2 to N devices | Pass/fail matrix |
| Performance | Quantify latency, jitter, loss, time error | Device or multi-hop network | Statistics, histograms, curves |
| Robustness | Behavior under faults and stress | Network | Recovery time, loss during fault |
| System / end-to-end | The application meets its cycle and safety needs | Controller, network, I/O | Control-loop metrics |
| Security | Resistance to misuse of timing and reservation | Network | Findings, mitigations |

Certification and conformance programs exist for several TSN profiles, run by organizations such as the AVnu Alliance, UNH-IOL, and industrial fieldbus consortia (for example CC-Link IE TSN and PROFINET). [Unverified] The exact scope and test-suite versions of each program change over time, so consult the program owner for current requirements.

### Test Bench Architecture

A TSN test bench has five functional blocks:

1. **Traffic generator/analyzer (tester)** with hardware timestamping at the PHY/MAC boundary.
2. **Reference clock**, usually a GNSS-disciplined or atomic-referenced grandmaster, to which the tester ports are locked.
3. **Device(s) under test (DUT)**, connected in the topology being validated.
4. **Independent measurement path**, such as a time interval counter comparing 1PPS outputs, to cross-check the tester.
5. **Control plane host** that provisions the DUT (NETCONF/YANG, CLI, or vendor tools) and orchestrates test scripts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="100%" role="img" aria-label="TSN test bench">
<rect x="0" y="0" width="780" height="340" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">TSN Test Bench Topology (svg_diagram)</text>
<rect x="20" y="60" width="150" height="120" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="95" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tester</text>
<text x="95" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Port A: TX + HW timestamp</text>
<text x="95" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Port B: RX + HW timestamp</text>
<text x="95" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Shared clock / 1PPS in</text>
<rect x="240" y="60" width="110" height="60" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="295" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">DUT Bridge 1</text>
<text x="295" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Qbv / Qci / CB</text>
<rect x="400" y="60" width="110" height="60" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="455" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">DUT Bridge 2</text>
<text x="455" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Qbv / Qci / CB</text>
<rect x="560" y="60" width="110" height="60" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="615" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Impairment</text>
<text x="615" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">delay / loss / asym.</text>
<line x1="170" y1="90" x2="240" y2="90" stroke="#333333" stroke-width="2" />
<line x1="350" y1="90" x2="400" y2="90" stroke="#333333" stroke-width="2" />
<line x1="510" y1="90" x2="560" y2="90" stroke="#333333" stroke-width="2" />
<line x1="670" y1="90" x2="720" y2="90" stroke="#333333" stroke-width="2" />
<line x1="720" y1="90" x2="720" y2="160" stroke="#333333" stroke-width="2" />
<line x1="720" y1="160" x2="170" y2="160" stroke="#333333" stroke-width="2" />
<text x="445" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">return path to Port B</text>
<rect x="20" y="230" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="95" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Reference GM</text>
<text x="95" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GNSS / atomic, 1PPS out</text>
<rect x="250" y="230" width="170" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="335" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Time interval counter</text>
<text x="335" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">independent TE check</text>
<rect x="500" y="230" width="170" height="70" rx="8" fill="#f3e5f5" stroke="#8e24aa" stroke-width="2" />
<text x="585" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Control host</text>
<text x="585" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">NETCONF / scripts / logs</text>
<line x1="95" y1="230" x2="95" y2="180" stroke="#1565c0" stroke-width="2" stroke-dasharray="5 4" />
<line x1="170" y1="265" x2="250" y2="265" stroke="#1565c0" stroke-width="2" stroke-dasharray="5 4" />
<line x1="295" y1="120" x2="335" y2="230" stroke="#1565c0" stroke-width="2" stroke-dasharray="5 4" />
<line x1="585" y1="230" x2="455" y2="120" stroke="#8e24aa" stroke-width="2" stroke-dasharray="5 4" />
<text x="390" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Solid: data path. Dashed: time reference, 1PPS, and management paths.</text>
</svg>

#### Measurement Uncertainty Budget

Every result carries instrument error. The main contributors are:

- **Timestamp quantization**: a clock with resolution $\Delta$ adds uniform quantization noise with standard deviation $\Delta/\sqrt{12}$. For $\Delta = 8\ \text{ns}$ (a 125 MHz timestamp clock) this is about 2.3 ns.
- **Timestamp reference point**: hardware may timestamp at the start-of-frame delimiter (SFD) or at another point in the PHY. Both ends of a measurement must use the same reference point, and PHY ingress and egress latencies must be compensated.
- **Cable and fiber delay**: about 5 ns per meter. A 1 m difference between the two directions is a 5 ns asymmetry, which appears as a 2.5 ns synchronization error.
- **Tester clock error**: the tester's own time error against the reference adds directly to any one-way latency measurement between two of its ports.
- **Transceiver asymmetry**: SFP modules, PHY types, and media converters have direction-dependent delays that must be calibrated.

The combined standard uncertainty of independent contributors is:

$$u_c = \sqrt{u_1^2 + u_2^2 + \dots + u_k^2}$$

**Refresher, hardware timestamping:** a hardware timestamp unit (TSU) latches the value of a free-running hardware clock (PHC) when a frame passes a defined point in the MAC or PHY, which avoids operating-system scheduling jitter.

### Testing Time Synchronization (IEEE 802.1AS)

**Refresher, gPTP:** generalized Precision Time Protocol (IEEE 802.1AS) distributes time over a full-duplex Ethernet network using peer-to-peer delay measurement on every link, a Best Master Clock Algorithm (BMCA) to select the grandmaster, and hop-by-hop correction of residence time in every bridge.

#### Metrics

Let $C_{DUT}(t)$ be the DUT clock and $C_{ref}(t)$ the reference. The **time error** is:

$$TE(t) = C_{DUT}(t) - C_{ref}(t)$$

Typical derived metrics:

- **max|TE|**: the largest absolute time error over the observation interval. This is the metric most often compared with a hard limit.
- **cTE (constant time error)**: the mean of TE over a long window, which captures static bias such as uncompensated asymmetry.
- **dTE (dynamic time error)**: the time-varying part, characterized by MTIE and TDEV.
- **MTIE (Maximum Time Interval Error)**: the largest peak-to-peak time error within any window of length $\tau$:

$$MTIE(\tau) = \max_{t}\left[\max_{t \le u \le t+\tau} x(u) - \min_{t \le u \le t+\tau} x(u)\right]$$

- **TDEV (Time Deviation)**: a noise metric. With sample spacing $\tau_0$, $\tau = n\tau_0$, and $N$ phase samples $x_i$:

$$TDEV(\tau) = \sqrt{\frac{1}{6n^2(N-3n+1)}\sum_{j=1}^{N-3n+1}\left[\sum_{i=j}^{n+j-1}\left(x_{i+2n} - 2x_{i+n} + x_i\right)\right]^2}$$

The standard is commonly quoted as requiring the time error between two end stations to stay within ±1 µs across up to seven hops, and industrial and automotive profiles define their own, often tighter, limits. [Unverified] Confirm the limit and hop count in the specific standard edition or profile being certified.

#### Test Cases

| Test | Stimulus | Measurement | Typical pass criterion |
| --- | --- | --- | --- |
| Steady-state TE | DUT slaved to reference GM for hours | TE via 1PPS or tester | max |
| Startup convergence | Power-cycle DUT | Time until TE stays within limit | Below profile convergence time |
| BMCA selection | Two GMs with different priority | Which GM is selected | Higher-priority GM wins per BMCA rules |
| GM failover | Disconnect active GM | Failover time, TE excursion | Within profile budget |
| Peer delay accuracy | Known cable length | `neighborPropDelay` vs true delay | Within a few ns |
| Rate ratio accuracy | Frequency offset injected at the neighbor | `neighborRateRatio` vs true ratio | Within a few ppb |
| Asymmetry sensitivity | Inject one-way delay $\delta$ | Resulting TE | About $\delta/2$ as expected |
| Timeout behavior | Stop Sync messages | `asCapable`, sync receipt timeout | Behaves per state machine |
| Multi-hop accumulation | Chain of $N$ bridges | TE at end station vs hop count | Within limit at $N$ hops |
| Residence-time correctness | Load the bridge heavily | TE under load vs idle | No significant degradation |

An asymmetric path with forward delay $d_{f}$ and reverse delay $d_{r}$ causes a constant offset error:

$$TE_{asym} = \frac{d_{f} - d_{r}}{2}$$

Across $N$ hops, if each hop contributes an independent random error with standard deviation $\sigma_{hop}$, the accumulated standard deviation grows as:

$$\sigma_N \approx \sqrt{N}\,\sigma_{hop}$$

whereas systematic errors (rate-ratio bias, uncompensated asymmetry) add linearly, up to $N\,\epsilon_{hop}$. [Inference] Real multi-hop results usually fall between these two extremes, depending on how correlated the per-hop errors are.

#### Reference Linux gPTP Configuration

A typical `linuxptp` configuration for gPTP test hosts (parameter names are from linuxptp; values should be aligned with the profile under test):

```ini
[global]
gmCapable            1
priority1            250
priority2            248
logAnnounceInterval  0
logSyncInterval      -3
syncReceiptTimeout   3
neighborPropDelayThresh 800
assume_two_step      1
follow_up_info       1
transportSpecific    0x1
ptp_dst_mac          01:80:C2:00:00:0E
network_transport    L2
delay_mechanism      P2P
time_stamping        hardware
```

```bash
# Confirm hardware timestamping support on the NIC
ethtool -T eth0

# Run gPTP on eth0, log to stdout
ptp4l -i eth0 -f gPTP.cfg -m

# Query state through the management interface
pmc -u -b 0 -t 1 'GET TIME_STATUS_NP'
pmc -u -b 0 -t 1 'GET PORT_DATA_SET'
```

#### Analysis Code for MTIE and TDEV

```python
def mtie(x, n):
    """MTIE for a window of n sample intervals (n+1 samples). x: time error samples."""
    if len(x) <= n:
        raise ValueError("Not enough samples")
    worst = 0.0
    for i in range(len(x) - n):
        window = x[i:i + n + 1]
        worst = max(worst, max(window) - min(window))
    return worst

def tdev(x, tau0, n):
    """TDEV at tau = n * tau0 from phase (time error) samples x."""
    N = len(x)
    if N < 3 * n + 1:
        raise ValueError("Need at least 3n+1 samples")
    acc = 0.0
    for j in range(N - 3 * n + 1):
        s = sum(x[i + 2 * n] - 2 * x[i + n] + x[i] for i in range(j, j + n))
        acc += s * s
    return (acc / (6 * n**2 * (N - 3 * n + 1))) ** 0.5
```

The naive loops above are $O(N\cdot n)$, which is fine for validation runs of tens of thousands of samples. For multi-day captures at high sample rates, use vectorized or prefix-sum implementations.

### Testing Scheduled Traffic (IEEE 802.1Qbv)

**Refresher, time-aware shaper:** IEEE 802.1Qbv places a transmission gate in front of each egress queue. A **Gate Control List (GCL)** repeats every **cycle time** starting at a **base time**, and each entry specifies which gates are open for how long. Time synchronization aligns the schedules of all bridges on the path.

#### What to Verify

1. **Configuration integrity**: the operational GCL, base time, and cycle time read back from the device (for example through the 802.1Q YANG model) match what was requested.
2. **Gate edge accuracy**: a frame of a given class starts transmission only while its gate is open, and edges occur at the configured offsets.
3. **Guard band**: no frame may still be transmitting when a gate closes (without preemption), so a lower-priority frame must be held back if it cannot finish in time.
4. **Cycle stability**: the cycle period stays constant across hours of operation and does not drift against the synchronized time.
5. **Hitless schedule change**: an updated schedule takes effect at the configured future time with no loss or class violation.
6. **Isolation**: scheduled-class latency and jitter are unchanged when best-effort load goes from 0% to saturation.
7. **Cross-hop alignment**: in a multi-hop schedule, the window offsets between bridges match the designed per-hop offsets.

#### Guard Band Sizing

The minimum guard band before a gate closes, without frame preemption, must cover the transmission of one maximum-size interfering frame plus the fixed per-frame overhead:

$$T_{guard} = \frac{(L_{max} + L_{ovh}) \cdot 8}{R}$$

For a 1522-byte maximum tagged frame, $L_{ovh} = 20$ bytes (8-byte preamble and SFD plus 12-byte inter-frame gap), and link rate $R$:

- At 1 Gb/s: $T_{guard} = 1542 \cdot 8 / 10^9 = 12.336\ \mu s$
- At 100 Mb/s: $T_{guard} = 1542 \cdot 8 / (100 \cdot 10^6) = 123.36\ \mu s$

A test frame that would finish after the gate closes must be delayed until the next window. Sending best-effort frames sized to just fit or just miss the window is an effective way to probe guard-band logic.

#### Gate Accuracy Test Method

1. Synchronize the DUT and the tester to the same reference and program a known GCL, for example a 500 µs cycle with a 100 µs scheduled-class window followed by a 400 µs best-effort window.
2. Saturate every traffic class from the tester, with each frame carrying class ID, sequence number, and TX timestamp.
3. Capture on a hardware-timestamping receive port (or a passive TAP).
4. For each received frame compute the phase within the cycle:

$$\phi = (t_{rx,start} - t_{base}) \bmod T_{cycle}$$

5. Plot a histogram of $\phi$ per class. Each class should appear only inside its designed window, with sharp edges. Frames outside the window indicate gate errors, and a smeared edge indicates timing jitter or synchronization error.

Also record the **end** of each frame: $t_{rx,end} = t_{rx,start} + \text{frame duration}$ must not exceed the window's end. Skipping this check misses guard-band violations.

#### Linux Reference Setup (taprio)

On Linux hosts, the `taprio` qdisc can emulate or offload a time-aware shaper, which is useful for building a reference sender or a low-cost DUT:

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1000000000 \
  sched-entry S 01 300000 \
  sched-entry S 02 300000 \
  sched-entry S 04 400000 \
  clockid CLOCK_TAI \
  flags 0x2
```

`flags 0x2` requests full hardware offload. It works only on NICs and drivers that support it, and behavior varies by hardware and kernel version. Without offload the schedule is enforced in software and is far less accurate, so it is unsuitable as a timing-accuracy reference.

### Testing Frame Preemption (IEEE 802.1Qbu / 802.3br)

**Refresher, frame preemption:** an **express** frame can interrupt a **preemptable** frame mid-transmission on a MAC-merge-capable link. The interrupted frame is sent in fragments, each protected by an mCRC, and the receiver reassembles it. Preemption reduces the guard band and the worst-case blocking of express traffic.

| Test | Method | Expected result |
| --- | --- | --- |
| Verify handshake | Bring up link, observe verify and response frames | Preemption enabled only after a successful handshake |
| Peer without support | Connect a non-preemption-capable link partner | Preemption stays disabled, no corruption |
| Fragmentation | Send a large preemptable frame, inject express frames | Fragments correctly formatted and reassembled |
| Minimum fragment size | Inject express frames at varied offsets | Fragment sizes respect the configured minimum |
| mCRC / FCS errors | Corrupt a fragment | Reassembled frame discarded, error counters increment |
| Latency benefit | Express latency with and without preemption under load | Blocking time reduced to about one fragment |
| Throughput cost | Saturated preemptable traffic | Overhead from fragment headers within expectation |

A tester without MAC-merge awareness may misinterpret fragments as errored frames, so verify that capture tools and tester ports understand the merge sublayer before relying on their counters.

### Testing Per-Stream Filtering and Policing (IEEE 802.1Qci)

**Refresher, PSFP:** Per-Stream Filtering and Policing classifies frames by stream identity, applies a **stream filter**, optionally passes them through a **stream gate** (time-based) and a **flow meter** (rate-based), and drops violating frames.

Test cases:

- **Stream identification**: frames with matching and non-matching identifiers (for example MAC, VLAN ID, priority) reach the intended filter.
- **Maximum SDU size**: frames larger than the configured limit are dropped and counted.
- **Stream gate timing**: frames arriving while the gate is closed are dropped. Drive traffic across the gate edges and verify the boundary at nanosecond scale.
- **Metering**: send at, below, and above the committed rate and burst size and verify drops and color marking. Compare the measured pass rate with the configured rate.
- **Counter accuracy**: passing, not-passing, and red-frame counters must match the tester's own counts exactly.
- **Blocked stream behavior**: if a violation causes the stream to be blocked, verify blocking, unblocking, and any administrative reset.
- **Babbling-idiot containment**: a misbehaving talker exceeding its reservation must not degrade other admitted streams. Measure the victim streams' latency during the attack.

**Example**

To verify that PSFP contains a babbling talker:

1. Admit two streams, A (victim) and B (attacker), each reserved at 2 Mb/s.
2. Establish a baseline: measure A's latency and loss with B conforming.
3. Increase B to 50 Mb/s.
4. Measure A again. With correct policing, A's latency, jitter, and loss are unchanged, and B's excess is dropped and counted.
5. Any degradation of A means policing is absent, misplaced in the pipeline, or shares a resource with B.

### Testing Seamless Redundancy (IEEE 802.1CB FRER)

**Refresher, FRER:** Frame Replication and Elimination for Reliability adds a redundancy tag (R-TAG, EtherType 0xF1C1) with a sequence number, replicates frames over disjoint paths, and eliminates duplicates at the receiver using a sequence recovery function, so that a single path failure causes no loss.

| Test | Method | Expected result |
| --- | --- | --- |
| Replication | Capture both paths at the split point | Identical frames on each member path, same sequence number |
| Elimination | Capture at the merge point | Exactly one copy forwarded per sequence number |
| Path failure | Cut one path during traffic | Zero loss, no visible latency step |
| Both paths delayed unequally | Add fixed skew to one path | Correct elimination, output timing follows the faster copy |
| Out-of-order arrival | Reorder frames across paths | Recovery window tolerates the tested reordering |
| Sequence rollover | Send more than $2^{16}$ frames | No spurious duplicates or drops at wrap-around |
| Rogue / replayed frames | Inject frames with stale or wild sequence numbers | Frames outside the history window are discarded and counted |
| Recovery after outage | Restore failed path | Both paths resume, no duplicate leakage |
| Counters | Compare with tester counts | Passed, discarded, and out-of-order counters agree |

Residual loss for $m$ replicated paths with independent per-path loss probability $p_k$ is:

$$P_{loss} = \prod_{k=1}^{m} p_k$$

[Inference] Independence rarely holds exactly in a physical network, because shared power, shared conduits, or a shared merge point create correlated failures. A test that fails one path at a time therefore cannot prove protection against common-cause failures, and dedicated fault-injection scenarios are required for those.

The sequence number is 16 bits, so the space wraps after 65,536 frames. At 1000 frames per second this is roughly every 65.5 s, so any test shorter than that will not exercise wrap-around.

### Testing Shapers: CBS and ATS

**Credit-Based Shaper (IEEE 802.1Qav)**

- Configure `idleSlope` and `sendSlope`, saturate the shaped class, and measure the achieved rate. It should converge to the reserved bandwidth $\approx$ `idleSlope`.
- Verify credit behavior: bursts after idle periods are bounded, and credit never grows beyond the theoretical limit.
- Verify that non-shaped classes are not starved.

**Asynchronous Traffic Shaping (IEEE 802.1Qcr)**

- Configure per-flow committed information rate and burst size, then check that output conforms to the regulated envelope even when input is bursty.
- Check the maximum residence time: frames exceeding it are discarded.
- Since ATS does not need network-wide time synchronization, run the same tests with the synchronization service disabled to confirm independence.

### Testing Configuration and the Control Plane (IEEE 802.1Qcc and YANG)

The control plane provisions streams and schedules. Its failures often look like data-plane failures, so it needs its own tests:

- **Stream registration**: submit talker and listener requests through the user/network interface and verify accept or reject decisions, including the reported failure code.
- **Admission control**: request flows until capacity is exhausted. The controller must reject the flow that would violate an existing guarantee, and existing flows must be unaffected.
- **Schedule computation**: verify the computed GCLs against the requested latency bounds, offline or by measurement.
- **Provisioning atomicity**: partial configuration must not leave inconsistent state across bridges. Interrupt the controller mid-deployment and inspect the result.
- **Topology change**: remove a link or a bridge and verify rerouting and rescheduling.
- **Scale**: measure provisioning time and correctness for hundreds or thousands of streams. [Unverified] Achievable scale depends heavily on controller and device implementations.
- **Model conformance**: validate that the device's NETCONF/YANG responses conform to the published schema and that read-back equals what was written.

### Performance Metrics and Statistics

**Latency**, **jitter**, and **loss** are computed from per-frame TX and RX timestamps and sequence numbers:

- Latency: $L_k = t_{rx,k} - t_{tx,k}$
- Delay variation: $PDV = L_{max} - L_{min}$
- Loss ratio: $p = \dfrac{N_{sent} - N_{recv}}{N_{sent}}$
- Maximum consecutive loss: the longest run of missing sequence numbers.

Report percentiles (50th, 99th, 99.9th, 99.999th), the maximum, and the full histogram. A mean alone hides exactly the tail behavior that determinism requires.

**Example**

The following script analyzes a tiny synthetic capture: 10 frames sent every 500 µs, one lost, all receive latencies within an allowed window of 51,900 to 52,250 ns.

```python
import statistics

CYCLE_NS = 500_000
WINDOW_NS = (51_900, 52_250)

tx = {seq: seq * CYCLE_NS for seq in range(10)}
latency_ns = {0: 52000, 1: 52100, 2: 51950, 3: 52050, 4: 52000,
              5: 52200, 7: 52000, 8: 52150, 9: 51950}   # seq 6 lost
rx = {seq: tx[seq] + lat for seq, lat in latency_ns.items()}

lat = [rx[s] - tx[s] for s in sorted(rx)]
missing = [s for s in sorted(tx) if s not in rx]

max_run = run = 0
for s in sorted(tx):
    if s in rx:
        run = 0
    else:
        run += 1
        max_run = max(max_run, run)

violations = sum(1 for v in lat if not (WINDOW_NS[0] <= v <= WINDOW_NS[1]))

print(f"Frames sent          : {len(tx)}")
print(f"Frames received      : {len(rx)}")
print(f"Loss ratio           : {100 * len(missing) / len(tx):.2f} %")
print(f"Missing sequence nos : {missing}")
print(f"Max consecutive loss : {max_run}")
print(f"Latency min          : {min(lat)} ns")
print(f"Latency mean         : {statistics.mean(lat):.1f} ns")
print(f"Latency median       : {statistics.median(lat):.1f} ns")
print(f"Latency max          : {max(lat)} ns")
print(f"Jitter (max-min)     : {max(lat) - min(lat)} ns")
print(f"Latency stdev        : {statistics.stdev(lat):.1f} ns")
print(f"Window violations    : {violations}")
```

**Output**

```text
Frames sent          : 10
Frames received      : 9
Loss ratio           : 10.00 %
Missing sequence nos : [6]
Max consecutive loss : 1
Latency min          : 51950 ns
Latency mean         : 52044.4 ns
Latency median       : 52000.0 ns
Latency max          : 52200 ns
Jitter (max-min)     : 250 ns
Latency stdev        : 88.2 ns
Window violations    : 0
```

#### How Long Must a Test Run?

To claim that a loss ratio is below $p$ with confidence $C$ after observing **zero** losses, the number of frames must satisfy:

$$N \ge \frac{-\ln(1 - C)}{p}$$

For $C = 95\%$ this is approximately $N \ge 3/p$ (the "rule of three").

For a flow at 1000 frames per second (1 ms cycle) and a target of $p = 10^{-9}$:

$$N \ge 3\times10^{9} \Rightarrow t = \frac{3\times10^{9}}{1000\ \text{frames/s}} = 3\times10^{6}\ \text{s} \approx 34.7\ \text{days}$$

Demonstrating extremely low loss ratios by pure observation is therefore impractical at low frame rates. Practical approaches are:

- Accelerate the test with higher frame rates on a dedicated test flow.
- Rely on design analysis (reservation, redundancy) supported by fault-injection tests.
- State the claim honestly, for example "no loss observed in $N$ frames, corresponding to a 95% upper bound of $3/N$".

Similarly, the maximum latency in a random-traffic test converges slowly toward the true worst case. **Adversarial scenarios** (traffic patterns aligned so every interfering source arrives at the worst instant, maximum-size frames, and schedule-edge arrivals) reveal worst-case behavior far faster than long random runs.

### Robustness and Fault-Injection Testing

| Scenario | Injection | Observation |
| --- | --- | --- |
| Grandmaster loss | Power off or disconnect the GM | Failover time, TE excursion, application impact |
| Link flap | Repeated up/down on a link | Reconvergence, FRER masking, gPTP recovery |
| Bridge reboot | Power-cycle a bridge in a chain | Downstream synchronization state, schedule re-establishment |
| Delay impairment | Fixed and variable delay on one direction | TE from asymmetry, peer-delay filtering |
| Frequency offset | Off-frequency neighbor clock | Rate-ratio tracking, TE |
| Malformed frames | Corrupt FCS, wrong VLAN tags, invalid R-TAG | No crash, correct discard and counters |
| Storms | Broadcast or multicast flood on best-effort | Scheduled-class isolation maintained |
| Resource exhaustion | Excess stream registrations, MAC table flood | Graceful rejection, existing streams unaffected |
| Soak | Days to weeks at rated load | Drift, memory leaks, counter overflow, cycle slip |
| Environmental | Temperature and supply variation for industrial devices | Oscillator drift effect on TE and schedule |

Keep a fault-injection log with timestamps synchronized to the same reference as the measurement data. Otherwise, correlating a latency spike with the injected event is guesswork.

### Interoperability Testing

Interoperability tests use real multi-vendor topologies and typically run a matrix: each vendor's device in each role (talker, listener, bridge, GM) against every other vendor's. Points to include:

- **Profile agreement**: all devices configured for the same profile (message intervals, transport, domain number, delay mechanism).
- **Startup order independence**: the network converges regardless of which device powers up first.
- **Mixed-speed links**: 100 Mb/s, 1 Gb/s, and faster links in the same path, where guard bands and residence times differ.
- **Feature negotiation**: capabilities such as preemption are correctly negotiated and safely disabled where unsupported.
- **Schedule coexistence**: bridges from different vendors realize the same intended GCL semantics (base time and cycle time interpretation).
- **Configuration model differences**: vendor-specific YANG extensions or interpretations of optional parameters.

[Inference] Differences in how vendors interpret optional or loosely specified parameters are a common source of interoperability failures, so record exact firmware versions and full configurations with every test result.

### Host and Test-Tool Setup Pitfalls

Software-based test hosts are convenient but need care. Common sources of invalid results are:

- **Software timestamps** used where hardware timestamps are required.
- **Energy-Efficient Ethernet (EEE)** and power-saving PHY modes, which change delay and add wake-up latency. Disable them on all test links.
- **IEEE 802.3x flow control** left on, which can pause traffic and mask or create loss.
- **Interrupt coalescing and offloads** (large send offload, generic receive offload) that alter packet timing and batching. Disable them for timing measurements.
- **Unpinned CPU and IRQ affinity**, which allow scheduling jitter into the transmit path. Isolate cores and use a real-time kernel configuration where software transmit timing matters.
- **Unsynchronized PHC-to-system clock**: when the application uses system time, ensure PHC-to-system synchronization is running and verified.
- **VLAN tag stripping** by NIC offload, which hides tags from capture tools.
- **Capture drops**: verify the capture tool did not drop packets, since those look like network loss.

```bash
# Example host hygiene for timing tests (interface name is illustrative)
ethtool --set-eee eth0 eee off
ethtool -K eth0 gro off gso off tso off
ethtool -A eth0 rx off tx off
ethtool -C eth0 rx-usecs 0
```

Command availability and effects vary by NIC, driver, and kernel version.

### Tools and Frameworks

| Category | Examples | Notes |
| --- | --- | --- |
| Hardware testers | Commercial multi-port test platforms with TSN and PTP options | Hardware timestamps, conformance suites |
| Time analyzers | Time interval counters, PTP analyzers, oscilloscopes | Independent TE verification via 1PPS |
| Packet capture | Wireshark, tcpdump with hardware timestamps, network TAPs | Verify PTP, R-TAG, VLAN decoding |
| Linux stack | linuxptp (`ptp4l`, `phc2sys`, `pmc`), `tc taprio`, `etf`, `SO_TXTIME` | Reference implementations and low-cost testers |
| Traffic tools | `iperf3`, `pktgen`, Scapy, custom raw-socket senders | Background load and crafted frames |
| Simulation | OMNeT++ with INET and TSN extensions, ns-3 | Pre-hardware schedule and latency studies |
| Automation | pytest, Robot Framework, CI with hardware-in-the-loop | Repeatable regression testing |

Simulation validates schedule design and worst-case models, but it does not replace hardware testing because it cannot capture real timestamp error, clock noise, or implementation quirks.

### Test Plan Structure

A reproducible TSN test case should specify:

1. **Identifier and objective**, tied to a standard clause or a requirement.
2. **Topology and roles**, with cable types and lengths.
3. **DUT configuration**, including firmware version and every relevant parameter (GCL, base time, cycle time, sync intervals).
4. **Stimulus**: frame sizes, rates, classes, duration, impairments.
5. **Measurement method**: instruments, timestamp reference points, calibration status.
6. **Pass/fail criteria** with numeric limits and the statistical confidence required.
7. **Uncertainty statement**: the instrument budget compared with the limit.
8. **Artifacts**: raw captures, configs, and logs retained for audit.

```mermaid
flowchart TD
    A["Define requirements and profile limits"] --> B["Build uncertainty budget and calibrate bench"]
    B --> C["Provision DUT: gPTP, GCL, PSFP, FRER, streams"]
    C --> D["Run conformance tests per feature"]
    D --> E{"All conformance tests pass?"}
    E -- "No" --> F["Debug: captures, counters, YANG read-back"]
    F --> C
    E -- "Yes" --> G["Run performance tests: latency, jitter, loss, TE"]
    G --> H["Run robustness and fault-injection tests"]
    H --> I["Run interoperability matrix"]
    I --> J["Run system-level application tests"]
    J --> K["Analyze results against limits and confidence"]
    K --> L["Report, archive raw data, and regression-baseline"]
```

### Worked Test Scenario

**Example**

Goal: validate a two-bridge chain carrying a 500 µs-cycle scheduled flow with a 100 µs window per hop on 1 Gb/s links, with an end-to-end latency requirement of 150 µs.

1. **Synchronization first.** Lock the tester and both bridges to the reference. Confirm max|TE| against the reference over 1 hour is at least 10 times smaller than the schedule guard tolerance being verified.
2. **Configuration read-back.** Read the operational GCL and base time from each bridge. Compare them with the intended values.
3. **Baseline.** Send the scheduled flow alone. Record latency histogram and phase within cycle.
4. **Interference.** Add saturated best-effort traffic with maximum-size frames. Repeat the measurement. The scheduled flow's latency distribution should be statistically unchanged.
5. **Guard band probe.** Send best-effort frames sized to straddle the gate close. Confirm none crosses the window edge.
6. **Fault.** Interrupt the grandmaster path for 10 seconds. Record TE excursion and whether the scheduled flow leaves its window.
7. **Report.** State max, 99.999th percentile, jitter, loss with the frame count and confidence bound, TE statistics, and the instrument uncertainty.

Pass criteria for this scenario: end-to-end maximum latency below 150 µs, zero window violations, and no scheduled-class loss in the interference and baseline runs. [Inference] Whether a fault-recovery excursion is acceptable depends on the application's tolerated consecutive-loss and cycle-miss limits, which are defined by the control system rather than by TSN itself.

### Security Aspects of Validation

- **Timing attacks**: inject spoofed Announce or Sync messages with better priority to test whether an unauthorized clock can hijack the grandmaster role.
- **Reservation abuse**: exceed reserved rates to test that policing contains the abuse.
- **Management access**: verify authentication and authorization on NETCONF/RESTCONF and CLI.
- **Link-layer protection**: when MACsec (IEEE 802.1AE) is enabled, re-measure time error and latency, because encryption changes timestamp points and delays. [Inference] Timestamping behavior with MACsec depends on where the PHY or MAC applies it, so measure rather than assume.
- **Denial of service**: verify that scheduled traffic survives floods on unscheduled classes.

**Conclusion**

TSN validation combines protocol conformance, precise timing measurement, statistical rigor, and fault injection. The main pitfalls are inadequate timestamp accuracy, insufficient test duration for the claimed loss ratio, testing only average behavior, and ignoring control-plane and interoperability issues. A sound program builds an explicit uncertainty budget, tests each feature against its standard and then in combination, uses adversarial scenarios to probe worst-case behavior, and retains raw data for repeatable regression testing.

**Related Topics**

- IEEE 802.1AS-2020 features: multiple time domains and hot-standby grandmaster
- Network calculus and worst-case latency verification for TSN
- IEEE 802.1Qcc centralized configuration and CNC/CUC architecture
- IEC/IEEE 60802 TSN profile for industrial automation
- OPC UA PubSub over TSN and application-level validation
- Time interval counters, 1PPS measurement, and PTP analyzer metrology
- Simulation with OMNeT++ (INET, NeSTiNg) and ns-3 for schedule design
- TSN conformance and certification programs (AVnu, UNH-IOL, fieldbus consortia)
- Deterministic Networking (DetNet) validation across routed domains
- Time synchronization holdover, oscillator stability, and Allan deviation
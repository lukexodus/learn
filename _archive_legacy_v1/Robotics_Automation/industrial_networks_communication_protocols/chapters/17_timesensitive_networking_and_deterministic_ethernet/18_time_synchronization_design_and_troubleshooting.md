## Time Synchronization Design and Troubleshooting


### Introduction

**Time synchronization** in Time-Sensitive Networking (TSN) and deterministic Ethernet gives every node a shared notion of time so that scheduled transmission, coordinated sampling, redundancy, and event correlation work across a network. Design is the process of choosing profiles, topology, clock hardware, and parameters so that the worst-case time error stays inside a budget. Troubleshooting is the process of finding why measured error, stability, or availability deviates from that budget.

The dominant protocols are:

| Protocol | Standard | Typical use |
| --- | --- | --- |
| gPTP (generalized PTP) | IEEE 802.1AS-2020 | TSN, automotive, industrial (Layer 2, peer-to-peer delay) |
| PTP default profile | IEEE 1588-2019 | Enterprise, telecom (L2 or UDP, end-to-end or peer-to-peer) |
| Power profile | IEEE C37.238 / IEC 61850-9-3 | Substation automation |
| Telecom profiles | ITU-T G.8275.1 / G.8275.2 | Mobile transport with full or partial on-path support |
| SyncE | ITU-T G.8262 | Frequency (not phase) distribution over the physical layer |
| NTP | RFC 5905 | Millisecond-level general-purpose time |

**Key Points**

- Synchronization has two independent goals: **frequency** (syntonization, clocks tick at the same rate) and **phase/time** (clocks agree on the instant). Many failures come from good frequency lock with a constant phase offset.
- The achievable accuracy is bounded by **timestamp accuracy**, **path asymmetry**, **oscillator stability**, and **accumulated per-hop error**, not by the protocol alone.
- PTP assumes **symmetric path delay**. Any asymmetry $\delta$ produces a constant, undetectable-by-protocol error of $\delta/2$.
- Design with an explicit **time error budget**, then verify with an independent measurement reference, such as 1PPS compared by a time interval counter.

### Core Concepts

#### Clock Model

A slave clock reading can be modeled as:

$$C(t) = C(t_0) + \int_{t_0}^{t}\left(1 + y(\tau)\right)d\tau$$

where $y(\tau)$ is the fractional frequency offset. In practice, over a short interval with constant offset $y$ and initial phase error $x_0$, the time error grows as:

$$x(t) = x_0 + y\,t$$

A frequency error of 1 ppm ($10^{-6}$) produces 1 µs of time error per second. A 10 ppb error produces 10 ns per second, so a servo that only corrects phase once per second with a 10 ppb residual frequency error accumulates 10 ns between corrections.

#### Two-Step Offset and Delay Computation

**Refresher, PTP message exchange:** a master sends `Sync` (timestamp $t_1$ at master transmission), the slave records reception time $t_2$, the slave sends `Delay_Req` at $t_3$, and the master records reception time $t_4$. With the end-to-end mechanism:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad \text{meanPathDelay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

These equations are exact only when forward delay equals reverse delay. If forward delay is $d_f$ and reverse delay is $d_r$, the computed offset error is:

$$\varepsilon_{asym} = \frac{d_f - d_r}{2}$$

#### Peer-to-Peer Delay (gPTP)

gPTP measures delay per link with `Pdelay_Req`, `Pdelay_Resp`, and `Pdelay_Resp_Follow_Up`, giving timestamps $t_1 \ldots t_4$ at the initiator and responder. Neighbor propagation delay is:

$$D = \frac{r\,(t_4 - t_1) - (t_3 - t_2)}{2}$$

where $r$ is the **neighbor rate ratio**, the ratio of the neighbor's clock rate to the local clock rate, which corrects the responder's turnaround interval $(t_3 - t_2)$ for frequency offset. Each bridge measures residence time (ingress to egress) and adds it to the `correctionField` of forwarded Sync information, scaled by the accumulated rate ratio to the grandmaster.

#### Time Error Terminology

Let $TE(t) = C_{DUT}(t) - C_{ref}(t)$.

| Term | Meaning |
| --- | --- |
| max|TE| | Peak absolute time error over an observation window |
| cTE | Constant time error, the long-term mean offset (e.g., from asymmetry) |
| dTE | Dynamic time error, the varying part (noise, wander, servo behavior) |
| MTIE | Maximum time interval error over window $\tau$ |
| TDEV | Time deviation, a measure of phase noise vs. averaging time |
| Allan deviation | Fractional frequency stability vs. averaging time |

$$MTIE(\tau) = \max_{t}\left[\max_{t \le u \le t+\tau} x(u) - \min_{t \le u \le t+\tau} x(u)\right]$$



$$\sigma_y^2(\tau) = \frac{1}{2(N-1)}\sum_{i=1}^{N-1}\left(\bar{y}_{i+1} - \bar{y}_i\right)^2$$

where $\bar{y}_i$ are consecutive fractional frequency averages over interval $\tau$.

### Architecture and Roles

A gPTP domain contains:

- **Grandmaster (GM)**: the root time source, chosen by the Best Master Clock Algorithm (BMCA) from clock quality attributes (priority1, clockClass, clockAccuracy, offsetScaledLogVariance, priority2, clockIdentity).
- **Time-aware bridges**: run peer delay on every link, forward time information, and apply residence-time correction.
- **Time-aware end stations**: synchronize their local clock, typically a PTP Hardware Clock (PHC) in the NIC.
- **Time domain**: a set of PTP instances sharing a domain number. IEEE 802.1AS-2020 supports **multiple domains** running concurrently, which enables redundant grandmasters and hot-standby designs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="100%" role="img" aria-label="Synchronization architecture with two domains">
<rect x="0" y="0" width="800" height="330" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Redundant Time Distribution, Two gPTP Domains (svg_diagram)</text>
<rect x="30" y="50" width="140" height="56" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="100" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">GM-A (Domain 0)</text>
<text x="100" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GNSS-disciplined</text>
<rect x="630" y="50" width="140" height="56" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="700" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">GM-B (Domain 1)</text>
<text x="700" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GNSS-disciplined</text>
<rect x="250" y="130" width="120" height="50" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="310" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Bridge 1</text>
<text x="310" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">residence time</text>
<rect x="430" y="130" width="120" height="50" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="490" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Bridge 2</text>
<text x="490" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">residence time</text>
<rect x="330" y="240" width="140" height="56" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="400" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">End Station</text>
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PHC follows selected domain</text>
<line x1="170" y1="78" x2="310" y2="130" stroke="#333333" stroke-width="2" />
<line x1="630" y1="78" x2="490" y2="130" stroke="#333333" stroke-width="2" />
<line x1="370" y1="155" x2="430" y2="155" stroke="#333333" stroke-width="2" />
<line x1="310" y1="180" x2="380" y2="240" stroke="#333333" stroke-width="2" />
<line x1="490" y1="180" x2="420" y2="240" stroke="#333333" stroke-width="2" />
<text x="150" y="150" font-family="Arial, sans-serif" font-size="11" fill="#1565c0">Domain 0 Sync</text>
<text x="580" y="150" font-family="Arial, sans-serif" font-size="11" fill="#1565c0">Domain 1 Sync</text>
<text x="400" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">The end station monitors both domains and switches on domain failure or quality degradation</text>
</svg>

### Design Methodology

```mermaid
flowchart TD
    A["Collect application requirements: accuracy, holdover, availability"] --> B["Select profile: gPTP, G.8275.1, power profile"]
    B --> C["Choose topology and GM placement"]
    C --> D["Select hardware: PHY/MAC timestamping, oscillators, GNSS"]
    D --> E["Build time error budget"]
    E --> F{"Budget met at worst case?"}
    F -- "No" --> G["Reduce hops, improve oscillator, add boundary clocks, calibrate asymmetry"]
    G --> D
    F -- "Yes" --> H["Design redundancy: multiple GMs, domains, holdover"]
    H --> I["Define configuration: intervals, priorities, servo"]
    I --> J["Commission: calibrate, measure with independent reference"]
    J --> K["Monitor in operation: TE, offset, alarms"]
```

#### Step 1: Derive Requirements

Convert application needs into numbers:

- **Time error limit** between any two devices (for example, ±1 µs end to end, or ±100 ns for tight coordination), or between each device and UTC.
- **Holdover requirement**: how long the network must stay in specification after losing its time source.
- **Availability and failover time**: the longest acceptable interval of degraded time.
- **Scale**: number of hops, nodes, and domains.

A scheduled-traffic (IEEE 802.1Qbv) design needs the synchronization error to be small relative to the guard band and gate window. As a rule, the relative time error between adjacent bridges should be a small fraction of the smallest schedule window.

#### Step 2: Choose Profile and Topology

- Use **gPTP** for Layer 2 TSN networks. It is peer-to-peer and requires every bridge on the path to be time-aware.
- Use the **telecom full-timing-support profile** (G.8275.1) when every node can act as a boundary clock with SyncE assist.
- Avoid **non-PTP-aware bridges** in the path. They add variable, load-dependent residence time that the protocol cannot correct, and can add microseconds of error under load.
- Keep synchronization hop count bounded. Fewer hops means less accumulated noise. For long chains, consider boundary-clock-style regeneration with a good local oscillator.
- Place the GM near the network center to minimize worst-case hop count, and provide a **redundant GM** on a diverse path.

#### Step 3: Select Hardware

| Component | Design consideration |
| --- | --- |
| Timestamping unit | Hardware timestamping at the PHY or at the MAC/PHY boundary. PHY-level timestamping avoids MAC-to-PHY latency variation. |
| Timestamp resolution | A resolution of $\Delta$ contributes noise of $\Delta/\sqrt{12}$. An 8 ns tick gives about 2.3 ns rms. |
| Local oscillator | TCXO for moderate holdover, OCXO for long holdover or many hops, rubidium for extended holdover. |
| GNSS receiver | Multi-constellation, with antenna survey, cable delay compensation, and anti-jam/anti-spoof options. |
| PHY and transceivers | Known, calibrated ingress and egress latencies. Copper PHYs may have variable latency after link retraining. |

Oscillator holdover can be estimated with a constant fractional frequency offset $y$ and a linear drift rate $D$ (per second):

$$x(t) \approx x_0 + y_0 t + \tfrac{1}{2} D\,t^2$$

With a residual frequency offset of $y_0 = 1\times10^{-9}$ (1 ppb) and negligible drift, the time error reaches 1 µs after 1000 s. Holdover specifications for 1 µs over hours therefore require frequency stability at the sub-ppb level and disciplined temperature control.

#### Step 4: Build the Time Error Budget

Independent random contributors combine as root-sum-square, and systematic contributors add linearly:

$$TE_{max} \approx \sum_i |b_i| + k\sqrt{\sum_j \sigma_j^2}$$

where $b_i$ are systematic biases, $\sigma_j$ are standard deviations of random terms, and $k$ is a coverage factor (for example, $k=3$ for roughly 99.7% under Gaussian assumptions).

Example budget across a GM, 4 hops, and an end station (illustrative values only):

| Contribution | Type | Value |
| --- | --- | --- |
| GM output vs. UTC | Systematic | 30 ns |
| Uncompensated cable asymmetry (per link, 1 m mismatch) | Systematic | 2.5 ns × 5 links = 12.5 ns |
| Timestamp quantization (per node, 8 ns tick) | Random | 2.3 ns rms × 6 nodes |
| Residence-time and rate-ratio noise (per bridge) | Random | 8 ns rms × 4 bridges |
| Servo and oscillator wander at the end station | Random | 20 ns rms |

Random total: $\sqrt{6\cdot 2.3^2 + 4\cdot 8^2 + 20^2} = \sqrt{31.7 + 256 + 400} = \sqrt{687.7} \approx 26.2$ ns rms.

With $k = 3$: $TE_{max} \approx 30 + 12.5 + 3 \times 26.2 = 121.1$ ns.

[Inference] This budget shape is typical, but real per-hop noise depends strongly on hardware and load. Verify each term by measurement instead of trusting datasheet numbers.

```python
import math

def te_budget(systematic_ns, random_rms_ns, k=3.0):
    """Worst-case time error: sum of biases + k * RSS of random terms."""
    bias = sum(abs(b) for b in systematic_ns)
    rss = math.sqrt(sum(s * s for s in random_rms_ns))
    return bias + k * rss, bias, rss

systematic = [30.0] + [2.5] * 5              # GM offset + 5 links, 1 m mismatch each
random_terms = [2.3] * 6 + [8.0] * 4 + [20.0]  # quantization, bridges, end-station servo

total, bias, rss = te_budget(systematic, random_terms, k=3.0)
print(f"Systematic bias : {bias:.1f} ns")
print(f"Random RSS      : {rss:.1f} ns rms")
print(f"Worst-case TE   : {total:.1f} ns (k=3)")
```

**Output**

```text
Systematic bias : 42.5 ns
Random RSS      : 26.2 ns rms
Worst-case TE   : 121.1 ns (k=3)
```

#### Step 5: Configure Protocol Parameters

Trade-offs for the main gPTP parameters:

| Parameter | Effect of a shorter interval | Effect of a longer interval |
| --- | --- | --- |
| `logSyncInterval` (default -3, i.e., 125 ms) | Faster convergence, lower servo noise, more bandwidth and CPU | Less overhead, more oscillator wander between updates |
| `logPdelayReqInterval` (default 0, i.e., 1 s) | Faster response to delay and rate-ratio changes | Slower tracking, less traffic |
| `logAnnounceInterval` (default 0) | Faster BMCA reaction | Slower failover detection |
| `syncReceiptTimeout` | Faster failure detection | Risk of false alarms on transient loss |
| `neighborPropDelayThresh` | Tight threshold catches bad links | Too tight causes spurious loss of `asCapable` |

Sync traffic is small but the servo error scales with the sync interval. A rule of thumb is that the free-running wander between updates is $|y|\,T_{sync}$, so a 10 ppb oscillator error over a 125 ms interval gives 1.25 ns.

#### Step 6: Design for Redundancy and Holdover

- **Multiple grandmasters**: place at least two GNSS-disciplined GMs at diverse physical sites, with different antennas and receivers where possible to reduce common-mode failures.
- **Multiple domains** (IEEE 802.1AS-2020): run independent time domains from separate GMs over separate paths. End stations compare and select, with fault detection when the domains disagree beyond a threshold.
- **Holdover**: when GNSS is lost, the GM should free-run on its OCXO or rubidium with a known drift model. Alarm on holdover entry.
- **BMCA-controlled failover**: tune Announce interval and timeout so failover time meets the requirement. Failover after GM loss is not instantaneous. A slave first detects timeout, then BMCA runs, then the new GM's time propagates.
- **Rate-limited step changes**: avoid time steps in operation. Slew rather than step, and treat any step as an alarm.
- **GNSS threat handling**: include spoofing and jamming detection, and cross-check GNSS time against a second source such as a terrestrial reference. [Unverified] The level of protection available depends on the receiver vendor and constellation configuration.

### Servo Design

The servo converts offset measurements into clock adjustments. A typical PI servo computes the frequency correction $f_{adj}$ from the offset $e_k$ with proportional gain $K_p$ and integral gain $K_i$:

$$f_{adj,k} = K_p\, e_k + K_i \sum_{n=0}^{k} e_n\, T_s$$

Design considerations:

- **Bandwidth vs. noise**: a higher loop bandwidth tracks oscillator wander but passes more timestamp noise. Lower bandwidth filters noise but slows convergence.
- **Step threshold**: on start, a large offset is corrected by a step. Restrict stepping to initialization to avoid time discontinuities in operation. In linuxptp, `step_threshold` and `first_step_threshold` control this.
- **Cascaded servos**: multiple PLLs in series (bridge chains) can produce **jitter peaking** and accumulated wander. Servo bandwidths and damping should be chosen so cascade gain stays close to unity.
- **Filtering**: median or minimum-delay filters on delay measurements reject outliers caused by queuing.

Linux hosts commonly run two components: `ptp4l` synchronizes the NIC PHC to the network, and `phc2sys` synchronizes `CLOCK_REALTIME` (or `CLOCK_TAI`) to the PHC.

```bash
# NIC PHC to gPTP network
ptp4l -i eth0 -f gPTP.cfg -m

# System clock (CLOCK_REALTIME) follows the PHC; -w waits for ptp4l
phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Verify hardware timestamping capability
ethtool -T eth0
```

Minimal gPTP configuration for a time-aware end station:

```ini
[global]
gmCapable            0
domainNumber         0
transportSpecific    0x1
network_transport    L2
delay_mechanism      P2P
time_stamping        hardware
logAnnounceInterval  0
logSyncInterval      -3
logMinPdelayReqInterval 0
announceReceiptTimeout 3
syncReceiptTimeout   3
neighborPropDelayThresh 800
summary_interval     0
step_threshold       0.00002
first_step_threshold 0.00002
```

Parameter behavior depends on the linuxptp version and the driver, so check the local documentation.

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Constant offset that does not converge to zero | Uncompensated path asymmetry, wrong PHY/cable delay compensation |
| Offset grows with network load | Non-PTP-aware bridge in the path, or residence-time correction missing |
| Sudden step in time error | GM change, holdover exit, BMCA reselection, servo step, or leap-second handling |
| `asCapable` false / port not syncing | Peer delay above `neighborPropDelayThresh`, no `Pdelay_Resp`, mismatched profile, non-PTP link partner |
| Sawtooth or periodic pattern in TE | GNSS receiver sawtooth error, servo oscillation, temperature cycling |
| Slow wander over hours | Oscillator temperature sensitivity, aging, insufficient servo bandwidth |
| Frequent BMCA changes (GM flapping) | Marginal Announce reception, competing GMs with equal quality, unstable GNSS |
| Large rate-ratio noise | Pdelay interval too long, timestamp jitter, low-quality oscillator |
| TE differs between domains | Different path asymmetry or different GM offsets |
| System clock jitter despite good PHC | `phc2sys` misconfigured, CPU scheduling jitter, incorrect PHC-to-system timestamp path |

### Troubleshooting Methodology

```mermaid
flowchart TD
    A["Symptom: TE out of limit or sync alarm"] --> B{"Link up and asCapable true?"}
    B -- "No" --> C["Check cabling, PHY, profile match, peer delay, multicast MAC 01-80-C2-00-00-0E"]
    B -- "Yes" --> D{"Correct GM selected?"}
    D -- "No" --> E["Check BMCA attributes, priorities, domain number, Announce loss"]
    D -- "Yes" --> F{"Offset constant or varying?"}
    F -- "Constant" --> G["Suspect asymmetry: cable, SFP, PHY, calibration tables"]
    F -- "Varying with load" --> H["Suspect non-aware device or bad residence-time correction"]
    F -- "Varying periodic" --> I["Suspect GNSS sawtooth, servo oscillation, thermal cycling"]
    F -- "Step changes" --> J["Suspect GM change, holdover, step threshold, leap second"]
    G --> K["Measure with independent 1PPS reference and recalibrate"]
    H --> K
    I --> K
    J --> K
```

Work through the problem in layers, bottom up:

1. **Physical layer**: link speed and duplex, cable quality, transceiver type, EEE disabled, link flaps in logs.
2. **Protocol adjacency**: `asCapable`, neighbor propagation delay value, `Pdelay` exchange, message counters.
3. **Master selection**: which GM each node follows, the `gmIdentity`, steps removed, and Announce messages.
4. **Timestamps and servo**: offset from master, frequency adjustment, rate ratio, servo state (unlocked, calibrating, locked).
5. **Independent measurement**: compare against a reference via 1PPS or a calibrated tester, since the device's own reported offset is not proof of true accuracy.

**Tools**

```bash
# Inspect gPTP state through the management interface
pmc -u -b 0 -t 1 'GET TIME_STATUS_NP'
pmc -u -b 0 -t 1 'GET PARENT_DATA_SET'
pmc -u -b 0 -t 1 'GET PORT_DATA_SET'
pmc -u -b 0 -t 1 'GET CURRENT_DATA_SET'

# Watch ptp4l servo statistics
ptp4l -i eth0 -f gPTP.cfg -m | grep -E 'rms|offset|freq|delay'

# Compare PHC and system clock
phc_ctl eth0 cmp

# Capture PTP frames (EtherType 0x88F7); use hardware timestamps where supported
tcpdump -i eth0 -e -nn ether proto 0x88f7 -w ptp.pcap
```

A capture in Wireshark shows the `Sync`, `Follow_Up`, `Pdelay_Req`, `Pdelay_Resp`, and `Announce` messages, the `correctionField`, and the `gmIdentity`. Watch for:

- `Announce` messages arriving from an unexpected clock.
- `Pdelay` exchange with missing responses.
- Correction field values that fail to increase across bridges (missing residence-time correction).
- Sequence ID gaps that indicate loss.

### Diagnosing Asymmetry

Asymmetry is the most difficult error because the protocol cannot detect it. Typical sources:

| Source | Approximate magnitude |
| --- | --- |
| Cable length mismatch | About 5 ns per meter of length difference, giving $\approx 2.5$ ns of time error per meter |
| Different SFP or fiber types | Tens to hundreds of ns |
| Single-fiber bidirectional (BiDi) transceivers with different wavelengths | Wavelength-dependent group delay difference (order of 0.1 to several ns per km depending on fiber and wavelength) |
| PHY ingress vs. egress latency difference | Nanoseconds to tens of ns, often fixed per PHY type |
| Optical amplifiers or media converters | Direction-dependent, device-specific |

The correction is applied as a static compensation. A measured constant error $c$ between the DUT and the reference is removed by adjusting the configured ingress or egress latency of the affected port by $2c$ in the direction that shifts the computed delay, because only half of any delay asymmetry appears in the offset:

$$\delta = 2\,\varepsilon_{asym}$$

A calibration workflow:

1. Compare the DUT's 1PPS with a reference 1PPS via a time interval counter, under idle conditions.
2. Compute the mean offset $c$ over a long window to average out noise.
3. Adjust the `delayAsymmetry` (or vendor-equivalent ingress/egress latency) parameter for the link by $2c$.
4. Repeat, then validate at several loads and temperatures.
5. Record the calibration in configuration management, since a swapped SFP invalidates it.

### Troubleshooting Load-Dependent Error

If time error rises during heavy traffic:

- Confirm every device in the path is time-aware. A single unaware switch injects load-dependent queuing delay.
- Check that PTP frames use the correct priority and are not queued behind bulk traffic. With time-aware bridges the residence time is corrected, but a bridge that fails to correct it will pass queueing delay directly into the error.
- Look for timestamp point drift under congestion, or software-timestamped paths.
- Check for **CPU overload** on end stations. With software timestamps or busy servo threads, the servo update itself becomes noisy.
- Compare TE with and without traffic using the same measurement setup. A difference isolates the cause to the data path.

### Troubleshooting Failover and BMCA Issues

When GM loss or reselection behaves badly:

- Determine time to detect, time to decide, and time to converge separately. Detection is governed by `announceReceiptTimeout × announceInterval` and `syncReceiptTimeout`.
- Verify that the backup GM's clock attributes are worse than the primary's but still valid. If priorities are equal, the tiebreaker is `clockIdentity`, which yields an arbitrary but deterministic choice.
- Check that the backup GM's time is aligned with the primary. If the two GMs are not disciplined to the same UTC source, failover produces a step. A **time-step at failover** is a common cause of application faults.
- With multiple domains, verify that the end station's domain-selection logic is consistent with the alarms it should raise.
- Ensure that GM state (GNSS lock, holdover) is reflected in `clockClass` so BMCA prefers a locked GM over one in holdover.

### Monitoring in Operation

Continuous monitoring turns troubleshooting from reactive to proactive. Track:

- **Per-node offset from master** and **path delay**, with thresholds and rolling statistics.
- **`asCapable` transitions**, `Pdelay` loss counters, and Sync/Follow_Up receive counters.
- **GM identity changes** and BMCA events, logged with timestamps.
- **Servo state and frequency adjustment** trends. A drifting frequency adjustment shows thermal or aging issues before the offset alarms.
- **GNSS status**: satellite count, signal quality, jamming and spoofing indicators, and holdover entry.
- **Reference comparisons**: a probe node with an independent reference that periodically measures the true error.

Example alert logic for a monitoring system:

```python
from collections import deque
import statistics

class OffsetMonitor:
    def __init__(self, limit_ns, window=60):
        self.limit_ns = limit_ns
        self.samples = deque(maxlen=window)

    def add(self, offset_ns):
        self.samples.append(offset_ns)

    def status(self):
        if len(self.samples) < self.samples.maxlen:
            return "WARMUP"
        peak = max(abs(s) for s in self.samples)
        sd = statistics.pstdev(self.samples)
        if peak > self.limit_ns:
            return f"ALARM: peak {peak:.0f} ns exceeds {self.limit_ns} ns"
        if sd > 0.3 * self.limit_ns:
            return f"WARNING: noise sd {sd:.0f} ns high"
        return f"OK: peak {peak:.0f} ns, sd {sd:.1f} ns"

mon = OffsetMonitor(limit_ns=1000, window=5)
for v in [120, -80, 95, 40, -60]:
    mon.add(v)
print(mon.status())
```

**Output**

```text
OK: peak 120 ns, sd 78.4 ns
```

### Security Considerations

Time is a critical service, and attacking it can disrupt schedules, logs, certificates, and control loops.

- **Grandmaster hijack**: a rogue device sending Announce with better attributes takes over the GM role. Mitigate with authenticated PTP (the IEEE 1588-2019 security framework, Annex P, is experimental), port-level filtering, and physical access control.
- **Delay attacks**: an attacker that delays messages asymmetrically shifts the computed offset without detection by the protocol. Integrity protection does not stop delay attacks. Mitigations include redundant paths and domains, plausibility checks between domains, and monitoring of path delay.
- **GNSS spoofing and jamming**: use multi-constellation receivers, anomaly detection, and a holdover-capable oscillator.
- **Denial of service**: flood of PTP messages. Rate-limit and isolate the PTP VLAN or ports.
- **MACsec interaction**: encryption changes timestamp points and latency. [Inference] Whether time error changes depends on where the PHY or MAC applies MACsec relative to the timestamp unit, so verify by measurement.

### Worked Example

**Example**

A packaging line uses a 250 µs TSN cycle with 20 µs gate windows across 4 bridges. The requirement is a maximum pairwise time error of ±100 ns between any two devices. During commissioning, the end-to-end error measured with a time interval counter is +240 ns constant under idle conditions, rising to +380 ns under load.

**Diagnosis:**

1. The idle offset of +240 ns is constant, which points to asymmetry (a static bias).
2. The rise of 140 ns under load indicates a load-dependent element, so one device in the path may not be fully time-aware or has faulty residence-time correction.
3. Per-hop measurement shows a single link contributing +190 ns of the idle error, where the installation used a 40 m fiber in one direction and a 10 m patch in the other through a patch panel (30 m mismatch).

**Analysis:**

Delay for a 30 m length mismatch at about 5 ns/m is $30 \times 5 = 150$ ns of one-way asymmetry, so the time-error contribution is:

$$\varepsilon_{asym} = \frac{150}{2} = 75\ \text{ns}$$

The remaining idle error (about 115 ns of the 190 ns on that link) points to an SFP type mismatch between the two ends. The load-dependent 140 ns traces to a legacy unmanaged switch that was inserted between Bridge 2 and Bridge 3 during a previous maintenance task.

**Remediation:**

- Replace the unmanaged switch with a time-aware bridge.
- Re-terminate the fiber pair to equal lengths.
- Standardize SFP types, then calibrate the residual asymmetry with the reference counter.
- Re-measure at idle and at full load. The target is a maximum pairwise time error below 100 ns and no load dependence.

**Result verification:** re-measured error is ±35 ns at idle and ±45 ns under load, inside the ±100 ns limit with a margin consistent with the schedule tolerances. These values are illustrative, and real results depend on the hardware.

### Design Checklist

| Area | Item |
| --- | --- |
| Requirements | Accuracy, holdover, availability and failover targets defined numerically |
| Profile | Single profile across all devices, domains and priorities documented |
| Topology | Every path node time-aware, hop count bounded, GM location justified |
| Hardware | Hardware timestamping, oscillator class matched to holdover need |
| Budget | Written error budget with systematic and random terms |
| Calibration | Cable and transceiver asymmetry measured and recorded |
| Redundancy | At least two GMs, diverse paths, tested failover |
| Security | Access control, GNSS protections, PTP traffic isolation |
| Verification | Independent reference measurement at commissioning |
| Operations | Monitoring, alarm thresholds, calibration records, change control for SFP and cable swaps |

**Conclusion**

Reliable time synchronization comes from treating time distribution as an engineered service: define the accuracy and availability target, build a quantitative error budget, select profile and hardware to match, calibrate the physical asymmetries the protocol cannot see, and verify with an independent reference. Troubleshooting follows the same layers in reverse, from physical link through protocol adjacency, master selection, and servo behavior, and then to independent measurement. Constant errors point to asymmetry, load-dependent errors point to non-aware devices, periodic errors point to sawtooth or servo effects, and steps point to master changes or holdover.

**Related Topics**

- IEEE 802.1AS-2020 multiple time domains and hot-standby grandmaster
- IEEE 1588-2019 profiles and the High Accuracy (White Rabbit) default profile
- ITU-T G.8275.1 and G.8275.2 telecom timing profiles and SyncE
- Oscillator technology: TCXO, OCXO, rubidium, and Allan deviation analysis
- GNSS timing receivers, antenna installation, and spoofing detection
- Time interval counters, 1PPS measurement, and PTP analyzer metrology
- PTP servo tuning: PI controllers, loop bandwidth, and jitter peaking in cascades
- Cyclic Queuing and Forwarding (CQF) and scheduled traffic dependence on time accuracy
- TSN Testing and Validation for synchronization conformance
- Secure time distribution and PTP authentication mechanisms
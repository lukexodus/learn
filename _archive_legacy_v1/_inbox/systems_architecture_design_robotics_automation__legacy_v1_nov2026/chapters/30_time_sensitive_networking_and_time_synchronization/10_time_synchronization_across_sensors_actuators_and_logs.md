## Time Synchronization Across Sensors, Actuators and Logs


### Scope and Problem Statement

A robotic or automated system is a set of independent clocks: each sensor, each compute node, each drive, and each logging process has its own oscillator and its own idea of "now". Perception, estimation, control, and post-incident analysis are only correct if every measurement, command, and log record can be placed on one shared timeline with a known uncertainty.

Three distinct problems share this one requirement:

- **Sensors.** Each measurement must be stamped with the instant the physical event occurred (photon integration, laser return, inertial sample), not the instant a driver received it.
- **Actuators.** Commands must take effect at a known instant, and feedback must be stamped at the instant it was sampled.
- **Logs.** Records from many nodes must be mergeable into a causally and temporally consistent history, including information about when the clocks themselves misbehaved.

**Key Points**

- Synchronizing clocks is necessary but not sufficient. The timestamp semantics (what instant the stamp refers to) and the end-to-end uncertainty must also be defined.
- The achievable system-level accuracy is set by the weakest stage in the chain, not by the accuracy of the network time protocol.
- Behavior, accuracy figures, and defaults in this reference vary by hardware, driver, kernel, and middleware version. Verify on the target platform.

### Foundational Refreshers

**IEEE 1588 PTP and IEEE 802.1AS (gPTP).** PTP distributes time from a grandmaster to followers using timestamped message exchanges that yield clock offset and path delay. gPTP is the Time Sensitive Networking (TSN) profile: layer 2 transport, per-link peer delay measurement, and bridges that add their residence time to forwarded time information.

**PTP Hardware Clock (PHC).** A free-running counter inside a network interface, exposed on Linux as `/dev/ptpN`. Hardware timestamping latches the PHC when a frame's start-of-frame delimiter crosses the MAC or PHY, so software scheduling noise is excluded from the timestamp.

**Clock disciplining.** A control loop (typically proportional-integral) that measures the offset of a local clock against a reference and adjusts its frequency so that the offset converges to zero. Large initial errors are stepped. Later corrections are slewed so that time stays monotonic.

**TAI and UTC.** International Atomic Time (TAI) is a continuous scale. UTC differs from TAI by an integer number of leap seconds (37 s since the end of 2016; confirm against current IERS bulletins). PTP time is TAI-based, so control and logging code should use TAI internally and convert to UTC only at the edges.

### Time Domains and Clock Sources

| Clock | Properties | Appropriate use |
| --- | --- | --- |
| `CLOCK_MONOTONIC` | Never steps. Frequency-slewed by disciplining daemons. Epoch is arbitrary (boot) | Measuring intervals within one node |
| `CLOCK_MONOTONIC_RAW` | Not slewed. Reflects the raw oscillator | Oscillator characterization, drift estimation |
| `CLOCK_REALTIME` | UTC. Can step. Has leap-second discontinuities | Human-facing timestamps, file metadata |
| `CLOCK_TAI` | Like realtime but without leap-second steps (needs the kernel TAI offset set by a daemon) | Control scheduling, cross-node event times |
| NIC PHC | Hardware counter. Under PTP defaults it follows the TAI-based PTP timescale | Source of hardware timestamps, trigger outputs |
| Sensor-local clock | Arbitrary epoch, free-running unless the sensor supports PTP or PPS | Must be mapped to the shared base |

A reliable design names one **system time base** (normally TAI, as realized by the PHC and propagated to `CLOCK_TAI`) and defines an explicit conversion from every other clock into it.

### Anatomy of a Timestamp

A single physical event passes through a chain of stages before software sees it. Each stage adds delay and jitter:

$$t_{stamp} = t_{event} + \delta_{sensor} + \delta_{link} + \delta_{driver} + \delta_{queue}$$

where $\delta_{sensor}$ is on-device processing and readout, $\delta_{link}$ is transmission time, $\delta_{driver}$ is interrupt and driver latency, and $\delta_{queue}$ is scheduler and middleware queuing. A host receive stamp therefore estimates $t_{event}$ poorly. The goal of synchronization is to replace it with a stamp that refers to $t_{event}$ directly.

**Timestamp semantics must be defined per sensor.**

| Sensor | Which instant | Notes |
| --- | --- | --- |
| Global-shutter camera | Mid-exposure (preferred) or start of exposure | Convention must be consistent. Mid-exposure is $t_0 + t_{exp}/2$ |
| Rolling-shutter camera | Per-row time $t_r = t_0 + r\,t_{line}$ | A single frame stamp hides a spread of $H\,t_{line}$ across the image |
| Spinning LiDAR | Per-point or per-packet time within a sweep | Frame stamp is usually start or end of sweep |
| IMU | Sample instant of the internal ADC cycle | Internal filters add group delay that should be calibrated |
| Wheel encoder / drive feedback | Sampling instant of the position counter | Not the instant the fieldbus frame arrived |
| GNSS receiver | Time of validity of the solution (often aligned to the PPS edge) | NMEA message arrives after the PPS edge it describes |

**Key Points**

- ROS-style `header.stamp` fields should mean acquisition time of the measurement, not publication time.
- Keep the receive time as a separate diagnostic value. The difference between acquisition and receive times is a free health indicator.

### Error Budgeting

Independent random error sources combine as a root sum of squares, while constant biases add linearly:

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^2}, \qquad E_{max} \approx \Big|\sum_j b_j\Big| + k\,\sigma_{total}$$

**Worked example (illustrative magnitudes).** A camera stamp is built from three terms: grandmaster-to-PHC error of $\sigma_1 = 0.1\ \mu s$, PHC-to-sensor stamping error of $\sigma_2 = 1\ \mu s$, and exposure-midpoint uncertainty of $\sigma_3 = 20\ \mu s$:

$$\sigma_{total} = \sqrt{0.1^2 + 1^2 + 20^2}\ \mu s \approx 20.02\ \mu s$$

Improving the network from 100 ns to 10 ns changes nothing. The exposure uncertainty dominates.

**Translating time error to physical error.**

- Translation: a platform at $v = 2\ \text{m/s}$ with a tolerated position discrepancy of 0.5 cm requires $\Delta t \le 0.005 / 2 = 2.5\ \text{ms}$.
- Image-plane error from rotation: $\Delta u \approx f_{px}\,\omega\,\Delta t$. With $f_{px} = 800\ \text{px}$, $\omega = 1\ \text{rad/s}$, $\Delta t = 1\ \text{ms}$, the error is 0.8 px.
- Control delay: a pure delay $\tau$ costs phase margin $\phi = \omega_c \tau$ (radians) at the crossover frequency. For $\omega_c = 2\pi \cdot 50\ \text{rad/s}$ and $\tau = 1\ \text{ms}$, $\phi \approx 0.314\ \text{rad} \approx 18^\circ$.

**Typical contributions (illustrative, hardware-dependent).**

| Stage | Magnitude | Mitigation |
| --- | --- | --- |
| Grandmaster to node PHC (hardware stamping, gPTP) | tens to hundreds of ns | Hardware timestamping, calibration, symmetric media |
| PHC to system clock (software cross-timestamp) | about 1 to 10 µs | Hardware cross-timestamping, tight read windows |
| Sensor internal stamping | about 1 µs to several ms | Sensors with native PTP, hardware trigger |
| Exposure midpoint, readout, filter group delay | about 10 µs to ms | Characterize and calibrate per sensor |
| Software receive stamp substituted for event time | about 100 µs to tens of ms | Avoid it, or estimate offset (see below) |

### Sensor Synchronization Strategies

**1. Native PTP or gPTP sensors.** The sensor runs a PTP follower and stamps data against the shared time base. This is the cleanest option when the sensor and network support the same profile (domain, transport, delay mechanism). Verify the sensor's profile and its timescale (TAI or UTC) before integration.

**2. PPS plus time-of-day.** A pulse-per-second edge marks a second boundary precisely, and a serial message (such as NMEA) names which second it was. The sensor aligns its internal clock to the edge. Common failure modes are a lost PPS, a message that arrives after the edge it describes (handle this with explicit pairing logic), and cable-delay differences between nodes.

**3. Hardware trigger.** A disciplined clock output (for example a PHC periodic output, or a PLC output tied to a synchronized cycle) fires a trigger line, and the sensor exposes or samples at the trigger. The stamp is then derived from the trigger time plus a calibrated fixed delay. This removes variable latency and enables exact-stamp matching across sensors triggered together.

**4. Software offset estimation.** For sensors with a free-running clock and no sync input, estimate the mapping from device time to host time statistically (next section). Accuracy is limited by delay asymmetry and burstiness.

**5. Offline temporal calibration.** Estimate a fixed time offset between two sensors from motion data (for example camera versus IMU) and apply it as a configured correction.

| Strategy | Accuracy (typical, illustrative) | Requirement | Main risk |
| --- | --- | --- | --- |
| Native PTP/gPTP | sub-µs to µs | Compatible sensor, TSN or PTP network | Profile mismatch, grandmaster change |
| PPS plus time-of-day | µs-scale | Wiring, serial link | Lost PPS, second ambiguity |
| Hardware trigger | µs-scale | Trigger line, calibrated trigger-to-exposure delay | Unknown fixed delay |
| Software offset estimation | 100 µs to ms | None | Asymmetric or bursty latency |
| Offline temporal calibration | sub-ms, signal-dependent | Sufficient motion excitation | Slow drift after calibration |

```mermaid
sequenceDiagram
    participant PHC as Disciplined PHC
    participant TRG as Trigger output
    participant CAM as Camera
    participant DRV as Driver
    participant FUS as Fusion node
    PHC->>TRG: PEROUT edge at t_k on shared time base
    TRG->>CAM: trigger pulse
    Note over CAM: exposure starts at t_k plus fixed trigger delay
    CAM->>DRV: image data
    Note over DRV: stamp = t_k + delay_cal + exposure_half
    DRV->>FUS: image with acquisition stamp
    Note over FUS: receive time kept only as diagnostic
```

### Estimating a Device-to-Host Clock Mapping

For a sensor with a free-running clock, model the host arrival time of a message with device stamp $t_d$ as

$$t_h = (1+\epsilon)\,t_d + \beta + \eta$$

where $\epsilon$ is the relative frequency offset, $\beta$ is the clock offset, and $\eta \ge 0$ is a one-sided, positive latency (transmission, driver, queuing). Because $\eta$ is never negative, the points nearest the true line are the lowest-delay arrivals. A least-squares fit over all points is biased by queuing delay. Estimators should therefore track the **lower envelope** of $t_h - t_d$ (for example by a minimum filter over bins, a lower convex hull, or a linear program that forces the fitted line below all points).

The estimate has an unobservable residual: the minimum latency $\eta_{min}$ is absorbed into $\beta$. It must be measured once with an external reference (for example a hardware-triggered flash or a GPIO loopback) and subtracted.

**Example: lower-envelope estimator in Python**

```python
import numpy as np

def estimate_clock_map(t_dev, t_host, n_bins=20):
    """
    Fit t_host ~ (1+eps)*t_dev + beta from the lower envelope of the data.
    t_dev:  device timestamps in seconds
    t_host: host arrival timestamps in seconds
    Returns (eps, beta). beta still includes the minimum latency.
    """
    t_dev = np.asarray(t_dev, float)
    t_host = np.asarray(t_host, float)
    d = t_host - t_dev                       # beta + eps*t_dev + latency
    edges = np.linspace(t_dev.min(), t_dev.max(), n_bins + 1)
    idx = np.clip(np.digitize(t_dev, edges) - 1, 0, n_bins - 1)

    xs, ys = [], []
    for b in range(n_bins):
        m = idx == b
        if m.any():
            k = np.argmin(d[m])              # least-delayed sample in the bin
            xs.append(t_dev[m][k])
            ys.append(d[m][k])
    eps, beta = np.polyfit(xs, ys, 1)
    return eps, beta

def device_to_host(t_dev, eps, beta, eta_min=0.0):
    """Map a device stamp to the shared base, removing calibrated min latency."""
    return t_dev + eps * t_dev + beta - eta_min
```

**Expected behavior:** with bursty traffic the min-per-bin points track the true line. Accuracy is bounded by the best-case latency variation (jitter of the least-delayed packets), not by the average latency. For production use, a recursive estimator (a Kalman filter with state $[\beta, \epsilon]$ and an asymmetric, outlier-robust measurement model) is more appropriate [Inference: choice depends on traffic pattern and required update rate].

### Offline Temporal Calibration

When two sensors observe the same physical motion, a fixed time offset can be found by cross-correlating signals derived from each (for example the magnitude of the gyroscope angular rate versus the magnitude of the angular rate estimated from camera pose). The offset is

$$\hat\tau = \arg\max_{\tau}\ \sum_k \tilde x_A(t_k)\,\tilde x_B(t_k + \tau)$$

where $\tilde x$ denotes the zero-mean signal. With $x_B(t+\tau) \approx x_A(t)$, an event at time $t$ in clock A appears at $t+\tau$ in clock B, so $t_A = t_B - \tau$.

**Example: normalized cross-correlation with sub-sample refinement**

```python
import numpy as np

def estimate_time_offset(t_a, x_a, t_b, x_b, max_lag=0.1, rate=1000.0):
    """
    Returns tau such that x_b(t + tau) ~ x_a(t), i.e. t_A = t_B - tau.
    t_*: timestamps (s), x_*: scalar signals (e.g. angular-rate norm).
    """
    t0 = max(t_a[0], t_b[0]) + max_lag
    t1 = min(t_a[-1], t_b[-1]) - max_lag
    grid = np.arange(t0, t1, 1.0 / rate)
    ya = np.interp(grid, t_a, x_a)
    ya -= ya.mean()

    n = int(max_lag * rate)
    lags = np.arange(-n, n + 1)
    scores = np.empty(len(lags))
    for i, l in enumerate(lags):
        yb = np.interp(grid + l / rate, t_b, x_b)
        yb -= yb.mean()
        scores[i] = np.dot(ya, yb) / (np.linalg.norm(ya) * np.linalg.norm(yb) + 1e-12)

    k = int(np.argmax(scores))
    if 0 < k < len(scores) - 1:              # parabolic peak interpolation
        a, b, c = scores[k - 1], scores[k], scores[k + 1]
        k_f = k + 0.5 * (a - c) / (a - 2 * b + c)
    else:
        k_f = float(k)
    return (k_f - n) / rate
```

**Key Points**

- The excitation must contain rich, non-periodic angular motion. Periodic motion produces multiple correlation peaks.
- The result is valid only as long as the two clocks do not drift relative to each other. Re-estimate periodically, or prefer a synchronized design.
- Gyroscope filter group delay and camera exposure convention both enter the estimate. Offsets are only comparable if those conventions are fixed.

### Using Timestamps Correctly in Fusion

**Interpolate to the query time.** Do not pair measurements by nearest stamp when a pose or state can be interpolated. For rotation, use spherical linear interpolation (slerp). For a rigid transform between poses $T_a$ at $t_a$ and $T_b$ at $t_b$, the interpolated pose is

$$T(t) = T_a \exp\!\Big(\tfrac{t - t_a}{t_b - t_a}\,\log(T_a^{-1}T_b)\Big)$$

**Motion compensation (LiDAR deskew).** Each point is transformed into a common reference time using the pose at that point's own time. A point sampled at range $r$ during rotation $\omega$ without deskew has an error of $\omega\, r\, \Delta t$ relative to its true position, where $\Delta t$ is the time since the reference instant.

**Rolling shutter.** Assign row times $t_r = t_0 + r\,t_{line}$ and either deskew by pose interpolation or model the readout in the estimator.

**Out-of-sequence measurements.** Network and processing latency means a measurement stamped $t_m$ can arrive after the filter state has advanced past $t_m$. Keep a state and covariance history buffer, insert the measurement at its stamped time, and replay forward (or use an equivalent smoothing formulation). Applying the measurement at the current state instead injects a time-offset error equal to the latency.

**ROS 2 message synchronization.**

- Exact-time synchronization matches only identical stamps. It works when sensors are hardware-triggered and stamped from the trigger time.
- Approximate-time synchronization matches within a tolerance ("slop"). Its tolerance should be derived from the error budget (see above), not set arbitrarily large to make callbacks fire. A large slop silently hides a synchronization fault.
- Simulation time (`use_sim_time`) changes the time source for ROS clocks. Production nodes should consume the disciplined system clock, and log the time source in use.

### Actuators and Control

**Time-triggered control cycles.** Anchor the control cycle to the shared base: cycle start times are $t_k = t_0 + kT$ in TAI. All nodes in a coordinated motion system then sample, compute, and actuate in the same phase.

**Example: absolute-time periodic loop on the shared time base**

```c
#include <time.h>
#include <stdint.h>
#include <stdio.h>

#define NSEC 1000000000LL

static inline void add_ns(struct timespec *t, int64_t ns) {
    int64_t v = (int64_t)t->tv_nsec + ns;
    t->tv_sec += v / NSEC;
    t->tv_nsec = v % NSEC;
}

int main(void) {
    const int64_t period_ns = 1000000;               /* 1 ms cycle */
    struct timespec next;
    clock_gettime(CLOCK_TAI, &next);

    /* Align the first cycle to a multiple of the period on the shared base. */
    int64_t now = (int64_t)next.tv_sec * NSEC + next.tv_nsec;
    int64_t aligned = ((now / period_ns) + 2) * period_ns;
    next.tv_sec  = aligned / NSEC;
    next.tv_nsec = aligned % NSEC;

    for (;;) {
        clock_nanosleep(CLOCK_TAI, TIMER_ABSTIME, &next, NULL);

        struct timespec woke;
        clock_gettime(CLOCK_TAI, &woke);
        int64_t jitter_ns = ((int64_t)woke.tv_sec - next.tv_sec) * NSEC
                          + (woke.tv_nsec - next.tv_nsec);

        /* 1) latch inputs  2) run control law  3) write outputs with apply-at time
           4) record jitter_ns and the stamp used for this cycle */
        (void)jitter_ns;

        add_ns(&next, period_ns);                    /* absolute schedule: no drift */
    }
}
```

*Illustrative only. Production control loops need a real-time kernel configuration, real-time scheduling policy, memory locking, and CPU isolation. Wake-up jitter depends on kernel and hardware.*

**Scheduled output.**

- On Ethernet-based fieldbuses, use time-aware shaping (IEEE 802.1Qbv) with scheduled transmission (`SO_TXTIME` with an `etf` or `taprio` qdisc, with NIC offload where supported) so that frames depart at a specified TAI time.
- On EtherCAT, distributed clocks (DC) latch outputs at a synchronized SYNC0 event. When combined with PTP, the DC reference is itself aligned to the shared base.
- For drives that accept timestamped setpoints, send an **apply-at** time rather than relying on arrival time. A command stamped with its intended effect time can be applied or rejected if it arrives late.

**Latency compensation.** If actuation has a known latency $\tau_a$ and sensing has a known latency $\tau_s$, the controller should act on a state predicted to time $t + \tau_a$ using stamped measurements: $\hat x(t+\tau_a)$ computed from the state at the measurement's event time forward through the model. Unmodeled delay appears as lost phase margin (see the error budgeting examples above).

**Measuring the actuation latency.** Never assume it. Use a hardware loopback: drive a GPIO or analog output at a stamped command time, capture it on an input timestamped by the PHC (an external timestamp input), and compute

$$\tau_a = t_{observed} - t_{command\_apply}$$

Repeat across load conditions and report the distribution (median, 99th percentile, maximum), not only the mean.

**Feedback stamping.** Encoder or drive feedback must be stamped at its sampling instant. If the drive only reports "cycle number", convert that to time using the known cycle schedule of the shared base.

### Logs

**What a log record needs for time.**

| Field | Purpose |
| --- | --- |
| Event time in the shared base (TAI, nanoseconds) | Cross-node merging |
| Monotonic time on the node | Local interval measurement, immune to steps |
| Write time (when the record was emitted) | Quantifies logging latency, separates event from record time |
| Sync state and estimated error | Lets analysis decide whether ordering is trustworthy |
| Node and source identifiers | Disambiguate clocks |

**Time-quality metadata.** On Linux, `adjtimex` returns the system clock's estimated error fields and a TAI offset. Whether those fields reflect the true error depends on the daemon that disciplines the clock (some daemons maintain them and some do not), so confirm on the target system. A more robust source is the PTP daemon's own status (offset from master, grandmaster identity, servo state), published to a shared location that loggers read.

```c
#include <sys/timex.h>

struct timex tx = {0};                 /* modes = 0 means read-only */
int state = adjtimex(&tx);
long maxerr_us = tx.maxerror;          /* upper bound maintained by the daemon, if any */
long esterr_us = tx.esterror;
int  tai_off_s = tx.tai;               /* TAI minus UTC as set by the daemon */
int  unsynced  = (state == TIME_ERROR) || (tx.status & STA_UNSYNC);
```

**Clock events are log records too.** Record clock steps, servo state transitions (unlocked, locked), grandmaster changes, holdover entry, PPS loss, and leap-second announcements. Without them, a discontinuity in a trace cannot be distinguished from a real physical event.

**Example: structured record writer in Python**

```python
import json, time

def log_event(fp, node, src, kind, quality, t_event_tai_ns=None, **payload):
    """
    quality: dict with keys 'state' (str) and 'err_ns' (int) published by the
             node's time-monitor process.
    """
    now_tai = time.clock_gettime_ns(time.CLOCK_TAI)
    rec = {
        "node": node,
        "src": src,
        "kind": kind,
        "t_tai_ns": t_event_tai_ns if t_event_tai_ns is not None else now_tai,
        "t_log_tai_ns": now_tai,
        "t_mono_ns": time.clock_gettime_ns(time.CLOCK_MONOTONIC),
        "sync": quality["state"],
        "err_ns": quality["err_ns"],
        **payload,
    }
    fp.write(json.dumps(rec, separators=(",", ":")) + "\n")
```

**Merging logs from many nodes.** Each node's log is already sorted by event time. Merge with a k-way merge and treat records whose uncertainty intervals overlap as unordered:

```python
import heapq, json

def merged(paths):
    streams = [(json.loads(line) for line in open(p)) for p in paths]
    return heapq.merge(*streams, key=lambda r: r["t_tai_ns"])

def definitely_before(a, b):
    """True only if A precedes B even in the worst case of both clock errors."""
    return a["t_tai_ns"] + a["err_ns"] < b["t_tai_ns"] - b["err_ns"]
```

**Bounded-uncertainty ordering.** Treat each timestamp as an interval $[t - \varepsilon,\ t + \varepsilon]$. Event $A$ is known to precede event $B$ only if $t_A + \varepsilon_A < t_B - \varepsilon_B$. Intervals that overlap are concurrent for analysis purposes. Where causal order matters (command issued versus effect observed), augment time with explicit causal identifiers (sequence numbers, message IDs, Lamport-style counters) so that causality survives clock error.

**Bag and log formats.** Message recorders typically store both a receive or log time and the message's own header stamp, and these are different quantities. Analysis should select the stamp that matches the question: header stamp for "when did the physical event occur", receive time for "when did the system see it".

```mermaid
flowchart LR
    EVT["Event at source"] --> STAMP["Stamp: TAI event time, monotonic time, quality"]
    CLK["Clock events: step, holdover, grandmaster change"] --> BUF
    STAMP --> BUF["Per-node log buffer"]
    BUF --> STORE["Central log store"]
    STORE --> MERGE["Merge by TAI with uncertainty intervals"]
    MERGE --> ANALYSIS["Replay, fusion debugging, incident analysis"]
```

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="sans-serif" font-size="12">
<title>Shared Time Base Across Sensors, Actuators and Logs (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Shared Time Base Across Sensors, Actuators and Logs (svg_diagram)</text>
<rect x="60" y="50" width="180" height="44" rx="6" fill="#d8ecfa" stroke="#1d5a8a" />
<text x="150" y="76" text-anchor="middle" fill="#222222">GNSS receiver</text>
<line x1="240" y1="72" x2="310" y2="72" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="275" y="64" text-anchor="middle" font-size="10" fill="#222222">PPS + time</text>
<rect x="310" y="50" width="180" height="44" rx="6" fill="#e4dcf5" stroke="#4a2e8a" />
<text x="400" y="70" text-anchor="middle" fill="#222222">Grandmaster</text>
<text x="400" y="85" text-anchor="middle" font-size="10" fill="#222222">PHC + holdover oscillator</text>
<line x1="400" y1="94" x2="400" y2="140" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="250" y="140" width="300" height="44" rx="6" fill="#fdf6d4" stroke="#8a7a1d" />
<text x="400" y="160" text-anchor="middle" fill="#222222">Time-aware TSN bridges (gPTP)</text>
<text x="400" y="175" text-anchor="middle" font-size="10" fill="#222222">residence-time correction, peer delay</text>
<line x1="300" y1="184" x2="145" y2="240" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="400" y1="184" x2="400" y2="240" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="500" y1="184" x2="655" y2="240" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="30" y="240" width="230" height="90" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="145" y="262" text-anchor="middle" font-weight="bold" fill="#222222">Sensor node</text>
<text x="145" y="282" text-anchor="middle" font-size="11" fill="#222222">PHC disciplined by gPTP</text>
<text x="145" y="298" text-anchor="middle" font-size="11" fill="#222222">trigger out, event-time stamping</text>
<text x="145" y="314" text-anchor="middle" font-size="11" fill="#222222">camera / LiDAR / IMU</text>
<rect x="285" y="240" width="230" height="90" rx="6" fill="#fde9d4" stroke="#8a5a1d" />
<text x="400" y="262" text-anchor="middle" font-weight="bold" fill="#222222">Compute node</text>
<text x="400" y="282" text-anchor="middle" font-size="11" fill="#222222">PHC to CLOCK_TAI (phc2sys)</text>
<text x="400" y="298" text-anchor="middle" font-size="11" fill="#222222">fusion with state history</text>
<text x="400" y="314" text-anchor="middle" font-size="11" fill="#222222">time-quality monitor</text>
<rect x="540" y="240" width="230" height="90" rx="6" fill="#fde2e2" stroke="#7a2e2e" />
<text x="655" y="262" text-anchor="middle" font-weight="bold" fill="#222222">Actuator node</text>
<text x="655" y="282" text-anchor="middle" font-size="11" fill="#222222">time-triggered cycle on TAI</text>
<text x="655" y="298" text-anchor="middle" font-size="11" fill="#222222">apply-at command handling</text>
<text x="655" y="314" text-anchor="middle" font-size="11" fill="#222222">feedback stamped at sampling</text>
<line x1="145" y1="330" x2="310" y2="370" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="400" y1="330" x2="400" y2="370" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="655" y1="330" x2="490" y2="370" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="285" y="370" width="230" height="50" rx="6" fill="#e3f1fb" stroke="#1d5a8a" />
<text x="400" y="392" text-anchor="middle" fill="#222222">Time-stamped logs</text>
<text x="400" y="408" text-anchor="middle" font-size="10" fill="#222222">TAI + monotonic + sync state + error bound</text>
</svg>

**Design principles embodied in the architecture.**

- One reference chain (GNSS, grandmaster, bridges, nodes) with holdover at the grandmaster.
- Every node disciplines its PHC first and derives the system clock from the PHC. The reverse direction is used only on a grandmaster.
- Timestamps are generated as close to the physical event as possible and carry quality metadata through to the logs.
- A per-node time-quality monitor publishes sync state and error bound, which both applications and loggers consume.

### Validation

Software-reported offsets show what a servo believes, not the true alignment. Validate with independent evidence:

- **PPS comparison.** Output a periodic pulse from the PHCs (or trigger outputs) of two nodes and compare edges on an oscilloscope or time interval counter. This reveals calibration and asymmetry errors that no software counter can see.
- **Flash or LED test.** Drive an LED or laser from a synchronized trigger and verify that cameras and LiDARs of different nodes record it at the expected stamp.
- **Actuation loopback.** Capture command-apply and output-observed edges with a hardware-timestamped input (see the actuator section).
- **Statistics.** Report maximum absolute time error, mean (constant error, often calibratable), and variation (dynamic error). Use Allan deviation or time deviation to check that servo bandwidth matches oscillator stability.
- **Fault injection.** Disconnect the grandmaster, unplug the PPS, step a clock, and load the network. Confirm that sync-state flags, alarms, and application degradation behave as designed.
- **Residual analysis.** After offline temporal calibration, check that residual correlation versus lag is sharply peaked at zero.

### Failure Modes and Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Receive-time stamps used as event times | Latency and jitter appear as fusion error | Stamp at source, or estimate and subtract device offset |
| Two controllers on one clock (for example `phc2sys` and an NTP daemon) | Oscillating or fighting corrections | Single owner per clock |
| Leap-second step in UTC-based logs | Duplicate or missing second, broken ordering | TAI internally, UTC at the edges |
| Stepping `CLOCK_REALTIME` while control runs | Timeouts and schedules misbehave | Step only at startup, slew afterwards, use monotonic or TAI for control |
| Very large approximate-time slop | Mismatched pairs hidden | Derive tolerance from the error budget |
| Unknown or copied calibration constants | Constant bias | Measure trigger delay, group delay, and latencies per unit |
| Sensor timescale mismatch (TAI versus UTC) | Constant offset equal to the leap-second count | Verify the sensor's timescale at integration |
| Free-running sensor drift | Slowly growing offset | Continuous offset estimation or native sync |
| Silent holdover | Gradual error growth without alarm | Publish and log sync state and error bound |
| Logging write time used as event time | Ordering errors under load | Record both, analyze with event time |
| Virtual machines without PHC access | Lower accuracy | PHC passthrough or a paravirtual clock, with accuracy re-validated |

**Holdover arithmetic.** With residual frequency error $\epsilon_0$, time error after holdover duration $t$ is approximately $\epsilon_0\,t$. To stay within 10 µs over 60 s, the residual frequency error must be below $10\ \mu s / 60\ s \approx 167\ \text{ppb}$ (ignoring drift).

### Design Checklist

1. Define the system time base (TAI) and the conversion for every other clock in the system.
2. Define timestamp semantics per sensor (mid-exposure, per-point, sampling instant) and document them.
3. Derive the allowed time error from physical tolerances (position, image-plane, phase margin).
4. Prefer native PTP or gPTP sensors or hardware triggers. Fall back to offset estimation only where unavoidable.
5. Discipline the PHC first, derive the system clock from it, and ensure one controller per clock.
6. Use apply-at times and absolute-time scheduling for actuators, and measure actuation latency with a hardware loopback.
7. Handle out-of-sequence measurements with a state history, and use interpolation instead of nearest-stamp matching.
8. Log event time, monotonic time, write time, sync state, and error bound, plus all clock events.
9. Merge logs with uncertainty-aware ordering and use causal identifiers where order matters.
10. Validate against an independent hardware reference and test fault behavior.

**Conclusion**

Time synchronization across sensors, actuators, and logs is an end-to-end property of a chain: reference, network distribution, hardware clock, system clock, sensor or actuator stamping, middleware, and storage. Network-level synchronization provides a shared clock, but correct system behavior also depends on defining what each timestamp means, bounding its uncertainty, applying it correctly in estimation and control, and preserving it with quality metadata in logs. Designs that stamp at the source, schedule actuation in absolute shared time, expose time quality to every consumer, and validate against independent hardware measurements remain analyzable and safe when clocks degrade.

**Related Topics**

- IEEE 802.1AS-2020 multi-domain time distribution and redundant grandmasters
- IEEE 802.1Qbv time-aware shaping and Linux `taprio` and `etf` qdiscs
- PTP hardware clock cross-timestamping and PCIe Precision Time Measurement
- EtherCAT distributed clocks versus PTP-based synchronization
- Continuous-time and spline-based sensor fusion with temporal self-calibration
- Rolling-shutter and LiDAR motion compensation
- Delayed-measurement and out-of-sequence-measurement filtering
- ROS 2 clocks, message filters, and bag formats
- Allan deviation, TDEV, and MTIE analysis for time-quality budgeting
- Bounded-uncertainty clocks and causal ordering in distributed logging
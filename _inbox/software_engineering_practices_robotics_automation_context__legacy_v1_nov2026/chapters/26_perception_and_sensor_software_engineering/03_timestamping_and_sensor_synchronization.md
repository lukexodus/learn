## Timestamping and Sensor Synchronization


### Scope and Purpose

**Timestamping** is the act of attaching a time value to a measurement, and **sensor synchronization** is the set of techniques that make the time values from different sensors, processors, and actuators comparable. In robotics and automation, perception, state estimation, and control all assume that each measurement is tied to the physical instant it describes. When that assumption is wrong, the result is not noise that averages out but a systematic error: a map that smears, a fused pose that lags, or a force controller that oscillates.

This reference covers:

1. Why time errors become state errors, and how to budget for them.
2. Clock fundamentals: oscillators, offset, drift, jitter, and clock domains.
3. Timestamp semantics for each sensor type.
4. Timestamp sources and the latency chain from physical event to application.
5. Synchronization mechanisms: hardware triggering, PPS, NTP/chrony, PTP, and bus-level time.
6. Software estimation of clock offset and skew.
7. Temporal calibration between sensors.
8. Time-aware data handling: buffering, interpolation, and message matching.
9. Linux and ROS 2 practicalities.
10. Monitoring, testing, and failure modes.

> Accuracy figures for synchronization protocols and hardware depend heavily on the NIC, switch, oscillator quality, and load. Treat numeric values as representative, and confirm them by measurement on the target system.

---

### Why Time Matters: Error Budgeting

A timestamp error $\delta t$ converts to a state error proportional to how fast the quantity is changing.

For translation at speed $v$:

$$\delta x \approx v\,\delta t$$

For rotation at angular rate $\omega$:

$$\delta\theta \approx \omega\,\delta t$$

For a point at range $r$ observed by a rotating sensor, the lateral error caused by an angular timing error is approximately $r\,\omega\,\delta t$.

**Worked examples**

| Situation | Parameters | Resulting error |
| --- | --- | --- |
| Mobile robot, camera stamp off by 20 ms | $v = 2\ \text{m/s}$ | $\delta x \approx 4\ \text{cm}$ |
| Handheld or legged platform, IMU-camera offset of 5 ms | $\omega = 2\ \text{rad/s}$ | $\delta\theta \approx 0.01\ \text{rad} \approx 0.57^\circ$ |
| Feature at 10 m with that rotation error | $r = 10\ \text{m}$ | lateral error of about 10 cm |
| Spinning LiDAR with no motion compensation, 100 ms sweep | $v = 5\ \text{m/s}$ | up to 50 cm of distortion across the scan |
| Force control loop with 5 ms of extra sensor latency at 1 kHz | 5 samples of delay | reduced phase margin, risk of instability |

A practical method is to define the **maximum tolerable state error** $\epsilon$ for the application, then derive the **timing requirement**:

$$\delta t_{\max} = \frac{\epsilon}{\max(v,\ r\,\omega)}$$

Example: for a requirement of $\epsilon = 1\ \text{cm}$ at $v = 2\ \text{m/s}$, $\delta t_{\max} = 5\ \text{ms}$. That requirement then drives the choice of synchronization mechanism (a software stamp may be enough, or hardware triggering may be required).

---

### Clock Fundamentals

#### Oscillator Model

Every clock is a counter driven by a physical oscillator. A practical model of a device clock relative to an ideal reference time $t$ is:

$$c(t) = c_0 + (1 + \epsilon)\,t + \tfrac{1}{2} D\,t^2 + \eta(t)$$

where:

- $c_0$ is the **offset** (initial difference from reference),
- $\epsilon$ is the **skew** or frequency error (often expressed in parts per million, ppm),
- $D$ is the **drift rate** of the skew (aging and temperature effects),
- $\eta(t)$ is **jitter** and wander noise.

A skew of 20 ppm accumulates $20\times10^{-6}\times 3600\ \text{s} = 72\ \text{ms}$ per hour, so even modest crystals lose synchronization within minutes unless corrected.

| Oscillator class | Typical frequency stability (representative) |
| --- | --- |
| Consumer crystal (XO) | tens of ppm |
| Temperature-compensated (TCXO) | around 0.5 to 2.5 ppm |
| Oven-controlled (OCXO) | around 0.001 to 0.1 ppm |
| GNSS-disciplined oscillator | long-term accuracy tied to GNSS time |

Values vary by part and conditions; consult datasheets.

#### Terms

| Term | Meaning |
| --- | --- |
| **Offset** | Difference between two clocks' readings at the same instant |
| **Skew** | Difference in frequency (rate) between two clocks |
| **Drift** | Slow change of skew over time (temperature, aging) |
| **Jitter** | Short-term, sample-to-sample variation in timing |
| **Latency** | Delay from physical event to timestamp or to delivery |
| **Resolution** | Smallest representable time increment of a clock |
| **Accuracy** | Closeness of a clock reading to true reference time |
| **Precision** | Repeatability of the timestamp for the same event |
| **Monotonic** | A clock that never goes backward and is not stepped |
| **Wall clock** | A clock tied to civil time (UTC), which can be stepped or slewed |

#### Clock Domains

A system typically contains several independent clocks (a **clock domain** is the set of components that share one time base):

- Each sensor's internal oscillator or tick counter.
- Each microcontroller or FPGA.
- The host's CPU clocks (`CLOCK_REALTIME`, `CLOCK_MONOTONIC`, `CLOCK_MONOTONIC_RAW`, and the TSC).
- A NIC's PTP hardware clock (PHC).
- The GNSS receiver's time base (GPS time, UTC).

The core task of synchronization is to **map every domain onto a single reference domain** with a known uncertainty, either by physically sharing a time source or by estimating the mapping in software.

```mermaid
flowchart LR
    GNSS["GNSS receiver (UTC / GPS time)"] -->|"PPS + time message"| GM["Time master (host or grandmaster)"]
    GM -->|"PTP over Ethernet"| CAM["Camera clock"]
    GM -->|"PTP over Ethernet"| LID["LiDAR clock"]
    GM -->|"PPS / trigger line"| MCU["Microcontroller (IMU, encoders, F/T)"]
    MCU -->|"timestamped samples"| HOST["Host application clock"]
    CAM -->|"device timestamp"| HOST
    LID -->|"device timestamp"| HOST
```

---

### Linux Clocks and Time Sources

| Clock | Behavior | Typical use |
| --- | --- | --- |
| `CLOCK_REALTIME` | Civil time; can jump (stepped) or be slewed by NTP/PTP daemons | Logging with absolute time, cross-machine correlation |
| `CLOCK_MONOTONIC` | Never steps backward; rate may be slewed by NTP | Measuring intervals, scheduling, most sensor stamps |
| `CLOCK_MONOTONIC_RAW` | Not adjusted by NTP slewing | Detecting hardware rate, building your own estimators |
| `CLOCK_TAI` | Continuous atomic-time scale with no leap-second jumps (requires kernel TAI offset to be set) | Systems that must avoid UTC discontinuities |
| `CLOCK_BOOTTIME` | Monotonic, includes suspend time | Systems that suspend |
| PHC (`/dev/ptpN`) | Hardware clock on a NIC or SoC | PTP, hardware timestamping |

**Choosing a host stamp clock.** Use a monotonic clock for relative timing inside one machine. Use a disciplined `CLOCK_REALTIME` or `CLOCK_TAI` when different machines must agree on absolute time, and make sure the disciplining daemon *slews* rather than *steps* during operation, because a clock step in the middle of a run can create a backward jump in stamps.

**Reading time in C++**

```cpp
#include <time.h>
#include <cstdint>

inline int64_t now_ns(clockid_t id = CLOCK_MONOTONIC) {
  timespec ts;
  clock_gettime(id, &ts);
  return int64_t(ts.tv_sec) * 1000000000LL + ts.tv_nsec;
}
```

**Leap seconds.** UTC occasionally inserts a leap second, which can break software that assumes `CLOCK_REALTIME` is continuous. GPS time and TAI are continuous scales offset from UTC by an integer number of seconds. Read the current offset from the GNSS receiver or the PTP time-properties data rather than hardcoding it [Unverified: the current offset value should be checked against the live source, since it changes if a leap second is introduced].

---

### The Latency Chain: From Physical Event to Application

A measurement passes through several stages, and each can add delay and jitter. The goal is to place the timestamp as close to the physical event as possible, then account for the remaining known delay.

```mermaid
flowchart LR
    A["Physical event (photon, motion, force)"] --> B["Sensor sampling / exposure"]
    B --> C["On-device filtering and processing"]
    C --> D["Transport (serial, USB, UDP, bus)"]
    D --> E["Kernel driver and interrupt handling"]
    E --> F["Driver thread wakeup"]
    F --> G["Middleware publish"]
    G --> H["Subscriber callback"]
```

| Stage | Typical contribution | Nature |
| --- | --- | --- |
| Sampling / exposure | Up to exposure time (camera), one sample period (IMU) | Deterministic and known from configuration |
| On-device filter | Group delay of digital low-pass filters | Fixed, from datasheet |
| Transport | Serialization time plus bus or network delay | Mostly fixed plus queuing jitter |
| Kernel interrupt | Microseconds to hundreds of microseconds | Variable with load |
| Thread wakeup | Microseconds (real-time) to milliseconds (best effort) | Highly variable |
| Middleware | Serialization, queueing, copies | Variable |

The **end-to-end latency** is:

$$L = t_{\text{app}} - t_{\text{event}}$$

and the quantity a stamp should represent is $t_{\text{event}}$. A host receive time $t_{\text{rx}}$ differs from $t_{\text{event}}$ by the sum of all the delays above, and the variable parts cannot be removed by subtracting a constant.

---

### Timestamp Semantics by Sensor

A stamp is only meaningful when its **reference instant** is defined. State it explicitly in the driver documentation and message conventions.

| Sensor | Recommended reference instant | Notes |
| --- | --- | --- |
| Global-shutter camera | Mid-exposure: $t_{\text{SOE}} + t_{\text{exp}}/2$ | Exposure start from a trigger or device metadata |
| Rolling-shutter camera | Reference row time plus a stored line time | Row $r$ is exposed at about $t_0 + r\,t_{\text{line}}$ |
| Spinning LiDAR | Time of the first point, plus per-point offsets | Scan spans the full revolution period |
| Solid-state / non-repetitive LiDAR | Per-point or per-packet device time | Each point has its own time |
| IMU | Time of the sample (data-ready edge) | Not the time of the bus read |
| Wheel / joint encoder | Time of the counter latch | Compensate serial read latency if absolute encoder |
| Force/torque sensor | Time of ADC conversion | Subtract filter group delay if known |
| GNSS | Time of validity of the solution (GNSS time of week) | Not the time bytes arrive on the serial port |
| Radar | Time of chirp-frame start or frame center | Per-vendor; check documentation |

For a **global-shutter camera**, the mid-exposure time is:

$$t_{\text{mid}} = t_{\text{SOE}} + \frac{t_{\text{exp}}}{2}$$

When auto-exposure is active, $t_{\text{exp}}$ changes per frame, so read the actual exposure from per-frame metadata and not from the requested value.

For a **rolling-shutter camera**, the row timing model is:

$$t_r = t_0 + r\,t_{\text{line}}$$

and the image can be referenced to its center row $r_c = H/2$, giving $t_{\text{mid}} \approx t_0 + \tfrac{H}{2}t_{\text{line}} + \tfrac{t_{\text{exp}}}{2}$. Publish $t_{\text{line}}$ (or total readout time) as metadata for rolling-shutter-aware algorithms.

For a **FIFO-buffered IMU** that delivers $N$ samples in one burst at output rate $f_s$, reconstruct individual sample times from a reliable anchor (for example the last sample's data-ready interrupt time $t_{\text{ref}}$):

$$t_i = t_{\text{ref}} - (N-1-i)\,\frac{1}{f_s}$$



---

### Timestamp Sources, Ranked

| Rank | Source | Description | Typical quality |
| --- | --- | --- | --- |
| 1 | **Hardware timestamp at the event** | Timer-capture of a trigger or data-ready edge, NIC hardware RX timestamp, sensor's own PTP-synced clock | Sub-microsecond to microsecond |
| 2 | **Device counter mapped to host time** | Free-running device ticks with offset and skew estimated in software | Tens of microseconds to sub-millisecond, depending on estimator |
| 3 | **Kernel interrupt timestamp** | Time recorded in the interrupt handler (for example a GPIO event timestamp, `SO_TIMESTAMPING`, `SO_TIMESTAMPNS`) | Microseconds to tens of microseconds |
| 4 | **Host receive time minus calibrated latency** | `clock_gettime` at read, with a fixed correction | Millisecond-class with jitter |
| 5 | **Host receive time, uncorrected** | The default fallback | Worst, and unbounded under load |

**Rule:** use the highest-ranked source the hardware supports, and document which one is in use. Mixing sources between sensors without recording it makes later debugging nearly impossible.

---

### Synchronization Mechanisms

#### Overview

| Mechanism | What is shared | Typical accuracy (representative) | Typical use |
| --- | --- | --- | --- |
| **Common hardware trigger** | A physical pulse that starts sampling | Microseconds or better | Multi-camera exposure, camera-LiDAR phase lock |
| **PPS (pulse per second)** | A once-per-second edge aligned to UTC or GPS time | Sub-microsecond edge, depends on receiver | Disciplining clocks, aligning LiDAR rotation |
| **NTP / chrony** | Time over IP, software timestamps | About 1 ms on a LAN | Logging, coarse alignment |
| **PTP (IEEE 1588)** | Time over Ethernet, hardware timestamps | Sub-microsecond with hardware support | Camera, LiDAR, multi-computer sync |
| **gPTP (IEEE 802.1AS)** | PTP profile for time-sensitive networking | Sub-microsecond | Automotive and TSN networks |
| **EtherCAT distributed clocks** | Synchronized clocks in fieldbus slaves | Typically sub-microsecond | Servo drives, encoders, F/T on a fieldbus |
| **Software offset estimation** | Mapping learned from measurements | Depends on estimator and link | Any device with a tick counter |

#### Hardware Triggering

One device (the master) generates a pulse, and all sensors expose or sample on that edge. This yields the tightest alignment.

```mermaid
flowchart LR
    MCU["Trigger master (MCU / FPGA)"] -->|"Line 1: 30 Hz pulse"| C1["Camera 1"]
    MCU -->|"Line 1: 30 Hz pulse"| C2["Camera 2"]
    MCU -->|"Divided pulse: 10 Hz"| L["LiDAR sync input"]
    MCU -->|"Timestamp capture of each pulse"| H["Host"]
    C1 -->|"image + sequence"| H
    C2 -->|"image + sequence"| H
    L -->|"scan"| H
```

Design points:

- **Timestamp the trigger, not the frame arrival.** The master (or a host timer-capture input) records the time of each pulse. The driver matches frames to pulses by sequence number or arrival order, then assigns the pulse time plus the camera's trigger latency and half exposure.
- **Choose the trigger rate** as an integer relation to other sensors (for example a 30 Hz camera trigger and a 10 Hz LiDAR give a camera frame at every third of the LiDAR period). Phase-aligning exposure to a specific LiDAR azimuth is possible when the LiDAR supports external synchronization.
- **Handle missed triggers.** If a camera drops a frame, the frame-to-pulse association breaks. Use chunk-data frame counters, a per-frame sequence in metadata, or both, to detect and re-associate.
- **Match logic levels, impedance, and edge polarity.** Use opto-isolation or differential line drivers (RS-422) for long or noisy runs.
- **Account for trigger latency.** The camera has an internal delay $\delta_{\text{trig}}$ between the edge and the start of exposure, listed in the datasheet and measurable with a scope.

**Camera mid-exposure from a trigger pulse**

$$t_{\text{mid}} = t_{\text{pulse}} + \delta_{\text{trig}} + \frac{t_{\text{exp}}}{2}$$

**Exposure-active output** (a strobe line the camera drives during exposure) lets another device or a capture input measure the true exposure window directly.

#### PPS and GNSS Time

A GNSS receiver emits one pulse per second whose rising edge is aligned with the top of a GPS or UTC second, along with a message (for example NMEA `$GPRMC`/`ZDA`, or a vendor binary message) that tells which second the next pulse marks.

Combine them as follows:

1. Capture the pulse edge with a hardware timer or kernel PPS subsystem, which records the local clock value at the edge.
2. Parse the time message to learn the absolute time labeled by that pulse. The message arrives after the pulse, so it labels the *previous* or *next* pulse depending on receiver convention. Check the receiver documentation.
3. Compute the local-clock offset: $\theta = t_{\text{local at pulse}} - t_{\text{GNSS labeled}}$.
4. Use the pulse train to estimate skew over time.

On Linux, the PPS subsystem exposes `/dev/pps0`, and `chrony` or `gpsd` plus `ntpd` can use PPS together with the serial time message as a reference clock.

```bash
# Inspect PPS events
sudo apt install pps-tools
sudo ppstest /dev/pps0

# Example chrony configuration fragment (refclock directives; details depend on setup)
# refclock SHM 0 refid NMEA offset 0.0 delay 0.2 noselect
# refclock PPS /dev/pps0 refid PPS lock NMEA
```

Typical PPS-disciplined host clock accuracy is in the microsecond range, but it depends on the interrupt latency path and receiver quality [Inference: representative range, not a guarantee].

Some LiDARs accept a PPS input and a GPRMC time sentence so that their internal timestamps are in UTC and the scan phase locks to the pulse.

#### NTP and chrony

NTP synchronizes clocks over IP using software timestamps. On a quiet LAN it reaches roughly millisecond-level agreement, which is adequate for logging and coarse alignment but is typically too coarse for tight sensor fusion. `chrony` is commonly preferred over `ntpd` on robots for faster convergence and better handling of intermittent connectivity.

Important operational settings:

- Disable *stepping* during operation (`makestep` applies only at startup in a typical configuration, and only for the first few updates), so the clock slews instead of jumping.
- Use `chronyc tracking` and `chronyc sources -v` to inspect offset, skew, and root dispersion.

#### PTP (IEEE 1588)

PTP (Precision Time Protocol) distributes time from a **grandmaster** clock to **ordinary clocks** (slaves) over Ethernet. It measures path delay with timestamped message exchanges and corrects for it.

**Message exchange (end-to-end delay mechanism)**

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave
    M->>S: Sync (t1 recorded at master on transmit)
    Note over S: t2 = receive time at slave
    M->>S: Follow_Up (carries t1 in two-step mode)
    S->>M: Delay_Req (t3 recorded at slave on transmit)
    Note over M: t4 = receive time at master
    M->>S: Delay_Resp (carries t4)
```

With timestamps $t_1$ (master send), $t_2$ (slave receive), $t_3$ (slave send), $t_4$ (master receive), and assuming a symmetric path, the slave computes:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2},\qquad \text{delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

**Asymmetric path delay** (different forward and reverse delays, for example through some switches or media converters) appears directly as an offset error equal to half the asymmetry, and the protocol cannot detect it by itself.

**Key concepts**

| Concept | Description |
| --- | --- |
| **Best Master Clock Algorithm (BMCA)** | Distributed election of the grandmaster by clock quality attributes |
| **Hardware timestamping** | The NIC or PHY records the packet time at the wire, avoiding software stack jitter |
| **Boundary clock** | A switch that terminates PTP on each port and regenerates time, reducing accumulated error |
| **Transparent clock** | A switch that measures and adds its residence time to the packet correction field |
| **Profiles** | Default, power, telecom, automotive (gPTP, IEEE 802.1AS), and others specify options |
| **Domains** | Independent time domains on one network |
| **PHC** | A NIC's PTP hardware clock, exposed as `/dev/ptpN` |

Software-only PTP (no hardware timestamping) is usually limited to microsecond-to-tens-of-microsecond accuracy because of kernel and scheduling noise, while hardware timestamping on NIC and switches can reach sub-microsecond class. Results vary with equipment and network load.

**Linux setup with `linuxptp`**

```bash
# Check NIC timestamping capability
ethtool -T enp3s0

# Run PTP on the interface (slave); config file selects profile and options
sudo ptp4l -i enp3s0 -m -s

# Synchronize the system clock to the NIC's PHC
sudo phc2sys -s enp3s0 -c CLOCK_REALTIME -w -m

# On the grandmaster: synchronize the PHC from the system clock or GNSS-disciplined source
sudo phc2sys -s CLOCK_REALTIME -c enp3s0 -w -m
```

Typical `ptp4l` output includes `master offset` values in nanoseconds and the servo state (`s0` unlocked, `s1` calibrating, `s2` locked). A stable lock with small offset values indicates good synchronization, while large oscillating values suggest asymmetric paths, congestion, or a switch without PTP support.

Cameras and LiDARs that support PTP expose enable and status features (for GenICam cameras, features such as `PtpEnable` and `PtpStatus`), and their device timestamps then share the network time. GigE Vision *scheduled action commands* use PTP time to trigger cameras at a defined future instant.

**PTP deployment practices**

- Use PTP-aware (boundary or transparent clock) switches for multi-hop networks.
- Keep PTP traffic on a dedicated VLAN or network when possible, and apply priority (QoS) to PTP messages.
- Avoid link aggregation and media converters that add asymmetric delay.
- Monitor the offset and servo state continuously and treat loss of lock as a degraded timing state.

#### EtherCAT Distributed Clocks

EtherCAT slaves can use **distributed clocks (DC)**, in which one slave's clock is the reference and others are aligned to it, typically to sub-microsecond. A *SYNC0* event can trigger sampling of inputs and updating of outputs at an identical instant on all DC-enabled slaves. For encoders and force/torque sensors on an EtherCAT bus, enabling DC makes their samples simultaneous and gives deterministic timestamps relative to the master cycle. The EtherCAT master's cycle time and the DC shift time must be configured so that process data is ready before the SYNC event.

#### CAN and Serial Buses

Standard CAN has no built-in global time, so devices typically either timestamp frames at the receiver controller (hardware timestamp on arrival) or use higher-layer time synchronization (for example a broadcast sync message). Serial sensors (UART) have no timing at all, so time must come from a device timestamp in the payload, a hardware trigger, or a careful latency model.

---

### Software Clock Offset and Skew Estimation

When a sensor provides ticks but no shared time base, estimate the mapping from device time $t_d$ to host time $t_h$:

$$t_h = (1+\epsilon)\,t_d + \theta + \nu$$

where $\theta$ is the offset, $\epsilon$ is the relative skew, and $\nu \ge 0$ is the transport and scheduling delay noise. Because delays only *add* to the apparent host receive time, the **lower envelope** of $t_{h,i} - t_{d,i}$ is the best estimate of the true offset.

#### Windowed-Minimum Offset

For a short window where skew is negligible, $\hat\theta = \min_i (t_{h,i} - t_{d,i})$. It is simple and robust against delay spikes, but a nonzero skew produces a sawtooth when the minimum jumps to a newer sample.

#### Linear Lower-Envelope Fit

To track skew, fit a line to the lower envelope of the points $(t_{d,i},\ t_{h,i})$. A common approach is a convex-hull or linear-programming fit that finds the line lying below all points with the minimum total gap:

$$\min_{\epsilon,\theta} \sum_i \left(t_{h,i} - (1+\epsilon)t_{d,i} - \theta\right)\quad \text{s.t.}\quad t_{h,i} \ge (1+\epsilon)t_{d,i} + \theta\ \ \forall i$$

#### Kalman Filter Approach

A two-state filter on offset and skew handles noise and slow drift. State $\mathbf{x} = [\theta,\ \epsilon]^\top$:

$$\mathbf{x}_{k+1} = \begin{bmatrix}1 & \Delta t\\ 0 & 1\end{bmatrix}\mathbf{x}_k + \mathbf{w}_k,\qquad z_k = t_{h,k} - t_{d,k} = \theta_k + \epsilon_k t_{d,k} + \nu_k$$

with the delay noise $\nu$ being one-sided (non-Gaussian), so use an outlier-rejecting update (reject measurements whose residual exceeds a gate), or bias the measurement toward the lower envelope.

**Example: robust device-to-host mapper with unwrapping, min-offset, and skew tracking**

```python
from collections import deque

class DeviceClock:
    """Maps device ticks to host nanoseconds with rollover handling,
    a windowed-minimum offset, and a slow skew estimate."""

    def __init__(self, tick_hz: int, counter_bits: int = 32,
                 window: int = 200, skew_window: int = 20):
        self.tick_hz = tick_hz
        self.mod = 1 << counter_bits
        self.last_raw = None
        self.unwrapped = 0
        self.win = deque(maxlen=window)          # recent (device_ns, host_ns - device_ns)
        self.mins = deque(maxlen=skew_window)    # history of window minima (device_ns, offset)
        self.skew = 0.0                          # dimensionless (host_ns per device_ns - 1)

    def _unwrap(self, raw: int) -> int:
        if self.last_raw is None:
            self.unwrapped = raw
        else:
            self.unwrapped += (raw - self.last_raw) % self.mod
        self.last_raw = raw
        return self.unwrapped

    def stamp(self, raw_ticks: int, host_rx_ns: int) -> int:
        dev_ns = self._unwrap(raw_ticks) * 1_000_000_000 // self.tick_hz
        self.win.append((dev_ns, host_rx_ns - dev_ns))

        # Window minimum gives the least-delayed observation
        d_min, off_min = min(self.win, key=lambda p: p[1])
        self.mins.append((d_min, off_min))
        if len(self.mins) >= 2 and self.mins[-1][0] != self.mins[0][0]:
            (d0, o0), (d1, o1) = self.mins[0], self.mins[-1]
            self.skew = (o1 - o0) / (d1 - d0)

        # Project the minimum offset forward to the current device time
        offset_now = off_min + self.skew * (dev_ns - d_min)
        return int(dev_ns + offset_now)
```

The window sizes trade responsiveness against noise rejection, and good values depend on the sample rate, skew magnitude, and delay distribution [Inference: tune against recorded data]. Always verify the result against an independent reference (see the validation section).

**Guards worth adding in production:**

- Enforce **monotonic output**: if the estimator would produce a stamp earlier than the previous one, clamp it or hold it.
- Detect **device resets** (counter jumps backward by a large amount, or sequence restart) and reinitialize the estimator.
- Reject implausible intervals (for example a sample interval of more than a few times the nominal period) and flag them.

---

### Temporal Calibration Between Sensors

Even with synchronized clocks, residual constant offsets exist because of internal filtering, readout latency, and unmodeled pipeline delays. Model the residual as a **time offset** $t_d$:

$$t_{\text{imu}} = t_{\text{cam}} + t_d$$

#### Estimating the Offset

| Method | Idea | Notes |
| --- | --- | --- |
| **Angular-velocity correlation** | Compare gyro rate magnitude $\|\boldsymbol{\omega}_{\text{imu}}(t)\|$ with the rate computed from camera or LiDAR motion; find the shift maximizing cross-correlation | Needs rotational excitation; simple and quick |
| **Continuous-time batch calibration** | Fit B-spline trajectories to all sensors and estimate $t_d$ jointly with extrinsics | Offline tools such as Kalibr perform camera-IMU temporal and spatial calibration |
| **Online estimation** | Include $t_d$ as a state in a visual-inertial or LiDAR-inertial estimator | Used by several VIO systems, observable only with sufficient motion |
| **Flash or LED test** | Camera observes an LED driven by the same trigger or timer used to stamp other sensors | Direct, hardware-independent measurement |
| **Mechanical event** | A sharp impact seen by IMU (acceleration spike) and camera (motion) | Coarse alignment, useful for sanity checks |

**Cross-correlation sketch** (gyro magnitude against a vision-derived rotation rate, resampled to a common rate):

```python
import numpy as np

def estimate_time_offset(t_a, sig_a, t_b, sig_b, max_shift_s=0.1, fs=1000.0):
    """Return the shift (seconds) to add to t_b so sig_b aligns with sig_a."""
    t0 = max(t_a[0], t_b[0]) + max_shift_s
    t1 = min(t_a[-1], t_b[-1]) - max_shift_s
    grid = np.arange(t0, t1, 1.0 / fs)
    a = np.interp(grid, t_a, sig_a)
    a = (a - a.mean()) / (a.std() + 1e-12)

    best_shift, best_score = 0.0, -np.inf
    for shift in np.arange(-max_shift_s, max_shift_s, 1.0 / fs):
        b = np.interp(grid + shift, t_b, sig_b)
        b = (b - b.mean()) / (b.std() + 1e-12)
        score = float(np.dot(a, b)) / len(grid)
        if score > best_score:
            best_shift, best_score = shift, score
    return best_shift
```

For sub-sample accuracy, interpolate around the peak (for example a parabolic fit). The estimate is meaningful only when the excitation has enough bandwidth and amplitude, and unobservable otherwise.

#### Where to Apply the Offset

Store $t_d$ **with the calibration data** (versioned, per sensor pair), and apply it in a well-defined place, typically the estimator input stage or a dedicated time-correction node. Avoid burying a hand-tuned constant inside a driver, since it then becomes invisible and is applied twice when someone also corrects it downstream.

---

### Per-Point and Per-Row Timing: Motion Compensation

Sensors that acquire over an interval need per-element timestamps so the motion during acquisition can be removed.

**Spinning LiDAR deskew.** For each point $i$ with time offset $t_i$ within the scan and an interpolated sensor pose $\mathbf{T}(t)$ (from IMU, wheel odometry, or a motion model), express all points in the sensor frame at a reference time $t_{\text{ref}}$:

$$\mathbf{p}_i^{\text{ref}} = \mathbf{T}(t_{\text{ref}})^{-1}\,\mathbf{T}(t_i)\,\mathbf{p}_i$$

Pose interpolation between two samples at times $t_a < t_i < t_b$ uses linear interpolation for translation and spherical linear interpolation (slerp) for rotation, with $\alpha = (t_i - t_a)/(t_b - t_a)$:

$$\mathbf{p}(t_i) = (1-\alpha)\,\mathbf{p}_a + \alpha\,\mathbf{p}_b,\qquad \mathbf{q}(t_i) = \text{slerp}(\mathbf{q}_a, \mathbf{q}_b, \alpha)$$

**Example: deskewing a point cloud with pose interpolation**

```python
import numpy as np
from scipy.spatial.transform import Rotation, Slerp

def deskew(points, point_times, pose_times, pose_pos, pose_quat, t_ref):
    """
    points:      (N,3) in sensor frame at each point's acquisition time
    point_times: (N,) absolute times of each point
    pose_times:  (M,) increasing times of known poses (world <- sensor)
    pose_pos:    (M,3) positions
    pose_quat:   (M,4) quaternions (x, y, z, w)
    Returns (N,3) points expressed in the sensor frame at t_ref.
    """
    slerp = Slerp(pose_times, Rotation.from_quat(pose_quat))
    t_clipped = np.clip(point_times, pose_times[0], pose_times[-1])
    R_i = slerp(t_clipped)
    p_i = np.stack([np.interp(t_clipped, pose_times, pose_pos[:, k]) for k in range(3)], axis=1)

    R_ref = slerp(np.clip([t_ref], pose_times[0], pose_times[-1]))[0]
    p_ref = np.array([np.interp(t_ref, pose_times, pose_pos[:, k]) for k in range(3)])

    world_pts = R_i.apply(points) + p_i              # sensor(t_i) -> world
    return R_ref.inv().apply(world_pts - p_ref)      # world -> sensor(t_ref)
```

Note the code clamps times to the pose interval, which silently extrapolates as a constant pose. If the pose source has gaps, detect and flag them, because deskewing across a gap is unreliable.

**Rolling-shutter compensation** applies the same idea per image row, using the row time $t_r = t_0 + r\,t_{\text{line}}$ and the camera pose at that time.

---

### Time-Aware Data Handling

#### Message Association and Approximate Matching

Sensors rarely produce measurements at the same instants, so downstream code needs a policy for combining them:

| Strategy | Description | Use |
| --- | --- | --- |
| **Exact sync** | Match only identical stamps | Hardware-triggered rigs (stamps equal by design) |
| **Approximate sync** | Match the nearest pair within a tolerance `slop` | Loosely synchronized sensors |
| **Interpolation** | Evaluate the faster signal at the slower sensor's time | IMU or odometry to a camera time |
| **Buffer and wait** | Hold data until bracketing samples arrive | Pose lookup at a requested time |
| **Extrapolation** | Predict forward from the latest sample | Low-latency control, with explicit uncertainty |

In ROS 2, `message_filters` provides `ExactTime` and `ApproximateTime` synchronizers, and `tf2` buffers transforms over a time window so `lookupTransform(target, source, time)` interpolates between stored transforms.

```cpp
#include <message_filters/subscriber.h>
#include <message_filters/synchronizer.h>
#include <message_filters/sync_policies/approximate_time.h>

using ImageMsg = sensor_msgs::msg::Image;
using CloudMsg = sensor_msgs::msg::PointCloud2;
using Policy = message_filters::sync_policies::ApproximateTime<ImageMsg, CloudMsg>;

message_filters::Subscriber<ImageMsg> img_sub(node, "image");
message_filters::Subscriber<CloudMsg> cloud_sub(node, "points");
message_filters::Synchronizer<Policy> sync(Policy(10), img_sub, cloud_sub);
sync.setMaxIntervalDuration(rclcpp::Duration::from_seconds(0.02));   // 20 ms slop
sync.registerCallback([](ImageMsg::ConstSharedPtr img, CloudMsg::ConstSharedPtr cloud) {
  // use img and cloud, then check actual stamp difference before trusting them
});
```

The approximate-time policy pairs messages by stamp proximity but does not interpolate, so the residual stamp difference remains an error source. Choose the tolerance from the error budget above.

#### Interpolating Poses and High-Rate Signals

**Example: sampling an IMU or odometry buffer at an arbitrary time**

```python
import bisect

class TimeBuffer:
    """Time-ordered buffer with linear interpolation of vector signals."""
    def __init__(self, horizon_s=2.0):
        self.t, self.v, self.horizon = [], [], horizon_s

    def add(self, t, v):
        if self.t and t <= self.t[-1]:
            return False                      # reject non-monotonic stamps
        self.t.append(t); self.v.append(v)
        while self.t and t - self.t[0] > self.horizon:
            self.t.pop(0); self.v.pop(0)
        return True

    def at(self, tq):
        if len(self.t) < 2 or tq < self.t[0] or tq > self.t[-1]:
            return None                       # caller decides: wait, extrapolate, or fail
        i = bisect.bisect_left(self.t, tq)
        if self.t[i] == tq:
            return self.v[i]
        t0, t1, v0, v1 = self.t[i-1], self.t[i], self.v[i-1], self.v[i]
        a = (tq - t0) / (t1 - t0)
        return [(1 - a) * x0 + a * x1 for x0, x1 in zip(v0, v1)]
```

Returning `None` outside the buffered range makes the caller handle the case explicitly, which avoids silent extrapolation.

#### Out-of-Order and Late Data

Data from different sensors arrives out of order relative to stamps because of differing latencies. A fusion node must either:

- Keep a **delay window** (process data only once all sensors have passed time $t$, at the cost of added latency), or
- Use an estimator that supports **out-of-order measurement updates** (for example by re-running from a retained state or using a smoother or factor graph).

The delay window should be at least the largest expected sensor latency plus jitter.

---

### ROS 2 Practicalities

- **Header stamp semantics.** `header.stamp` should be the measurement time in a consistent clock. Document whether it is on the system (wall) clock, a monotonic clock, or a PTP-synchronized clock, because mixing them yields large apparent offsets.
- **Simulation time.** With `use_sim_time:=true`, nodes use the `/clock` topic. Hardware drivers should publish real time, so do not mix simulated and real stamps in one graph.
- **Clock types.** `rclcpp::Clock` can be constructed as `RCL_SYSTEM_TIME`, `RCL_STEADY_TIME`, or `RCL_ROS_TIME`. Subtracting times of different clock types throws an error, so keep the type consistent end to end.
- **Publish measurement time, not publish time.** The common bug is `msg.header.stamp = node->now()` at publish time, which embeds all driver latency in the stamp.
- **Transform lookups.** `tf2` lookups require the transform buffer to contain data bracketing the query time, so queries for the *latest* time or a *recent* time may fail with an extrapolation error if the transform source is slower than the sensor. Use a timeout, and use `tf2_ros::MessageFilter` to wait until a transform for a message's stamp is available.
- **Multi-machine systems.** When computers share a network, synchronize them with PTP or chrony before expecting stamps to be comparable across machines.
- **QoS and latency.** Best-effort, small-depth QoS reduces queueing delay for streaming sensors, but a lost message cannot be recovered, so detect gaps by sequence or stamp.

```cpp
// Publishing with a measurement stamp from the driver, not now()
sensor_msgs::msg::Imu msg;
msg.header.stamp = rclcpp::Time(sample.stamp_ns, RCL_SYSTEM_TIME);
msg.header.frame_id = "imu_link";
```

---

### Real-Time and Host Considerations

Even with good sources, host-side jitter degrades stamps taken in user space.

- **Take the stamp as early as possible**: in the interrupt handler or at the lowest layer that allows it (kernel PPS, GPIO event timestamps via `gpiod`, `SO_TIMESTAMPING` on sockets, hardware RX timestamps on the NIC), not after processing.
- **Use hardware socket timestamping** for UDP sensors:

```c
#include <linux/net_tstamp.h>
#include <sys/socket.h>

int flags = SOF_TIMESTAMPING_RX_HARDWARE |
            SOF_TIMESTAMPING_RAW_HARDWARE |
            SOF_TIMESTAMPING_SOFTWARE;
setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &flags, sizeof(flags));
// Retrieve timestamps from recvmsg() ancillary data (SCM_TIMESTAMPING).
```

Hardware timestamps are in the NIC's PHC time, which must be related to the system clock (for example with `phc2sys`) before comparing with host stamps.

- **Use a real-time scheduling policy** (`SCHED_FIFO`) for the reader thread, pin it to an isolated core, and set interrupt affinity so that sensor interrupts do not compete with busy cores. Consider `PREEMPT_RT` for tighter latency bounds.
- **Avoid blocking operations** (memory allocation, logging, locks shared with slow threads) between receive and stamping.
- **Disable power-saving features** that add wakeup jitter (deep CPU C-states, frequency scaling changes, USB autosuspend, energy-efficient Ethernet).
- **Measure** with `cyclictest`, `perf`, and `ftrace`, since the achievable jitter depends on kernel configuration and hardware.

---

### Monitoring and Diagnostics

Treat timing as a first-class health signal and publish it.

| Metric | How to compute | Alarm condition |
| --- | --- | --- |
| **Sample interval** | $\Delta t_k = t_k - t_{k-1}$ | Outside nominal $\pm$ tolerance, or a gap larger than N periods |
| **Interval jitter** | Standard deviation of $\Delta t_k$ | Exceeds budget |
| **Latency** | $t_{\text{rx}} - t_{\text{stamp}}$ | Exceeds maximum or drifts upward |
| **Clock offset to reference** | PTP `master offset`, chrony `tracking` | Beyond budget, or servo not locked |
| **Skew estimate** | Slope from estimator | Sudden change (possible clock reset) |
| **Non-monotonic stamps** | Count of $t_k \le t_{k-1}$ | Any nonzero |
| **Sequence gaps** | Frame or packet counter jumps | Any nonzero |
| **Cross-sensor stamp difference** | For hardware-triggered rigs, $\lvert t_{A,k} - t_{B,k} \rvert$ | Exceeds tolerance |

**Freshness rule for consumers:**

$$\text{age} = t_{\text{now}} - t_{\text{stamp}} < \tau_{\max}$$

A consumer (especially a safety or control function) should treat data older than $\tau_{\max}$ as invalid and degrade gracefully.

**Example: lightweight stamp monitor**

```python
import math

class StampMonitor:
    def __init__(self, nominal_period_s, tol=0.5):
        self.T, self.tol = nominal_period_s, tol
        self.prev = None
        self.n = 0
        self.mean = 0.0
        self.m2 = 0.0
        self.non_monotonic = 0
        self.gaps = 0

    def update(self, t_s):
        if self.prev is not None:
            dt = t_s - self.prev
            if dt <= 0:
                self.non_monotonic += 1
            else:
                if dt > self.T * (1 + self.tol):
                    self.gaps += 1
                self.n += 1
                d = dt - self.mean
                self.mean += d / self.n
                self.m2 += d * (dt - self.mean)         # Welford's algorithm
        self.prev = t_s

    @property
    def jitter_std(self):
        return math.sqrt(self.m2 / (self.n - 1)) if self.n > 1 else 0.0
```

---

### Validation and Test Methods

An independent reference is necessary, because a system cannot validate its own clock using only that clock.

| Method | What it verifies |
| --- | --- |
| **Oscilloscope / logic analyzer** | Edge-to-edge delay between a trigger pulse and the sensor's strobe or data-ready line, trigger skew between sensors |
| **LED or flash test** | Camera exposure time relative to a known electrical event |
| **Loopback timing** | Host-generated GPIO pulse timestamped by the host and by a sensor input, giving the end-to-end offset |
| **PPS comparison** | Compare host stamps of the PPS edge against its GNSS-labeled time |
| **Rotating target or turntable** | Known angular motion tests camera, LiDAR, and IMU time offsets together |
| **Replay with injected faults** | Reproducible handling of gaps, reordering, clock steps, and rollover |
| **Soak test under load** | Stamp jitter and latency over hours with CPU, disk, and network stress |

**Fault-injection cases to include:** counter rollover, device reset mid-stream, clock step on the host, loss and recovery of PTP or PPS, a dropped frame in a hardware-triggered sequence, a burst of delayed packets, and a sensor restart with a new tick origin.

---

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Fused trajectory lags or overshoots during turns | Constant IMU-camera offset not calibrated or applied twice |
| Point cloud smeared or skewed at corners | Missing per-point time or no deskew, wrong rotation direction assumption |
| Occasional large jumps in a stamp | Host clock stepped by NTP or PTP daemon, or device counter rollover not unwrapped |
| Stamps drift apart over minutes | Uncorrected clock skew between domains |
| Camera frames paired with the wrong LiDAR scan | Frame drop in a triggered sequence not detected, matching by arrival order |
| Good sync on bench, bad in the field | Different network load, temperature drift, PPS lost under canopy |
| Alternating good and bad offsets | Asymmetric PTP path, link aggregation, or a non-PTP-aware switch |
| Stamps equal publish time | Driver using `now()` at publish rather than measurement time |
| Backward stamps after resume or restart | Mixing clock types, or a device clock reset |
| Cross-machine data disagree by seconds | Time zone or UTC/GPS/TAI confusion, unsynchronized hosts |

---

### Common Pitfalls

1. Stamping with the host receive time and assuming it equals measurement time.
2. Using one fixed latency constant to hide variable jitter.
3. Ignoring counter rollover in device tick counters.
4. Allowing the system clock to *step* during operation.
5. Confusing GPS time, UTC, and TAI, and hardcoding the leap-second offset.
6. Stamping the start of exposure when downstream code assumes mid-exposure (or the reverse).
7. Applying the camera-IMU time offset in both the driver and the estimator.
8. Mixing simulated and real clocks in one graph.
9. Assuming a PTP network is accurate without checking the servo state or asymmetric delays.
10. Synchronizing exposure start but not the sample instants of other sensors.
11. Relying on message arrival order to pair data from triggered sensors.
12. Deskewing with poses that have gaps or lower rate than the scan requires.
13. Treating NTP-level accuracy as sufficient for sensor fusion.
14. Validating timing only with the system under test, without an independent reference.

---

**Key Points**

- A timestamp error becomes a state error of roughly $v\,\delta t$ for translation and $\omega\,\delta t$ for rotation, so the application's error tolerance determines the required timing accuracy and therefore the synchronization mechanism.
- Every stamp needs a defined reference instant (mid-exposure, sample time, latch time, time of validity), and the stamp should come from the highest-ranked source available: hardware event timestamp, mapped device counter, kernel interrupt time, then a corrected host receive time.
- Synchronization options scale from software estimation, through NTP and chrony (about millisecond-class), to PTP with hardware timestamping, PPS, EtherCAT distributed clocks, and shared hardware triggers (microsecond-class or better).
- Device-to-host mapping uses the lower envelope of observed offsets, because transport delay is one-sided, and should handle rollover, resets, and monotonicity.
- Residual sensor-to-sensor offsets are calibrated (cross-correlation, continuous-time batch calibration, online estimation, LED tests), stored with the calibration data, and applied in exactly one place.
- Per-point and per-row timing enables motion compensation such as LiDAR deskew and rolling-shutter correction, and downstream fusion requires explicit policies for interpolation, matching tolerance, and late data.
- Timing health (interval, jitter, latency, offset to reference, monotonicity) should be monitored continuously and validated against an independent reference.

**Conclusion**

Timestamping and synchronization turn independent sensors into a coherent measurement system. The approach is to quantify the timing budget from the application's tolerance, place stamps as close to the physical event as the hardware allows, share or estimate a common time base with a method matched to the accuracy needed, calibrate the remaining offsets once and apply them in one place, and continuously monitor and validate timing against an independent reference. Protocol accuracy, kernel behavior, and sensor latency vary with hardware, firmware, and load, so confirm every figure by measurement on the target platform.

**Related Topics**

- IEEE 1588 PTP profiles (default, gPTP/802.1AS, power), boundary and transparent clocks, and grandmaster redundancy
- Time-Sensitive Networking (TSN) scheduling and traffic shaping for sensor traffic
- GNSS-disciplined oscillators and holdover behavior
- Camera-IMU and LiDAR-IMU spatiotemporal calibration (Kalibr and related tools)
- Continuous-time trajectory estimation with B-splines and Gaussian processes
- Factor-graph smoothing with out-of-order and delayed measurements
- LiDAR motion compensation and rolling-shutter modeling
- EtherCAT distributed clocks and cyclic real-time control
- Real-time Linux (`PREEMPT_RT`, CPU isolation, IRQ affinity) and latency measurement
- Allan deviation for oscillator characterization
- Time handling in ROS 2 (`tf2`, `message_filters`, simulation time) and multi-machine deployments
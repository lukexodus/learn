## Multi-Sensor Time Synchronization

### Overview

Multi-sensor time synchronization is the practice of ensuring that measurements from different sensors onboard an Autonomous Mobile Robot (AMR) are accurately and consistently timestamped relative to a common time reference, so that a state estimator can correctly associate each measurement with the robot's true state at the moment that measurement was actually captured. Poor time synchronization is among the most common — and most subtle — sources of degraded fusion performance in practice: unlike an obviously broken sensor, a timing error typically manifests as generally degraded accuracy or intermittent instability rather than an easily diagnosable fault, making it a frequent root cause investigated only after other explanations have been ruled out.

### Why Timing Accuracy Matters

Every fusion framework discussed in this chapter — the Kalman filter, EKF, UKF, and particle filter — fundamentally assumes that a measurement $z_k$ corresponds to the true system state at a specific, known time $t_k$. If the timestamp associated with a measurement is inaccurate, the estimator will incorrectly associate that measurement with the wrong point in the robot's trajectory.

**Key Points**

- For a rapidly moving or rotating robot, even small timing errors (tens of milliseconds) can translate into meaningful spatial misalignment between what a sensor actually observed and where the fusion algorithm believes the robot was at that moment.
- Timing errors are particularly damaging when fusing sensors with very different native update rates and latencies (e.g., a high-rate IMU alongside a lower-rate, higher-latency camera-based detection pipeline), since the relative timing offset between fast and slow sensors compounds the association error.
- Unlike sensor noise (which is explicitly modeled in the measurement covariance $R$), timing error is generally *not* captured by the standard fusion equations at all — it is an implicit assumption of the framework that timestamps are correct, meaning timing errors introduce a form of model mismatch the filter has no built-in mechanism to compensate for.

### Sources of Timing Error

| Source | Description |
| --- | --- |
| Sensor internal latency | The delay between a sensor's physical measurement event and when that measurement becomes available in software (e.g., camera exposure time, image processing/readout delay) |
| Communication/transport latency | Delay introduced by the physical communication medium (USB, Ethernet, serial) and any intermediate buffering or driver-level queuing |
| Software/OS scheduling jitter | Variable delay introduced by the host operating system's process scheduling, particularly on non-real-time operating systems under variable CPU load |
| Clock drift | Divergence between independent hardware clocks on different sensor devices over time, even if initially synchronized |
| Timestamp assignment point | Ambiguity in *when* a timestamp is actually assigned — at the moment of physical measurement, at the moment data leaves the sensor, or at the moment the host software receives the data — each of which can differ meaningfully |

### Hardware-Level Synchronization

The most accurate approach to timing synchronization involves hardware mechanisms that timestamp measurements as close as possible to the actual physical measurement event, minimizing the software/communication latency that would otherwise corrupt timing accuracy.

#### Hardware Triggering

Some sensor configurations (particularly stereo camera pairs, or camera-IMU combinations for visual-inertial odometry) use a shared hardware trigger signal to ensure multiple sensors capture data at precisely the same physical instant, rather than relying on software-level coordination after the fact. This is especially critical for stereo vision systems, where even millisecond-level timing skew between left and right camera captures introduces geometric errors during a moving robot's motion.

#### Precision Time Protocol (PTP) and Hardware Timestamping

For sensors connected via Ethernet or similar networked interfaces, protocols such as IEEE 1588 Precision Time Protocol (PTP) allow multiple devices to synchronize their internal clocks to sub-microsecond accuracy over a shared network, with hardware-level timestamping (performed by the network interface hardware itself, rather than software) further reducing the timing uncertainty introduced by OS scheduling and software processing delays.

### Software-Level Synchronization Strategies

When hardware-level synchronization is unavailable or impractical for all sensors, software-based approaches attempt to estimate and correct for timing offsets after the fact.

```mermaid
flowchart TD
    A["Sensor A<br/>(e.g., IMU, high rate)"] --> C["Timestamp at<br/>capture/arrival"]
    B["Sensor B<br/>(e.g., Camera, lower rate,<br/>higher latency)"] --> D["Timestamp at<br/>capture/arrival"]
    C --> E["Time Alignment /<br/>Interpolation"]
    D --> E
    E --> F["Correctly time-aligned<br/>measurement pair"]
    F --> G["Fusion Estimator<br/>(EKF / UKF / Factor Graph)"]
```

#### Interpolation Between Measurements

When two sensors report at different, non-aligned rates, a common approach interpolates the faster sensor's measurements to estimate its value at the exact timestamp of the slower sensor's measurement, rather than naively pairing the nearest available samples regardless of their actual time offset.

#### Timestamp Offset Estimation

Some systems explicitly estimate a constant (or slowly varying) timing offset between two sensor streams as an additional calibration parameter, particularly useful when a sensor's reported timestamp has a consistent, unknown latency relative to the true measurement time (e.g., a fixed but unspecified image processing delay in a camera driver).

#### Buffering and Out-of-Order Handling

Because different sensors have different latencies, a fusion system must be able to handle measurements arriving out of chronological order — for example, a delayed camera-based detection might arrive *after* several more recent IMU measurements have already been processed. Handling this correctly requires:

1. Maintaining a short buffer of recent state estimates (not just the single most recent one).
2. When a delayed measurement arrives, retroactively locating and applying the update against the buffered state at the *correct* historical timestamp.
3. Re-propagating all subsequent state estimates forward from that corrected historical point, incorporating the retroactive correction.

**Key Points**

- This retroactive re-propagation approach is standard in modern robotics middleware fusion implementations but adds implementation complexity and computational cost compared to naively processing measurements strictly in arrival order.
- The required buffer duration depends on the maximum expected latency of the slowest/most-delayed sensor in the system; an insufficient buffer window will simply discard late-arriving measurements rather than correctly incorporating them.
- [Inference] The practical impact of discarding late measurements versus implementing full retroactive correction depends on the specific sensor's latency characteristics and how much that sensor's information matters to overall estimation accuracy, so this is often a deliberate complexity/accuracy tradeoff made by system designers rather than a strict requirement in every case.

### Clock Synchronization Across Distributed Systems

In systems with multiple onboard computers or processing units (common in more complex AMRs with separate perception and control compute), each unit's system clock must itself be synchronized to a common reference, since even perfectly timestamped sensor data becomes meaningless for fusion if two computers' clocks disagree about what time it currently is.

| Approach | Description |
| --- | --- |
| Network Time Protocol (NTP) | Widely available, general-purpose network clock synchronization; achieves millisecond-level accuracy, generally sufficient for lower-precision applications |
| Precision Time Protocol (PTP) | Higher-accuracy alternative (sub-microsecond) suited to applications requiring tighter synchronization, such as hardware-triggered multi-camera systems |
| GPS-disciplined clocks | Uses GNSS timing signals (which are themselves extremely precise) as a common reference for synchronizing multiple independent systems, useful in outdoor AMR deployments already equipped with GNSS |

In ROS-based systems specifically, the `/clock` topic mechanism allows all nodes across a distributed system to synchronize to a single logical time source (particularly important when using simulated time, e.g., during playback of recorded sensor data logs, where wall-clock time and simulated/logged time may diverge).

### Diagnosing Timing-Related Fusion Issues

**Key Points**

- Symptoms of timing problems are often non-specific: generally degraded fusion accuracy, intermittent instability correlated with robot speed or angular velocity (since faster motion amplifies the spatial consequence of a given timing error), or accuracy that varies with sensor update rate mismatches.
- A useful diagnostic technique involves deliberately introducing a known, controlled timing offset into a sensor's data (in a simulated or logged/replayed dataset) and observing how sensitively fusion accuracy degrades — this helps characterize how tolerant a given fusion architecture actually is to a given sensor's realistic timing uncertainty.
- Comparing fusion output against an independent, precisely time-synchronized ground-truth reference system (e.g., a motion capture system with hardware-synchronized timestamps) is a standard validation technique for identifying and quantifying timing-related fusion degradation that might not otherwise be obvious from the fused output alone.

### Practical Recommendations

- Prefer hardware-level timestamping and synchronization (trigger signals, PTP) wherever available and practical, since these fundamentally avoid the uncertainty introduced by software/OS-level processing delays.
- Explicitly characterize and, where necessary, calibrate the latency of each sensor's data pipeline, rather than assuming timestamps directly reflect the true physical measurement instant.
- Ensure the fusion architecture's buffering and out-of-order handling capability is matched to the actual latency characteristics of the slowest sensor being fused, rather than assuming a fixed, uniform latency across all sensors.
- Validate overall system timing accuracy against an independent, high-precision ground-truth reference during system commissioning, rather than relying solely on individual sensor datasheet specifications.

### Common Failure Modes

- **Assuming all sensors share a common, negligible latency**: treating every sensor's reported timestamp as equally trustworthy and instantaneous, when in practice different sensors (particularly camera-based pipelines) can have substantially different and non-negligible processing latency.
- **Naive nearest-timestamp pairing**: associating measurements from different sensors based simply on which timestamps happen to be closest in the arrival buffer, rather than properly interpolating or accounting for known latency offsets.
- **Insufficient buffer window causing dropped late measurements**: a fusion architecture that discards any measurement arriving after a too-short buffer window silently loses potentially valuable information from higher-latency sensors.
- **Clock drift over long missions**: independent hardware clocks that are not periodically re-synchronized can drift apart over extended operation, introducing timing error that grows over the duration of a long-running mission even if initially well-synchronized.
- **Diagnosing timing issues as sensor noise or bias instead**: because timing-related degradation can resemble generally poor sensor quality, teams sometimes misattribute a timing problem to sensor noise characteristics or bias, leading to ineffective mitigation efforts (e.g., re-tuning noise covariances) that fail to address the actual root cause.

**Related Topics**

- Sensor fusion architectures
- Sensor fusion principles
- Extended Kalman Filter (EKF) state buffering for delayed measurements
- Stereo vision systems (hardware-triggered synchronization)
- Bias estimation and calibration
- ROS time synchronization and the `/clock` topic
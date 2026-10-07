## Time Synchronization Across Sensor Streams


### Overview

Multi-sensor fusion assumes measurements can be correctly related to a common timeline — that a camera frame timestamped $t$ and an IMU sample timestamped $t$ actually correspond to the same physical instant. In practice, sensors run on independent clocks, sample at different rates, and incur variable processing/transmission latency, so achieving this common timeline requires explicit time synchronization. Uncorrected temporal misalignment introduces systematic error that behaves identically to a calibration error — it does not average out with more data — making time synchronization as fundamental to fusion accuracy as the spatial (extrinsic) calibration covered under camera and LiDAR fusion techniques and the uncertainty-propagation consistency covered under uncertainty representation and propagation.

### Sources of Temporal Misalignment

- **Clock offset**: each sensor (or its driver/interface board) may run on its own clock with a constant or slowly-drifting offset relative to other sensors' clocks or the host system clock.
- **Clock drift**: independent oscillators run at slightly different rates, so even an initially-synchronized offset grows over time without correction.
- **Fixed processing/transmission latency**: sensor data undergoes internal processing (e.g., image sensor readout, ISP pipeline, driver buffering, network/bus transmission) before a timestamp is assigned, introducing a latency between the physical event and the recorded timestamp — this latency may differ substantially between sensor types (e.g., camera ISP pipelines often introduce tens of milliseconds of latency versus near-instantaneous IMU sampling).
- **Variable/jittered latency**: unlike fixed latency (which can in principle be calibrated out as a constant offset), jitter (latency variance) cannot be fully corrected by a single offset parameter and represents an irreducible source of timing uncertainty unless directly measured per-sample.
- **Rolling shutter**: for CMOS rolling-shutter cameras, different rows of a single "frame" are actually captured at slightly different times as the sensor scans, meaning a single timestamp for the whole frame is itself an approximation — distinct from but compounding standard latency/offset issues, and specifically relevant to fast rotational motion.

### Hardware-Level Synchronization

The most robust synchronization approach eliminates the problem at the source, coordinating sensor sampling directly in hardware rather than correcting for misalignment after the fact in software.

- **Hardware triggering**: a shared trigger signal (e.g., a pulse generator) simultaneously initiates capture across multiple sensors (e.g., triggering both a camera's exposure and a LiDAR's scan start), ensuring their nominal capture times are tightly aligned by design rather than by post-hoc estimation.
- **PTP (Precision Time Protocol, IEEE 1588)**: a network protocol that synchronizes clocks across networked devices (e.g., Ethernet-connected sensors) to sub-microsecond accuracy via a master-slave clock exchange, commonly used in modern automotive and robotics sensor suites (Ethernet-based cameras, LiDAR) where sensors support network-level time synchronization.
- **GPS/GNSS pulse-per-second (PPS)**: outdoor systems with GPS receivers can use the GPS-derived PPS signal as a common, globally-referenced hardware time base to synchronize multiple sensors' onboard clocks against a shared absolute reference.
- **Trade-off**: hardware synchronization provides the tightest achievable alignment but requires sensors with the necessary hardware support (trigger inputs, PTP-capable network interfaces, GPS disciplined oscillators) and additional wiring/infrastructure — not always available, especially with consumer-grade or legacy sensors.

### Software-Level Synchronization

When hardware synchronization is unavailable or insufficient, software techniques estimate and correct temporal misalignment from the data itself.

#### Fixed Time-Offset Calibration

If the temporal offset between two sensor streams is approximately constant (fixed latency, no significant clock drift), it can be estimated once (offline calibration) and applied as a constant correction — e.g., shifting IMU timestamps by a fixed offset to align with camera timestamps, determined by cross-correlating a known motion pattern observed independently by both sensors (e.g., correlating IMU-derived angular velocity against visually-estimated angular velocity during a calibration motion).

#### Online Time-Offset Estimation

For systems where the offset drifts over time or where fixed calibration is insufficiently accurate, the time offset itself can be treated as an additional state variable, jointly estimated within the fusion estimator (filter or factor graph) alongside the primary state — directly extending the "online calibration as optimizable state" pattern already introduced for extrinsic calibration under multi sensor fusion architectures and camera and LiDAR fusion techniques, applied here to the temporal dimension. This allows the estimator to continuously correct for slow drift or imperfect initial calibration without requiring a separate offline recalibration procedure.

#### Interpolation and Resampling

Since sensors typically sample at different rates (e.g., 1000 Hz IMU vs. 30 Hz camera vs. 10 Hz LiDAR), fusing measurements at a common set of time instants often requires interpolating lower-rate or asynchronous streams to align with reference timestamps — e.g., linear interpolation for smoothly-varying signals, or spherical linear interpolation (SLERP) for orientation quaternions, which correctly interpolates on the rotation manifold rather than naively averaging quaternion components (connecting to the manifold-representation considerations from uncertainty representation and propagation).

#### IMU Preintegration as an Implicit Synchronization Mechanism

As introduced under visual inertial fusion systems, IMU preintegration between camera keyframes inherently handles the rate mismatch between high-rate IMU and lower-rate camera sampling by integrating all IMU samples within each inter-keyframe interval into a single relative-motion factor — this sidesteps the need to interpolate the IMU stream down to camera-frame timestamps, instead using every available IMU sample at its native timing.

### Timestamping Strategies

Where in the pipeline a timestamp is assigned significantly affects synchronization quality:

- **Trigger-time timestamping**: timestamp assigned at the moment of physical sensing (e.g., camera exposure start), the most accurate reference point but requires hardware support to capture precisely.
- **Arrival-time timestamping**: timestamp assigned when data arrives at the processing host (e.g., over USB/Ethernet), simplest to implement but conflates sensing time with transmission/processing latency, introducing systematic timing bias that grows with transmission distance/complexity.
- **Driver-corrected timestamping**: some sensor drivers apply a known, calibrated latency correction to arrival timestamps to better approximate true sensing time — a middle ground between raw arrival timestamping and full hardware triggering.

### Comparative Table

| Approach | Alignment Accuracy | Hardware Requirement | Handles Drift | Typical Use |
| --- | --- | --- | --- | --- |
| Hardware trigger | Highest (sub-ms to µs) | Trigger-capable sensors + wiring | N/A (aligned at capture) | Automotive/production sensor rigs |
| PTP (IEEE 1588) | Very high (sub-µs over network) | PTP-capable network sensors | Continuously corrected | Ethernet-based multi-sensor systems |
| GPS PPS | High, globally referenced | GPS-disciplined sensor clocks | Continuously corrected | Outdoor multi-vehicle/multi-sensor systems |
| Fixed offline offset calibration | Moderate | None beyond standard sensors | No (assumes constant offset) | Simpler systems, stable platforms |
| Online offset estimation | Moderate-high, adaptive | None beyond standard sensors | Yes | Research/production factor-graph systems |
| Arrival-time timestamping only | Lowest | None | No | Prototyping, non-critical applications |

### Illustration: Sensor Timeline Alignment (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.tick { stroke: #2c5282; stroke-width: 2; }
.tickb { stroke: #9c4221; stroke-width: 2; }
.axis { stroke: #4a5568; stroke-width: 2; }
.offset { stroke: #c53030; stroke-width: 2; stroke-dasharray: 5,4; fill: none; }
\</style\>
<text x="220" y="20" class="title">Sensor Timeline Misalignment (svg_diagram)</text>

<text x="30" y="60" class="txt">IMU (200 Hz, true time)</text>

<line x1="30" y1="80" x2="850" y2="80" class="axis" />

<line x1="60" y1="70" x2="60" y2="90" class="tick" />

<line x1="100" y1="70" x2="100" y2="90" class="tick" />

<line x1="140" y1="70" x2="140" y2="90" class="tick" />

<line x1="180" y1="70" x2="180" y2="90" class="tick" />

<line x1="220" y1="70" x2="220" y2="90" class="tick" />

<text x="30" y="150" class="txt">Camera (30 Hz, arrival-timestamped)</text>

<line x1="30" y1="170" x2="850" y2="170" class="axis" />

<line x1="220" y1="160" x2="220" y2="180" class="tickb" />

<text x="205" y="200" class="txt">recorded t=220</text>

<line x1="140" y1="80" x2="140" y2="170" class="offset" />
<text x="150" y="130" class="txt" fill="#c53030">true capture t=140</text>
<text x="150" y="145" class="txt" fill="#c53030">latency + jitter offset</text>

<text x="30" y="250" class="txt">Without correction, the camera event is misassigned to IMU sample at t=220 instead of t=140,</text>

<text x="30" y="265" class="txt">introducing systematic error proportional to the uncorrected latency.</text>

</svg>

### Mermaid Diagram: Time Synchronization Strategy Selection

```mermaid
flowchart TD
    A[Multi-sensor timing alignment need] --> B{Hardware trigger/PTP/GPS-PPS support available?}
    B -->|Yes| C[Use hardware synchronization - highest accuracy]
    B -->|No| D{Temporal offset expected constant over time?}
    D -->|Yes, stable platform| E[Offline fixed offset calibration]
    D -->|No, drifts or uncertain| F[Online time-offset estimation as optimizable state]
    A --> G{Sensor rates significantly mismatched?}
    G -->|Yes| H{Signal type}
    H -->|Smooth scalar/vector| I[Linear interpolation to common timestamps]
    H -->|Orientation/rotation| J[SLERP interpolation on manifold]
    H -->|High-rate IMU into lower-rate keyframes| K[IMU preintegration - avoids explicit interpolation]
    A --> L{Rolling-shutter camera with fast rotation expected?}
    L -->|Yes| M[Model per-row capture time or use global-shutter sensor]
    L -->|No| N[Single frame timestamp sufficient]
```

### Practical Example: Estimating and Correcting Camera-IMU Time Offset

**Scenario**: A visual-inertial system (as in visual inertial fusion systems) exhibits degraded tracking accuracy during fast motion, suspected to stem from an uncalibrated camera-IMU time offset.

1. **Hypothesis test**: perform a calibration motion (e.g., rapid back-and-forth rotation) while recording both IMU angular velocity and camera-derived angular velocity (estimated from feature tracking or optical flow).
2. **Cross-correlation**: compute the cross-correlation between the two angular velocity signals across a range of candidate time shifts; the shift that maximizes correlation is the estimated fixed time offset between the two sensor streams.
3. **Apply correction**: shift camera (or IMU) timestamps by the estimated offset in the fusion pipeline's preprocessing stage, or initialize the online time-offset state (if the estimator supports it) with this value as a starting point for continued refinement.
4. **Validate**: repeat the fast-motion test after correction; substantially improved consistency between IMU-predicted and visually-observed motion (reduced residuals in the fusion estimator) confirms the offset was a significant contributor to the original tracking degradation.
5. **Ongoing refinement**: if the platform is expected to experience thermal cycling or other conditions that could shift the offset over the deployment's lifetime, enabling online time-offset estimation (rather than relying solely on the one-time calibration) provides continued correction without requiring periodic manual recalibration.

### Common Pitfalls

- **Conflating clock offset with jitter**: a fixed-offset correction only addresses constant latency; if the actual latency varies sample-to-sample (jitter), a single correction cannot fully resolve the misalignment, and the residual jitter remains an irreducible timing uncertainty that should be reflected in the fusion estimator's measurement noise model rather than assumed away. [Inference — the practical significance of residual jitter depends on its magnitude relative to the platform's motion dynamics]
- **Ignoring rolling-shutter effects during fast rotation**: treating a rolling-shutter camera's frame as instantaneously captured at a single timestamp introduces geometric distortion proportional to angular velocity during the frame's readout period; this compounds with, but is distinct from, standard inter-sensor time-offset error, and is easy to overlook since it doesn't manifest during slow, careful testing but appears under fast real-world motion.
- **Arrival-time-only timestamping in early prototyping**: relying solely on host-arrival timestamps (without any latency correction) can work adequately for slow, low-precision applications but introduces increasingly significant systematic error as required accuracy or platform dynamics increase — a common source of "it worked in the lab but degrades in the field" symptoms when unaccounted-for latency becomes proportionally significant relative to faster real-world motion.
- **Assuming synchronization is solved by calibration alone**: even well-calibrated fixed offsets can degrade over a deployment's lifetime due to thermal effects, driver updates, or hardware aging; systems intended for long-term deployment benefit from online estimation or periodic recalibration rather than treating time synchronization as a one-time setup step.

### Related Topics

- Multi sensor fusion architectures and visual inertial fusion systems (where uncorrected time offset directly degrades fusion accuracy)
- Camera and LiDAR fusion techniques (the spatial/extrinsic calibration analogue to this topic's temporal calibration)
- Uncertainty representation and propagation (how residual timing jitter should be reflected in measurement noise models)
- IMU preintegration (as an implicit mitigation for rate-mismatch synchronization)
- Rolling-shutter camera modeling and correction
- Distributed systems clock synchronization protocols (PTP/NTP) as applied to robotics sensor networks
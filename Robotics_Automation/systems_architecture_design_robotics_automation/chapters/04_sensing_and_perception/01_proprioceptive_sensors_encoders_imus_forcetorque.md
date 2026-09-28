## Proprioceptive Sensors (Encoders, IMUs, Force/Torque)


### Definition and Scope

Proprioceptive sensors measure a robot's internal state — joint position, velocity, orientation, acceleration, and interaction forces — as opposed to exteroceptive sensors, which measure the external environment (cameras, LiDAR, range finders). Proprioception is the foundation of closed-loop motion control, state estimation, and force-aware manipulation.

**Key Points**

- Proprioceptive sensors close the control loop internally: they report what the robot's own body is doing, not what is around it
- The three dominant categories are position/velocity sensors (encoders), inertial sensors (IMUs), and interaction-force sensors (force/torque sensors)
- Sensor fusion across these categories (e.g., encoder + IMU, or F/T + joint torque estimation) is standard practice because each sensor type has distinct failure modes and noise characteristics

---

### 1. Encoders

#### 1.1 Incremental Encoders

An incremental encoder outputs a pulse train as a shaft rotates, from which relative position and direction can be derived, but not absolute position on power-up.

- **Optical Incremental Encoders:** A patterned disk interrupts a light beam between an LED and photodetector pair, producing quadrature output (channels A and B, phase-shifted 90°).
- **Quadrature Decoding:** The relative phase of A and B determines direction of rotation; edge-counting on both channels (4x decoding) multiplies the effective resolution by four relative to the raw line count.
- **Index Pulse (Z channel):** A third channel producing one pulse per revolution, used to establish a reference position after power-up (homing).

Resolution is expressed in pulses per revolution (PPR) or counts per revolution (CPR after 4x decoding). Angular resolution:

$$\Delta\theta = \frac{360°}{\text{CPR}}$$

#### 1.2 Absolute Encoders

Absolute encoders output a unique code for every shaft position, eliminating the need for homing.

- **Single-Turn Absolute:** Gray-coded or binary-coded disk pattern gives an unambiguous position within one revolution.
- **Multi-Turn Absolute:** Adds a geared or battery-backed counting mechanism (or, in modern designs, a Wiegand-effect energy-harvesting sensor) to track full revolutions without external power, critical for robotic joints that must retain position through power cycles.
- **Magnetic Absolute Encoders:** Use a Hall-effect or magnetoresistive sensor array reading a rotating magnet's field angle; lower cost and more robust to dust/vibration than optical designs, at the cost of somewhat lower resolution and susceptibility to external magnetic interference.

#### 1.3 Linear Encoders

Same principles (incremental/absolute, optical/magnetic) applied to linear displacement using a linear scale or magnetic tape instead of a rotary disk; used in linear actuators, gantries, and CNC-style motion stages.

#### 1.4 Encoder Placement and Kinematic Error

- **Motor-Side (Pre-Gearbox) Encoders:** Higher resolution per motor revolution but do not capture gearbox backlash, belt slip, or shaft compliance — the reported joint position can diverge from true joint position.
- **Load-Side (Post-Gearbox / Joint) Encoders:** Directly measure true joint position, capturing backlash and compliance effects, but at lower native resolution relative to motor speed.
- **Dual-Encoder (Motor + Load) Configurations:** Common in precision robotics; the discrepancy between the two readings can be used to estimate transmission compliance/backlash or as a feedback signal for series elastic actuation.

**Example**

A magnetic absolute rotary encoder (e.g., AS5048A-class device) reports a 14-bit angle (16384 counts/revolution) over SPI. On power-up, the controller reads the absolute angle register directly — no homing routine is required, unlike an incremental encoder, which would need a index-pulse search or mechanical hard-stop calibration first.

---

### 2. Inertial Measurement Units (IMUs)

#### 2.1 Core Components

A standard IMU combines:

- **3-axis accelerometer:** Measures specific force (proper acceleration including the reaction to gravity) along three orthogonal axes, typically via MEMS capacitive or piezoresistive sensing elements.
- **3-axis gyroscope:** Measures angular rate about three orthogonal axes, typically via MEMS Coriolis-effect vibrating structures.
- **3-axis magnetometer (optional, forming a 9-DOF "AHRS"):** Measures local magnetic field vector, used to correct yaw drift that accelerometer/gyroscope fusion alone cannot resolve (gravity provides no yaw reference).

#### 2.2 Error Characteristics

- **Accelerometer bias and scale-factor error:** Static offset and gain error, typically calibrated via multi-position static calibration against known gravity vectors.
- **Gyroscope bias drift:** Slowly varying zero-rate offset that integrates into unbounded orientation error over time if uncorrected — the central motivation for sensor fusion with accelerometer/magnetometer references.
- **Allan Variance:** The standard characterization tool for MEMS gyroscope/accelerometer noise, decomposing total noise into angle random walk, bias instability, and rate random walk components as a function of averaging time.

#### 2.3 Orientation Estimation (Sensor Fusion)

Because gyroscope-only integration drifts and accelerometer-only tilt estimation is corrupted by linear acceleration during motion, orientation estimation fuses both:

- **Complementary Filter:** A computationally lightweight fusion scheme that high-pass filters the gyroscope-integrated angle (trusting it for fast dynamics) and low-pass filters the accelerometer-derived tilt angle (trusting it for long-term stability), summing the two:

$$\hat{\theta}_k = \alpha(\hat{\theta}_{k-1} + \omega_k \Delta t) + (1-\alpha)\theta_{\text{accel}}$$

where $\alpha$ (close to but less than 1) sets the crossover frequency between trusting the gyroscope and trusting the accelerometer.

- **Extended Kalman Filter (EKF) / Madgwick / Mahony Filters:** More rigorous probabilistic (EKF) or gradient-descent-based (Madgwick) fusion approaches that explicitly model sensor noise covariance and produce a full orientation quaternion or rotation matrix estimate, generally outperforming the complementary filter in accuracy at higher computational cost.

**Key Points**

- Raw gyroscope integration alone always drifts; raw accelerometer tilt alone is corrupted during any non-gravity acceleration (e.g., cornering, vibration)
- Sensor fusion is not optional for usable orientation estimates in a moving robot — it is the standard architecture
- Magnetometer-based yaw correction is itself vulnerable to local magnetic interference (motors, ferrous structures), so many robotic systems instead derive yaw from wheel odometry or visual/LiDAR-based heading rather than magnetometer fusion

---

### 3. Force/Torque Sensors

#### 3.1 Strain-Gauge-Based F/T Sensors

The dominant architecture for 6-axis (3 force + 3 torque) wrist-mounted sensors: a compliant metal structure (commonly a cross-beam, Stewart-platform, or capacitive-plate design) instrumented with multiple strain gauge bridges. Applied wrench (force + torque) causes structural deformation measured as strain, and a calibration matrix maps raw strain-gauge voltages to the 6-DOF wrench:

$$\mathbf{W} = \mathbf{C} \cdot \mathbf{V}$$

where $\mathbf{W} = [F_x, F_y, F_z, T_x, T_y, T_z]^T$ is the wrench vector, $\mathbf{V}$ is the raw strain-gauge bridge voltage vector, and $\mathbf{C}$ is the sensor-specific calibration matrix determined during factory calibration against known reference loads.

#### 3.2 Joint Torque Sensing

- **Series Elastic Actuators (SEAs):** A known-stiffness elastic element (spring) is placed intentionally between the motor/gearbox output and the load; measuring the deflection across the elastic element (via a co-located encoder pair or strain gauge) yields joint torque via Hooke's law, $\tau = k\Delta\theta$, without requiring a dedicated in-line torque sensor.
- **Strain-Gauge Joint Torque Sensors:** Directly instrument the output shaft or a dedicated torsion flexure with strain gauges, providing stiffer (less compliant) torque sensing than SEAs at the cost of lower intrinsic force-control bandwidth and safety compliance.
- **Motor Current-Based Torque Estimation:** Indirect torque estimation from motor current, exploiting the approximately linear relationship between armature current and motor torque constant, $\tau_{motor} = K_t \cdot i$. Computationally free (no added sensor) but corrupted by friction, gearbox losses, and thermal drift in $K_t$, so it is generally only used as a coarse estimate rather than for precision force control. [Inference: accuracy is highly gearbox- and friction-model-dependent and varies significantly across hardware]

#### 3.3 Tactile / Contact Force Sensing

Distinct from wrist-mounted F/T sensors, tactile sensors (capacitive arrays, piezoresistive skins, optical-based sensors like GelSight) measure distributed contact pressure at the point of contact (e.g., fingertip), complementing rather than replacing 6-axis wrist F/T sensing.

**Example**

A robotic arm performing a peg-in-hole insertion task mounts a 6-axis strain-gauge F/T sensor at the wrist. During insertion, lateral force components $F_x, F_y$ and torque components $T_x, T_y$ exceeding a threshold indicate misalignment; the controller uses this feedback to execute a compliant search/wiggle strategy (admittance control) rather than relying on position control alone, which would stall or damage the mechanism against a misaligned hole.

---

### 4. Sensor Fusion Architecture

```mermaid
flowchart TD
    A[Joint Encoders] --> D[State Estimator]
    B[IMU: Accel + Gyro + Mag] --> D
    C[Force/Torque Sensor] --> E[Interaction Controller]
    D --> F[Orientation / Position / Velocity Estimate]
    F --> G[Motion Controller]
    E --> G
    G --> H[Actuator Commands]
    H --> I[Robot Joints / Base]
    I --> A
    I --> B
    I --> C
```

---

### 5. Encoder Quadrature Decoding Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<title>Quadrature Encoder Channel A/B Timing (svg_diagram)</title>
<rect x="10" y="10" width="680" height="240" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Quadrature Encoder Timing (svg_diagram)</text>

<text x="40" y="90" font-size="13" font-family="sans-serif">Ch A</text>

<polyline points="70,70 70,90 130,90 130,70 190,70 190,90 250,90 250,70 310,70 310,90 370,90 370,70 430,70 430,90 490,90 490,70 550,70 550,90 610,90 610,70 650,70" fill="none" stroke="`#1f6f9f`" stroke-width="2" />

<text x="40" y="150" font-size="13" font-family="sans-serif">Ch B</text>

<polyline points="100,130 100,150 160,150 160,130 220,130 220,150 280,150 280,130 340,130 340,150 400,150 400,130 460,130 460,150 520,150 520,130 580,130 580,150 640,150" fill="none" stroke="`#d9534f`" stroke-width="2" />

<line x1="70" y1="190" x2="70" y2="200" stroke="#666666" stroke-width="1" />
<line x1="100" y1="190" x2="100" y2="200" stroke="#666666" stroke-width="1" />
<text x="85" y="215" font-size="11" text-anchor="middle" font-family="sans-serif">90° phase</text>
<text x="85" y="228" font-size="11" text-anchor="middle" font-family="sans-serif">shift</text>

<text x="350" y="245" font-size="12" text-anchor="middle" font-family="sans-serif">B leading A → one rotation direction; A leading B → opposite direction</text>

</svg>

---

### 6. Comparative Summary

| Sensor Type | Measures | Drift Behavior | Typical Use |
| --- | --- | --- | --- |
| Incremental encoder | Relative position/velocity | No drift, but loses reference on power loss | Joint position feedback (needs homing) |
| Absolute encoder | Absolute position | No drift, no homing needed | Joints requiring power-cycle-safe position |
| Gyroscope (alone) | Angular rate → integrated angle | Unbounded drift over time | Short-term high-bandwidth rotation sensing |
| Accelerometer (alone) | Specific force / static tilt | No long-term drift, corrupted by motion | Long-term tilt reference (static conditions) |
| 6-axis F/T sensor | Full wrench at mounting point | Thermal drift, requires periodic re-zeroing | Compliant manipulation, force control |
| Motor current torque estimate | Approximate joint torque | Friction/thermal-dependent bias | Coarse torque sensing, collision detection |

**Conclusion**

Proprioceptive sensing spans three complementary measurement domains — rotational/linear position (encoders), inertial state (IMUs), and interaction wrench (force/torque sensors) — each with distinct error structures that make single-sensor reliance insufficient for precise robotic control. Robust robotic systems combine these through sensor fusion (complementary filters, EKF, dual-encoder compliance estimation) to produce state estimates and force feedback that are more accurate and more robust to individual sensor failure modes than any single sensor alone.

**Related Topics**

- Extended Kalman Filter (EKF) and Madgwick filter implementation for orientation estimation
- Series Elastic Actuator (SEA) design and force-control bandwidth trade-offs
- Allan Variance analysis for MEMS IMU noise characterization
- Admittance vs. impedance control using F/T sensor feedback
- Sensor fusion architectures combining encoders, IMU, and visual odometry
- Calibration procedures for 6-axis strain-gauge F/T sensors
- Backlash and compliance estimation via dual motor/load-side encoders
- Tactile sensing technologies (capacitive arrays, GelSight, piezoresistive skins)
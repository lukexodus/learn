## Common Sensor Modalities: Encoders, IMUs, Force/Torque, Vision

### Overview

Encoders, inertial measurement units (IMUs), force/torque sensors, and vision systems are the four sensor modalities most commonly deployed across robotic systems, each supplying a distinct category of state information that closed-loop control and perception software depend on. These modalities correspond directly to the sensing hardware component of the electrical layer established when defining a robotic system, and their outputs are the raw inputs consumed by the perception and state-estimation stages of the software layer. Understanding each modality's physical operating principle, output characteristics, and failure modes is a prerequisite for both control system design and, in modular robotic systems, for specifying what sensing capability a given module interface must expose.

### Encoders

#### Definition and Characteristics

Encoders measure the angular or linear displacement (and, by differentiation, velocity) of a mechanical joint, providing the primary feedback signal for closed-loop position and velocity control.

**Key Points**

- **Incremental encoders**: Output a pulse train (commonly quadrature-encoded, using two channels offset in phase to determine direction) as the shaft rotates, giving relative displacement from a reference point; absolute position is only known after a homing or indexing procedure at startup.
- **Absolute encoders**: Output a unique digital code corresponding to the shaft's actual angular position, retaining position information across power cycles without requiring homing — at higher cost and complexity than incremental encoders.
- **Operating principles**: Optical encoders use a slotted disc and photodetector to generate pulses; magnetic encoders use a rotating magnet and a Hall-effect or magnetoresistive sensor; both are common in robotic joints, with magnetic encoders often preferred in dirty or vibration-prone environments due to greater robustness to contamination.
- **Resolution and its control implications**: Encoder resolution (pulses or counts per revolution) directly bounds the precision of position feedback and, since velocity is typically computed as a finite difference of position over time, low resolution or low sampling rate can introduce significant velocity-estimate noise, degrading closed-loop control performance derived from the manipulator equation of motion.

**Example**

A joint module's motor typically has an encoder mounted directly on the motor shaft (before the transmission), providing high-resolution but transmission-side-uncorrected position feedback; some designs add a second encoder on the output side (after the gearbox) specifically to measure and compensate for backlash and compliance in the transmission — a distinction directly relevant to the mechanical transmission concepts introduced when defining the mechanical layer.

### Inertial Measurement Units (IMUs)

#### Definition and Characteristics

An IMU combines accelerometers and gyroscopes (and frequently magnetometers) in a single package to measure a body's linear acceleration, angular velocity, and — through sensor fusion — its orientation relative to gravity and (with a magnetometer) magnetic north.

**Key Points**

- **Accelerometer**: Measures specific force (proper acceleration) along typically three orthogonal axes, including the constant 1g contribution from gravity when stationary — a property exploited to estimate static orientation (roll and pitch) but which also means raw accelerometer readings conflate gravity and true linear acceleration during motion.
- **Gyroscope**: Measures angular velocity about typically three orthogonal axes using MEMS (micro-electromechanical systems) Coriolis-effect designs in most modern robotic IMUs; gyroscope readings integrated over time give orientation but accumulate drift error without correction.
- **Magnetometer (optional)**: Measures the local magnetic field vector, providing an absolute heading reference (relative to magnetic north) that can correct gyroscope yaw drift — though it is susceptible to interference from nearby ferrous materials or electric currents, a particular concern near motor drivers and high-current wiring in the electrical layer.
- **Sensor fusion for orientation estimation**: Because no single IMU component alone gives reliable, drift-free orientation, IMU-based orientation estimation nearly always uses sensor fusion algorithms (complementary filters, or more rigorously, Kalman-filter variants) that combine the gyroscope's short-term accuracy with the accelerometer's (and magnetometer's) long-term, drift-free reference.

**Example**

A quadrotor drone's flight controller fuses gyroscope data (fast, accurate for short-term angular rate) with accelerometer data (slow-changing but drift-free gravity-vector reference) via a complementary or Kalman filter to estimate the vehicle's roll and pitch in real time — a canonical example of why IMU data is virtually never used in raw form for orientation-dependent control.

### Force/Torque Sensors

#### Definition and Characteristics

Force/torque (F/T) sensors measure the forces and torques (typically along and about three orthogonal axes, giving up to 6 total measured quantities) applied at a specific point in the mechanical structure — commonly the wrist of a manipulator, just proximal to the end-effector.

**Key Points**

- **Strain-gauge based F/T sensors**: The dominant technology, using a mechanically compliant structure instrumented with strain gauges whose resistance changes under load, from which the full force/torque vector is reconstructed via a calibration matrix relating strain-gauge outputs to applied loads.
- **Joint torque sensing**: An alternative or complementary approach places torque sensors (often also strain-gauge based) directly at each joint, providing per-joint torque feedback usable both for compliant control and as a cross-check against the torque commanded by the control system per the manipulator equation of motion.
- **Use in contact-rich tasks**: F/T sensing is essential for tasks requiring controlled contact force (assembly, polishing, human-robot physical interaction) where pure position control would either fail to make contact or apply excessive, potentially damaging force — motivating force control and impedance control strategies at the control-system-architecture level.
- **Noise and bandwidth trade-offs**: F/T sensors trade off measurement bandwidth against noise and resolution; the mechanically compliant sensing structure that enables force measurement also introduces some structural compliance into the overall mechanism, interacting with the rigid-body dynamics assumptions discussed in relation to equations of motion.

**Example**

A robotic arm performing a peg-in-hole assembly task uses wrist-mounted F/T sensing to detect contact force during insertion, allowing the control software to apply a compliant search strategy (small lateral force adjustments guided by measured contact forces) rather than relying on pure position control, which would stall or generate excessive force against misalignment.

### Vision Sensors

#### Definition and Characteristics

Vision sensors capture visual information about the environment, ranging from simple 2D monocular cameras to sophisticated depth-sensing and 3D perception systems, serving as the primary input to the perception stage of the software layer for tasks requiring spatial awareness beyond the robot's own joints.

**Key Points**

- **Monocular RGB cameras**: Capture 2D color images; widely used for object recognition, visual servoing, and scene classification, but cannot directly recover depth (distance to a point) from a single image without additional cues (known object size, motion parallax, or a learned depth-estimation model).
- **Stereo cameras**: Use two synchronized cameras with a known baseline separation to recover depth via triangulation, comparing corresponding points between the two images — computationally more demanding than monocular vision but providing genuine geometric depth without additional emitters.
- **Structured-light and time-of-flight depth cameras**: Structured-light sensors project a known pattern and infer depth from its distortion; time-of-flight sensors measure the round-trip time of emitted light to compute distance directly per pixel — both providing dense depth maps more directly than passive stereo, at the cost of sensitivity to ambient lighting (structured light) or limited range/resolution trade-offs (time-of-flight).
- **LiDAR**: Uses scanning or solid-state laser time-of-flight measurement to build a 3D point cloud of the environment, offering longer range and higher accuracy than most depth cameras, at higher cost and typically lower angular resolution for equivalent price points — commonly used for mobile robot localization and mapping rather than close-range manipulation tasks.

**Example**

A mobile robot navigating an indoor environment might combine a forward-facing LiDAR for long-range obstacle detection and mapping with a wrist- or gripper-mounted stereo or structured-light depth camera for close-range object recognition and grasp-pose estimation — illustrating how different vision sensor sub-types are frequently combined to cover complementary range and resolution requirements within a single robotic system.

### Comparison of Sensor Modalities

| Modality | Measures | Typical Update Rate | Primary Use | Key Limitation |
| --- | --- | --- | --- | --- |
| Encoder | Joint position/velocity | High (kHz range) | Closed-loop joint control | No direct load/force information |
| IMU | Linear acceleration, angular velocity, (heading) | High (100s of Hz to kHz) | Orientation and motion estimation | Drift (gyro), gravity/motion conflation (accel) |
| Force/Torque | Applied force and torque at a point | Moderate-high (100s of Hz to kHz) | Contact-force control, compliant manipulation | Adds structural compliance; noise/bandwidth trade-off |
| Vision (camera/LiDAR) | Scene appearance and/or geometry | Low-moderate (10s-100s of Hz) | Object recognition, mapping, navigation | Computationally intensive; lighting/range sensitivity |

### Illustration: Sensor Modalities Across a Robotic Arm

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="26" font-size="16" font-weight="bold" text-anchor="middle">Sensor Modalities on a Robotic Arm (svg_diagram)</text>

<rect x="60" y="280" width="100" height="60" rx="6" fill="#e9ecef" stroke="#495057" stroke-width="2" />
<text x="110" y="315" font-size="10" text-anchor="middle">Base / IMU</text>

<line x1="160" y1="300" x2="300" y2="230" stroke="#495057" stroke-width="10" stroke-linecap="round" />
<circle cx="160" cy="300" r="14" fill="#3b5bdb" />
<text x="160" y="345" font-size="9" text-anchor="middle" fill="#3b5bdb">Joint 1: Encoder</text>

<line x1="300" y1="230" x2="440" y2="160" stroke="#495057" stroke-width="10" stroke-linecap="round" />
<circle cx="300" cy="230" r="14" fill="#3b5bdb" />
<text x="300" y="205" font-size="9" text-anchor="middle" fill="#3b5bdb">Joint 2: Encoder</text>

<circle cx="440" cy="160" r="14" fill="#e8590c" />
<text x="440" y="135" font-size="9" text-anchor="middle" fill="#e8590c">Wrist: F/T Sensor</text>

<line x1="440" y1="160" x2="530" y2="120" stroke="#495057" stroke-width="8" stroke-linecap="round" />
<rect x="520" y="95" width="45" height="30" rx="4" fill="#0ca678" />
<text x="542" y="80" font-size="9" text-anchor="middle" fill="#0ca678">Gripper Cam</text>

<rect x="185" y="255" width="20" height="20" rx="3" fill="#7048e8" />
<text x="195" y="248" font-size="9" text-anchor="middle" fill="#7048e8">LiDAR</text>

<text x="350" y="370" font-size="10" text-anchor="middle" fill="#555">Each modality feeds a distinct role in perception and control</text>

</svg>

### Sensor Data Flow to Software Layer

```mermaid
flowchart TD
    A[Encoders] -->|"Joint position/velocity"| E["Low-level control loop
    (PID / computed-torque)"]
    B[IMU] -->|"Angular velocity, acceleration"| F["Orientation/state estimation
    (sensor fusion)"]
    C["Force/Torque Sensor"] -->|"Contact force/torque"| G["Force/impedance control"]
    D["Vision (camera/LiDAR)"] -->|"Images / point clouds"| H["Perception
    (object detection, mapping)"]
    F --> I["Overall state estimate"]
    H --> I
    E --> J["Actuator commands"]
    G --> J
    I --> J
```

### Relevance to Modular Robotic Design

**Key Points**

- In a modular robot, each sensor modality is a natural candidate for its own standardized sensor-module interface — an encoder as a built-in joint-module property, an F/T sensor as an optional wrist-module attachment, a vision sensor as a separately swappable module connected via a standardized bus, directly reflecting the plug-and-play sensor/actuator module concept in modular robot architecture.
- The choice of which sensing modalities to expose at which module boundary is itself a design decision with cost, weight, and bandwidth trade-offs (as summarized in the comparison table above) that must be resolved when defining a modular platform's sensor-module interface specification.

### Common Pitfalls

- **Treating raw sensor output as ground truth**: Using raw accelerometer or gyroscope readings directly for orientation without sensor fusion, or raw encoder counts without accounting for gearbox backlash, produces state estimates with significant, avoidable error.
- **Ignoring sensor bandwidth mismatches**: Combining a high-rate encoder feedback loop with a low-rate vision perception update without appropriate handling (e.g., separate control loops at different rates, or explicit state prediction between vision updates) can introduce control instability or lag.
- **Underestimating environmental sensitivity**: Magnetometers near motor current, vision sensors in variable or low lighting, and F/T sensors subjected to thermal drift are all susceptible to environment-induced error that purely nominal sensor specifications do not capture. [Inference] These environmental sensitivity issues are widely reported as a common source of field-deployment sensor performance falling short of laboratory-characterized specifications, though the magnitude varies substantially by specific sensor model and deployment environment.

### Conclusion

Encoders, IMUs, force/torque sensors, and vision systems each supply a distinct, complementary category of state information — joint-level kinematic feedback, body-level inertial state, contact-level force interaction, and environment-level spatial perception, respectively — that together give a robotic system the sensory basis for both closed-loop control and higher-level perception and planning. Selecting and combining these modalities appropriately, with awareness of each one's operating principles, bandwidth, and failure modes, is a prerequisite for effective control system design and is directly relevant to how sensing capability is partitioned across module interfaces in modular robotic architectures.

**Related Topics**

- Sensor fusion algorithms: complementary and Kalman filters
- Visual servoing and vision-based manipulation control
- Impedance and admittance control using force/torque feedback
- Encoder resolution, backlash compensation, and dual-encoder designs
- LiDAR-based simultaneous localization and mapping (SLAM)
- Sensor calibration procedures and drift characterization
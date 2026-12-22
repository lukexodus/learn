## Sensor Taxonomy: Proprioceptive and Exteroceptive


### Overview

Robot sensors are commonly classified along two orthogonal axes:

1. **What is measured**: the robot's own internal state (*proprioceptive*) or the surrounding environment (*exteroceptive*).
2. **How energy is used**: the sensor emits energy into the world and measures the reaction (*active*) or only receives ambient energy (*passive*).

The terms come from biology. Proprioception is the sense of body position and effort, such as knowing where your arm is with your eyes closed. Exteroception is the sensing of the external world through sight, hearing, and touch.

**Key Points**

- **Proprioceptive sensors** measure quantities internal to the robot body: joint angles, wheel rotation, motor current, body angular rate, battery voltage, and temperature.
- **Exteroceptive sensors** measure quantities about the environment: distances, images, surface contact, sound, and absolute position from external infrastructure.
- Proprioceptive data is high-rate, low-latency, and always available, but it **drifts** because errors accumulate when it is integrated.
- Exteroceptive data is lower-rate and sensitive to environmental conditions, but it provides **absolute or environment-relative references** that bound error.
- Robust architectures **fuse both classes**: proprioception drives the prediction step and exteroception corrects it.
- Some sensors are classification-ambiguous (magnetometer, wrist force/torque sensor, barometer). The class depends on what quantity the sensor is used to estimate.

### Classification Frame

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Helvetica, Arial, sans-serif">
<title>Proprioceptive vs Exteroceptive Sensor Taxonomy (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#222">Sensor Taxonomy (svg_diagram)</text>

<rect x="290" y="150" width="200" height="170" rx="14" fill="#eef2f7" stroke="#445" stroke-width="2" />
<text x="390" y="200" text-anchor="middle" font-size="15" font-weight="bold" fill="#223">Robot Body</text>
<text x="390" y="224" text-anchor="middle" font-size="12" fill="#334">State estimator</text>
<text x="390" y="242" text-anchor="middle" font-size="12" fill="#334">(pose, velocity, contact)</text>

<rect x="20" y="60" width="240" height="370" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="140" y="88" text-anchor="middle" font-size="15" font-weight="bold" fill="#1b5e20">Proprioceptive</text>
<text x="140" y="106" text-anchor="middle" font-size="11" fill="#2e7d32">Internal state</text>
<text x="40" y="140" font-size="12" fill="#222">• Rotary encoders</text>
<text x="40" y="164" font-size="12" fill="#222">• Resolvers / Hall sensors</text>
<text x="40" y="188" font-size="12" fill="#222">• Potentiometers</text>
<text x="40" y="212" font-size="12" fill="#222">• Gyroscope / Accelerometer</text>
<text x="40" y="236" font-size="12" fill="#222">• Motor current sensing</text>
<text x="40" y="260" font-size="12" fill="#222">• Joint torque sensors</text>
<text x="40" y="284" font-size="12" fill="#222">• Strain gauges (structure)</text>
<text x="40" y="308" font-size="12" fill="#222">• Limit switches</text>
<text x="40" y="332" font-size="12" fill="#222">• Temperature (motor, driver)</text>
<text x="40" y="356" font-size="12" fill="#222">• Battery voltage / current</text>
<text x="40" y="392" font-size="11" fill="#1b5e20">Strength: fast, always on</text>
<text x="40" y="410" font-size="11" fill="#1b5e20">Weakness: drift, no world frame</text>

<rect x="520" y="60" width="240" height="370" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="640" y="88" text-anchor="middle" font-size="15" font-weight="bold" fill="#0d47a1">Exteroceptive</text>
<text x="640" y="106" text-anchor="middle" font-size="11" fill="#1565c0">External environment</text>
<text x="540" y="140" font-size="12" fill="#222">• Cameras (mono / stereo / RGB-D)</text>
<text x="540" y="164" font-size="12" fill="#222">• LiDAR (2D / 3D)</text>
<text x="540" y="188" font-size="12" fill="#222">• Radar</text>
<text x="540" y="212" font-size="12" fill="#222">• Ultrasonic rangefinders</text>
<text x="540" y="236" font-size="12" fill="#222">• Time-of-flight / IR proximity</text>
<text x="540" y="260" font-size="12" fill="#222">• GNSS receivers</text>
<text x="540" y="284" font-size="12" fill="#222">• Tactile / skin sensors</text>
<text x="540" y="308" font-size="12" fill="#222">• Contact force/torque (tool)</text>
<text x="540" y="332" font-size="12" fill="#222">• Microphones</text>
<text x="540" y="356" font-size="12" fill="#222">• Gas / light / humidity sensors</text>
<text x="540" y="392" font-size="11" fill="#0d47a1">Strength: absolute / world reference</text>
<text x="540" y="410" font-size="11" fill="#0d47a1">Weakness: slower, environment-dependent</text>

<line x1="260" y1="235" x2="290" y2="235" stroke="#2e7d32" stroke-width="3" />
<polygon points="290,235 280,229 280,241" fill="#2e7d32" />
<line x1="520" y1="235" x2="490" y2="235" stroke="#1565c0" stroke-width="3" />
<polygon points="490,235 500,229 500,241" fill="#1565c0" />

<text x="390" y="350" text-anchor="middle" font-size="12" fill="#333">Predict (proprioceptive)</text>

<text x="390" y="368" text-anchor="middle" font-size="12" fill="#333">+ Correct (exteroceptive)</text>

</svg>

### Proprioceptive Sensors

Proprioceptive sensors answer: *"What is my body doing right now?"* Their measurements are expressed in the robot's own frames (joint space, body frame) and do not depend on the surroundings.

#### Position and Rotation Sensing

| Sensor | Measured Quantity | Output Type | Notes |
| --- | --- | --- | --- |
| Incremental encoder (optical/magnetic) | Relative angle | Quadrature A/B pulses (+ index) | Needs homing; resolution set by pulses per revolution |
| Absolute encoder | Absolute angle | SSI, BiSS-C, SPI, CAN, EtherCAT | No homing; multi-turn variants use gear-train or battery-backed counting |
| Resolver | Absolute angle (single turn) | Analog sin/cos, decoded by RDC | Rugged; tolerant of heat, vibration, and contamination |
| Hall-effect sensors | Coarse rotor position / commutation | Digital or analog | Standard in BLDC motor commutation |
| Potentiometer | Absolute angle or linear displacement | Analog voltage | Low cost; wear and noise limit lifetime |
| LVDT / linear encoder | Linear displacement | Analog or digital | Used in linear actuators and prismatic joints |
| Limit/home switches | Binary end-of-travel | Digital | Safety and homing reference |

**Encoder resolution.** For a quadrature encoder with $\text{PPR}$ pulses per revolution decoded in X4 mode, counts per revolution are $N = 4\,\text{PPR}$, and the angular resolution at the motor shaft is

$$\Delta\theta_{motor} = \frac{2\pi}{4\,\text{PPR}}$$

With a gearbox of reduction ratio $G$, the output-shaft resolution improves to

$$\Delta\theta_{out} = \frac{\Delta\theta_{motor}}{G}$$

Velocity can be estimated from counts $\Delta n$ over a sample period $\Delta t$ (the M-method, good at high speed) or by timing between edges (the T-method, good at low speed):

$$\omega \approx \frac{2\pi\,\Delta n}{N\,\Delta t}$$

#### Inertial Sensing (IMU)

An inertial measurement unit (IMU) typically combines a 3-axis gyroscope and a 3-axis accelerometer. The gyroscope measures angular rate and the accelerometer measures *specific force* (acceleration minus gravity, expressed in the body frame). Common simplified measurement models are:

$$\tilde{\omega}_b = \omega_b + b_g + n_g$$



$$\tilde{a}_b = R_{bw}\,(a_w - g_w) + b_a + n_a$$

where $b_g, b_a$ are slowly varying biases, $n_g, n_a$ are noise terms, $R_{bw}$ rotates world-frame vectors into the body frame, and $g_w$ is gravity in the world frame.

Integration makes the error growth explicit. A constant gyro bias produces a heading error that grows linearly, and a constant accelerometer bias produces a position error that grows quadratically:

$$\delta\theta(t) \approx b_g\,t \qquad\qquad \delta p(t) \approx \tfrac{1}{2}\,b_a\,t^2$$

This is why an IMU used alone cannot hold position for long, and why it needs an exteroceptive reference.

**Classification note.** A magnetometer measures Earth's magnetic field, which is an external quantity. Many sources group it with the IMU as proprioceptive-adjacent because it is used to estimate the robot's own heading, while strict definitions label it exteroceptive. This classification is convention-dependent.

#### Effort and Load Sensing

- **Motor current sensing** (shunt resistor, Hall-effect current sensor). For a brushed or field-oriented BLDC motor, torque is approximately proportional to current: $\tau \approx k_t\,i$. This gives a low-cost torque estimate that includes gearbox friction effects.
- **Joint torque sensors** (strain-gauge flexure or elastic element). These measure actual transmitted torque and are used in torque-controlled and collaborative arms and in series elastic actuators.
- **Strain gauges on structure.** These monitor deflection or load on links.
- **Series elastic actuator (SEA) deflection.** The spring deflection $\Delta\theta_s$ measured by encoders gives torque $\tau = k_s\,\Delta\theta_s$.

#### Health and Housekeeping Sensing

Motor winding temperature, driver temperature, and battery voltage, current, and state of charge are internal-state measurements. Some taxonomies label these *interoceptive* and keep proprioceptive for kinematic and dynamic state. Others fold them into proprioceptive. Both conventions are in use.

### Exteroceptive Sensors

Exteroceptive sensors answer: *"What is around me, and where am I relative to it?"* Their data is tied to the environment and so provides the reference that limits accumulated drift.

#### Range and Geometry Sensing

| Sensor | Principle | Typical Output | Active/Passive | Key Limitations |
| --- | --- | --- | --- | --- |
| 2D/3D LiDAR | Laser time-of-flight or phase shift | Range scans, point clouds | Active | Rain, fog, dust, and glass or mirrored surfaces degrade returns |
| Ultrasonic | Acoustic time-of-flight | Single range | Active | Wide beam, specular reflections, temperature-dependent speed of sound |
| IR proximity / ToF sensor | Reflected IR intensity or ToF | Short-range distance | Active | Surface reflectivity and ambient IR affect readings |
| Radar (FMCW) | RF reflection, Doppler | Range, velocity, angle | Active | Lower angular resolution; clutter and multipath |
| Structured light / active stereo RGB-D | Projected pattern | Depth image | Active | Sunlight interference outdoors, limited range |
| Passive stereo camera | Triangulation from disparity | Depth image | Passive | Needs texture and lighting; compute cost |

**Time-of-flight ranging.** For an optical or acoustic pulse with round-trip time $\Delta t$ and propagation speed $v$:

$$d = \frac{v\,\Delta t}{2}$$

For LiDAR, $v = c \approx 3\times10^{8}\ \text{m/s}$. For ultrasonic sensing in air, a standard approximation for speed of sound at temperature $T_C$ (in degrees Celsius) is

$$v \approx 331.3 + 0.606\,T_C \ \ \text{m/s}$$

so uncompensated temperature variation introduces a systematic range error.

**Stereo depth.** With focal length $f$ (pixels), baseline $B$, and disparity $d_p$:

$$Z = \frac{f\,B}{d_p}$$

Depth error grows quadratically with range, $\delta Z \approx \dfrac{Z^2}{f B}\,\delta d_p$, so stereo is most accurate at close range.

#### Vision

A pinhole camera model projects a 3D point $(X, Y, Z)$ in the camera frame to pixel coordinates:

$$u = f_x\,\frac{X}{Z} + c_x \qquad v = f_y\,\frac{Y}{Z} + c_y$$

Cameras supply dense, semantically rich data (object recognition, visual servoing, visual odometry) at the cost of sensitivity to illumination, motion blur, and compute load.

#### Global and Infrastructure-Based Positioning

- **GNSS** (GPS, Galileo, GLONASS, BeiDou) provides absolute position in a global frame and relies on signals from external satellites, which makes it exteroceptive. It degrades indoors, in urban canyons, and under canopy. RTK correction improves accuracy but needs a base station or correction service.
- **UWB, beacons, motion-capture systems, and fiducial markers** provide absolute or infrastructure-relative position.

#### Contact and Tactile Sensing

- **Tactile skins and fingertip sensors** (capacitive, piezoresistive, optical/vision-based) measure contact location, pressure distribution, and slip.
- **Wrist or tool force/torque (F/T) sensors** measure forces at the interface with the environment. When used to detect contact and manipulate objects, they behave as exteroceptive sensors. When used to infer the robot's own loading (payload estimation, collision detection of its own links), they can be treated as proprioceptive.
- **Bumpers and whiskers** give binary or analog contact detection.

#### Other Environmental Sensing

Microphones (sound localization, speech), barometers (altitude, which may be treated as exteroceptive since it senses ambient pressure), gas and chemical sensors, light and color sensors, and humidity sensors.

### Active vs Passive: The Second Axis

|  | Proprioceptive | Exteroceptive |
| --- | --- | --- |
| **Passive** (receives ambient energy or measures without emitting) | Encoders (self-contained), gyroscope, accelerometer, strain gauge | Camera, microphone, passive stereo, GNSS receiver |
| **Active** (emits energy and measures response) | Optical encoder LED (internal, usually not considered when classifying) | LiDAR, radar, ultrasonic, structured-light depth, IR ToF |

Active sensors give controlled, repeatable measurements and work in darkness, but they consume more power and can interfere with each other (multiple ultrasonic or LiDAR units cross-talking). Passive sensors are low power and non-intrusive but depend on ambient conditions.

### Comparative Characteristics

| Property | Proprioceptive | Exteroceptive |
| --- | --- | --- |
| Reference frame | Body / joint space | World / environment-relative |
| Typical update rate | High (hundreds of Hz to tens of kHz) | Lower (roughly 10 to 100 Hz for many range and vision sensors) |
| Latency | Low | Moderate (processing, transfer) |
| Error behavior | Accumulates under integration (drift) | Bounded per measurement, but may have outliers |
| Environmental sensitivity | Low | High (lighting, weather, surface properties) |
| Availability | Always | Can be occluded, blinded, or unavailable |
| Primary use | Control loops, dead reckoning, prediction | Mapping, localization, perception, obstacle avoidance |

Typical rate ranges depend on the specific hardware and are indicative only.

### Error Growth and Why Fusion Is Needed

**Dead reckoning with wheel odometry.** For a differential-drive robot with wheel radius $r$ and wheel separation $b$, encoder-derived wheel arc lengths are $\Delta s_r = r\,\Delta\phi_r$ and $\Delta s_l = r\,\Delta\phi_l$. Then

$$\Delta s = \frac{\Delta s_r + \Delta s_l}{2} \qquad \Delta\theta = \frac{\Delta s_r - \Delta s_l}{b}$$



$$x_{k+1} = x_k + \Delta s\cos\!\left(\theta_k + \tfrac{\Delta\theta}{2}\right)$$



$$y_{k+1} = y_k + \Delta s\sin\!\left(\theta_k + \tfrac{\Delta\theta}{2}\right)$$



$$\theta_{k+1} = \theta_k + \Delta\theta$$

Systematic errors (wheel diameter mismatch, wheelbase uncertainty) and non-systematic errors (slip, uneven floors) accumulate without bound, and heading error in particular causes lateral position error that grows with distance traveled.

**Complementary filter (minimal fusion).** Fuse gyro-integrated heading (smooth, drifting) with an absolute heading measurement $\theta_{meas}$ (noisy, non-drifting):

$$\hat{\theta}_k = \alpha\left(\hat{\theta}_{k-1} + \omega_k\,\Delta t\right) + (1-\alpha)\,\theta_{meas,k}, \qquad \alpha \in [0,1)$$

**Kalman filter structure.** Proprioceptive inputs $u_k$ drive the prediction, and exteroceptive measurements $z_k$ drive the update. As a refresher, the (extended) Kalman filter is a recursive estimator that maintains a state estimate $\hat{x}$ and covariance $P$:

$$\hat{x}_{k|k-1} = f(\hat{x}_{k-1|k-1}, u_k) \qquad P_{k|k-1} = F_k P_{k-1|k-1} F_k^{T} + Q_k$$



$$K_k = P_{k|k-1} H_k^{T}\left(H_k P_{k|k-1} H_k^{T} + R_k\right)^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k\left(z_k - h(\hat{x}_{k|k-1})\right) \qquad P_{k|k} = (I - K_k H_k)\,P_{k|k-1}$$

Between exteroceptive updates, $P$ grows through $Q_k$ (drift). Each exteroceptive update shrinks it.

```mermaid
flowchart LR
    subgraph PROP["Proprioceptive (high rate)"]
        ENC["Wheel / joint encoders"]
        IMU["IMU: gyro + accel"]
        CUR["Motor current"]
    end
    subgraph EXT["Exteroceptive (lower rate)"]
        LID["LiDAR"]
        CAM["Camera"]
        GNSS["GNSS"]
    end
    ENC --> PRED["Prediction step: motion model"]
    IMU --> PRED
    CUR --> CTRL["Low-level control loops"]
    ENC --> CTRL
    PRED --> EST["State estimator"]
    LID --> UPD["Correction step: measurement update"]
    CAM --> UPD
    GNSS --> UPD
    UPD --> EST
    EST --> PLAN["Planning and navigation"]
    EST --> CTRL
```

### Example: Encoder Odometry Corrected by an Absolute Heading Reference

The following Python sketch shows a proprioceptive dead-reckoning loop (encoders and gyro) that is periodically corrected by an exteroceptive heading fix (for example, from a scan-matching result or a magnetometer-derived heading).

```python
import math

class PoseEstimator:
    def __init__(self, wheel_radius, wheel_base, alpha=0.98):
        self.r = wheel_radius      # m
        self.b = wheel_base        # m
        self.alpha = alpha         # trust in gyro-integrated heading
        self.x = self.y = self.theta = 0.0

    @staticmethod
    def wrap(a):
        return math.atan2(math.sin(a), math.cos(a))

    def predict(self, dphi_l, dphi_r, gyro_z, dt):
        """Proprioceptive step: encoder deltas (rad) + gyro rate (rad/s)."""
        ds_l = self.r * dphi_l
        ds_r = self.r * dphi_r
        ds = 0.5 * (ds_l + ds_r)

        dtheta_enc = (ds_r - ds_l) / self.b
        dtheta_gyro = gyro_z * dt

        # Blend encoder and gyro heading increments
        dtheta = self.alpha * dtheta_gyro + (1.0 - self.alpha) * dtheta_enc

        self.x += ds * math.cos(self.theta + 0.5 * dtheta)
        self.y += ds * math.sin(self.theta + 0.5 * dtheta)
        self.theta = self.wrap(self.theta + dtheta)

    def correct_heading(self, theta_meas, gain=0.1):
        """Exteroceptive step: absolute heading fix pulls estimate back."""
        err = self.wrap(theta_meas - self.theta)
        self.theta = self.wrap(self.theta + gain * err)


est = PoseEstimator(wheel_radius=0.05, wheel_base=0.30)

# 100 Hz proprioceptive loop, 5 Hz exteroceptive correction
dt = 0.01
for k in range(500):
    dphi_l, dphi_r = 0.020, 0.021          # example encoder deltas (rad)
    gyro_z = 0.034                          # example gyro rate (rad/s)
    est.predict(dphi_l, dphi_r, gyro_z, dt)

    if k % 20 == 0:                         # absolute heading arrives
        theta_meas = 0.15                   # example external heading (rad)
        est.correct_heading(theta_meas)

print(f"x={est.x:.3f} m, y={est.y:.3f} m, theta={est.theta:.3f} rad")
```

**Output**

The script prints a pose of the form `x=..., y=..., theta=...`. The exact numbers depend on the example inputs. The heading converges toward the externally supplied value instead of drifting with accumulated gyro and encoder error.

The structure to note is the split between a fast `predict` driven by proprioceptive data and a slow `correct_heading` driven by an exteroceptive reference. This is the same pattern a full EKF or factor-graph estimator follows.

### Design Considerations

#### Sensor Selection Workflow

1. Identify the state variables needed: joint position, joint torque, body velocity, global pose, obstacle map, contact state.
2. Assign each to the cheapest, fastest sensor that observes it directly. Use proprioceptive sensors for control-loop variables.
3. Identify what drifts. For each integrated quantity, specify an exteroceptive source or absolute reference to bound the error.
4. Check environmental envelope: lighting, dust, rain, reflective surfaces, EMI, temperature, vibration.
5. Plan redundancy for safety-critical measurements (dual-channel encoders, diverse sensing modalities).
6. Define time synchronization and extrinsic calibration for the fused sensor set.

#### Cross-Cutting Engineering Issues

- **Time synchronization.** Fusing a 1 kHz IMU with a 10 Hz LiDAR requires hardware timestamps or a common clock, and compensation for motion during a LiDAR sweep (motion distortion).
- **Extrinsic calibration.** The rigid transform between sensors, such as IMU-to-camera or LiDAR-to-base, must be known. Calibration error shows up as systematic fusion error.
- **Intrinsic calibration.** This covers camera lens distortion, IMU scale factor and axis misalignment, and encoder eccentricity.
- **Noise and bias modeling.** Use datasheet noise densities and Allan variance analysis for IMUs. In-run bias estimation is typically included in the filter state.
- **Failure modes and diagnostics.** Encoder signal loss, wheel slip, LiDAR blinding, GNSS multipath, and camera occlusion each need detection logic (innovation gating, plausibility checks, cross-sensor consistency).
- **Safety.** Proprioceptive channels often feed safety functions (speed monitoring, torque limits, safe-stop). Safety-rated components and redundancy architectures apply, and certification requirements vary by standard and application.
- **Interfaces.** Proprioceptive sensors typically use quadrature, SSI/BiSS, SPI, or fieldbus links to drives. Exteroceptive sensors typically use Ethernet, USB, CAN, MIPI-CSI, or serial links. Bandwidth and latency budgets differ significantly between the two classes.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Trusting wheel odometry on slippery or uneven ground | Large unobserved position error | Fuse IMU and an exteroceptive source; detect slip via current or IMU disagreement |
| Double-integrating raw accelerometer data | Rapid divergence | Use accelerometer for gravity-direction correction, not long-term position |
| Ignoring sensor time offsets | Inconsistent fused estimates, especially during fast motion | Hardware sync, timestamp calibration |
| Relying on a single exteroceptive modality | Total perception loss in its failure condition | Combine complementary modalities (LiDAR + camera + radar) |
| Treating motor current as clean torque | Friction, saturation, and temperature effects bias torque | Identify friction model; use a torque sensor where accuracy matters |
| Mislabeling dual-use sensors | Wrong assumptions about drift and availability | Classify by the quantity being estimated in each use |

**Conclusion**

Proprioceptive sensors give a robot fast, reliable knowledge of its own body and motion, and they form the basis for control and short-term state prediction. Exteroceptive sensors give the robot knowledge of the world and the absolute or relative references needed to bound accumulated error. The active/passive axis adds a second dimension that governs power, robustness, and interference behavior. A well-architected robot assigns each state variable to the right sensor class, models each sensor's error behavior, and fuses the classes so that each compensates for the other's weakness.

**Related Topics**

- Rotary and linear encoders: quadrature decoding, absolute protocols (SSI, BiSS-C)
- IMU characterization: Allan variance, calibration, bias estimation
- Wheel odometry models and systematic/non-systematic error calibration
- Sensor fusion: complementary filters, EKF, UKF, factor graphs
- Time synchronization and extrinsic/intrinsic calibration
- LiDAR and depth-camera principles and point-cloud preprocessing
- Visual and visual-inertial odometry
- Force/torque and tactile sensing for manipulation
- Collision detection using motor current and joint torque
- Sensor interfaces: fieldbus, Ethernet, CAN, SPI, MIPI-CSI
- Functional safety for sensing (redundancy, diagnostics)
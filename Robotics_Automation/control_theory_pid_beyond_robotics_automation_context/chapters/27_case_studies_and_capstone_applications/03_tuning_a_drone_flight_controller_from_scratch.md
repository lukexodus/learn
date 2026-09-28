## Tuning a Drone Flight Controller From Scratch

### Problem Definition

A multirotor drone (typically quadrotor) flight controller must stabilize an inherently unstable, underactuated rigid body in three-dimensional rotational space (roll, pitch, yaw) while also managing translational motion (altitude and horizontal position), using only differential motor thrust as the control input. Unlike the single-joint arm or the planar self-balancing robot discussed previously, this system involves full 3D attitude dynamics, cross-coupling between axes, and a control architecture almost universally built as a set of nested cascaded loops.

### System Overview and Control Hierarchy

```mermaid
flowchart TB
    A[Position Setpoint] --> B[Position Controller]
    B --> C[Velocity Setpoint]
    C --> D[Velocity Controller]
    D --> E[Attitude Setpoint: desired roll/pitch/thrust]
    E --> F[Attitude Controller]
    F --> G[Angular Rate Setpoint]
    G --> H[Rate Controller - innermost, fastest]
    H --> I[Motor Mixer]
    I --> J[Individual Motor ESC Commands]
    J --> K[Drone Physical Dynamics]
    K -->|IMU: gyro, accel| H
    K -->|Attitude estimate| F
    K -->|GPS/Vision velocity| D
    K -->|GPS/Vision position| B
```

**Key Points**

- This is a deeply nested cascaded architecture (extending the two-level cascading seen in the joint-control and self-balancing case studies to four levels): rate → attitude → velocity → position, each outer loop's output serving as the next inner loop's setpoint, with bandwidth decreasing substantially from innermost to outermost.
- The **rate loop** (also called the "inner loop" in flight-controller terminology, e.g., Betaflight/PX4/ArduPilot conventions) is the most critical and fastest loop, directly commanding motor differential thrust to track a desired angular velocity (roll rate, pitch rate, yaw rate) as measured by the gyroscope; nearly all practical drone tuning work concentrates here first.
- Not all applications require the outer velocity/position loops — many manually-piloted "acro mode" or racing drones operate with only the rate (and optionally attitude) loop active, leaving position-hold entirely to the human pilot.

### The Rate Loop: Core PID Design

**Key Points**

- The rate loop is, for each rotational axis (roll, pitch, yaw), fundamentally a PID controller acting on the error between commanded angular rate and gyro-measured angular rate, with output converted to differential motor thrust via the motor mixer.
- Roll and pitch axes are typically tuned with similar gains for symmetric multirotor frames (e.g., a standard "X" quadrotor), while the yaw axis, actuated through reactive motor torque (aerodynamic drag-based, rather than direct thrust vectoring) rather than differential thrust, generally requires substantially different (often lower-bandwidth) tuning due to its distinct actuation physics.

**Simplified Single-Axis Rate Loop Transfer Function**

Treating one rotational axis in isolation (roll, for example), with moment of inertia $I_{roll}$ and a motor/ESC response modeled as a first-order lag with time constant $\tau_m$:

$$\frac{\dot\phi(s)}{u(s)} = \frac{K_m}{I_{roll}\, s\,(\tau_m s + 1)}$$

where $u(s)$ is the commanded differential thrust and $K_m$ is a motor/mixer gain constant; the free integrator ($1/s$) arises because angular rate is one integration removed from applied torque, which itself integrates to angular position.

```python
import control as ct

I_roll = 0.002   # kg*m^2, illustrative
K_m = 1.0
tau_m = 0.02      # Motor/ESC response lag, seconds

G_rate = ct.TransferFunction([K_m], [I_roll*tau_m, I_roll, 0])

Kp, Ki, Kd = 0.8, 0.3, 0.02
controller = ct.TransferFunction([Kd, Kp, Ki], [1, 0])

open_loop = ct.series(controller, G_rate)
closed_loop = ct.feedback(open_loop, 1)

gm, pm, wg, wp = ct.margin(open_loop)
print(f"Phase margin: {pm:.1f} deg")
```

**Key Points**

- The derivative term in the rate loop (often labeled "D" in flight-controller firmware tuning interfaces) is typically the most noise-sensitive gain, since gyro measurements — while generally lower-noise than the accelerometer-derived signals discussed in Building a Self-Balancing Robot Controller — still contain vibration-induced high-frequency content from motor/propeller mechanical noise, motivating the low-pass filtering discussed below.
- Motor/ESC response lag $\tau_m$ (from commanded PWM/DShot signal to actual thrust change) is a significant, often underappreciated, phase-lag contributor in the rate loop, particularly relevant when comparing brushed versus brushless motor response characteristics or different ESC firmware/protocols (e.g., DShot versus older PWM standards). [Unverified: specific motor/ESC lag values vary substantially by hardware and are typically determined empirically rather than from a generic model.]

### Filtering: A Central and Distinctive Aspect of Drone Tuning

**Key Points**

- Unlike the relatively benign sensor environments of the joint-arm or self-balancing case studies, drones operate with gyroscopes mounted on a frame subject to substantial mechanical vibration from spinning propellers and motors, making noise filtering a first-class, heavily emphasized part of drone flight-controller tuning rather than an afterthought.
- **Low-pass filtering** on the raw gyro signal (before it enters the PID loop) attenuates high-frequency mechanical noise, but excessive filtering introduces phase lag that directly degrades achievable rate-loop bandwidth and stability margin — this trade-off between noise rejection and phase lag is a central, recurring tuning tension specific to this application.
- **Notch filtering** targets specific known resonance frequencies (e.g., propeller/motor rotational frequency and its harmonics) with a narrow-band filter, removing noise at that specific frequency with far less phase-lag penalty than a broad low-pass filter would incur at the same attenuation level — motivating the widespread use of dynamic/adaptive notch filters in modern flight-controller firmware that track motor RPM (via ESC telemetry) and adjust notch frequency in real time.

```mermaid
flowchart LR
    A[Raw Gyro Signal] --> B[Low-Pass Filter]
    B --> C[Dynamic Notch Filter - tracks motor RPM]
    C --> D[Filtered Rate Feedback]
    D --> E[Rate PID Controller]
```

- [Inference: the specific filter cutoff frequencies and notch bandwidths that balance noise rejection against acceptable phase lag are highly airframe- and motor/propeller-specific, typically determined through spectral analysis of logged gyro data (as introduced in Debugging and Diagnosing Control Loop Performance) rather than from a generic formula.]

### Attitude Loop

The attitude loop sits directly outside the rate loop, converting a desired attitude (roll/pitch angle, typically expressed relative to level or as a pilot-commanded lean angle) into a rate setpoint for the inner rate loop:

$$\dot\phi_{setpoint} = K_{p,attitude} \cdot (\phi_{desired} - \phi_{estimated})$$

**Key Points**

- Attitude estimation (the current roll/pitch/yaw of the drone) is derived from sensor fusion of gyroscope and accelerometer data — conceptually the same complementary-filter or Kalman-filter approach introduced in Building a Self-Balancing Robot Controller, though drone attitude estimation is a full 3D orientation problem (commonly represented via quaternions to avoid gimbal-lock singularities inherent to Euler-angle representations at large pitch angles) rather than the single-axis tilt estimate sufficient for a planar balancing robot.
- The attitude loop is often implemented as a simple proportional controller (P-only, without integral or derivative terms) in many flight-controller firmware conventions, since the inner rate loop already provides substantial disturbance rejection and dynamic response, leaving the attitude loop primarily responsible for steady-state angle tracking. [Inference: this simplification is a common firmware convention (e.g., in Betaflight-style architectures) rather than a universal control-theoretic requirement; some flight stacks (e.g., PX4) use fuller PID attitude control.]

### Tuning Procedure Summary

**Output**

1. Verify motor/propeller/frame mechanical integrity and balance before any software tuning — mechanical vibration sources (bent propellers, motor bearing wear, loose frame components) can masquerade as, or be conflated with, control-loop tuning issues.
2. Configure and validate gyro low-pass and notch filtering first, using logged gyro spectral data (per Debugging and Diagnosing Control Loop Performance) to identify motor/propeller noise frequencies before touching PID gains.
3. Tune the rate loop first and foremost: begin with a conservative (low) P gain, increase until the onset of oscillation is observed, then back off; add D gain to improve damping and allow further P gain increase, watching for D-term noise amplification; add I gain last, primarily to correct steady-state rate tracking error and reject constant disturbances (e.g., asymmetric drag, motor thrust imbalance).
4. Validate rate-loop performance via logged step-response-like maneuvers (e.g., quick stick inputs in "acro mode") and frequency-domain analysis of the resulting rate tracking error.
5. Tune the attitude loop (typically simpler, often P-only) once the rate loop is well-behaved, since attitude-loop performance is fundamentally bounded by the inner rate loop's bandwidth and response quality.
6. If position/velocity hold is required, tune the outer velocity and position loops last, relying on GPS or visual-inertial odometry for feedback, with substantially lower bandwidth than the inner loops.
7. Conduct incremental flight testing, starting with heavily restrained or low-altitude/tethered tests before progressing to free flight, applying the diagnostic techniques from Debugging and Diagnosing Control Loop Performance to interpret any oscillation, drift, or instability observed.

### Diagnosing Common Drone Tuning Issues

- **High-frequency oscillation ("motor buzz" or visible prop wash oscillation)**: Frequently traced to excessive D-gain amplifying insufficiently filtered gyro noise, or a notch filter mistuned relative to the actual motor/propeller noise frequency (which itself varies with throttle/RPM if not using RPM-adaptive filtering).
- **Low-frequency "wallowing" oscillation, especially during aggressive maneuvers**: Often indicates insufficient P or D gain in the rate loop, or excessive filter-induced phase lag eating into the available stability margin.
- **Slow, sluggish attitude response despite aggressive stick input**: May indicate an attitude-loop P gain set too low, or motor/ESC response lag limiting achievable rate-loop bandwidth regardless of gain tuning.
- **Drift in position-hold mode despite good rate/attitude tuning**: Points to the outer velocity/position loop or the underlying position sensor (GPS accuracy, visual-inertial odometry drift) rather than the inner attitude/rate tuning, illustrating the diagnostic value of the cascaded structure in localizing which loop level is responsible for an observed symptom.

### Common Pitfalls

- Attempting to tune the outer attitude or position loops before the inner rate loop is well-tuned, since poor inner-loop performance fundamentally caps what any outer loop can achieve, per the cascaded-loop bandwidth-separation principle discussed across the case studies in this chapter.
- Increasing D gain to suppress oscillation without first ensuring adequate gyro filtering, resulting in the D term itself becoming the dominant noise source (audible "motor buzz") rather than resolving the original oscillation.
- Using a fixed-frequency notch filter on a fixed-pitch-propeller drone without RPM compensation, causing the filter to become ineffective (or counterproductively phase-lag-inducing without noise benefit) as motor RPM — and thus the actual noise frequency — varies with throttle setting.
- Neglecting mechanical vibration sources (propeller balance, frame resonance, loose components) and attempting to compensate for them purely through filter/gain tuning, often resulting in a compromised, overly conservative tune that masks rather than resolves the underlying mechanical issue.

**Related Topics**

- Quaternion-based attitude representation and estimation to avoid gimbal-lock singularities present in Euler-angle formulations
- RPM-adaptive (dynamic) notch filtering implementation using ESC telemetry feedback
- Feedforward and setpoint-weighting techniques in modern flight-controller firmware for improved responsiveness without sacrificing stability margin
- GPS and visual-inertial odometry fusion for outer-loop position/velocity estimation
- Autotune algorithms used in flight-controller firmware (e.g., relay-feedback-based automated PID tuning) as an alternative to fully manual gain tuning
## Building a Self-Balancing Robot Controller

### Problem Definition

A self-balancing robot (the classic two-wheeled "inverted pendulum on wheels" platform) must actively control wheel motor torque to keep its body upright around an inherently unstable equilibrium point, while simultaneously supporting translational movement (forward/backward driving) and, in many implementations, yaw steering. Unlike the previous case study's single-joint arm, this system is open-loop unstable — without active control, the robot falls — making controller correctness and reliability significantly more safety- and performance-critical even at the prototype stage.

### System Dynamics: Inverted Pendulum on a Cart/Wheel Base

The classical simplified model treats the robot as an inverted pendulum (the body) mounted on a cart (the wheel base), with the wheel motors providing the horizontal force/torque input.

**Key Points**

- The system has two coupled degrees of freedom: the body tilt angle $\theta$ (measured from vertical) and the wheel/base position $x$ (or wheel rotation angle), making this a fundamentally two-state (at minimum) — typically four-state including velocities — control problem rather than a single-loop design.
- The linearized dynamics around the upright equilibrium ($\theta \approx 0$) are commonly derived via Lagrangian mechanics, yielding a coupled linear state-space model in $[x, \dot x, \theta, \dot\theta]$.

**Linearized State-Space Model** (standard cart-pole form, adapted for a wheeled base):

$$\dot{x} = Ax + Bu$$



$$A = \begin{bmatrix} 0 & 1 & 0 & 0 \\ 0 & 0 & \frac{-m^2 l^2 g}{p} & 0 \\ 0 & 0 & 0 & 1 \\ 0 & 0 & \frac{mgl(M+m)}{p} & 0 \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ \frac{I+ml^2}{p} \\ 0 \\ \frac{-ml}{p} \end{bmatrix}$$

where $p = I(M+m) + Mml^2$, $M$ is base/wheel-assembly effective mass, $m$ is body mass, $l$ is the distance from the wheel axle to the body's center of mass, $I$ is the body's moment of inertia about its center of mass, and $g$ is gravitational acceleration. [Inference: exact matrix entries depend on the specific derivation convention and modeling assumptions (e.g., whether wheel inertia and motor dynamics are folded into $M$); this form is illustrative of the standard structure rather than a universally fixed formula.]

**Key Points**

- The state-space representation, rather than a single transfer function, is the natural modeling choice here because the system has multiple coupled states requiring simultaneous consideration — this motivates state feedback (pole placement or LQR, introduced in Python-Based Control Design) as the typical control design approach, in contrast to the largely PID-based approach used for the single-joint arm case study.

### Sensor Fusion for Tilt Angle Estimation

**Key Points**

- The tilt angle $\theta$ and angular rate $\dot\theta$ are typically not measured directly by a single ideal sensor; instead, they are estimated by fusing an accelerometer (providing a noisy but drift-free absolute tilt estimate via gravity vector projection, degraded by linear acceleration during motion) and a gyroscope (providing a low-noise angular rate measurement that drifts over time due to integration bias).
- A **complementary filter** is a common lightweight fusion approach:

$$\theta_{est}[k] = \alpha(\theta_{est}[k-1] + \dot\theta_{gyro}[k]\, T_s) + (1-\alpha)\,\theta_{accel}[k]$$

where $\alpha$ (typically close to 1, e.g., 0.98) weights trust toward the drift-free-but-low-frequency-only gyro-integrated estimate, blended with the noisy-but-bias-free accelerometer estimate at the high-pass/low-pass crossover implied by $\alpha$ and $T_s$.

- A **Kalman filter** provides a statistically optimal fusion (under linear-Gaussian assumptions) of the same two sensor sources, explicitly modeling process and measurement noise covariances, and is commonly preferred over the complementary filter in applications demanding higher estimation accuracy or where formal uncertainty quantification of the state estimate is valuable, at the cost of increased implementation and tuning complexity.

```mermaid
flowchart LR
    A[Accelerometer] --> C[Sensor Fusion: Complementary Filter or Kalman Filter]
    B[Gyroscope] --> C
    C --> D[Tilt Angle + Angular Rate Estimate]
    D --> E[Balance Controller]
    E --> F[Wheel Motor Commands]
    F --> G[Robot Physical Dynamics]
    G -->|IMU measurements| A
    G -->|IMU measurements| B
```

### Control Approaches

**Cascaded PID (Simpler, Widely Used in Hobbyist/Educational Builds)**

A common practical approach uses a cascaded structure similar in spirit to the joint-control case study: an inner, fast-responding tilt-angle PID stabilizes balance, while an outer, slower velocity/position loop adjusts the tilt setpoint slightly to achieve desired forward/backward motion.

```python
# Illustrative cascaded balance control structure (pseudocode-level)
def balance_control_step(theta_est, theta_dot_est, velocity_est, desired_velocity, dt):
    # Outer loop: velocity error sets a small tilt-angle setpoint offset
    velocity_error = desired_velocity - velocity_est
    theta_setpoint = Kp_outer * velocity_error  # Small angle, e.g., a few degrees max

    # Inner loop: PID on tilt angle error drives wheel motor torque
    theta_error = theta_setpoint - theta_est
    motor_torque = (Kp_inner * theta_error
                    + Ki_inner * integral_theta_error
                    + Kd_inner * (-theta_dot_est))  # Use measured rate directly, avoid re-differentiating

    return motor_torque
```

**Key Points**

- Using the directly-measured gyroscope rate $\dot\theta$ for the derivative term (rather than numerically differentiating the estimated angle) avoids amplifying estimation noise, a practical refinement analogous to the velocity-feedback approach discussed in the joint-controller case study.
- The outer velocity loop's tilt-setpoint output must be kept small (a few degrees at most) since the linearized dynamics — and the physical validity of "leaning to accelerate" — only hold reasonably close to the upright equilibrium; excessive commanded tilt risks instability or simply exceeding the physically achievable balance envelope.

**State-Feedback / LQR (More Rigorous, Captures Coupled Dynamics Directly)**

Using the full linearized state-space model directly, as introduced in Python-Based Control Design:

```python
import control as ct
import numpy as np

# Illustrative parameter values
M, m, l, I, g = 0.5, 0.3, 0.15, 0.006, 9.81
p = I*(M+m) + M*m*l**2

A = np.array([
    [0, 1, 0, 0],
    [0, 0, -(m**2 * l**2 * g)/p, 0],
    [0, 0, 0, 1],
    [0, 0, (m*g*l*(M+m))/p, 0]
])
B = np.array([[0], [(I + m*l**2)/p], [0], [-m*l/p]])

Q = np.diag([1, 1, 10, 1])   # Penalize tilt angle deviation most heavily
R = np.array([[0.1]])

K, S, E = ct.lqr(A, B, Q, R)
print("LQR gain matrix K:", K)

# Control law: u = -K @ [x, x_dot, theta, theta_dot]
```

**Key Points**

- LQR state feedback naturally handles the coupling between position/velocity and tilt angle/rate within a single unified gain matrix $K$, rather than requiring the manual cascaded-loop tuning heuristics used in the PID approach; the relative weighting in $Q$ directly expresses the design priority (heavily penalizing tilt deviation, as shown, reflects that maintaining balance is the paramount objective compared to precise position tracking).
- LQR design assumes the linearized model is a reasonably accurate representation near the operating point; for large tilt excursions (e.g., significant disturbances or aggressive maneuvering) the linearization's validity degrades, and the actual nonlinear dynamics may behave meaningfully differently from the LQR design's assumptions. [Inference: the acceptable tilt-angle range for linearization validity is application- and parameter-specific.]

### Practical Implementation Considerations

- **Control loop rate**: Self-balancing robots typically require fast control loops (100 Hz to 1 kHz range) given the inherently fast, unstable dynamics of the inverted-pendulum system; loop rates that are too slow relative to the natural instability growth rate will fail to stabilize the system regardless of gain tuning. [Inference: the specific minimum adequate rate depends on the robot's physical parameters, particularly the body's natural fall time constant.]
- **Motor dead-band and static friction**: Small-scale self-balancing robots often use geared DC motors with non-negligible static friction/deadband, which can prevent fine torque commands near zero from producing any actual wheel motion — a practical nonlinearity that can cause small oscillations around the balance point even with theoretically well-tuned gains.
- **Startup/initialization sequence**: The robot typically requires an explicit startup procedure — detecting that it has been manually brought near-vertical before enabling active balance control — since the linear control law is not designed to (and generally cannot) recover the robot from a fallen-over state.
- **Fall detection and motor cutoff**: A safety mechanism disabling motor output when the tilt angle exceeds a threshold well beyond the normal operating range (indicating the robot has fallen or is falling uncontrollably) prevents motors from driving uselessly or dangerously once balance is unrecoverable.

### Diagnosing Common Balance Issues

Applying the diagnostic categories introduced in Debugging and Diagnosing Control Loop Performance to this specific application:

- **Sustained low-frequency oscillation ("wobbling")**: Often indicates insufficient phase margin in the tilt loop, or excessive complementary/Kalman filter lag introducing effective delay into the tilt estimate feeding the controller.
- **High-frequency buzzing/chatter at the wheels**: Frequently traced to derivative-term amplification of gyroscope noise, or motor deadband interacting with small corrective commands near the equilibrium.
- **Slow drift in one direction over time**: Commonly indicates uncorrected sensor bias (particularly gyroscope integration drift if the complementary/Kalman filter's tuning under-weights the accelerometer correction) or a genuine mechanical asymmetry (uneven mass distribution, mismatched wheel motor characteristics).
- **Falls immediately upon startup despite being placed upright**: Often indicates an incorrect equilibrium angle calibration (the IMU's "zero tilt" reference not matching the robot's true mechanical upright position) or a sign error in the control law.

### Tuning and Validation Procedure Summary

**Output**

1. Derive or empirically estimate the linearized state-space model parameters ($M$, $m$, $l$, $I$) from the robot's physical construction.
2. Implement and tune the sensor fusion (complementary or Kalman filter) for tilt angle/rate estimation, validating against a known reference (e.g., manually holding the robot at known angles).
3. Design the balance controller (cascaded PID or LQR) using the methods from Python-Based Control Design, simulating the closed-loop response against the linearized model before hardware deployment.
4. Implement anti-windup and output saturation appropriate to the motor driver's torque/PWM limits.
5. Validate incrementally: first with the robot physically supported (verifying sensible motor response direction and magnitude to induced tilt), then with brief unsupported balance attempts, progressively increasing test duration and disturbance magnitude.
6. Diagnose any oscillation, drift, or instability using the time- and frequency-domain techniques from Debugging and Diagnosing Control Loop Performance.
7. Extend to velocity/position control (outer loop) and yaw/steering control once basic balance is robust.

### Common Pitfalls

- Neglecting sensor fusion filter lag when tuning the balance controller in simulation using an idealized, instantaneous tilt measurement, then encountering oscillation on real hardware due to the added phase lag the fusion filter introduces.
- Testing initial gain tuning by immediately releasing the robot to balance unsupported, rather than incrementally validating sign conventions and response magnitude while the robot is physically supported — a significant practical safety and efficiency consideration for this inherently unstable system.
- Applying LQR gains derived from a linearized model without verifying the actual operating tilt-angle range remains within the linearization's valid regime during real-world disturbances.
- Omitting fall-detection motor cutoff logic, risking continued high-torque motor operation once the robot has fallen past a recoverable angle.

**Related Topics**

- Kalman filter design and tuning in depth for IMU-based state estimation
- Nonlinear control techniques (e.g., feedback linearization, sliding mode control) for extended-range balance recovery beyond the linearized model's validity
- Yaw/steering control integration alongside balance and velocity control in two-wheeled platforms
- Model Predictive Control (MPC) as an alternative to LQR for handling actuator constraints explicitly within the balance control law
- System identification techniques for empirically refining the linearized dynamic model parameters from real hardware data
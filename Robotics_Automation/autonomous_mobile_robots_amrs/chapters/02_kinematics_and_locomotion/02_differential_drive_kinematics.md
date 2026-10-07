## Differential Drive Kinematics


### Physical Configuration

A differential drive robot consists of two independently actuated wheels mounted on a common axis, symmetric about the robot's centerline, plus one or more passive (unpowered, freely castering) support wheels that provide stability without contributing to propulsion or steering. The two active wheels are separated by a fixed **wheelbase** (track width) $L$, and each has wheel radius $r$ (assumed equal for both wheels in the ideal case).

### Forward Kinematics: Wheel Velocities to Body Velocity

Given the left and right wheel angular velocities $\omega_L$ and $\omega_R$ (rad/s), the individual wheel linear (surface) velocities are $v_L = r\omega_L$ and $v_R = r\omega_R$.

The robot's body-frame linear velocity $v$ (forward speed) and angular velocity $\omega$ (turning rate, about the robot's center point midway between the wheels) are:

$$v = \frac{v_R + v_L}{2} = \frac{r(\omega_R + \omega_L)}{2}$$



$$\omega = \frac{v_R - v_L}{L} = \frac{r(\omega_R - \omega_L)}{L}$$

**Key Points**

- $v$ is the average of the two wheel speeds; $\omega$ is proportional to their *difference*, scaled inversely by wheelbase $L$.
- Equal wheel speeds ($\omega_L = \omega_R$) produce pure straight-line motion ($\omega = 0$).
- Equal-and-opposite wheel speeds ($\omega_L = -\omega_R$) produce pure in-place rotation ($v = 0$) — a maneuver unavailable to Ackermann-steered (car-like) robots, and a key maneuverability advantage of differential drive in confined spaces.

```mermaid
flowchart LR
    A[omega_L: left wheel angular velocity] --> C[Forward Kinematics]
    B[omega_R: right wheel angular velocity] --> C
    C --> D[v: linear velocity]
    C --> E[omega: angular velocity]
```

### Inverse Kinematics: Body Velocity to Wheel Velocities

For control purposes, a motion planner typically outputs a desired body-frame velocity command $(v, \omega)$, which must be converted back into individual wheel angular velocity setpoints for the motor controllers. Inverting the forward kinematics equations:

$$\omega_R = \frac{2v + \omega L}{2r}, \qquad \omega_L = \frac{2v - \omega L}{2r}$$

**Example**

A robot with wheel radius $r = 0.05\ \text{m}$ and wheelbase $L = 0.3\ \text{m}$ receiving a velocity command $v = 0.2\ \text{m/s}$, $\omega = 0.5\ \text{rad/s}$ requires wheel angular velocities $\omega_R = \frac{2(0.2) + 0.5(0.3)}{2(0.05)} = 5.5\ \text{rad/s}$ and $\omega_L = \frac{2(0.2) - 0.5(0.3)}{2(0.05)} = 2.5\ \text{rad/s}$ — the right wheel spins faster than the left, consistent with the robot turning left.

### Pose Integration: The Unicycle Model

Differential drive is kinematically equivalent to the **unicycle model**, a standard abstraction in mobile robotics representing any robot capable of independently commanding forward velocity $v$ and angular velocity $\omega$, regardless of the specific wheel mechanism producing them. The robot's pose $(x, y, \theta)$ in the world/map frame evolves according to:

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \omega$$

**Key Points**

- This is a non-holonomic constraint: the robot's instantaneous velocity is always directed along its current heading $\theta$ (it has no independent lateral/sideways velocity component), even though it can eventually reach any $(x, y, \theta)$ configuration through appropriate maneuvering.
- These differential equations are integrated over time (in practice, discretized at the control loop's update rate) to update the robot's estimated pose — this integration process is precisely **odometry**, and is the primary basis for the `odom` → `base_link` transform in a mobile robot's coordinate frame hierarchy.

### Discrete-Time Odometry Update

In practice, pose is updated at discrete time steps $\Delta t$ using wheel encoder measurements. A common discretization (Euler integration) is:

$$\theta_{k+1} = \theta_k + \omega \Delta t$$



$$x_{k+1} = x_k + v\Delta t \cos\theta_k, \qquad y_{k+1} = y_k + v\Delta t \sin\theta_k$$

[Inference] Simple Euler integration accumulates a systematic error proportional to $\Delta t$ and the curvature of the true path, since it approximates the robot's arc-shaped motion during each timestep as a straight-line segment followed by an instantaneous rotation; many practical implementations instead use an **exact/closed-form arc integration** (using the instantaneous center of curvature) or midpoint/Runge-Kutta integration to reduce this discretization error, though the specific choice depends on the control loop's update rate and required odometry accuracy.

### Error Sources and Odometry Drift

Differential drive odometry accuracy is fundamentally limited by several error sources that compound over time and distance traveled:

- **Wheel slip**: any discrepancy between commanded wheel rotation and actual ground-contact displacement (due to wheel spin, skidding, or surface irregularity) introduces error not observable from encoder readings alone.
- **Systematic parameter errors**: imprecise knowledge of the true wheel radius $r$ or wheelbase $L$ (versus the nominal values used in the kinematic equations) introduces a *systematic* bias that grows proportionally with distance/rotation traveled, rather than averaging out — this is typically addressed via an explicit **odometry calibration** procedure (e.g., driving a known path and fitting corrected $r$ and $L$ values against measured ground truth).
- **Unequal wheel diameters**: minor manufacturing variance between the nominally identical left and right wheels causes the robot to drift during commanded straight-line motion, since the forward kinematics equations assume identical wheel radii.
- **Encoder resolution and quantization**: finite encoder tick resolution limits the precision of measured wheel rotation, contributing random (non-systematic) error that partially averages out over many measurements but still contributes to overall drift variance.

**Key Points**

- These error sources compound to produce classic **dead-reckoning drift**: odometry-only position estimates diverge unboundedly from ground truth over distance, which is why odometry alone is insufficient for long-duration autonomous navigation and must be fused with absolute-reference corrections (e.g., LIDAR-based localization against a known map, or GPS outdoors).
- [Inference] Rotational (in-place turning) motion generally accumulates proportionally more odometry error per unit of resulting heading change than straight-line motion does per unit distance, because small per-wheel velocity errors have a directly amplified effect on the computed angular velocity $\omega$ (which depends on the *difference* of wheel velocities, a quantity more sensitive to relative error than their average), though the exact magnitude depends on the specific error sources and calibration quality of a given platform.

```mermaid
flowchart TD
    A[Wheel Encoder Ticks] --> B[Estimated wheel velocities: omega_L, omega_R]
    B --> C[Forward kinematics: v, omega]
    C --> D[Pose integration: dx, dy, dtheta]
    D --> E[Accumulated odom-frame pose estimate]
    F[Error sources: wheel slip, r/L calibration error, encoder quantization] -.corrupts.-> B
    E -.drifts over distance/time.-> G[Requires absolute-reference correction: SLAM/localization]
```

### Practical Control Implementation

**Example**

A ROS-based differential drive controller typically subscribes to a `geometry_msgs/Twist` message specifying desired $(v, \omega)$ from a higher-level planner (e.g., the navigation stack's local planner), applies the inverse kinematics equations to compute per-wheel angular velocity setpoints, and sends these to low-level motor PID controllers; simultaneously, wheel encoder feedback is used to compute the forward kinematics and publish an `odom` topic and the corresponding `odom` → `base_link` transform, closing the loop between commanded and estimated actual motion.

**Conclusion**

Differential drive kinematics reduces to a small set of closed-form equations relating wheel velocities to body velocity (and vice versa) via the unicycle model abstraction, but the practical accuracy of any differential-drive AMR's dead-reckoning position estimate is governed less by these equations themselves than by careful calibration of wheel radius and wheelbase parameters and the inevitable accumulation of wheel-slip and quantization error over time — motivating the near-universal pairing of differential drive odometry with an independent, drift-free localization correction source.

**Related Topics**

- Unicycle model and its use as a general kinematic abstraction
- Odometry calibration procedures (UMBmark and similar methods)
- Sensor fusion of odometry with LIDAR-based localization (AMCL, SLAM)
- PID control for wheel velocity tracking
- Dubins/Reeds-Shepp paths (contrast with unicycle-model motion primitives)
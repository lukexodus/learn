## Kinematics of Mobile Robots and Wheeled Platforms


### Overview

Mobile robot kinematics describes how wheel motions map to platform motion in the plane (or, for some platforms, in 3D). Unlike a fixed-base serial manipulator, a wheeled mobile robot's "end-effector" is its own chassis pose $(x, y, \theta)$, and the mapping from actuator (wheel) velocities to chassis velocity depends critically on wheel type, wheel placement geometry, and — for many common configurations — is subject to **nonholonomic constraints** that make the achievable instantaneous velocity set smaller than the full configuration space. This distinguishes mobile robot kinematics from manipulator kinematics and is central to digital twin fidelity for AGVs, AMRs, and mobile manipulation platforms.

---

### Configuration and Pose Representation

A planar mobile robot's pose is typically represented as:

$$q = \begin{bmatrix} x \\ y \\ \theta \end{bmatrix} \in SE(2)$$

where $(x, y)$ is the position of a reference point (often the center of the robot or the midpoint of a drive axle) and $\theta$ is heading relative to a fixed world frame. The kinematic model relates the time derivative $\dot{q}$ to wheel or actuator inputs.

---

### Holonomic vs. Nonholonomic Constraints

A constraint on velocity that **cannot be integrated into a constraint on position alone** is nonholonomic. A standard wheel that can only roll (not slide sideways) imposes exactly this kind of constraint: the wheel contact point's velocity component perpendicular to the wheel plane must be zero.

$$\dot{x}\sin\theta - \dot{y}\cos\theta = 0 \quad \text{(rolling-without-slipping constraint, single fixed standard wheel)}$$

This constraint reduces the *instantaneously* achievable velocity directions without reducing the reachable configuration space — a differential-drive robot cannot move sideways instantaneously, but can still reach any $(x, y, \theta)$ through a sequence of maneuvers (e.g., parallel-parking-style motion). This is the defining characteristic separating **nonholonomic** platforms (differential drive, car-like/Ackermann, tricycle) from **holonomic** or **omnidirectional** platforms (mecanum, omni-wheel, or fully steerable multi-wheel platforms), which can achieve arbitrary instantaneous velocity in all directions.

---

### Differential Drive Kinematics

The most common mobile robot configuration: two independently driven wheels on a common axis, plus passive caster(s) for stability.

#### Forward Kinematics (Wheel Speeds → Chassis Velocity)

Given left and right wheel angular velocities $\omega_L, \omega_R$, wheel radius $r$, and wheel separation (track width) $L$:

$$v = \frac{r(\omega_R + \omega_L)}{2}, \qquad \omega = \frac{r(\omega_R - \omega_L)}{L}$$

where $v$ is linear velocity of the robot center and $\omega$ is angular velocity (yaw rate). The full chassis velocity in the world frame:

$$\dot{x} = v \cos\theta, \qquad \dot{y} = v \sin\theta, \qquad \dot{\theta} = \omega$$

#### Odometry Integration

Digital twins and real controllers integrate this forward kinematic model over discrete timesteps $\Delta t$ to estimate pose from wheel encoder readings — this is **wheel odometry**:

```python
def diff_drive_odometry_step(x, y, theta, omega_l, omega_r, r, L, dt):
    """
    Single Euler-integration odometry step for a differential-drive robot.
    omega_l, omega_r: measured left/right wheel angular velocities (rad/s)
    r: wheel radius (m), L: wheel separation (m)
    """
    v = r * (omega_r + omega_l) / 2.0
    w = r * (omega_r - omega_l) / L

    x_new = x + v * np.cos(theta) * dt
    y_new = y + v * np.sin(theta) * dt
    theta_new = theta + w * dt

    return x_new, y_new, theta_new
```

Simple Euler integration accumulates drift error over time, particularly during turns; exact (arc-based) integration or higher-order methods (Runge-Kutta) reduce — but do not eliminate — this drift, since it fundamentally arises from wheel slip and encoder quantization not captured by the kinematic model. [Unverified: drift magnitude is highly implementation- and surface-dependent and cannot be stated as a general figure.]

#### Inverse Kinematics (Desired Chassis Velocity → Wheel Speeds)

$$\omega_R = \frac{2v + \omega L}{2r}, \qquad \omega_L = \frac{2v - \omega L}{2r}$$

This is the standard computation inside a differential-drive robot's velocity controller, converting a commanded $(v, \omega)$ twist (e.g., from a `cmd_vel` ROS topic) into individual wheel setpoints.

---

### Car-Like (Ackermann) Steering Kinematics

Used in automotive-style platforms with front-wheel steering and rear-wheel (or front-wheel) drive. The **bicycle model** is the standard simplified representation, treating each axle's pair of wheels as a single wheel at the axle midpoint.

$$\dot{x} = v \cos\theta, \qquad \dot{y} = v \sin\theta, \qquad \dot{\theta} = \frac{v}{L}\tan\delta$$

where $L$ is the wheelbase (distance between front and rear axle) and $\delta$ is the effective steering angle of the front wheel.

**True Ackermann geometry** additionally specifies that the *actual* left and right front wheels must be steered at slightly different angles so that all four wheels' rolling directions intersect at a common instantaneous center of rotation, avoiding tire scrub:

$$\cot\delta_o - \cot\delta_i = \frac{W}{L}$$

where $\delta_i, \delta_o$ are inner and outer wheel steering angles and $W$ is the track width. Many simulation and control implementations use the simplified bicycle model for planning and reserve the full Ackermann linkage geometry for low-level actuation or high-fidelity dynamics models.

#### Minimum Turning Radius

$$R_{\min} = \frac{L}{\tan\delta_{\max}}$$

This is a key constraint fed into motion planners (e.g., Reeds-Shepp or Dubins path planning) for car-like platforms, since it defines the minimum radius of any feasible curved path segment.

---

### Omnidirectional Platforms

#### Mecanum Wheel Kinematics

Mecanum wheels have rollers angled at 45° around their circumference, allowing a combination of four independently driven wheels to produce translation in any planar direction plus independent rotation — full 3-DOF holonomic motion from 4 actuators (over-actuated by one DOF, typically resolved via a pseudo-inverse or least-squares mapping).

For a standard 4-wheel mecanum configuration with wheel radius $r$, and half-length/half-width $l_x, l_y$ from robot center to wheel contact points:

# $$ \begin{bmatrix} \omega_1 \ \omega_2 \ \omega_3 \ \omega_4 \end{bmatrix}

\frac{1}{r}

\begin{bmatrix}

1 & -1 & -(l_x + l_y) \

1 & 1 & (l_x + l_y) \

1 & 1 & -(l_x + l_y) \

1 & -1 & (l_x + l_y)

\end{bmatrix}

\begin{bmatrix} v_x \ v_y \ \omega \end{bmatrix}

$$

Exact sign conventions and wheel numbering vary by source and by roller orientation (X-configuration vs. O-configuration), so this matrix should be re-derived or verified against the specific platform's wheel roller orientation before use. [Unverified: sign convention is source- and platform-dependent.]

#### Omni-Wheel (Swedish/Omni) Kinematics

Similar in spirit to mecanum but using rollers oriented perpendicular (rather than 45°) to the wheel's rolling direction; typically arranged in a 3-wheel configuration at 120° spacing for a minimal fully holonomic platform. The general form for $n$ omni-wheels at angles $\alpha_i$ from robot center:

$$\omega_i = \frac{1}{r}\left[ -\sin(\alpha_i + \beta_i)\, v_x + \cos(\alpha_i + \beta_i)\, v_y + L\cos(\beta_i)\, \omega \right]$$

where $\beta_i$ is the roller offset angle for wheel $i$ and $L$ is the distance from center to wheel. This generalizes to arbitrary wheel count and placement, unlike the fixed 4-wheel mecanum formula above.

---

### Synchro-Drive and Other Configurations

- **Synchro-drive**: all wheels steer and drive in unison via a shared mechanical linkage, producing pure translation with independently controllable heading of the wheel assemblies (but not independent robot body rotation without an additional actuator) — largely a legacy configuration in modern platforms but still found in some AGV designs.
- **Tricycle**: single steerable/driven front wheel plus two passive rear wheels; kinematically similar to the bicycle model but with the driven wheel at the front.
- **Skid-steer**: tank-like configuration where wheels (or tracks) on each side move at a common speed, and turning is achieved by speed differential combined with wheel *slip* against the ground — kinematically similar in form to differential drive, but the no-slip assumption is explicitly violated, so pure kinematic models systematically mispredict skid-steer motion, and semi-empirical or dynamics-based models (incorporating a slip/friction correction, often robot- and surface-specific) are used in higher-fidelity simulation.

---

### Kinematic Model Comparison

| Platform | DOF (instantaneous) | Actuators | Holonomic? | Typical Use Case |
| --- | --- | --- | --- | --- |
| Differential drive | 2 (v, ω) | 2 driven wheels | No | Indoor AMRs, service robots |
| Ackermann (car-like) | 2 (v, δ) | drive + steer | No | Outdoor AGVs, autonomous vehicles |
| Tricycle | 2 | 1 driven+steered wheel | No | Forklift-style AGVs |
| Mecanum (4-wheel) | 3 (vx, vy, ω) | 4 driven wheels | Yes | Warehouse AMRs needing lateral motion |
| Omni-wheel (3-wheel) | 3 (vx, vy, ω) | 3 driven wheels | Yes | Compact holonomic research platforms |
| Skid-steer | 2 (nominal) | 2+ driven wheels/tracks per side | No (and violates no-slip) | Outdoor/rough-terrain robots |

---

### Simulation and Digital Twin Considerations

- **Kinematic vs. dynamic simulation**: a pure kinematic model (as above) assumes perfect rolling without slip and instantaneous velocity tracking; this is adequate for path-planning-level simulation but insufficient for control-loop-level fidelity, where wheel-ground friction, slip, and motor dynamics must be modeled (typically in physics engines such as MuJoCo, Gazebo/ODE, or Isaac Sim using contact and friction models rather than the closed-form kinematic equations above).
- **ROS/ROS 2 integration**: standard message conventions (`geometry_msgs/Twist` for commanded $(v_x, v_y, \omega)$, `nav_msgs/Odometry` for estimated pose) are built around exactly the forward/inverse kinematic relations described here, and most differential-drive or mecanum-drive ROS controller plugins (e.g., `diff_drive_controller`, `mecanum_drive_controller` in `ros2_control`) implement these equations directly.
- **Odometry drift and sensor fusion**: since wheel-only kinematic odometry drifts over time (from slip, wheel diameter uncertainty, and integration error), digital twins built for localization validation typically fuse kinematic odometry with IMU and/or external localization (e.g., via an extended Kalman filter) rather than relying on the kinematic model alone — a fact often deliberately reproduced in simulation to validate the same sensor fusion stack used on the physical robot.
- **Nonholonomic constraints and motion planning**: because differential-drive and Ackermann platforms cannot move in arbitrary directions instantaneously, motion planners for these platforms (e.g., Hybrid A*, Reeds-Shepp curves, Dubins paths) explicitly encode the kinematic model as a constraint, unlike holonomic planners that can largely ignore heading during path search.

---

### Differential Drive Kinematics Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" font-family="Helvetica, Arial, sans-serif">
<title>Differential Drive Robot: Wheel Speeds to Chassis Velocity (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Differential Drive: Wheel Speeds to Chassis Velocity (svg_diagram)</text>

<rect x="280" y="140" width="140" height="90" rx="10" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="320" y="190" font-size="12" fill="#2c3e50">Chassis</text>

<rect x="255" y="150" width="18" height="70" rx="4" fill="#34495e" />
<text x="200" y="190" font-size="11" fill="#2c3e50">ω_L</text>
<line x1="235" y1="185" x2="255" y2="185" stroke="#34495e" stroke-width="1.5" marker-end="url(#a1)" />

<rect x="427" y="150" width="18" height="70" rx="4" fill="#34495e" />
<text x="460" y="190" font-size="11" fill="#2c3e50">ω_R</text>
<line x1="460" y1="185" x2="445" y2="185" stroke="#34495e" stroke-width="1.5" marker-end="url(#a1)" />

<line x1="264" y1="245" x2="436" y2="245" stroke="#888" stroke-width="1" />
<text x="330" y="260" font-size="10" fill="#888">L (track width)</text>

<line x1="350" y1="185" x2="350" y2="80" stroke="#c0392b" stroke-dasharray="5,3" stroke-width="1.5" />
<circle cx="350" cy="80" r="4" fill="#c0392b" />
<text x="358" y="75" font-size="10" fill="#c0392b">ICR (instantaneous center of rotation)</text>

<line x1="350" y1="185" x2="350" y2="120" stroke="#27ae60" stroke-width="2.5" marker-end="url(#a2)" />
<text x="358" y="150" font-size="11" fill="#27ae60">v (linear)</text>

<path d="M 330 105 A 25 25 0 0 1 370 105" fill="none" stroke="#8e44ad" stroke-width="2" marker-end="url(#a3)" />
<text x="375" y="105" font-size="11" fill="#8e44ad">ω</text>

<rect x="60" y="290" width="580" height="50" rx="6" fill="#f9f9f9" stroke="#ccc" />
<text x="75" y="312" font-size="11" fill="#333">v = r(ω_R + ω_L) / 2</text>
<text x="75" y="330" font-size="11" fill="#333">ω = r(ω_R - ω_L) / L</text>
</svg>

---

### Mobile Robot Kinematic Simulation Pipeline

```mermaid
flowchart TD
    A[Select platform type: diff drive, Ackermann, mecanum, etc.] --> B[Define kinematic model equations]
    B --> C[Receive commanded twist: vx, vy, omega]
    C --> D[Apply inverse kinematics to compute per wheel actuator setpoints]
    D --> E[Simulate actuator response: motor dynamics, delay, saturation]
    E --> F[Simulate wheel ground contact: friction, slip if modeled]
    F --> G[Integrate forward kinematics to update chassis pose]
    G --> H[Publish simulated odometry]
    H --> I[Compare against ground truth pose in simulator]
    I --> J[Validate against physical robot odometry drift characteristics]
```

---

**Related Topics**

- Nonholonomic motion planning: Reeds-Shepp curves, Dubins paths, Hybrid A*
- Wheel odometry error modeling and sensor fusion (EKF/UKF localization)
- Physics-based wheel-ground contact and slip modeling in simulation engines
- ROS 2 `ros2_control` hardware interface and controller architecture for mobile bases
- Legged robot kinematics as a contrast to wheeled locomotion
- SLAM and localization stack validation using simulated mobile robot odometry
- Trajectory tracking control for nonholonomic vs. holonomic platforms
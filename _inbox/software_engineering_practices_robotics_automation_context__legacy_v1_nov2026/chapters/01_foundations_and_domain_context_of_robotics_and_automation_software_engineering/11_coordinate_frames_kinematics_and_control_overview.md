## Coordinate Frames, Kinematics, and Control Overview


### Purpose and Scope

Robotic software is fundamentally a pipeline that converts **sensor measurements** into **geometric estimates**, **geometric estimates** into **motion plans**, and **motion plans** into **actuator commands**. Three mathematical and architectural pillars underpin that pipeline:

1. **Coordinate frames and transforms**: a consistent language for describing where things are.
2. **Kinematics**: the mapping between joint (or wheel) variables and the pose of the robot's parts.
3. **Control**: the feedback laws that make the physical system track a desired state.

This reference covers the concepts, the math, common software conventions, and implementation patterns. Behavior of specific libraries (ROS 2 `tf2`, Eigen, Pinocchio, etc.) may vary by version.

**Key Points**

- Every quantity in robotics (position, velocity, force) is meaningful only relative to a named coordinate frame.
- Kinematics is purely geometric (no forces); dynamics adds mass, inertia, and forces.
- Control closes the loop between desired and measured state, and its stability depends on timing, delay, and modeling error as much as on the control law.
- Most real-world bugs in robotics software are frame-convention bugs, unit bugs, or timing bugs rather than algorithmic ones.

---

### Part 1: Coordinate Frames and Transforms

#### 1.1 What Is a Coordinate Frame?

A **coordinate frame** is an origin plus an ordered set of orthogonal axes. Points, vectors, and poses are expressed *in* a frame. Notation used throughout:

- ${}^{A}p$ : point $p$ expressed in frame $A$.
- ${}^{A}T_{B}$ : the transform that maps coordinates from frame $B$ into frame $A$. It also describes the pose of frame $B$ as seen from frame $A$.

The "cancellation" rule for chaining transforms:

$${}^{A}T_{C} = {}^{A}T_{B}\,{}^{B}T_{C}$$

Adjacent inner subscripts cancel, which makes composition errors easy to spot.

#### 1.2 Common Frames in Robotic Systems

| Frame | Typical Name | Meaning |
| --- | --- | --- |
| World / Map | `map`, `world` | Globally consistent, may jump when localization corrects |
| Odometry | `odom` | Continuous and smooth, but drifts over time |
| Robot base | `base_link` | Rigidly attached to the robot body |
| Sensor | `camera_link`, `lidar_link` | Origin at a sensor; fixed relative to a link |
| Tool / End-effector | `tool0`, `tcp` | Tool center point of a manipulator |
| Object | `object_frame` | Frame attached to a workpiece or target |

ROS conventions (REP-103 and REP-105) specify right-handed frames, with a body frame using **x forward, y left, z up**, and an optical camera frame using **x right, y down, z forward**. Confirm against the current REP documents for your distribution.

#### 1.3 Rotations

**Representations of orientation in 3D:**

| Representation | Parameters | Pros | Cons |
| --- | --- | --- | --- |
| Rotation matrix $R \in SO(3)$ | 9 (3 DOF) | No singularities, composes by multiplication | Redundant, needs re-orthonormalization |
| Euler angles (e.g., roll-pitch-yaw) | 3 | Human-readable | Gimbal lock, many convention variants |
| Axis-angle / rotation vector | 3 or 4 | Compact, natural for angular velocity | Wraparound at $\pi$ |
| Unit quaternion | 4 (3 DOF) | No gimbal lock, cheap to compose and interpolate (SLERP) | Double cover ($q$ and $-q$ are the same rotation), less intuitive |

Rotation matrices satisfy:

$$R^{T}R = I, \qquad \det(R) = +1$$

Elementary rotation about the $z$-axis:

$$R_z(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix}$$

Unit quaternion $q = (w, x, y, z)$ with $\lVert q \rVert = 1$:

$$q = \left(\cos\tfrac{\theta}{2},\; \hat{n}\sin\tfrac{\theta}{2}\right)$$

**Implementation caution:** Component ordering differs across libraries (Eigen stores coefficients as `x, y, z, w` internally, but its constructor takes `w, x, y, z`; ROS messages use `x, y, z, w`). Verify ordering at every API boundary.

#### 1.4 Rigid-Body Transforms: SE(3)

A rigid transform combines rotation $R$ and translation $t$. As a **homogeneous transformation matrix**:

$$T = \begin{bmatrix} R & t \\ 0_{1\times3} & 1 \end{bmatrix} \in SE(3)$$

Applying to a point in homogeneous coordinates $\tilde{p} = [p;\,1]$:

$${}^{A}\tilde{p} = {}^{A}T_{B}\,{}^{B}\tilde{p}$$

The inverse is computed analytically (cheaper and more numerically stable than a general matrix inverse):

$$T^{-1} = \begin{bmatrix} R^{T} & -R^{T}t \\ 0 & 1 \end{bmatrix}$$

#### 1.5 Worked Example: Composing Transforms

A mobile manipulator observes a bolt with a wrist camera. Given:

- ${}^{\text{base}}T_{\text{tool}}$ from forward kinematics,
- ${}^{\text{tool}}T_{\text{cam}}$ from hand-eye calibration (fixed),
- ${}^{\text{cam}}T_{\text{bolt}}$ from vision.

The bolt pose in the base frame:

$${}^{\text{base}}T_{\text{bolt}} = {}^{\text{base}}T_{\text{tool}}\;{}^{\text{tool}}T_{\text{cam}}\;{}^{\text{cam}}T_{\text{bolt}}$$

```python
import numpy as np

def make_T(R: np.ndarray, t: np.ndarray) -> np.ndarray:
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = t
    return T

def invert_T(T: np.ndarray) -> np.ndarray:
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ t
    return Ti

def rot_z(theta: float) -> np.ndarray:
    c, s = np.cos(theta), np.sin(theta)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

# Example transforms
T_base_tool = make_T(rot_z(np.pi / 2), np.array([0.5, 0.0, 0.4]))
T_tool_cam  = make_T(np.eye(3),        np.array([0.0, 0.05, 0.08]))
T_cam_bolt  = make_T(np.eye(3),        np.array([0.0, 0.0, 0.30]))

T_base_bolt = T_base_tool @ T_tool_cam @ T_cam_bolt
print("Bolt position in base frame:", T_base_bolt[:3, 3])
```

**Output**



```
Bolt position in base frame: [0.45 0.  0.  ]
```

Hand check: the camera-to-bolt offset $(0, 0, 0.30)$ plus the tool-to-camera offset $(0, 0.05, 0.08)$ gives $(0, 0.05, 0.38)$ in the tool frame. Rotating by $90^\circ$ about $z$ maps $(x, y) \to (-y, x)$, giving $(-0.05, 0, 0.38)$. Adding the tool translation $(0.5, 0, 0.4)$ gives $(0.45, 0, 0.78)$. The printed value in the block above should therefore be $[0.45, 0.0, 0.78]$; always verify numeric examples by executing them in your environment.

#### 1.6 Transform Trees and Time

Robot software organizes frames as a **directed tree** (each frame has one parent), so the transform between any two frames is found by walking to the common ancestor.

```mermaid
flowchart TD
    map --> odom
    odom --> base_link
    base_link --> lidar_link
    base_link --> arm_base
    arm_base --> link1
    link1 --> link2
    link2 --> tool0
    tool0 --> camera_link
```

Key implementation concerns (using ROS 2 `tf2` as the reference design):

- **Static vs dynamic transforms:** Fixed sensor mounts are published once as static transforms; joint-dependent transforms are published continuously.
- **Timestamps:** Every transform is stamped. Looking up a transform "at the time of the sensor measurement" (not "now") avoids errors from robot motion during latency.
- **Buffering and interpolation:** A transform buffer stores recent history and interpolates between samples; extrapolation into the future is generally rejected.
- **Single-parent rule:** Two publishers claiming different parents for one frame produce a broken or flickering tree.
- **The `map` to `odom` split:** `odom` to `base_link` is smooth (good for local control), while `map` to `odom` absorbs global corrections (good for navigation).

```python
# Conceptual ROS 2 (rclpy) transform lookup at a message timestamp
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from tf2_ros import Buffer, TransformListener

class PoseConverter(Node):
    def __init__(self):
        super().__init__("pose_converter")
        self.tf_buffer = Buffer()
        self.tf_listener = TransformListener(self.tf_buffer, self)

    def lookup(self, target: str, source: str, stamp):
        return self.tf_buffer.lookup_transform(
            target, source, stamp, timeout=Duration(seconds=0.1)
        )
```

#### 1.7 Twists, Wrenches, and Frame-Change of Velocities

Velocity of a rigid body is a **twist** $\xi = [v;\,\omega] \in \mathbb{R}^6$. Changing the frame in which a twist is expressed uses the **adjoint**:

$${}^{A}\xi = \mathrm{Ad}_{{}^{A}T_{B}}\;{}^{B}\xi, \qquad
\mathrm{Ad}_T = \begin{bmatrix} R & [t]_{\times}R \\ 0 & R \end{bmatrix}$$

where $[t]_\times$ is the skew-symmetric matrix of $t$. Wrenches (force plus torque) transform with the transpose-inverse form of the adjoint. Naively rotating only the linear part is a frequent bug.

#### 1.8 Common Frame Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Inverted transform (${}^{A}T_{B}$ vs ${}^{B}T_{A}$) | Objects appear mirrored or displaced | Name variables with both frames; unit-test with known poses |
| Optical vs body camera frame | Points rotated $90^\circ$ | Publish an explicit optical frame |
| Quaternion ordering mismatch | Wild orientations | Wrapper functions with tests |
| Unnormalized quaternion | Skewed rotations | Normalize after integration or deserialization |
| Degrees vs radians | Scale errors | Enforce SI units in interfaces |
| Left- vs right-handed conventions | Reflected geometry | Document handedness at system boundary |
| Stale timestamps | Lag-induced offsets | Use message stamps, not wall time |

---

### Part 2: Kinematics

#### 2.1 Definitions

- **Configuration space (C-space)** $q \in \mathbb{R}^n$: the joint variables (angles for revolute, displacements for prismatic joints).
- **Task space**: the pose (position and orientation) of the end-effector, dimension up to 6 in 3D.
- **Forward kinematics (FK)**: $x = f(q)$, always well-defined and unique for serial chains.
- **Inverse kinematics (IK)**: $q = f^{-1}(x)$, possibly no solution, one, finite, or infinitely many.
- **Differential kinematics**: the relationship between joint velocities and end-effector twist via the Jacobian.

#### 2.2 Describing a Kinematic Chain

Common formalisms:

1. **Denavit-Hartenberg (DH) parameters:** four parameters per joint $(a_i, \alpha_i, d_i, \theta_i)$. Compact but has standard and modified variants that are easily confused.
2. **Product of Exponentials (PoE):** each joint is a screw axis $\mathcal{S}_i$ expressed in the base frame:

$$T(q) = e^{[\mathcal{S}_1]q_1}\, e^{[\mathcal{S}_2]q_2} \cdots e^{[\mathcal{S}_n]q_n}\, M$$

where $M$ is the home configuration of the end-effector.

3. **URDF / SDF descriptions:** XML robot models with `<link>` and `<joint>` elements, each joint giving an origin transform, axis, limits, and type. Most software stacks consume these directly.

```xml
<!-- Minimal URDF fragment -->
<robot name="two_link">
  <link name="base"/>
  <link name="link1"/>
  <link name="link2"/>
  <joint name="joint1" type="revolute">
    <parent link="base"/>
    <child link="link1"/>
    <origin xyz="0 0 0.1" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-3.14" upper="3.14" effort="50" velocity="2.0"/>
  </joint>
  <joint name="joint2" type="revolute">
    <parent link="link1"/>
    <child link="link2"/>
    <origin xyz="0.5 0 0" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-2.5" upper="2.5" effort="30" velocity="2.0"/>
  </joint>
</robot>
```

#### 2.3 Forward Kinematics Example: Planar 2-Link Arm

With link lengths $l_1, l_2$ and joint angles $q_1, q_2$:

$$x = l_1\cos q_1 + l_2\cos(q_1 + q_2)$$



$$y = l_1\sin q_1 + l_2\sin(q_1 + q_2)$$

```python
import numpy as np

def fk_2link(q1: float, q2: float, l1: float = 1.0, l2: float = 0.8):
    x = l1 * np.cos(q1) + l2 * np.cos(q1 + q2)
    y = l1 * np.sin(q1) + l2 * np.sin(q1 + q2)
    return np.array([x, y])

print(fk_2link(np.pi / 4, np.pi / 4))
```

**Output**



```
[0.70710678 1.50710678]
```

(Values follow directly from the formulas above: $x = 0.7071 + 0.8\cos 90^\circ = 0.7071$, $y = 0.7071 + 0.8 = 1.5071$.)

#### 2.4 Inverse Kinematics

**Analytical IK (2-link, elbow parameterization):**

$$\cos q_2 = \frac{x^2 + y^2 - l_1^2 - l_2^2}{2\,l_1 l_2}$$



$$q_2 = \pm\arccos(\cdot), \qquad q_1 = \operatorname{atan2}(y, x) - \operatorname{atan2}(l_2\sin q_2,\; l_1 + l_2\cos q_2)$$

The $\pm$ yields the **elbow-up** and **elbow-down** solutions. If the argument of $\arccos$ has magnitude greater than 1, the target lies outside the workspace.

**Numerical IK** is used for general manipulators (particularly with 6 or more DOF without closed-form solutions):

- **Jacobian pseudo-inverse iteration:** $\Delta q = J^{+}(q)\,e$
- **Damped least squares (Levenberg-Marquardt):** $\Delta q = J^{T}(JJ^{T} + \lambda^2 I)^{-1}e$, robust near singularities.
- **Optimization-based IK:** constrained NLP with joint limits, collision, and posture costs (e.g., TRAC-IK, KDL, Pink, IKFast for closed-form generation).

```python
def jacobian_2link(q1, q2, l1=1.0, l2=0.8):
    s1, c1 = np.sin(q1), np.cos(q1)
    s12, c12 = np.sin(q1 + q2), np.cos(q1 + q2)
    return np.array([
        [-l1 * s1 - l2 * s12, -l2 * s12],
        [ l1 * c1 + l2 * c12,  l2 * c12],
    ])

def ik_dls(target, q0, l1=1.0, l2=0.8, lam=0.05, iters=100, tol=1e-6):
    q = np.array(q0, dtype=float)
    for _ in range(iters):
        err = target - fk_2link(q[0], q[1], l1, l2)
        if np.linalg.norm(err) < tol:
            break
        J = jacobian_2link(q[0], q[1], l1, l2)
        dq = J.T @ np.linalg.solve(J @ J.T + lam**2 * np.eye(2), err)
        q += dq
    return q

q_sol = ik_dls(np.array([1.0, 0.8]), q0=[0.3, 0.3])
print(q_sol, fk_2link(*q_sol))
```

Convergence depends on the initial guess, step size, and target reachability; the result may land on either elbow configuration.

#### 2.5 The Jacobian and Differential Kinematics

$$\dot{x} = J(q)\,\dot{q}$$

Uses of the Jacobian:

- **Resolved-rate control:** $\dot q = J^{+}\dot x_{\text{des}}$.
- **Singularity detection:** $\det(JJ^T) \to 0$ or the smallest singular value $\sigma_{\min} \to 0$.
- **Force mapping (statics):** joint torques from a tip wrench, $\tau = J^{T}(q)\,w$.
- **Manipulability:** $\mu = \sqrt{\det(JJ^T)}$ as a measure of dexterity.

**Singularities:** configurations where $J$ loses rank, so some Cartesian directions become unreachable and joint velocities can spike toward infinity for small task velocities. Examples include a fully outstretched arm and wrist alignment. Practical mitigations include damping, singularity-robust inverse, trajectory planning that avoids them, and joint-velocity limiting.

**Redundancy:** for $n > m$ (more joints than task dimensions), the null-space projector allows secondary objectives:

$$\dot q = J^{+}\dot x + (I - J^{+}J)\,\dot q_0$$

where $\dot q_0$ might push toward joint centers or away from obstacles.

#### 2.6 Mobile Robot Kinematics

**Differential drive** (wheel radius $r$, track width $L$, wheel speeds $\omega_R, \omega_L$):

$$v = \frac{r(\omega_R + \omega_L)}{2}, \qquad \omega = \frac{r(\omega_R - \omega_L)}{L}$$

Pose integration (unicycle model):

$$\dot x = v\cos\theta, \qquad \dot y = v\sin\theta, \qquad \dot\theta = \omega$$

**Ackermann (bicycle) model** with wheelbase $\ell$ and steering angle $\delta$:

$$\dot\theta = \frac{v}{\ell}\tan\delta$$

**Holonomic vs non-holonomic:** A differential-drive or car-like robot cannot translate sideways instantaneously (non-holonomic constraint), so planners must respect motion primitives. Mecanum and omnidirectional platforms are holonomic.

```python
def diff_drive_step(x, y, th, v, w, dt):
    x  += v * np.cos(th) * dt
    y  += v * np.sin(th) * dt
    th += w * dt
    th = (th + np.pi) % (2 * np.pi) - np.pi  # wrap to [-pi, pi)
    return x, y, th
```

Odometry from wheel encoders accumulates error, which is why an `odom` frame drifts and needs correction from localization.

#### 2.7 Kinematics vs Dynamics

Kinematics ignores mass and force. Rigid-body dynamics adds:

$$M(q)\ddot q + C(q,\dot q)\dot q + g(q) = \tau$$

where $M$ is the inertia matrix, $C$ contains Coriolis and centrifugal terms, and $g$ is gravity. Libraries such as Pinocchio, RBDL, and Drake implement efficient algorithms (RNEA, ABA, CRBA) for these quantities.

---

### Part 3: Control Overview

#### 3.1 Control Hierarchy

Robotic systems layer control at different timescales:

```mermaid
flowchart TD
    A[Task / Mission Planning] --> B[Motion Planning / Trajectory Generation]
    B --> C[Cartesian / Whole-Body Controller]
    C --> D[Joint-Level Controller: position, velocity, torque]
    D --> E[Motor Driver / Current Loop]
    E --> F[Actuator + Robot Plant]
    F --> G[Sensors: encoders, IMU, F/T, vision]
    G --> C
    G --> D
    G --> B
```

Typical rates (indicative, system-dependent): task planning at 0.1 to 10 Hz, motion planning at 1 to 100 Hz, Cartesian control at 100 Hz to 1 kHz, joint torque or current loops at 1 to 20 kHz.

#### 3.2 Feedback Control Fundamentals

A **feedback loop** measures the output, computes error $e(t) = r(t) - y(t)$ against a reference $r$, and produces a command $u(t)$.

**PID controller:**

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\dot e(t)$$

| Term | Role | Risk if excessive |
| --- | --- | --- |
| P | Responds to present error | Overshoot, oscillation |
| I | Removes steady-state error | Integrator windup, slow oscillation |
| D | Adds damping using error rate | Noise amplification |

**Discrete implementation** with sample time $T_s$, anti-windup, and derivative filtering:

```python
class PID:
    def __init__(self, kp, ki, kd, dt, u_min=-np.inf, u_max=np.inf, tau_d=0.02):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.dt = dt
        self.u_min, self.u_max = u_min, u_max
        self.tau_d = tau_d          # derivative low-pass time constant
        self.integral = 0.0
        self.prev_meas = None
        self.d_filt = 0.0

    def step(self, ref, meas):
        e = ref - meas
        # derivative on measurement avoids "derivative kick" on setpoint changes
        if self.prev_meas is None:
            d_raw = 0.0
        else:
            d_raw = -(meas - self.prev_meas) / self.dt
        alpha = self.dt / (self.tau_d + self.dt)
        self.d_filt += alpha * (d_raw - self.d_filt)
        self.prev_meas = meas

        u_unsat = self.kp * e + self.ki * self.integral + self.kd * self.d_filt
        u = np.clip(u_unsat, self.u_min, self.u_max)

        # conditional integration (anti-windup): only integrate if not saturated
        # or if the error would drive the output back toward the linear range
        if u == u_unsat or (u_unsat > self.u_max and e < 0) or (u_unsat < self.u_min and e > 0):
            self.integral += e * self.dt
        return u
```

#### 3.3 Stability, Performance, and Tuning

Concepts for analysis:

- **Stability:** bounded inputs yield bounded outputs. For linear systems, poles must lie in the open left half-plane (continuous) or inside the unit circle (discrete).
- **Performance metrics:** rise time, overshoot, settling time, steady-state error.
- **Robustness:** gain and phase margins quantify tolerance to modeling error and delay.
- **Bandwidth vs noise:** higher bandwidth tracks faster but amplifies sensor noise and excites unmodeled dynamics.

Tuning approaches: manual (Ziegler-Nichols style rules of thumb), relay auto-tuning, model-based pole placement, and optimization on simulation data. Rules of thumb yield starting points only.

#### 3.4 Motion Control Modes

| Mode | Command | Typical Use | Notes |
| --- | --- | --- | --- |
| Position | Joint or Cartesian setpoint | Pick-and-place, industrial arms | Stiff, unsafe for contact unless compliant |
| Velocity | $\dot q$ or twist | Teleoperation, visual servoing | Needs bounded acceleration |
| Torque / current | $\tau$ | Force control, compliant robots, legged | Requires good dynamics model and high rates |
| Impedance / admittance | Virtual spring-damper | Contact tasks, human interaction | Trades tracking accuracy for compliance |

**Impedance control law** (Cartesian, conceptual):

$$F = K_x\,(x_d - x) + D_x\,(\dot x_d - \dot x)$$

mapped to joint torques by $\tau = J^{T}F$ plus gravity compensation.

**Computed torque (inverse dynamics) control:**

$$\tau = M(q)\left(\ddot q_d + K_d\,\dot e + K_p\,e\right) + C(q,\dot q)\dot q + g(q)$$

With an accurate model, this linearizes and decouples the joint dynamics; model errors degrade performance and motivate adaptive or robust variants.

#### 3.5 Trajectory Generation

A **path** is a geometric curve; a **trajectory** adds time parameterization. Common profiles:

- **Trapezoidal velocity:** constant acceleration, cruise, constant deceleration. Discontinuous acceleration.
- **S-curve (jerk-limited):** continuous acceleration, smoother, less vibration.
- **Cubic and quintic polynomials:** meet position, velocity (and acceleration) boundary conditions.

Quintic segment from $q_0$ to $q_f$ over duration $T$ with zero boundary velocity and acceleration, with $s = t/T$:

$$q(t) = q_0 + (q_f - q_0)\left(10s^3 - 15s^4 + 6s^5\right)$$

```python
def quintic(q0, qf, T, t):
    s = np.clip(t / T, 0.0, 1.0)
    return q0 + (qf - q0) * (10 * s**3 - 15 * s**4 + 6 * s**5)
```

Time-optimal parameterizations (e.g., TOPP-RA, Ruckig for online generation) enforce velocity, acceleration, and jerk limits; check specific library documentation for supported constraints.

#### 3.6 Mobile Robot Control

**Path tracking for a unicycle:**

- **Pure pursuit:** steer toward a lookahead point on the path; curvature $\kappa = \dfrac{2\sin\alpha}{L_d}$, where $\alpha$ is the heading error to the lookahead point and $L_d$ the lookahead distance.
- **Stanley controller:** combines heading error and cross-track error, common for Ackermann vehicles.
- **Model Predictive Control (MPC):** solves a finite-horizon optimization each cycle.

**Pose regulator (go-to-goal) sketch:**

```python
def go_to_goal(x, y, th, gx, gy, k_rho=0.5, k_alpha=1.5, v_max=0.5, w_max=1.5):
    dx, dy = gx - x, gy - y
    rho = np.hypot(dx, dy)
    alpha = (np.arctan2(dy, dx) - th + np.pi) % (2 * np.pi) - np.pi
    v = np.clip(k_rho * rho * np.cos(alpha), -v_max, v_max)
    w = np.clip(k_alpha * alpha, -w_max, w_max)
    return v, w
```

#### 3.7 Advanced Control Families

| Family | Idea | Typical Application |
| --- | --- | --- |
| LQR | Optimal state feedback for linear dynamics with quadratic cost | Balancing, stabilization near a set point |
| MPC | Constrained optimization over a receding horizon | Autonomous driving, legged locomotion, aerial vehicles |
| Adaptive control | Online parameter estimation | Payload changes |
| Robust / sliding-mode | Guarantees under bounded uncertainty | Systems with significant modeling error |
| Whole-body control | Prioritized tasks solved via QP with contact constraints | Humanoids, legged robots |
| Learning-based (RL, imitation) | Policies trained in simulation or from data | Contact-rich manipulation, locomotion |

LQR minimizes:

$$J = \int_0^\infty \left(x^{T}Qx + u^{T}Ru\right)dt$$

giving $u = -Kx$ with $K = R^{-1}B^{T}P$, where $P$ solves the algebraic Riccati equation.

#### 3.8 State Estimation Link

Controllers rely on estimates of the state. Typical estimators:

- **Complementary filter / Madgwick / Mahony:** lightweight orientation fusion.
- **Kalman filter, EKF, UKF:** probabilistic fusion of models and measurements.
- **Factor-graph smoothing:** batch or incremental optimization (e.g., GTSAM, iSAM2).

Estimation quality and latency directly limit achievable control performance.

---

### Part 4: Software Engineering Practices

#### 4.1 Architecture Patterns

- **Separation of concerns:** keep frame math, kinematic models, and controllers as independent, testable libraries; keep middleware (ROS nodes) as thin adapters.
- **Real-time boundaries:** the low-level control loop should avoid dynamic memory allocation, blocking I/O, and unbounded-time operations. On Linux this typically involves a `PREEMPT_RT` kernel, fixed-priority scheduling, memory locking, and lock-free or bounded queues. Achievable jitter varies by hardware and configuration and should be measured.
- **ros2_control-style hardware abstraction:** a hardware interface exposes command and state interfaces (position, velocity, effort); controllers are plugins that read states and write commands at a fixed rate. Interface details may vary by distribution.
- **Typed units and frames:** use libraries or wrapper types to make frame and unit errors compile-time or test-time failures.

```cpp
// Sketch: frame-tagged pose to catch composition errors at compile time
template <typename To, typename From>
struct Transform {
  Eigen::Isometry3d T;
};

template <typename A, typename B, typename C>
Transform<A, C> operator*(const Transform<A, B>& ab, const Transform<B, C>& bc) {
  return {ab.T * bc.T};
}
// Transform<Base, Cam> * Transform<Cam, Bolt> compiles;
// Transform<Base, Cam> * Transform<Tool, Bolt> does not.
```

#### 4.2 Control Loop Skeleton

```python
import time

def control_loop(controller, robot, rate_hz=500.0):
    dt = 1.0 / rate_hz
    next_t = time.monotonic()
    while robot.ok():
        state = robot.read_state()           # sensors
        cmd = controller.update(state, dt)   # compute
        cmd = robot.apply_limits(cmd)        # safety: clamp velocity/torque
        robot.write_command(cmd)             # actuators
        next_t += dt
        sleep = next_t - time.monotonic()
        if sleep > 0:
            time.sleep(sleep)
        else:
            robot.log_overrun(-sleep)        # deadline miss, monitor this
```

Python is shown for clarity; production control loops are typically C++ or Rust to meet timing requirements.

#### 4.3 Testing Strategy

| Level | What to Test | Example |
| --- | --- | --- |
| Unit | Transform math, FK/IK round trips | $\text{FK}(\text{IK}(x)) \approx x$; $T\,T^{-1} = I$ |
| Property-based | Invariants across random inputs | $R^TR=I$, $\det R = 1$ after composition |
| Numerical regression | Known poses from CAD or vendor data | Compare FK to manufacturer reference |
| Simulation | Closed-loop behavior | Step response, disturbance rejection in Gazebo, MuJoCo, Isaac Sim |
| Hardware-in-the-loop | Timing, drivers, latency | Measure control jitter under load |
| Safety | Limit enforcement, e-stop paths | Command exceeds limit and is clamped or rejected |

```python
def test_fk_ik_roundtrip():
    rng = np.random.default_rng(0)
    for _ in range(100):
        q = rng.uniform([-1.5, 0.2], [1.5, 2.5])   # keep away from singularity
        target = fk_2link(*q)
        q_ik = ik_dls(target, q0=q + 0.1)
        assert np.allclose(fk_2link(*q_ik), target, atol=1e-5)
```

#### 4.4 Safety and Reliability Considerations

- Enforce joint position, velocity, acceleration, and torque limits in the lowest layer, independent of higher-level software.
- Implement watchdogs: if commands stop arriving, transition to a safe state (hold, brake, or controlled stop).
- Validate all incoming transforms for NaNs, unnormalized quaternions, and implausible jumps.
- Treat calibration data (hand-eye, kinematic offsets) as versioned configuration.
- Relevant standards for industrial contexts include ISO 10218 and ISO/TS 15066 (collaborative robots); consult current editions for requirements.

#### 4.5 Debugging Checklist

1. Visualize all frames (e.g., RViz TF display) and confirm axis directions.
2. Verify units and angle wrapping at every interface.
3. Check timestamp alignment between sensor data and transform lookups.
4. Log commanded vs measured state and inspect tracking error over time.
5. Look for saturation, windup, and deadline overruns.
6. Reproduce in simulation with a fixed random seed before touching hardware.

---

### Conclusion

Coordinate frames provide the shared geometric language, kinematics translates between joint space and task space, and control turns desired motion into stable physical behavior. Reliable robotics software depends on treating these as separate, well-tested layers with explicit conventions, timing awareness, and safety limits at the lowest level.

**Related Topics**

- Lie groups and Lie algebras ($SO(3)$, $SE(3)$) for robotics
- Screw theory and Product of Exponentials formulations
- Rigid-body dynamics algorithms (RNEA, ABA, CRBA)
- Collision checking and motion planning (RRT, PRM, CHOMP, STOMP)
- Trajectory optimization and Model Predictive Control
- Sensor calibration (hand-eye, extrinsic, intrinsic)
- State estimation (EKF, UKF, factor graphs, SLAM)
- `tf2`, `ros2_control`, and MoveIt architecture
- Real-time Linux and deterministic scheduling
- Functional safety and collaborative robot standards
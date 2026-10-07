## Trajectory Tracking Control


### Overview

**Trajectory tracking control** is the problem of making an Autonomous Mobile Robot (AMR) follow a *time-parameterized* reference path $(x_r(t), y_r(t), \theta_r(t))$ with reference velocities $(v_r(t), \omega_r(t))$. It differs from two related problems:

| Problem | Reference | Time dependence | Typical goal |
| --- | --- | --- | --- |
| **Point stabilization** (regulation) | A fixed pose | None | Drive to a goal pose and stop |
| **Path following** | A geometric curve | None (speed chosen freely) | Stay on the curve, speed is a separate degree of freedom |
| **Trajectory tracking** | A curve plus timing | Explicit | Be at the right place at the right *time* |

Tracking matters in AMR fleets because time-stamped trajectories are how multi-robot planners de-conflict traffic at intersections, how docking maneuvers are sequenced, and how a local planner's output (e.g., from a sampling or optimization planner) is realized by the drive system.

**Key Points**

- The controller sits between the trajectory planner and the low-level wheel/motor velocity loops.
- Its inputs are the reference trajectory and a pose estimate (from localization/odometry); its outputs are body-frame velocity commands $(v, \omega)$ (or wheel speeds, steering angle, etc.).
- The kinematic controller is usually cascaded with a faster dynamic (wheel velocity/torque) loop.

### Robot Kinematic Models

#### Differential drive (unicycle model)

State $\mathbf{q} = [x, y, \theta]^T$, inputs $\mathbf{u} = [v, \omega]^T$:

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \omega$$

Wheel speeds for wheel radius $r$ and track width $L$:

$$\omega_R = \frac{v + \omega L/2}{r}, \qquad \omega_L = \frac{v - \omega L/2}{r}$$

The model is subject to the **nonholonomic constraint** (no lateral slip):

$$\dot{x}\sin\theta - \dot{y}\cos\theta = 0$$

#### Car-like / Ackermann (bicycle model)

With wheelbase $\ell$ and steering angle $\delta$, referenced to the rear axle:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \frac{v}{\ell}\tan\delta$$

The unicycle model can be used for control design, mapping $\omega = \frac{v}{\ell}\tan\delta$ and enforcing $|\delta| \le \delta_{max}$ (a minimum turning radius $R_{min} = \ell/\tan\delta_{max}$).

#### Omnidirectional / mecanum / swerve

These are holonomic in the plane: $\dot{\mathbf{q}} = R(\theta)[v_x, v_y, \omega]^T$, so each of $x, y, \theta$ can be controlled independently. Tracking is simpler (a full-state feedback law with no nonholonomic constraint), but the same structure applies.

### Tracking Error Formulation

Given the actual pose $\mathbf{q}=[x,y,\theta]^T$ and reference pose $\mathbf{q}_r=[x_r,y_r,\theta_r]^T$, define the **error in the robot body frame**:

$$\begin{bmatrix} e_x \\ e_y \\ e_\theta \end{bmatrix} =
\begin{bmatrix} \cos\theta & \sin\theta & 0 \\ -\sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix}
\begin{bmatrix} x_r - x \\ y_r - y \\ \theta_r - \theta \end{bmatrix}$$

Here $e_x$ is the longitudinal (along-track) error, $e_y$ is the lateral (cross-track) error, and $e_\theta$ is the heading error, which should be wrapped to $(-\pi, \pi]$.

Differentiating gives the **error dynamics**:

$$\dot{e}_x = \omega e_y - v + v_r\cos e_\theta$$



$$\dot{e}_y = -\omega e_x + v_r\sin e_\theta$$



$$\dot{e}_\theta = \omega_r - \omega$$

The control objective is $\mathbf{e} \to 0$ as $t \to \infty$.

**Reference feasibility.** The reference must satisfy the same kinematics:

$$\dot{x}_r = v_r\cos\theta_r, \quad \dot{y}_r = v_r\sin\theta_r, \quad \dot{\theta}_r = \omega_r$$

with $v_r$ and $\omega_r$ within the robot's velocity and acceleration limits. Infeasible references cannot be tracked exactly regardless of the controller.

### Control Architecture

```mermaid
flowchart LR
    A[Global Planner] --> B[Trajectory Generator / Local Planner]
    B -->|"q_r(t), v_r(t), w_r(t)"| C[Trajectory Tracking Controller]
    D[Localization / State Estimator] -->|"q(t)"| C
    C -->|"v_cmd, w_cmd"| E[Velocity Limiter / Smoother]
    E --> F[Inverse Kinematics]
    F -->|"wheel speed refs"| G[Motor Velocity Loops]
    G --> H[Robot Plant]
    H --> D
    H -->|"wheel encoders, IMU"| D
```

A typical hierarchy has a tracking controller running at 20–100 Hz and motor velocity loops running at 1 kHz or more [Inference: exact rates vary by platform and hardware].

### Control Law 1: Kanayama Nonlinear Tracking Controller

The classic kinematic law (Kanayama et al., 1990):

$$v = v_r\cos e_\theta + k_x e_x$$



$$\omega = \omega_r + v_r\left(k_y e_y + k_\theta \sin e_\theta\right)$$

with $k_x, k_y, k_\theta > 0$ and $v_r > 0$.

**Stability sketch.** Consider the Lyapunov candidate:

$$V = \frac{1}{2}\left(e_x^2 + e_y^2\right) + \frac{1 - \cos e_\theta}{k_y}$$

Substituting the error dynamics and the control law gives:

$$\dot{V} = -k_x e_x^2 - \frac{v_r k_\theta}{k_y}\sin^2 e_\theta \le 0$$

By LaSalle's invariance principle (for $v_r$ bounded and persistently nonzero), the error converges to zero. The stability is local in $e_\theta$ (it holds for $|e_\theta| < \pi$).

**Key Points**

- Simple, cheap, and predictable; a good baseline.
- Requires $v_r$ not to vanish for the lateral gains to be effective. When $v_r \to 0$ (stop/start), the $e_y$ correction disappears, since the robot cannot correct lateral error without moving forward.
- Gains are typically tuned so the closed-loop error dynamics linearized about $\mathbf{e}=0$ have damping ratio $\zeta \approx 0.7$–$1$.

### Control Law 2: Linearized (Gain-Scheduled) State Feedback

Linearizing the error dynamics about $\mathbf{e} = 0$ with $v = v_r + u_1$, $\omega = \omega_r + u_2$:

$$\dot{\mathbf{e}} =
\underbrace{\begin{bmatrix} 0 & \omega_r & 0 \\ -\omega_r & 0 & v_r \\ 0 & 0 & 0 \end{bmatrix}}_{A(t)}
\mathbf{e} +
\underbrace{\begin{bmatrix} -1 & 0 \\ 0 & 0 \\ 0 & -1 \end{bmatrix}}_{B}
\begin{bmatrix} u_1 \\ u_2 \end{bmatrix}$$

A state feedback $\mathbf{u} = -K\mathbf{e}$ can be designed by:

1. **Pole placement** on the frozen-time system, with gains scheduled on $(v_r, \omega_r)$. A common closed-form choice uses a natural frequency $\omega_n$ and damping $\zeta$:



   $$k_1 = k_3 = 2\zeta\omega_n, \qquad k_2 = \frac{\omega_n^2 - \omega_r^2}{v_r}$$
2. **LQR** on the time-varying system, solving the Riccati equation at sampled operating points, or solving the time-varying Riccati differential equation along the trajectory.

The scheduled controller is stable for slowly varying $(v_r, \omega_r)$ [Inference: frozen-time stability does not strictly guarantee time-varying stability; a formal analysis requires bounds on the variation rate].

### Control Law 3: Input-Output Feedback Linearization

Choose a **look-ahead point** offset a distance $d > 0$ ahead of the axle along the heading:

$$\mathbf{p} = \begin{bmatrix} x + d\cos\theta \\ y + d\sin\theta \end{bmatrix}$$

Its velocity is:

$$\dot{\mathbf{p}} =
\underbrace{\begin{bmatrix} \cos\theta & -d\sin\theta \\ \sin\theta & d\cos\theta \end{bmatrix}}_{M(\theta)}
\begin{bmatrix} v \\ \omega \end{bmatrix}$$

The matrix $M$ is invertible for $d \neq 0$ ($\det M = d$). Define a virtual control $\mathbf{w}$ for the point:

$$\mathbf{w} = \dot{\mathbf{p}}_r + K_p(\mathbf{p}_r - \mathbf{p})$$

and compute:

$$\begin{bmatrix} v \\ \omega \end{bmatrix} = M^{-1}(\theta)\,\mathbf{w}$$

The point $\mathbf{p}$ then obeys the linear error dynamics $\dot{\mathbf{e}}_p = -K_p\mathbf{e}_p$, converging exponentially for $K_p > 0$.

**Key Points**

- Reduces the problem to two decoupled first-order systems, making gain tuning intuitive.
- Only the point $\mathbf{p}$ is tracked; the heading is not controlled directly. It is determined by the "zero dynamics," which are stable for forward motion ($v > 0$), but can become unstable when reversing.
- Works even when $v_r = 0$ momentarily (no singularity), unlike the Kanayama law's lateral correction.
- Smaller $d$ gives tighter tracking of the axle point, but noise amplification in $\omega$ grows as $1/d$.

### Control Law 4: Dynamic Feedback Linearization

To avoid the tracking offset $d$, add a state for velocity and treat linear acceleration $a$ as an input. With $\dot{v} = a$:

$$\ddot{x} = a\cos\theta - v\omega\sin\theta, \qquad \ddot{y} = a\sin\theta + v\omega\cos\theta$$

Inverting for $(a, \omega)$ gives (for $v \ne 0$):

$$\begin{bmatrix} a \\ \omega \end{bmatrix} =
\begin{bmatrix} \cos\theta & \sin\theta \\ -\frac{\sin\theta}{v} & \frac{\cos\theta}{v} \end{bmatrix}
\begin{bmatrix} u_x \\ u_y \end{bmatrix}$$

where $u_x = \ddot{x}_r + k_{d}(\dot{x}_r - \dot{x}) + k_p(x_r - x)$ (similarly for $u_y$). This makes the robot's actual center track the reference with a fully linear second-order error system. The singularity at $v = 0$ must be handled (e.g., switching to a regulation mode near stops).

### Control Law 5: Sliding Mode Control

Define the sliding surfaces from the error:

$$s_1 = \dot{e}_x + \lambda_x e_x, \qquad s_2 = \dot{e}_y + \lambda_y e_y + \mu\,\text{sign}(v_r)\,e_\theta$$

and apply control $\mathbf{u} = \mathbf{u}_{eq} + \mathbf{u}_{sw}$, with $\mathbf{u}_{sw} = -K\,\text{sat}(\mathbf{s}/\phi)$. The boundary layer $\phi$ replaces $\text{sign}(\cdot)$ to reduce chattering.

**Key Points**

- Robust to bounded matched disturbances and parameter uncertainty (e.g., wheel slip, payload changes).
- Chatter is a concern for the actuators; boundary layers and higher-order sliding modes trade robustness for smoothness.

### Control Law 6: Model Predictive Control (MPC)

MPC computes the control by solving a finite-horizon optimization at each cycle.

**Discrete-time error model** (with sampling time $T_s$), or the full nonlinear model $\mathbf{q}_{k+1} = f(\mathbf{q}_k, \mathbf{u}_k)$:

$$\min_{\mathbf{u}_{0:N-1}} \; \sum_{k=0}^{N-1}\left( \|\mathbf{q}_k - \mathbf{q}_{r,k}\|_Q^2 + \|\mathbf{u}_k - \mathbf{u}_{r,k}\|_R^2 + \|\Delta\mathbf{u}_k\|_S^2 \right) + \|\mathbf{q}_N - \mathbf{q}_{r,N}\|_P^2$$

subject to:

$$\mathbf{q}_{k+1} = f(\mathbf{q}_k,\mathbf{u}_k), \quad \mathbf{q}_0 = \hat{\mathbf{q}}$$



$$v_{min} \le v_k \le v_{max}, \quad |\omega_k| \le \omega_{max}, \quad |\Delta v_k| \le a_{max}T_s, \quad |\Delta\omega_k| \le \alpha_{max}T_s$$

Optionally, obstacle constraints such as $\|\mathbf{p}_k - \mathbf{c}_j\| \ge r_j$ can be added.

Only the first control $\mathbf{u}_0^*$ is applied; the problem is re-solved at the next step (receding horizon).

**Key Points**

- Natively handles **actuator limits, acceleration bounds, and constraints**, which the analytical laws above only handle by saturation.
- Anticipates upcoming curvature using the preview of the reference, reducing corner-cutting.
- Cost: computational load. Solvers used in practice include OSQP or qpOASES (for linearized/QP formulations) and acados, CasADi with IPOPT, or FORCES Pro (for nonlinear MPC) [Inference: solver choice depends on the platform and real-time budget].
- Stability guarantees require terminal cost/constraint design, which is often omitted in practical implementations.

### Control Law 7: Geometric Path-Tracking Laws (Pure Pursuit and Stanley)

Although geometric, these are widely deployed for trajectory tracking where timing is loosely enforced.

**Pure Pursuit.** Choose a **lookahead point** on the reference at distance $L_d$ from the robot. The curvature to reach it is:

$$\kappa = \frac{2\sin\alpha}{L_d}, \qquad \omega = v\kappa$$

where $\alpha$ is the angle between the robot heading and the line to the lookahead point. A speed-dependent lookahead $L_d = k_v v + L_0$ is common.

**Stanley controller** (front-axle referenced, for car-like robots):

$$\delta = e_\psi + \arctan\left(\frac{k\,e_{ct}}{v_s + k_s}\right)$$

where $e_\psi$ is the heading error relative to the path tangent, $e_{ct}$ is the cross-track error at the front axle, $v_s$ is the speed, and $k_s$ is a softening constant to avoid division by zero at low speed.

**Key Points**

- Extremely simple and robust; the standard choice in many navigation stacks.
- Pure pursuit cuts corners at high curvature and depends heavily on $L_d$: small $L_d$ oscillates, large $L_d$ cuts corners.
- Neither law inherently tracks *time*; a separate longitudinal (speed/along-track) controller is needed for true trajectory tracking.

### Longitudinal Timing and Along-Track Control

To respect the timestamps of the trajectory, separate the problem:

1. **Lateral control** minimizes $e_y$ and $e_\theta$.
2. **Longitudinal control** regulates the along-track error $e_x$ using a velocity command:

$$v = v_r + k_x e_x + k_i \int e_x\,dt$$

Care is needed with the integral term (anti-windup clamping) so the robot does not surge after a blocked interval. Practical systems often implement **time-scaling**: if the robot falls behind (e.g., because of an obstacle), the reference clock $t_r$ is slowed rather than letting $e_x$ grow unbounded:

$$\dot{t}_r = \frac{1}{1 + \beta\,|e_x|}$$

This turns strict tracking into a *virtual-time* tracking scheme, preserving the path while re-timing.

### Dynamic Layer and Actuator Considerations

The kinematic controllers assume the commanded $(v,\omega)$ is achieved instantly. In reality:

- **Actuator lag**: wheel velocity loops approximate first-order lags with time constant $\tau$. Compensation options include reference feedforward, Smith-predictor-style latency compensation, or including the lag as a state in MPC.
- **Torque/acceleration limits**: enforce $|\dot{v}| \le a_{max}$ and $|\dot{\omega}| \le \alpha_{max}$ via rate limiters or in MPC constraints.
- **Dynamic model tracking** (computed torque):

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + F(\dot{\mathbf{q}}) = B\boldsymbol{\tau}$$

used when payload variations or high speeds make the kinematic assumption inadequate.

- **Wheel slip**: violates the no-slip constraint. Mitigations include slip-aware kinematic models, adaptive/sliding-mode controllers, and lower acceleration limits on low-friction surfaces.
- **Latency and estimation delay**: predict the pose forward by the known delay $T_d$ before computing the error: $\hat{\mathbf{q}}(t) \approx \mathbf{q}(t - T_d) + \int_{t-T_d}^{t} f(\mathbf{q},\mathbf{u})\,d\tau$.

### Worked Example: Kanayama Controller Implementation

**Example** (Python, differential drive, discrete-time simulation):

```python
import numpy as np

def wrap_angle(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

class KanayamaTracker:
    def __init__(self, kx=1.5, ky=8.0, ktheta=3.0,
                 v_max=1.0, w_max=1.5):
        self.kx, self.ky, self.kt = kx, ky, ktheta
        self.v_max, self.w_max = v_max, w_max

    def compute(self, q, q_ref, v_ref, w_ref):
        x, y, th = q
        xr, yr, thr = q_ref

        # Error in the robot body frame
        dx, dy = xr - x, yr - y
        ex =  np.cos(th) * dx + np.sin(th) * dy
        ey = -np.sin(th) * dx + np.cos(th) * dy
        eth = wrap_angle(thr - th)

        # Kanayama control law
        v = v_ref * np.cos(eth) + self.kx * ex
        w = w_ref + v_ref * (self.ky * ey + self.kt * np.sin(eth))

        # Saturation
        v = np.clip(v, -self.v_max, self.v_max)
        w = np.clip(w, -self.w_max, self.w_max)
        return v, w, (ex, ey, eth)

def step(q, v, w, dt):
    x, y, th = q
    return np.array([x + v * np.cos(th) * dt,
                     y + v * np.sin(th) * dt,
                     wrap_angle(th + w * dt)])

# Reference: circle of radius R at constant speed
R, v_r, dt, T = 2.0, 0.5, 0.02, 30.0
w_r = v_r / R
ctrl = KanayamaTracker()

q = np.array([0.5, -0.5, 0.3])   # initial pose with error
log = []
for k in range(int(T / dt)):
    t = k * dt
    q_ref = np.array([R * np.sin(w_r * t),
                      R * (1 - np.cos(w_r * t)),
                      w_r * t])
    v, w, e = ctrl.compute(q, q_ref, v_r, w_r)
    q = step(q, v, w, dt)
    log.append((t, *q, *e))

log = np.array(log)
print("Final |e_x|, |e_y|, |e_theta|:", np.abs(log[-1, 4:]))
```

**Output** (representative; exact values depend on gains, step size, and initial conditions):

```plaintext
Final |e_x|, |e_y|, |e_theta|: [~0.00 ~0.00 ~0.00]
```

The errors decay to near zero after an initial transient, and the robot converges onto the circle with the correct phase.

### Example: Feedback Linearization Controller

```python
def feedback_linearization(q, p_ref, dp_ref, d=0.15, kp=2.0,
                           v_max=1.0, w_max=1.5):
    x, y, th = q
    p = np.array([x + d * np.cos(th), y + d * np.sin(th)])

    # Virtual control for the look-ahead point
    w_virt = dp_ref + kp * (p_ref - p)

    # Invert M(theta) = [[cos, -d sin], [sin, d cos]]
    M_inv = np.array([[ np.cos(th),      np.sin(th)],
                      [-np.sin(th) / d,  np.cos(th) / d]])
    v, w = M_inv @ w_virt
    return np.clip(v, -v_max, v_max), np.clip(w, -w_max, w_max)
```

### Example: Linear MPC Skeleton (CVXPY)

```python
import cvxpy as cp
import numpy as np

def linear_mpc(q0, q_ref, u_ref, Ts, N=15,
               Q=np.diag([10, 10, 2]), R=np.diag([0.5, 0.1]),
               v_lim=(0.0, 1.0), w_lim=(-1.5, 1.5)):
    e = cp.Variable((3, N + 1))
    du = cp.Variable((2, N))
    cost, cons = 0, [e[:, 0] == q0 - q_ref[:, 0]]
    for k in range(N):
        vr, wr = u_ref[:, k]
        th_r = q_ref[2, k]
        # Linearized error model in the global frame (Euler discretized)
        A = np.array([[1, 0, -vr * np.sin(th_r) * Ts],
                      [0, 1,  vr * np.cos(th_r) * Ts],
                      [0, 0, 1]])
        B = np.array([[np.cos(th_r) * Ts, 0],
                      [np.sin(th_r) * Ts, 0],
                      [0,                 Ts]])
        cons += [e[:, k + 1] == A @ e[:, k] + B @ du[:, k]]
        cons += [vr + du[0, k] >= v_lim[0], vr + du[0, k] <= v_lim[1],
                 wr + du[1, k] >= w_lim[0], wr + du[1, k] <= w_lim[1]]
        cost += cp.quad_form(e[:, k], Q) + cp.quad_form(du[:, k], R)
    cost += cp.quad_form(e[:, N], Q)
    cp.Problem(cp.Minimize(cost), cons).solve(solver=cp.OSQP)
    return u_ref[:, 0] + du.value[:, 0]   # apply first input only
```

[Inference: this is a minimal skeleton; a production implementation needs warm-starting, a compiled solver, and real-time budget checks.]

### Controller Comparison

| Controller | Handles constraints | Robust to disturbances | Computation | Behavior at $v_r = 0$ | Typical use |
| --- | --- | --- | --- | --- | --- |
| Kanayama | Saturation only | Low–moderate | Very low | Loses lateral correction | Baseline, indoor AMRs |
| Linear state feedback / LQR | Saturation only | Moderate | Low | Gain scheduling needed | Smooth reference following |
| Feedback linearization | Saturation only | Low–moderate | Very low | Works (offset point) | Simple, stable tracking |
| Dynamic feedback linearization | Saturation only | Low–moderate | Low | Singular at $v=0$ | High-accuracy tracking |
| Sliding mode | Saturation only | High | Low | Depends on design | Uncertain dynamics, slip |
| MPC | Explicit | Moderate–high | Medium–high | Handled naturally | Constrained, high-performance AMRs |
| Pure pursuit / Stanley | Limited | Low–moderate | Very low | Needs speed floor | Geometric path tracking |

### Gain Tuning Methodology

1. **Verify the reference first.** Check velocity/acceleration feasibility and curvature ($|\kappa| \le 1/R_{min}$) before tuning the controller.
2. **Start with the longitudinal channel** ($k_x$): choose a bandwidth 3–5 times slower than the velocity-loop bandwidth to avoid interacting with actuator dynamics.
3. **Tune lateral and heading gains together** ($k_y, k_\theta$): use the linearized closed-loop characteristic polynomial. For Kanayama-type controllers, a common guideline is $k_y = \frac{\omega_n^2}{v_r}$ and $k_\theta = 2\zeta\omega_n$ [Inference: rule of thumb, not a universal result].
4. **Test with step-like disturbances**, i.e., an initial lateral offset of 0.2–0.5 m and 20–30° heading error, and inspect overshoot and settling time.
5. **Evaluate on hardware** with the measured pose-latency; reduce gains if oscillation appears.
6. **Add a low-pass filter** on the commanded $\omega$ if encoder/localization noise is amplified.

### Performance Metrics

- **RMS cross-track error**: $\sqrt{\frac{1}{N}\sum e_{y,i}^2}$
- **Max along-track error** $\max|e_x|$ (timing accuracy)
- **Heading RMS error**
- **Settling time** to within 5% of the initial error
- **Control effort / smoothness**: $\int \|\dot{\mathbf{u}}\|^2 dt$ and peak jerk
- **Constraint violations** (count of saturations/limit hits)
- **Computation time** (mean and worst-case per cycle)

### Common Failure Modes and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Sustained oscillation around the path | Gains too high relative to actuator/sensing latency | Lower $k_y, k_\theta$; add latency compensation |
| Corner cutting | Large pure-pursuit lookahead; ignoring curvature | Speed-dependent lookahead; MPC with preview |
| Robot "spins" at start | Large initial heading error with a high $k_\theta$ | Rotate-in-place phase, or clamp $\omega$ |
| Runaway along-track error | Integral windup, blocked path | Anti-windup, virtual-time scaling |
| Jerky commands | Noisy pose estimate, no command filtering | Filter the pose/commands; rate limiters |
| Divergence near stops | Singularity at $v \to 0$ | Switch to point-stabilization mode |
| Persistent lateral bias | Odometry drift/wheel-radius error | Calibrate; fuse with LiDAR localization |
| Reversal instability (feedback linearization) | Unstable zero dynamics for $v < 0$ | Use a rear-offset point or a different law |

### Switching to Point Stabilization at the Goal

Trajectory trackers degrade when $v_r \to 0$, so a hybrid scheme is typical:

```mermaid
stateDiagram-v2
    [*] --> Tracking
    Tracking --> Approach: distance to goal < d_switch
    Approach --> Align: position error < eps_pos
    Align --> Done: heading error < eps_theta
    Approach --> Tracking: replan / new trajectory
    Done --> [*]
```

A common point-stabilization law uses polar coordinates $(\rho, \alpha, \beta)$ (Aicardi/Siegwart):

$$v = k_\rho\rho, \qquad \omega = k_\alpha\alpha + k_\beta\beta$$

with stability conditions $k_\rho > 0,\; k_\beta < 0,\; k_\alpha - k_\rho > 0$.

### Practical Implementation in ROS 2 / Nav2

- **Controller plugins** in Nav2 implement the `nav2_core::Controller` interface, taking the current pose and velocity and returning a `TwistStamped`.
- Commonly available controllers include DWB, Regulated Pure Pursuit, MPPI (a sampling-based MPC variant), and Rotation Shim wrappers [Inference: the exact set depends on the Nav2 release; consult the documentation for the installed version].
- Key parameters to configure: `controller_frequency`, velocity/acceleration limits (`max_vel_x`, `max_vel_theta`, `acc_lim_x`), lookahead distances, goal tolerances (`xy_goal_tolerance`, `yaw_goal_tolerance`), and critic/cost weights for MPPI.
- The controller output feeds a **velocity smoother** node before reaching the base driver on `cmd_vel`.

Example parameter fragment (Regulated Pure Pursuit, illustrative values):

```yaml
controller_server:
  ros__parameters:
    controller_frequency: 20.0
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      desired_linear_vel: 0.6
      lookahead_dist: 0.6
      min_lookahead_dist: 0.3
      max_lookahead_dist: 0.9
      lookahead_time: 1.5
      use_velocity_scaled_lookahead_dist: true
      use_regulated_linear_velocity_scaling: true
      regulated_linear_scaling_min_radius: 0.9
      allow_reversing: false
```

### Simulation and Validation Workflow

1. **Kinematic simulation** (Python/MATLAB) to validate the control law in isolation.
2. **Add actuator dynamics, latency, noise, and slip** to test robustness.
3. **Physics simulation** (Gazebo, Isaac Sim, Webots) with the full navigation stack.
4. **Hardware-in-the-loop** with recorded reference trajectories: figure-eights, circles of different radii, lane changes, and S-curves.
5. **On-robot trials** in representative environments (floor friction, payloads, speeds), logging tracking errors and control saturation.

**Conclusion**

Trajectory tracking control converts a time-parameterized plan into feasible, stable velocity commands. Nonholonomic kinematics make the problem nontrivial: simple proportional laws fail, so designs rely on error-frame Lyapunov analysis (Kanayama), feedback linearization, or receding-horizon optimization. The choice reflects a trade-off among computational cost, constraint handling, and robustness: analytical laws are cheap and dependable, sliding mode adds disturbance rejection, and MPC delivers the best constrained performance. Regardless of the law selected, real AMRs need feasible references, latency compensation, along-track timing logic, velocity smoothing, and a hand-off to point stabilization at stops.

**Related Topics**

- Model Predictive Control for AMRs (nonlinear MPC, MPPI, terminal constraints)
- Path following vs. trajectory tracking (path-parameterized control, virtual-target methods)
- Point stabilization and docking control
- Velocity and acceleration profile generation (trapezoidal, S-curve, time-optimal parameterization)
- Adaptive and robust control (slip estimation, payload adaptation)
- Wheel-level control (PID, field-oriented motor control, encoder filtering)
- State estimation for control (EKF, sensor fusion, latency compensation)
- Multi-robot coordination and time-parameterized traffic management
- Lyapunov stability and control barrier functions for safe tracking
- Nav2 controller plugin development
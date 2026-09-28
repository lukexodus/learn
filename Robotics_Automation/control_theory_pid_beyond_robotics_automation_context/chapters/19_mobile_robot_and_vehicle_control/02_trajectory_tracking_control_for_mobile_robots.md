## Trajectory Tracking Control for Mobile Robots


### Overview

Trajectory tracking control addresses the problem of designing control laws that drive a mobile robot to follow a time-parameterized reference path $(x_d(t), y_d(t), \theta_d(t))$ as closely as possible, given the robot's kinematic (or dynamic) model. This is distinct from **path following**, where the reference is a geometric curve with no explicit time parameterization (the robot must stay on the path but has freedom in its speed profile), and from **point stabilization**, where the goal is convergence to a single fixed pose. Trajectory tracking is fundamentally complicated for wheeled mobile robots by the nonholonomic constraint: Brockett's theorem establishes that no smooth, time-invariant, static-state feedback law can stabilize a nonholonomic system to a fixed point, which motivates the time-varying and discontinuous control strategies discussed below, though time-invariant tracking laws for *moving* (non-stationary) reference trajectories remain achievable.

### Key Points

- **Tracking error frame**: Tracking control is typically formulated in the robot's body-fixed error coordinates rather than global coordinates, since the resulting error dynamics have a more tractable, near-linear structure close to zero error.
- **Persistent excitation requirement**: Most unicycle tracking controllers require the reference trajectory to have non-vanishing linear velocity (or angular velocity) to guarantee asymptotic stability; this reflects Brockett's obstruction and is why fixed-point stabilization requires separate techniques (e.g., discontinuous or time-varying feedback).
- **Kinematic vs. dynamic-level control**: A kinematic tracking controller outputs desired $(v, \omega)$ commands assuming these can be realized instantaneously; a lower-level velocity or torque controller (or the dynamic model directly) is then required to actually achieve those commanded velocities, especially at higher speeds where wheel slip and inertia become significant.

### Error Dynamics for the Unicycle Model

Given the reference trajectory $(x_d, y_d, \theta_d)$ satisfying $\dot{x}_d = v_d\cos\theta_d$, $\dot{y}_d = v_d\sin\theta_d$, $\dot{\theta}_d = \omega_d$, define the tracking error in the robot's body frame:

$$\begin{bmatrix} e_x \\ e_y \\ e_\theta \end{bmatrix} = \begin{bmatrix} \cos\theta & \sin\theta & 0 \\ -\sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix} \begin{bmatrix} x_d - x \\ y_d - y \\ \theta_d - \theta \end{bmatrix}$$

Differentiating and substituting the unicycle kinematics yields the standard error dynamics:

$$\dot{e}_x = \omega e_y - v + v_d\cos e_\theta$$



$$\dot{e}_y = -\omega e_x + v_d\sin e_\theta$$



$$\dot{e}_\theta = \omega_d - \omega$$

These equations are the basis for essentially every kinematic tracking controller for differential-drive robots.

### Kanayama-Style Tracking Controller

A widely used control law (after Kanayama et al.) chooses:

$$v = v_d\cos e_\theta + k_x e_x$$



$$\omega = \omega_d + k_y v_d e_y + k_\theta v_d \sin e_\theta$$

with positive gains $k_x, k_y, k_\theta$.

**Key characteristics:**

- Using the Lyapunov candidate $V = \frac{1}{2}(e_x^2 + e_y^2) + \frac{1}{k_y}(1-\cos e_\theta)$, this control law renders the tracking error dynamics asymptotically stable, provided the reference velocities $v_d$, $\omega_d$ remain bounded and $v_d$ does not converge to zero (persistent excitation).
- Intuitively: $k_x e_x$ speeds up or slows down the robot to correct along-track error; the $\omega$ terms correct cross-track error $e_y$ and heading error $e_\theta$ jointly, since correcting $e_y$ for a nonholonomic vehicle necessarily requires first adjusting heading.
- **[Inference]** Gain tuning trade-offs are qualitatively similar to standard second-order controller tuning: higher gains improve convergence speed but amplify sensitivity to reference-trajectory discontinuities and sensor noise; in practice gains are often tuned empirically or scheduled with speed.

### Feedback Linearization Approach

An alternative, widely used in practice, applies input-output feedback linearization by controlling a point offset from the robot's kinematic center (avoiding the singularity in the direct unicycle Jacobian).

Define a reference point at distance $b>0$ ahead of the robot center along its heading:

$$x_b = x + b\cos\theta, \qquad y_b = y + b\sin\theta$$

Its velocity is related to $(v,\omega)$ by an invertible matrix:

$$\begin{bmatrix} \dot{x}_b \\ \dot{y}_b \end{bmatrix} = \begin{bmatrix} \cos\theta & -b\sin\theta \\ \sin\theta & b\cos\theta \end{bmatrix} \begin{bmatrix} v \\ \omega \end{bmatrix}$$

Choosing auxiliary linear control inputs $u_x = \dot{x}_{b,d} + k_x(x_{b,d}-x_b)$, $u_y = \dot{y}_{b,d} + k_y(y_{b,d}-y_b)$ for the offset point, the actual $(v,\omega)$ commands are recovered by inverting the matrix above:

$$\begin{bmatrix} v \\ \omega \end{bmatrix} = \begin{bmatrix} \cos\theta & \sin\theta \\ -\sin\theta/b & \cos\theta/b \end{bmatrix} \begin{bmatrix} u_x \\ u_y \end{bmatrix}$$

**Key characteristics:**

- This reduces the nonlinear tracking problem to two decoupled linear tracking problems in $x_b, y_b$, for which standard PID or LQR design applies directly.
- The matrix inversion is singular only at $b=0$; choosing $b>0$ (a point strictly ahead of the axle) avoids the singularity that appears if one attempts this transformation at the robot's own reference point.
- This method is closely related to, and in practice often implemented as, a form of **pure pursuit** or lookahead-point tracking, widely used in outdoor and field robotics.

### Pure Pursuit (Geometric Tracking)

Pure pursuit is a widely deployed, geometrically motivated tracking algorithm, especially common for path following in autonomous ground vehicles:

1. Select a lookahead point on the reference path at distance $L_d$ (lookahead distance) ahead of the robot's current position.
2. Compute the curvature of the circular arc connecting the robot's current pose to the lookahead point: $\kappa = \frac{2y'}{L_d^2}$, where $y'$ is the lateral offset of the lookahead point in the robot's body frame.
3. For a bicycle-model vehicle, convert curvature to steering angle via $\phi = \arctan(\kappa L)$, where $L$ is the wheelbase.

**Key characteristics:**

- Lookahead distance $L_d$ is the primary tuning parameter: larger $L_d$ produces smoother but less accurate tracking (cutting corners), smaller $L_d$ improves accuracy but risks oscillation and instability, particularly at higher speeds.
- **[Inference]** A common refinement makes $L_d$ speed-dependent (larger lookahead at higher speed) to maintain consistent stability margins across the vehicle's operating envelope, though the appropriate scaling relationship is typically tuned per platform.
- Pure pursuit does not explicitly use a Lyapunov-based stability guarantee in its basic form; it is valued primarily for its simplicity, robustness, and intuitive geometric tuning rather than formal optimality.

### Model Predictive Control (MPC) for Tracking

MPC formulates tracking as a receding-horizon constrained optimization: at each timestep, solve

$$\min_{u_{0:N-1}} \sum_{k=0}^{N-1} \left[ \|x_k - x_{d,k}\|^2_Q + \|u_k\|^2_R \right] + \|x_N - x_{d,N}\|^2_{Q_f}$$

subject to the robot's kinematic (or dynamic) model as equality constraints and actuator limits (velocity, acceleration, steering angle) as inequality constraints, then apply only the first control input $u_0$ and re-solve at the next timestep.

**Key characteristics:**

- MPC naturally incorporates input and state constraints (e.g., maximum wheel speed, steering angle limits, obstacle-avoidance corridors) directly in the optimization, which geometric methods like pure pursuit handle only heuristically or not at all.
- Computational cost is the primary practical constraint; the optimization must be solved within one control cycle, motivating the use of linearized models (linear time-varying MPC around the reference trajectory) for real-time feasibility on embedded hardware.
- **[Unverified]** Relative tracking accuracy of MPC versus classical nonlinear feedback laws depends heavily on model fidelity, horizon length, and constraint tightness in the specific deployment; MPC's primary practical advantage is systematic constraint handling rather than a universal accuracy improvement.

### Comparative Summary

| Method | Stability Guarantee | Constraint Handling | Computational Cost | Typical Use Case |
| --- | --- | --- | --- | --- |
| Kanayama-style Lyapunov control | Formal (Lyapunov, given persistent excitation) | None (post-hoc saturation only) | Very low | Research platforms, indoor robots |
| Feedback linearization (offset point) | Formal (linear system stability) | None (post-hoc saturation only) | Low | Differential-drive, simple tracking tasks |
| Pure pursuit | Heuristic/empirical | Implicit via steering limits | Very low | Field robotics, autonomous vehicles, ROS navigation stacks |
| MPC | Formal under assumptions (with terminal constraints) or empirical in practice | Explicit, systematic | High | Autonomous driving, constrained/cluttered environments |

### Worked Example: Kanayama Controller Correction

Given a differential-drive robot with body-frame error $e_x = 0.1\,\text{m}$, $e_y = 0.05\,\text{m}$, $e_\theta = 0.1\,\text{rad}$, reference $v_d = 0.5\,\text{m/s}$, $\omega_d = 0.2\,\text{rad/s}$, and gains $k_x = 1.0$, $k_y = 3.0$, $k_\theta = 2.0$:

$$v = v_d\cos e_\theta + k_x e_x = 0.5(0.995) + 1.0(0.1) \approx 0.5975\,\text{m/s}$$



$$\omega = \omega_d + k_y v_d e_y + k_\theta v_d \sin e_\theta = 0.2 + 3.0(0.5)(0.05) + 2.0(0.5)(0.0998) \approx 0.2748\,\text{rad/s}$$

The controller commands a slightly higher forward speed (to close the along-track gap $e_x$) and a higher turn rate (to correct both cross-track offset $e_y$ and heading error $e_\theta$) relative to the pure feedforward reference.

### Diagram: Body-Frame Tracking Error Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 420">
<text x="300" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Body-Frame Tracking Error Geometry (svg_diagram)</text>
<g transform="translate(200,280) rotate(-15)">
<rect x="-35" y="-20" width="70" height="40" rx="5" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="2" />
<line x1="0" y1="0" x2="50" y2="0" stroke="#3b5fc0" stroke-width="1.5" marker-end="url(#arrow3)" />
</g>
<text x="150" y="320" font-size="11" fill="#3b5fc0">Robot (x, y, theta)</text>
<circle cx="420" cy="150" r="4" fill="#c0453b" />
<text x="430" y="145" font-size="11" fill="#c0453b">Reference point</text>
<text x="430" y="160" font-size="11" fill="#c0453b">(x_d, y_d, theta_d)</text>
<path d="M 100 350 Q 300 250 420 150" fill="none" stroke="#999" stroke-width="2" stroke-dasharray="6,4" />
<text x="220" y="230" font-size="11" fill="#666">reference trajectory</text>
<line x1="200" y1="280" x2="420" y2="150" stroke="#3b8a4a" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="290" y="200" font-size="11" fill="#3b8a4a">global error vector</text>

<text x="100" y="390" font-size="12" fill="`#1a1a1a`">e_x: along-track error (body frame)</text>

<text x="100" y="408" font-size="12" fill="`#1a1a1a`">e_y: cross-track error (body frame)</text>

</svg>

### Diagram: Tracking Controller Selection Flow

```mermaid
flowchart TD
    A[Trajectory tracking task] --> B{Constraints and computational budget}
    B -->|Simple platform, tight loop, no hard constraints| C[Kanayama / feedback linearization]
    B -->|Path-following, outdoor/field robotics| D[Pure pursuit]
    B -->|Hard state/input constraints, obstacles| E[Model Predictive Control]
    C --> F[Requires persistent excitation: v_d not near zero]
    D --> G[Tune lookahead distance L_d]
    E --> H[Tune horizon N, weights Q, R, solve online]
```

### Common Pitfalls

- **Applying point-stabilization controllers to tracking problems (or vice versa)**: Fixed-point stabilization and moving-trajectory tracking require structurally different control laws due to Brockett's theorem; a controller designed for one does not generally work for the other.
- **Ignoring the persistent excitation requirement**: Kanayama-style and feedback-linearization controllers can lose stability guarantees or exhibit poor performance when the reference trajectory's linear velocity approaches zero (e.g., at a stop point), since $v_d$ appears as a multiplicative gain on the heading-correction terms.
- **Choosing lookahead distance without considering speed**: A fixed pure-pursuit lookahead tuned for low speed often causes corner-cutting or oscillation at higher speed, and vice versa.
- **Neglecting the kinematic-to-dynamic gap**: Commanded $(v,\omega)$ from a kinematic tracking law assumes instantaneous realizability; at higher speeds or with significant robot inertia, an inner velocity-tracking (or torque-level) control loop is required to actually achieve those commands.

**Next Steps**

- Path-following control (geometric path tracking without time parameterization)
- Point-stabilization strategies for nonholonomic robots (time-varying and discontinuous feedback)
- Linear and nonlinear Model Predictive Control formulations in depth
- Dynamic-level control incorporating wheel slip and vehicle inertia
- Lyapunov stability analysis techniques for nonlinear tracking control
- Sensor fusion and localization accuracy requirements for tracking performance
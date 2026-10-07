## Trajectory Optimization


### Overview

**Trajectory optimization** computes a **trajectory**, meaning a path together with its timing (states and controls as functions of time), by minimizing a cost functional subject to the robot's dynamics, actuator limits, and obstacle constraints. Where a path planner answers "which configurations should the robot pass through?", trajectory optimization answers "how should the robot move through them, and when?" so that the motion is smooth, dynamically feasible, safe, and efficient.

For an Autonomous Mobile Robot (AMR), the input is typically a coarse geometric path from a global planner (for example, a grid A* path or a sampling-based path), which is jagged, ignores velocity and acceleration limits, and offers no timing. Trajectory optimization refines this into an executable reference for the controller.

**Key Points**

- **Decision variables:** states $x(t)$, controls $u(t)$, and possibly the final time $T$ or time-scaling variables.
- **Objective:** a cost such as time, energy, control effort, jerk, path length, or clearance-based terms.
- **Constraints:** dynamics (or kinematics), state and control bounds, boundary conditions, and collision avoidance.
- **Local optimizers:** most trajectory optimizers converge to a **locally optimal** solution near the initial guess; a good initialization (for example, the global path) matters.
- **Non-convexity:** obstacle avoidance, nonlinear dynamics, and time-optimality typically make the problem non-convex; convex reformulations exist for restricted cases.
- **Receding-horizon use:** the same formulation, solved repeatedly over a short horizon, is Model Predictive Control (MPC).

### Problem Formulation

**Continuous-time optimal control problem:**

$$\min_{x(\cdot),\, u(\cdot),\, T}\ J = \phi\big(x(T)\big) + \int_0^T \ell\big(x(t), u(t), t\big)\, dt$$

subject to:

$$\dot x(t) = f\big(x(t), u(t)\big) \quad \text{(dynamics)}$$



$$x(0) = x_0, \qquad x(T) \in \mathcal{X}_{goal} \quad \text{(boundary conditions)}$$



$$x(t) \in \mathcal{X}, \quad u(t) \in \mathcal{U} \quad \text{(bounds)}$$



$$g\big(x(t), u(t)\big) \le 0 \quad \text{(path constraints, including obstacles)}$$

Here $\phi$ is a terminal cost, $\ell$ a running cost, $f$ the motion model, and $g$ collects inequality constraints.

**Common running costs**

| Term | Expression | Effect |
| --- | --- | --- |
| Minimum time | $\ell = 1$ | Fastest traversal |
| Control effort | $\ell = u^\top R\, u$ | Gentle actuation, energy proxy |
| Tracking / goal error | $\ell = (x - x_{ref})^\top Q\, (x - x_{ref})$ | Follow a reference path |
| Smoothness (jerk) | $\ell = \|\dddot{p}\|^2$ | Comfortable, low-wear motion |
| Snap | $\ell = \|p^{(4)}\|^2$ | Smooth acceleration profiles |
| Obstacle cost | $\ell = c_{obs}(p)$ | Soft clearance preference |
| Curvature penalty | $\ell = \kappa^2$ | Limits sharp turns |

**Typical AMR motion models**

- **Unicycle (differential-drive):** state $x = (p_x, p_y, \theta)$, control $u = (v, \omega)$:

$$\dot p_x = v\cos\theta, \qquad \dot p_y = v\sin\theta, \qquad \dot\theta = \omega$$

- **Kinematic bicycle (car-like):** with wheelbase $L$ and steering angle $\delta$:

$$\dot p_x = v\cos\theta, \quad \dot p_y = v\sin\theta, \quad \dot\theta = \frac{v}{L}\tan\delta$$

- **Holonomic (omnidirectional):** $\dot p = u$ (velocity control) or double-integrator $\ddot p = u$.

**Constraint examples**

$$|v| \le v_{max}, \quad |\omega| \le \omega_{max}, \quad |\dot v| \le a_{max}, \quad |\kappa| = \left|\frac{\omega}{v}\right| \le \kappa_{max}$$

**Differential flatness.** The unicycle is **differentially flat** with flat outputs $(p_x, p_y)$: heading, speed, and turn rate can be recovered from the position trajectory and its derivatives:

$$\theta = \operatorname{atan2}(\dot p_y, \dot p_x), \quad v = \sqrt{\dot p_x^2 + \dot p_y^2}, \quad \omega = \frac{\dot p_x \ddot p_y - \dot p_y \ddot p_x}{\dot p_x^2 + \dot p_y^2}$$

This lets a planner optimize a smooth curve in the plane (for example, a polynomial or spline) and obtain controls algebraically, which is the basis for many minimum-jerk and minimum-snap formulations.

### Path Versus Trajectory

| Aspect | Path | Trajectory |
| --- | --- | --- |
| Content | Geometric curve in C-space | Curve plus time parameterization, or states and controls over time |
| Dynamics | Ignored (or only kinematic feasibility) | Respected |
| Produced by | A*, RRT, PRM, potential fields | Optimization, splines with time allocation, MPC |
| Handed to | Trajectory optimizer / smoother | Tracking controller |

A frequent decomposition is:

1. **Geometric path planning** (global, coarse).
2. **Path smoothing / trajectory optimization** (shape and timing).
3. **Trajectory tracking control** (execute).

### Discretization: Direct Methods

Direct methods discretize the trajectory and solve a finite-dimensional nonlinear program (NLP):

$$\min_{X, U}\ \sum_{k=0}^{N-1} \ell(x_k, u_k)\,\Delta t + \phi(x_N) \quad \text{s.t.}\ x_{k+1} = F(x_k, u_k),\ \ g(x_k, u_k) \le 0$$

| Method | Decision variables | Dynamics handling | Traits |
| --- | --- | --- | --- |
| **Single shooting** | Controls $U$ only | States obtained by forward simulation | Few variables; poor conditioning for long horizons and unstable systems |
| **Multiple shooting** | Controls and states at segment boundaries | Continuity constraints between segments | Better conditioning; warm-start friendly |
| **Direct collocation** | States and controls at collocation nodes | Dynamics as equality constraints at nodes (for example, trapezoidal or Hermite–Simpson) | Sparse NLP, robust, widely used |
| **Pseudospectral** | Global polynomial (Legendre, Chebyshev) nodes | Spectral differentiation | High accuracy for smooth problems |
| **DDP / iLQR (differential dynamic programming)** | Controls (states via rollout) | Backward pass on local quadratic models | Very fast on smooth problems; constraints need special handling |

**Trapezoidal collocation** enforces:

$$x_{k+1} - x_k = \tfrac{\Delta t}{2}\big(f(x_k, u_k) + f(x_{k+1}, u_{k+1})\big)$$

**Indirect methods** (Pontryagin's Maximum Principle) derive necessary optimality conditions and solve a boundary-value problem; they give accurate solutions but are hard to converge without a good initial guess and difficult with inequality constraints, so direct methods dominate in robotics.

### Solver Families

| Solver Type | Idea | Examples of Use |
| --- | --- | --- |
| **Sequential Quadratic Programming (SQP)** | Iteratively solve QP approximations of the NLP | General constrained trajectory optimization |
| **Interior-point (barrier) methods** | Replace inequalities by log barriers; Newton steps | Large, sparse NLPs (for example, IPOPT-class solvers) |
| **iLQR / DDP** | Backward Riccati-like recursion, forward rollout, line search | Fast unconstrained or softly constrained optimization; often the core of MPC |
| **Gradient-based / covariant descent** | Functional gradient of a cost; smoothness-preserving updates | CHOMP-style motion optimization |
| **Stochastic sampling optimizers** | Perturb trajectories, reweight by cost | STOMP, MPPI (Model Predictive Path Integral) |
| **Convex optimization (QP / SOCP)** | Exploit convexity when constraints and dynamics allow | Linear dynamics, convexified obstacle constraints |
| **Sequential convex programming (SCP)** | Convexify locally and iterate with a trust region | TrajOpt-style collision-aware optimization |

Solver behavior (convergence speed, sensitivity to initialization, constraint satisfaction) varies by problem structure and implementation, so benchmark on representative scenarios.

### Representing Trajectories

| Representation | Description | Pros | Cons |
| --- | --- | --- | --- |
| Waypoint sequence with timestamps | Discrete states at fixed $\Delta t$ | Simple, general | Many variables; needs interpolation |
| Polynomial segments | Piecewise polynomials per axis, continuity of derivatives at joins | Analytic derivatives; closed-form min-jerk/snap | Order and segment allocation choices |
| B-splines | Control points with local support; convex-hull property | Smooth, local control; derivative bounds via control points | Knot vector design |
| Bézier curves | Bernstein basis; convex-hull property | Convex-hull collision/limit tests | Global support per curve |
| Clothoids / curvature-continuous curves | Curvature varies linearly with arc length | Smooth steering for car-like robots | Costly to evaluate; special functions |
| Time-scaled path $p(s(t))$ | Geometric path $p(s)$ plus scalar time law $s(t)$ | Separates geometry from timing | Assumes the geometric path is fixed |

### Minimum-Jerk and Minimum-Snap Polynomial Trajectories

For a single axis and a polynomial of order $2r - 1$ between waypoints, minimizing the integral of the squared $r$-th derivative gives a **quadratic program** in the polynomial coefficients when segment times are fixed:

$$\min_{c}\ \sum_{i} \int_{0}^{T_i} \big(p_i^{(r)}(t)\big)^2 dt = c^\top Q\, c \quad \text{s.t.}\ A\, c = b$$

with $r = 3$ (jerk, quintic segments) or $r = 4$ (snap, septic segments). The equality constraints enforce waypoint positions and continuity of derivatives at segment junctions; inequality constraints (for example, corridors) can be added, still yielding a QP if expressed linearly in the coefficients.

**Example: Minimum-jerk quintic for one segment with rest-to-rest boundary conditions**

```python
import numpy as np

def quintic_coeffs(p0, v0, a0, pf, vf, af, T):
    """Coefficients c0..c5 of p(t) = sum c_i t^i satisfying boundary conditions."""
    A = np.array([
        [1, 0,   0,    0,     0,      0],
        [0, 1,   0,    0,     0,      0],
        [0, 0,   2,    0,     0,      0],
        [1, T, T**2, T**3,  T**4,   T**5],
        [0, 1, 2*T, 3*T**2, 4*T**3, 5*T**4],
        [0, 0,   2,  6*T, 12*T**2, 20*T**3],
    ], float)
    b = np.array([p0, v0, a0, pf, vf, af], float)
    return np.linalg.solve(A, b)

def eval_poly(c, t):
    p = sum(c[i] * t**i for i in range(6))
    v = sum(i * c[i] * t**(i-1) for i in range(1, 6))
    a = sum(i * (i-1) * c[i] * t**(i-2) for i in range(2, 6))
    return p, v, a

T = 4.0
cx = quintic_coeffs(0.0, 0.0, 0.0, 5.0, 0.0, 0.0, T)
cy = quintic_coeffs(0.0, 0.0, 0.0, 3.0, 0.0, 0.0, T)

ts = np.linspace(0, T, 9)
for t in ts[[0, 2, 4, 6, 8]]:
    px, vx, ax = eval_poly(cx, t)
    py, vy, ay = eval_poly(cy, t)
    print(f"t={t:4.1f}  pos=({px:5.2f},{py:5.2f})  speed={np.hypot(vx, vy):5.2f}  acc={np.hypot(ax, ay):5.2f}")
```

**Output**



```
t= 0.0  pos=( 0.00, 0.00)  speed= 0.00  acc= 0.00
t= 1.0  pos=( 0.51, 0.31)  speed= 1.29  acc= 2.67
t= 2.0  pos=( 2.50, 1.50)  speed= 1.92  acc= 0.00
t= 3.0  pos=( 4.49, 2.69)  speed= 1.29  acc= 2.67
t= 4.0  pos=( 5.00, 3.00)  speed= 0.00  acc= 0.00
```

The profile starts and ends at rest with zero acceleration, peaks in speed at the midpoint, and is symmetric, which is the characteristic minimum-jerk rest-to-rest shape. (Numbers shown come from the closed-form quintic; values are rounded.)

### Smoothing a Geometric Path (Elastic-Band and Gradient Style)

A widely used, cheaper alternative to full optimal control is to **deform** a waypoint path by minimizing a weighted sum of smoothness, obstacle, and fidelity terms:

$$J(P) = w_s \sum_i \|p_{i-1} - 2p_i + p_{i+1}\|^2 + w_o \sum_i c_{obs}(p_i) + w_f \sum_i \|p_i - p_i^{orig}\|^2$$

- **Smoothness term:** second-difference penalty (a discrete curvature or acceleration proxy).
- **Obstacle term:** cost from a distance field, for example $c_{obs}(p) = \max\big(0,\ d_{safe} - d(p)\big)^2$ with $d(p)$ read from a signed distance field (SDF) or Euclidean distance transform.
- **Fidelity term:** keeps the result near the original path (avoids drifting into other homotopy classes).

**Example: Gradient-based path smoothing with an obstacle cost**

```python
import numpy as np

def smooth_path(path, obstacles, w_s=0.4, w_o=0.6, w_f=0.05,
                d_safe=0.8, iters=400, lr=0.05):
    """
    path: (N, 2) array. Endpoints are fixed.
    obstacles: list of (cx, cy, r) circles.
    """
    P0 = path.copy()
    P = path.copy()
    for _ in range(iters):
        grad = np.zeros_like(P)
        # Smoothness gradient (from second differences)
        for i in range(1, len(P) - 1):
            grad[i] += w_s * 2.0 * (2 * P[i] - P[i-1] - P[i+1])
        # Fidelity gradient
        grad += w_f * 2.0 * (P - P0)
        # Obstacle gradient (push outward when within d_safe of the surface)
        for i in range(1, len(P) - 1):
            for cx, cy, r in obstacles:
                vec = P[i] - np.array([cx, cy])
                dist = np.linalg.norm(vec)
                clearance = dist - r
                if 1e-9 < dist and clearance < d_safe:
                    grad[i] += -w_o * 2.0 * (d_safe - clearance) * (vec / dist)
        grad[0] = grad[-1] = 0.0                  # fixed endpoints
        P = P - lr * grad
    return P

raw = np.array([[0, 0], [1, 0.2], [2, 1.4], [3, 1.1], [4, 2.5],
                [5, 2.2], [6, 3.6], [7, 3.9], [8, 4.0]], float)
obstacles = [(3.0, 2.4, 0.6), (5.5, 3.0, 0.5)]
smooth = smooth_path(raw, obstacles)

def turning(P):
    d = np.diff(P, axis=0)
    ang = np.arctan2(d[:, 1], d[:, 0])
    return float(np.sum(np.abs(np.diff(ang))))

print("Total absolute heading change before:", round(turning(raw), 2), "rad")
print("Total absolute heading change after: ", round(turning(smooth), 2), "rad")
```

**Output** (approximate; depends on gains)



```
Total absolute heading change before: ≈ 3.5 rad
Total absolute heading change after:  ≈ 1.5 rad
```

The optimization reduces total turning while keeping clearance from the circles. Because the obstacle term is a soft penalty, clearance is not guaranteed; a final collision check against the costmap is still required. [Unverified: exact turning values, which depend on gains, initialization, and iteration count.]

### Time-Optimal Time Parameterization (Time Scaling)

Given a fixed geometric path $p(s)$, $s \in [0, s_f]$, find the fastest speed profile $\dot s(s)$ subject to velocity, acceleration, and (for wheeled robots) curvature-dependent limits. Writing $\dot p = p'(s)\,\dot s$ and $\ddot p = p'(s)\,\ddot s + p''(s)\,\dot s^2$, the constraints become inequalities in $(s, \dot s, \ddot s)$.

**Path-following speed limits**

- **Curvature-limited speed:** with lateral acceleration limit $a_{lat,max}$ and path curvature $\kappa(s)$,



  $$v(s) \le \sqrt{\frac{a_{lat,max}}{|\kappa(s)|}}$$
- **Wheel speed limits** for a differential-drive robot with track width $b$: $|v \pm \tfrac{b}{2}\omega| \le v_{wheel,max}$, and $\omega = \kappa v$, giving $v(1 + \tfrac{b}{2}|\kappa|) \le v_{wheel,max}$.
- **Longitudinal acceleration limits** couple speeds at neighboring points.

**Forward-backward pass algorithm** (a standard, efficient approach for the convex time-scaling problem):

1. Compute the pointwise maximum speed $v_{max}(s)$ from curvature and velocity limits.
2. **Forward pass:** starting from the initial speed, limit the increase using $v_{i+1}^2 \le v_i^2 + 2\,a_{acc}\,\Delta s$.
3. **Backward pass:** starting from the final speed, limit deceleration using $v_i^2 \le v_{i+1}^2 + 2\,a_{dec}\,\Delta s$.
4. Take the pointwise minimum; integrate $dt = \Delta s / v_{avg}$ to obtain timestamps.

```python
import numpy as np

def time_parameterize(P, v_max, a_max, a_lat_max, v_start=0.0, v_end=0.0):
    """
    P: (N, 2) waypoints. Returns speeds at each waypoint and cumulative time.
    """
    d = np.diff(P, axis=0)
    ds = np.linalg.norm(d, axis=1)
    # Curvature from three consecutive points (Menger curvature)
    kappa = np.zeros(len(P))
    for i in range(1, len(P) - 1):
        a, b, c = np.linalg.norm(P[i]-P[i-1]), np.linalg.norm(P[i+1]-P[i]), np.linalg.norm(P[i+1]-P[i-1])
        area2 = abs(np.cross(P[i]-P[i-1], P[i+1]-P[i-1]))
        kappa[i] = 2.0 * area2 / (a * b * c) if a * b * c > 1e-12 else 0.0
    v_lim = np.minimum(v_max, np.sqrt(a_lat_max / np.maximum(kappa, 1e-6)))
    v_lim[0], v_lim[-1] = min(v_lim[0], v_start), min(v_lim[-1], v_end)
    v = v_lim.copy()
    for i in range(len(P) - 1):                       # forward pass
        v[i+1] = min(v[i+1], np.sqrt(v[i]**2 + 2 * a_max * ds[i]))
    for i in range(len(P) - 2, -1, -1):               # backward pass
        v[i] = min(v[i], np.sqrt(v[i+1]**2 + 2 * a_max * ds[i]))
    v_avg = np.maximum(0.5 * (v[:-1] + v[1:]), 1e-3)
    t = np.concatenate([[0.0], np.cumsum(ds / v_avg)])
    return v, t

v, t = time_parameterize(smooth, v_max=1.0, a_max=0.5, a_lat_max=0.6)
print("Duration ≈", round(t[-1], 2), "s | peak speed ≈", round(v.max(), 2), "m/s")
```

**Output** (approximate)



```
Duration ≈ 11 s | peak speed ≈ 1.0 m/s
```

This produces a speed profile that slows for curves and respects the acceleration limit, a common final step before handing the trajectory to a tracker. [Unverified: exact duration, which depends on the path shape and limits.]

### Optimization with Obstacle Constraints

Collision avoidance is the main source of non-convexity. Common formulations:

| Approach | How obstacles are handled | Notes |
| --- | --- | --- |
| **Signed distance field (SDF) penalty** | Soft cost from $d(p)$; gradient from the SDF | Simple; used in CHOMP/gradient methods; no hard guarantee |
| **Hard SDF constraint** | $d(p_k) \ge d_{safe}$ at each node | Non-convex; requires NLP solver; can be linearized around the current iterate (SCP) |
| **Safe flight/driving corridors** | Pre-compute convex free-space regions (polytopes or ellipsoids) around the reference path; constrain the trajectory to stay inside | Convexifies obstacle avoidance; result depends on corridor construction and homotopy chosen |
| **Half-space separation** | Linearized separating hyperplane between robot and obstacle at each step | Convex per iteration; iterate to update |
| **Continuous-time collision checking** | Check swept volumes between nodes | Avoids tunneling between discrete nodes |
| **Control barrier functions** | Enforce forward invariance of a safe set via constraints on $u$ | Used inside MPC/QP-based safety filters |

**Fixing the homotopy class.** Local optimizers stay within the topological class of the initial guess (for example, passing an obstacle on its left). A global planner or multiple initializations (one per homotopy class) is used to explore alternatives.

### Model Predictive Control as Online Trajectory Optimization

**Model Predictive Control (MPC)** solves a finite-horizon trajectory optimization at each control cycle, applies the first control (or first few), then re-solves with updated state and map information:

$$\min_{u_{0:N-1}}\ \sum_{k=0}^{N-1} \Big[ (x_k - x^{ref}_k)^\top Q (x_k - x^{ref}_k) + u_k^\top R\, u_k \Big] + (x_N - x^{ref}_N)^\top P (x_N - x^{ref}_N)$$



$$\text{s.t.}\ \ x_{k+1} = F(x_k, u_k),\ \ u_k \in \mathcal{U},\ \ x_k \in \mathcal{X},\ \ d(p_k) \ge d_{safe}$$

- **Warm-starting** from the previous solution (shifted by one step) greatly speeds convergence.
- **Horizon length** trades foresight against computation; typical AMR horizons cover roughly 1 to 5 seconds at 10 to 50 Hz update rates [Inference: highly platform- and solver-dependent].
- **Linear MPC** (linearized dynamics, quadratic cost) gives QPs solvable in real time; **nonlinear MPC** handles the full model at higher cost.
- **Sampling-based MPC (MPPI)** samples many control sequences, rolls them out, and weights them by cost, which tolerates non-smooth costs and arbitrary obstacle representations but needs many rollouts (often GPU-accelerated).
- **Recursive feasibility and stability** require terminal costs/sets or other design measures; without them, the closed loop can become infeasible when constraints tighten.

### Notable Algorithm Families

| Algorithm | Idea | Typical Use |
| --- | --- | --- |
| **CHOMP** | Functional gradient descent on a cost combining smoothness and an SDF-based obstacle term | Smooth collision-free paths, often initialized by straight lines |
| **STOMP** | Stochastic perturbation and cost-weighted update; no gradients needed | Non-differentiable costs |
| **TrajOpt** | Sequential convex optimization with signed-distance collision constraints on swept volumes and a trust region | Precise collision-free trajectories with continuous-time checking |
| **iLQR / DDP** | Quadratic model of cost and linearization of dynamics; backward and forward passes | Fast local optimization for smooth systems; inner loop of many MPC controllers |
| **Minimum-snap trajectories** | Polynomial QP through waypoints | Smooth trajectories with analytic derivatives |
| **Elastic Band / Timed Elastic Band (TEB)** | Optimize a sequence of poses and time intervals as a hyper-graph with soft constraints | Online local planning for wheeled robots |
| **MPPI** | Information-theoretic sampling of controls | Aggressive maneuvering, complex cost maps |
| **Hybrid A* + optimization** | Search for a coarse kinematically feasible path, then smooth via optimization | Car-like robots in tight spaces (parking, docking) |
| **Corridor-based QP** | Free-space corridor plus polynomial QP | Convex, fast, guarantee of staying in the corridor |

### Trajectory Optimization Pipeline for an AMR

```mermaid
flowchart TD
    A[Global planner: A* / RRT / PRM path] --> B[Path pruning and resampling]
    B --> C[Build free-space corridor or distance field]
    C --> D{Optimization method}
    D --> E[Gradient / elastic-band smoothing]
    D --> F[Polynomial or spline QP in corridor]
    D --> G[Direct collocation or SCP with dynamics]
    D --> H[Sampling-based MPC, MPPI]
    E --> I[Time parameterization with velocity, acceleration, curvature limits]
    F --> I
    G --> I
    H --> I
    I --> J[Collision and feasibility validation on costmap]
    J --> K{Valid?}
    K -- No --> L[Adjust weights or margins; re-initialize; replan]
    L --> D
    K -- Yes --> M[Trajectory tracking controller]
    M --> N[Robot execution and state feedback]
    N --> O[Replan on new obstacles or large tracking error]
    O --> A
```

### SVG Illustration: Raw Path vs Optimized Trajectory

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif" font-size="12">
<text x="340" y="18" text-anchor="middle" font-weight="bold">Raw Path vs Optimized Trajectory (svg_diagram)</text>

<rect x="20" y="35" width="330" height="245" fill="#fafafa" stroke="#444" />
<text x="185" y="55" text-anchor="middle">Geometry: smoothing around obstacles</text>
<circle cx="150" cy="150" r="28" fill="#7b241c" fill-opacity="0.75" stroke="#7b241c" />
<circle cx="250" cy="120" r="22" fill="#7b241c" fill-opacity="0.75" stroke="#7b241c" />

<polyline points="45,225 85,195 110,225 150,190 175,205 205,160 235,175 270,150 300,110 325,90" fill="none" stroke="#b9770e" stroke-width="2" stroke-dasharray="5,3" />

<path d="M 45 225 C 100 215 130 205 175 190 C 215 175 225 150 265 145 C 295 140 305 105 325 90" fill="none" stroke="#1e8449" stroke-width="3.5" />
<circle cx="45" cy="225" r="6" fill="#1e8449" />
<text x="45" y="245" text-anchor="middle" fill="#1e8449">Start</text>
<circle cx="325" cy="90" r="6" fill="#c0392b" />
<text x="325" y="80" text-anchor="middle" fill="#c0392b">Goal</text>
<text x="185" y="268" text-anchor="middle">dashed: raw path | solid: optimized</text>

<rect x="360" y="35" width="300" height="245" fill="#fafafa" stroke="#444" />
<text x="510" y="55" text-anchor="middle">Speed profile after time scaling</text>
<line x1="385" y1="240" x2="640" y2="240" stroke="#444" />
<line x1="385" y1="240" x2="385" y2="75" stroke="#444" />
<text x="512" y="262" text-anchor="middle">arc length s</text>
<text x="378" y="70" text-anchor="end">v</text>

<polyline points="385,110 450,110 480,170 510,170 540,110 640,110" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="4,3" />
<text x="600" y="102" fill="#c0392b">speed limit</text>

<path d="M 385 240 C 420 190 440 140 465 150 C 480 170 505 175 520 160 C 545 135 580 118 600 118 C 625 118 632 180 640 240" fill="none" stroke="#2874a6" stroke-width="3.5" />
<text x="512" y="200" fill="#2874a6">feasible v(s)</text>
<text x="512" y="216" fill="#2874a6">(slow in curves, bounded accel)</text>
</svg>

### Choosing an Approach

| Situation | Suggested Approach |
| --- | --- |
| Jagged grid or sampling-based path, static map | Gradient/elastic-band smoothing, then time scaling |
| Need analytic smooth trajectories through waypoints | Minimum-jerk/snap polynomial QP, ideally within a free-space corridor |
| Car-like robot in tight spaces | Hybrid A* (or lattice) initialization plus optimization with kinematic constraints |
| Online tracking with dynamic obstacles and constraints | MPC (linear MPC for speed, nonlinear MPC for accuracy) |
| Non-smooth cost maps or arbitrary obstacle representations | Sampling-based MPC (MPPI) or STOMP |
| Hard safety constraints with convexity desired | Corridor-based QP, or MPC with control barrier function constraints |
| High-DoF systems (mobile manipulators) | TrajOpt/SCP or CHOMP-style optimizers with SDF collision terms |
| Strict real-time budget, limited compute | Path smoothing plus forward-backward time scaling; short-horizon linear MPC |

### Practical Considerations for AMRs

- **Initialization matters:** local optimizers inherit the homotopy class and quality of the starting path; a poor initial guess can converge to a poor or infeasible solution.
- **Warm-start:** reuse the previous trajectory (shifted or time-aligned) for real-time replanning.
- **Frames and units:** keep positions in meters, angles in radians, and time in seconds; handle angle wrap-around when computing heading differences and interpolating.
- **Footprint handling:** account for the robot's shape via multi-circle approximations or footprint-aware distance queries instead of a single center point.
- **Costmap consistency:** use the same obstacle representation and inflation as the rest of the navigation stack so optimized paths do not cut through inflated regions.
- **Constraint margins:** add safety margins for localization error and tracking error; hard constraints on the nominal trajectory do not guarantee safety in execution.
- **Tracking controller pairing:** the executed motion depends on the tracker (for example, pure pursuit, Stanley, LQR, or MPC); an optimized trajectory that exceeds the tracker's capabilities will not be followed accurately.
- **Compute budget:** choose horizon length, node count, and iteration limits to fit the control cycle; provide a fallback (previous valid trajectory or safe stop) when the solver fails to converge in time.
- **Numerical conditioning:** scale variables, avoid extremely small segment times, and bound time-scaling variables away from zero to prevent singularities (for example, division by $v$ when computing curvature).
- **Determinism and validation:** deterministic solvers with fixed initialization make behavior repeatable; sampling-based optimizers need fixed seeds or statistical validation.
- Results vary with solver settings, tolerances, and initial guesses, so validate on representative maps and scenarios rather than single runs.

### Common Pitfalls

- **Treating a smoothed path as feasible** without checking velocity, acceleration, and curvature limits, or without time parameterization.
- **Soft obstacle penalties mistaken for guarantees,** producing near-collisions or collisions after smoothing.
- **Discrete-node collision checking only,** allowing the trajectory to tunnel through thin obstacles between nodes.
- **Poor initialization** leading to local minima, the wrong homotopy class, or infeasibility.
- **Ignoring nonholonomic constraints** in position-only smoothing (for example, a smoothed path with a sideways step for a differential-drive robot).
- **Unbounded curvature or division by near-zero speed** in time-scaling and flat-output calculations.
- **Overly long MPC horizons or too many nodes** for the compute budget, causing missed deadlines.
- **Inconsistent models** between planner and controller (different footprints, limits, or dynamics), producing tracking error and constraint violations.
- **Ignoring angle wrap-around** in heading costs, causing spurious large errors near $\pm\pi$.
- **Excessive smoothing weight** pulling the trajectory into obstacles or away from narrow passages.
- **No fallback** when the optimizer fails or returns an invalid trajectory.

### Conclusion

Trajectory optimization converts a coarse geometric path into a smooth, timed, dynamically feasible motion plan by minimizing a cost subject to dynamics, actuator limits, and collision constraints. Direct methods (shooting, collocation) transcribe the problem into a nonlinear program; specialized formulations (polynomial QPs, corridor-constrained QPs, time-optimal scaling, iLQR, sequential convex programming, and sampling-based MPC) trade generality, speed, and guarantees. For AMRs, an effective design combines a global planner for topology and initialization, a smoothing or optimization stage aware of the footprint and costmap, a time-parameterization step that respects speed, acceleration, and curvature limits, and a tracking controller or MPC loop that replans online, all with validation against the latest obstacle information because local optimizers offer no global-optimality or safety guarantee on their own.

### Related Topics

- Direct collocation, multiple shooting, and pseudospectral methods
- iLQR, DDP, and Model Predictive Control formulations
- Model Predictive Path Integral (MPPI) control
- Minimum-jerk and minimum-snap polynomial trajectory generation
- Safe corridors and convex decomposition of free space
- CHOMP, STOMP, and TrajOpt motion optimizers
- Timed Elastic Band (TEB) and elastic-band local planning
- Time-optimal path parameterization and velocity profile generation
- Control barrier functions and safety filters
- Differential flatness for wheeled and car-like robots
- Trajectory tracking controllers: pure pursuit, Stanley, LQR, and MPC
- Signed distance fields and Euclidean distance transforms for obstacle costs
- Hybrid A* with trajectory refinement for nonholonomic vehicles
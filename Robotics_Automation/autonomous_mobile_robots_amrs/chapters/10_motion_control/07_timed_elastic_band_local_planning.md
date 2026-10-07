## Timed Elastic Band Local Planning


### Overview

The **Timed Elastic Band (TEB)** is an optimization-based local trajectory planner for mobile robots, introduced by Christoph Rösmann and colleagues (TU Dortmund, 2012 onward). It represents the robot's near-future motion as a sequence of poses separated by *time intervals*, and treats that sequence as an "elastic band" that is deformed by a set of weighted objectives and constraints: the band is pulled toward the goal or the global path, pushed away from obstacles, and stretched or compressed to respect kinematic and dynamic limits and to minimize transition time.

The distinguishing idea is that **time is an explicit optimization variable**. Classic elastic bands (Quinlan and Khatib, 1993) deform only the geometry of a path; TEB augments each pose pair with a time difference $\Delta T_i$, so velocities and accelerations can be computed directly from the band and constrained, and the total transition time can be minimized.

The resulting problem is a sparse nonlinear least-squares problem solved with a graph-optimization framework (hypergraph, g2o), usually re-solved at every control cycle with a warm start from the previous solution (receding-horizon operation, though TEB is not usually classed as MPC because it uses a soft-constrained least-squares formulation and a topology-aware trajectory search).

**Key Points**

- TEB plans a *whole trajectory* (poses plus timing), unlike DWA, which samples single constant-velocity arcs.
- It is a **local** planner; it follows a global path but can deviate to avoid obstacles, and it does not itself provide global completeness.
- Constraints are enforced as **penalty functions** in a weighted least-squares cost (soft constraints), so limits can be slightly violated under conflicting objectives.
- Parallel optimization of several **homotopy classes** (topologically distinct routes around obstacles) helps escape local minima and lets the planner choose between, for example, passing an obstacle on the left or on the right.
- Supported kinematics include differential drive, car-like (bicycle) with a minimum turning radius, and holonomic robots.

### Elastic Band Representation

#### Definition

The TEB is an ordered sequence of $n$ robot poses and $n-1$ time differences:

$$Q=\{\mathbf{s}_i\}_{i=0,\dots,n},\qquad \mathbf{s}_i=[x_i,\;y_i,\;\beta_i]^T\in\mathbb{R}^2\times S^1$$



$$\tau=\{\Delta T_i\}_{i=0,\dots,n-1},\qquad \Delta T_i>0$$

The combined **timed elastic band** is $B=(Q,\tau)$. The pose $\mathbf{s}_0$ is fixed to the current robot pose and $\mathbf{s}_n$ to the (local) goal pose; intermediate poses and all time intervals are the free optimization variables.

```mermaid
flowchart LR
    S0["s_0 (current pose, fixed)"] -- "ΔT_0" --> S1["s_1"]
    S1 -- "ΔT_1" --> S2["s_2"]
    S2 -- "ΔT_2" --> S3["..."]
    S3 -- "ΔT_{n-1}" --> SN["s_n (goal pose, fixed)"]
    O((Obstacle)) -. "repulsive penalty" .-> S2
    G((Global path)) -. "attractive penalty" .-> S1
```

#### Derived quantities

Velocities and accelerations follow from finite differences of consecutive poses and time intervals.

**Linear velocity** between poses $\mathbf{s}_i$ and $\mathbf{s}_{i+1}$ (with $\mathbf{d}_{i,i+1}=[x_{i+1}-x_i,\;y_{i+1}-y_i]^T$):

$$v_i\approx\frac{\|\mathbf{d}_{i,i+1}\|}{\Delta T_i}$$

**Angular velocity**:

$$\omega_i\approx\frac{\beta_{i+1}-\beta_i}{\Delta T_i}$$

with the angle difference normalized to $(-\pi,\pi]$.

**Accelerations** (using consecutive velocities and the mean time interval):

$$a_i\approx\frac{2\,(v_{i+1}-v_i)}{\Delta T_i+\Delta T_{i+1}},\qquad
\dot\omega_i\approx\frac{2\,(\omega_{i+1}-\omega_i)}{\Delta T_i+\Delta T_{i+1}}$$

The **total transition time** is:

$$T=\sum_{i=0}^{n-1}\Delta T_i$$

### Optimization Problem

#### Weighted multi-objective formulation

The optimal band minimizes a weighted sum of objective functions $f_k$:

$$B^*=\arg\min_{B}\; \sum_{k} \gamma_k\, f_k(B)$$

Each $f_k$ is either a **constraint expressed as a penalty** or a genuine **objective**. The common penalty function for an inequality constraint $x \ge x_{min}$ with a safety margin $\epsilon$ is a one-sided quadratic:

$$\phi_{\text{lower}}(x,x_{min},\epsilon)=\begin{cases}\big(x-(x_{min}-\epsilon)\big)^2 \cdot \text{(if violated)} & x<x_{min}-\epsilon\\ 0 & \text{otherwise}\end{cases}$$

Written compactly with $\max$:

$$\phi(x,x_r,\epsilon)=\big(\max\{0,\;x-(x_r-\epsilon)\}\big)^2\quad(\text{for an upper bound } x\le x_r)$$

The parameter $\epsilon$ inflates the constraint slightly so the optimum sits just inside the bound rather than on it.

#### Cost terms

| Term | Purpose | Sketch of the function |
| --- | --- | --- |
| **Time optimality** | Minimize transition time | $f_{time}=\left(\sum_i\Delta T_i\right)^2$ or $\sum_i\Delta T_i^2$ |
| **Shortest path** | Reduce path length | $f_{path}=\sum_i\|\mathbf{d}_{i,i+1}\|^2$ |
| **Velocity limits** | Respect $v_{max},\omega_{max}$ | $\phi(v_i,v_{max},\epsilon)+\phi(\omega_i,\omega_{max},\epsilon)$ |
| **Acceleration limits** | Respect $a_{max},\dot\omega_{max}$ | $\phi(a_i,a_{max},\epsilon)+\phi(\dot\omega_i,\dot\omega_{max},\epsilon)$ |
| **Obstacle avoidance** | Keep a minimum distance $d_{min}$ | $\phi(-d(\mathbf{s}_i,\mathcal{O}),-d_{min},\epsilon)$ for each nearby obstacle |
| **Via-points / global path** | Follow the global plan | $f_{via}=\sum\|\mathbf{s}_i-\mathbf{p}_{via}\|^2$ (attraction) |
| **Non-holonomic kinematics** | Enforce differential-drive motion | Equality constraint (as penalty), see below |
| **Minimum turning radius** | Car-like robots | $\phi(-\rho_i,-\rho_{min},\epsilon)$ with $\rho_i=v_i/\omega_i$ |
| **Fast-forward preference** | Discourage backward motion | Penalty on negative $v$ (if not allowed) |

#### Non-holonomic kinematic constraint

For a differential-drive robot, consecutive poses should be connected by a circular arc. A pair $\mathbf{s}_i,\mathbf{s}_{i+1}$ lies on a common arc if the heading at both poses is symmetric about the connecting chord. With $\mathbf{d}=\mathbf{d}_{i,i+1}$, this is expressed by the geodesic condition:

$$\begin{bmatrix}\cos\beta_i\\ \sin\beta_i\\ 0\end{bmatrix}\times\mathbf{d}=\mathbf{d}\times\begin{bmatrix}\cos\beta_{i+1}\\ \sin\beta_{i+1}\\ 0\end{bmatrix}$$

The residual $h_k(\mathbf{s}_i,\mathbf{s}_{i+1})$ is the difference between the two sides, and it is penalized in the least-squares cost:

$$f_{kin}=\sum_i\big\|h_k(\mathbf{s}_i,\mathbf{s}_{i+1})\big\|^2$$

This enforces an approximate arc connection (i.e., no lateral sliding) without a dynamic model, and it preserves the sparse structure of the problem.

#### Obstacle and clearance model

For each pose $\mathbf{s}_i$, the closest obstacle points within an influence radius are found, and a repulsive penalty is applied when the distance to the robot footprint falls below $d_{min}$:

$$f_{obs}=\sum_i\sum_{j\in\mathcal{O}_i}\Big(\max\{0,\;d_{min}+\epsilon-d(\mathbf{s}_i,\mathbf{o}_j)\}\Big)^2$$

Obstacles may be points, lines, polygons, or the local costmap's occupied cells. The robot footprint may be a point, circle, line, or polygon; using the real polygon gives tighter passage through narrow gaps at higher cost.

**Key Points**

- The problem is a **sparse** hypergraph: each residual depends only on a few consecutive variables (edges connect 2–3 adjacent vertices), so the Hessian is banded, and solvers like g2o exploit this for fast solves (often a few milliseconds).
- The weights $\gamma_k$ (called `weight_*` parameters in the ROS implementation) trade off, for example, time optimality against obstacle clearance; because the constraints are soft, high weights are used for hard limits like `weight_max_vel_x`.
- The solution is only **locally** optimal: the problem is nonconvex owing to the obstacle and kinematic terms.

### Solving: Graph Optimization

#### Least-squares form

Stacking all residuals $\mathbf{e}_k(B)$ with information matrices $\Omega_k$ (which contain the weights):

$$B^*=\arg\min_B\;\sum_k \mathbf{e}_k(B)^T\,\Omega_k\,\mathbf{e}_k(B)$$

This is solved with iterative Gauss–Newton or Levenberg–Marquardt: at each iteration, linearize $\mathbf{e}_k(B\oplus\Delta B)\approx\mathbf{e}_k+J_k\Delta B$, then solve the normal equations:

$$\Big(\sum_k J_k^T\Omega_kJ_k+\lambda I\Big)\Delta B=-\sum_k J_k^T\Omega_k\mathbf{e}_k$$

The sparse Cholesky factorization of the (banded) system matrix makes each iteration cheap. The Levenberg–Marquardt damping $\lambda$ improves robustness far from the optimum.

#### Warm start and receding horizon operation

At each control cycle:

1. Take the previous optimal band and **shift** it forward (drop the passed section, add new goal-side poses).
2. Update $\mathbf{s}_0$ to the new robot pose and $\mathbf{s}_n$ to the new goal.
3. Update obstacles from the costmap.
4. Run a few optimization iterations (outer and inner loops).
5. Extract the first velocity command.

The command is obtained from the first band segment:

$$v_{cmd}=\frac{\|\mathbf{d}_{0,1}\|}{\Delta T_0}\cdot\text{sign},\qquad \omega_{cmd}=\frac{\beta_1-\beta_0}{\Delta T_0}$$

(with appropriate sign handling for motion direction).

#### Dynamic resizing (band adaptation)

Because the band is modified over time, it must be **resampled** to keep the number of poses appropriate:

- Add poses where the temporal resolution $\Delta T_i$ exceeds a reference `dt_ref` by more than a hysteresis `dt_hysteresis`.
- Remove poses where $\Delta T_i$ falls below `dt_ref` by more than `dt_hysteresis`.
- Bound the number of poses (`min_samples`, `max_samples`).

This keeps the horizon length roughly $T\approx n\cdot\Delta T_{ref}$ constant while allowing the band to stretch and contract in space.

```mermaid
flowchart TD
    A[New robot pose + goal + costmap] --> B[Shift previous band / initialize]
    B --> C[Resample: insert or delete poses using dt_ref and hysteresis]
    C --> D[Associate obstacles and via-points to poses]
    D --> E[Build hypergraph: vertices = poses and time diffs, edges = penalty terms]
    E --> F[Levenberg-Marquardt / Gauss-Newton iterations]
    F --> G{Converged or iteration limit?}
    G -->|No| D
    G -->|Yes| H[Check feasibility: velocity / accel / clearance]
    H --> I[Extract v, omega from first segment]
    I --> J[Publish cmd_vel]
    J --> A
```

The two nested loops in the ROS implementation are the **outer loop** (`no_outer_iterations`), which re-resamples the band and re-associates obstacles, and the **inner loop** (`no_inner_iterations`), which performs the actual optimization iterations on a fixed graph.

### Homotopy Class Planning

A single TEB converges to a local minimum determined by its initialization (for example, passing an obstacle on the left). The extension **Homotopy Class Planner (HCP)** (Rösmann et al., 2015) optimizes **several TEBs in parallel**, each in a different homotopy class, then selects the best.

Two paths are in the same **homotopy class** if one can be continuously deformed into the other without crossing an obstacle. Since homotopy is defined for paths with fixed endpoints in a plane with obstacle "holes", the class can be characterized by a topological invariant.

#### H-signature

A practical way to distinguish classes is the **H-signature** (Bhattacharya et al.), computed by treating each obstacle as a point in the complex plane and evaluating a complex line integral along the trajectory:

$$H(\tau)=\sum_{j}\int_\tau \frac{1}{z-\zeta_j}\,dz$$

where $\zeta_j$ are the obstacle positions (complex numbers) and $z$ traces the path. The real and imaginary parts of the signature are invariants of the path's homotopy class (up to a winding-number relationship). In practice, the ROS implementation computes a discretized H-signature for candidate paths [Inference: exact details vary between the original publication and the implementation].

#### Candidate generation and selection

1. **Generate** diverse candidate paths using a probabilistic roadmap (PRM-like sampling between start and goal, keeping paths with distinct H-signatures) or a simple set of sampled key-points around obstacles.
2. **Initialize** one TEB per candidate class and optimize each.
3. **Evaluate** a cost for each optimized TEB (total weighted cost including transition time, path length, and smoothness) and apply a **selection bias** favoring the previously selected class (`selection_cost_hysteresis`) and the class consistent with the global path (`selection_prefer_initial_plan`) to prevent oscillation between classes.
4. **Select** the lowest-cost feasible trajectory.

**Key Points**

- HCP helps in corridors, doorways, and around pillars, where a single band would commit to one side.
- It multiplies the computational load by the number of candidate classes; the parameter `max_number_classes` bounds it.
- Switching between classes can cause hesitation; hysteresis parameters and equivalence checks (`h_signature_prescaler`, `h_signature_threshold`) mitigate this.

### Robot Model and Kinematic Variants

| Platform | Handling in TEB |
| --- | --- |
| **Differential drive** | Default; non-holonomic arc constraint; $v\in[-v_{back},v_{max}]$, $\omega$ limited |
| **Holonomic (omnidirectional)** | Lateral velocity $v_y$ allowed (`max_vel_y`); no arc constraint on lateral motion |
| **Car-like (Ackermann)** | Minimum turning radius constraint $\rho\ge\rho_{min}$; option to convert $\omega$ to a steering angle via wheelbase (`cmd_angle_instead_rotvel`) |
| **Robots with sideways clearance limits** | Footprint model as polygon/line; obstacle clearance checked against the footprint |

**Car-like constraint.** With wheelbase $\ell$ and maximum steering angle $\delta_{max}$:

$$\rho_{min}=\frac{\ell}{\tan\delta_{max}},\qquad \text{constraint: } \frac{|v_i|}{|\omega_i|}\ge\rho_{min}\;\Longleftrightarrow\;|\omega_i|\le\frac{|v_i|}{\rho_{min}}$$

The equivalent penalty is $\phi(|\omega_i|,\,|v_i|/\rho_{min},\,\epsilon)$. For reversing car-like robots, `allow_init_with_backwards_motion` and the sign of $v$ decide the direction of motion.

### Parameters and Tuning

#### Representative parameter groups (ROS `teb_local_planner`)

| Group | Example parameters | Effect |
| --- | --- | --- |
| **Trajectory** | `dt_ref`, `dt_hysteresis`, `min_samples`, `max_global_plan_lookahead_dist`, `global_plan_viapoint_sep` | Temporal resolution, horizon length, and how strongly the global path is followed |
| **Kinematics/Limits** | `max_vel_x`, `max_vel_x_backwards`, `max_vel_theta`, `acc_lim_x`, `acc_lim_theta`, `min_turning_radius` | Dynamic constraints (soft) |
| **Goal tolerance** | `xy_goal_tolerance`, `yaw_goal_tolerance` | Termination |
| **Obstacles** | `min_obstacle_dist`, `inflation_dist`, `dynamic_obstacle_inflation_dist`, `include_costmap_obstacles`, `obstacle_poses_affected` | Clearance and how many poses each obstacle influences |
| **Optimization** | `no_inner_iterations`, `no_outer_iterations`, `penalty_epsilon`, `weight_max_vel_x`, `weight_kinematics_nh`, `weight_optimaltime`, `weight_obstacle`, `weight_viapoint`, `weight_acc_lim_x` | Solver effort and objective trade-offs |
| **Homotopy classes** | `enable_homotopy_class_planning`, `max_number_classes`, `selection_cost_hysteresis`, `selection_obst_cost_scale`, `roadmap_graph_no_samples` | Multi-class planning behavior |

[Inference: parameter names and defaults are from the ROS `teb_local_planner` package and may differ across distributions and ports (for example, the Nav2 port). Consult the installed version's documentation.]

#### Tuning workflow

1. **Set physical limits first.** Configure velocity and acceleration limits from measured robot capabilities, and set the footprint model accurately.
2. **Choose the temporal resolution.** A `dt_ref` of 0.3–0.4 s is a common starting range [Inference]; a smaller value gives finer control and higher cost.
3. **Tune the kinematics weights.** Increase `weight_kinematics_nh` if the trajectory shows lateral sliding or the robot's actual arcs deviate; increase `weight_max_vel_x` and acceleration weights if limits are violated.
4. **Tune obstacle behavior.** Set `min_obstacle_dist` to the desired clearance plus footprint margin, and `inflation_dist` larger than `min_obstacle_dist` so the repulsion begins early; raise `weight_obstacle` if the robot skims obstacles.
5. **Trade time optimality against smoothness.** Raise `weight_optimaltime` for faster motion (aggressive), lower it for gentler motion.
6. **Enable homotopy planning** only if needed, and bound the number of classes.
7. **Validate** in a narrow corridor, a doorway, an obstacle field, and with dynamic obstacles, adjusting the hysteresis to eliminate class-switching oscillations.

#### Common issues

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Robot oscillates or switches sides | Homotopy class switching; symmetric obstacle layout | Raise `selection_cost_hysteresis`; prefer initial plan; fewer classes |
| Trajectory infeasible / robot stops | Soft constraints conflicting; poor initialization | Increase iterations; check footprint/inflation; enable recovery behaviors |
| Cuts too close to obstacles | Low obstacle weight or small `min_obstacle_dist` | Raise `weight_obstacle`; increase distance and inflation |
| Refuses to pass through a gap | `min_obstacle_dist` plus inflation larger than the gap | Reduce clearance; use the polygon footprint |
| Slow, hesitant motion | High `weight_optimaltime` too low; over-conservative limits | Increase time weight; verify velocity limits |
| Jerky velocity commands | Too few samples or iterations; noisy costmap | Increase `no_inner_iterations`; increase samples; add velocity smoothing |
| Deviates from global path | Weak via-point weight or short lookahead | Raise `weight_viapoint`; extend `max_global_plan_lookahead_dist` |
| High CPU use | Many poses, classes, or obstacles | Reduce `max_samples`, classes, or obstacles considered; lower the planning rate |
| Limit violation (e.g., exceeds $v_{max}$) | Soft constraint with too low a weight | Raise the corresponding weight; apply a hard clip on the output |

### Implementation Sketch

The following simplified example illustrates the core optimization on a small TEB using SciPy's least-squares solver. It is a didactic illustration, not a substitute for the g2o-based implementation.

**Example** (Python, 2D differential-drive TEB with velocity, kinematic, obstacle, and time terms):

```python
import numpy as np
from scipy.optimize import least_squares

def wrap(a):
    return (a + np.pi) % (2*np.pi) - np.pi

def teb_residuals(z, n, s0, sN, obstacles, p):
    """z packs the free poses s_1..s_{n-1} (x,y,theta) then dt_0..dt_{n-1}."""
    poses = np.vstack([s0, z[:3*(n-1)].reshape(n-1, 3), sN])   # (n+1, 3)
    dts = z[3*(n-1):]                                          # (n,)
    res = []

    for i in range(n):
        d = poses[i+1, :2] - poses[i, :2]
        dist = np.linalg.norm(d)
        dth = wrap(poses[i+1, 2] - poses[i, 2])
        v = dist / dts[i]
        w = dth / dts[i]

        # Velocity-limit penalties
        res.append(p['w_vel'] * max(0.0, abs(v) - p['v_max'] + p['eps']))
        res.append(p['w_vel'] * max(0.0, abs(w) - p['w_max'] + p['eps']))

        # Non-holonomic (arc) constraint residual
        c0 = np.array([np.cos(poses[i, 2]),   np.sin(poses[i, 2]),   0.0])
        c1 = np.array([np.cos(poses[i+1, 2]), np.sin(poses[i+1, 2]), 0.0])
        d3 = np.array([d[0], d[1], 0.0])
        h = np.cross(c0, d3) - np.cross(d3, c1)
        res.append(p['w_kin'] * h[2])

        # Backward-motion discouragement (forward-only robot)
        heading_dot = d @ np.array([np.cos(poses[i, 2]), np.sin(poses[i, 2])])
        res.append(p['w_fwd'] * max(0.0, -heading_dot))

        # Time optimality
        res.append(p['w_time'] * dts[i])

        # Acceleration penalty (compare with next segment)
        if i < n - 1:
            d2 = poses[i+2, :2] - poses[i+1, :2]
            v2 = np.linalg.norm(d2) / dts[i+1]
            a = 2.0 * (v2 - v) / (dts[i] + dts[i+1])
            res.append(p['w_acc'] * max(0.0, abs(a) - p['a_max'] + p['eps']))

    # Obstacle-clearance penalties for every pose
    for k in range(1, n):
        for o in obstacles:
            dist = np.linalg.norm(poses[k, :2] - o) - p['r_robot']
            res.append(p['w_obs'] * max(0.0, p['d_min'] + p['eps'] - dist))
    return np.array(res)

def optimize_teb(s0, sN, obstacles, n=15, dt0=0.3):
    p = dict(v_max=0.8, w_max=1.2, a_max=0.6, eps=0.05,
             w_vel=100.0, w_kin=50.0, w_fwd=20.0, w_time=1.0,
             w_acc=20.0, w_obs=50.0, d_min=0.4, r_robot=0.25)
    # Straight-line initialization
    xs = np.linspace(s0[0], sN[0], n+1)[1:-1]
    ys = np.linspace(s0[1], sN[1], n+1)[1:-1]
    ths = np.full(n-1, np.arctan2(sN[1]-s0[1], sN[0]-s0[0]))
    z0 = np.concatenate([np.column_stack([xs, ys, ths]).ravel(),
                         np.full(n, dt0)])
    lb = np.concatenate([np.full(3*(n-1), -np.inf), np.full(n, 0.05)])
    ub = np.full_like(z0, np.inf)
    sol = least_squares(teb_residuals, z0, bounds=(lb, ub), method='trf',
                        args=(n, s0, sN, np.asarray(obstacles), p), max_nfev=200)
    poses = np.vstack([s0, sol.x[:3*(n-1)].reshape(n-1, 3), sN])
    dts = sol.x[3*(n-1):]
    return poses, dts

s0 = np.array([0.0, 0.0, 0.0])
sN = np.array([6.0, 0.5, 0.0])
obstacles = [[3.0, 0.1]]
poses, dts = optimize_teb(s0, sN, obstacles)

d0 = poses[1, :2] - poses[0, :2]
v_cmd = np.linalg.norm(d0) / dts[0]
w_cmd = wrap(poses[1, 2] - poses[0, 2]) / dts[0]
print(f"Total time: {dts.sum():.2f} s | first command: v={v_cmd:.2f} m/s, w={w_cmd:.2f} rad/s")
```

**Output** (representative; exact values depend on the solver, initialization, and weights):

```plaintext
Total time: ~8-10 s | first command: v~0.5-0.8 m/s, w~0.0-0.4 rad/s
```

**Key Points**

- In a real implementation, the free variables and edges are handled by a sparse solver (g2o) with analytic or numeric Jacobians; the dense SciPy solver here scales poorly beyond a few dozen poses.
- The `max(0, ...)` penalties are non-smooth at the boundary; production code uses smooth or piecewise-quadratic forms and analytic derivatives.
- The output should be checked for feasibility (limit violations, clearance) before commanding, because soft constraints can be violated.

### Implementation in ROS / Nav2

- **ROS 1:** `teb_local_planner` is a `nav_core::BaseLocalPlanner` plugin (`teb_local_planner/TebLocalPlannerROS`), configured through `dynamic_reconfigure`-capable parameters, and supporting visualization of the optimized band, homotopy classes, and via-points in RViz.
- **ROS 2:** `teb_local_planner` has been ported for ROS 2 distributions; the Nav2 controller-server integration through a `nav2_core::Controller` wrapper has been maintained as a community package [Inference: availability and maintenance status vary by distribution; verify against the current repository]. Native Nav2 alternatives with comparable roles include MPPI and Regulated Pure Pursuit.
- **Interfaces:** takes the global plan (as via-points), the local costmap (obstacles), the robot pose/velocity, and outputs `cmd_vel`; optionally publishes `local_plan`, `teb_markers`, and `teb_feedback` for debugging.
- **Costmap obstacle handling:** costmap cells are converted to point obstacles (optionally with a filtering step such as `costmap_converter` plug-ins that aggregate points into lines/polygons or track dynamic obstacles), which reduces the number of edges and enables velocity-aware obstacle prediction.

Illustrative configuration fragment (ROS 1 style, values are examples):

```yaml
TebLocalPlannerROS:
  odom_topic: odom
  map_frame: map

  # Trajectory
  teb_autosize: true
  dt_ref: 0.35
  dt_hysteresis: 0.1
  min_samples: 3
  max_global_plan_lookahead_dist: 3.0
  global_plan_viapoint_sep: 0.5
  force_reinit_new_goal_dist: 1.0

  # Robot
  max_vel_x: 0.6
  max_vel_x_backwards: 0.2
  max_vel_theta: 1.0
  acc_lim_x: 0.6
  acc_lim_theta: 1.0
  min_turning_radius: 0.0          # 0 for differential drive
  footprint_model:
    type: "polygon"
    vertices: [[-0.3, -0.25], [-0.3, 0.25], [0.3, 0.25], [0.3, -0.25]]

  # Goal tolerance
  xy_goal_tolerance: 0.2
  yaw_goal_tolerance: 0.1

  # Obstacles
  min_obstacle_dist: 0.35
  inflation_dist: 0.6
  include_costmap_obstacles: true
  costmap_obstacles_behind_robot_dist: 1.5
  obstacle_poses_affected: 15

  # Optimization
  no_inner_iterations: 5
  no_outer_iterations: 4
  penalty_epsilon: 0.05
  weight_max_vel_x: 2.0
  weight_acc_lim_x: 1.0
  weight_kinematics_nh: 1000.0
  weight_optimaltime: 1.0
  weight_obstacle: 50.0
  weight_viapoint: 1.0

  # Homotopy classes
  enable_homotopy_class_planning: true
  enable_multithreading: true
  max_number_classes: 4
  selection_cost_hysteresis: 1.0
  selection_prefer_initial_plan: 0.95
```

### Comparison with Related Local Planners

| Aspect | TEB | DWA | MPC | MPPI | Regulated Pure Pursuit |
| --- | --- | --- | --- | --- | --- |
| Search/plan space | Full trajectory (poses + time) | Velocity samples $(v,\omega)$ | Control sequence | Sampled control sequences | Single arc to lookahead point |
| Method | Sparse nonlinear least squares (graph) | Sample and score | Constrained optimization | Sampling-based path integral | Geometric |
| Time as variable | Yes (explicit $\Delta T_i$) | Fixed horizon | Fixed step | Fixed step | No |
| Constraints | Soft (penalties) | Window + admissibility | Hard (constraints) | Cost penalties/clipping | Clipping and heuristics |
| Multi-topology reasoning | Yes (homotopy classes) | No | No (single solution) | Implicit via sampling | No |
| Trajectory smoothness | High | Low–moderate (arcs) | High | Moderate–high (with filtering) | Moderate |
| Local minima | Mitigated by HCP | Susceptible | Susceptible | Less susceptible | Path dependent |
| Computation | Moderate–high | Low–moderate | Moderate–high | Moderate–high (parallelizable) | Very low |
| Tuning burden | High (many weights) | Moderate | Moderate | Moderate | Low |
| Typical use | Cluttered/narrow spaces, car-like robots | Simple reactive avoidance | Constrained high-performance tracking | Complex cost maps, non-convex costs | Structured path following |

### Strengths and Limitations

**Strengths**

- Produces smooth, kinematically consistent, time-aware trajectories, including for car-like robots with a minimum turning radius.
- Optimizes the whole trajectory, so it can plan S-curves and multi-step maneuvers that constant-arc planners cannot represent.
- Considers multiple homotopy classes, giving better navigation around obstacles and through corridors.
- Modular objective: new penalty terms (edges) can be added without changing the solver.
- Sparse optimization keeps computation manageable at 10–30 Hz for moderate band sizes.

**Limitations**

- **Soft constraints**: velocity, acceleration, and clearance limits may be violated; a safety layer (hard clipping, emergency stop) is advisable.
- **Local optimality**: results depend on initialization; even with homotopy classes, coverage of topologies is not exhaustive.
- **Parameter sensitivity**: many interacting weights make tuning laborious and scene dependent.
- **Computational load** grows with poses, obstacles, and homotopy classes; embedded platforms may need reduced settings.
- **Class-switching oscillation** and hesitation in symmetric scenes.
- **Limited dynamic-obstacle reasoning** unless obstacle velocities are provided by a tracker (constant-velocity prediction).
- **No formal guarantees** of feasibility, recursive feasibility, or stability [Inference: as a soft-constrained local optimizer it lacks the terminal-set arguments used in MPC theory].

### Validation Workflow

1. **Kinematic feasibility check:** verify that the extracted band respects the non-holonomic arcs and the velocity/acceleration limits within tolerance (post-hoc check on the optimized trajectory).
2. **Static scenarios:** open field, single obstacle, corridor, doorway, narrow passage, dead end; measure success rate, clearance, and smoothness.
3. **Topology tests:** symmetric obstacle configurations, and gaps that require choosing left or right; confirm stable class selection without dithering.
4. **Dynamic scenarios:** moving obstacles or pedestrians with a tracking pipeline; check minimum distance and reaction time.
5. **Parameter studies:** sweep weights (`weight_optimaltime`, `weight_obstacle`, `weight_kinematics_nh`), `dt_ref`, and number of classes; record success rate and compute time.
6. **Timing analysis:** measure mean and worst-case optimization time per cycle on the target CPU and confirm it fits the control period.
7. **Hardware trials:** repeated runs in representative sites, logging commanded vs measured velocities, costs of the selected trajectories, and clearance statistics.

**Metrics:** success rate, time-to-goal, path length, minimum and mean clearance, peak and RMS jerk, limit-violation counts, class-switch events, planner computation time, and command-tracking error.

**Conclusion**

Timed Elastic Band planning treats the robot's short-term motion as a deformable, time-parameterized trajectory and optimizes it through a sparse graph-based nonlinear least-squares problem. Making time an explicit variable lets it minimize transition time while respecting velocity and acceleration limits, non-holonomic kinematics, and obstacle clearance, and its homotopy-class extension optimizes several topologically distinct solutions in parallel to avoid committing to a poor local minimum. The result is smoother and more capable than sampling-based velocity planners in cluttered spaces and for car-like platforms, at the cost of higher computation, soft (rather than guaranteed) constraint satisfaction, and a demanding tuning process. Robust deployments pair TEB with an accurate footprint and costmap, a safety layer that enforces hard limits, and careful hysteresis settings to prevent class-switching oscillations.

**Related Topics**

- Elastic bands and elastic strips (Quinlan and Khatib)
- Graph-based optimization and g2o (hypergraph, Levenberg–Marquardt)
- Homotopy classes and the H-signature
- Model Predictive Control for AMRs (hard constraints, terminal sets)
- Model Predictive Path Integral (MPPI) control
- Dynamic Window Approach and DWB critics
- Costmap conversion, obstacle tracking, and dynamic-obstacle prediction
- Car-like robot planning and minimum turning radius constraints
- Trajectory optimization and time-optimal path parameterization
- Velocity smoothing and command post-processing
- Recovery behaviors and local minima escape
- Social navigation and human-aware planning
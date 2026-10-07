## Dynamic Window Approach


### Overview

The **Dynamic Window Approach (DWA)** is a local motion-planning and reactive collision-avoidance method for mobile robots, introduced by Fox, Burgard, and Thrun (1997). Rather than planning in the robot's configuration space, DWA searches directly in the **velocity space** $(v, \omega)$. At every control cycle it:

1. Restricts the search to velocities that are **reachable within the next control interval**, given the robot's acceleration limits (the *dynamic window*).
2. Discards velocities from which the robot **could not stop before hitting an obstacle** (the *admissible* velocities).
3. Simulates a short trajectory for each remaining candidate velocity pair, assuming it is held constant.
4. Scores each trajectory with an **objective function** balancing goal progress, clearance from obstacles, and forward speed.
5. Commands the highest-scoring velocity pair.

Because it explicitly incorporates the robot's dynamic constraints (acceleration limits) and works on a short horizon with a simple constant-velocity arc model, DWA is fast, easy to implement, and reactive to unexpected obstacles. It became the basis for the default local planners in the ROS 1 navigation stack (`dwa_local_planner`) and in ROS 2 Nav2 (`dwb_core` / DWB).

**Key Points**

- DWA is a **local** planner: it follows a global path or heads toward a goal while avoiding nearby obstacles. It has no notion of global topology and can get trapped in local minima (e.g., U-shaped obstacles).
- Every candidate command is a **circular arc** (constant $v$ and $\omega$), so trajectory evaluation is cheap and can be done for hundreds to thousands of samples per cycle.
- Constraints on velocity, acceleration, and braking distance are built into the search space rather than added afterward.
- It applies most naturally to differential-drive and synchro-drive robots; it extends to holonomic platforms (with $v_y$) and, with modifications, to car-like robots.

### Robot Motion Model

#### Kinematics

For a differential-drive (unicycle) robot with pose $(x, y, \theta)$ and commanded velocities $(v, \omega)$:

$$\dot{x} = v\cos\theta,\qquad \dot{y} = v\sin\theta,\qquad \dot{\theta} = \omega$$

#### Trajectory prediction under constant velocity

Assuming $(v,\omega)$ is held constant over a prediction horizon $T_p$, with integration step $\Delta t$, the pose at time $t = k\Delta t$ is obtained by forward Euler:

$$\begin{aligned}
x_{k+1} &= x_k + v\cos\theta_k\,\Delta t\\
y_{k+1} &= y_k + v\sin\theta_k\,\Delta t\\
\theta_{k+1} &= \theta_k + \omega\,\Delta t
\end{aligned}$$

Or, exactly for $\omega \neq 0$:

$$x(t) = x_0 + \frac{v}{\omega}\left[\sin(\theta_0+\omega t)-\sin\theta_0\right],\quad
y(t) = y_0 - \frac{v}{\omega}\left[\cos(\theta_0+\omega t)-\cos\theta_0\right]$$

and for $\omega \to 0$ a straight line: $x(t)=x_0+vt\cos\theta_0$, $y(t)=y_0+vt\sin\theta_0$.

Each $(v,\omega)$ pair therefore corresponds to a circular arc of radius $R=v/\omega$, and this **curvature assumption** is the core simplification of DWA.

### Velocity Space and the Search Space

The search space is built by intersecting three sets:

$$V_r = V_s \cap V_a \cap V_d$$

```mermaid
flowchart TD
    A["V_s: Possible velocities (hardware limits v_min..v_max, w_min..w_max)"] --> D
    B["V_d: Dynamic window (reachable within one control interval given accel limits)"] --> D
    C["V_a: Admissible velocities (can stop before the nearest obstacle)"] --> D
    D["V_r = V_s ∩ V_d ∩ V_a: Feasible search space"] --> E[Sample / enumerate candidate velocity pairs]
    E --> F[Simulate trajectory for each candidate]
    F --> G[Score with objective function]
    G --> H[Select best velocity and command it]
```

#### 1. Possible velocities $V_s$

The hardware or configured velocity limits:

$$V_s = \{(v,\omega)\mid v\in[v_{min},v_{max}],\ \omega\in[\omega_{min},\omega_{max}]\}$$

#### 2. Dynamic window $V_d$

Given current velocities $(v_a,\omega_a)$, maximum accelerations $(\dot v_{max},\dot\omega_{max})$, and control interval $\Delta t_c$, the velocities reachable within one interval are:

$$V_d = \{(v,\omega)\mid v\in[v_a-\dot v_{max}\Delta t_c,\ v_a+\dot v_{max}\Delta t_c],\ \omega\in[\omega_a-\dot\omega_{max}\Delta t_c,\ \omega_a+\dot\omega_{max}\Delta t_c]\}$$

This window slides through velocity space as the robot's velocity changes, which gives the method its name. The effective window is $V_s\cap V_d$; a smaller $\Delta t_c$ or lower acceleration limit shrinks it.

#### 3. Admissible velocities $V_a$

A velocity pair is **admissible** if the robot can stop before reaching the nearest obstacle along the corresponding arc. Let $\text{dist}(v,\omega)$ be the distance along the arc to the first collision. With maximum decelerations $\dot v_b$ and $\dot\omega_b$:

$$V_a = \left\{(v,\omega)\ \middle|\ v\le\sqrt{2\,\text{dist}(v,\omega)\,\dot v_b}\ \ \wedge\ \ |\omega|\le\sqrt{2\,\text{dist}(v,\omega)\,\dot\omega_b}\right\}$$

**Key Points**

- The admissibility condition guarantees that the robot can brake to a stop along the chosen arc without collision, assuming the environment is static and the model is accurate.
- Some implementations evaluate a *time-bounded* variant instead: reject any trajectory with a collision within the prediction horizon $T_p$, where $T_p$ is chosen at least as long as the stopping time at $v_{max}$.

### Objective Function

Each admissible candidate $(v,\omega)$ is scored by:

$$G(v,\omega)=\sigma\Big(\alpha\cdot\text{heading}(v,\omega)+\beta\cdot\text{dist}(v,\omega)+\gamma\cdot\text{vel}(v,\omega)\Big)$$

where $\sigma$ is a smoothing (normalizing) function that widens the influence of high-scoring neighbors. The three terms are:

| Term | Meaning | Typical definition |
| --- | --- | --- |
| $\text{heading}(v,\omega)$ | Progress toward the goal | $\pi-|\Delta\theta_{goal}|$, where $\Delta\theta_{goal}$ is the angle between the robot's heading at the end of the simulated arc and the direction to the goal |
| $\text{dist}(v,\omega)$ | Clearance from obstacles | Distance to the closest obstacle along the arc (capped at a maximum) |
| $\text{vel}(v,\omega)$ | Forward speed | The linear velocity $v$ (encourages fast motion) |

Weights $\alpha,\beta,\gamma$ trade off goal-directedness, safety, and speed. Each term is normalized to $[0,1]$ over the current set of candidates before weighting, so weights are comparable.

#### Variants of the goal/path term

- **Goal-heading** (original): angle to the goal at the end of the arc.
- **Path-distance**: minimum distance from the trajectory's endpoint (or all sampled points) to the global path.
- **Goal-distance**: distance from the trajectory endpoint to the local goal.
- **Path-alignment / path-progress**: how far along the global path the trajectory's endpoint projects.

Modern implementations (DWB) express the objective as a weighted sum of pluggable **critics**, each contributing a cost, and choose the minimum-cost trajectory:

$$J(v,\omega)=\sum_i w_i\,c_i(\tau(v,\omega))$$

Examples of critics: `PathAlign`, `PathDist`, `GoalAlign`, `GoalDist`, `ObstacleFootprint`, `RotateToGoal`, `Oscillation`, `PreferForward`, `Twirling`, `BaseObstacle`.

### Algorithm

**Pseudocode**

```plaintext
DWA(pose, velocity, goal, obstacles, params):
    # 1. Dynamic window
    v_lo = max(v_min, v_a - a_v * dt_c);   v_hi = min(v_max, v_a + a_v * dt_c)
    w_lo = max(w_min, w_a - a_w * dt_c);   w_hi = min(w_max, w_a + a_w * dt_c)

    best = None; best_score = -inf
    for v in linspace(v_lo, v_hi, n_v):
        for w in linspace(w_lo, w_hi, n_w):
            traj = simulate(pose, v, w, T_p, dt_sim)
            d    = min_obstacle_distance_along(traj, obstacles)
            if d is collision-at-start: continue
            # 2. Admissibility
            if v > sqrt(2 * d * b_v) or abs(w) > sqrt(2 * d * b_w): continue
            # 3. Score
            score = alpha*heading(traj, goal) + beta*d + gamma*v
            if score > best_score: best, best_score = (v, w), score
    return best or (0, 0)     # stop if no admissible candidate
```

**Complexity.** With $n_v \times n_w$ samples and $K = T_p/\Delta t_{sim}$ simulation steps each, the cost per cycle is $O(n_v n_w K\cdot c_{coll})$ where $c_{coll}$ is the cost of one collision query (a costmap lookup for a footprint check). Typical settings [Inference: platform dependent] are $n_v\approx 10$–$20$, $n_w\approx 20$–$40$, $T_p\approx 1.5$–$3$ s, and $\Delta t_{sim}\approx 0.05$–$0.1$ s, running at 10–20 Hz.

### Reference Implementation

**Example** (Python, point-obstacle / circle model, differential-drive):

```python
import numpy as np
from dataclasses import dataclass

@dataclass
class DWAConfig:
    v_min: float = 0.0
    v_max: float = 1.0
    w_max: float = 1.5                # rad/s (symmetric)
    a_v: float = 0.8                  # m/s^2
    a_w: float = 3.0                  # rad/s^2
    dt_c: float = 0.1                 # control period
    dt_sim: float = 0.1               # trajectory integration step
    T_p: float = 2.0                  # prediction horizon
    n_v: int = 8
    n_w: int = 21
    alpha: float = 0.8                # heading weight
    beta: float = 0.2                 # clearance weight
    gamma: float = 0.1                # velocity weight
    robot_radius: float = 0.3
    max_clear: float = 3.0            # cap on clearance distance

def wrap(a):
    return np.arctan2(np.sin(a), np.cos(a))

def simulate(pose, v, w, T, dt):
    n = int(T / dt)
    traj = np.empty((n + 1, 3))
    traj[0] = pose
    for k in range(n):
        x, y, th = traj[k]
        traj[k + 1] = (x + v * np.cos(th) * dt,
                       y + v * np.sin(th) * dt,
                       th + w * dt)
    return traj

def clearance(traj, obstacles, radius, cap):
    """Min distance from the swept arc to obstacles (inflated by robot radius)."""
    if len(obstacles) == 0:
        return cap
    d = np.linalg.norm(traj[:, None, :2] - obstacles[None, :, :], axis=2)
    dmin = d.min() - radius
    return cap if dmin > cap else dmin       # < 0 means collision

def dwa_step(pose, vel, goal, obstacles, cfg: DWAConfig):
    v_a, w_a = vel
    v_lo = max(cfg.v_min, v_a - cfg.a_v * cfg.dt_c)
    v_hi = min(cfg.v_max, v_a + cfg.a_v * cfg.dt_c)
    w_lo = max(-cfg.w_max, w_a - cfg.a_w * cfg.dt_c)
    w_hi = min( cfg.w_max, w_a + cfg.a_w * cfg.dt_c)

    cands = []
    for v in np.linspace(v_lo, v_hi, cfg.n_v):
        for w in np.linspace(w_lo, w_hi, cfg.n_w):
            traj = simulate(pose, v, w, cfg.T_p, cfg.dt_sim)
            d = clearance(traj, obstacles, cfg.robot_radius, cfg.max_clear)
            if d <= 0.0:
                continue                                     # collision
            # Admissibility: can we stop within the free distance d?
            if v > np.sqrt(2.0 * d * cfg.a_v) or abs(w) > np.sqrt(2.0 * d * cfg.a_w):
                continue
            end = traj[-1]
            goal_dir = np.arctan2(goal[1] - end[1], goal[0] - end[0])
            heading = np.pi - abs(wrap(goal_dir - end[2]))
            cands.append((v, w, heading, d, v))

    if not cands:
        return 0.0, 0.0                                      # no safe command: stop

    arr = np.array(cands)
    def norm(col):
        s = arr[:, col].sum()
        return arr[:, col] / s if s > 1e-9 else np.zeros(len(arr))
    score = cfg.alpha * norm(2) + cfg.beta * norm(3) + cfg.gamma * norm(4)
    i = int(np.argmax(score))
    return float(arr[i, 0]), float(arr[i, 1])
```

**Example run** (closed loop around obstacles):

```python
cfg = DWAConfig()
pose = np.array([0.0, 0.0, 0.0])
vel = np.array([0.0, 0.0])
goal = np.array([10.0, 10.0])
obstacles = np.array([[3.0, 3.0], [5.0, 6.0], [7.0, 8.0], [6.0, 5.0]])

for step in range(600):
    v, w = dwa_step(pose, vel, goal, obstacles, cfg)
    vel = np.array([v, w])
    pose = pose + cfg.dt_c * np.array([v*np.cos(pose[2]), v*np.sin(pose[2]), w])
    pose[2] = wrap(pose[2])
    if np.linalg.norm(pose[:2] - goal) < 0.3:
        print(f"Goal reached in {step*cfg.dt_c:.1f} s")
        break
```

**Output** (representative; the exact time depends on weights and obstacle layout):

```plaintext
Goal reached in ~20-30 s
```

**Key Points**

- The candidate set is normalized inside the scoring step, so changing $\alpha,\beta,\gamma$ has a consistent meaning across scenes.
- If no candidate is admissible, the controller commands a stop; a higher-level behavior (recovery, rotate-in-place, replanning) should handle this.
- Vectorizing the trajectory rollout across all candidates with NumPy (or GPU) reduces cost significantly for large sample counts.

### Discretization and Sampling Strategies

| Strategy | Description | Notes |
| --- | --- | --- |
| **Uniform grid** | Fixed $n_v\times n_w$ grid over the window | Simple; the classic approach |
| **Adaptive resolution** | Denser sampling around the previous best command | Reduces samples without losing fine control |
| **Curvature-based sampling** | Sample by curvature $\kappa=\omega/v$ and speed | Gives uniform coverage of arc shapes at all speeds |
| **Random/stochastic sampling** | Random draws in the window | Avoids grid aliasing; less repeatable |
| **Velocity-scaled steps** | Coarser angular sampling at high $v$ | Matches sensitivity of arcs to $\omega$ |

**Sampling-resolution rule of thumb.** The endpoint separation between adjacent samples should be comparable to the costmap resolution so different samples map to distinguishable cells [Inference: heuristic, not a formal bound]. Too coarse a resolution misses narrow gaps; too fine wastes computation.

### Collision Checking

Collision checks dominate computation time. Common approaches:

- **Circular footprint:** treat the robot as a disc of radius $r$; collision if the arc point lies within $r$ of an obstacle. Cheap and conservative.
- **Polygon footprint:** rasterize or test the actual footprint at trajectory points, rotating with $\theta_k$. More accurate for elongated robots but costlier.
- **Inscribed/circumscribed radii with a costmap:** in Nav2/ROS costmaps, cells carry costs (lethal, inscribed, inflated); a cell at or above the inscribed threshold means a certain collision for any orientation, while values between inscribed and circumscribed require an orientation-aware check.
- **Distance transform (ESDF):** precompute the distance to the nearest obstacle for every cell so that each query is an $O(1)$ lookup and the clearance term is available directly.

The number of trajectory points checked can be reduced by spacing samples by roughly the costmap resolution and by early termination at the first collision.

### Behavior, Parameters, and Tuning

#### Main parameters

| Parameter | Effect when increased |
| --- | --- |
| $T_p$ (sim time) | Better foresight and smoother curves; larger cost; may reject feasible paths in cluttered areas |
| $v_{max}$ | Faster travel; requires longer stopping distance; stricter admissibility |
| Acceleration limits | Wider dynamic window and more agility; must match the real robot |
| $\alpha$ (goal/path) | More goal- or path-directed; less obstacle-aware |
| $\beta$ (clearance) | Keeps farther from obstacles; may fail to pass through narrow gaps |
| $\gamma$ (velocity) | Faster motion; less cautious |
| $n_v, n_w$ | Finer control and gap detection; more computation |
| Robot/inflation radius | More conservative clearance |

#### Tuning workflow

1. **Match the limits to the robot.** Set $v_{max},\omega_{max}$ and, critically, the acceleration limits to measured values; wrong limits make the dynamic window unrealistic.
2. **Choose $T_p$** so that $v_{max}T_p$ exceeds the braking distance, typically 1.5–3 s.
3. **Set the sampling resolution** to balance gap resolution and CPU load.
4. **Start with goal/path weight dominant**, then raise the clearance weight until the robot keeps a comfortable margin without refusing narrow passages.
5. **Add anti-oscillation** (see below) and rotate-to-goal behavior.
6. **Test** in open space, corridors, doorways, dynamic obstacles, and dead ends.

#### Common issues

| Symptom | Cause | Remedy |
| --- | --- | --- |
| Oscillation / dithering ("wiggling") | Alternating best samples due to score ties or near-symmetric options | Oscillation critic, hysteresis on previous command, smoother normalization, longer $T_p$ |
| Refuses to enter a doorway or narrow gap | High clearance weight; coarse sampling; inflation too large | Reduce $\beta$/inflation; finer $n_w$; use a curvature-aware sampler |
| Trapped in a local minimum (U-shaped obstacle) | Local planner has no global view | Rely on a global planner and replanning; recovery behaviors |
| Robot spins near the goal | Heading term dominates when close to the goal | Rotate-to-goal critic; switch to a goal-approach controller |
| Overshoots the goal or path | Insufficient braking foresight | Longer $T_p$; velocity scaling near the goal |
| Stops frequently ("freezing") | No admissible sample (tight clearance, too-low deceleration limits) | Correct decel limits; reduce inflation; add recovery |
| Cuts corners close to obstacles | Circular footprint approximation; low $\beta$ | Polygonal footprint; increase clearance weight |
| Jerky velocity commands | Noisy costmap; discrete sampling | Velocity smoother; larger window; filter commands |
| Deviates from global path | Weak path term vs. goal term | Raise the path-alignment/path-distance critic weights |

### Strengths and Limitations

**Strengths**

- Very fast and simple, well suited to embedded CPUs and 10–20 Hz loops.
- Respects velocity and acceleration limits natively; guarantees the ability to stop (under the model assumptions).
- Reactive to sudden obstacles; works with local sensor-based costmaps.
- Easily extended through weighted critics and custom cost terms.

**Limitations**

- **Short horizon and constant-velocity arcs**: it cannot anticipate maneuvers that require changing curvature within the horizon (for example, S-curves), and can be myopic.
- **Local minima**: no global reasoning; needs a global planner.
- **Not optimal**: selects the best among samples, not a solution to an optimal control problem; results depend on sampling resolution.
- **Weight sensitivity**: behavior depends strongly on the hand-tuned weights.
- **Kinematic model only**: ignores dynamics such as slip and payload effects; assumes a static environment during the horizon.
- **Non-holonomic forward-motion bias**: reversing or in-place rotation needs explicit handling.
- **No formal stability/convergence guarantee** to the goal [Inference: convergence generally requires the global planner and additional behaviors].

### Variants and Extensions

#### Global Dynamic Window Approach (GDWA)

Combines DWA with a **global navigation function** (e.g., NF1 wavefront propagation or A*/Dijkstra costs over the grid), replacing the Euclidean heading term with the cost-to-go of the trajectory's endpoint. This removes most local-minimum failures because the value function encodes global connectivity to the goal.

#### DWB (Nav2's DWA implementation)

A redesign with pluggable **trajectory generators** and **critics**, sampling velocities with explicit `vx_samples`, `vy_samples`, and `vtheta_samples`, and cost aggregation over the whole trajectory (not just the endpoint). It supports holonomic and non-holonomic robots and easy custom critics [Inference: available critics and parameters vary by Nav2 release; consult the installed documentation].

#### DWA for Holonomic Robots

Add a lateral velocity $v_y$ dimension: the search space becomes $(v_x,v_y,\omega)$, with the dynamic window defined on each axis. Heading control is often decoupled from translation.

#### DWA for Car-Like (Ackermann) Robots

Replace $(v,\omega)$ with $(v,\delta)$ (speed and steering angle), with the curvature limited by $\kappa_{max}=\tan\delta_{max}/\ell$. The dynamic window on steering uses the steering-rate limit. Arcs still assume constant $(v,\delta)$.

#### Dynamic Obstacles

Extend the collision check to **time-varying obstacles** by predicting obstacle positions (constant-velocity model) at each trajectory time step; each candidate is checked against obstacle positions at the matching time. This gives a dynamic-DWA suited to pedestrian environments [Inference: prediction accuracy limits safety; combine with conservative margins].

#### Probabilistic and Learning Extensions

- **Uncertainty-aware DWA:** inflate obstacles by pose/perception uncertainty or evaluate collision probability.
- **Learned cost or critic terms:** neural networks providing risk or social-cost terms [Inference: benefits depend on data and validation].
- **Sampling-based successors (e.g., MPPI):** replace the constant-arc assumption with sampled control *sequences* and importance-weighted updates.

### Comparison with Related Local Planners

| Aspect | DWA | Pure Pursuit / RPP | Timed Elastic Band (TEB) | MPC / MPPI | Potential Fields |
| --- | --- | --- | --- | --- | --- |
| Search space | Velocity $(v,\omega)$ samples | Single arc to a lookahead point | Optimized time-parametrized pose sequence | Optimized control sequence | Force-vector on the pose |
| Horizon model | Constant-velocity arc | Single arc | Free-form multi-step | Multi-step dynamics | Instantaneous |
| Obstacle handling | Sampling + admissibility | Costmap check on arc | Constraint/penalty in optimization | Constraints / cost | Repulsive force |
| Dynamic limits | Built into window | Clipping/regulation | Optimization constraints | Native constraints | Not inherent |
| Optimality | Best among samples | None | Locally optimal | Locally optimal (MPC) / sample-based (MPPI) | None |
| Local minima | Yes | Path-dependent | Yes | Yes | Severe |
| Computation | Low–moderate | Very low | Moderate–high | Moderate–high | Very low |
| Typical use | Reactive avoidance while heading to goal | Following a smooth global path | Smooth, time-optimal local trajectories | Constrained tracking, complex scenarios | Simple reactive behaviors |

### Implementation in ROS 2 / Nav2

- The **DWB controller** (`dwb_core::DWBLocalPlanner`) is a `nav2_core::Controller` plugin that samples trajectories in velocity space, scores them with critics, and returns a `TwistStamped`.
- Typical structure: a **trajectory generator** (e.g., `StandardTrajectoryGenerator`) produces samples; **critics** evaluate them; the lowest-cost trajectory determines the command; a **velocity smoother** and the base driver consume `cmd_vel`.

Illustrative configuration (values are examples, not universal defaults):

```yaml
controller_server:
  ros__parameters:
    controller_frequency: 20.0
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "dwb_core::DWBLocalPlanner"
      debug_trajectory_details: false
      min_vel_x: 0.0
      max_vel_x: 0.5
      max_vel_theta: 1.5
      acc_lim_x: 2.5
      acc_lim_theta: 3.2
      decel_lim_x: -2.5
      decel_lim_theta: -3.2
      vx_samples: 20
      vtheta_samples: 20
      sim_time: 1.7
      linear_granularity: 0.05
      angular_granularity: 0.025
      transform_tolerance: 0.2
      xy_goal_tolerance: 0.25
      trans_stopped_velocity: 0.25
      critics: ["RotateToGoal", "Oscillation", "BaseObstacle",
                "GoalAlign", "PathAlign", "PathDist", "GoalDist"]
      BaseObstacle.scale: 0.02
      PathAlign.scale: 32.0
      GoalAlign.scale: 24.0
      PathDist.scale: 32.0
      GoalDist.scale: 24.0
      RotateToGoal.scale: 32.0
```

**Debugging tips**

- Visualize the evaluated trajectories and their costs (`/local_plan`, `/evaluation` topics) in RViz to see which critic dominates.
- Confirm that the costmap footprint and inflation radius match the physical robot.
- Log critic contributions to identify why a specific sample wins or why all samples are rejected.

### Validation Workflow

1. **Unit tests**: verify the dynamic-window bounds, the admissibility condition, and the trajectory rollout against analytical arcs.
2. **Static scenarios**: open field, single obstacle, corridor, doorway, and U-shaped trap; check goal reaching, clearance, and oscillation.
3. **Dynamic scenarios**: moving obstacles or pedestrians, sudden obstacle appearance; measure the stopping behavior and minimum clearance.
4. **Parameter sweeps**: vary $\alpha,\beta,\gamma$, $T_p$, and sampling counts; record success rate, path length, time-to-goal, and minimum obstacle distance.
5. **Timing analysis**: measure mean and worst-case computation per cycle on the target CPU.
6. **Hardware trials**: repeated runs in representative environments with logging of commands, costmaps, and selected trajectories.

**Metrics:** success rate (goal reached without collision), time-to-goal, path length, minimum and mean clearance, average and peak velocity, command smoothness (jerk), number of recovery/oscillation events, and compute time per cycle.

**Conclusion**

The Dynamic Window Approach reduces local obstacle avoidance to a search over feasible, safe velocities: the dynamic window enforces what the robot can physically reach in one control cycle, the admissibility condition enforces that it can still stop before an obstacle, and a weighted objective picks the velocity that best balances goal progress, clearance, and speed. Its low computational cost, natural handling of acceleration limits, and modular critic-based extensions explain its long-standing role in navigation stacks. Its constant-arc horizon, weight sensitivity, and susceptibility to local minima mean it is normally paired with a global planner, augmented with oscillation and rotate-to-goal behaviors, and in demanding scenarios complemented or replaced by optimization- or sampling-based controllers such as TEB, MPC, or MPPI.

**Related Topics**

- Global Dynamic Window Approach and navigation functions (NF1, wavefront)
- DWB critics and custom critic development in Nav2
- Timed Elastic Band (TEB) local planner
- Model Predictive Path Integral (MPPI) control
- Costmaps, inflation layers, and footprint collision checking
- Velocity obstacles and reciprocal collision avoidance (ORCA) for dynamic obstacles
- Local minima escape and recovery behaviors
- Velocity smoothing and acceleration limiting
- Trajectory tracking control and Regulated Pure Pursuit
- Social navigation and pedestrian-aware planning
- Sensor-based obstacle representation (occupancy grids, ESDF)
- Ackermann and holonomic extensions of velocity-space planning
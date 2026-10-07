## Vector Field Histogram Methods


### Overview

The Vector Field Histogram (VFH) family of algorithms performs local, sensor-based obstacle avoidance for Autonomous Mobile Robots (AMRs). Instead of planning a global path, VFH converts recent range-sensor readings into a compact polar representation of the robot's surroundings and selects a steering direction that is free of obstacles and closest to the direction of the goal.

The family consists of three main algorithms:

- **VFH (1998 predecessor: Virtual Force Field, VFF)**: the original histogram-based method by Borenstein and Koren (1991), which improved on the Virtual Force Field approach.
- **VFH+ (1998)**: Ulrich and Borenstein; adds robot-width enlargement, a threshold hysteresis, and a cost function, and accounts for the robot's trajectory limits.
- **VFH* (2000)**: Ulrich and Borenstein; adds look-ahead verification using A* search over VFH+ candidate directions.

**Key Points**

- VFH is a local reactive planner: it needs no global map, only a recent obstacle representation (a certainty grid or direct range data).
- It reduces a 2D grid to a 1D polar histogram, which makes direction selection computationally cheap (suitable for embedded AMR controllers).
- It handles noisy sensors (sonar, 2D LiDAR) through a statistical certainty grid rather than trusting single readings.
- Being local, it can get trapped in dead ends and local minima unless combined with a global planner or the look-ahead of VFH*.

### Why Histogram Methods Emerged

Potential-field and Virtual Force Field approaches sum repulsive forces from obstacles and an attractive force from the goal. Known weaknesses include:

- Oscillation in narrow corridors, where opposing repulsive forces alternate.
- Inability to pass through narrow openings (doorways), since repulsion from both sides pushes the robot away.
- Loss of information: reducing all obstacles to a single resultant force discards the structure of free space.

VFH retains directional structure by keeping a histogram of obstacle density per angular sector, then explicitly searching for free sectors ("valleys").

### System Architecture

```mermaid
flowchart TD
    A[Range sensors: 2D LiDAR / sonar / depth] --> B[Certainty grid update]
    B --> C[Active window centered on robot]
    C --> D[Level 1: Cartesian grid to polar obstacle density]
    D --> E[Level 2: Binarize with threshold, hysteresis]
    E --> F[Identify candidate valleys / openings]
    F --> G[Cost function: goal, heading, previous direction]
    G --> H[Select steering direction]
    H --> I[Speed control from obstacle density]
    I --> J[Velocity command v, omega]
    J --> K[Robot base controller]
```

### Original VFH: Three Data Levels

The original VFH reduces data through three representation levels.

#### Level 1: Certainty Grid (Cartesian)

The world is divided into a grid of cells. Each cell holds a certainty value $C(i,j)$ reflecting confidence that an obstacle occupies it. With each sensor reading, the cell along the beam axis at the measured range is incremented, and cells along the beam before it may be decremented. This accumulation averages out spurious readings, especially useful for sonar.

Only cells within an **active window** (for example $w_s \times w_s$ cells) centered on the robot are used at each step, which bounds computation.

#### Level 2: Polar Histogram

The active window is converted to a polar histogram $H$ with angular resolution $\alpha$ (commonly 5 degrees), giving $n = 360/\alpha$ sectors. For each active cell, a vector is computed:

Direction from the robot center to the cell:

$$\beta_{i,j} = \arctan\left(\frac{y_j - y_0}{x_i - x_0}\right)$$

Magnitude (obstacle vector strength):

$$m_{i,j} = c_{i,j}^2 \left(a - b \, d_{i,j}\right)$$

where $c_{i,j}$ is the cell certainty, $d_{i,j}$ is the distance from the robot to the cell, and $a$, $b$ are chosen so that $a - b\,d_{max} = 0$ (commonly $a = 1 + b\,d_{max}$ in some formulations). The squared certainty emphasizes confident cells, and the linear distance term makes near obstacles weigh more.

Each vector contributes to a sector $k$:

$$k = \left\lfloor \frac{\beta_{i,j}}{\alpha} \right\rfloor$$



$$h_k = \sum_{i,j} m_{i,j}\,\mathbb{1}[k = k_{i,j}]$$

A smoothing filter is applied to reduce noise between adjacent sectors:

$$h'_k = \frac{1}{2l+1}\sum_{i=-l}^{l}\left(l - |i| + 1\right) h_{k+i}$$

#### Level 3: Steering Command

Sectors with density below a threshold $\tau$ are **free**; contiguous free sectors form **valleys**. The algorithm:

1. Finds all valleys.
2. Chooses the valley whose direction is closest to the target direction.
3. Within that valley, distinguishes **wide valleys** (more than $s_{max}$ sectors, commonly 16 sectors at 5 degrees) from **narrow valleys**.
4. For a wide valley, steers toward the near border of the valley closest to the goal, offset by $s_{max}/2$ sectors from the border to keep clearance. For a narrow valley, steers through the valley center.

**Speed control** reduces velocity as obstacle density in the heading direction rises, using the histogram value at the chosen direction:

$$v = v_{max}\left(1 - \min\left(h'_c, h_m\right)/h_m\right)$$

where $h'_c$ is the smoothed density in the steering direction and $h_m$ a tuning constant. Steering-rate-dependent speed reduction is often added:

$$v' = v\left(1 - \frac{|\Delta\omega|}{\omega_{max}}\right)$$

### VFH+ Improvements

VFH+ addresses practical shortcomings of the original algorithm.

#### 1. Robot Size Enlargement

Instead of treating the robot as a point, each occupied cell is **enlarged** by the robot radius $r_r$ plus a safety margin $d_s$:

$$r_{r+s} = r_r + d_s$$

The enlargement angle for a cell at distance $d_{i,j}$ is:

$$\gamma_{i,j} = \arcsin\left(\frac{r_{r+s}}{d_{i,j}}\right)$$

Every sector within $\beta_{i,j} \pm \gamma_{i,j}$ receives the obstacle vector's contribution. This guarantees that a direction judged free has enough lateral clearance for the robot body.

#### 2. Improved Magnitude Function

The cell magnitude becomes:

$$m_{i,j} = c_{i,j}^2\left(a - b\,d_{i,j}^2\right)$$

using the squared distance term, which removes the need for the smoothing filter in many implementations.

#### 3. Threshold Hysteresis (Binary Histogram)

Two thresholds, $\tau_{low}$ and $\tau_{high}$, produce a **binary polar histogram** $H^b$:

$$H^b_k =
\begin{cases}
1 & h_k > \tau_{high} \\
0 & h_k < \tau_{low} \\
H^b_{k,\,prev} & \text{otherwise}
\end{cases}$$

Hysteresis prevents sectors near the threshold from flickering between free and blocked, which stabilizes steering.

#### 4. Masked Polar Histogram (Dynamic Constraints)

VFH+ accounts for the robot's minimum turning radius. For a robot with maximum curvature, trajectories curving left and right at the minimum radius sweep circles. Any sector whose corresponding trajectory would collide with an obstacle inside these circles is **masked out**, producing the **masked polar histogram** $H^m$:

- Define left and right trajectory circles with radius $r_l$ and $r_r$ (minimum turning radii).
- Obstacle cells lying inside a blocked circle region mark all directions beyond them (in the turn direction) as unreachable.

Only directions that are both free in $H^b$ and dynamically reachable remain candidates.

#### 5. Cost Function for Direction Selection

VFH+ evaluates each candidate direction $c$ (from valley borders and valley center) with:

$$g(c) = \mu_1\,\Delta(c, k_t) + \mu_2\,\Delta(c, \theta_{robot}) + \mu_3\,\Delta(c, k_{prev})$$

where:

- $\Delta(c, k_t)$: angular difference between candidate and target direction.
- $\Delta(c, \theta_{robot})$: difference between candidate and current robot heading.
- $\Delta(c, k_{prev})$: difference between candidate and previously selected direction.

The candidate with the lowest cost $g(c)$ is chosen. Setting $\mu_1 > \mu_2 + \mu_3$ produces goal-oriented behavior, while $\mu_2 + \mu_3 > \mu_1$ favors smooth, efficient motion. [Inference] Typical recommended weightings satisfy $\mu_1 > \mu_2 + \mu_3$ for goal-directed missions, but tuning is application-specific.

### VFH*: Look-Ahead Verification

VFH+ selects directions greedily, so it can choose a direction that leads into a dead end. VFH* adds a search tree:

1. Generate candidate directions from VFH+.
2. For each candidate, project the robot forward by a fixed step $d_s$ along a circular arc.
3. At the projected pose, recompute a VFH+ histogram (using the same map) and expand its candidates.
4. Repeat to a fixed depth $n_g$ (the look-ahead depth).
5. Score nodes with an A* cost $f(n) = g(n) + h(n)$, where $g$ is the accumulated path cost and $h$ is a heuristic (typically distance to the goal, penalized by heading deviation).
6. Choose the first step of the lowest-cost path.

```mermaid
flowchart TD
    R[Robot pose] --> C1[Candidate direction 1]
    R --> C2[Candidate direction 2]
    R --> C3[Candidate direction 3]
    C1 --> C1a[Projected pose, new VFH+]
    C2 --> C2a[Projected pose, new VFH+]
    C3 --> C3a[Projected pose, new VFH+]
    C1a --> D1[Dead end - high cost]
    C2a --> D2[Open toward goal - low cost]
    C3a --> D3[Detour - medium cost]
    D2 --> S[Select first step of best path]
```

VFH* can escape certain dead ends and trap situations that defeat VFH+, at the price of computation growing exponentially with look-ahead depth. [Inference] Common practice limits depth to a few steps to preserve real-time performance.

### Comparison of Variants

| Feature | VFF | VFH | VFH+ | VFH* |
| --- | --- | --- | --- | --- |
| Representation | Force vectors | Polar histogram | Masked binary polar histogram | Masked binary polar histogram + search tree |
| Robot size handling | Point | Point | Enlarged obstacles | Enlarged obstacles |
| Dynamic constraints | None | None | Turning radius masking | Turning radius masking |
| Threshold | None | Single | Hysteresis (two thresholds) | Hysteresis |
| Direction selection | Resultant force | Nearest valley to goal | Cost function | Look-ahead cost (A*) |
| Dead-end handling | Poor | Poor | Poor | Improved via look-ahead |
| Computation | Very low | Low | Low | Higher (depth-dependent) |

### Parameters and Tuning

| Parameter | Typical role | Effect of increasing |
| --- | --- | --- |
| Angular resolution $\alpha$ | Sector width (e.g., 5 degrees) | Coarser directions, faster, less precise gaps |
| Active window size $w_s$ | Perception range (e.g., 33x33 cells at 10 cm) | Earlier reaction, more computation |
| $\tau_{low}, \tau_{high}$ | Free/blocked thresholds | Higher: bolder passage through gaps; lower: more conservative |
| $s_{max}$ | Wide-valley threshold | Larger: fewer valleys treated as wide |
| Safety margin $d_s$ | Clearance | Larger: safer, may block narrow doorways |
| $\mu_1, \mu_2, \mu_3$ | Cost weights | Trade goal-seeking against smoothness |
| Max speed $v_{max}$, $h_m$ | Speed scaling | Aggressiveness near obstacles |

[Inference] Thresholds are typically tuned empirically per sensor and environment, since certainty values depend on the sensor model and grid update rule.

### Implementation Example

**Example**

A compact Python sketch of the polar histogram, binarization with hysteresis, and valley selection (VFH+ style, without dynamic masking) is shown below.

```python
import numpy as np

class VFHPlus:
    def __init__(self, alpha_deg=5, robot_radius=0.3, safety=0.1,
                 tau_low=2.0, tau_high=4.0, s_max=16,
                 a=10.0, b=1.0, mu=(5.0, 2.0, 2.0)):
        self.alpha = np.deg2rad(alpha_deg)
        self.n = int(round(360 / alpha_deg))
        self.r_enl = robot_radius + safety
        self.tau_low, self.tau_high = tau_low, tau_high
        self.s_max = s_max
        self.a, self.b = a, b
        self.mu1, self.mu2, self.mu3 = mu
        self.Hb_prev = np.zeros(self.n, dtype=int)
        self.k_prev = 0

    def polar_histogram(self, cells_xy, certainty):
        """cells_xy: (N,2) cell centers relative to the robot; certainty: (N,)"""
        h = np.zeros(self.n)
        d = np.hypot(cells_xy[:, 0], cells_xy[:, 1])
        d = np.maximum(d, 1e-6)
        beta = np.arctan2(cells_xy[:, 1], cells_xy[:, 0]) % (2 * np.pi)
        m = certainty**2 * np.maximum(self.a - self.b * d**2, 0.0)
        gamma = np.arcsin(np.clip(self.r_enl / d, 0.0, 1.0))
        for bi, gi, mi in zip(beta, gamma, m):
            lo = int(np.floor((bi - gi) / self.alpha))
            hi = int(np.floor((bi + gi) / self.alpha))
            for k in range(lo, hi + 1):
                h[k % self.n] += mi
        return h

    def binarize(self, h):
        hb = self.Hb_prev.copy()
        hb[h > self.tau_high] = 1
        hb[h < self.tau_low] = 0
        self.Hb_prev = hb
        return hb

    def valleys(self, hb):
        """Return list of (start, end) index tuples of free runs (circular)."""
        free = (hb == 0)
        if free.all():
            return [(0, self.n - 1)]
        start = int(np.argmax(~free))            # first blocked sector
        rolled = np.roll(free, -start)
        runs, i = [], 0
        while i < self.n:
            if rolled[i]:
                j = i
                while j + 1 < self.n and rolled[j + 1]:
                    j += 1
                runs.append(((i + start) % self.n, (j + start) % self.n))
                i = j + 1
            else:
                i += 1
        return runs

    @staticmethod
    def ang_diff(a, b, n):
        d = abs(a - b) % n
        return min(d, n - d)

    def candidates(self, valleys):
        cands = []
        for s, e in valleys:
            width = (e - s) % self.n + 1
            if width < self.s_max:                   # narrow valley: center
                cands.append((s + width // 2) % self.n)
            else:                                    # wide valley: both borders
                cands.append((s + self.s_max // 2) % self.n)
                cands.append((e - self.s_max // 2) % self.n)
        return cands

    def steer(self, cells_xy, certainty, k_target, k_heading):
        h = self.polar_histogram(cells_xy, certainty)
        hb = self.binarize(h)
        cands = self.candidates(self.valleys(hb))
        if not cands:
            return None                              # blocked: stop or replan
        cost = lambda c: (self.mu1 * self.ang_diff(c, k_target, self.n)
                          + self.mu2 * self.ang_diff(c, k_heading, self.n)
                          + self.mu3 * self.ang_diff(c, self.k_prev, self.n))
        best = min(cands, key=cost)
        self.k_prev = best
        return np.rad2deg(best * self.alpha)         # steering angle in degrees
```

**Output**

For an obstacle directly ahead and the goal straight ahead, the returned steering angle deviates to the side of the nearest wide-valley border, for example `35.0` degrees when the nearest free border is at sector 7 (7 x 5 degrees). Exact values depend on the parameters and the input certainty grid.

### Integration with ROS and AMR Stacks

- **Sensor input**: a 2D LiDAR `sensor_msgs/LaserScan` can populate the certainty grid directly by ray casting, or be binned into a polar histogram without a grid (direct-scan VFH variants).
- **Output**: steering direction plus speed mapped to `geometry_msgs/Twist` (linear $v$, angular $\omega$), often through a proportional heading controller.
- **Role in a navigation stack**: VFH commonly acts as the local planner beneath a global planner (for example, a grid-based A* or lattice planner supplying waypoints), or as a safety layer that modifies a nominal velocity command.
- **Existing implementations**: [Unverified] MATLAB Robotics System Toolbox includes a `controllerVFH` object, and various open-source ROS packages provide VFH/VFH+ local planners; check the current package maintenance status and license before adoption.

### Direct-Scan (Gridless) VFH Variant

For 2D LiDAR AMRs, the certainty grid can be skipped:

1. Convert each range $r_i$ at bearing $\theta_i$ into a point.
2. Apply enlargement $\gamma_i = \arcsin(r_{r+s}/r_i)$ for $r_i > r_{r+s}$.
3. Mark every sector within $\theta_i \pm \gamma_i$ as blocked if $r_i$ is below a range threshold (equivalent to a binary histogram).
4. Find free sectors, then pick the one that minimizes the cost function.

This variant is cheaper and lower-latency, but lacks the temporal averaging of a certainty grid, so it is more sensitive to single-scan noise and dynamic obstacles.

### Strengths and Limitations

**Strengths**

- Low computational cost; real-time on modest embedded hardware.
- Robust to sensor noise through certainty-grid averaging.
- Passes through narrow openings that defeat potential fields.
- Smooth trajectories through hysteresis and the previous-direction cost term.
- Straightforward mapping from histogram to steering command.

**Limitations**

- Local minima and dead ends (mitigated but not eliminated by VFH*).
- Assumes locally known or sensed obstacles; blind spots in the sensor field of view create unsafe gaps.
- Threshold and weight tuning is environment- and sensor-dependent.
- Original formulation is best matched to circular, differential-drive or car-like robots with a modeled turning radius; non-circular footprints require a conservative circumscribed radius or footprint-specific extensions.
- Dynamic obstacles are treated as static snapshots, so fast-moving agents may need velocity-obstacle style reasoning.
- No formal safety guarantee: VFH is a heuristic, so it should be combined with a certified safety layer (for example, a safety-rated LiDAR with protective fields) in deployed AMRs.

### Comparison with Other Local Planners

| Method | Basis | Handles kinematics | Local minima | Typical use |
| --- | --- | --- | --- | --- |
| Vector Field Histogram (VFH/VFH+) | Polar obstacle density, valley search | Turning radius masking (VFH+) | Susceptible | Reactive avoidance, unstructured indoor/outdoor |
| Potential Field | Attractive/repulsive forces | Weak | Frequent | Simple reactive control |
| Dynamic Window Approach (DWA) | Sampling in velocity space | Yes (velocity/acceleration limits) | Susceptible | Standard ROS local planner |
| Timed Elastic Band (TEB) | Trajectory optimization | Yes | Reduced | Smooth, constrained motion |
| Velocity Obstacles (VO/ORCA) | Velocity-space collision cones | Limited | Not applicable in same sense | Multi-agent, dynamic obstacles |
| Nearness Diagram (ND) | Situation-based navigation | Limited | Reduced in some cases | Cluttered environments |

### Extensions and Related Research

- **VFH+ with dynamic obstacle prediction**: augments the histogram with predicted obstacle motion. [Unverified] Specific published variants differ in formulation.
- **3D VFH / VFH3D**: extends histograms to spherical (azimuth-elevation) form for aerial and 3D-sensing robots. [Unverified] Implementation details vary between publications.
- **VFH with learned components**: uses learned traversability or cost maps as the histogram input. [Speculation] Such hybrids are an active area but are not standardized.
- **Sector-based 2D LiDAR safety**: histogram concepts appear in speed-and-separation monitoring, where free-sector width limits allowable speed.

### Safety Considerations for AMRs

- **Stopping distance**: the safety margin $d_s$ and active-window range must exceed the braking distance at $v_{max}$, which depends on payload and floor conditions.
- **Sensor coverage**: verify that the sensor field of view covers the robot's swept volume including rear and sides during turns, or restrict rotation in place.
- **Fail-safe behavior**: when no valley exists (`None` in the example), command a controlled stop and trigger replanning rather than choosing a default heading.
- **Latency budget**: total latency (sensing, grid update, histogram, control) should be bounded and monitored, since a delayed histogram reflects stale obstacle positions.
- **Independent safety layer**: rely on a certified safety controller for protective stopping, and treat VFH as a performance layer rather than the safety function. Behavior may vary by platform and configuration.

### Testing and Evaluation

- **Metrics**: collision count, minimum clearance, time to goal, path length, oscillation count (heading reversals), and success rate.
- **Scenarios**: narrow doorways, corridors, U-shaped traps, dense clutter, dynamic pedestrians, glass and reflective surfaces.
- **Ablations**: compare VFH, VFH+, and VFH* on the same scenarios to quantify the benefit of masking, hysteresis, and look-ahead.
- **Simulation first**: validate in Gazebo or similar with injected sensor noise, then confirm on hardware.

### Conclusion

Vector Field Histogram methods provide an efficient, sensor-driven approach to local obstacle avoidance by reducing obstacle information to a polar histogram and selecting free directions through valley analysis. VFH+ adds robot-size enlargement, hysteresis, dynamic masking, and a cost function, and VFH* adds look-ahead search to reduce dead-end failures. They suit AMRs that need fast reactive behavior with modest compute, but they remain heuristic local planners and work best paired with a global planner and an independent certified safety layer.

### Related Topics

- Virtual Force Field and artificial potential field methods
- Dynamic Window Approach (DWA) and velocity-space planning
- Timed Elastic Band (TEB) local planning
- Velocity Obstacles and ORCA for multi-agent avoidance
- Nearness Diagram and Smooth Nearness Diagram navigation
- Certainty grids and occupancy grid mapping
- Costmaps and inflation layers in ROS navigation
- Safety-rated LiDAR protective fields and speed-and-separation monitoring
- Local minima escape strategies and recovery behaviors
- 3D obstacle avoidance for aerial and legged robots
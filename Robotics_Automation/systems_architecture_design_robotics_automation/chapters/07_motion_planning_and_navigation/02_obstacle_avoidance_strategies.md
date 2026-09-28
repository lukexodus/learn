## Obstacle Avoidance Strategies


### Overview

Obstacle avoidance encompasses the algorithms and control strategies that enable a robot to detect and react to obstacles — static or dynamic — in real time, ensuring collision-free motion either as a standalone reactive layer or in conjunction with global path planning. Unlike global path planning, which typically assumes a largely known, static map computed ahead of time, obstacle avoidance strategies are often designed to operate at high frequency using live sensor data, handling obstacles that were unknown, moved, or appeared after the initial plan was computed.

**Key Points**

- Obstacle avoidance strategies are broadly categorized as **reactive** (local, sensor-driven, no global map required) or **deliberative/hybrid** (incorporating some map or planning knowledge alongside reactive correction).
- A robust navigation stack typically layers a global planner (see path planning algorithms) with a local reactive obstacle avoidance layer that handles discrepancies between the map and real-time sensor readings.
- Key evaluation criteria include: reactivity (computation time vs. required response time), local-minima susceptibility, dynamic obstacle handling, and smoothness of resulting motion.

### Reactive vs. Deliberative Approaches

**Reactive Approaches**

Operate directly on current sensor data (e.g., LiDAR scans, depth camera point clouds, proximity sensors) to compute an immediate avoidance response, with minimal or no persistent world model. They are computationally cheap and respond quickly to unexpected or dynamic obstacles, but are prone to local minima (getting stuck in configurations where all nearby directions appear blocked or equally unfavorable) since they lack global context.

**Deliberative/Hybrid Approaches**

Incorporate a map or planning layer, using obstacle avoidance to locally deviate from or refine a globally-planned path. These handle local minima better since the global plan provides overall direction, but require more computation and depend on map accuracy.

```mermaid
flowchart TD
    A[Navigation Stack] --> B[Global Planner<br/>A*, RRT*, PRM]
    A --> C[Local/Reactive Layer<br/>obstacle avoidance]
    B --> D[Global Path]
    D --> C
    C --> E[Sensor Data<br/>LiDAR, depth camera, sonar]
    C --> F[Real-time Motion Command]
```

### Potential Field Methods

Potential field methods model the robot's motion as if it were a particle moving under the influence of artificial force fields: an **attractive potential** pulls the robot toward the goal, while **repulsive potentials** push it away from obstacles. The robot moves in the direction of the negative gradient of the combined potential field.

**Attractive Potential**

$$U_{att}(\mathbf{q}) = \frac{1}{2} k_{att} \, \|\mathbf{q} - \mathbf{q}_{goal}\|^2$$

**Repulsive Potential** (active only within an influence distance $\rho_0$ of an obstacle)

$$U_{rep}(\mathbf{q}) =
\begin{cases}
\frac{1}{2} k_{rep} \left( \frac{1}{\rho(\mathbf{q})} - \frac{1}{\rho_0} \right)^2 & \text{if } \rho(\mathbf{q}) \leq \rho_0 \\
0 & \text{if } \rho(\mathbf{q}) > \rho_0
\end{cases}$$

where $\rho(\mathbf{q})$ is the distance to the nearest obstacle. The robot's commanded velocity direction follows:

$$\mathbf{F} = -\nabla U_{att}(\mathbf{q}) - \nabla U_{rep}(\mathbf{q})$$

**Key Points**

- Computationally very cheap, easy to implement, and naturally produces smooth trajectories in open space.
- **Local minima problem**: the combined field can have local minima away from the goal (e.g., in U-shaped or concave obstacle configurations), causing the robot to become stuck even though a valid path exists.
- **Oscillation**: in narrow passages or between closely-spaced obstacles, competing repulsive forces can cause oscillatory or unstable motion.
- Extensions such as **Navigation Functions** (harmonic potential functions specifically constructed to be free of local minima for certain obstacle topologies) address the local minima problem analytically but require more complex construction, generally impractical for arbitrary real-world obstacle configurations.

```python
def potential_field_force(q, q_goal, obstacles, k_att=1.0, k_rep=100.0, rho0=2.0):
    f_att = -k_att * (q - q_goal)
    f_rep = np.zeros_like(q)

    for obs in obstacles:
        diff = q - obs.center
        rho = np.linalg.norm(diff) - obs.radius
        if rho <= rho0 and rho > 1e-6:
            f_rep += k_rep * (1.0/rho - 1.0/rho0) * (1.0/rho**2) * (diff / np.linalg.norm(diff))

    return f_att + f_rep
```

### Vector Field Histogram (VFH / VFH+)

VFH is a reactive method designed for mobile robots using range sensor data, representing the local environment as a polar histogram of obstacle density around the robot, from which a clear, safe steering direction is selected.

**Algorithm Outline**

1. Build a 2D **certainty grid** (occupancy grid) from range sensor readings, accumulating confidence over time.
2. Map the certainty grid into a **polar histogram**, with each angular sector's value representing the obstacle density in that direction.
3. Identify **candidate valleys** — contiguous angular sectors with obstacle density below a threshold, representing traversable directions.
4. Select the candidate direction that best balances proximity to the goal heading with valley width/safety margins.

**VFH+ Extension**

Incorporates the robot's actual size, turning radius (non-holonomic constraints), and a two-stage cost function to select smoother, more dynamically-consistent headings than the original VFH.

**Key Points**

- Well suited to differential-drive and similar mobile robots navigating with 2D range sensors (e.g., LiDAR-based indoor robots).
- More robust to sensor noise than raw potential field methods, since the histogram naturally aggregates and smooths density information.
- [Inference] Like other purely local/reactive methods, VFH remains susceptible to getting trapped in dead-end or highly concave obstacle configurations without a higher-level global planning layer to provide overall directional guidance.

### Dynamic Window Approach (DWA)

DWA is a velocity-space reactive method that directly searches over the robot's feasible short-term velocity commands (linear and angular velocity for a differential-drive robot), evaluating each candidate for safety, goal progress, and smoothness, rather than computing a geometric avoidance direction first and converting to velocity afterward.

**Algorithm Outline**

1. Compute the **dynamic window**: the set of $(v, \omega)$ velocity pairs reachable within the next control cycle, given the robot's current velocity and acceleration limits.
2. Restrict to the subset of **admissible velocities**: pairs for which the robot could still stop (or avoid collision) before reaching the nearest obstacle along the resulting circular/curved trajectory.
3. For each admissible $(v, \omega)$, simulate the resulting short trajectory and score it using an objective function combining:

$$G(v, \omega) = \alpha \cdot \text{heading}(v,\omega) + \beta \cdot \text{dist}(v,\omega) + \gamma \cdot \text{velocity}(v,\omega)$$

- $\text{heading}$: alignment with the direction to the goal.
- $\text{dist}$: distance to the nearest obstacle along the simulated trajectory (larger is safer).
- $\text{velocity}$: forward velocity magnitude (favors faster, more efficient progress).

4. Execute the $(v, \omega)$ pair with the highest score for one control cycle, then repeat.

```mermaid
flowchart TD
    A[Current velocity + acceleration limits] --> B[Compute Dynamic Window<br/>reachable v, omega pairs]
    B --> C[Filter: Admissible velocities<br/>can stop before collision]
    C --> D[Simulate short trajectory<br/>for each candidate]
    D --> E[Score: heading + clearance + velocity]
    E --> F[Select best v, omega]
    F --> G[Execute for one control cycle]
    G --> A
```

**Key Points**

- Operates directly in velocity space, which naturally respects the robot's kinodynamic (acceleration/velocity limit) constraints, unlike pure potential-field or VFH approaches that reason primarily in position/direction space.
- Widely used in mobile robot navigation stacks (e.g., as the local planner layer in many ROS-based navigation systems) due to its balance of computational efficiency and dynamic feasibility.
- Susceptible to local minima in narrow or complex obstacle layouts, similar to other purely local/reactive approaches, and is standardly paired with a global planner that supplies an intermediate goal/heading to bias the local search.

### Velocity Obstacles (VO) and Reciprocal Velocity Obstacles (RVO)

Velocity Obstacles is a method specifically targeted at avoiding **moving** obstacles (including other mobile robots or pedestrians), by computing the set of the robot's velocities that would result in a future collision given the obstacle's current velocity, and selecting a velocity outside that set.

**Core Concept**

For a moving obstacle with velocity $\mathbf{v}_B$, the velocity obstacle $VO_{A|B}$ is the set of robot velocities $\mathbf{v}_A$ that would lead to a collision at some future time, computed by translating the geometric collision cone by $\mathbf{v}_B$. The robot selects any velocity outside $VO_{A|B}$ (and outside the union of VOs for all nearby obstacles) to guarantee collision avoidance assuming the obstacle maintains its current velocity.

**Reciprocal Velocity Obstacles (RVO / ORCA)**

Addresses the oscillation that occurs when two agents using plain VO both react simultaneously to each other (both assume the other stays on its current course, each swerves, potentially into a *new* collision). RVO has each agent take half the responsibility for avoidance, converging to smoother, non-oscillatory reciprocal avoidance. **Optimal Reciprocal Collision Avoidance (ORCA)** formalizes this as a linear-programming problem over half-plane velocity constraints per neighboring agent, enabling efficient real-time multi-agent avoidance.

**Key Points**

- Specifically designed for **dynamic obstacle avoidance among multiple moving agents**, distinguishing it from primarily static-obstacle-oriented methods (potential fields, VFH).
- Widely used in multi-robot systems, crowd/pedestrian simulation, and drone swarm collision avoidance.
- [Unverified] Performance in real deployments depends heavily on the accuracy of the assumption that neighboring agents' velocities are reliably observable/predictable in the short term; significant unpredictability in obstacle behavior (e.g., erratic pedestrian motion) can degrade the guarantees that hold under idealized VO assumptions.

### Elastic Bands / Timed Elastic Bands (TEB)

The elastic band approach represents a path as a deformable sequence of connected configurations ("bubbles" of free space around each waypoint) subject to internal contraction forces (keeping the path short and smooth) and external repulsive forces from obstacles (pushing the path away from newly detected obstacles), continuously deforming the initial global path to maintain local feasibility as the environment or sensor data updates.

**Timed Elastic Band (TEB)** extends this by explicitly incorporating time as an optimization variable, jointly optimizing path shape and velocity/timing along the path subject to kinodynamic constraints (max velocity, acceleration) and obstacle clearance — effectively merging local obstacle avoidance and trajectory generation into a single online optimization.

**Key Points**

- Formulated as a local optimization (often via a hyper-graph / least-squares solver) rather than a search or field-following method, allowing simultaneous consideration of multiple competing costs (path length, obstacle clearance, kinodynamic feasibility, time optimality).
- Well suited to non-holonomic robots since kinematic constraints can be embedded directly in the optimization's cost/constraint terms.
- Requires an initial path (typically from a global planner) to deform, making it inherently a hybrid deliberative-reactive method rather than a purely reactive one.

### Artificial Potential Field vs. Sampling-Based Local Replanning

An alternative to field-following or velocity-space search is to treat local obstacle avoidance as a fast, restricted-horizon instance of sampling-based planning:

- **Local RRT re-planning**: periodically re-run a short-horizon RRT (or RRT-Connect) from the robot's current state toward the next waypoint on the global path, incorporating newly sensed obstacles.
- **Receding Horizon / MPC-based avoidance**: formulate short-horizon trajectory optimization (see trajectory generation, kinodynamic planning) with obstacle-clearance constraints included directly in the optimization, re-solved at each control cycle.

**Key Points**

- These approaches generalize well to high-DOF systems (manipulators) where geometric field-based methods (potential fields, VFH) are less naturally applicable.
- [Inference] Computational cost is typically higher than DWA or potential-field methods since a full local optimization or search is re-solved at each cycle, so real-time feasibility depends on available compute and the required control-loop frequency for the specific platform.

### Comparative Summary

| Method | Obstacle Type | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Potential Fields | Static | Simple, cheap, smooth in open space | Local minima, oscillation in tight spaces |
| VFH / VFH+ | Static | Robust to sensor noise, mobile-robot-tailored | Local minima in concave layouts |
| DWA | Static + slow dynamic | Respects kinodynamic limits directly | Local minima; needs global planner pairing |
| Velocity Obstacles / RVO / ORCA | Dynamic (moving agents) | Explicit multi-agent collision guarantees | Assumes short-term velocity predictability |
| Elastic Bands / TEB | Static + dynamic | Joint path+time optimization, handles constraints | Needs initial path; optimization cost |
| Local re-planning (RRT/MPC) | Static + dynamic | Generalizes to high-DOF systems | Higher computational cost per cycle |

### Practical Applications

**Key Points**

- **Indoor mobile robots / AGVs**: DWA or TEB local planners are standard, layered beneath a global A*/D* Lite planner, forming the typical structure of ROS-based navigation stacks.
- **Multi-robot fleets and drone swarms**: ORCA-based approaches are standard for decentralized, real-time collision avoidance among many simultaneously moving agents without centralized coordination.
- **Manipulator arms in dynamic workspaces** (human-robot collaboration): potential-field or optimization-based (MPC/TEB-style) local avoidance is applied in joint space or task space to keep the arm's body clear of a moving human operator detected via vision or depth sensing.
- **Autonomous vehicles**: velocity-obstacle-style reasoning is commonly combined with predictive trajectory models of other vehicles/pedestrians, layered beneath a global route planner (e.g., Hybrid A* or lattice planners).

**Example**

A differential-drive mobile robot follows a global path computed by A* over a known floor-plan occupancy grid. During execution, a DWA local planner runs at 10 Hz, using live LiDAR data to select the $(v, \omega)$ command each cycle that best balances progress toward the next waypoint on the global path against the clearance to newly detected obstacles (e.g., a person walking through the corridor not present in the static map). If the DWA local planner repeatedly selects near-zero velocity commands over several cycles (indicating a local minimum, such as the person blocking the only viable path), the system falls back to triggering a global replan (e.g., via D* Lite) to find an alternate route.

**Next Steps / Related Topics**

- Path planning algorithms (A*, RRT, PRM) as the global planning layer typically paired with reactive avoidance
- Trajectory generation and kinodynamic constraints
- Sensor fusion and occupancy grid mapping for real-time obstacle detection
- Model Predictive Control (MPC) for integrated trajectory optimization and obstacle avoidance
- Multi-robot coordination and decentralized collision avoidance
- SLAM (Simultaneous Localization and Mapping) as the upstream source of the environment map used by avoidance layers
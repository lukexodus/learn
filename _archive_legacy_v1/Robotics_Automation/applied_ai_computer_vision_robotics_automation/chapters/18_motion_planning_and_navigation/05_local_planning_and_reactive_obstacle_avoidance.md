## Local Planning and Reactive Obstacle Avoidance


### Overview

Local planning operates within a short time/spatial horizon around the robot's current state, generating immediate, executable motion commands that respect kinodynamic constraints and react to sensed obstacles in real time. It sits below global path planning (which produces a coarse, potentially outdated route through the full map) and closes the gap between a static plan and a dynamic, partially observed environment. Reactive obstacle avoidance is the subset of local planning that responds directly to sensor input (LiDAR, depth cameras, sonar) with minimal or no reliance on a persistent map, prioritizing low latency over global optimality.

### Role in the Planning Stack

$$\text{Global Planner (map-level path)} \rightarrow \text{Local Planner (short-horizon, sensor-reactive)} \rightarrow \text{Controller (low-level tracking)}$$

The local planner typically re-plans at 5-50 Hz, consuming a rolling costmap or raw sensor returns, and outputs either a velocity command $(v, \omega)$ directly or a short trajectory segment for the controller to track. This separation allows the global planner to run slower (0.1-1 Hz) on a static or slowly-updated map while the local layer absorbs dynamic obstacles and sensor noise.

### Core Method Categories

#### 1. Dynamic Window Approach (DWA)

DWA searches directly in velocity space rather than configuration space. At each control cycle, it samples the set of achievable $(v, \omega)$ pairs reachable within the next timestep given the robot's acceleration limits (the "dynamic window"), simulates a short forward trajectory for each, and scores them.

**Admissible velocity set**:

$$V_a = \{(v, \omega) \mid v \leq \sqrt{2 \cdot d(v,\omega) \cdot \dot{v}_b}, \ \omega \leq \sqrt{2 \cdot d(v,\omega) \cdot \dot{\omega}_b}\}$$

where $d(v,\omega)$ is the distance to the nearest obstacle along the simulated arc and $\dot{v}_b$, $\dot{\omega}_b$ are braking decelerations, ensuring the robot can always stop before collision.

**Scoring function**:

$$G(v, \omega) = \alpha \cdot \text{heading}(v,\omega) + \beta \cdot \text{dist}(v,\omega) + \gamma \cdot \text{velocity}(v,\omega)$$

DWA is computationally cheap (pure forward simulation, no gradient computation) and widely used in differential-drive ground robots (e.g., ROS `nav2` DWB/TEB planners), but is myopic — it can get trapped in local minima like U-shaped obstacles because it only reasons over a short horizon.

#### 2. Timed Elastic Band (TEB)

Represents the local trajectory as a sequence of poses connected by time intervals, then optimizes the whole band via a hyper-graph of soft constraints (obstacle clearance, kinodynamic feasibility, path length, time optimality) solved with sparse nonlinear least-squares (g2o). Unlike DWA's single-step sampling, TEB continuously deforms an entire local trajectory, giving smoother paths and better handling of narrow passages, at higher computational cost.

#### 3. Velocity Obstacles (VO) and Reciprocal Velocity Obstacles (RVO)

Formulates avoidance geometrically: for a moving obstacle with velocity $v_B$, the Velocity Obstacle is the set of robot velocities that would result in a future collision:

$$VO_{A|B} = \{v_A \mid \exists t > 0 : (p_A + t v_A) \in (p_B + t v_B) \oplus D(r_A + r_B)\}$$

where $D(r)$ is a disc of radius $r$ (the combined robot/obstacle radius) and $\oplus$ is the Minkowski sum. The robot selects a velocity outside all $VO_{A|B}$ regions, closest to its preferred velocity.

**RVO / ORCA (Optimal Reciprocal Collision Avoidance)** extends this for multi-agent scenarios by assuming each agent takes half the responsibility for avoidance, preventing oscillation that occurs when two agents both react fully to each other. ORCA formulates a linear half-plane constraint per neighbor, solved as a low-dimensional linear program per timestep — this is the standard method in crowd simulation and multi-robot navigation (e.g., used in RVO2 library).

#### 4. Artificial Potential Fields (APF)

Treats the goal as an attractive potential and obstacles as repulsive potentials, with the robot moving along the negative gradient:

$$U(q) = U_{att}(q) + U_{rep}(q), \quad F(q) = -\nabla U(q)$$



$$U_{att}(q) = \frac{1}{2}k_{att} \| q - q_{goal} \|^2$$



$$U_{rep}(q) = \begin{cases} \frac{1}{2}k_{rep}\left(\frac{1}{\rho(q)} - \frac{1}{\rho_0}\right)^2 & \rho(q) \leq \rho_0 \\ 0 & \rho(q) > \rho_0 \end{cases}$$

APF is computationally trivial and reacts instantly to sensor updates, but suffers from local minima (the robot can get stuck where attractive and repulsive forces cancel) and oscillation in narrow corridors. Variants like Navigation Function potentials address local minima for specific workspace topologies at the cost of requiring more global geometric knowledge.

#### 5. Vector Field Histogram (VFH / VFH+)

Builds a polar histogram of obstacle density around the robot from range sensor data, identifies candidate "valleys" (gaps free of obstacles) in the histogram, and selects the valley closest to the goal direction, weighted by a cost balancing target alignment, current heading, and previous direction (for smoothness). VFH+ adds masking based on the robot's actual turning radius, improving feasibility for non-holonomic platforms.

#### 6. Learning-Based Reactive Avoidance

End-to-end or hybrid policies trained via imitation learning or reinforcement learning map raw sensor observations (LiDAR scans, depth images) directly to velocity commands, implicitly learning avoidance behavior. Approaches range from behavior cloning on expert demonstrations to deep RL (e.g., PPO/SAC on simulated LiDAR observations with collision penalty rewards) and socially-aware variants incorporating pedestrian trajectory prediction. These methods can generalize to complex, unstructured interactions (crowds) that are hard to hand-engineer, but carry weaker safety guarantees and require careful sim-to-real transfer validation. [Inference — generalization and safety margins are policy- and training-distribution-dependent]

### Comparative Table

| Method | Search Space | Handles Dynamic Obstacles | Local Minima Risk | Computational Cost |
| --- | --- | --- | --- | --- |
| DWA | Velocity space | Limited (reactive only) | High (U-shapes) | Very low |
| TEB | Pose-time trajectory | Yes (via replanning) | Moderate | Moderate |
| VO/RVO/ORCA | Velocity space, geometric | Yes (designed for it) | Low (multi-agent aware) | Low |
| APF | Configuration space, gradient | Yes (reactive) | High | Very low |
| VFH/VFH+ | Polar obstacle histogram | Moderate | Moderate | Low |
| Learning-based | Sensor-to-action mapping | Yes (if trained on it) | Data-dependent | Low at inference, high to train |

### Handling the Local Minima Problem

Pure reactive methods (APF, basic DWA) can stall in concave obstacle configurations. Standard mitigations:

- **Hybrid architectures**: use a global planner (A*, D* Lite) to produce waypoints that bias the local planner out of traps.
- **Random escape behaviors**: inject randomized perturbation when the robot is detected as stuck (velocity near zero for N cycles).
- **Follow-the-gap method**: explicitly steer toward the widest free gap in a LiDAR scan when the direct path is blocked, avoiding potential-field cancellation.

### Illustration: Local Planning Loop (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.box { fill: #eef7ee; stroke: #276749; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #276749; stroke-width: 2; marker-end: url(#ah2); fill: none; }
\</style\>
<text x="270" y="20" class="title">Local Planning Loop (svg_diagram)</text>
<rect x="20" y="60" width="150" height="55" class="box" />
<text x="30" y="83" class="txt">Sensor Input</text>
<text x="30" y="100" class="txt">(LiDAR / depth)</text>
<rect x="210" y="60" width="150" height="55" class="box" />
<text x="220" y="83" class="txt">Local Costmap</text>
<text x="220" y="100" class="txt">Update</text>
<rect x="400" y="60" width="180" height="55" class="box" />
<text x="410" y="83" class="txt">Candidate Generation</text>
<text x="410" y="100" class="txt">(velocity samples / band)</text>
<rect x="620" y="60" width="150" height="55" class="box" />
<text x="630" y="83" class="txt">Scoring / Cost</text>
<text x="630" y="100" class="txt">Evaluation</text>
<rect x="400" y="180" width="180" height="55" class="box" />
<text x="410" y="203" class="txt">Selected Command</text>
<text x="410" y="220" class="txt">(v, ω) to controller</text>
<rect x="210" y="180" width="150" height="55" class="box" />
<text x="220" y="203" class="txt">Global Plan</text>
<text x="220" y="220" class="txt">Bias / Waypoint</text>
<path d="M170 87 H210" class="arrow" />
<path d="M360 87 H400" class="arrow" />
<path d="M580 87 H620" class="arrow" />
<path d="M695 115 V145 H490 V180" class="arrow" />
<path d="M400 207 H360" class="arrow" />
<path d="M285 180 V150 H490 V115" class="arrow" />
</svg>

### Mermaid Diagram: Reactive Avoidance Decision Logic

```mermaid
flowchart TD
    A[New sensor scan] --> B{Obstacle within safety margin?}
    B -->|No| C[Continue global-path-tracking velocity]
    B -->|Yes| D{Multi-agent / moving obstacles?}
    D -->|Yes| E[Velocity Obstacles / ORCA]
    D -->|No, static clutter| F{Narrow passage or dense clutter?}
    F -->|Yes| G[Timed Elastic Band re-optimization]
    F -->|No| H[DWA velocity sampling or VFH+]
    E --> I[Publish command to controller]
    G --> I
    H --> I
    C --> I
    I --> J{Robot stalled / stuck?}
    J -->|Yes| K[Trigger escape/recovery behavior]
    J -->|No| A
```

### Practical Example: DWA on a Differential-Drive Robot

**Scenario**: Robot with max linear velocity 0.5 m/s, max angular velocity 1.0 rad/s, acceleration limits 0.2 m/s² and 1.5 rad/s², moving toward a goal with a static obstacle 1.2 m ahead.

1. **Sample velocities**: discretize $(v, \omega)$ within the dynamic window, e.g., $v \in \{0.3, 0.4, 0.5\}$, $\omega \in \{-0.5, 0, 0.5\}$.
2. **Forward-simulate** each pair for a 1-2 second horizon at the control rate, producing candidate short arcs.
3. **Prune inadmissible** trajectories: any arc intersecting the obstacle inflation radius, or where braking distance exceeds obstacle clearance, is discarded.
4. **Score remaining candidates** using the weighted sum of heading alignment to goal, clearance from obstacles, and forward velocity (to discourage unnecessary stopping).
5. **Execute** the highest-scoring $(v, \omega)$ for one control cycle, then repeat with updated sensor data.

This produces smooth, collision-free local motion but requires a properly tuned costmap inflation radius and scoring weights $(\alpha, \beta, \gamma)$ — poorly tuned weights are a common source of oscillatory or overly conservative behavior. [Inference — tuning sensitivity varies by platform and sensor noise characteristics]

### Common Pitfalls

- **Local minima entrapment**: pure reactive methods (APF, myopic DWA) can stall in concave/U-shaped obstacle geometries without global-plan biasing.
- **Reciprocal dance/oscillation**: in multi-agent settings, naive VO (without the reciprocal assumption of RVO/ORCA) can cause both agents to oscillate as each fully reacts to the other.
- **Sensor noise sensitivity**: APF and raw VFH histograms are sensitive to spurious returns; costmap inflation and temporal filtering are standard mitigations.
- **Horizon mismatch**: too short a prediction horizon in DWA/TEB can miss fast-approaching dynamic obstacles; too long increases computational cost and sensitivity to prediction error.

### Related Topics

- Global path planning algorithms (A*, D* Lite, RRT*) and their interface with local planners
- Costmap construction and obstacle inflation in occupancy-grid navigation stacks
- Multi-robot and crowd navigation with social-force and prediction-aware models
- Model Predictive Control as a unifying framework for local trajectory tracking
- Sensor fusion for dynamic obstacle detection and velocity estimation
- Sim-to-real transfer for learning-based local navigation policies
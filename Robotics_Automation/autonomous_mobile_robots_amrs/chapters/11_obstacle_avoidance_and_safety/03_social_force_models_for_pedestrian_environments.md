## Social Force Models for Pedestrian Environments


The **Social Force Model (SFM)** is a physics-inspired framework that describes pedestrian motion as the result of superposed "forces" that represent motivations and environmental influences rather than literal physical forces. Originally proposed by Helbing and Molnár (1995) for crowd simulation, it has since been adapted for Autonomous Mobile Robot (AMR) navigation in human-populated spaces such as hospitals, airports, warehouses with human pickers, and retail floors. In an AMR context, SFM serves two roles: (1) **predicting** how nearby humans will move, and (2) **generating** robot motion that is socially compliant, legible, and safe.

### 1. Core Concepts

**Key Points**

- Each agent (pedestrian or robot) is treated as a particle with mass $m_i$, position $\mathbf{r}_i$, and velocity $\mathbf{v}_i$.
- Behavior emerges from a sum of a *driving force* (goal attraction) and *repulsive/interaction forces* (other agents, obstacles).
- Forces are "social" in the sense that they model psychological discomfort and intent, not contact mechanics (contact forces are added only in high-density regimes).
- The model is continuous, reactive, and computationally light: complexity is roughly $O(N^2)$ per step for $N$ agents (reducible with spatial partitioning).
- SFM is *reactive* by nature: it does not plan globally and can produce local minima and oscillations, so it is normally layered under or beside a global planner.

### 2. Mathematical Formulation

The acceleration of pedestrian $i$ follows Newtonian dynamics:

$$m_i \frac{d\mathbf{v}_i}{dt} = \mathbf{F}_i^{\text{goal}} + \sum_{j \neq i} \mathbf{F}_{ij}^{\text{social}} + \sum_{w \in W} \mathbf{F}_{iw}^{\text{obs}} + \boldsymbol{\xi}_i$$

where $W$ is the set of walls/obstacles and $\boldsymbol{\xi}_i$ is an optional stochastic fluctuation term (modeling random deviations).

#### 2.1 Driving (Goal Attraction) Force

Pedestrians relax their velocity toward a desired velocity $v_i^0 \mathbf{e}_i$ with relaxation time $\tau_i$:

$$\mathbf{F}_i^{\text{goal}} = m_i \frac{v_i^0 \mathbf{e}_i - \mathbf{v}_i}{\tau_i}, \qquad \mathbf{e}_i = \frac{\mathbf{g}_i - \mathbf{r}_i}{\lVert \mathbf{g}_i - \mathbf{r}_i \rVert}$$

Here $\mathbf{g}_i$ is the current sub-goal (waypoint). Typical human values: $v^0 \approx 1.34\ \text{m/s}$, $\tau \approx 0.5\ \text{s}$ (values vary by study and population).

#### 2.2 Pedestrian–Pedestrian Repulsion (Helbing–Molnár Form)

The classic exponential form:

$$\mathbf{F}_{ij}^{\text{social}} = A_i \exp\!\left(\frac{r_{ij} - d_{ij}}{B_i}\right)\mathbf{n}_{ij}$$

- $d_{ij} = \lVert \mathbf{r}_i - \mathbf{r}_j \rVert$: center-to-center distance
- $r_{ij} = r_i + r_j$: sum of agent radii
- $\mathbf{n}_{ij} = (\mathbf{r}_i - \mathbf{r}_j)/d_{ij}$: unit vector pointing from $j$ to $i$
- $A_i$: interaction strength (N), $B_i$: interaction range (m)

#### 2.3 Anisotropic (Field-of-View) Weighting

Humans react more strongly to what is in front of them. The force is scaled by:

$$w(\varphi_{ij}) = \lambda_i + (1 - \lambda_i)\frac{1 + \cos\varphi_{ij}}{2}$$

where $\varphi_{ij}$ is the angle between the heading of $i$ and the direction to $j$, and $\lambda_i \in [0,1]$ controls anisotropy ($\lambda = 1$ gives an isotropic model).

#### 2.4 Physical Contact Forces (Dense Crowds)

For overlapping agents ($d_{ij} < r_{ij}$), the granular-flow terms are added:

$$\mathbf{F}_{ij}^{\text{contact}} = k\, g(r_{ij} - d_{ij})\,\mathbf{n}_{ij} + \kappa\, g(r_{ij} - d_{ij})\,(\Delta v_{ji}^{t})\,\mathbf{t}_{ij}$$

where $g(x) = x$ for $x > 0$ and $0$ otherwise, $k$ is the body compression stiffness, $\kappa$ is the sliding friction coefficient, $\mathbf{t}_{ij}$ is the tangential unit vector, and $\Delta v_{ji}^{t}$ is the tangential velocity difference. For AMRs, this regime should generally be **avoided by design**, since contact with humans is a safety violation.

#### 2.5 Obstacle (Wall) Repulsion

$$\mathbf{F}_{iw}^{\text{obs}} = A_w \exp\!\left(\frac{r_i - d_{iw}}{B_w}\right)\mathbf{n}_{iw}$$

where $d_{iw}$ is the distance to the nearest point on obstacle $w$ and $\mathbf{n}_{iw}$ points away from the obstacle.

### 3. Typical Parameter Ranges

| Parameter | Symbol | Typical Range | Notes |
| --- | --- | --- | --- |
| Desired speed | $v^0$ | 1.0–1.5 m/s | AMRs are often capped lower (0.5–1.2 m/s) in shared spaces |
| Relaxation time | $\tau$ | 0.3–0.8 s | Smaller means more aggressive goal tracking |
| Interaction strength | $A$ | 1–5 N (original: ~2000 N in some formulations) | Highly formulation-dependent |
| Interaction range | $B$ | 0.08–0.5 m | Larger gives earlier, gentler avoidance |
| Agent radius | $r$ | 0.2–0.3 m (human) | For robots, use the circumscribed radius plus safety margin |
| Anisotropy | $\lambda$ | 0.1–0.75 | [Inference] Calibration-dependent; not universal |

Parameter values reported in the literature differ substantially between studies, datasets, and unit conventions; always recalibrate for the target environment.

### 4. Architecture in an AMR Stack

```mermaid
flowchart LR
    A[Global Planner<br/>waypoints] --> B[Sub-goal Selector]
    C[Perception<br/>LiDAR / Camera] --> D[Human Detection<br/>and Tracking]
    D --> E[State Estimation<br/>position, velocity]
    E --> F[Social Force<br/>Computation]
    B --> F
    G[Static Map / Costmap] --> F
    F --> H[Force-to-Velocity<br/>Conversion]
    H --> I[Safety Filter<br/>speed limits, e-stop]
    I --> J[Motor Controller]
```

**Key Points**

- The global planner supplies waypoints; SFM handles local, reactive behavior.
- Tracked human states (position, velocity) feed the repulsive terms.
- A **safety filter** must sit downstream of SFM because SFM alone provides no formal collision-avoidance guarantee.

### 5. Adapting SFM for Robots

#### 5.1 Force-to-Command Conversion

SFM outputs an acceleration/force in the plane. Differential-drive and many other AMRs are non-holonomic, so the resultant force vector must be mapped into $(v, \omega)$ commands.

Given total force $\mathbf{F}$ and current heading $\theta$:

$$v_{\text{cmd}} = \text{clip}\big(\mathbf{v}_{\text{curr}}\cdot\hat{\mathbf{h}} + \tfrac{\mathbf{F}\cdot\hat{\mathbf{h}}}{m}\Delta t,\ 0,\ v_{\max}\big), \qquad \omega_{\text{cmd}} = k_\theta\,\text{wrap}(\theta_F - \theta)$$

where $\hat{\mathbf{h}} = (\cos\theta, \sin\theta)$ and $\theta_F = \text{atan2}(F_y, F_x)$. It is common practice to reduce $v_{\text{cmd}}$ when the heading error is large so the robot turns before translating.

#### 5.2 Robot-Specific Considerations

- **Footprint:** Use a conservative radius or multi-circle approximation of the robot body.
- **Actuation limits:** Clamp acceleration and jerk to what the drivetrain and payload permit.
- **Asymmetry:** Robots can afford larger $B$ (more conservative personal space) than humans do among themselves.
- **Legibility:** Humans should be able to infer the robot's intent; smooth, early lateral offsets are preferable to late, sharp swerves.
- **Proxemics:** Personal-space parameters can be linked to Hall's proxemic zones (intimate <0.45 m, personal 0.45–1.2 m, social 1.2–3.6 m), though cultural and contextual variation is significant.

### 6. Extended Models

#### 6.1 Extended Social Force Model (ESFM) for Robots (Ferrer et al.)

Adds explicit terms for group and task-specific behavior, including a force toward accompanying a person (for guide or follow tasks) and a robot-specific social interaction term. It was used in the "Social-Aware Robot Navigation" line of work and demonstrated on urban-robot platforms.

#### 6.2 Group-Aware SFM (Moussaïd et al.)

Introduces group cohesion forces in three parts:

- **Visual attraction** toward group members outside the field of view
- **Attraction** toward the group's center of mass
- **Repulsion** between members to maintain intra-group spacing

Robots should treat detected groups (families, colleagues walking together) as a single entity and avoid passing *between* members.

#### 6.3 Velocity-Dependent and Predictive Variants

Zanlungo et al. proposed a formulation where repulsion depends on the **predicted time to closest approach** rather than only current distance. The interaction force uses relative velocity to anticipate collisions:

$$\mathbf{F}_{ij} = -\nabla_{\mathbf{d}_{ij}}\, U\!\big(d_{ij}(t^*)\big), \qquad t^* = -\frac{\mathbf{d}_{ij}\cdot\Delta\mathbf{v}_{ij}}{\lVert\Delta\mathbf{v}_{ij}\rVert^2}$$

This yields earlier, more human-like avoidance at higher relative speeds (this is a simplified rendering; refer to the original paper for the exact potential).

#### 6.4 Learned and Hybrid Models

- **Parameter learning:** Fit $A, B, \lambda, \tau$ from trajectory datasets (e.g., ETH/UCY, Stanford Drone) via least squares or Bayesian inference.
- **Social-LSTM / Social-GAN family:** Learned alternatives that use "social pooling" instead of hand-designed forces. SFM often serves as a baseline or an interpretable prior.
- **SFM + RL:** Use SFM forces as inputs or as a shaping reward, combining interpretability with adaptive behavior.

### 7. Implementation Example

**Example**

A minimal Python implementation of an SFM-based local controller for a robot in a crowd:

```python
import numpy as np

class SocialForceController:
    def __init__(self, v0=1.0, tau=0.5, A=2.0, B=0.3,
                 lam=0.3, robot_radius=0.35, human_radius=0.25,
                 A_wall=5.0, B_wall=0.2, v_max=1.0, w_max=1.5):
        self.v0, self.tau = v0, tau
        self.A, self.B, self.lam = A, B, lam
        self.rr, self.hr = robot_radius, human_radius
        self.A_w, self.B_w = A_wall, B_wall
        self.v_max, self.w_max = v_max, w_max

    def goal_force(self, pos, vel, goal):
        e = goal - pos
        dist = np.linalg.norm(e)
        if dist < 1e-6:
            return np.zeros(2)
        e /= dist
        return (self.v0 * e - vel) / self.tau  # per unit mass

    def social_force(self, pos, heading_vec, humans):
        F = np.zeros(2)
        for h_pos in humans:
            d_vec = pos - h_pos
            d = np.linalg.norm(d_vec)
            if d < 1e-6:
                continue
            n = d_vec / d
            r_sum = self.rr + self.hr
            # Anisotropic weight: angle between heading and direction to human
            cos_phi = np.dot(heading_vec, -n)
            w = self.lam + (1 - self.lam) * (1 + cos_phi) / 2
            F += w * self.A * np.exp((r_sum - d) / self.B) * n
        return F

    def obstacle_force(self, pos, obstacle_points):
        F = np.zeros(2)
        for o in obstacle_points:
            d_vec = pos - o
            d = np.linalg.norm(d_vec)
            if d < 1e-6:
                continue
            n = d_vec / d
            F += self.A_w * np.exp((self.rr - d) / self.B_w) * n
        return F

    def compute_cmd(self, pos, theta, vel, goal, humans, obstacles, dt=0.1):
        heading = np.array([np.cos(theta), np.sin(theta)])
        F = (self.goal_force(pos, vel, goal)
             + self.social_force(pos, heading, humans)
             + self.obstacle_force(pos, obstacles))

        # Integrate to a desired velocity vector (unit mass)
        v_des = vel + F * dt
        speed = np.linalg.norm(v_des)
        if speed > self.v_max:
            v_des *= self.v_max / speed

        # Map to unicycle commands
        theta_des = np.arctan2(v_des[1], v_des[0])
        err = np.arctan2(np.sin(theta_des - theta), np.cos(theta_des - theta))
        w = np.clip(2.0 * err, -self.w_max, self.w_max)
        v = np.linalg.norm(v_des) * max(0.0, np.cos(err))  # slow down when misaligned
        return v, w
```

**Output**

For a robot at the origin heading toward a goal at $(5, 0)$ with a pedestrian at $(2, 0.3)$ approaching, the controller yields a modest positive-$y$-opposed lateral push (away from the pedestrian) and a reduced forward speed, producing a smooth lateral offset. Exact numerical values depend on the parameters chosen and are not universal.

### 8. Pedestrian Prediction Using SFM

SFM can forward-simulate tracked humans to estimate short-horizon trajectories:

1. Estimate each human's goal (e.g., from heading, map-based destinations, or Bayesian goal inference).
2. Simulate SFM dynamics for $N$ steps with the robot's planned motion included as an agent.
3. Use the predicted paths to evaluate candidate robot trajectories (e.g., in a sampling-based planner or MPC cost).

**Key Points**

- Prediction accuracy degrades with horizon length (commonly reliable only for ~2–4 s) [Inference].
- Goal misestimation is the dominant error source.
- Including the robot in the simulation captures reciprocal avoidance (humans react to the robot).

### 9. Integration Patterns

| Pattern | Description | Trade-off |
| --- | --- | --- |
| **Pure SFM local planner** | SFM output directly drives velocity commands | Simple and smooth, but prone to local minima and no guarantees |
| **SFM as costmap layer** | Convert social force/personal-space fields into a social costmap layer (e.g., Gaussian costs around humans, asymmetric in front) | Works with existing planners (DWA, TEB, MPPI), but loses dynamic reciprocity |
| **SFM + MPC** | Use SFM to predict humans within an MPC rollout | Handles constraints explicitly; higher compute |
| **SFM as simulator** | Generate synthetic crowds for testing or RL training | Realism limited to SFM assumptions |
| **SFM + safety supervisor** | SFM proposes; a formally verified layer (e.g., control barrier functions, speed-and-separation monitoring) can override | Adds guarantees at a cost of conservatism |

### 10. Safety Considerations

**Key Points**

- **SFM is not a safety mechanism by itself.** It produces socially plausible motion but provides no bounded-collision guarantee. A separate certified safety layer (protective LiDAR fields, speed-and-separation monitoring per ISO 3691-4 / ISO 13482-style requirements, hardware e-stops) must remain independent of the SFM logic. Applicable standards and their scope depend on the robot type and jurisdiction.
- **Stopping distance vs. interaction range:** Ensure the effective repulsion begins beyond the robot's worst-case braking distance $d_{\text{stop}} = v^2/(2a_{\max}) + v\,t_{\text{latency}}$.
- **Force saturation:** Exponentially growing repulsion can produce extreme accelerations at close range; clip forces and rate-limit commands.
- **Oscillation and deadlock:** Symmetric encounters (head-on in a corridor) can cause "reciprocal dance" or freezing; add small lateral bias (e.g., a right-hand passing convention) or symmetry-breaking noise.
- **Sensor uncertainty:** Inflate human radii by tracking covariance to account for localization noise.
- **Vulnerable populations:** Children, wheelchair users, and people with visual impairments may not follow SFM-typical behavior; use larger margins and lower speeds in such environments.
- **Behavior may vary** with sensor configuration, tracking quality, crowd density, and platform dynamics; validate through staged testing.

### 11. Common Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Robot freezes in dense crowd | Repulsive forces balance goal force | "Freezing robot" recovery: gradually reduce interaction strength, or replan globally |
| Oscillation in corridors | Symmetric repulsion from both walls | Add damping, lateral bias, or hysteresis in force direction |
| Overly timid behavior | $A$/$B$ too large | Calibrate against human-human passing distances |
| Aggressive cut-ins | $\lambda$ too small or ignoring relative velocity | Use velocity-dependent (predictive) repulsion |
| Local minima near U-shaped obstacles | Purely reactive nature | Pair with global path planner and sub-goal updates |
| Jerky commands | Noisy tracked velocities | Low-pass filter human velocity estimates; smooth output commands |

### 12. Calibration and Evaluation

#### 12.1 Calibration

- **Data sources:** Public trajectory datasets (ETH, UCY, ATC shopping-mall, Edinburgh Informatics Forum) or site-specific tracking data.
- **Objective:** Minimize error between simulated and observed trajectories, e.g.,

$$\min_{\theta}\ \frac{1}{N}\sum_{i=1}^{N}\frac{1}{T}\sum_{t=1}^{T}\lVert \mathbf{r}_i^{\text{obs}}(t) - \mathbf{r}_i^{\text{sim}}(t;\theta)\rVert^2, \qquad \theta = \{A, B, \lambda, \tau, v^0\}$$

- **Methods:** Nelder–Mead, genetic algorithms, CMA-ES, or Bayesian optimization (the objective is generally non-convex).

#### 12.2 Evaluation Metrics

- **Safety:** Minimum human–robot distance, number of personal-space intrusions (<0.45 m), collision count, time-to-collision distribution
- **Efficiency:** Path length ratio, time to goal, average speed
- **Comfort/Social:** Path irregularity, jerk, heading-change rate, proximity-weighted discomfort
- **Human perception:** Questionnaires (e.g., Godspeed, perceived safety scales) in user studies

### 13. Simulation and Tooling

- **Simulators:** Pedestrian-simulation packages such as PedSim / `pedsim_ros` (ROS), CrowdNav-style Python environments, and Gazebo-based human actors. Package availability and maintenance status vary; verify current repositories before adopting.
- **ROS integration:** SFM commonly runs as a local planner plugin or a standalone node subscribing to tracked-person messages (e.g., `spencer_tracking_msgs`, `people_msgs`) and publishing `geometry_msgs/Twist`.
- **Testing progression:** Synthetic crowd sim → recorded-trajectory replay → controlled lab trials with instrumented participants → supervised field deployment.

### 14. Limitations

- Assumes agents are homogeneous particles; ignores gaze, gestures, and explicit communication.
- Cultural and contextual norms (e.g., passing side) are not inherently represented.
- Parameters are context-dependent; transfer across environments is imperfect.
- No inherent guarantees on collision-free or deadlock-free behavior.
- Struggles with highly structured flows (queues, turnstiles) without additional rules.
- [Speculation] Scaling to very large heterogeneous fleets of AMRs in mixed human traffic may require hybrid approaches that combine SFM with explicit multi-agent coordination.

### 15. Conclusion

**Conclusion**

Social force models offer a compact, interpretable, and computationally inexpensive way to represent how humans move through shared spaces and to generate socially compliant robot behavior. Their strength lies in producing smooth, human-like avoidance and in serving as a predictive model for nearby pedestrians. Their weaknesses (local minima, lack of formal guarantees, parameter sensitivity) mean that in production AMRs they are best used as one component within a layered architecture: a global planner for topology, SFM (or SFM-derived costs) for socially aware local behavior, and an independent certified safety layer for hard guarantees.

**Related Topics**

- Dynamic Window Approach (DWA) and Timed Elastic Band (TEB) with social costmap layers
- Velocity Obstacles, Reciprocal Velocity Obstacles (RVO), and ORCA
- Control Barrier Functions for human-aware collision avoidance
- Human trajectory prediction (Social-LSTM, Social-GAN, Trajectron++)
- Proxemics and social costmap design
- Deep reinforcement learning for crowd navigation (CADRL, SARL, CrowdNav)
- Speed-and-separation monitoring and functional safety standards for AMRs
- Group detection and group-aware navigation
- Human-aware motion planning with MPC and MPPI
- Pedestrian simulation and evaluation benchmarks (e.g., SocNav, CrowdBot)
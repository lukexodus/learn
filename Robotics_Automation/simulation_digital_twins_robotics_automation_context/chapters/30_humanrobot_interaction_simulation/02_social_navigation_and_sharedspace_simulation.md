## Social navigation and shared-space simulation


### Conceptual Foundations

Social navigation is the subfield of mobile robotics concerned with planning and executing robot motion through spaces that are actively occupied and used by humans — corridors, doorways, lobbies, sidewalks, warehouses with foot traffic — where the robot must not only avoid collisions but move in a manner that humans perceive as predictable, comfortable, and appropriately polite. Shared-space simulation is the computational testbed used to develop and evaluate these behaviors before deployment: a simulated environment populated by pedestrian agents (human models), static/dynamic obstacles, and one or more robot agents, all interacting under some model of motion and social convention.

The central technical challenge distinguishing social navigation from generic multi-agent motion planning is that "success" is not purely geometric. A trajectory that is collision-free and time-optimal can still be socially unacceptable — cutting through a conversing group, passing too closely, oscillating indecisively at a doorway, or violating an implicit right-of-way norm. Simulation frameworks in this domain must therefore jointly model:

1. **Kinodynamics** — the physical motion constraints of both pedestrians and robots.
2. **Interaction dynamics** — how agents influence each other's trajectories (repulsion, attraction, group cohesion, right-of-way).
3. **Social/normative signals** — proxemics, gaze, gesture, and culturally-specific passing conventions that a policy must learn or respect.
4. **Evaluation metrics** — quantifiable proxies for qualities like "comfort" and "legibility" that are otherwise subjective.

### Human Motion Models Used in Simulation

**Social Force Model (SFM).** Introduced by Helbing and Molnár, SFM treats each pedestrian as a point mass subject to a sum of virtual forces: an attractive force toward the goal, repulsive forces from other agents and obstacles, and optionally group-cohesion forces. The canonical repulsive interaction term between agents $i$ and $j$ is commonly expressed as:

$$f_{ij} = A_i \exp\left(\frac{r_{ij} - d_{ij}}{B_i}\right) \hat{n}_{ij}$$

where $d_{ij}$ is inter-agent distance, $r_{ij}$ is the sum of agents' body radii, and $A_i, B_i$ are interaction-strength and interaction-range parameters. SFM is computationally cheap and remains a standard baseline pedestrian model in simulators such as HuNavSim.

**Optimal Reciprocal Collision Avoidance (ORCA/RVO2).** A velocity-obstacle-based method in which each agent computes a half-plane of permitted velocities that guarantees reciprocal collision avoidance with neighbors, assuming all agents apply the same rule. ORCA is widely used for crowd simulation because it produces smooth, provably collision-free trajectories for large agent counts, though it does not natively encode social politeness norms — it is a *safety* model, not a *social* model, and is frequently layered underneath a social-cost term.

**Data-driven / learned trajectory models.** Social-GAN (Gupta et al., CVPR 2018) and successor architectures use recurrent encoders combined with adversarial or diffusion-based generators to produce multi-modal, socially plausible pedestrian trajectory forecasts conditioned on scene history. Trace-and-Pace and related trajectory-diffusion approaches extend this to controllable, guided pedestrian animation for simulation population. These models are typically used to *populate* a simulator with realistic background pedestrians, or as the prediction component feeding a robot's planner. Text-guided synthesis of crowd animation and grounded pedestrian simulation via natural language are active 2024–2026 research directions for generating pedestrian behavior from high-level descriptions. [arxiv](https://arxiv.org/pdf/2606.25504)

**Group-aware extensions.** Real pedestrian crowds are not composed of independent individuals; they contain walking groups (families, colleagues) that maintain internal formation (side-by-side, V-shape) while collectively avoiding others. Moussaïd et al.'s work on social-group walking behavior is the standard reference model extended into most modern SFM-based simulators to prevent robots from "splitting" a group as if it were empty space — a frequently-cited social navigation failure mode.

### Simulation Frameworks and Benchmarks

| Framework | Fidelity | Agent Model | Interface | Notes |
| --- | --- | --- | --- | --- |
| SocialGym / SocialGym 2.0 | 2D lightweight | Configurable (SFM, ORCA, learned) | OpenAI Gym / PettingZoo MARL, ROS messaging | Designed to abstract away perception and focus explicitly on the social navigation action-selection problem, trading 3D fidelity for training throughput. Version 2.0 models multiple autonomous agents across doorways, hallways, intersections, and roundabouts using multi-agent reinforcement learning, and is distributed as a Docker container with a Python interface. |
| HuNavSim / HuNavSim 2.0 | ROS 2-integrated | SFM-based pedestrian agents | ROS 2 | An extended ROS 2 human-navigation simulator for injecting configurable pedestrian behavior into existing robot navigation stacks (e.g., Nav2). |
| Arena / Arena 5.0 | Photorealistic 3D, ROS 2 | Mixed pedestrian models | ROS 2 | A photorealistic ROS 2 simulation framework built specifically for developing and benchmarking social navigation. |
| SONG | Photorealistic (3D Gaussian Splatting) | Scene-reconstructed | — | A 2026-era platform using 3D Gaussian Splatting to reconstruct real environments photorealistically for social navigation benchmarking, reflecting a shift toward neural-rendering-based simulation fidelity. |
| SEAN 2.0 | 3D, Unity-based | Scripted/formalized social situations | Unity | Formalizes and generates specific social situations (e.g., doorway negotiation, hallway passing) as discrete testable scenarios rather than open crowds. |
| SocNavBench | Grounded/robot-in-the-loop | Real pedestrian trajectory replay | — | A grounded testing framework that replays real captured pedestrian trajectories to evaluate a robot's policy under realistic distributions rather than purely synthetic agents. |
| Menge / MengeROS | 2D/3D crowd simulation | Configurable (ORCA, SFM, others) | ROS | General-purpose crowd simulator adapted for autonomous robot navigation research. |

[Inference] The trajectory visible from SocialGym (2021) toward Arena 5.0 and SONG (2025–2026) reflects a broader field shift from lightweight abstracted 2D benchmarks toward photorealistic, sensor-realistic simulation, driven by the need to co-train perception and social planning rather than treat them as separable problems.

### Proxemics and Comfort Modeling

Robot motion planners for shared spaces commonly encode Hall's proxemic zones (intimate, personal, social, public distance) as soft cost potentials rather than hard constraints, since human comfort distance is context- and velocity-dependent. A typical asymmetric personal-space cost function extends the isotropic SFM repulsion into an ellipse elongated in the direction of gaze/motion, reflecting that pedestrians tolerate closer lateral passing than frontal approach:

$$C(\mathbf{p}) = \exp\left(-\frac{x'^2}{2\sigma_h^2} - \frac{y'^2}{2\sigma_s^2}\right)$$

where $x', y'$ are position offsets rotated into the pedestrian's heading frame and $\sigma_h > \sigma_s$ encodes the forward-elongated, side-compressed comfort ellipse. This cost is added to a planner's objective (e.g., inside an MPC cost function or as a potential field layer in a costmap) so that the robot naturally biases trajectories away from personal-space intrusion without hard-coding rule-based detours.

### Simulation Architecture Pattern

A typical shared-space simulation stack layers as follows:

```mermaid
flowchart TD
    A[Scenario / Map Generator] --> B[Pedestrian Agent Pool]
    A --> C[Static Obstacle Layer]
    B --> D[Human Motion Model: SFM / ORCA / Learned]
    D --> E[Perception Simulation Layer]
    C --> E
    E --> F[Robot Navigation Stack Under Test]
    F --> G[Social Cost Evaluation / Proxemic Costmap]
    G --> H[Action Execution]
    H --> D
    H --> I[Metrics Logger]
    I --> J[Benchmark Report: Success Rate, Comfort, Legibility]
```

The feedback loop from `Action Execution` back into the `Human Motion Model` is what distinguishes true social simulation from open-loop pedestrian playback: reciprocal models (ORCA, SFM) require pedestrian agents to react to the robot's actual trajectory, not a scripted path, or the benchmark will overstate policy safety.

### Evaluation Metrics

Social navigation simulators cannot rely on navigation success rate and path length alone. Standard evaluation dimensions, following the survey work on socially-aware robot navigation evaluation, include:

- **Safety**: minimum distance to pedestrians, number of personal-space intrusions, collision rate.
- **Comfort**: aggregate proxemic cost, jerk/smoothness of the robot's trajectory (abrupt motion is read as unpredictable even if collision-free).
- **Naturalness/Legibility**: similarity of robot trajectory to human trajectory distributions in the same scenario (often measured via distributional distance metrics against captured human data).
- **Efficiency**: time-to-goal and path-length ratio relative to an unobstructed baseline, since excessive social caution that stalls the robot is itself a failure mode.
- **Social-norm compliance**: scenario-specific checks such as correct-side passing, group non-intrusion, and doorway/intersection yielding order.

[Inference] No single metric in current literature is treated as sufficient in isolation; published benchmarks (SocialGym, SocNavBench) generally report a vector of these metrics rather than a single scalar score, since optimizing safety or efficiency alone tends to degrade comfort or legibility.

### Practical Example — Minimal SFM-Reactive Pedestrian in a Gym-Style Environment

```python
import numpy as np

class SocialForcePedestrian:
    def __init__(self, position, goal, radius=0.3, A=2000.0, B=0.08, tau=0.5):
        self.p = np.array(position, dtype=float)
        self.v = np.zeros(2)
        self.goal = np.array(goal, dtype=float)
        self.radius = radius
        self.A, self.B, self.tau = A, B, tau
        self.v_desired = 1.3  # m/s, average human walking speed

    def driving_force(self):
        direction = self.goal - self.p
        dist = np.linalg.norm(direction) + 1e-6
        e_goal = direction / dist
        return (self.v_desired * e_goal - self.v) / self.tau

    def repulsive_force(self, other_p, other_radius):
        diff = self.p - other_p
        d_ij = np.linalg.norm(diff) + 1e-6
        n_ij = diff / d_ij
        r_ij = self.radius + other_radius
        return self.A * np.exp((r_ij - d_ij) / self.B) * n_ij

    def step(self, neighbors, dt=0.05):
        force = self.driving_force()
        for (other_p, other_r) in neighbors:
            force += self.repulsive_force(other_p, other_r)
        self.v += force * dt
        speed = np.linalg.norm(self.v)
        if speed > self.v_desired * 1.3:  # cap overshoot
            self.v = self.v / speed * self.v_desired * 1.3
        self.p += self.v * dt
```

This minimal integrator advances a pedestrian one Euler step per call using goal-attraction plus pairwise exponential repulsion; a full simulator wraps many such agents (and the robot, treated as a special agent with kinematic constraints and a policy instead of SFM forces) inside a shared timestep loop, feeding relative poses to each agent's `neighbors` list every tick.

### Proxemic Comfort Zone (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 320">
<title>Proxemic Comfort Zone (svg_diagram)</title>
<rect x="0" y="0" width="480" height="320" fill="#ffffff" />
<ellipse cx="240" cy="180" rx="180" ry="60" fill="#fde2e2" stroke="#c0392b" stroke-width="1.5" />
<ellipse cx="240" cy="180" rx="120" ry="42" fill="#fdebd0" stroke="#e67e22" stroke-width="1.5" />
<ellipse cx="240" cy="180" rx="60" ry="24" fill="#eafaf1" stroke="#27ae60" stroke-width="1.5" />
<circle cx="240" cy="180" r="8" fill="#2c3e50" />
<line x1="240" y1="180" x2="240" y2="120" stroke="#2c3e50" stroke-width="2" marker-end="url(#arrow)" />
<text x="240" y="200" font-size="11" text-anchor="middle" fill="#2c3e50">Pedestrian (heading up)</text>
<text x="240" y="163" font-size="11" text-anchor="middle" fill="#1e8449">Personal</text>
<text x="130" y="163" font-size="11" text-anchor="middle" fill="#af601a">Social</text>
<text x="60" y="163" font-size="11" text-anchor="middle" fill="#922b21">Public</text>
</svg>

### Common Failure Modes in Simulated Social Navigation

- **The freezing robot problem**: a robot planner treats dense, mutually-reactive pedestrians as unpredictable dynamic obstacles and finds no admissible action, stalling indefinitely — a well-documented failure of naive collision-avoidance planners in dense crowd simulation.
- **Group-splitting**: the robot threads a gap between members of a walking group, geometrically valid but socially disruptive; requires explicit group detection/cohesion modeling in the pedestrian layer.
- **Reciprocal-assumption mismatch**: if the simulated pedestrians use ORCA (which assumes all agents reciprocally avoid) but the robot policy does not reciprocate, pedestrians in simulation behave unrealistically compliant, producing over-optimistic benchmark results that do not transfer to real deployment where humans are only partially reciprocal. [Inference] This sim-to-real gap is frequently cited as a reason benchmarks like SocNavBench emphasize replaying real captured trajectories rather than pure ORCA-driven crowds.

**Related Topics:**

- Social Force Model tuning and parameter identification from real pedestrian trajectory datasets
- Model Predictive Control with proxemic cost functions for local social planning
- Multi-agent reinforcement learning reward shaping for social compliance
- Crowd navigation with attention-based interaction graphs (deep RL approaches)
- Sim-to-real transfer for socially-aware navigation policies
- Doorway and intersection negotiation as a formal game-theoretic interaction problem
- Gaze and non-verbal signaling models for robot legibility
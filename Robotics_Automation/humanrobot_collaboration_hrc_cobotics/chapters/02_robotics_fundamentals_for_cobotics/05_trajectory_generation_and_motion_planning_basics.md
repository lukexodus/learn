## Trajectory Generation and Motion Planning Basics

### Overview

Motion planning determines *what path* a robot should take to accomplish a task while avoiding obstacles and respecting constraints; trajectory generation determines *how that path is traversed over time* — the specific position, velocity, and acceleration profile at each instant. Together, these form the pipeline that converts a high-level task goal into the joint commands a robot controller executes. In collaborative contexts, both stages carry additional constraints not present in traditional caged automation: predictability, smoothness, and speed/force limits driven by human proximity.

### Path Planning vs. Trajectory Generation

- **Path planning**: Computes a geometric sequence of configurations (in joint space or Cartesian space) connecting a start and goal, typically while avoiding obstacles, without specifying timing.
- **Trajectory generation**: Takes a path (or directly generates a time-parameterized motion) and assigns velocity and acceleration profiles at each point, subject to kinematic (velocity, acceleration, jerk) and dynamic (torque) limits.

Some planning approaches compute these jointly (directly producing a time-parameterized trajectory), while others treat them as sequential stages — a geometric path followed by separate time-parameterization.

### Path Planning Approaches

- **Sampling-based planners**: Algorithms such as **Rapidly-exploring Random Trees (RRT)** and **Probabilistic Roadmaps (PRM)** randomly sample the configuration space, building a graph or tree of feasible connections between sampled points, and are well suited to high-dimensional configuration spaces (many-DOF arms) with complex obstacle geometry where explicit geometric planning becomes computationally intractable. Variants such as **RRT*** provide asymptotic optimality (the solution improves toward optimal as more samples are added) at higher computational cost than the original RRT.
- **Grid-based/graph-search planners**: Algorithms such as **A*** and **Dijkstra's algorithm**, applied over a discretized configuration space, guarantee optimality with respect to the discretization but scale poorly with configuration-space dimensionality (the "curse of dimensionality"), making them more practical for lower-DOF or task-space planning than for full high-DOF joint-space search.
- **Potential field methods**: Model the goal as an attractive potential and obstacles as repulsive potentials, with the robot's motion following the resulting gradient; computationally efficient and suitable for real-time reactive planning, but prone to local minima where attractive and repulsive forces cancel, trapping the planner before reaching the goal.
- **Optimization-based planners**: Formulate the path as a trajectory optimization problem (e.g., minimizing a cost functional subject to collision-avoidance and dynamic constraints), producing smooth, often locally optimal paths; methods such as **CHOMP** (Covariant Hamiltonian Optimization for Motion Planning) and **TrajOpt** fall in this category.

### Trajectory Generation Techniques

- **Point-to-point interpolation**: Simple schemes connecting waypoints with polynomial (cubic, quintic) or trapezoidal velocity profiles in joint space, providing smooth, predictable motion between discrete points without necessarily following a specific Cartesian path shape.
- **Trapezoidal velocity profiles**: A widely used trajectory shape with constant acceleration, constant velocity (cruise), and constant deceleration phases — simple to compute and respecting velocity/acceleration limits, though with a discontinuous acceleration profile (infinite jerk at phase transitions) that can produce mechanical vibration or jerky motion.
- **S-curve (jerk-limited) profiles**: Extend the trapezoidal profile by also bounding jerk (rate of change of acceleration), producing smoother motion with continuous acceleration — [Inference] generally preferred in collaborative contexts specifically because abrupt acceleration changes near a human are both a comfort/predictability concern and a mechanical stress factor.
- **Polynomial and spline-based trajectories**: Cubic or quintic polynomials (or splines composed of multiple polynomial segments) fitted through waypoints, providing continuous velocity and acceleration (and, for quintic polynomials, continuous jerk at boundaries) throughout the trajectory.
- **Time-optimal trajectory generation**: Computes the fastest feasible trajectory along a given geometric path subject to joint velocity, acceleration, and torque limits — relevant for maximizing cycle time efficiency once a safe path has already been established.

### Diagram: Motion Planning Pipeline

```mermaid
flowchart LR
    Task["Task Goal<br/>(start pose, target pose)"] --> PathPlan["Path Planning<br/>(RRT, PRM, A*, CHOMP)"]
    PathPlan --> Path["Geometric Path<br/>(sequence of configurations)"]
    Path --> TrajGen["Trajectory Generation<br/>(velocity/accel/jerk profiling)"]
    TrajGen --> Traj["Time-Parameterized Trajectory<br/>q(t), q̇(t), q̈(t)"]
    Traj --> Controller["Robot Controller<br/>(inverse dynamics, torque commands)"]

    Obstacles["Obstacle/Human<br/>position data"] -.constrains.-> PathPlan
    Limits["Joint velocity/accel/<br/>jerk/torque limits"] -.constrains.-> TrajGen
    SafetyZone["Dynamic safety zone<br/>(SSM)"] -.constrains.-> TrajGen
```

### Collaborative-Specific Motion Planning Considerations

- **Predictability over pure optimality**: [Inference] In collaborative contexts, a trajectory that is smooth and legible to a nearby human — following intuitive, consistent paths — is often preferred over a mathematically optimal but erratic-looking path, since human collaborators rely partly on motion predictability to anticipate robot behavior and maintain trust and safe positioning.
- **Dynamic replanning for human presence**: Rather than treating obstacles as static, collaborative motion planning increasingly incorporates dynamically tracked human position (from perception systems) as a moving constraint, requiring real-time or near-real-time replanning as the human moves through or near the workspace — connecting directly to Speed and Separation Monitoring architectures.
- **Speed scaling as a planning-adjacent safety layer**: Many collaborative systems do not replan the geometric path in response to human proximity but instead scale the trajectory's time parameterization (slowing or pausing along the same path) as separation distance decreases — a computationally simpler and more predictable approach than full path replanning.
- **Jerk limiting for both safety and comfort**: Beyond mechanical smoothness, jerk-limited (S-curve) profiles reduce the abruptness of any motion a nearby human might perceive, which [Inference] likely contributes to perceived safety and comfort even when the underlying force-limiting safety function does not itself depend on jerk.
- **Redundancy-aware planning**: For kinematically redundant (7-DOF) collaborative arms, motion planning can exploit null-space freedom to bias the arm's elbow configuration away from a human operator's position while executing an otherwise unchanged end-effector trajectory — a capability specific to redundant manipulators and directly relevant to collaborative safety.

### Practical Example: Trapezoidal vs. S-Curve Profile Comparison

For a single-joint point-to-point move of angular distance $\Delta\theta$ with velocity limit $v_{max}$ and acceleration limit $a_{max}$:

- A **trapezoidal profile** reaches $v_{max}$ via constant acceleration $a_{max}$, cruises, then decelerates at $-a_{max}$ — total time depends on whether $\Delta\theta$ is large enough to reach a cruise phase.
- An **S-curve profile** with the same $v_{max}$ and $a_{max}$ but bounded jerk $j_{max}$ takes measurably longer to complete the same move (due to the added acceleration ramp phases), but eliminates the instantaneous acceleration discontinuities present at the trapezoidal profile's phase transitions — a direct time-versus-smoothness trade-off that collaborative applications often resolve in favor of smoothness.

### Key Points

- Path planning (finding a feasible geometric route) and trajectory generation (time-parameterizing that route within kinematic/dynamic limits) are conceptually distinct stages, though some methods compute them jointly.
- Sampling-based planners (RRT, PRM) dominate high-DOF collision-aware planning; grid-based search and potential fields remain useful in lower-dimensional or reactive contexts, each with distinct trade-offs in optimality, completeness, and computational cost.
- Jerk-limited (S-curve) trajectory profiles are broadly preferred over simple trapezoidal profiles in collaborative applications for both mechanical smoothness and the predictability/comfort benefits of avoiding abrupt acceleration changes near humans.
- Collaborative motion planning increasingly incorporates dynamic human position as a real-time constraint, often implemented as trajectory time-scaling (speed reduction) along a fixed path rather than full geometric replanning, for computational and predictability reasons.

### Related Topics

- Degrees of Freedom and Workspace Analysis
- Redundant Manipulators and Null-Space Control
- Speed and Separation Monitoring (SSM)
- Anticipatory and Predictive Control Strategies
- Offline Programming and Simulation Environments
- Collaborative Assembly Sequencing
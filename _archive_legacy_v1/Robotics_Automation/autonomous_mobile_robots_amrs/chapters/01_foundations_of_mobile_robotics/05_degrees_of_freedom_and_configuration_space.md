## Degrees of Freedom and Configuration Space


### Degrees of Freedom (DOF): Definition

The **degrees of freedom** of a mechanical system is the minimum number of independent parameters required to fully specify its position and orientation (its *configuration*). For a rigid body moving freely in 3D space, this is 6 DOF: three translational (x, y, z) and three rotational (roll, pitch, yaw). A mobile robot's *actual* DOF is generally constrained below this by its physical construction and the ground/environment it moves through.

**Key Points**

- DOF is a property of the *configuration space*, not directly of the number of actuators — a robot can have more actuated joints than DOF (redundancy) or fewer independently *controllable* DOF than its total DOF (underactuation), discussed below.
- For planar (2D) ground robots — the overwhelming majority of indoor AMRs — the full configuration is described by 3 DOF: $(x, y, \theta)$, position in the plane plus heading.

### Configuration Space (C-space)

The **configuration space**, denoted $\mathcal{C}$, is the space of all possible configurations (poses) a robot can take, treating the robot as a single point in this abstracted space regardless of its physical shape. This is a foundational concept for motion planning: rather than planning a path for an extended physical robot body through 2D/3D workspace while checking for collisions against every obstacle surface, motion planning algorithms transform the problem into finding a path for a *point* through C-space, where obstacles have been correspondingly "grown" (via the **Minkowski sum**) to account for robot geometry.

For a planar mobile robot: $\mathcal{C} = \mathbb{R}^2 \times SO(2)$ — the Cartesian plane crossed with the space of 2D rotations (the circle group).

**Example**

A rectangular mobile robot navigating among rectangular obstacles: instead of checking whether any point on the robot's rectangular footprint intersects any obstacle at every candidate pose, the obstacle boundaries are expanded outward by the robot's half-width/half-length (the Minkowski sum of the obstacle with the robot's reflected footprint), after which the robot can be treated as a dimensionless point — this is precisely the operational justification for the "inflated" obstacle regions ("inflation radius") used in costmap-based planners such as ROS's `move_base`.

```mermaid
flowchart LR
    A[Workspace: robot with physical extent + obstacles] --> B[Minkowski sum: inflate obstacles by robot footprint]
    B --> C[Configuration space: robot treated as a point]
    C --> D[Path planning algorithm operates in C-space]
```

### Holonomic vs. Non-Holonomic Constraints

This distinction is central to mobile robot kinematics and directly determines which motions are instantaneously achievable, independent of the robot's total DOF.

**Holonomic Systems**

- The number of *controllable* DOF equals the total DOF of the configuration space; the robot can move instantaneously in any direction within its configuration space.
- Example: an omnidirectional (mecanum-wheeled) robot can translate in any planar direction and rotate simultaneously and independently — its 3 configuration DOF $(x, y, \theta)$ are all independently and instantaneously controllable.

**Non-Holonomic Systems**

- The system is subject to constraints on *velocity* (differential/kinematic constraints) that are not reducible to constraints on position alone — meaning the number of controllable DOF at any instant is strictly less than the total configuration space DOF, even though the robot can eventually reach any configuration given enough maneuvering.
- Example: a differential-drive or Ackermann-steered robot cannot instantaneously move sideways (it has no lateral wheel-slip degree of freedom); reaching a laterally offset target requires a curved or multi-step maneuver (analogous to parallel parking), even though its full configuration space is still $(x, y, \theta)$.

The canonical non-holonomic constraint for a differential-drive or bicycle-model robot is expressed as a **Pfaffian constraint** on velocity:

$$\dot{y}\cos\theta - \dot{x}\sin\theta = 0$$

This states that the robot's instantaneous velocity component perpendicular to its heading is always zero — it cannot slide sideways — while $x$, $y$, and $\theta$ themselves remain unconstrained and jointly reachable over time.

**Key Points**

- Non-holonomic constraints do not reduce the *dimension* of the reachable configuration space (a car can still reach any $(x, y, \theta)$ given enough space to maneuver) — they constrain the *feasible velocity directions* at each instant, which is why motion planning for non-holonomic robots requires kinematically feasible path/trajectory generation (e.g., Dubins paths, Reeds-Shepp curves) rather than straight-line interpolation in C-space.
- This distinction directly determines planner choice: holonomic robots can use simpler planners that ignore heading-change cost, while non-holonomic robots require planners that respect minimum turning radius and heading-dependent feasibility (e.g., **Hybrid A*** augments grid-based A* search with a continuous, kinematically feasible motion model).

```mermaid
flowchart TD
    A[Mobile Robot DOF Classification (svg_diagram)] --> B[Holonomic]
    A --> C[Non-Holonomic]
    B --> B1[Omnidirectional/mecanum: instantaneous motion in any direction]
    C --> C1[Differential drive: cannot move laterally without maneuvering]
    C --> C2[Ackermann/car-like: constrained by minimum turning radius]
```

### Underactuation

A related but distinct concept: a system is **underactuated** if it has fewer independent actuators (control inputs) than total DOF. This is common in legged and aerial robots.

- Example: a quadrotor (aerial robot) has 6 DOF (3 translational, 3 rotational) but only 4 independent actuators (rotor speeds), making it underactuated — it cannot, for instance, translate horizontally without first tilting (coupling rotational and translational motion).
- [Inference] Underactuation generally increases control design complexity, since achieving a desired trajectory in the unactuated DOF requires exploiting coupling dynamics between actuated and unactuated states rather than direct independent control, though the specific control approach (e.g., feedback linearization, differential flatness) depends on the system's particular dynamics.

**Key Points**

- Underactuation and non-holonomicity are related but not identical concepts: non-holonomic constraints are *velocity-level* constraints that may exist even in fully-actuated systems (e.g., a car has one actuator per wheel pair but is non-holonomic due to the rolling-without-slipping constraint), whereas underactuation specifically refers to having fewer control inputs than DOF.

### Practical Implications for Motion Planning

**Example**

Path planning for a differential-drive AMR (3 DOF, non-holonomic) versus an omnidirectional AMR (3 DOF, holonomic) operating in the identical warehouse layout will produce visibly different trajectories: the differential-drive robot's planner must generate paths respecting a minimum turning radius and may require reversing or executing multi-point turns in tight corners, while the omnidirectional robot's planner can generate paths that translate directly toward a target regardless of the robot's current heading, since heading and position are decoupled.

**Conclusion**

Degrees of freedom and configuration space provide the mathematical vocabulary connecting a robot's physical construction to what motion planning algorithms must account for; the holonomic/non-holonomic distinction in particular is the single most consequential classification for selecting an appropriate path and trajectory planning algorithm for a given mobile robot platform.

**Related Topics**

- Minkowski sum and obstacle inflation in costmap-based planning
- Dubins paths and Reeds-Shepp curves for non-holonomic path planning
- Hybrid A* and other kinematically-constrained planners
- Differential flatness in underactuated system control
- Kinematic vs. dynamic motion models
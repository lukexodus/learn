## Global and Local Planners


### Overview

Nav2 splits path planning into two distinct problems handled by separate pluggable algorithms: **global planning**, which computes a full route from the robot's current pose to a goal across the entire known map, and **local planning/control**, which determines the immediate velocity commands needed to follow that route while reacting to obstacles the global plan could not have anticipated. This split directly parallels the `global_costmap`/`local_costmap` division covered previously, and both planner types are implemented as swappable plugins under the `nav2_core` interface.

### Why Two Separate Planning Problems

```mermaid
flowchart TD
    A[Goal Pose] --> B["Global Planner<br/>(planner_server)"]
    B -->|Full path using global_costmap| C["Computed Path<br/>(sequence of poses)"]
    C --> D["Local Planner/Controller<br/>(controller_server)"]
    D -->|Velocity commands using local_costmap| E["/cmd_vel"]
    E --> F[Robot Base]
    F -->|New sensor data| G[local_costmap updates]
    G -.->|reactive replanning window| D
```

**Key Points**

- A global planner operating over the full map at full resolution on every control cycle would be computationally prohibitive at the update rates needed for smooth robot motion; splitting the problem allows the expensive, less time-critical full-map planning to run at a lower rate (or only when needed) while the local controller runs at a high, real-time rate on a much smaller, cheaper-to-process costmap.
- The global plan is a *reference*, not a rigid commitment — because it is computed against a snapshot of the `global_costmap` that may not reflect newly-appeared obstacles, the local controller's job includes reacting to discrepancies between the planned path and current reality, not merely tracking the path blindly.

### Global Planners

Global planners compute a path from start to goal by searching or optimizing over the `global_costmap`, treating the environment as effectively static for the duration of that single planning call.

| Plugin | Algorithm | Characteristics |
| --- | --- | --- |
| `NavfnPlanner` | Dijkstra / A* based grid search (`navfn`, ported from ROS1) | Fast, well-tested, produces grid-aligned paths that may need smoothing |
| `SmacPlanner2D` | A* on a 2D grid with configurable heuristics | Similar use case to NavFn with more tunable search behavior |
| `SmacPlannerHybrid` | Hybrid-A* incorporating robot kinematics (turning radius constraints) | Produces kinematically feasible paths for non-holonomic robots (e.g., car-like or Ackermann-steered platforms) directly, rather than requiring post-hoc smoothing |
| `ThetaStarPlanner` | Any-angle path search (Theta*) | Produces more direct, less grid-aligned paths than standard grid-based A*/Dijkstra without needing a separate smoothing pass |

```yaml
planner_server:
  ros__parameters:
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "nav2_navfn_planner::NavfnPlanner"
      tolerance: 0.5
      use_astar: false
```

**Key Points**

- Grid-based planners (`NavfnPlanner`, `SmacPlanner2D`) inherently produce paths constrained to move along grid cell boundaries/diagonals, which is why a downstream **smoother** (see below) is commonly applied for holonomic robots, whereas `SmacPlannerHybrid` builds kinematic feasibility directly into the search itself, which is generally the more appropriate choice for non-holonomic platforms where an infeasible turning radius in the raw plan cannot simply be smoothed away without changing the path's validity.
- `tolerance` defines how close to the exact goal pose a plan must terminate to be considered successful — a nonzero tolerance allows planning to succeed even when the exact requested goal pose is not perfectly reachable (e.g., sits fractionally inside costmap-inflated space), which is standard practice since exact goal poses supplied by upstream systems are not always perfectly validated against the current costmap.

### Path Smoothing

Because raw grid-based planner output can be jagged or unnecessarily grid-aligned, the `smoother_server` applies a post-processing pass to produce a more continuous, dynamically feasible path before it reaches the controller:

```yaml
smoother_server:
  ros__parameters:
    smoother_plugins: ["simple_smoother"]
    simple_smoother:
      plugin: "nav2_smoother::SimpleSmoother"
      tolerance: 1.0e-10
```

**Key Points**

- Smoothing operates strictly on the geometric path and does not itself perform collision checking against the costmap independently of the planner's own output — a smoother is generally expected to preserve the original plan's validity rather than introduce new collisions, but this depends on the specific smoother's implementation and the tightness of the space it is smoothing through.

### Local Planners (Controllers)

The `controller_server` hosts the local planning/control algorithm, which converts the global path (plus live local costmap data) into actual velocity commands published to `/cmd_vel`, executing at a much higher rate than global planning and directly responsible for both path-following accuracy and reactive obstacle avoidance.

| Plugin | Algorithm | Characteristics |
| --- | --- | --- |
| `DWBLocalPlanner` (`dwb_controller`) | Dynamic Window Approach — samples feasible velocity commands within the robot's dynamic constraints, scores each via configurable critics (path alignment, obstacle proximity, goal progress), selects the best | Highly configurable via pluggable trajectory-scoring critics; mature and widely used default |
| `RegulatedPurePursuitController` | Pure pursuit path tracking with added velocity regulation near obstacles/curvature | Simpler geometric tracking approach; commonly favored for its predictable, smooth path-following behavior |
| `MPPIController` (Model Predictive Path Integral) | Sampling-based model-predictive control, optimizing over many simulated future rollouts per cycle | More computationally intensive; capable of more sophisticated obstacle-aware and dynamically-constrained behavior than simpler geometric trackers |

```mermaid
flowchart LR
    A[Global Path] --> B["Local Controller<br/>(DWB/RPP/MPPI)"]
    C[local_costmap] --> B
    D[Current Robot Velocity/Pose] --> B
    B --> E{Sample/Evaluate<br/>candidate trajectories}
    E --> F["Best trajectory -> /cmd_vel"]
```

**Key Points**

- DWB's critic-based scoring architecture — where obstacle avoidance, path alignment, goal heading, and other objectives are each independently pluggable and weighted critics — makes it the most configurable option for fine-tuning specific behavioral tradeoffs, at the cost of a larger and more complex parameter surface than simpler geometric trackers like pure pursuit.
- `[Inference]` MPPI's sampling-based rollout approach generally provides more sophisticated handling of dynamic obstacles and complex kinematic constraints than DWB's discretized velocity-space search or RPP's purely geometric tracking, but at correspondingly higher computational cost per control cycle — the appropriate choice depends on available onboard compute relative to the complexity of the navigation scenario.
- Regardless of which local controller is selected, it consumes the `local_costmap` (not the `global_costmap`) for its own obstacle-awareness, following the same rationale for the global/local costmap split covered previously: the controller needs fast-updating, immediate-vicinity data to react to obstacles the global plan's older snapshot could not have known about.

### Velocity Smoothing

After the controller produces a velocity command, the `velocity_smoother` applies an additional pass ensuring commands respect the robot's acceleration limits before reaching the base controller — a distinct concern from path smoothing, operating on the velocity command stream in real time rather than on the geometric path:

```yaml
velocity_smoother:
  ros__parameters:
    max_velocity: [0.5, 0.0, 2.0]
    max_accel: [2.5, 0.0, 3.2]
```

**Key Points**

- Without velocity smoothing, a controller that computes an abrupt velocity change between consecutive cycles (e.g., due to a sudden obstacle appearance or a discontinuity in trajectory scoring) could command a jump the robot's actual motors cannot physically achieve — the velocity smoother enforces that commanded transitions stay within the physically realizable acceleration envelope regardless of what the controller itself computed.

### Choosing Between Planner/Controller Combinations

| Scenario | Reasonable Starting Choice |
| --- | --- |
| Holonomic robot, simple environment | `NavfnPlanner` + `DWBLocalPlanner`, with `simple_smoother` |
| Non-holonomic (car-like/Ackermann) robot | `SmacPlannerHybrid` (kinematically feasible plans), paired with `RegulatedPurePursuitController` |
| Environment with significant dynamic obstacles | `MPPIController` for its more sophisticated reactive rollout evaluation |
| Predictable, smooth tracking prioritized over reactive sophistication | `RegulatedPurePursuitController` |

**Key Points**

- `[Inference]` These are reasonable starting points rather than fixed rules — actual performance depends heavily on the specific robot's kinematics, the environment's obstacle density and dynamism, and available onboard compute, and Nav2's plugin architecture is specifically designed to make swapping between these combinations low-cost for empirical comparison on a given platform.

**Related Topics**

- Nav2 Architecture Overview
- Costmaps and Costmap Layers
- Recovery Behaviors and Behavior Trees
- IMU Integration and Sensor Fusion (odometry/localization inputs to control)
- Broadcasting and Listening to Transforms
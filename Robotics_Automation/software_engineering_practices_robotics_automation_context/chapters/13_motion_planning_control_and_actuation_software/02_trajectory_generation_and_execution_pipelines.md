## Trajectory Generation and Execution Pipelines


### Overview

Trajectory generation and execution pipelines transform a desired motion goal — a target pose, a planned path, or a sequence of waypoints — into a time-parameterized sequence of position, velocity, and acceleration setpoints that a motion controller can execute smoothly and safely. This process bridges the gap between path planning (determining *where* the robot should go, generally without regard to timing or dynamics) and the low-level motion control interface (discussed separately) that ultimately drives actuators. This topic covers trajectory representation, generation algorithms, execution architecture, and runtime monitoring considerations.

### Path Planning vs. Trajectory Generation: A Key Distinction

- **Key Points**
  - A **path** is a geometric sequence of positions/poses without an associated notion of time or velocity — the output of many planning algorithms (e.g., RRT, A*, or a manually specified waypoint sequence).
  - A **trajectory** adds a time parameterization to a path, specifying not just where the robot should be but when, along with associated velocity and acceleration profiles — this is what a motion controller actually needs to execute smooth motion.
  - Trajectory generation is the process of converting a path (or a direct goal specification) into this time-parameterized form while respecting the robot's kinodynamic constraints (velocity, acceleration, jerk limits) — a step frequently distinct from the path planning algorithm itself, and implemented as a separate pipeline stage.

### Trajectory Generation Pipeline Architecture

```mermaid
flowchart TD
    A["Goal / Planned Path (from planner)"] --> B["Waypoint Refinement / Smoothing"]
    B --> C["Time Parameterization (respecting kinodynamic limits)"]
    C --> D["Trajectory Validation (limits, collision re-check)"]
    D --> E["Trajectory Execution / Following"]
    E --> F["Runtime Monitoring & Replanning Trigger"]
    F -.->|"if invalidated"| A
```

- **Waypoint refinement/smoothing**: raw planner output (particularly from sampling-based planners like RRT) is often geometrically jagged or suboptimal; smoothing/shortcutting algorithms improve path quality before time parameterization.
- **Time parameterization**: assigns velocity and timing information to the smoothed path, respecting the robot's actual kinodynamic constraints — this stage is where the "path becomes a trajectory."
- **Trajectory validation**: a final check that the generated trajectory remains within limits and collision-free, since smoothing and time-parameterization steps can sometimes introduce subtle deviations from the originally validated path.
- **Execution/following**: the trajectory is handed to the motion control layer (discussed under motion controller interfaces) for actual execution, with the controller responsible for tracking the trajectory in real time.
- **Runtime monitoring**: ongoing verification during execution that conditions remain consistent with the assumptions under which the trajectory was generated, triggering replanning if not.

### Common Trajectory Representations

#### Polynomial Trajectories

Polynomial segments (commonly cubic or quintic) are a standard representation for smooth point-to-point motion, chosen because they naturally allow specifying boundary conditions (position, velocity, and optionally acceleration at segment start/end) while guaranteeing continuity.

$$q(t) = a_0 + a_1t + a_2t^2 + a_3t^3 + a_4t^4 + a_5t^5$$

A quintic (5th-order) polynomial allows independently specifying position, velocity, and acceleration at both the start and end of a segment (6 boundary conditions, matching the 6 polynomial coefficients), making it a common choice when acceleration continuity between segments matters, such as to avoid abrupt jerk.

#### Trapezoidal and S-Curve Velocity Profiles

```mermaid
flowchart LR
    subgraph Trap["Trapezoidal Velocity Profile (svg_diagram omitted - text label)"]
        A1["Constant Acceleration"] --> A2["Constant (Cruise) Velocity"] --> A3["Constant Deceleration"]
    end
```

- **Key Points**
  - A trapezoidal velocity profile (constant acceleration ramp, constant-velocity cruise, constant deceleration ramp) is a simple, widely used time-parameterization scheme for single-axis or coordinated point-to-point motion, computationally cheap and easy to reason about.
  - An **S-curve profile** adds a jerk-limited (bounded rate of change of acceleration) transition into and out of the constant-acceleration phases, producing smoother motion at the cost of additional complexity — relevant where mechanical stress, payload stability, or ride comfort (e.g., for mobile platforms carrying sensitive payloads) make abrupt acceleration changes undesirable.
  - The choice between trapezoidal and S-curve (or other) profiles is a design tradeoff between computational simplicity and motion smoothness, and the appropriate choice depends on the specific application's mechanical and performance requirements.

#### Spline-Based Trajectories for Multi-Waypoint Paths

For trajectories passing through multiple waypoints (rather than simple point-to-point motion), piecewise polynomial splines (e.g., cubic splines, B-splines) provide smooth interpolation through the waypoint sequence while maintaining continuity of position and, depending on the spline order, velocity/acceleration across segment boundaries.

### Time Parameterization Under Kinodynamic Constraints

- **Key Points**
  - Time parameterization must respect the robot's actual physical limits — maximum velocity, acceleration, and often jerk — for each degree of freedom, and for multi-axis systems, these limits may need to be respected jointly (e.g., the combined motion along a curved path may require tighter velocity limits than any single axis's limit alone, due to centripetal acceleration constraints).
  - **Time-optimal trajectory generation** algorithms compute the fastest feasible trajectory along a given geometric path subject to the dynamic constraints — a well-studied problem in robotics (e.g., algorithms based on Time-Optimal Path Parameterization, TOPP) — used when minimizing execution time is a priority, as opposed to simpler profiles that may not achieve the theoretically fastest feasible timing.
  - For multi-joint manipulators, the interaction between joint-space and Cartesian-space velocity/acceleration limits adds complexity: a trajectory that respects joint-space limits does not automatically respect Cartesian-space limits (e.g., end-effector speed) and vice versa, so depending on the application's actual constraint (often Cartesian, e.g., a maximum tool speed for safety), the relevant space for constraint checking must be deliberately chosen.

### Execution and Trajectory Following

```mermaid
flowchart TD
    A["Generated Trajectory (time-parameterized waypoints)"] --> B["Trajectory Executor"]
    B --> C["Sample Trajectory at Current Time"]
    C --> D["Send Setpoint to Motion Controller Interface"]
    D --> E["Read Actual State Feedback"]
    E --> F{"Tracking Error Within Tolerance?"}
    F -->|"Yes"| G["Continue to Next Sample"]
    F -->|"No"| H["Trigger Fault / Replan / Abort per Policy"]
    G --> C
```

- **Key Points**
  - The trajectory executor's role is to sample the generated trajectory at the appropriate rate and issue corresponding setpoints to the motion controller interface, generally at a rate matching or exceeding the controller's own control loop rate to avoid introducing avoidable tracking lag.
  - **Tracking error monitoring** — comparing actual measured state (from motion controller feedback) against the trajectory's expected state at the current time — is standard practice for detecting when the robot is failing to follow the intended trajectory, whether due to an unexpected obstacle, actuator saturation, or an unmodeled disturbance.
  - The executor's response to excessive tracking error should be a deliberate design decision (abort and stop, trigger replanning, reduce speed and continue) matched to the application's safety requirements, analogous to the fault-response-tier design discussed for sensor failure handling — an executor that silently ignores growing tracking error can allow the robot to drift meaningfully from its intended, previously validated path.

### Replanning and Dynamic Trajectory Modification

- **Key Points**
  - **Trajectory replacement**: when conditions change significantly (a new obstacle detected, a goal update), generating an entirely new trajectory from the current state is the simplest replanning approach, though it can produce a visible discontinuity in motion if not handled carefully (e.g., via a blending/transition segment).
  - **Online trajectory modification**: some architectures support modifying the currently executing trajectory incrementally (e.g., adjusting only the remaining portion, or applying a local deformation to avoid a newly detected obstacle) rather than full replacement, generally producing smoother behavior but requiring more sophisticated online trajectory representation and modification algorithms.
  - Replanning frequency and latency requirements depend heavily on the application's dynamics — a slow-moving robot in a largely static environment may tolerate replanning that takes hundreds of milliseconds, while a fast-moving platform in a dynamic environment may require replanning well within the timescale of the fastest relevant environmental change, a constraint that should be explicitly validated rather than assumed adequate.

### Safety and Limit Enforcement in the Pipeline

- **Key Points**
  - Trajectory validation (checking limits and, where applicable, re-verifying collision-freedom) should occur as an explicit pipeline stage before execution begins, rather than relying solely on the motion controller's own limit enforcement (discussed under motion controller interfaces) as the only safeguard — defense in depth across pipeline stages reduces the risk that a single point of failure in limit-checking logic results in unsafe motion.
  - Where the environment can change during trajectory execution (moving obstacles, dynamic environments), the pipeline should support ongoing collision/validity monitoring throughout execution, not only at trajectory generation time, since a trajectory valid at generation time can become invalid partway through execution if the environment changes.
  - Emergency stop and safe-abort capability should be able to interrupt trajectory execution at any point, cleanly transitioning to a safe stopping trajectory (rather than an abrupt, potentially harmful instantaneous stop) where feasible, connecting to the broader safe-state design principles discussed under safety-rated logic.

### Performance and Computational Considerations

- **Key Points**
  - Trajectory generation computational cost varies significantly by method — simple trapezoidal profiles are computationally cheap and suitable for real-time generation even on constrained embedded platforms, while more sophisticated time-optimal or online-replanning approaches can be computationally demanding and may require careful implementation or hardware acceleration to meet real-time requirements.
  - Pre-computation and caching strategies (e.g., precomputing trajectory segments for common/repeated motions) can reduce runtime computational load for applications with repetitive motion patterns, trading memory/storage for reduced online computation.
  - Execution rate (how frequently the executor samples and sends setpoints) should be validated against the actual achievable computational throughput of the full pipeline under realistic load, since a pipeline that performs adequately in isolated benchmarking can fall behind under the combined computational load of a full running system.

### Related Topics

- Software Interfaces for Motion Controllers
- Path Planning Algorithms (Sampling-Based and Search-Based)
- Real-Time Software Design Constraints in Robotics
- Handling Sensor Failure and Degraded Data Quality
- Safety PLCs and Safety-Rated Logic
- Collision Detection and Dynamic Obstacle Avoidance
- ROS 2 ros2_control Framework Architecture
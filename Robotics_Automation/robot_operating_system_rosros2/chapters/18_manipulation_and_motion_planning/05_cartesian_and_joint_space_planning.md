## Cartesian and Joint Space Planning

### Overview

Motion planning requests in MoveIt 2 can target either **joint space** (specifying goal joint angles directly) or **Cartesian space** (specifying a desired end-effector pose or path in 3D task space). These represent fundamentally different planning strategies with distinct trade-offs in flexibility, predictability, and computational approach.

### Key Points

- **Joint space planning** searches directly in the robot's configuration space (joint angles); the resulting end-effector path is generally curved and not predictable in Cartesian terms.
- **Cartesian planning** targets end-effector poses or straight-line paths in task space, requiring inverse kinematics at each waypoint to convert back to joint space.
- Joint space planning is typically used for general reaching motions where the exact end-effector path doesn't matter; Cartesian planning is used when the path itself matters (e.g. avoiding a nearby surface, drawing a straight line, industrial welding/dispensing motions).
- MoveIt 2 provides distinct APIs for each: `move_group_interface.set_joint_value_target()` for joint space, and `move_group_interface.compute_cartesian_path()` for Cartesian paths.

### Comparison

| Aspect | Joint Space Planning | Cartesian Space Planning |
| --- | --- | --- |
| Goal specification | Joint angles | End-effector pose(s) |
| Path predictability | Path shape in task space is arbitrary | Path follows specified line/waypoints closely |
| Singularity handling | Naturally avoided by planner (configuration space is smooth) | Can encounter IK failures or velocity spikes near singularities |
| Typical planner | Sampling-based (OMPL: RRTConnect, etc.) | Waypoint interpolation + per-waypoint IK, or Pilz `LIN`/`CIRC` |
| Common use case | General pick-and-place reaching motions | Welding, dispensing, wiping, tight-clearance approach/retreat |

### Joint Space Planning

Specifying a goal directly in joint space:

```python
joint_goal = move_group_interface.get_current_joint_values()
joint_goal[0] = 0.0
joint_goal[1] = -0.785
joint_goal[2] = 0.0
joint_goal[3] = -2.356
joint_goal[4] = 0.0
joint_goal[5] = 1.571
joint_goal[6] = 0.785

move_group_interface.go(joint_goal, wait=True)
move_group_interface.stop()
```

Or targeting a pose, letting MoveIt solve IK internally and plan in joint space to reach it:

```python
pose_goal = Pose()
pose_goal.orientation.w = 1.0
pose_goal.position.x = 0.4
pose_goal.position.y = 0.1
pose_goal.position.z = 0.4

move_group_interface.set_pose_target(pose_goal)
success = move_group_interface.go(wait=True)
```

In this second case, IK is solved once for the goal pose, but the *path* taken to reach it is still determined by joint-space planning (e.g. OMPL sampling) — the end-effector trajectory between start and goal is not constrained to any particular shape.

### Cartesian Path Planning

`compute_cartesian_path()` interpolates a sequence of end-effector waypoints, solving IK at small linear steps to approximate a straight-line (or piecewise-linear) task-space path:

```python
waypoints = []

wpose = move_group_interface.get_current_pose().pose
wpose.position.z -= 0.1
waypoints.append(copy.deepcopy(wpose))

wpose.position.x += 0.2
waypoints.append(copy.deepcopy(wpose))

wpose.position.z += 0.1
waypoints.append(copy.deepcopy(wpose))

(plan, fraction) = move_group_interface.compute_cartesian_path(
    waypoints,
    eef_step=0.01,        # resolution: max distance between interpolated points (meters)
)
```

| Parameter | Meaning |
| --- | --- |
| `waypoints` | Ordered list of target end-effector poses |
| `eef_step` | Maximum Cartesian distance between consecutive interpolated IK solutions |
| Return `fraction` | Proportion of the requested path successfully computed (1.0 = fully achieved) |

A `fraction < 1.0` indicates the path became infeasible partway through (typically due to IK failure, joint limits, or collision), and the returned plan only covers the successfully computed prefix.

Unlike joint-space `go()` calls, `compute_cartesian_path()` only *computes* a trajectory — it must be separately time-parameterized and executed:

```python
move_group_interface.execute(plan, wait=True)
```

### Cartesian Path Execution Flow

```mermaid
flowchart TD
    A[Waypoint List] --> B[Interpolate at eef_step resolution]
    B --> C{IK solvable at each point?}
    C -->|Yes| D[Add joint config to path]
    C -->|No| E[Stop - return partial fraction]
    D --> F{More waypoints?}
    F -->|Yes| B
    F -->|No| G[Time Parameterization]
    G --> H[Executable RobotTrajectory]
```

### Pilz Industrial Motion Planner as an Alternative

For applications requiring strictly deterministic Cartesian motion (rather than the discrete IK-interpolation approach of `compute_cartesian_path`), the **Pilz Industrial Motion Planner** provides analytically-defined motion primitives through the standard planning pipeline:

| Pilz Planner Type | Motion |
| --- | --- |
| `PTP` (Point-to-Point) | Joint-space interpolated motion to a goal, analogous to joint space planning |
| `LIN` | Analytically-computed straight-line Cartesian motion |
| `CIRC` | Analytically-computed circular arc motion, defined via center or interim point |

```python
move_group_interface.set_planning_pipeline_id("pilz_industrial_motion_planner")
move_group_interface.set_planner_id("LIN")
move_group_interface.set_pose_target(target_pose)
move_group_interface.go(wait=True)
```

Unlike `compute_cartesian_path`, Pilz's `LIN`/`CIRC` planners integrate with the standard collision-checked planning pipeline and produce deterministic, repeatable motion profiles — a common requirement in industrial and safety-certified deployments.

### Singularities and Cartesian Planning

Cartesian planning is more susceptible to kinematic singularities than joint-space planning, since a straight-line task-space path can require joint velocities that approach infinity near a singular configuration. Symptoms include:

- Sudden `fraction` drop in `compute_cartesian_path` near certain path segments
- Large, erratic joint velocity commands during execution close to a singularity

Mitigations include path re-routing around known singular regions, damped least-squares IK formulations, or constraining orientation to avoid singularity-prone configurations for the specific robot geometry.

### Choosing Between Approaches

| Scenario | Recommended Approach |
| --- | --- |
| General reach-to-pose motion, obstacle-free area | Joint space planning (OMPL) |
| Precise linear tool motion (welding seam, dispensing bead) | Pilz `LIN` or `compute_cartesian_path` |
| Motion near a surface requiring predictable clearance | Cartesian planning |
| Circular motion (e.g. arc welding) | Pilz `CIRC` |
| Highly cluttered environment requiring obstacle avoidance | Joint space planning (sampling-based planners handle complex free-space search better than Cartesian interpolation) |

[Inference] `compute_cartesian_path` performs collision checking during interpolation, but because it does not perform full sampling-based search, it is generally less effective than OMPL-based joint-space planning at navigating around unexpected obstacles — Cartesian planning is best reserved for path segments where the environment is well understood.

### Common Issues

- **Cartesian path fraction consistently below 1.0**: often indicates a nearby singularity or obstacle blocking part of the intended path; try reducing path length, adjusting `eef_step`, or re-routing waypoints.
- **Joint-space plan reaches the goal pose but via an undesired path**: expected behavior — joint space planning does not constrain intermediate path shape; switch to Cartesian planning if the path itself matters.
- **Erratic velocity near path midpoint**: likely proximity to a kinematic singularity; inspect the robot's Jacobian conditioning at that configuration.
- **Pilz `LIN` planning fails where OMPL succeeds**: Pilz planners are deterministic and will fail outright rather than searching alternatives if the straight-line path is obstructed; this is expected trade-off behavior, not a bug.

**Related Topics**

- Motion Planning Pipelines and planner plugin selection (OMPL vs. Pilz)
- MoveIt 2 Architecture and kinematics plugin configuration
- Collision Detection and Planning Scenes as they affect path validity
- Time parameterization algorithms applied after Cartesian interpolation
- Singularity-aware Cartesian control and MoveIt Servo for real-time jogging
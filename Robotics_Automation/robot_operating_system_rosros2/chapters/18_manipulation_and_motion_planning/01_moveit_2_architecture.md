## MoveIt 2 Architecture


### Overview

MoveIt 2 is the primary motion planning framework for ROS 2, providing kinematics, collision checking, trajectory generation, and execution for robotic manipulators and mobile manipulation platforms. Its architecture centers on the `move_group` node, which acts as an integration hub coordinating planning, execution, perception, and scene monitoring through a plugin-based design.

### Key Points

- The `move_group` node is the central orchestrator, exposing action and service interfaces that clients interact with rather than calling planning algorithms directly.
- Nearly every subsystem — motion planners, kinematics solvers, collision checkers, trajectory processing — is a **pluginlib-loaded plugin**, allowing components to be swapped via configuration without code changes.
- The **Planning Scene** is the shared world model: a combined representation of the robot's kinematic state, known obstacles, and attached objects, used consistently by planning and collision checking.
- Clients interact with `move_group` via the **MoveGroupInterface** (C++/Python) or the **MoveItCpp** API for more direct in-process control, or through the **MoveIt Task Constructor** for multi-stage manipulation pipelines.

### High-Level Architecture

```mermaid
flowchart TD
    A[User Application] -->|MoveGroupInterface / MoveItCpp| B[move_group Node]
    B --> C[Planning Pipeline]
    B --> D[Planning Scene Monitor]
    B --> E[Trajectory Execution Manager]
    C -->|plugin| F[OMPL / Pilz / CHOMP Planner]
    D -->|subscribes| G[Sensor Data: /joint_states, PointCloud, Octomap]
    D --> H[Planning Scene: Robot State + World + Attached Objects]
    E -->|FollowJointTrajectory action| I[Robot Controllers / ros2_control]
    F --> J[Collision Checker Plugin]
    J -->|queries| H
```

### Core Node: `move_group`

The `move_group` node aggregates several subsystems into a single process and exposes the primary external interfaces:

| Interface | Type | Purpose |
| --- | --- | --- |
| `/move_action` | Action (`MoveGroup.action`) | Plan and/or execute a motion to a target |
| `/execute_trajectory` | Action | Execute a pre-computed trajectory |
| `/plan_kinematic_path` | Service | Request a plan without execution |
| `/compute_ik`, `/compute_fk` | Service | Inverse/forward kinematics queries |
| `/get_planning_scene` | Service | Retrieve current planning scene state |
| `/apply_planning_scene` | Service | Modify planning scene (add/remove collision objects) |

### Planning Scene

The Planning Scene is MoveIt's unified world representation, combining:

- **Robot State**: current joint values, derived from `/joint_states` and forward kinematics.
- **World Geometry**: collision objects (primitive shapes, meshes, octomaps) representing the environment.
- **Allowed Collision Matrix (ACM)**: pairs of links/objects explicitly permitted to collide (e.g. adjacent robot links, or an object rigidly attached to the end effector).

The **Planning Scene Monitor** keeps this representation synchronized with live sensor data and TF, and is shared (read-only, via locking) with planners and collision checkers during plan requests to avoid race conditions.

### Motion Planning Pipeline

A **Planning Pipeline** wraps a specific planner plugin along with a chain of **planning request adapters** that pre- and post-process requests:

```mermaid
flowchart LR
    A[Planning Request] --> B[Adapter: Fix Start State Bounds]
    B --> C[Adapter: Resolve Constraint Frames]
    C --> D[Planner Plugin e.g. OMPL RRTConnect]
    D --> E[Adapter: Time Parameterization]
    E --> F[Planned Trajectory]
```

Supported planner plugins include:

| Plugin | Approach |
| --- | --- |
| **OMPL** (default) | Sampling-based planners (RRT, RRTConnect, PRM, EST, etc.) — most widely used general-purpose option |
| **Pilz Industrial Motion Planner** | Deterministic Cartesian planners (PTP, LIN, CIRC) for industrial-style predictable motions |
| **CHOMP** | Trajectory optimization via covariant gradient descent, useful for smooth obstacle-avoiding paths |
| **STOMP** | Stochastic trajectory optimization |
| **TrajOpt** | Sequential convex optimization-based planning |

Planner selection and parameters are configured per planning group in `ompl_planning.yaml` or equivalent.

### Kinematics Plugins

Inverse kinematics is likewise pluginlib-based:

| Plugin | Notes |
| --- | --- |
| **KDL** (`kdl_kinematics_plugin`) | Default, Jacobian-based numerical IK; general but can struggle near singularities |
| **IKFast** | Analytically generated closed-form solvers for specific robot geometries; fast and robust but requires offline generation per robot |
| **TRAC-IK** | Combines numerical and SQP-based approaches for improved reliability over plain KDL |
| **Pick-Ik** / **BioIK** | Alternative solvers with configurable cost terms for redundancy resolution |

Configured in `kinematics.yaml` per planning group:

```yaml
panda_arm:
  kinematics_solver: kdl_kinematics_plugin/KDLKinematicsPlugin
  kinematics_solver_search_resolution: 0.005
  kinematics_solver_timeout: 0.05
```

### Collision Checking

Collision checking uses the **Collision Detection plugin** interface, most commonly backed by **FCL** (Flexible Collision Library). Two check types occur during planning:

- **Self-collision checking**: robot links against each other, filtered by the ACM.
- **Environment collision checking**: robot links against world objects (meshes, primitives, octomap voxels).

### MoveIt Configuration Package (`moveit_setup_assistant`)

MoveIt 2 relies on a generated configuration package (conventionally `<robot>_moveit_config`) containing:

```plaintext
<robot>_moveit_config/
├── config/
│   ├── <robot>.srdf          # Semantic Robot Description: planning groups, ACM, virtual joints
│   ├── kinematics.yaml
│   ├── ompl_planning.yaml
│   ├── joint_limits.yaml
│   └── moveit_controllers.yaml
└── launch/
    ├── demo.launch.py
    └── move_group.launch.py
```

The **SRDF** (Semantic Robot Description Format) extends the URDF with planning-relevant semantics: named planning groups (e.g. `panda_arm`, `panda_hand`), predefined poses, and default collision exclusions — generated interactively via the MoveIt Setup Assistant GUI.

### Trajectory Execution

Once a trajectory is planned, the **Trajectory Execution Manager** dispatches it to hardware via `ros2_control`-compliant controllers using the `FollowJointTrajectory` action interface, defined per controller in `moveit_controllers.yaml`:

```yaml
controller_names:
  - panda_arm_controller
panda_arm_controller:
  action_ns: follow_joint_trajectory
  type: FollowJointTrajectory
  joints:
    - panda_joint1
    - panda_joint2
    # ...
```

### Client APIs

| API | Use Case |
| --- | --- |
| **MoveGroupInterface** | Standard high-level client (C++/Python), communicates with `move_group` over ROS interfaces; simplest for typical pick-and-place tasks |
| **MoveItCpp** | In-process C++ API bypassing `move_group`'s ROS interface layer for lower latency and tighter integration |
| **MoveIt Task Constructor (MTC)** | Declarative framework for chaining multi-stage manipulation tasks (approach, grasp, lift, transport) with automatic backtracking across stages |
| **MoveIt Servo** | Real-time Cartesian/joint jogging for teleoperation or visual servoing, bypassing the full planning pipeline |

### Example: Minimal MoveGroupInterface Usage (Python)

```python
from moveit.planning import MoveItPy

moveit = MoveItPy(node_name="moveit_py_example")
arm = moveit.get_planning_component("panda_arm")

arm.set_goal_state(configuration_name="ready")
plan_result = arm.plan()

if plan_result:
    arm.execute()
```

[Unverified] Exact API surface details for `moveit_py` may differ slightly across MoveIt 2 distribution versions; consult the target distribution's documentation for the current method signatures.

### Common Issues

- **Empty or failed plans despite a valid goal**: often caused by an outdated or unsynchronized Planning Scene — verify the Planning Scene Monitor is correctly subscribed to `/joint_states` and TF.
- **IK failures near workspace boundaries**: default KDL-based IK can fail near singularities; switching to TRAC-IK or a robot-specific IKFast plugin often resolves this.
- **Self-collision false positives**: typically caused by an incomplete Allowed Collision Matrix in the SRDF; regenerate via Setup Assistant's self-collision matrix computation.
- **Execution rejected by controller**: mismatched joint names or ordering between `moveit_controllers.yaml` and the active `ros2_control` controller configuration.

**Related Topics**

- OMPL planner plugin internals and planner-specific tuning
- MoveIt Task Constructor for multi-stage pick-and-place pipelines
- Collision object management via the Planning Scene Interface
- `ros2_control` architecture and hardware interface integration
- MoveIt Servo for real-time Cartesian teleoperation
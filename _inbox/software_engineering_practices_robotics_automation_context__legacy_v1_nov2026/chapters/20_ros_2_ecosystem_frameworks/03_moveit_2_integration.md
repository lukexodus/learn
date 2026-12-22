## MoveIt 2 Integration


### Introduction

MoveIt 2 is the motion planning framework for ROS 2. Given a robot model, a description of the environment, and a goal (a joint configuration, an end-effector pose, or a Cartesian path), it computes a collision-free, time-parameterized trajectory and sends it to the robot's controllers. Integrating it with a robot means connecting five things:

1. **Robot description**: the URDF (Unified Robot Description Format, the XML description of links, joints, geometry, and limits) plus the SRDF (Semantic Robot Description Format, MoveIt's supplementary XML that defines planning groups, named poses, end effectors, and disabled collision pairs).
2. **Planning configuration**: kinematics solvers, planning pipelines, joint limits, and execution parameters.
3. **Execution path**: `ros2_control` controllers (ROS 2's real-time control framework, where a Controller Manager hosts controllers and hardware components that expose named state and command interfaces) driven through the `FollowJointTrajectory` action.
4. **Perception and state**: `/joint_states`, the TF tree, and optional depth sensors feeding the planning scene.
5. **Application code**: C++ (`MoveGroupInterface`), Python (`MoveItPy`), task-level planning (MoveIt Task Constructor), real-time servoing (MoveIt Servo), or raw ROS actions and services.

**Version baseline.** The examples target **ROS 2 Jazzy Jalisco** with MoveIt 2 binary packages (`ros-jazzy-moveit`). MoveIt 2 APIs and parameter schemas change between distributions. Areas that commonly change include planning-pipeline YAML keys, header suffixes (`.h` vs `.hpp`), the Servo API, and `MoveItPy` configuration. Where behavior is version-dependent it is marked, and you should verify against the packages installed on your system.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="sans-serif" font-size="12">
<title>MoveIt 2 Integration Architecture (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">MoveIt 2 Integration Architecture (svg_diagram)</text>
<rect x="30" y="44" width="840" height="96" rx="8" fill="#eef3fb" stroke="#4a6fa5" />
<text x="45" y="64" font-weight="bold" fill="#1a1a1a">Client layer</text>
<rect x="45" y="76" width="150" height="50" rx="6" fill="#ffffff" stroke="#4a6fa5" />
<text x="120" y="106" text-anchor="middle" fill="#1a1a1a">RViz plugin</text>
<rect x="210" y="76" width="150" height="50" rx="6" fill="#ffffff" stroke="#4a6fa5" />
<text x="285" y="106" text-anchor="middle" fill="#1a1a1a">MoveGroupInterface</text>
<rect x="375" y="76" width="150" height="50" rx="6" fill="#ffffff" stroke="#4a6fa5" />
<text x="450" y="106" text-anchor="middle" fill="#1a1a1a">MoveItPy</text>
<rect x="540" y="76" width="150" height="50" rx="6" fill="#ffffff" stroke="#4a6fa5" />
<text x="615" y="106" text-anchor="middle" fill="#1a1a1a">Task Constructor</text>
<rect x="705" y="76" width="150" height="50" rx="6" fill="#ffffff" stroke="#4a6fa5" />
<text x="780" y="106" text-anchor="middle" fill="#1a1a1a">MoveIt Servo</text>
<rect x="30" y="190" width="560" height="170" rx="8" fill="#e6f5ea" stroke="#3b8f55" />
<text x="45" y="210" font-weight="bold" fill="#1a1a1a">move_group node</text>
<rect x="45" y="222" width="165" height="44" rx="6" fill="#ffffff" stroke="#3b8f55" />
<text x="127" y="249" text-anchor="middle" fill="#1a1a1a">Planning pipelines</text>
<rect x="225" y="222" width="165" height="44" rx="6" fill="#ffffff" stroke="#3b8f55" />
<text x="307" y="249" text-anchor="middle" fill="#1a1a1a">Kinematics plugins</text>
<rect x="405" y="222" width="165" height="44" rx="6" fill="#ffffff" stroke="#3b8f55" />
<text x="487" y="249" text-anchor="middle" fill="#1a1a1a">Planning scene monitor</text>
<rect x="45" y="282" width="165" height="44" rx="6" fill="#ffffff" stroke="#3b8f55" />
<text x="127" y="309" text-anchor="middle" fill="#1a1a1a">Plan adapters</text>
<rect x="225" y="282" width="165" height="44" rx="6" fill="#ffffff" stroke="#3b8f55" />
<text x="307" y="309" text-anchor="middle" fill="#1a1a1a">Execution manager</text>
<rect x="405" y="282" width="165" height="44" rx="6" fill="#ffffff" stroke="#3b8f55" />
<text x="487" y="309" text-anchor="middle" fill="#1a1a1a">Collision checking</text>
<rect x="640" y="190" width="230" height="170" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="655" y="210" font-weight="bold" fill="#1a1a1a">Perception and robot state</text>
<rect x="655" y="222" width="200" height="34" rx="6" fill="#ffffff" stroke="#c98a1b" />
<text x="755" y="244" text-anchor="middle" fill="#1a1a1a">Depth camera point cloud</text>
<rect x="655" y="268" width="200" height="34" rx="6" fill="#ffffff" stroke="#c98a1b" />
<text x="755" y="290" text-anchor="middle" fill="#1a1a1a">/joint_states</text>
<rect x="655" y="314" width="200" height="34" rx="6" fill="#ffffff" stroke="#c98a1b" />
<text x="755" y="336" text-anchor="middle" fill="#1a1a1a">TF tree</text>
<rect x="30" y="410" width="560" height="100" rx="8" fill="#f3e8fb" stroke="#8a4fb3" />
<text x="45" y="430" font-weight="bold" fill="#1a1a1a">ros2_control</text>
<rect x="45" y="444" width="150" height="50" rx="6" fill="#ffffff" stroke="#8a4fb3" />
<text x="120" y="474" text-anchor="middle" fill="#1a1a1a">Controller manager</text>
<rect x="210" y="444" width="180" height="50" rx="6" fill="#ffffff" stroke="#8a4fb3" />
<text x="300" y="474" text-anchor="middle" fill="#1a1a1a">JointTrajectoryController</text>
<rect x="405" y="444" width="165" height="50" rx="6" fill="#ffffff" stroke="#8a4fb3" />
<text x="487" y="474" text-anchor="middle" fill="#1a1a1a">Hardware interface</text>
<rect x="640" y="410" width="230" height="100" rx="8" fill="#fde8e8" stroke="#b34a4a" />
<text x="755" y="455" text-anchor="middle" fill="#1a1a1a">Robot hardware</text>
<text x="755" y="475" text-anchor="middle" fill="#1a1a1a">or simulator</text>
<line x1="310" y1="140" x2="310" y2="190" stroke="#333333" stroke-width="1.5" marker-end="url(#mi-arrow)" />
<text x="320" y="170" font-size="11" fill="#333333">actions, services, topics</text>
<line x1="300" y1="326" x2="300" y2="444" stroke="#333333" stroke-width="1.5" marker-end="url(#mi-arrow)" />
<text x="310" y="392" font-size="11" fill="#333333">FollowJointTrajectory action</text>
<line x1="655" y1="239" x2="572" y2="239" stroke="#333333" stroke-width="1.5" marker-end="url(#mi-arrow)" />
<path d="M570,452 H615 V285 H655" fill="none" stroke="#333333" stroke-width="1.5" marker-end="url(#mi-arrow)" />
<text x="622" y="380" font-size="11" fill="#333333">joint_states via broadcaster</text>
<line x1="570" y1="482" x2="640" y2="482" stroke="#333333" stroke-width="1.5" marker-start="url(#mi-arrow-start)" marker-end="url(#mi-arrow)" />
<text x="605" y="476" text-anchor="middle" font-size="11" fill="#333333">read/write</text>
<text x="30" y="534" font-size="12" fill="#444444">MoveIt Servo publishes JointTrajectory messages directly to the controller, bypassing the planning pipeline.</text>
<text x="30" y="552" font-size="12" fill="#444444">The planning scene monitor consumes joint states, TF, and sensor data to keep an up-to-date world model.</text>
</svg>

The plan-and-execute lifecycle, from an application goal to controller feedback:

```mermaid
sequenceDiagram
    participant App as Application via MoveGroupInterface
    participant MG as move_group
    participant PSM as Planning Scene Monitor
    participant PP as Planning Pipeline
    participant TEM as Trajectory Execution Manager
    participant JTC as JointTrajectoryController
    App->>MG: MoveGroup action goal with plan_only true
    MG->>PSM: Lock scene and snapshot current state
    PSM-->>MG: Planning scene
    MG->>PP: Motion plan request
    PP-->>MG: Planned and time-parameterized trajectory
    MG-->>App: Plan result
    App->>MG: ExecuteTrajectory action goal
    MG->>TEM: Push trajectory
    TEM->>JTC: FollowJointTrajectory goal
    JTC-->>TEM: Feedback and result
    TEM-->>MG: Execution status
    MG-->>App: Execution result
```

`MoveGroupInterface::plan()` requests planning only. `MoveGroupInterface::move()` plans and executes in one call. `MoveGroupInterface::execute()` sends an existing plan to the trajectory execution path.

#### Key Packages

| Package | Role |
| --- | --- |
| `moveit_core` | Robot model, robot state, collision detection, kinematics base classes, time parameterization |
| `moveit_ros_planning` | Planning scene monitor, current state monitor, trajectory execution manager, planning pipelines |
| `moveit_ros_move_group` | The `move_group` node and its capabilities (actions and services) |
| `moveit_ros_planning_interface` | `MoveGroupInterface`, `PlanningSceneInterface` |
| `moveit_planners_ompl`, `pilz_industrial_motion_planner`, `moveit_planners_chomp`, `moveit_planners_stomp` | Planner plugins |
| `moveit_kinematics` | KDL and cached IK plugins (other IK solvers ship as separate packages) |
| `moveit_simple_controller_manager`, `moveit_ros_control_interface` | Bridges from MoveIt to controllers |
| `moveit_servo` | Real-time Cartesian and joint jogging |
| `moveit_py` | Python bindings (`MoveItPy`) |
| `moveit_setup_assistant` | GUI wizard that generates a configuration package |
| `moveit_configs_utils` | `MoveItConfigsBuilder` for launch files |
| `moveit_task_constructor_*` | Task-level planning (distributed separately from the core MoveIt metapackage) |

### Core Concepts

#### Robot Description Inputs

- **URDF** defines links, joints, visual and collision geometry, and base joint limits.
- **SRDF** defines **planning groups** (a chain, a set of joints, or subgroups, such as `arm` or `gripper`), **named group states** (for example `home`), **end effectors**, **virtual joints** (attaching the robot to the `world` frame), and the **Allowed Collision Matrix** (link pairs that are never checked, such as adjacent links).
- **Planning frame and end-effector link**: goals are expressed in the planning frame (typically the root link or `world`), and pose goals refer to an end-effector link (the group's tip link by default).

#### Planning Scene

The **planning scene** is MoveIt's world model. It contains the robot's current state, collision objects (primitives, meshes, and an optional octomap), attached objects (held by the gripper), and the Allowed Collision Matrix. The **Planning Scene Monitor** (PSM) keeps it synchronized:

- The **Current State Monitor** builds the robot state from `/joint_states` and TF.
- Scene diffs arrive on `/planning_scene` and the `/apply_planning_scene` service.
- Sensor data updates an octomap through occupancy map updater plugins.
- The merged state is published on `/monitored_planning_scene` for RViz and other clients.

#### Planning Pipelines and Planners

A **planning pipeline** bundles a planner plugin with request and response adapters (pre- and post-processing such as start-state checks and time parameterization).

| Planner | Type | Characteristics |
| --- | --- | --- |
| OMPL (RRTConnect, RRT*, PRM, and others) | Sampling-based | General-purpose, handles cluttered scenes, results are non-deterministic and often jerky, so smoothing and time parameterization matter |
| Pilz Industrial Motion Planner | Deterministic | `PTP`, `LIN`, `CIRC`, and `SEQUENCE` motions, predictable industrial-style paths, no obstacle avoidance planning around objects |
| CHOMP, STOMP | Optimization-based | Smooth trajectories, sensitive to initial guess and cost tuning |

Sampling-based planners such as RRT-Connect are probabilistically complete. If a solution exists, the probability of finding it approaches 1 as the number of samples $n$ grows:

$$\lim_{n\to\infty} P(\text{solution found}) = 1$$

A timeout therefore does not prove that no solution exists. Increase planning time or relax constraints before concluding that a goal is unreachable.

#### Kinematics

Forward kinematics (FK) maps joint values $q$ to an end-effector pose $x = f(q)$. Inverse kinematics (IK) finds $q$ for a target pose. The velocity relationship uses the Jacobian $J(q)$:

$$\dot{x} = J(q)\,\dot{q}$$

Numerical IK solvers iterate with a pseudo-inverse. A common singularity-robust variant is damped least squares:

$$\Delta q = J^{T}\left(JJ^{T} + \lambda^{2} I\right)^{-1}\Delta x$$

IK solver choices are configured per planning group in `kinematics.yaml`:

| Solver | Notes |
| --- | --- |
| KDL | Default numerical solver, simple, can fail on difficult poses or redundant arms |
| TRAC-IK, pick_ik, BioIK | Alternative numerical or optimization solvers, usually more reliable than KDL (separate packages) |
| IKFast | Analytic closed-form solver generated per robot, very fast for 6-DoF arms with suitable structure |

#### Time Parameterization and Limits

Planners return a geometric path $q(s)$ for path parameter $s$. A time parameterizer chooses $s(t)$ so that joint limits are respected:

$$\dot{q}(t) = q'(s)\,\dot{s}, \qquad \ddot{q}(t) = q'(s)\,\ddot{s} + q''(s)\,\dot{s}^{2}$$



$$|\dot{q}_i| \le \lambda_v\, v_i^{max}, \qquad |\ddot{q}_i| \le \lambda_a\, a_i^{max}$$

Here $\lambda_v, \lambda_a \in (0, 1]$ are the **velocity and acceleration scaling factors** applied to the limits in `joint_limits.yaml`. Available time parameterizers include time-optimal trajectory generation (TOTG), iterative parabolic and spline parameterization, and Ruckig-based smoothing. [Unverified] The exact adapter names differ between distributions.

#### Trajectory Execution

The **Trajectory Execution Manager** converts a planned trajectory into controller goals. It uses a `MoveItControllerManager` plugin to discover controllers and send goals. The common choices are `moveit_simple_controller_manager/MoveItSimpleControllerManager` (statically configured controllers) and `moveit_ros_control_interface` (queries the `ros2_control` Controller Manager). Execution monitoring enforces a timeout:

$$T_{max} = s_{dur}\cdot T_{traj} + m_{goal}$$

where $T_{traj}$ is the trajectory duration, $s_{dur}$ is `allowed_execution_duration_scaling`, and $m_{goal}$ is `allowed_goal_duration_margin`. Before sending a goal, the manager also checks that the robot's current state is within `allowed_start_tolerance` of the trajectory's first point.

#### ROS Interfaces Exposed by `move_group`

A ROS 2 **action** is a goal, feedback, and result communication pattern for long-running tasks with cancellation. `move_group` exposes the following interfaces:

| Name | Type | Purpose |
| --- | --- | --- |
| `/move_action` | Action `moveit_msgs/action/MoveGroup` | Plan, or plan and execute |
| `/execute_trajectory` | Action `moveit_msgs/action/ExecuteTrajectory` | Execute a given trajectory |
| `/compute_ik` | Service `moveit_msgs/srv/GetPositionIK` | Inverse kinematics |
| `/compute_fk` | Service `moveit_msgs/srv/GetPositionFK` | Forward kinematics |
| `/compute_cartesian_path` | Service `moveit_msgs/srv/GetCartesianPath` | Straight-line or multi-waypoint paths |
| `/plan_kinematic_path` | Service `moveit_msgs/srv/GetMotionPlan` | Plan without execution |
| `/get_planning_scene`, `/apply_planning_scene` | Services | Read and modify the scene |
| `/check_state_validity` | Service `moveit_msgs/srv/GetStateValidity` | Check a state for collisions and bounds |
| `/monitored_planning_scene` | Topic | Published scene |
| `/collision_object`, `/attached_collision_object` | Topics | Incremental scene updates |

**Key Points**

- MoveIt plans. It does not run the real-time control loop. Real-time tracking is the job of the `ros2_control` controller that receives the trajectory.
- The robot model (URDF and SRDF), joint limits, and controller joint names must agree across every component that references them.
- A planning failure is not necessarily a bug. It can mean a goal in collision, an IK failure, or an insufficient planning time budget.

### Quick Start

**Example**

```bash
sudo apt update
sudo apt install ros-jazzy-moveit ros-jazzy-moveit-resources-panda-moveit-config
source /opt/ros/jazzy/setup.bash

# Panda demo with mock hardware, RViz, and move_group
ros2 launch moveit_resources_panda_moveit_config demo.launch.py
```

In RViz, open the MotionPlanning panel, drag the interactive marker at the end effector, then press **Plan** and **Execute**. Launch file names and package layouts may vary by distribution.

To build a configuration for your own robot, use the Setup Assistant:

```bash
ros2 launch moveit_setup_assistant setup_assistant.launch.py
```

Typical wizard steps are:

| Step | Result |
| --- | --- |
| Load URDF or xacro | Robot model |
| Generate self-collision matrix | Disabled collision pairs in the SRDF |
| Add virtual joint | Attachment to `world` |
| Define planning groups | Groups with a kinematics solver |
| Define robot poses | Named group states such as `home` |
| Define end effectors | End-effector group and parent link |
| Configure `ros2_control` and controllers | `ros2_controllers.yaml` and `moveit_controllers.yaml` |
| Generate package | `<robot>_moveit_config` |

### MoveIt Configuration Package

```text
my_arm_moveit_config/
├── CMakeLists.txt
├── package.xml
├── config/
│   ├── my_arm.urdf.xacro
│   ├── my_arm.srdf
│   ├── kinematics.yaml
│   ├── joint_limits.yaml
│   ├── ompl_planning.yaml
│   ├── pilz_cartesian_limits.yaml
│   ├── moveit_controllers.yaml
│   ├── ros2_controllers.yaml
│   ├── sensors_3d.yaml
│   ├── servo.yaml
│   └── moveit.rviz
└── launch/
    ├── demo.launch.py
    └── move_group.launch.py
```

#### SRDF

```xml
<?xml version="1.0"?>
<robot name="my_arm">
  <group name="arm">
    <chain base_link="base_link" tip_link="tool0"/>
  </group>
  <group name="gripper">
    <joint name="finger_joint"/>
  </group>

  <group_state name="home" group="arm">
    <joint name="joint1" value="0"/>
    <joint name="joint2" value="-1.57"/>
    <joint name="joint3" value="1.57"/>
    <joint name="joint4" value="0"/>
    <joint name="joint5" value="1.57"/>
    <joint name="joint6" value="0"/>
  </group_state>

  <end_effector name="hand" parent_link="tool0" group="gripper" parent_group="arm"/>
  <virtual_joint name="fixed_base" type="fixed" parent_frame="world" child_link="base_link"/>

  <disable_collisions link1="base_link" link2="link1" reason="Adjacent"/>
  <disable_collisions link1="link1" link2="link2" reason="Adjacent"/>
</robot>
```

#### Kinematics and Limits

```yaml
# config/kinematics.yaml
arm:
  kinematics_solver: kdl_kinematics_plugin/KDLKinematicsPlugin
  kinematics_solver_search_resolution: 0.005
  kinematics_solver_timeout: 0.05
```

```yaml
# config/joint_limits.yaml
default_velocity_scaling_factor: 0.2
default_acceleration_scaling_factor: 0.2

joint_limits:
  joint1:
    has_velocity_limits: true
    max_velocity: 3.14
    has_acceleration_limits: true
    max_acceleration: 5.0
    has_deceleration_limits: true   # needed by Pilz, verify for your release
    max_deceleration: -5.0
  # Repeat for joint2 ... joint6
```

The limits in `joint_limits.yaml` are what MoveIt's time parameterization uses. Keep them at or below the physical and `ros2_control` limits.

#### Planning Pipeline Configuration

```yaml
# config/ompl_planning.yaml (Jazzy-style schema, key names vary by distribution)
planning_plugins:
  - ompl_interface/OMPLPlanner
request_adapters:
  - default_planning_request_adapters/ResolveConstraintFrames
  - default_planning_request_adapters/ValidateWorkspaceBounds
  - default_planning_request_adapters/CheckStartStateBounds
  - default_planning_request_adapters/CheckStartStateCollision
response_adapters:
  - default_planning_response_adapters/AddTimeOptimalParameterization
  - default_planning_response_adapters/ValidateSolution
  - default_planning_response_adapters/DisplayMotionPath
start_state_max_bounds_error: 0.1

planner_configs:
  RRTConnectkConfigDefault:
    type: geometric::RRTConnect
    range: 0.0
  RRTstarkConfigDefault:
    type: geometric::RRTstar
    range: 0.0
    goal_bias: 0.05

arm:
  default_planner_config: RRTConnectkConfigDefault
  planner_configs:
    - RRTConnectkConfigDefault
    - RRTstarkConfigDefault
  projection_evaluator: joints(joint1,joint2)
```

[Unverified] Earlier distributions used a single `planning_plugin:` key and a `request_adapters` string instead of the list-based schema. Copy the generated file from your distribution's Setup Assistant to match its schema.

```yaml
# config/pilz_cartesian_limits.yaml
cartesian_limits:
  max_trans_vel: 1.0
  max_trans_acc: 2.25
  max_trans_dec: -5.0
  max_rot_vel: 1.57
```

#### Controller Mapping

```yaml
# config/moveit_controllers.yaml
moveit_controller_manager: moveit_simple_controller_manager/MoveItSimpleControllerManager

moveit_simple_controller_manager:
  controller_names:
    - arm_controller
    - gripper_controller

  arm_controller:
    type: FollowJointTrajectory
    action_ns: follow_joint_trajectory
    default: true
    joints: [joint1, joint2, joint3, joint4, joint5, joint6]

  gripper_controller:
    type: GripperCommand
    action_ns: gripper_cmd
    default: true
    joints: [finger_joint]
```

`action_ns` is appended to the controller name, so the arm goal is sent to `/arm_controller/follow_joint_trajectory`.

### ros2_control Integration

#### Controller Configuration

```yaml
# config/ros2_controllers.yaml
controller_manager:
  ros__parameters:
    update_rate: 100

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    arm_controller:
      type: joint_trajectory_controller/JointTrajectoryController

arm_controller:
  ros__parameters:
    joints: [joint1, joint2, joint3, joint4, joint5, joint6]
    command_interfaces: [position]
    state_interfaces: [position, velocity]
    state_publish_rate: 50.0
    action_monitor_rate: 20.0
    allow_partial_joints_goal: false
    constraints:
      stopped_velocity_tolerance: 0.01
      goal_time: 0.0
      joint1: {trajectory: 0.0, goal: 0.01}
      # Repeat per joint, a value of 0.0 disables the trajectory tolerance
```

The `JointTrajectoryController` (JTC) samples the received trajectory with spline interpolation and writes position commands (and optionally velocities) each control cycle. The `JointStateBroadcaster` publishes `/joint_states`, which MoveIt's Current State Monitor consumes.

#### Hardware Declaration

The same `<ros2_control>` block works for mock hardware, simulation, and real hardware. Only the plugin changes:

```xml
<xacro:arg name="use_mock" default="true"/>

<ros2_control name="MyArmSystem" type="system">
  <hardware>
    <xacro:if value="$(arg use_mock)">
      <plugin>mock_components/GenericSystem</plugin>
    </xacro:if>
    <xacro:unless value="$(arg use_mock)">
      <plugin>my_arm_hardware/MyArmSystem</plugin>
    </xacro:unless>
  </hardware>
  <joint name="joint1">
    <command_interface name="position">
      <param name="min">-3.14</param>
      <param name="max">3.14</param>
    </command_interface>
    <state_interface name="position">
      <param name="initial_value">0.0</param>
    </state_interface>
    <state_interface name="velocity"/>
  </joint>
  <!-- One block per joint: joint2 ... joint6 -->
</ros2_control>
```

#### Consistency Checklist

| Location | What must match |
| --- | --- |
| URDF `<joint name>` | Canonical joint names |
| `<ros2_control>` joints | Same names as the URDF |
| SRDF group joints or chain | Same names, the group's joints must be a contiguous kinematic chain for chain-based IK |
| `ros2_controllers.yaml` `joints` | Same names and interface types (position, velocity) |
| `moveit_controllers.yaml` `joints` | Same names, and `action_ns` equal to the controller's action |
| `/joint_states` | Must contain every active joint of every planning group |
| Joint limits | MoveIt limits at or below hardware limits |
| `use_sim_time` | Identical on every node (simulation clock vs wall clock) |

**Key Points**

- `moveit_manage_controllers` should be `false` when `ros2_control` owns controller lifecycle. Use the `spawner` to activate controllers before sending MoveIt goals.
- MoveIt and `ros2_control` do not share a joint-limits file. Duplicated limits drift out of sync, so treat the hardware limit as the upper bound for everything else.
- The JTC's trajectory and goal tolerances determine when it aborts. An abort surfaces in MoveIt as a control failure.

### Launch Files

```python
# launch/move_group.launch.py
import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch_ros.actions import Node
from moveit_configs_utils import MoveItConfigsBuilder


def generate_launch_description():
    pkg = get_package_share_directory("my_arm_moveit_config")

    moveit_config = (
        MoveItConfigsBuilder("my_arm", package_name="my_arm_moveit_config")
        .robot_description(file_path="config/my_arm.urdf.xacro", mappings={"use_mock": "true"})
        .robot_description_semantic(file_path="config/my_arm.srdf")
        .robot_description_kinematics(file_path="config/kinematics.yaml")
        .joint_limits(file_path="config/joint_limits.yaml")
        .trajectory_execution(file_path="config/moveit_controllers.yaml")
        .planning_pipelines(pipelines=["ompl", "pilz_industrial_motion_planner"])
        .to_moveit_configs()
    )

    move_group = Node(
        package="moveit_ros_move_group",
        executable="move_group",
        output="screen",
        parameters=[
            moveit_config.to_dict(),
            {
                "use_sim_time": False,
                "publish_robot_description_semantic": True,
                "publish_planning_scene": True,
                "publish_geometry_updates": True,
                "publish_state_updates": True,
                "publish_transforms_updates": True,
                "moveit_manage_controllers": False,
                "trajectory_execution.allowed_execution_duration_scaling": 1.5,
                "trajectory_execution.allowed_goal_duration_margin": 1.0,
                "trajectory_execution.allowed_start_tolerance": 0.01,
            },
        ],
    )

    robot_state_publisher = Node(
        package="robot_state_publisher",
        executable="robot_state_publisher",
        parameters=[moveit_config.robot_description],
    )

    ros2_control_node = Node(
        package="controller_manager",
        executable="ros2_control_node",
        parameters=[moveit_config.robot_description,
                    os.path.join(pkg, "config", "ros2_controllers.yaml")],
        output="screen",
    )

    spawners = [
        Node(package="controller_manager", executable="spawner", arguments=[name])
        for name in ("joint_state_broadcaster", "arm_controller")
    ]

    rviz = Node(
        package="rviz2",
        executable="rviz2",
        arguments=["-d", os.path.join(pkg, "config", "moveit.rviz")],
        parameters=[
            moveit_config.robot_description,
            moveit_config.robot_description_semantic,
            moveit_config.robot_description_kinematics,
            moveit_config.planning_pipelines,
            moveit_config.joint_limits,
        ],
    )

    return LaunchDescription(
        [robot_state_publisher, ros2_control_node, *spawners, move_group, rviz]
    )
```

[Unverified] This launch passes `robot_description` to `ros2_control_node` as a parameter. Newer `ros2_control` releases prefer receiving it from a topic, so check the `ros2_control` documentation for your distribution.

### Programming Interfaces

#### C++ with MoveGroupInterface

`MoveGroupInterface` is a client that talks to `move_group` through its actions and services. Its constructor needs a node that is spinning in another thread. It also needs the robot description parameters (`robot_description`, `robot_description_semantic`, and kinematics) on the client node. Passing `moveit_config.to_dict()` to the client's launch `parameters` is the portable approach.

```cpp
// src/arm_demo.cpp
#include <array>
#include <memory>
#include <string>
#include <thread>
#include <vector>

#include <geometry_msgs/msg/pose.hpp>
#include <moveit/move_group_interface/move_group_interface.h>
#include <moveit/planning_scene_interface/planning_scene_interface.h>
#include <moveit_msgs/msg/collision_object.hpp>
#include <rclcpp/rclcpp.hpp>
#include <shape_msgs/msg/solid_primitive.hpp>

namespace
{
moveit_msgs::msg::CollisionObject make_box(
  const std::string & frame, const std::string & id,
  const std::array<double, 3> & size, const geometry_msgs::msg::Pose & pose)
{
  moveit_msgs::msg::CollisionObject obj;
  obj.header.frame_id = frame;
  obj.id = id;
  shape_msgs::msg::SolidPrimitive prim;
  prim.type = shape_msgs::msg::SolidPrimitive::BOX;
  prim.dimensions = {size[0], size[1], size[2]};
  obj.primitives.push_back(prim);
  obj.primitive_poses.push_back(pose);
  obj.operation = moveit_msgs::msg::CollisionObject::ADD;
  return obj;
}
}  // namespace

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::NodeOptions options;
  options.automatically_declare_parameters_from_overrides(true);
  auto node = std::make_shared<rclcpp::Node>("arm_demo", options);
  const auto logger = node->get_logger();

  rclcpp::executors::SingleThreadedExecutor executor;
  executor.add_node(node);
  std::thread spinner([&executor]() {executor.spin();});

  moveit::planning_interface::MoveGroupInterface arm(node, "arm");
  moveit::planning_interface::PlanningSceneInterface scene;

  arm.setPlanningPipelineId("ompl");
  arm.setPlannerId("RRTConnectkConfigDefault");
  arm.setPlanningTime(5.0);
  arm.setNumPlanningAttempts(5);
  arm.setMaxVelocityScalingFactor(0.2);
  arm.setMaxAccelerationScalingFactor(0.2);
  arm.setGoalPositionTolerance(0.001);
  arm.setGoalOrientationTolerance(0.01);

  // Add a table so the planner avoids it
  geometry_msgs::msg::Pose table_pose;
  table_pose.orientation.w = 1.0;
  table_pose.position.z = -0.025;
  scene.applyCollisionObject(
    make_box(arm.getPlanningFrame(), "table", {1.2, 1.2, 0.05}, table_pose));

  auto plan_and_execute = [&](const std::string & label) -> bool {
      moveit::planning_interface::MoveGroupInterface::Plan plan;
      const auto plan_code = arm.plan(plan);
      if (plan_code != moveit::core::MoveItErrorCode::SUCCESS) {
        RCLCPP_ERROR(logger, "%s: planning failed (code %d)", label.c_str(), plan_code.val);
        return false;
      }
      const auto exec_code = arm.execute(plan);
      if (exec_code != moveit::core::MoveItErrorCode::SUCCESS) {
        RCLCPP_ERROR(logger, "%s: execution failed (code %d)", label.c_str(), exec_code.val);
        return false;
      }
      return true;
    };

  // 1. Named joint-space target from the SRDF
  arm.setStartStateToCurrentState();
  arm.setNamedTarget("home");
  bool ok = plan_and_execute("home");

  // 2. Pose target in the planning frame (assumes tool z points out of the flange)
  if (ok) {
    geometry_msgs::msg::Pose goal;
    goal.orientation.x = 1.0;  // 180 degrees about x
    goal.position.x = 0.35;
    goal.position.y = 0.0;
    goal.position.z = 0.30;
    arm.setStartStateToCurrentState();
    arm.setPoseTarget(goal);
    ok = plan_and_execute("pose goal");
  }

  // 3. Straight-line descent with a Cartesian path
  if (ok) {
    std::vector<geometry_msgs::msg::Pose> waypoints;
    auto p = arm.getCurrentPose().pose;
    p.position.z -= 0.10;
    waypoints.push_back(p);

    moveit_msgs::msg::RobotTrajectory trajectory;
    const double eef_step = 0.005;       // 5 mm interpolation step
    const double jump_threshold = 0.0;   // disabled
    const double fraction = arm.computeCartesianPath(waypoints, eef_step, jump_threshold, trajectory);
    if (fraction > 0.99) {
      ok = (arm.execute(trajectory) == moveit::core::MoveItErrorCode::SUCCESS);
    } else {
      RCLCPP_ERROR(logger, "Cartesian path only %.0f%% achievable", fraction * 100.0);
      ok = false;
    }
  }

  rclcpp::shutdown();
  spinner.join();
  return ok ? 0 : 1;
}
```

CMake and package metadata:

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(moveit_msgs REQUIRED)
find_package(shape_msgs REQUIRED)
find_package(moveit_ros_planning_interface REQUIRED)

add_executable(arm_demo src/arm_demo.cpp)
target_compile_features(arm_demo PUBLIC cxx_std_17)
ament_target_dependencies(arm_demo
  rclcpp geometry_msgs moveit_msgs shape_msgs moveit_ros_planning_interface)

install(TARGETS arm_demo DESTINATION lib/${PROJECT_NAME})
ament_package()
```

```xml
<depend>rclcpp</depend>
<depend>geometry_msgs</depend>
<depend>moveit_msgs</depend>
<depend>shape_msgs</depend>
<depend>moveit_ros_planning_interface</depend>
```

Launching the client alongside `move_group`:

```python
Node(
    package="my_arm_app",
    executable="arm_demo",
    output="screen",
    parameters=[moveit_config.to_dict()],
)
```

[Unverified] Newer MoveIt releases provide `.hpp` headers (for example `moveit/move_group_interface/move_group_interface.hpp`) and deprecate the `.h` variants. The `computeCartesianPath` overload that takes `jump_threshold` may also be deprecated in newer versions. Check the headers in your installation.

**Key Points**

- Always check the returned `MoveItErrorCode`. A pose goal that is unreachable, in collision, or outside the workspace returns an error and not an exception.
- Call `setStartStateToCurrentState()` before planning so the request starts from the latest robot state.
- Keep velocity and acceleration scaling low on first runs with real hardware.
- Do not block the node's executor thread with long operations. `MoveGroupInterface` relies on that thread to receive action and state updates.

#### Attaching Objects

After a successful grasp, attach the object to the gripper so it is carried through planning and collision checks:

```cpp
arm.attachObject("box", arm.getEndEffectorLink(), {"finger_left", "finger_right"});
// ... plan and execute the transport motion ...
arm.detachObject("box");
```

The optional list contains links that are allowed to touch the object.

#### Path Constraints

Constraints keep the end effector oriented or positioned during the entire motion, such as keeping a cup upright:

```cpp
moveit_msgs::msg::OrientationConstraint ocm;
ocm.header.frame_id = arm.getPlanningFrame();
ocm.link_name = arm.getEndEffectorLink();
ocm.orientation.w = 1.0;
ocm.absolute_x_axis_tolerance = 0.1;
ocm.absolute_y_axis_tolerance = 0.1;
ocm.absolute_z_axis_tolerance = M_PI;   // free to rotate about z
ocm.weight = 1.0;

moveit_msgs::msg::Constraints path_constraints;
path_constraints.orientation_constraints.push_back(ocm);
arm.setPathConstraints(path_constraints);
arm.setPlanningTime(15.0);              // constrained planning is much harder
// plan and execute ...
arm.clearPathConstraints();
```

[Inference] Planning under path constraints is typically much slower and less reliable than unconstrained planning because the sampler must stay on a constraint manifold. Budget longer planning times and verify the start state satisfies the constraints.

#### Cartesian Paths

`computeCartesianPath` interpolates between waypoints with linear position and spherical linear interpolation (slerp) for orientation:

$$p(s) = (1-s)\,p_a + s\,p_b, \qquad R(s) = \mathrm{slerp}(R_a, R_b, s), \qquad s\in[0,1]$$

It runs IK at every `eef_step` along the segment. The returned `fraction` is the portion of the requested path that was achieved without collision or IK failure:

$$f = \frac{L_{achieved}}{L_{requested}}$$

Accept a path only when $f$ is at or very near 1. The service time-parameterizes the result using the scaling factors in the request. [Unverified] If you receive a trajectory without usable timestamps in your release, apply a time parameterizer (for example `trajectory_processing::TimeOptimalTrajectoryGeneration`) before executing.

#### Python with MoveItPy

`MoveItPy` runs the planning stack inside the Python process (a "MoveItCpp" instance), which gives direct access to the planning scene, planners, and execution.

```python
#!/usr/bin/env python3
import rclpy
from geometry_msgs.msg import PoseStamped
from rclpy.logging import get_logger

from moveit.planning import MoveItPy


def plan_and_execute(robot, component, logger):
    component.set_start_state_to_current_state()
    result = component.plan()
    if not result:
        logger.error("Planning failed")
        return False
    robot.execute(result.trajectory, controllers=[])
    return True


def main():
    rclpy.init()
    logger = get_logger("moveit_py_demo")
    robot = MoveItPy(node_name="moveit_py")
    arm = robot.get_planning_component("arm")

    # Named state from the SRDF
    arm.set_goal_state(configuration_name="home")
    if not plan_and_execute(robot, arm, logger):
        return

    # Pose goal
    goal = PoseStamped()
    goal.header.frame_id = "base_link"
    goal.pose.orientation.x = 1.0
    goal.pose.position.x = 0.35
    goal.pose.position.z = 0.30
    arm.set_goal_state(pose_stamped_msg=goal, pose_link="tool0")
    plan_and_execute(robot, arm, logger)

    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

A representative `moveit_py.yaml` (loaded with `MoveItConfigsBuilder(...).moveit_cpp(file_path=...)`):

```yaml
planning_scene_monitor_options:
  name: "planning_scene_monitor"
  robot_description: "robot_description"
  joint_state_topic: "/joint_states"
  attached_collision_object_topic: "/moveit_cpp/planning_scene_monitor"
  publish_planning_scene_topic: "/moveit_cpp/publish_planning_scene"
  monitored_planning_scene_topic: "/moveit_cpp/monitored_planning_scene"
  wait_for_initial_state_timeout: 10.0

planning_pipelines:
  pipeline_names: ["ompl"]

plan_request_params:
  planning_attempts: 1
  planning_pipeline: ompl
  max_velocity_scaling_factor: 0.2
  max_acceleration_scaling_factor: 0.2
```

[Unverified] `MoveItPy` configuration keys and the availability of binary packages differ between releases. In particular, `MoveItPy` instantiates its own planning scene monitor, so it needs the same robot description parameters as `move_group`. Pass `moveit_config.to_dict()` to the node that runs the script.

#### Raw ROS Interfaces (Any Language)

Any language with ROS 2 bindings can call MoveIt's services. Example: an IK query from Python with `rclpy`:

```python
import rclpy
from builtin_interfaces.msg import Duration
from geometry_msgs.msg import PoseStamped
from moveit_msgs.msg import MoveItErrorCodes
from moveit_msgs.srv import GetPositionIK
from rclpy.node import Node


class IkClient(Node):
    def __init__(self):
        super().__init__("ik_client")
        self.cli = self.create_client(GetPositionIK, "/compute_ik")

    def solve(self, pose: PoseStamped):
        if not self.cli.wait_for_service(timeout_sec=2.0):
            raise RuntimeError("/compute_ik not available")
        req = GetPositionIK.Request()
        req.ik_request.group_name = "arm"
        req.ik_request.ik_link_name = "tool0"
        req.ik_request.pose_stamped = pose
        req.ik_request.avoid_collisions = True
        req.ik_request.timeout = Duration(sec=0, nanosec=100_000_000)
        future = self.cli.call_async(req)
        rclpy.spin_until_future_complete(self, future, timeout_sec=3.0)
        res = future.result()
        if res is None or res.error_code.val != MoveItErrorCodes.SUCCESS:
            return None
        js = res.solution.joint_state
        return dict(zip(js.name, js.position))
```

### Planning Scene and Perception

#### Collision Objects

Objects can be added from code (`PlanningSceneInterface`), from a topic (`/collision_object`), or through the `/apply_planning_scene` service. Supported shapes are primitives (box, sphere, cylinder, cone), meshes, and planes. To allow the gripper to touch a specific object, modify the Allowed Collision Matrix through a `PlanningScene` diff passed to `/apply_planning_scene`.

[Inference] For collision-checking speed, prefer simple primitives or low-polygon convex meshes for collision geometry, and keep detailed meshes for visual geometry only.

#### Octomap from Depth Sensors

An **octomap** is a probabilistic 3D occupancy tree. MoveIt's occupancy map monitor ingests point clouds or depth images, filters out points that belong to the robot itself, and updates the octomap in the planning scene.

```yaml
# config/sensors_3d.yaml
sensors:
  - depth_cloud

depth_cloud:
  sensor_plugin: occupancy_map_monitor/PointCloudOctomapUpdater
  point_cloud_topic: /camera/depth/color/points
  max_range: 2.5
  max_update_rate: 5.0
  point_subsample: 1
  padding_offset: 0.03
  padding_scale: 1.0
  filtered_cloud_topic: filtered_cloud

octomap_frame: base_link
octomap_resolution: 0.02
```

Load it with `MoveItConfigsBuilder(...).sensors_3d(file_path="config/sensors_3d.yaml")`. [Unverified] The placement of `octomap_frame` and `octomap_resolution` (top-level parameters vs per-sensor keys) can differ by release.

The number of voxels $N$ for a fixed volume grows as the cube of the inverse voxel edge length $r$:

$$N \propto r^{-3}$$

Halving the resolution value therefore multiplies the memory and update cost by roughly 8. Pick the coarsest resolution that still resolves the obstacles you must avoid.

**Key Points**

- Sensor frames must exist in TF with correct, timely transforms, or the updater drops data.
- Sensor padding (`padding_offset`, `padding_scale`) controls how much of the robot's own body is filtered from the cloud.
- A noisy or stale octomap can make otherwise reachable goals appear to be in collision.

### Real-Time Servoing

**MoveIt Servo** converts a stream of Cartesian twists, joint jogs, or pose targets into joint commands at a fixed rate, with singularity and collision handling. It is intended for teleoperation, visual servoing, and reactive behaviors where waiting for a full plan is too slow.

```yaml
# config/servo.yaml (Jazzy-style, parameter names vary by distribution)
moveit_servo:
  move_group_name: arm
  planning_frame: base_link
  ee_frame_name: tool0
  robot_link_command_frame: tool0

  publish_period: 0.01
  command_in_type: "unitless"
  scale:
    linear: 0.4
    rotational: 0.8
    joint: 0.5

  command_out_topic: /arm_controller/joint_trajectory
  command_out_type: trajectory_msgs/JointTrajectory
  publish_joint_positions: true
  publish_joint_velocities: false

  check_collisions: true
  collision_check_rate: 10.0
  incoming_command_timeout: 0.1
  lower_singularity_threshold: 17.0
  hard_stop_singularity_threshold: 30.0
```

```python
from launch_param_builder import ParameterBuilder

servo_params = {
    "moveit_servo": ParameterBuilder("my_arm_moveit_config")
    .yaml("config/servo.yaml")
    .to_dict()
}

servo_node = Node(
    package="moveit_servo",
    executable="servo_node",
    parameters=[
        servo_params,
        moveit_config.robot_description,
        moveit_config.robot_description_semantic,
        moveit_config.robot_description_kinematics,
        moveit_config.joint_limits,
    ],
    output="screen",
)
```

```bash
# Select twist command mode (0 = joint jog, 1 = twist, 2 = pose), then stream commands
ros2 service call /servo_node/switch_command_type moveit_msgs/srv/ServoCommandType "{command_type: 1}"
ros2 topic pub -r 50 /servo_node/delta_twist_cmds geometry_msgs/msg/TwistStamped \
  "{header: {frame_id: base_link}, twist: {linear: {z: 0.1}}}"
```

Servo's behavior near kinematic singularities can be understood through a simplified model that scales the commanded speed by a factor that falls from 1 to 0 as the Jacobian condition number $\kappa$ rises between a lower threshold $\kappa_l$ and a hard-stop threshold $\kappa_h$:

$$\sigma(\kappa)=\begin{cases}1 & \kappa\le\kappa_l\\ \dfrac{\kappa_h-\kappa}{\kappa_h-\kappa_l} & \kappa_l<\kappa<\kappa_h\\ 0 & \kappa\ge\kappa_h\end{cases}$$

[Inference] This is a conceptual approximation. The real implementation applies the slowdown only for motion toward a singularity.

[Unverified] The Servo node, its executable name, its service set, and its parameter schema were substantially reworked across releases. Check the `moveit_servo` package documentation and sample configs for your distribution.

**Key Points**

- Servo bypasses the planning pipeline, so its safety relies on its own limits and checks. Set conservative scale factors and a short `incoming_command_timeout` so the robot stops if the command stream stops.
- The downstream controller must accept the output type and update rate. A `JointTrajectoryController` fed by Servo should use short trajectories, and the command stream should be steady.
- Servo is soft real-time. Strict real-time guarantees come from the `ros2_control` loop below it.

### Task-Level Planning

**MoveIt Task Constructor (MTC)** composes complex manipulation tasks from **stages**, each producing partial solutions that are combined into a full plan:

| Stage kind | Role | Example |
| --- | --- | --- |
| Generator | Produces solutions from nothing | `CurrentState`, `GenerateGraspPose` |
| Propagator | Takes a solution from one side and extends it | `MoveRelative`, `MoveTo`, `ComputeIK` |
| Connector | Joins solutions from both sides | `Connect` (plans between two states) |
| Container | Groups stages | `SerialContainer`, `Alternatives`, `Fallbacks`, `Merger` |

A pick sequence as a stage graph:

```mermaid
flowchart LR
    A["CurrentState"] --> B["Open gripper"]
    B --> C["Connect: move to pre-grasp"]
    C --> D["Grasp container"]
    D --> D1["Generate grasp pose and ComputeIK"]
    D1 --> D2["Allow gripper-object collision"]
    D2 --> D3["Close gripper"]
    D3 --> D4["Attach object"]
    D4 --> D5["MoveRelative: lift"]
    D5 --> E["Connect: move to place"]
```

A minimal task with one planner move and one Cartesian move:

```cpp
#include <geometry_msgs/msg/vector3_stamped.hpp>
#include <moveit/task_constructor/solvers/cartesian_path.h>
#include <moveit/task_constructor/solvers/pipeline_planner.h>
#include <moveit/task_constructor/stages/current_state.h>
#include <moveit/task_constructor/stages/move_relative.h>
#include <moveit/task_constructor/stages/move_to.h>
#include <moveit/task_constructor/task.h>
#include <rclcpp/rclcpp.hpp>

namespace mtc = moveit::task_constructor;

mtc::Task build_task(const rclcpp::Node::SharedPtr & node)
{
  mtc::Task task;
  task.stages()->setName("approach_and_lift");
  task.loadRobotModel(node);
  task.setProperty("group", "arm");
  task.setProperty("eef", "hand");
  task.setProperty("ik_frame", "tool0");

  auto sampling = std::make_shared<mtc::solvers::PipelinePlanner>(
    node, "ompl", "RRTConnectkConfigDefault");
  auto cartesian = std::make_shared<mtc::solvers::CartesianPath>();
  cartesian->setMaxVelocityScalingFactor(0.2);
  cartesian->setMaxAccelerationScalingFactor(0.2);
  cartesian->setStepSize(0.005);

  task.add(std::make_unique<mtc::stages::CurrentState>("current"));

  auto ready = std::make_unique<mtc::stages::MoveTo>("move to ready", sampling);
  ready->setGroup("arm");
  ready->setGoal("ready");
  task.add(std::move(ready));

  auto lift = std::make_unique<mtc::stages::MoveRelative>("lift", cartesian);
  lift->properties().configureInitFrom(mtc::Stage::PARENT, {"group"});
  lift->setMinMaxDistance(0.05, 0.15);
  lift->setIKFrame("tool0");
  geometry_msgs::msg::Vector3Stamped direction;
  direction.header.frame_id = "world";
  direction.vector.z = 1.0;
  lift->setDirection(direction);
  task.add(std::move(lift));

  return task;
}

int run(const rclcpp::Node::SharedPtr & node)
{
  auto task = build_task(node);
  try {
    task.init();
  } catch (const mtc::InitStageException & e) {
    RCLCPP_ERROR(node->get_logger(), "Task init failed: %s", e.what());
    return 1;
  }
  if (!task.plan(5)) {   // collect up to 5 solutions
    RCLCPP_ERROR(node->get_logger(), "Task planning failed");
    return 1;
  }
  task.introspection().publishSolution(*task.solutions().front());   // visualize in RViz
  const auto result = task.execute(*task.solutions().front());
  return result.val == moveit_msgs::msg::MoveItErrorCodes::SUCCESS ? 0 : 1;
}
```

Execution requires the `move_group` node to load the MTC execution capability:

```python
move_group_capabilities = {"capabilities": "move_group/ExecuteTaskSolutionCapability"}
# Add this dict to the move_group parameters list
```

[Unverified] MTC constructor signatures (for example `PipelinePlanner(node, "ompl", "RRTConnectkConfigDefault")` vs `PipelinePlanner(node)` followed by setter calls) and the capability plugin name depend on the MTC version. MTC is also packaged separately from the core MoveIt packages, so confirm its availability for your distribution.

**Key Points**

- Use MoveIt directly (`MoveGroupInterface`) for single motions and use MTC when a task needs alternatives, fallbacks, grasp generation, or planning across several dependent sub-motions.
- MTC plans the entire task before executing anything, so a late-stage failure never leaves the robot half-way through a sequence.

### Extending MoveIt with Custom Plugins

MoveIt uses `pluginlib` (ROS 2's runtime plugin loading library, which instantiates classes by name from shared libraries registered in the ament index) for its extension points.

| Extension | Base class | `pluginlib_export_plugin_description_file` package argument |
| --- | --- | --- |
| IK solver | `kinematics::KinematicsBase` | `moveit_core` |
| Planner | `planning_interface::PlannerManager` | `moveit_core` |
| Controller manager | `moveit_controller_manager::MoveItControllerManager` | `moveit_core` |
| Move group capability | `move_group::MoveGroupCapability` | `moveit_ros_move_group` |
| Occupancy map updater | `occupancy_map_monitor::OccupancyMapUpdater` | `moveit_ros_occupancy_map_monitor` |
| Request and response adapters | `planning_interface::PlanningRequestAdapter`, `planning_interface::PlanningResponseAdapter` | `moveit_core` |

[Unverified] The adapter base class names and export packages changed in recent releases. Confirm them in your distribution's headers and plugin XML.

A custom IK plugin skeleton (signatures follow the node-based API and may differ by release):

```cpp
// include/my_kinematics/my_ik_plugin.hpp
#include <moveit/kinematics_base/kinematics_base.h>

namespace my_kinematics
{
class MyIkPlugin : public kinematics::KinematicsBase
{
public:
  bool initialize(
    const rclcpp::Node::SharedPtr & node, const moveit::core::RobotModel & robot_model,
    const std::string & group_name, const std::string & base_frame,
    const std::vector<std::string> & tip_frames, double search_discretization) override;

  bool getPositionIK(
    const geometry_msgs::msg::Pose & ik_pose, const std::vector<double> & ik_seed_state,
    std::vector<double> & solution, moveit_msgs::msg::MoveItErrorCodes & error_code,
    const kinematics::KinematicsQueryOptions & options =
    kinematics::KinematicsQueryOptions()) const override;

  // Also required: the searchPositionIK overloads, getPositionFK,
  // getJointNames, and getLinkNames.
};
}  // namespace my_kinematics
```

```cpp
// src/my_ik_plugin.cpp (end of file)
#include <pluginlib/class_list_macros.hpp>
PLUGINLIB_EXPORT_CLASS(my_kinematics::MyIkPlugin, kinematics::KinematicsBase)
```

```xml
<!-- my_kinematics_plugins.xml -->
<library path="my_kinematics">
  <class name="my_kinematics/MyIkPlugin"
         type="my_kinematics::MyIkPlugin"
         base_class_type="kinematics::KinematicsBase">
    <description>Custom analytic IK solver.</description>
  </class>
</library>
```

```cmake
pluginlib_export_plugin_description_file(moveit_core my_kinematics_plugins.xml)
```

Select the plugin per group in `kinematics.yaml`:

```yaml
arm:
  kinematics_solver: my_kinematics/MyIkPlugin
  kinematics_solver_timeout: 0.05
```

### Namespacing and Multiple Robots

| Concern | Guidance |
| --- | --- |
| Namespaces | Launch each robot's `move_group`, controllers, and `robot_state_publisher` under its own namespace (for example with `PushRosNamespace` inside a `GroupAction`) so that action and topic names such as `/arm_left/move_action` do not collide |
| Controller names and action namespaces | Controller action names are relative to the namespace. Verify with `ros2 action list` that `moveit_controllers.yaml` resolves to the correct goal endpoint |
| `/joint_states` | Each `move_group` must see only its own robot's joints, or a merged topic that contains every joint it needs. Use remappings if necessary |
| Parameters | Parameter lookups for `robot_description` are relative to each node's namespace. Pass robot description parameters to every node that needs them |
| Dual-arm robots | Define one planning group per arm and an additional group covering both for coordinated moves |

[Inference] A single `move_group` handling several arms simplifies collision checking between them, while separate `move_group` instances isolate failures but require a shared scene for inter-robot collision avoidance.

### Testing

#### Unit Tests

Test kinematic models and scene logic with MoveIt's testing resources, without launching the whole stack:

```cpp
// test/test_robot_model.cpp
#include <gtest/gtest.h>

#include <moveit/robot_model/robot_model.h>
#include <moveit/robot_state/robot_state.h>
#include <moveit/utils/robot_model_test_utils.h>

TEST(RobotModel, ArmGroupHasSevenActiveJoints)
{
  auto model = moveit::core::loadTestingRobotModel("panda");
  const auto * jmg = model->getJointModelGroup("panda_arm");
  ASSERT_NE(jmg, nullptr);
  EXPECT_EQ(jmg->getActiveJointModels().size(), 7u);
}

TEST(RobotState, RandomPositionsSatisfyBounds)
{
  auto model = moveit::core::loadTestingRobotModel("panda");
  moveit::core::RobotState state(model);
  const auto * jmg = model->getJointModelGroup("panda_arm");
  for (int i = 0; i < 100; ++i) {
    state.setToRandomPositions(jmg);
    state.update();
    EXPECT_TRUE(state.satisfiesBounds(jmg));
  }
}
```

```xml
<test_depend>ament_cmake_gtest</test_depend>
<test_depend>moveit_resources_panda_moveit_config</test_depend>
```

[Unverified] Test utility headers and the exact test-resource package names may differ across releases.

#### Integration Strategy

1. **Mock hardware first.** Use `mock_components/GenericSystem` so the whole MoveIt-to-controller path runs without a robot.
2. **Simulation second.** Use a simulator plugin (for example `gz_ros2_control`) with `use_sim_time` set consistently on every node.
3. **Scripted goals.** Run a client like the C++ or Python examples as a regression check against known-good poses.
4. **Real hardware last.** Start with low velocity and acceleration scaling, a clear workspace, and a physical emergency stop within reach.

### Debugging

#### Common Error Codes

The `MoveItErrorCodes` message defines the numeric values returned by planning and execution calls:

| Code | Value | Typical cause |
| --- | --- | --- |
| `SUCCESS` | 1 | Operation succeeded |
| `PLANNING_FAILED` | -1 | No path found within the time budget |
| `INVALID_MOTION_PLAN` | -2 | Plan failed validation, or the scene changed |
| `MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE` | -3 | Scene changed during execution |
| `CONTROL_FAILED` | -4 | Controller aborted, tolerance violated, or action unavailable |
| `TIMED_OUT` | -6 | Planning or execution exceeded its allowed time |
| `PREEMPTED` | -7 | Goal canceled or replaced |
| `START_STATE_IN_COLLISION` | -10 | Current state collides with the scene |
| `GOAL_IN_COLLISION` | -12 | Goal state collides with the scene |
| `GOAL_CONSTRAINTS_VIOLATED` | -14 | Goal unreachable within tolerances |
| `INVALID_GROUP_NAME` | -15 | Group name not in the SRDF |
| `FRAME_TRANSFORM_FAILURE` | -21 | Missing TF between frames |
| `ROBOT_STATE_STALE` | -23 | No recent `/joint_states` |
| `NO_IK_SOLUTION` | -31 | IK failed for the requested pose |

#### Symptom Guide

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| Planning fails immediately with a goal-related error | Goal in collision, outside joint limits, or unreachable pose | Check the pose in RViz, relax tolerances, verify the end-effector link and planning frame |
| IK fails for reachable poses | Weak solver or too short timeout | Increase `kinematics_solver_timeout`, try an alternative IK solver, supply a better seed |
| Robot state reported as stale or not fetched | No `/joint_states`, missing joints, or clock mismatch | Check the broadcaster is active, that all group joints are published, and `use_sim_time` consistency |
| `move_group` cannot find a controller for the joints | `moveit_controllers.yaml` joints or `action_ns` do not match the active controller | Compare against `ros2 control list_controllers` and `ros2 action list` |
| Execution times out | Duration scaling too tight, or the robot is slower than the plan assumes | Raise `allowed_execution_duration_scaling` and `allowed_goal_duration_margin`, lower velocity scaling |
| Execution rejected because start deviates | Robot state differs from the trajectory's first point | Replan from the current state, or adjust `allowed_start_tolerance` carefully |
| Controller aborts mid-trajectory | JTC path or goal tolerance violated | Review per-joint tolerances in `ros2_controllers.yaml` and tune controller gains |
| Cartesian path fraction below 1 | Singularity, joint limit, collision, or reach limit along the line | Shorten or reroute the path, change the start configuration, relax the requirement |
| Client node fails to create `MoveGroupInterface` | Robot description or kinematics parameters missing on the client node | Pass `moveit_config.to_dict()` to the client and make sure the node is spinning |
| Pilz planner fails | Missing deceleration limits or Cartesian limits | Add `max_deceleration` and `pilz_cartesian_limits.yaml` |
| Octomap blocks valid goals | Noisy depth data, stale points, or incorrect self-filtering | Tune padding, range, update rate, and resolution, and verify sensor TF |

#### Diagnostic Commands

```bash
ros2 control list_controllers
ros2 control list_hardware_interfaces
ros2 action list -t
ros2 topic echo /joint_states --once
ros2 run tf2_tools view_frames
ros2 param get /move_group robot_description_semantic
ros2 topic echo /monitored_planning_scene --once
ros2 service call /get_planning_scene moveit_msgs/srv/GetPlanningScene "{}"
```

RViz's MotionPlanning panel helps isolate problems. Check that the displayed robot matches the real state, toggle collision objects, try a planner from the dropdown, and inspect the planned path before executing.

### Performance and Safety

#### Performance

- **Planning latency.** [Inference] Worst-case latency grows roughly with $N_{attempts}\times T_{plan}$, so lower attempts and planning time for interactive use and raise them for hard constrained queries.
- **Collision geometry.** Simplified collision meshes and primitives are cheaper to check than detailed meshes.
- **Octomap resolution.** Voxel count scales as $r^{-3}$, so a finer resolution is far more expensive.
- **IK.** A faster or more reliable IK solver reduces planning time for pose goals and Cartesian paths.
- **Middleware.** Large messages (full planning scenes, point clouds, octomaps) are sensitive to DDS and QoS settings. Test transport configuration under realistic load. [Unverified] The best settings depend on the RMW implementation.

#### Safety

- MoveIt's collision checking covers only what the planning scene models. Unmodeled people, objects, or cables are not protected by it.
- Treat MoveIt as a motion planner and not as a safety-rated system. Use hardware emergency stops, drive-level limits and watchdogs, and force or speed limits suited to your risk assessment.
- Keep velocity and acceleration scaling low during bring-up, and set joint limits in `ros2_control` to the true hardware limits.
- Validate that controllers hold or stop safely when `/joint_states` or command streams stop arriving.

**Conclusion**

MoveIt 2 integration depends on consistent names and contracts. The URDF, SRDF, `ros2_control` configuration, controller YAML, and MoveIt controller mapping must refer to the same joints, while `/joint_states`, TF, and the planning scene must provide fresh, accurate state. With those in place, application code can request motions through `MoveGroupInterface`, `MoveItPy`, Task Constructor, or the raw ROS interfaces, and execution flows through `FollowJointTrajectory` to a `ros2_control` controller. Most integration failures trace back to a mismatch in joint or controller names, missing or stale state, tight execution tolerances, or configuration schemas that differ by distribution. Test progressively on mock hardware, then simulation, then real hardware at reduced speed, and verify each configuration file against the packages installed for your ROS 2 distribution.

**Related Topics**

- MoveIt Setup Assistant workflow and configuration package maintenance
- OMPL planner tuning, optimization objectives, and constrained planning
- Pilz Industrial Motion Planner (`PTP`, `LIN`, `CIRC`, `SEQUENCE`) and blending
- Time parameterization and smoothing (TOTG, Ruckig, iterative spline)
- Custom IK solvers (TRAC-IK, pick_ik, BioIK, IKFast generation)
- MoveIt Task Constructor pick-and-place pipelines and grasp generation
- MoveIt Servo for teleoperation and visual servoing
- Perception pipelines: depth cameras, octomap tuning, and object detection feeding the planning scene
- `ros2_control` hardware interfaces and `JointTrajectoryController` tuning
- Multi-robot and dual-arm planning with namespaces
- Collision checking backends (FCL, Bullet) and geometry optimization
- Simulation integration with `gz_ros2_control` and mock hardware
- Safety architectures: emergency stop chains, speed and separation monitoring, safe-state handling
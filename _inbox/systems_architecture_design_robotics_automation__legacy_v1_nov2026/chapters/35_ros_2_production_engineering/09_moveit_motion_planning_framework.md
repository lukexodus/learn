## MoveIt Motion Planning Framework


### Overview

MoveIt 2 is the open-source manipulation framework for ROS 2. It provides motion planning, inverse and forward kinematics, collision checking, trajectory time-parameterization, trajectory execution, 3D perception integration, and higher-level tooling for pick-and-place and real-time servoing. It is a **systems integration layer** rather than a single algorithm: it composes interchangeable plugins behind stable ROS 2 interfaces (actions, services, topics, parameters).

Terms used throughout:

- **URDF** (Unified Robot Description Format): XML describing links, joints, geometry, and limits.
- **SRDF** (Semantic Robot Description Format): XML that adds planning groups, named poses, end effectors, and disabled collision pairs on top of the URDF.
- **ros2_control**: the ROS 2 hardware-abstraction and real-time controller framework. MoveIt hands timed trajectories to it for execution.
- **Planning scene**: MoveIt's world model, made up of the robot state, collision objects, attached objects, and the Allowed Collision Matrix (ACM).

**Capabilities map**

| Capability | Component | Typical package |
| --- | --- | --- |
| Central planning/execution service | `move_group` node | `moveit_ros_move_group` |
| Sampling-based planning | OMPL planning pipeline | `moveit_planners_ompl` |
| Industrial deterministic motions (PTP, LIN, CIRC) | Pilz Industrial Motion Planner | `pilz_industrial_motion_planner` |
| Optimization-based planning | CHOMP, STOMP | `moveit_planners_chomp`, `moveit_planners_stomp` |
| Kinematics | KDL, IKFast, bio_ik, pick_ik plugins | `moveit_kinematics` and others |
| Collision checking | FCL (default), Bullet | `moveit_core` |
| Scene maintenance | Planning Scene Monitor | `moveit_ros_planning` |
| Multi-step manipulation tasks | MoveIt Task Constructor (MTC) | `moveit_task_constructor_core` |
| Reactive jogging/teleoperation | MoveIt Servo | `moveit_servo` |
| Interactive configuration | Setup Assistant | `moveit_setup_assistant` |
| Visualization | RViz MotionPlanning plugin | `moveit_ros_visualization` |

### Architecture

The central runtime is the `move_group` node. Clients never plan in their own process by default. They send requests to `move_group`, which owns the planning scene, planning pipelines, kinematics, and trajectory execution.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" role="img" font-family="Helvetica, Arial, sans-serif">
<title>MoveIt 2 Runtime Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="500" fill="#ffffff" />
<text x="450" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">MoveIt 2 Runtime Architecture (svg_diagram)</text>
<rect x="10" y="45" width="200" height="300" rx="8" fill="#eef4ff" stroke="#3b6bbf" stroke-width="1.5" />
<text x="110" y="66" font-size="13" font-weight="bold" text-anchor="middle" fill="#1d3f7a">Client Layer</text>
<rect x="25" y="80" width="170" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="110" y="105" font-size="11" text-anchor="middle" fill="#111111">MoveGroupInterface (C++)</text>
<rect x="25" y="130" width="170" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="110" y="155" font-size="11" text-anchor="middle" fill="#111111">moveit_py (Python)</text>
<rect x="25" y="180" width="170" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="110" y="205" font-size="11" text-anchor="middle" fill="#111111">Task Constructor (MTC)</text>
<rect x="25" y="230" width="170" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="110" y="255" font-size="11" text-anchor="middle" fill="#111111">MoveIt Servo</text>
<rect x="25" y="280" width="170" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="110" y="305" font-size="11" text-anchor="middle" fill="#111111">RViz MotionPlanning plugin</text>
<rect x="270" y="45" width="340" height="300" rx="8" fill="#effaf0" stroke="#2f8f46" stroke-width="1.5" />
<text x="440" y="66" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e2c">move_group node</text>
<rect x="285" y="80" width="310" height="52" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="440" y="102" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Planning Pipelines</text>
<text x="440" y="120" font-size="10" text-anchor="middle" fill="#333333">OMPL · Pilz · CHOMP · STOMP + adapters</text>
<rect x="285" y="142" width="310" height="52" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="440" y="164" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Planning Scene Monitor</text>
<text x="440" y="182" font-size="10" text-anchor="middle" fill="#333333">world + robot state + ACM, octomap</text>
<rect x="285" y="204" width="310" height="52" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="440" y="226" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Kinematics and Collision</text>
<text x="440" y="244" font-size="10" text-anchor="middle" fill="#333333">KDL / pick_ik / IKFast · FCL / Bullet</text>
<rect x="285" y="266" width="310" height="52" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="440" y="288" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Trajectory Execution Manager</text>
<text x="440" y="306" font-size="10" text-anchor="middle" fill="#333333">validation, controller selection, monitoring</text>
<rect x="680" y="45" width="210" height="300" rx="8" fill="#fff6e9" stroke="#c9822b" stroke-width="1.5" />
<text x="785" y="66" font-size="13" font-weight="bold" text-anchor="middle" fill="#7a4a0d">ros2_control</text>
<rect x="695" y="85" width="180" height="60" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="785" y="120" font-size="11" text-anchor="middle" fill="#111111">controller_manager</text>
<rect x="695" y="165" width="180" height="60" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="785" y="200" font-size="11" text-anchor="middle" fill="#111111">joint_trajectory_controller</text>
<rect x="695" y="245" width="180" height="60" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="785" y="272" font-size="11" text-anchor="middle" fill="#111111">Hardware Interface</text>
<text x="785" y="290" font-size="10" text-anchor="middle" fill="#333333">(real driver or mock)</text>
<line x1="210" y1="140" x2="270" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="240" y="157" font-size="9" text-anchor="middle" fill="#333333">actions /</text>
<text x="240" y="168" font-size="9" text-anchor="middle" fill="#333333">services</text>
<line x1="270" y1="250" x2="210" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="240" y="267" font-size="9" text-anchor="middle" fill="#333333">plans &amp;</text>
<text x="240" y="278" font-size="9" text-anchor="middle" fill="#333333">results</text>
<line x1="610" y1="140" x2="680" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="645" y="157" font-size="9" text-anchor="middle" fill="#333333">FollowJoint</text>
<text x="645" y="168" font-size="9" text-anchor="middle" fill="#333333">Trajectory</text>
<line x1="680" y1="250" x2="610" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="645" y="267" font-size="9" text-anchor="middle" fill="#333333">joint_states</text>
<text x="645" y="278" font-size="9" text-anchor="middle" fill="#333333">(feedback)</text>
<rect x="10" y="390" width="200" height="70" rx="8" fill="#f5f5f5" stroke="#777777" />
<text x="110" y="420" font-size="11" text-anchor="middle" fill="#111111">Application logic</text>
<text x="110" y="438" font-size="10" text-anchor="middle" fill="#333333">(behavior tree / state machine)</text>
<line x1="110" y1="390" x2="110" y2="347" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="270" y="390" width="340" height="70" rx="8" fill="#f5f5f5" stroke="#777777" />
<text x="440" y="420" font-size="11" text-anchor="middle" fill="#111111">URDF · SRDF · YAML configs</text>
<text x="440" y="438" font-size="10" text-anchor="middle" fill="#333333">Depth / point-cloud sensors</text>
<line x1="440" y1="390" x2="440" y2="347" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="680" y="390" width="210" height="70" rx="8" fill="#f5f5f5" stroke="#777777" />
<text x="785" y="420" font-size="11" text-anchor="middle" fill="#111111">Robot hardware or</text>
<text x="785" y="438" font-size="10" text-anchor="middle" fill="#333333">mock_components simulation</text>
<line x1="785" y1="390" x2="785" y2="347" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="450" y="486" font-size="11" text-anchor="middle" fill="#333333">Arrows show primary data/control flow; ROS 2 middleware (DDS) underlies every link.</text>
</svg>

#### Plan-then-execute interaction

```mermaid
sequenceDiagram
    participant C as Client (MoveGroupInterface)
    participant MG as move_group
    participant PSM as PlanningSceneMonitor
    participant PP as Planning Pipeline
    participant TEM as TrajectoryExecutionManager
    participant JTC as joint_trajectory_controller
    C->>MG: MoveGroup action goal (planning_only=true)
    MG->>PSM: lock and snapshot planning scene
    PSM-->>MG: PlanningScene
    MG->>PP: generatePlan(request, scene)
    PP-->>MG: timed RobotTrajectory
    MG-->>C: result (trajectory, error code)
    C->>MG: ExecuteTrajectory action goal
    MG->>TEM: push and execute trajectory
    TEM->>JTC: FollowJointTrajectory goal
    JTC-->>TEM: result
    TEM-->>C: execution error code
```

#### Interfaces exposed by `move_group`

| Interface | Type | Purpose |
| --- | --- | --- |
| `/move_action` | Action (`moveit_msgs/action/MoveGroup`) | Plan, or plan and execute |
| `/execute_trajectory` | Action (`moveit_msgs/action/ExecuteTrajectory`) | Execute a precomputed trajectory |
| `/compute_ik`, `/compute_fk` | Services | Kinematics queries |
| `/compute_cartesian_path` | Service | Straight-line end-effector paths |
| `/get_planning_scene`, `/apply_planning_scene` | Services | Read or modify the scene |
| `/monitored_planning_scene` | Topic | Published scene updates |
| `/planning_scene` | Topic | Scene diffs sent to `move_group` |

Interface names and namespaces can differ by distribution and launch configuration, so verify with `ros2 action list` and `ros2 service list`.

**Key Points**

- `move_group` is the single authority for planning and execution. Clients are thin.
- Planning (non-real-time, seconds) is separate from execution (real-time controllers).
- Every major subsystem is a `pluginlib` plugin, so planners, IK solvers, collision engines, and controller managers can be swapped through YAML.

### Core Concepts

#### Robot model and SRDF semantics

The URDF defines kinematics and geometry. The SRDF adds the semantics planning needs:

- **Planning group**: a named set of joints or links to plan for (e.g., `panda_arm`), defined by a kinematic chain, joint list, or link list.
- **End effector**: associates a group (e.g., a gripper) with a parent link and parent group.
- **Group state (named pose)**: a stored joint configuration such as `ready` or `home`.
- **Disabled collision pairs**: link pairs excluded from self-collision checking (adjacent links, or pairs that never collide, found by sampling in the Setup Assistant).
- **Virtual joints**: attach the robot base to the world frame.

#### Planning scene

The planning scene contains the current robot state, world collision objects (primitives, meshes, octomaps), attached objects (carried by a link and moved with it), and the **Allowed Collision Matrix**, a table of link/object pairs for which collisions are permitted (e.g., gripper fingers and a grasped object). The Planning Scene Monitor keeps this synchronized with `/joint_states`, TF, and sensor streams.

#### Planning request and response

A request (`moveit_msgs/msg/MotionPlanRequest`) specifies the group, start state, goal constraints, optional path constraints, planner ID and pipeline, allowed planning time, number of attempts, and velocity/acceleration scaling factors. The response carries a `RobotTrajectory`, planning time, and a `MoveItErrorCodes` value.

### Mathematical Foundations

#### Forward kinematics and the Jacobian

For joint vector $\mathbf{q} \in \mathbb{R}^n$, forward kinematics maps to an end-effector pose:

$$\mathbf{x} = f(\mathbf{q})$$

Velocities relate through the manipulator Jacobian $J(\mathbf{q}) \in \mathbb{R}^{6 \times n}$:

$$\dot{\mathbf{x}} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

#### Numerical inverse kinematics

Iterative IK solvers (KDL's Newton-Raphson variants, pick_ik, bio_ik) repeatedly reduce a pose error $\mathbf{e}$. A common stabilized update is **damped least squares**:

$$\Delta\mathbf{q} = J^\top\left(JJ^\top + \lambda^2 I\right)^{-1}\mathbf{e}$$

The damping term $\lambda$ trades accuracy for stability near singularities, where the smallest singular value $\sigma_{\min}(J) \to 0$ and joint velocities would otherwise diverge. Numerical IK returns one solution near the seed state and cannot enumerate all solutions. Analytical solvers (IKFast) generate closed-form solutions for specific robot geometries.

#### Sampling-based planning

Planning is performed in configuration space $\mathcal{C}$, with the free space $\mathcal{C}_{free} = \{\mathbf{q} : \text{no collision}\}$. OMPL's **RRTConnect** (the usual default) grows two trees, $T_a$ from the start and $T_b$ from the goal. It extends one toward a random sample and greedily tries to connect the other tree to the new node. The family is **probabilistically complete**: if a path exists, the probability of finding it approaches 1 as the number of samples grows. Plain RRT variants do not optimize cost. Asymptotically optimal variants (RRT*, PRM*, BIT*, informed variants) converge toward optimal paths given more time.

Because sampling is randomized, **two identical requests can return different paths**.

#### Optimization-based planning

CHOMP minimizes a functional combining obstacle and smoothness costs over a trajectory $\xi$:

$$U(\xi) = F_{obs}(\xi) + \lambda\,F_{smooth}(\xi), \qquad F_{smooth}(\xi) = \tfrac{1}{2}\int_0^T \lVert\dot{\xi}(t)\rVert^2\,dt$$

using covariant gradient descent $\xi_{i+1} = \xi_i - \tfrac{1}{\eta}A^{-1}\nabla U(\xi_i)$, where $A$ is a smoothness metric. STOMP is a stochastic, derivative-free alternative that samples noisy trajectories. Both need a reasonable initial trajectory and can converge to local minima.

#### Cartesian interpolation

Straight-line end-effector motion interpolates position linearly and orientation by spherical linear interpolation (slerp) of unit quaternions $\mathbf{r}_0, \mathbf{r}_1$ with $\cos\theta = \mathbf{r}_0 \cdot \mathbf{r}_1$:

$$\mathbf{p}(s) = \mathbf{p}_0 + s(\mathbf{p}_1 - \mathbf{p}_0), \qquad \mathbf{r}(s) = \frac{\sin((1-s)\theta)}{\sin\theta}\mathbf{r}_0 + \frac{\sin(s\theta)}{\sin\theta}\mathbf{r}_1, \quad s \in [0,1]$$

Each interpolated pose is solved with IK and collision-checked. If any step fails, the returned path covers only a **fraction** of the request.

#### Time parameterization

A geometric path $\mathbf{q}(s)$ becomes a trajectory by choosing $s(t)$ so every joint $i$ respects velocity and acceleration limits:

$$\lvert q_i'(s)\,\dot{s}\rvert \le v_i, \qquad \lvert q_i''(s)\,\dot{s}^2 + q_i'(s)\,\ddot{s}\rvert \le a_i$$

| Algorithm | Adapter (Jazzy-style naming, [Unverified] for other distributions) | Notes |
| --- | --- | --- |
| Time-Optimal Trajectory Generation (TOTG) | `default_planning_response_adapters/AddTimeOptimalParameterization` | Velocity and acceleration limits; common default |
| Iterative parabolic / spline | `AddIterativeSplineParameterization` and related | Legacy alternatives |
| Ruckig smoothing | `AddRuckigTrajectorySmoothing` | Adds jerk-limited smoothing |

Joint limits come from `config/joint_limits.yaml`. The scaling factors in the request scale the limits down per request.

### Installation and Workspace Setup

Binary installation (distribution-dependent, check that your ROS 2 release has packages):

```bash
sudo apt install ros-${ROS_DISTRO}-moveit
```

Source build, useful for tracking `main` or applying patches:

```bash
mkdir -p ~/ws_moveit/src && cd ~/ws_moveit/src
git clone -b main https://github.com/moveit/moveit2.git
vcs import < moveit2/moveit2.repos
rosdep install -r --from-paths . --ignore-src --rosdistro ${ROS_DISTRO} -y
cd ~/ws_moveit
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
source install/setup.bash
```

Smoke test with the bundled Panda demo:

```bash
ros2 launch moveit_resources_panda_moveit_config demo.launch.py
```

**Production note:** pin MoveIt, ROS distribution, and `rosdep` snapshot together. MoveIt's YAML key names and header paths have changed across releases (see Configuration).

### Setup Assistant and Configuration Files

Generate a robot configuration package from a URDF/xacro:

```bash
ros2 launch moveit_setup_assistant setup_assistant.launch.py
```

The result is a `<robot>_moveit_config` package. The Setup Assistant output is a starting point and should be version-controlled and reviewed:

| File (relative to `<robot>_moveit_config/`) | Purpose |
| --- | --- |
| `config/<robot>.srdf` | Groups, named states, end effectors, disabled collisions |
| `config/kinematics.yaml` | IK solver per group |
| `config/joint_limits.yaml` | Velocity/acceleration (and optional jerk) limits for planning |
| `config/ompl_planning.yaml` | OMPL planner configs and pipeline adapters |
| `config/pilz_cartesian_limits.yaml` | Cartesian limits for Pilz |
| `config/moveit_controllers.yaml` | MoveIt-side controller mapping and execution settings |
| `config/ros2_controllers.yaml` | `ros2_control` controller definitions |
| `config/sensors_3d.yaml` | Octomap updaters (optional) |
| `launch/demo.launch.py`, `launch/move_group.launch.py`, `launch/moveit_rviz.launch.py` | Launch entry points |

#### `config/kinematics.yaml`

```yaml
panda_arm:
  kinematics_solver: kdl_kinematics_plugin/KDLKinematicsPlugin
  kinematics_solver_search_resolution: 0.005
  kinematics_solver_timeout: 0.05
```

Other solver plugin identifiers include `pick_ik/PickIkPlugin`, `bio_ik/BioIKKinematicsPlugin`, and IKFast plugins generated per robot. Choose by robot type:

| Solver | Strength | Limitation |
| --- | --- | --- |
| KDL | Zero setup, general | Weak for robots with fewer than 6 DoF; sensitive to seed; can fail near limits |
| IKFast | Fast, analytical, all solutions | Requires per-robot code generation; limited DoF/geometry coverage |
| bio_ik | Flexible goals (multi-goal, soft objectives) | More parameters; slower than IKFast |
| pick_ik | Gradient-based, global-style with local refinement, usable as KDL replacement | Newer; verify behavior for your kinematics |

#### `config/ompl_planning.yaml` (Jazzy-era layout, [Unverified] for other versions)

```yaml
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

panda_arm:
  default_planner_config: RRTConnectkConfigDefault
  planner_configs:
    - RRTConnectkConfigDefault
    - RRTstarkConfigDefault
  longest_valid_segment_fraction: 0.005

planner_configs:
  RRTConnectkConfigDefault:
    type: geometric::RRTConnect
    range: 0.0
  RRTstarkConfigDefault:
    type: geometric::RRTstar
    range: 0.0
    goal_bias: 0.05
```

In earlier distributions (Humble-era) the same function was configured with a singular `planning_plugin` key and a single whitespace-separated `request_adapters` string, with different adapter names such as `default_planner_request_adapters/FixWorkspaceBounds`. Always diff against what your installed Setup Assistant generates.

#### `config/joint_limits.yaml`

```yaml
joint_limits:
  panda_joint1:
    has_velocity_limits: true
    max_velocity: 2.1750
    has_acceleration_limits: true
    max_acceleration: 3.75
    has_jerk_limits: false
```

If acceleration limits are omitted, time parameterization may fail or produce unexpectedly aggressive motion, depending on the algorithm. Define them explicitly.

#### `config/moveit_controllers.yaml`

```yaml
moveit_controller_manager: moveit_simple_controller_manager/MoveItSimpleControllerManager

trajectory_execution:
  allowed_execution_duration_scaling: 1.2
  allowed_goal_duration_margin: 0.5
  allowed_start_tolerance: 0.01

moveit_simple_controller_manager:
  controller_names:
    - panda_arm_controller
  panda_arm_controller:
    type: FollowJointTrajectory
    action_ns: follow_joint_trajectory
    default: true
    joints:
      - panda_joint1
      - panda_joint2
      - panda_joint3
      - panda_joint4
      - panda_joint5
      - panda_joint6
      - panda_joint7
```

The controller name here must match a controller active in `ros2_control`. A mismatch is the most common cause of "controller not found" errors.

### Launch Integration

`moveit_configs_utils.MoveItConfigsBuilder` assembles the parameter dictionary from the config package:

```python
# launch/move_group_only.launch.py
from launch import LaunchDescription
from launch_ros.actions import Node
from moveit_configs_utils import MoveItConfigsBuilder


def generate_launch_description():
    moveit_config = (
        MoveItConfigsBuilder(
            "panda", package_name="moveit_resources_panda_moveit_config"
        )
        .planning_pipelines(pipelines=["ompl", "pilz_industrial_motion_planner"])
        .to_moveit_configs()
    )

    move_group = Node(
        package="moveit_ros_move_group",
        executable="move_group",
        output="screen",
        parameters=[
            moveit_config.to_dict(),
            {"use_sim_time": False},
        ],
    )

    return LaunchDescription([move_group])
```

Client nodes that use `MoveGroupInterface` need the robot description parameters (`robot_description`, `robot_description_semantic`, `robot_description_kinematics`) in their own node parameters. Pass `moveit_config.robot_description`, `.robot_description_semantic`, and `.robot_description_kinematics` to them.

### Planning APIs

#### C++ with `MoveGroupInterface`

```cpp
// src/hello_moveit.cpp
#include <thread>
#include <rclcpp/rclcpp.hpp>
#include <geometry_msgs/msg/pose.hpp>
#include <moveit_msgs/msg/collision_object.hpp>
#include <shape_msgs/msg/solid_primitive.hpp>
// Jazzy and later use .hpp; older distributions use <moveit/move_group_interface/move_group_interface.h>
#include <moveit/move_group_interface/move_group_interface.hpp>
#include <moveit/planning_scene_interface/planning_scene_interface.hpp>

int main(int argc, char** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::NodeOptions options;
  options.automatically_declare_parameters_from_overrides(true);
  auto node = std::make_shared<rclcpp::Node>("hello_moveit", options);
  auto logger = node->get_logger();

  // MoveGroupInterface blocks on action/service calls, so the node MUST be
  // spun on a separate thread/executor.
  rclcpp::executors::SingleThreadedExecutor executor;
  executor.add_node(node);
  std::thread spinner([&executor]() { executor.spin(); });

  moveit::planning_interface::MoveGroupInterface group(node, "panda_arm");
  group.setPlanningPipelineId("ompl");
  group.setPlannerId("RRTConnectkConfigDefault");
  group.setPlanningTime(5.0);
  group.setNumPlanningAttempts(10);
  group.setMaxVelocityScalingFactor(0.3);
  group.setMaxAccelerationScalingFactor(0.3);

  // Add a table-like obstacle to the planning scene.
  moveit_msgs::msg::CollisionObject box;
  box.header.frame_id = group.getPlanningFrame();
  box.id = "table";
  shape_msgs::msg::SolidPrimitive prim;
  prim.type = prim.BOX;
  prim.dimensions = {0.8, 0.8, 0.05};
  geometry_msgs::msg::Pose box_pose;
  box_pose.orientation.w = 1.0;
  box_pose.position.x = 0.5;
  box_pose.position.z = 0.2;
  box.primitives.push_back(prim);
  box.primitive_poses.push_back(box_pose);
  box.operation = box.ADD;

  moveit::planning_interface::PlanningSceneInterface scene;
  scene.applyCollisionObject(box);

  // Pose goal.
  geometry_msgs::msg::Pose target;
  target.orientation.w = 1.0;
  target.position.x = 0.28;
  target.position.y = -0.2;
  target.position.z = 0.5;
  group.setPoseTarget(target);

  moveit::planning_interface::MoveGroupInterface::Plan plan;
  if (group.plan(plan) == moveit::core::MoveItErrorCode::SUCCESS)
  {
    RCLCPP_INFO(logger, "Planning succeeded, %zu waypoints, duration %.2f s",
                plan.trajectory.joint_trajectory.points.size(),
                rclcpp::Duration(plan.trajectory.joint_trajectory.points.back().time_from_start).seconds());
    auto result = group.execute(plan);
    RCLCPP_INFO(logger, "Execution result code: %d", result.val);
  }
  else
  {
    RCLCPP_ERROR(logger, "Planning failed");
  }

  // Cartesian path (straight line down 10 cm).
  std::vector<geometry_msgs::msg::Pose> waypoints;
  auto down = group.getCurrentPose().pose;
  down.position.z -= 0.10;
  waypoints.push_back(down);
  moveit_msgs::msg::RobotTrajectory cart;
  // eef_step = 1 cm; jump_threshold = 0.0 disables joint-jump detection.
  // Newer releases add overloads with typed step/jump structs; check your version.
  double fraction = group.computeCartesianPath(waypoints, 0.01, 0.0, cart);
  RCLCPP_INFO(logger, "Cartesian path fraction achieved: %.2f", fraction);
  if (fraction > 0.99)
  {
    group.execute(cart);
  }

  rclcpp::shutdown();
  spinner.join();
  return 0;
}
```

Build wiring (`CMakeLists.txt`):

```cmake
find_package(moveit_ros_planning_interface REQUIRED)
add_executable(hello_moveit src/hello_moveit.cpp)
ament_target_dependencies(hello_moveit moveit_ros_planning_interface)
install(TARGETS hello_moveit DESTINATION lib/${PROJECT_NAME})
```

**Output** (representative of the node's own log lines; exact values vary with scene, planner, and run):

```text
[INFO] [hello_moveit]: Planning succeeded, 24 waypoints, duration 2.31 s
[INFO] [hello_moveit]: Execution result code: 1
[INFO] [hello_moveit]: Cartesian path fraction achieved: 1.00
```

`1` corresponds to `MoveItErrorCodes::SUCCESS`.

**Common pitfall:** calling `plan()` or `execute()` from a callback running on the same single-threaded executor that must service the action response will deadlock or time out. Use a dedicated executor thread or a `MultiThreadedExecutor` with callback groups.

#### Python with `moveit_py`

```python
# scripts/hello_moveit_py.py
import rclpy
from moveit.planning import MoveItPy


def main():
    rclpy.init()
    moveit = MoveItPy(node_name="moveit_py")
    arm = moveit.get_planning_component("panda_arm")

    arm.set_start_state_to_current_state()
    arm.set_goal_state(configuration_name="ready")  # named SRDF group state

    plan_result = arm.plan()
    if plan_result:
        moveit.execute(plan_result.trajectory, controllers=[])
    else:
        print("Planning failed")

    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

`moveit_py` runs the planning stack **in-process**, unlike `MoveGroupInterface`, which talks to a separate `move_group`. It needs the full MoveIt parameter set supplied to the Python node. Binary availability and API stability for `moveit_py` are distribution-dependent [Unverified], so check that your release ships it.

### Planners and Pipelines

A **planning pipeline** bundles a planner plugin with request adapters (pre-processing) and response adapters (post-processing). Multiple pipelines can be loaded and selected per request via `setPlanningPipelineId` and `setPlannerId`.

| Pipeline | Method | Best for | Caveats |
| --- | --- | --- | --- |
| OMPL | Sampling-based (RRTConnect, RRT*, PRM, BIT*, ...) | Free-space motion in cluttered scenes | Non-deterministic; paths need smoothing |
| Pilz Industrial Motion Planner | Analytical PTP, LIN, CIRC, SEQUENCE blends | Predictable, repeatable industrial motions | No obstacle avoidance planning around scene objects (collision-checks the result) |
| CHOMP | Gradient optimization | Smooth paths from a good initial guess | Local minima; needs distance fields |
| STOMP | Stochastic optimization | Smoothness/cost objectives | Needs tuning; slower convergence |

**Typical adapter roles**

- Request side: resolve constraint frames, validate workspace bounds, check start-state bounds, check start-state collision (or repair it).
- Response side: time parameterization (TOTG), solution validation (re-check collisions and constraints on the final trajectory), visualization publishing.

**Parallel planning.** Recent MoveIt 2 releases support running several pipelines concurrently on one request with a stopping criterion (e.g., first solution) and a solution selection function (e.g., shortest path) [Unverified: exact release availability and API]. It is a good fit for combining a fast deterministic planner with a sampling fallback.

### Constraints

**Goal constraints** describe the target: joint-space, or Cartesian pose (position + orientation tolerance regions). **Path constraints** must hold along the entire path: orientation, position (a bounding region), joint, and visibility constraints.

```cpp
// Keep the end effector orientation within tolerance throughout the motion
// (e.g., carrying an open container upright).
moveit_msgs::msg::OrientationConstraint ocm;
ocm.link_name = "panda_link8";
ocm.header.frame_id = "panda_link0";
ocm.orientation.w = 1.0;
ocm.absolute_x_axis_tolerance = 0.1;
ocm.absolute_y_axis_tolerance = 0.1;
ocm.absolute_z_axis_tolerance = 3.14;  // free rotation about the tool axis
ocm.weight = 1.0;

moveit_msgs::msg::Constraints path_constraints;
path_constraints.orientation_constraints.push_back(ocm);
group.setPathConstraints(path_constraints);
// ... plan ...
group.clearPathConstraints();
```

**Constraint design notes**

- The **start state must satisfy the path constraints**, otherwise the request is rejected (error `START_STATE_VIOLATES_PATH_CONSTRAINTS`). Plan to a constraint-satisfying pre-pose first.
- With OMPL, constrained planning is slower: constraint satisfaction restricts sampling to a lower-dimensional manifold. Increase planning time and attempts, and consider OMPL's constrained state-space options where available [Unverified: depends on release].
- Clear path constraints after use, since they persist on the `MoveGroupInterface` object.

### Collision Checking and Perception

#### Collision engines and tuning

FCL is the default collision library, and Bullet is available as an alternative. Both check robot links against each other (self-collision, filtered by the ACM and SRDF disabled pairs) and against world objects, attached objects, and octomaps.

| Parameter / mechanism | Effect |
| --- | --- |
| Link/object padding | Inflates geometry to create safety margins (set in scene or robot padding) |
| ACM entries | Permit specific pairs (e.g., gripper fingers vs. grasped object) |
| Collision mesh simplification | Use convex or decimated meshes; dense visual meshes slow checking dramatically |
| `longest_valid_segment_fraction` (OMPL) | Resolution of motion validation; smaller values are safer but slower |

**Design rule:** keep separate *visual* and *collision* geometry in the URDF. Collision geometry should be primitives or simplified meshes.

#### Occupancy map from sensors

```yaml
# config/sensors_3d.yaml
sensors:
  - default_sensor
default_sensor:
  sensor_plugin: occupancy_map_monitor/PointCloudOctomapUpdater
  point_cloud_topic: /camera/depth/points
  max_range: 5.0
  max_update_rate: 1.0
  point_subsample: 1
  padding_offset: 0.1
  padding_scale: 1.0
  filtered_cloud_topic: filtered_cloud
```

Plugins include a point-cloud updater and a depth-image updater. `move_group` parameters such as `octomap_frame` and `octomap_resolution` define the map's frame and voxel size. The updaters filter out the robot's own links (self-filtering) using the current robot state, so TF accuracy and sensor-to-robot calibration directly affect false obstacles.

### Execution and `ros2_control` Integration

`TrajectoryExecutionManager` validates a trajectory (joint names, continuity, start-state deviation against `allowed_start_tolerance`), selects the controllers covering the trajectory's joints, and dispatches goals through the configured controller manager plugin. For `ros2_control`, MoveIt's simple controller manager sends `control_msgs/action/FollowJointTrajectory` goals to a `joint_trajectory_controller`.

Execution-monitoring parameters:

- `allowed_execution_duration_scaling`: multiplier on the expected duration before execution is declared timed out.
- `allowed_goal_duration_margin`: extra seconds added to the timeout.
- `allowed_start_tolerance`: maximum deviation between the current state and the trajectory's first point.

**Mock hardware for CI and simulation.** `ros2_control` ships `mock_components/GenericSystem`, which echoes commanded positions as states. It lets the full MoveIt-to-controller path run without hardware or a physics simulator.

**Execution is open-loop with respect to the scene.** Unless extra monitoring is configured, an obstacle appearing mid-motion does not automatically stop the controller. Add independent runtime safety (see Production Engineering).

### MoveIt Servo

MoveIt Servo converts streaming Cartesian twists or joint jog commands into joint trajectory/velocity commands at control rate, with singularity slow-down, joint-limit margins, and collision checking against the current scene. It is for **reactive teleoperation, visual servoing, and tracking**, where planning latency of hundreds of milliseconds is unacceptable.

Representative inputs: `geometry_msgs/msg/TwistStamped` (Cartesian velocity in a chosen frame) and `control_msgs/msg/JointJog` (per-joint velocity). Typical parameters: planning frame, end-effector frame, input/output command types, publish period, incoming command timeout, singularity thresholds, joint limit margins.

Servo's implementation and parameter schema were substantially refactored in recent releases (a C++ `Servo` class API alongside the ROS node) [Unverified: exact versions], so treat parameter names as release-specific and check the installed package's example YAML.

**Servo vs. planning:** Servo has no global path search. It follows commanded velocities and can get stuck behind obstacles. Use planning for goals requiring global reasoning.

### MoveIt Task Constructor

MTC models multi-step manipulation as a task tree of **stages**:

- **Generators** produce solutions without input (`CurrentState`, `GenerateGraspPose`, `GeneratePlacePose`).
- **Propagators** receive a solution from one side and extend it (`MoveTo`, `MoveRelative`, `ModifyPlanningScene`, `ComputeIK` wrapper).
- **Connectors** join two fixed states by planning between them (`Connect`).
- **Containers** structure the tree: `SerialContainer`, `Alternatives`, `Fallbacks`, `Merger` (parallel motions), and wrappers.

MTC explores alternatives (multiple grasps, IK solutions) and returns ranked solutions with introspection into failures per stage.

```mermaid
flowchart TD
    S0[CurrentState] --> S1[MoveTo: open gripper]
    S1 --> C1([Connect: arm to pick approach])
    C1 --> P1[MoveRelative: approach object]
    P1 --> P2[GenerateGraspPose + ComputeIK]
    P2 --> P3[ModifyPlanningScene: allow gripper-object collision]
    P3 --> P4[MoveTo: close gripper]
    P4 --> P5[ModifyPlanningScene: attach object]
    P5 --> P6[MoveRelative: lift]
    P6 --> C2([Connect: arm to place approach])
    C2 --> L1[GeneratePlacePose + ComputeIK]
    L1 --> L2[MoveTo: open gripper]
    L2 --> L3[ModifyPlanningScene: detach object]
    L3 --> L4[MoveRelative: retreat]
```

```cpp
// Illustrative skeleton; API details vary by MTC release.
namespace mtc = moveit::task_constructor;

auto sampling = std::make_shared<mtc::solvers::PipelinePlanner>(node, "ompl", "RRTConnectkConfigDefault");
auto cartesian = std::make_shared<mtc::solvers::CartesianPath>();
cartesian->setMaxVelocityScalingFactor(0.3);
cartesian->setMaxAccelerationScalingFactor(0.3);
cartesian->setStepSize(0.01);

mtc::Task task;
task.stages()->setName("pick_place");
task.loadRobotModel(node);
task.setProperty("group", "panda_arm");
task.setProperty("eef", "hand");
task.setProperty("ik_frame", "panda_hand");

task.add(std::make_unique<mtc::stages::CurrentState>("current"));

auto connect = std::make_unique<mtc::stages::Connect>(
    "move to pick",
    mtc::stages::Connect::GroupPlannerVector{ { "panda_arm", sampling } });
connect->setTimeout(5.0);
connect->properties().configureInitFrom(mtc::Stage::PARENT);
task.add(std::move(connect));

auto approach = std::make_unique<mtc::stages::MoveRelative>("approach object", cartesian);
approach->properties().set("marker_ns", "approach_object");
approach->properties().set("link", "panda_hand");
approach->properties().configureInitFrom(mtc::Stage::PARENT, { "group" });
approach->setMinMaxDistance(0.1, 0.15);
// ... grasp generation, IK, attach, lift, place stages inside serial containers ...

task.init();
if (!task.plan(5)) {
  RCLCPP_ERROR(node->get_logger(), "Task planning failed");
  return 1;
}
task.introspection().publishSolution(*task.solutions().front());
auto result = task.execute(*task.solutions().front());
```

Visualize and debug the solution tree with the RViz **Motion Planning Tasks** panel. Per-stage failure counts are the fastest way to find the failing step (e.g., no IK for any grasp candidate).

### Hybrid Planning

Hybrid planning pairs a **global planner** (a full pipeline run, slow, produces a complete trajectory) with a **local planner** (fast, reactive, adjusts the trajectory to scene changes using local constraint solvers), coordinated by a **hybrid planning manager** state machine. It targets dynamic environments where replanning from scratch is too slow. Maturity and API stability vary by release [Unverified], so evaluate against your version before depending on it in production.

### Production Engineering

#### Process topology and ROS 2 concerns

- Run `move_group` as its own process on the same host (or same low-latency network segment) as `controller_manager`. Avoid sending large scene data (octomaps, meshes) across lossy wireless links.
- Use consistent `use_sim_time` across **all** nodes. A mismatch between simulated and wall clocks is a classic cause of TF extrapolation and "robot state stale" failures.
- Isolate fleets with distinct `ROS_DOMAIN_ID`s or namespaces, and constrain DDS discovery (e.g., discovery-range settings, which are distribution-specific [Unverified]) to avoid cross-talk.
- Namespacing and remapping of `move_group` interfaces for multi-robot systems must be consistently applied to clients.

#### Planning scene authority

Maintain a **single owner** for world-object changes (e.g., one scene-management node), and let sensors modify the scene only via the octomap path. Concurrent writers cause race conditions: an object attached by one node can be removed by another's diff. Prefer synchronous scene updates through `/apply_planning_scene` when subsequent planning depends on the change.

#### Error handling

Always check and log the error code from `plan()` and `execute()`.

| Code (`MoveItErrorCodes`) | Value | Typical cause / response |
| --- | --- | --- |
| `SUCCESS` | 1 | Proceed |
| `PLANNING_FAILED` | -1 | Increase time/attempts, relax constraints, try fallback planner |
| `INVALID_MOTION_PLAN` | -2 | Validation of the produced trajectory failed |
| `MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE` | -3 | Scene changed during execution; replan |
| `CONTROL_FAILED` | -4 | Controller rejected or aborted; inspect controller logs |
| `TIMED_OUT` | -6 | Planning/execution exceeded its time budget |
| `START_STATE_IN_COLLISION` | -10 | Fix start pose, ACM, or padding; or use a repair adapter |
| `GOAL_IN_COLLISION` | -12 | Goal pose infeasible in current scene |
| `GOAL_CONSTRAINTS_VIOLATED` | -14 | Final state does not meet the goal tolerance |
| `INVALID_GROUP_NAME` | -15 | Group not in SRDF |
| `FRAME_TRANSFORM_FAILURE` | -21 | TF lookup failed |
| `ROBOT_STATE_STALE` | -23 | `/joint_states` not recent enough |
| `NO_IK_SOLUTION` | -31 | IK failure for the goal pose |

Values are from `moveit_msgs/msg/MoveItErrorCodes`. Verify against your installed message definition.

**Recovery ladder.** A robust application escalates: (1) retry the same request, since randomized planners may succeed on a rerun; (2) switch pipeline or planner (e.g., OMPL to Pilz, or to a different OMPL planner); (3) loosen tolerances or path constraints; (4) move to a known-safe pose (named state) and retry; (5) escalate to an operator.

#### Latency and performance tuning

- Budget planning latency explicitly and record its distribution, not only the mean. Sampling planners have heavy tails.
- Reduce collision-check cost first: simplify collision meshes, prune unnecessary scene objects, tighten the ACM, and use appropriate octomap resolution.
- Tune `planning_time`, `planning_attempts`, and `longest_valid_segment_fraction` together. Many short attempts often outperform one long attempt for RRTConnect-class planners [Inference].
- Cache or precompute repeated motions (e.g., fixed transit paths between cell stations). Validate cached trajectories against the current scene before executing.
- Use `moveit_ros_benchmarks` or a custom harness to compare planner configurations on recorded scenes and goals.

#### Testing strategy

| Level | Technique |
| --- | --- |
| Config validation | Launch `move_group` headless with `mock_components` and assert it reaches ready state |
| Kinematic reachability | Sweep IK over the workspace; log failure rate per solver |
| Planning regression | Recorded scenes + goal sets; assert success rate and p95 planning time |
| Integration | `launch_testing` with mock hardware running a full plan-execute cycle |
| Hardware-in-the-loop | Reduced velocity scaling, supervised first runs, physical E-stop within reach |

Run these in containers with pinned dependency versions to keep results reproducible.

#### Observability

- Log MoveIt component loggers (names are namespaced under `moveit.*`) at INFO in production and DEBUG for investigations.
- Publish and record `/monitored_planning_scene`, `/joint_states`, TF, and planned-trajectory display topics with `ros2 bag` so failures can be replayed offline.
- Surface the error code, planner ID, planning time, and attempt count in application telemetry.

#### Safety boundaries

MoveIt performs collision-aware planning, but it is **not a safety-rated system**. Treat it as a productivity layer:

- Keep protective stops, speed-and-separation monitoring, and E-stop on independent safety-rated hardware or PLC logic, outside ROS.
- Enforce hard velocity, torque, and workspace limits at the controller or drive level, not only in MoveIt's YAML.
- Use conservative velocity scaling for first commissioning and for any new or modified scene.
- Validate attached-object geometry (payload) so collision and dynamics assumptions match reality.

### Architectural Decision Points

**1. Which planner should be the default?**

*Recommendation:* use OMPL (RRTConnect) for free-space transit between stations, and Pilz LIN/PTP for short, repeatable, deterministic approach and retreat motions. Add a fallback pipeline for failed requests.

**2. `MoveGroupInterface`, MTC, or a custom action server for application logic?**

*Recommendation:* use `MoveGroupInterface` or `moveit_py` for single-motion commands. Use MTC when a task has dependent stages with alternatives (grasp selection, IK variants). Wrap either behind an application-level action interface so the rest of the system never depends on MoveIt types.

**3. Planning or Servo for reactive behavior?**

*Recommendation:* use Servo for teleoperation and local tracking where the path is short and obstacle-free. Use planning for anything requiring global search. Define explicit handoff conditions between the two modes.

**4. Where does the planning scene's authority live?**

*Recommendation:* one dedicated scene-manager node owns world objects, and perception contributes only through octomap updaters.

**5. In-process (`moveit_py`) or out-of-process (`move_group`) planning?**

*Recommendation:* use out-of-process `move_group` for production. It gives a stable service boundary, shared scene state, and independent restarts. Reserve in-process planning for research and fast scripting.

**6. How are trajectories smoothed and time-parameterized?**

*Recommendation:* start with TOTG, add jerk-limited smoothing (Ruckig) where motion quality or mechanical wear matters, and always validate the final trajectory against limits and the scene before execution.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| "Failed to fetch current robot state" | `/joint_states` missing or stale; clock mismatch | `ros2 topic hz /joint_states`; `joint_state_broadcaster` active; `use_sim_time` consistency |
| "Unable to sample any valid states for goal tree" | Goal in collision, IK-infeasible, or constraint conflict | Visualize goal in RViz; test IK service; relax tolerances |
| Start state in collision | Bad initial pose, over-large padding, missing ACM entry | Inspect scene; regenerate disabled collision pairs; check attached objects |
| "Controller not known" / no execution | `moveit_controllers.yaml` name mismatch or controller inactive | `ros2 control list_controllers`; compare names and `action_ns` |
| Execution aborted at start | Start-state deviation exceeds tolerance | `allowed_start_tolerance`; controller state feedback |
| Execution times out | Duration scaling too tight; controller slower than planned | `allowed_execution_duration_scaling`, goal margin; limits vs. real dynamics |
| Cartesian path fraction below 1.0 | Singularity, joint limit, or collision along the line | Smaller steps, different seed/elbow configuration, waypoint redesign |
| Attached object not respected | Scene update race or wrong link attachment | Use synchronous `/apply_planning_scene`; verify attach link and touch links |
| Different path every run | Randomized sampling planner | Expected; add smoothing, validate, or use Pilz where determinism matters |

**Key Points**

- MoveIt 2 is a plugin-based integration layer. `move_group` owns the planning scene, planning pipelines, kinematics, and execution dispatch.
- Configuration (SRDF, kinematics, limits, pipelines, controllers) is as important as code, and its schema changes across distributions, so pin versions and regenerate carefully.
- Choose planners by guarantee: sampling (OMPL) for cluttered free space, Pilz for deterministic industrial motion, optimization planners for smoothness, MTC for multi-stage tasks, Servo for reactive control.
- Production reliability comes from error-code handling, recovery ladders, mock-hardware CI, recorded-scene regression tests, and independent safety systems outside MoveIt.

**Conclusion**

A production MoveIt deployment treats planning as a service with explicit latency budgets, failure semantics, and a single-owner scene model, while keeping execution safety in dedicated controllers and hardware. Done this way, planners, IK solvers, and controllers can be swapped without changing application logic.

**Related Topics**

- `ros2_control` hardware interfaces and `joint_trajectory_controller` tuning
- OMPL planner internals (RRT*, BIT*, constrained planning) and benchmarking
- Grasp planning and perception pipelines (e.g., point-cloud segmentation, pose estimation, calibration)
- Behavior trees for orchestrating MoveIt actions
- Hand-eye calibration and TF tree design
- Robot dynamics, payload identification, and torque-aware trajectory limits
- Safety standards and safety-rated controllers for collaborative and industrial robots
- Multi-robot coordination and shared-workspace planning
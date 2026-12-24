## Motion Planning in Simulated Environments with MoveIt


### Overview

MoveIt 2 is the primary motion planning framework for ROS 2, providing collision-aware trajectory planning, kinematics, and manipulation pipeline orchestration for robotic arms and other articulated systems. Simulating MoveIt-planned motion in Gazebo allows planned trajectories to be validated against realistic physics (gravity, contact, joint limits, actuator dynamics) before execution on physical hardware, and allows planning scenes (collision objects, obstacles) to be tested against a simulated environment that mirrors the real deployment scenario.

### Key Points

- **Planning is separated from execution**: MoveIt computes a collision-free joint trajectory via a planning pipeline, then hands it off to a `FollowJointTrajectory` action interface for execution — the same execution interface Gazebo simulation (via `ros2_control`/`gz_ros2_control`) and physical hardware both implement, enabling planning validation independent of the execution target.
- **Planning Scene as the single source of truth**: MoveIt maintains a Planning Scene combining the robot's kinematic model (from URDF/SRDF), current joint state, and collision objects (from sensors, a simulated world, or manually added), against which all planned motions are checked for collision.
- **Multiple planning pipelines/plugins**: MoveIt supports pluggable planners (OMPL sampling-based planners, Pilz Industrial Motion Planner for deterministic Cartesian/joint motions, CHOMP/STOMP trajectory optimization), selectable per planning request.
- **MoveIt + Gazebo requires `ros2_control` bridging**: executing a MoveIt-planned trajectory in simulation depends on the robot's `ros2_control` hardware interface (typically `gz_ros2_control`) correctly exposing joint command/state interfaces matching MoveIt's expected joint trajectory controller.
- **Perception integration**: simulated depth cameras or LiDAR can populate the Planning Scene's Octomap collision representation, allowing manipulation planning to be tested against dynamically sensed (rather than only manually defined) obstacles.

### MoveIt-Gazebo Integration Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">MoveIt 2 + Gazebo Simulation Architecture (svg_diagram)</text>
<rect x="330" y="55" width="240" height="100" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="80" font-size="13" text-anchor="middle" font-weight="bold">move_group node</text>
<text x="450" y="100" font-size="10" text-anchor="middle">Planning pipeline orchestration</text>
<text x="450" y="115" font-size="10" text-anchor="middle">Planning Scene monitor</text>
<text x="450" y="130" font-size="10" text-anchor="middle">Kinematics + collision checking</text>
<rect x="60" y="190" width="200" height="80" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="160" y="215" font-size="12" text-anchor="middle" font-weight="bold">Planning Pipelines</text>
<text x="160" y="233" font-size="10" text-anchor="middle">OMPL / Pilz / CHOMP</text>
<text x="160" y="250" font-size="10" text-anchor="middle">STOMP</text>
<rect x="290" y="190" width="200" height="80" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="390" y="215" font-size="12" text-anchor="middle" font-weight="bold">Planning Scene</text>
<text x="390" y="233" font-size="10" text-anchor="middle">Collision objects,</text>
<text x="390" y="250" font-size="10" text-anchor="middle">Octomap, robot state</text>
<rect x="520" y="190" width="200" height="80" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="620" y="215" font-size="12" text-anchor="middle" font-weight="bold">MoveIt Servo / MTC</text>
<text x="620" y="233" font-size="10" text-anchor="middle">Real-time servoing,</text>
<text x="620" y="250" font-size="10" text-anchor="middle">Task Constructor pipelines</text>
<rect x="330" y="300" width="240" height="60" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="450" y="325" font-size="12" text-anchor="middle" font-weight="bold">FollowJointTrajectory Action</text>
<text x="450" y="343" font-size="10" text-anchor="middle">Common execution interface</text>
<rect x="150" y="400" width="240" height="60" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="270" y="425" font-size="12" text-anchor="middle" font-weight="bold">Gazebo (gz_ros2_control)</text>
<text x="270" y="443" font-size="10" text-anchor="middle">Simulated arm execution</text>
<rect x="510" y="400" width="240" height="60" rx="6" fill="#e2e8f0" stroke="#4a5568" />
<text x="630" y="425" font-size="12" text-anchor="middle" font-weight="bold">Physical Robot Driver</text>
<text x="630" y="443" font-size="10" text-anchor="middle">Real arm execution</text>
<line x1="450" y1="155" x2="160" y2="190" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="155" x2="390" y2="190" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="155" x2="620" y2="190" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="270" x2="450" y2="300" stroke="#333" stroke-width="1.5" />
<line x1="400" y1="360" x2="270" y2="400" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="500" y1="360" x2="630" y2="400" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
</svg>

### SRDF and Kinematic Configuration

The Semantic Robot Description Format (SRDF) supplements the URDF with planning-relevant semantics — planning groups, default poses, and allowed self-collision pairs — typically generated via the MoveIt Setup Assistant:

```xml
<!-- robot.srdf excerpt -->
<group name="manipulator">
  <joint name="joint_1"/>
  <joint name="joint_2"/>
  <joint name="joint_3"/>
  <joint name="joint_4"/>
  <joint name="joint_5"/>
  <joint name="joint_6"/>
</group>

<group_state name="home" group="manipulator">
  <joint name="joint_1" value="0"/>
  <joint name="joint_2" value="-1.57"/>
  <joint name="joint_3" value="0"/>
  <joint name="joint_4" value="0"/>
  <joint name="joint_5" value="0"/>
  <joint name="joint_6" value="0"/>
</group_state>

<disable_collisions link1="link_2" link2="link_3" reason="Adjacent"/>
```

### Planning Pipeline Selection

| Pipeline | Approach | Best Suited For |
| --- | --- | --- |
| OMPL (RRTConnect, RRT*, etc.) | Sampling-based, probabilistically complete | General-purpose planning through cluttered/obstacle-rich scenes |
| Pilz Industrial Motion Planner | Deterministic analytical planning (PTP, LIN, CIRC) | Predictable, repeatable industrial motions (welding, pick-and-place along defined paths) |
| CHOMP | Gradient-based trajectory optimization from an initial guess | Smooth trajectories in less cluttered spaces |
| STOMP | Stochastic trajectory optimization | Robust smoothing in moderately constrained spaces |

### Programmatic Planning and Execution (MoveIt Python API)

```python
from moveit.planning import MoveItPy
from geometry_msgs.msg import PoseStamped

def plan_and_execute(moveit_py, planning_component, logger):
    plan_result = planning_component.plan()
    if plan_result:
        robot_trajectory = plan_result.trajectory
        moveit_py.execute(robot_trajectory, controllers=[])
    else:
        logger.error("Planning failed")

moveit = MoveItPy(node_name="moveit_py_planning")
arm = moveit.get_planning_component("manipulator")

arm.set_start_state_to_current_state()

target_pose = PoseStamped()
target_pose.header.frame_id = "base_link"
target_pose.pose.position.x = 0.4
target_pose.pose.position.y = 0.1
target_pose.pose.position.z = 0.5
target_pose.pose.orientation.w = 1.0
arm.set_goal_state(pose_stamped_msg=target_pose, pose_link="end_effector")

plan_and_execute(moveit, arm, moveit.get_logger())
```

### Launch Configuration for Simulated Execution

```python
from launch import LaunchDescription
from launch_ros.actions import Node
from moveit_configs_utils import MoveItConfigsBuilder

def generate_launch_description():
    moveit_config = MoveItConfigsBuilder("my_robot").to_moveit_configs()

    move_group_node = Node(
        package="moveit_ros_move_group",
        executable="move_group",
        output="screen",
        parameters=[
            moveit_config.to_dict(),
            {"use_sim_time": True},
        ],
    )

    return LaunchDescription([move_group_node])
```

### Collision Object Injection for Testing

```python
from moveit_msgs.msg import CollisionObject, PlanningScene
from shape_msgs.msg import SolidPrimitive

def add_test_obstacle(planning_scene_pub):
    obj = CollisionObject()
    obj.header.frame_id = "world"
    obj.id = "test_box"
    primitive = SolidPrimitive()
    primitive.type = SolidPrimitive.BOX
    primitive.dimensions = [0.2, 0.2, 0.4]
    obj.primitives.append(primitive)
    obj.operation = CollisionObject.ADD

    scene = PlanningScene()
    scene.world.collision_objects.append(obj)
    scene.is_diff = True
    planning_scene_pub.publish(scene)
```

Programmatically injecting collision objects at known poses (matching or deliberately mismatched against a simulated Gazebo obstacle) is a standard technique for regression-testing planner behavior against specific obstacle configurations.

### Planning-to-Execution Test Workflow

```mermaid
flowchart TD
    A[Define test scenario: start pose, goal pose, obstacle set] --> B[Spawn robot + obstacles in Gazebo]
    B --> C[Launch move_group with use_sim_time=true]
    C --> D[Populate Planning Scene: manual collision objects<br/>or Octomap from simulated depth sensor]
    D --> E[Request plan via chosen pipeline: OMPL/Pilz/CHOMP]
    E --> F{Plan found within timeout?}
    F -- No --> G[Log planning failure, adjust scene/planner params]
    F -- Yes --> H[Validate planned trajectory: joint limits,<br/>self-collision, velocity/accel bounds]
    H --> I[Execute via FollowJointTrajectory to gz_ros2_control]
    I --> J[Monitor execution: contact forces, joint tracking error,<br/>end-effector pose accuracy]
    J --> K{Execution matches planned trajectory<br/>within tolerance?}
    K -- No --> L[Flag simulation/control mismatch]
    K -- Yes --> M[Record success metrics]
    G --> N{More scenarios?}
    L --> N
    M --> N
    N -- Yes --> A
    N -- No --> O[Aggregate manipulation test report]
```

### Kinematics and IK Solver Configuration

MoveIt relies on a configurable inverse kinematics plugin (commonly KDL's numerical IK solver, or a faster analytical/learned solver such as TRAC-IK or IKFast for specific robot geometries) to resolve Cartesian goals into joint-space targets:

```yaml
# kinematics.yaml
manipulator:
  kinematics_solver: kdl_kinematics_plugin/KDLKinematicsPlugin
  kinematics_solver_search_resolution: 0.005
  kinematics_solver_timeout: 0.05
  kinematics_solver_attempts: 3
```

[Inference] For real-time-sensitive applications (e.g., MoveIt Servo's continuous Cartesian control), a faster analytical IK solver such as IKFast — generated specifically for the robot's kinematic chain — is typically preferred over the generic numerical KDL solver, since numerical iteration introduces variable per-call latency.

### Testing Categories

| Test Category | Simulation Technique | Metric |
| --- | --- | --- |
| Collision-free planning correctness | Vary obstacle placement, planning group start/goal | Plan success rate, planning time |
| Joint limit and velocity compliance | Inspect planned trajectory against SRDF/URDF limits | Zero limit violations |
| Execution tracking fidelity | Compare planned vs. simulated-executed joint trajectory | Joint-space tracking RMSE |
| Perception-driven planning | Populate Octomap from simulated depth camera, plan around it | Successful avoidance of sensed (not just modeled) obstacles |
| Grasp/pick-and-place pipelines | Simulate gripper contact and object pickup in Gazebo physics | Grasp success rate, object displacement post-grasp |
| Cartesian path following (Pilz LIN/CIRC) | Validate straight-line/circular tool-path accuracy | Path deviation from commanded Cartesian trajectory |

### Design Considerations

- **Planning scene and simulated world must stay synchronized**: if collision objects are added to the Planning Scene manually but not reflected in the Gazebo world (or vice versa), planned trajectories may be validated against obstacles the simulated physics engine does not actually enforce, producing misleadingly optimistic or pessimistic test results.
- **Controller and trajectory execution timing**: the `FollowJointTrajectory` action's tolerance parameters (position, velocity, goal time tolerance) should be tuned consistently between simulated and physical execution targets, since overly loose simulated tolerances can mask tracking issues that would fail on physical hardware.
- **Gripper/end-effector simulation fidelity**: [Unverified] contact and grasp simulation fidelity varies significantly by physics engine (DART vs. Bullet) and contact solver parameters; grasp success rates observed in simulation should not be assumed to transfer directly to physical grasp success rates without hardware validation.
- **Perception-to-planning latency**: when using simulated sensor data to populate the Octomap, the sensor's simulated update rate and the Planning Scene monitor's refresh rate both affect how quickly dynamically introduced obstacles are reflected in planning decisions — a mismatch can allow planning against stale obstacle data.

### Related Topics

- MoveIt Task Constructor (MTC) for multi-stage manipulation pipelines
- MoveIt Servo for real-time Cartesian teleoperation/control
- Octomap integration from simulated depth sensors
- Grasp planning and simulated gripper contact modeling
- IKFast analytical inverse kinematics solver generation
- `ros2_control`/`gz_ros2_control` integration for arm execution
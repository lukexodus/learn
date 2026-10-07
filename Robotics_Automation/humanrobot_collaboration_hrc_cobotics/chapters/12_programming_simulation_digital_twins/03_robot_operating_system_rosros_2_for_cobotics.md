## Robot Operating System (ROS/ROS 2) for Cobotics


### Overview

The **Robot Operating System (ROS)** is not an operating system in the traditional sense. It is an open-source middleware framework that provides hardware abstraction, inter-process communication, package management, tooling, and a large ecosystem of reusable libraries for robot software. **ROS 2** is the second-generation redesign, built on the Data Distribution Service (DDS) standard, and addresses the limitations of ROS 1 that blocked its adoption in industrial and safety-relevant deployments.

In Human-Robot Collaboration (HRC) and cobotics, ROS 2 serves as the integration layer that connects:

- Collaborative robot arms (e.g., Universal Robots, Franka Emika, Kinova, Doosan, Techman)
- Perception stacks (RGB-D cameras, human pose estimation, LiDAR safety scanners)
- Motion planning and trajectory execution (MoveIt 2)
- Real-time control (`ros2_control`)
- Simulation and digital twins (Gazebo, Isaac Sim, NVIDIA Omniverse)
- Task-level decision-making (behavior trees, state machines)
- Human interfaces (GUIs, AR/VR, speech, gesture, force-based interaction)

**Key Points**

- ROS 2 is a *framework*, not a real-time operating system; determinism depends on the underlying OS, executor, DDS configuration, and hardware.
- ROS 2 by itself is **not a certified functional-safety system**. Safety-rated functions (protective stops, speed and separation monitoring, power and force limiting) should be implemented in certified safety controllers or PLCs, with ROS 2 acting as the non-safety-rated application layer unless a dedicated safety-certified stack is used.
- Distribution names, supported platforms, and package availability change over time; verify against the official ROS 2 documentation for the release in use.

---

### ROS 1 vs. ROS 2

| Aspect | ROS 1 | ROS 2 |
| --- | --- | --- |
| Communication | Custom TCPROS/UDPROS with central `roscore` master | DDS/RTPS (decentralized discovery, no master) |
| Real-time support | Limited | Designed for real-time-capable executors and lock-free patterns (with proper OS configuration) |
| QoS (Quality of Service) | None | Configurable per publisher/subscriber |
| Security | Minimal | SROS 2 (DDS-Security: authentication, encryption, access control) |
| Lifecycle management | Ad hoc | Managed (lifecycle) nodes |
| Multi-robot | Awkward | Native via DDS domains and namespaces |
| Platforms | Primarily Linux | Linux, Windows, macOS, RTOS targets (via micro-ROS) |
| Build system | `catkin` | `colcon` with `ament_cmake` / `ament_python` |
| Language support | C++, Python | C++ (`rclcpp`), Python (`rclpy`), plus community clients (Rust, Java, etc.) |
| Status | End-of-life (Noetic reached EOL in 2025) | Actively developed |

**Key Points**

- New cobot projects should target ROS 2. ROS 1 is retained only in legacy cells, typically bridged using `ros1_bridge`.
- The absence of a central master in ROS 2 removes a single point of failure, which matters in production cells.

---

### Core Architecture

#### Computation Graph Concepts

- **Node**: A process (or component) performing a single, well-defined computation (e.g., a camera driver, a planner, a human-tracking module).
- **Topic**: A named, typed, asynchronous publish/subscribe channel for streaming data (e.g., `/joint_states`, `/camera/color/image_raw`).
- **Service**: A synchronous request/response interaction (e.g., "enable the gripper").
- **Action**: A long-running, preemptible task with feedback and result (e.g., "execute this trajectory," "pick object X").
- **Parameter**: A node-level configuration value that can be read or changed at runtime, declared explicitly in ROS 2.
- **Message / Interface**: Typed data definitions (`.msg`, `.srv`, `.action`) compiled into language bindings.
- **Package**: The unit of software organization and distribution.
- **Workspace**: A directory tree of packages built together with `colcon`.
- **Launch file**: A Python, XML, or YAML description that starts and configures a set of nodes.

#### Layered Stack

```mermaid
flowchart TB
    subgraph APP["Application Layer"]
        A1["Task Logic / Behavior Trees"]
        A2["HRI / GUI / AR"]
        A3["Perception (Human Pose, Objects)"]
    end
    subgraph MW["ROS 2 Middleware Layer"]
        B1["rclcpp / rclpy (Client Libraries)"]
        B2["rcl (C Client Library)"]
        B3["rmw (Middleware Interface)"]
    end
    subgraph DDS["DDS Implementation"]
        C1["Fast DDS / Cyclone DDS / Connext"]
    end
    subgraph OS["Operating System"]
        D1["Linux (PREEMPT_RT optional)"]
    end
    subgraph HW["Hardware"]
        E1["Cobot Controller"]
        E2["Sensors / Cameras"]
        E3["Safety PLC / Safety Scanner"]
    end
    APP --> MW
    MW --> DDS
    DDS --> OS
    OS --> HW
```

#### Communication Patterns Compared

| Pattern | Semantics | Typical Cobot Use |
| --- | --- | --- |
| Topic | Many-to-many, fire-and-forget streaming | Joint states, force/torque data, camera streams, human skeleton poses |
| Service | Blocking request/response | Toggle gripper power, reset fault, switch controller |
| Action | Goal, feedback, result, cancel | Trajectory execution, pick-and-place, hand-over routines |
| Parameter | Configuration state | Velocity scaling, impedance gains, safety zone sizes |

---

### Quality of Service (QoS) in HRC

QoS profiles govern how data is delivered between publishers and subscribers. Mismatched QoS settings can silently prevent communication, which is a frequent cause of "no data" errors.

| QoS Policy | Options | HRC Relevance |
| --- | --- | --- |
| Reliability | `RELIABLE` / `BEST_EFFORT` | Sensor streams (camera, LiDAR) commonly use `BEST_EFFORT`; commands and configuration use `RELIABLE` |
| Durability | `VOLATILE` / `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` lets late-joining nodes receive the last message (e.g., robot description, static workspace zones) |
| History | `KEEP_LAST(N)` / `KEEP_ALL` | Small `N` for real-time streams to avoid stale data |
| Deadline | Duration | Detect missing periodic messages (e.g., human tracker dropout) |
| Lifespan | Duration | Discard stale messages (e.g., outdated human position) |
| Liveliness | `AUTOMATIC` / `MANUAL_BY_TOPIC` | Detect a crashed or hung node |

**Example**

A human-tracking node publishes skeleton poses at 30 Hz. Stale poses are hazardous, so the subscriber uses a short history and a deadline.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy
from rclpy.duration import Duration
from geometry_msgs.msg import PoseArray


class HumanPoseMonitor(Node):
    def __init__(self):
        super().__init__('human_pose_monitor')

        qos = QoSProfile(
            reliability=ReliabilityPolicy.BEST_EFFORT,
            durability=DurabilityPolicy.VOLATILE,
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            deadline=Duration(seconds=0, nanoseconds=100_000_000),  # 100 ms
        )

        self.sub = self.create_subscription(
            PoseArray, '/human/skeleton_poses', self.on_poses, qos
        )

    def on_poses(self, msg: PoseArray):
        self.get_logger().debug(f'Received {len(msg.poses)} keypoints')


def main():
    rclpy.init()
    node = HumanPoseMonitor()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

---

### ROS 2 Distributions and Setup

ROS 2 releases follow a cadence with LTS (Long-Term Support) and non-LTS versions. For production cobot cells, an LTS distribution paired with its officially supported Ubuntu LTS release is the conventional choice. [Unverified] The specific latest LTS and its support window should be confirmed on the official ROS 2 release page, since these details change over time.

#### Typical Installation (Ubuntu, Debian Packages)

```bash
# Set locale
sudo apt update && sudo apt install -y locales
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8

# Add the ROS 2 apt repository (follow the official docs for the current key/source steps)
sudo apt install -y software-properties-common curl
sudo add-apt-repository universe

# Install ROS 2 (replace <distro> with the chosen distribution, e.g., humble, jazzy)
sudo apt update
sudo apt install -y ros-<distro>-desktop ros-dev-tools

# Source the environment
source /opt/ros/<distro>/setup.bash
```

#### Creating a Workspace

```bash
mkdir -p ~/cobot_ws/src
cd ~/cobot_ws/src
ros2 pkg create --build-type ament_python cobot_monitor --dependencies rclpy geometry_msgs
cd ~/cobot_ws
colcon build --symlink-install
source install/setup.bash
```

#### Essential CLI Tools

| Command | Purpose |
| --- | --- |
| `ros2 node list` / `ros2 node info <n>` | Inspect running nodes |
| `ros2 topic list` / `echo` / `hz` / `info -v` | Inspect topics, rates, and QoS |
| `ros2 service call` | Invoke a service |
| `ros2 action send_goal` | Send an action goal |
| `ros2 param get/set/dump` | Manage parameters |
| `ros2 bag record/play` | Record and replay data (rosbag2) |
| `ros2 doctor` | Diagnose configuration issues |
| `ros2 run` / `ros2 launch` | Start nodes or launch files |
| `rqt`, `rviz2` | GUI tooling for graph inspection and visualization |

---

### The ROS 2 Ecosystem for Cobotics

#### Robot Description: URDF, Xacro, and SRDF

- **URDF** (Unified Robot Description Format): An XML description of links, joints, inertial properties, visual and collision geometry.
- **Xacro**: A macro language that makes URDF modular and parameterized (e.g., mounting a gripper and camera on a flange).
- **SRDF** (Semantic Robot Description Format): Used by MoveIt to define planning groups, named poses ("home," "handover"), and disabled collision pairs.

Minimal Xacro fragment for a tool mount:

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="cobot_cell">

  <xacro:property name="tool_mass" value="0.85"/>

  <link name="tool0"/>

  <link name="gripper_link">
    <inertial>
      <mass value="${tool_mass}"/>
      <origin xyz="0 0 0.05"/>
      <inertia ixx="0.001" iyy="0.001" izz="0.001" ixy="0" ixz="0" iyz="0"/>
    </inertial>
    <visual>
      <geometry><cylinder length="0.1" radius="0.04"/></geometry>
    </visual>
    <collision>
      <geometry><cylinder length="0.1" radius="0.04"/></geometry>
    </collision>
  </link>

  <joint name="tool0_to_gripper" type="fixed">
    <parent link="tool0"/>
    <child link="gripper_link"/>
    <origin xyz="0 0 0.0" rpy="0 0 0"/>
  </joint>
</robot>
```

Accurate inertial parameters matter in cobotics because payload errors affect gravity compensation, collision detection thresholds, and impedance control behavior.

#### Coordinate Frames: TF2

`tf2` maintains a time-buffered tree of coordinate transforms (e.g., `world → base_link → ... → tool0 → gripper_link`, and `world → camera_link → human_hand`). In HRC, TF2 is the mechanism that places human keypoints into the robot base frame.

```python
import rclpy
from rclpy.node import Node
from rclpy.time import Time
from tf2_ros import Buffer, TransformListener, TransformException


class FrameLookup(Node):
    def __init__(self):
        super().__init__('frame_lookup')
        self.buffer = Buffer()
        self.listener = TransformListener(self.buffer, self)
        self.timer = self.create_timer(0.1, self.tick)

    def tick(self):
        try:
            t = self.buffer.lookup_transform('base_link', 'human_right_hand', Time())
            p = t.transform.translation
            self.get_logger().info(f'Hand in base frame: [{p.x:.3f}, {p.y:.3f}, {p.z:.3f}]')
        except TransformException as ex:
            self.get_logger().warn(f'Transform unavailable: {ex}')


def main():
    rclpy.init()
    rclpy.spin(FrameLookup())
    rclpy.shutdown()
```

#### Control: `ros2_control`

`ros2_control` is the standard framework for hardware abstraction and real-time control loops.

- **Hardware Interface**: A plugin that talks to the robot (or simulator) and exposes *command interfaces* (position, velocity, effort) and *state interfaces*.
- **Controller Manager**: Loads, configures, activates, and switches controllers at runtime.
- **Controllers**: Plugins such as `joint_trajectory_controller`, `forward_command_controller`, `joint_state_broadcaster`, and admittance or impedance controllers.

```mermaid
flowchart LR
    MP["MoveIt 2 / Planner"] -->|"FollowJointTrajectory (action)"| JTC["joint_trajectory_controller"]
    JTC -->|"command interfaces"| RM["Resource Manager"]
    RM --> HW["Hardware Interface (plugin)"]
    HW --> ROBOT["Cobot Controller / Simulator"]
    ROBOT -->|"state interfaces"| HW
    HW --> RM
    RM --> JSB["joint_state_broadcaster"]
    JSB -->|"/joint_states"| RSP["robot_state_publisher"]
    RSP -->|"/tf"| TF["TF2 Tree"]
    CM["Controller Manager"] -. manages .-> JTC
    CM -. manages .-> JSB
```

Sample controller configuration:

```yaml
controller_manager:
  ros__parameters:
    update_rate: 500  # Hz

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    arm_controller:
      type: joint_trajectory_controller/JointTrajectoryController

arm_controller:
  ros__parameters:
    joints:
      - shoulder_pan_joint
      - shoulder_lift_joint
      - elbow_joint
      - wrist_1_joint
      - wrist_2_joint
      - wrist_3_joint
    command_interfaces:
      - position
    state_interfaces:
      - position
      - velocity
    allow_partial_joints_goal: false
    constraints:
      goal_time: 0.5
      stopped_velocity_tolerance: 0.01
```

For cobots, controllers that support compliant behavior (admittance, impedance, force/torque-based hybrid control) are commonly used. Availability varies by hardware vendor and package; verify against the specific driver and `ros2_controllers` release.

#### Motion Planning: MoveIt 2

MoveIt 2 provides motion planning, inverse kinematics, collision checking, trajectory processing, and (via MoveIt Servo) real-time teleoperation and reactive motion.

Key components:

- **Planning pipelines**: OMPL (sampling-based), Pilz Industrial Motion Planner (LIN, PTP, CIRC), CHOMP, STOMP.
- **Planning scene**: A world model containing the robot, static obstacles, and dynamic objects (including octomaps from depth cameras).
- **MoveIt Servo**: Streams Cartesian or joint velocity commands with collision and singularity avoidance, useful for hand-guiding-like or human-guided motion.
- **MoveIt Task Constructor**: Composes multi-stage manipulation tasks (approach, grasp, lift, place).

**Example** — A Python planning script using the `moveit_py` interface (API details vary between MoveIt 2 releases; confirm against the installed version):

```python
import rclpy
from moveit.planning import MoveItPy
from moveit.core.robot_state import RobotState


def main():
    rclpy.init()
    robot = MoveItPy(node_name='moveit_py_demo')
    arm = robot.get_planning_component('manipulator')

    arm.set_start_state_to_current_state()
    arm.set_goal_state(configuration_name='handover_pose')  # named pose from SRDF

    plan_result = arm.plan()
    if plan_result:
        robot.execute(plan_result.trajectory, controllers=[])
    else:
        print('Planning failed')

    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

#### Perception

- **Cameras**: `realsense-ros`, `orbbec_camera`, `zed-ros2-wrapper`, `usb_cam`, `image_pipeline` (rectification, depth processing).
- **Point clouds**: PCL, Open3D, `octomap` for occupancy.
- **Human detection and pose estimation**: Integrations with OpenPose, MediaPipe, MMPose, or NVIDIA Isaac ROS perception packages, publishing custom or standard messages (e.g., `vision_msgs`, `geometry_msgs/PoseArray`).
- **Fiducials**: AprilTag and ArUco detectors for workpiece and fixture localization.
- **Hand-eye calibration**: `easy_handeye2` and similar tools for camera-to-robot calibration.

#### Behavior and Task Orchestration

- **BehaviorTree.CPP** (and Nav2's behavior tree integration patterns): Reactive task trees for cobot logic, well suited to interruption when a human enters the workspace.
- **State machines**: `SMACC2`, `YASMIN`, or custom lifecycle-based state machines.
- **Lifecycle nodes**: Explicit `unconfigured → inactive → active → finalized` states, allowing deterministic startup and shutdown ordering of critical nodes.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
    Finalized --> [*]
```

#### Vendor and Community Drivers

Numerous cobot vendors provide or are supported by ROS 2 drivers. Examples include:

- Universal Robots (`Universal_Robots_ROS2_Driver`)
- Franka Emika (`franka_ros2`)
- Kinova (`ros2_kortex`)
- Doosan (`doosan-robot2`)
- Techman (`tmr_ros2`)
- ABB, FANUC, KUKA via community or vendor packages of varying maturity

[Unverified] Feature completeness (e.g., force mode, real-time streaming, safety I/O access) differs between drivers and versions. Verify against each driver's documentation.

---

### Building a Human-Aware Cobot Application

#### Reference Architecture

```mermaid
flowchart TB
    CAM["RGB-D Camera"] --> HPE["Human Pose Estimator Node"]
    LIDAR["Safety LiDAR / Area Scanner"] --> SAFE_IO["Safety PLC (certified)"]
    HPE -->|"/human/skeleton_poses"| SSM["Separation Monitor Node"]
    TF["TF2"] --> SSM
    SSM -->|"/safety/speed_scale"| SCALER["Speed Scaling Node"]
    BT["Behavior Tree Task Manager"] -->|"goals"| MOVEIT["MoveIt 2"]
    MOVEIT --> SCALER
    SCALER --> CTRL["ros2_control Controllers"]
    CTRL --> ROBOT["Cobot Hardware"]
    SAFE_IO -->|"hardwired safe stop"| ROBOT
    SAFE_IO -. "status (non-safety)" .-> BT
    HMI["HMI / AR Interface"] <--> BT
```

In this architecture, the ROS 2 layer performs **application-level** human awareness (e.g., adaptive speed scaling, task adaptation), while the **safety-rated** protective stop path is hardwired through a certified safety controller. This separation is a widely followed design pattern.

#### Speed and Separation Monitoring (SSM) Node

ISO/TS 15066 and ISO 10218 describe the collaborative operation modes, including speed and separation monitoring. The protective separation distance $S_p$ at time $t_0$ is commonly expressed as:

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h$: distance the human travels during the total stopping time (approx. $v_h \cdot (T_r + T_s)$)
- $S_r$: distance the robot travels during its reaction time
- $S_s$: robot stopping distance
- $C$: intrusion distance (how far the human can reach into the hazard zone before detection)
- $Z_d$: position uncertainty of the human (sensor)
- $Z_r$: position uncertainty of the robot

Exact formulations and terms should be taken from the current normative standard text. The following node is a simplified illustration, not a safety-certified implementation.

**Example**

```python
import math
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from geometry_msgs.msg import PoseArray
from std_msgs.msg import Float64
from tf2_ros import Buffer, TransformListener, TransformException
from rclpy.time import Time


class SeparationMonitor(Node):
    """Application-level speed scaling based on human-robot distance.
    NOT a certified safety function."""

    def __init__(self):
        super().__init__('separation_monitor')

        self.declare_parameter('robot_frame', 'tool0')
        self.declare_parameter('stop_distance', 0.5)     # m
        self.declare_parameter('slow_distance', 1.5)     # m
        self.declare_parameter('human_topic', '/human/skeleton_poses')

        self.buffer = Buffer()
        self.tf_listener = TransformListener(self.buffer, self)

        qos = QoSProfile(reliability=ReliabilityPolicy.BEST_EFFORT,
                         history=HistoryPolicy.KEEP_LAST, depth=1)
        self.sub = self.create_subscription(
            PoseArray,
            self.get_parameter('human_topic').value,
            self.on_humans, qos)

        self.pub = self.create_publisher(Float64, '/safety/speed_scale', 10)

    def on_humans(self, msg: PoseArray):
        robot_frame = self.get_parameter('robot_frame').value
        d_stop = self.get_parameter('stop_distance').value
        d_slow = self.get_parameter('slow_distance').value

        try:
            tf = self.buffer.lookup_transform(msg.header.frame_id, robot_frame, Time())
        except TransformException as ex:
            self.get_logger().warn(f'TF unavailable: {ex}')
            self.publish_scale(0.0)  # fail-safe: no motion permission if pose unknown
            return

        rp = tf.transform.translation
        if not msg.poses:
            self.publish_scale(1.0)
            return

        min_d = min(
            math.dist((rp.x, rp.y, rp.z), (p.position.x, p.position.y, p.position.z))
            for p in msg.poses
        )

        if min_d <= d_stop:
            scale = 0.0
        elif min_d >= d_slow:
            scale = 1.0
        else:
            scale = (min_d - d_stop) / (d_slow - d_stop)

        self.publish_scale(scale)

    def publish_scale(self, value: float):
        out = Float64()
        out.data = float(value)
        self.pub.publish(out)


def main():
    rclpy.init()
    rclpy.spin(SeparationMonitor())
    rclpy.shutdown()
```

**Key Points**

- The node fails toward safe behavior (scale `0.0`) when transforms are unavailable.
- The published scale must be consumed by something that actually limits motion (e.g., a trajectory-scaling controller, the vendor's speed-scaling interface, or MoveIt Servo velocity limits).
- A latency budget should be measured end to end (camera → detection → TF → scale → controller); [Inference] latencies of tens to hundreds of milliseconds are common in vision-based pipelines and must be included in $S_p$ calculations.

#### Launch File Composition

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    use_sim = LaunchConfiguration('use_sim')

    return LaunchDescription([
        DeclareLaunchArgument('use_sim', default_value='true'),

        Node(
            package='robot_state_publisher',
            executable='robot_state_publisher',
            parameters=[{'use_sim_time': use_sim}],
        ),
        Node(
            package='cobot_monitor',
            executable='separation_monitor',
            name='separation_monitor',
            parameters=[{
                'stop_distance': 0.6,
                'slow_distance': 1.8,
                'use_sim_time': use_sim,
            }],
        ),
    ])
```

---

### Actions: Long-Running Cobot Tasks

Actions suit tasks like a hand-over routine, where feedback (progress) and cancellation (human steps back) are both required.

**Example** — Action server skeleton in Python:

```python
import time
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.node import Node
from action_tutorials_interfaces.action import Fibonacci  # placeholder interface for illustration


class HandoverServer(Node):
    def __init__(self):
        super().__init__('handover_server')
        self._server = ActionServer(
            self, Fibonacci, 'handover',
            execute_callback=self.execute,
            goal_callback=lambda g: GoalResponse.ACCEPT,
            cancel_callback=lambda g: CancelResponse.ACCEPT,
        )

    def execute(self, goal_handle):
        feedback = Fibonacci.Feedback()
        for i in range(goal_handle.request.order):
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                return Fibonacci.Result()
            feedback.partial_sequence = [i]
            goal_handle.publish_feedback(feedback)
            time.sleep(0.2)
        goal_handle.succeed()
        return Fibonacci.Result()
```

In a real deployment, a custom `.action` interface would define goal, result, and feedback fields for the specific task (e.g., `object_id`, `handover_pose`, `progress`).

---

### Real-Time Considerations

ROS 2 was designed to permit real-time-capable systems, but real-time behavior must be engineered.

| Layer | Consideration |
| --- | --- |
| OS | Use a `PREEMPT_RT`-patched Linux kernel for bounded latency; isolate CPU cores; set thread priorities and memory locking (`mlockall`) |
| Executor | `SingleThreadedExecutor` vs. `MultiThreadedExecutor`; callback groups control concurrency; the default executor can exhibit non-deterministic scheduling under load |
| Memory | Avoid dynamic allocation in the control loop; pre-allocate messages; use loaned messages / zero-copy where the RMW supports it |
| DDS | Tune transport (shared memory for intra-host), discovery settings, and QoS; DDS vendor choice affects latency and jitter |
| Separation | Keep the hard real-time control loop inside `ros2_control` (or the vendor controller), and keep planning/perception in non-real-time nodes |
| Composition | Run multiple nodes as *components* in one process to eliminate serialization and IPC overhead |

Component-based composition example:

```bash
ros2 run rclcpp_components component_container
ros2 component load /ComponentManager cobot_perception cobot_perception::HumanTracker
```

**Key Points**

- A `ros2_control` update rate of 500 Hz to 1 kHz is common for arm control, but achievable rates depend on hardware and the vendor's controller interface. [Inference] Some cobots only accept commands at fixed rates (e.g., 125 Hz or 500 Hz depending on model and firmware).
- Use `ros2 topic hz`, `ros2_tracing`, and `ros2 doctor` to profile timing.
- Real-time guarantees should be validated empirically with tools like `cyclictest` under representative load.

---

### Security: SROS 2

Networked cobot cells are part of the industrial attack surface. SROS 2 provides DDS-Security features:

- **Authentication** via X.509 certificates
- **Access control** via signed permissions files (which nodes may publish/subscribe to which topics)
- **Encryption** of data in transit

```bash
# Create a keystore and enclave for a node
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /cobot/separation_monitor

# Enable security at runtime
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run cobot_monitor separation_monitor --ros-args --enclave /cobot/separation_monitor
```

Additional practices: network segmentation (VLANs), isolating DDS domains with `ROS_DOMAIN_ID`, restricting DDS multicast, and controlling physical access to the cell network. Security overhead can affect latency; measure it in the target configuration.

---

### Simulation and Digital Twins with ROS 2

| Simulator | Notes |
| --- | --- |
| **Gazebo** (Gazebo Sim, formerly Ignition) | Native ROS 2 integration via `ros_gz`; physics engines (DART, Bullet, others); sensor plugins |
| **NVIDIA Isaac Sim** | Photorealistic rendering, synthetic data generation, ROS 2 bridge, PhysX-based physics |
| **Webots** | Open-source simulator with ROS 2 interface |
| **MuJoCo** | Accurate contact dynamics; ROS 2 wrappers are community-maintained |
| **CoppeliaSim** | Multi-language, ROS 2 plugin support |
| **Vendor URSim / offline simulators** | Run the actual controller firmware for higher fidelity; often integrate with ROS 2 drivers |

Simulation workflow for HRC development:

```mermaid
flowchart LR
    A["URDF/Xacro + Cell CAD"] --> B["Simulator (Gazebo / Isaac Sim)"]
    B --> C["ros2_control (sim hardware interface)"]
    C --> D["MoveIt 2 + Application Nodes"]
    E["Simulated Human Model / Animation"] --> B
    D --> F["Metrics: cycle time, min separation, stop events"]
    F --> G["Iterate on Design and Parameters"]
    G --> D
    D --> H["Deploy to Real Cell (swap hardware interface)"]
```

Use `use_sim_time` consistently: when simulation publishes `/clock`, all nodes should set `use_sim_time: true` so that TF, timers, and message timestamps remain coherent.

For a **digital twin**, ROS 2 bridges typically synchronize state (joint states, tool state, workpiece poses) between the physical cell and a simulated replica, supporting monitoring, what-if analysis, and offline planning.

**Key Points**

- Simulated humans (scripted actors, motion-capture replays, or generated trajectories) enable repeatable HRC scenario testing before physical trials.
- Sim-to-real gaps (contact modeling, sensor noise, controller latency, friction) mean simulation results serve as evidence for design, not validation of safety. [Inference] Physical validation and risk assessment remain required.

---

### Data Recording, Replay, and Analysis

`rosbag2` records topics, services (in newer releases), and transforms for replay and offline analysis.

```bash
# Record selected topics with MCAP storage (where supported)
ros2 bag record -s mcap /joint_states /tf /tf_static /human/skeleton_poses /safety/speed_scale

# Replay in simulated time
ros2 bag play my_bag --clock
```

HRC-specific uses:

- Post-incident analysis of protective stops
- Building datasets for learning from demonstration
- Regression testing perception and separation logic against recorded human motion
- Visualization with Foxglove, PlotJuggler, or `rviz2`

---

### Testing and CI/CD

| Level | Tooling |
| --- | --- |
| Unit tests | `pytest` (Python), `gtest`/`gmock` (C++) via `ament_cmake_gtest` / `ament_cmake_pytest` |
| Linting | `ament_lint_auto`, `ament_flake8`, `ament_cpplint`, `ament_clang_tidy` |
| Integration tests | `launch_testing` to start nodes and assert on topic outputs |
| Simulation tests | Headless Gazebo in CI with scripted scenarios |
| Bag-based regression | Replay recorded data and check outputs |
| CI | GitHub Actions / GitLab CI with `ros-industrial/industrial_ci` or Docker images (`osrf/ros`) |

Containerization with Docker or `devcontainers` provides reproducible environments; deployment on edge computers commonly uses Docker with `--network host` (or carefully configured DDS discovery) and device passthrough for cameras and USB peripherals.

---

### Micro-ROS and Embedded Peripherals

**micro-ROS** brings ROS 2 to microcontrollers (e.g., STM32, ESP32, Teensy) using DDS-XRCE with a micro-ROS Agent on a host computer. In cobotics it is useful for:

- Custom end-effectors and grippers
- Tactile and force sensor arrays
- Wearable sensors for human monitoring (IMUs, EMG)
- Emergency-stop button and indicator light interfaces (non-safety-rated signaling)

---

### Integration with Human Interfaces

- **GUI / dashboards**: `rqt` plugins, Foxglove Studio, web apps using `rosbridge_suite` (WebSocket) or `foxglove_bridge`.
- **AR/VR**: Unity or Unreal Engine integrations (e.g., `ROS-TCP-Connector` with Unity Robotics Hub) for holographic robot intent visualization and programming.
- **Speech and gesture**: Nodes wrapping speech recognition/synthesis or gesture classifiers publishing high-level intents as messages.
- **Kinesthetic teaching / hand guiding**: Admittance controllers plus recording of trajectories for replay.
- **Explainability**: Publishing planned paths as `visualization_msgs/MarkerArray` or projecting them into the workspace improves operator trust and predictability.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Subscriber receives nothing | QoS incompatibility (e.g., subscriber `RELIABLE` vs. publisher `BEST_EFFORT`) | Inspect with `ros2 topic info -v`; align QoS |
| Nodes on different machines cannot see each other | Firewall, multicast blocked, mismatched `ROS_DOMAIN_ID`, different RMW | Check network, domain ID, and `RMW_IMPLEMENTATION`; consider discovery server |
| TF "extrapolation into the future/past" errors | Clock mismatch, `use_sim_time` inconsistent, high latency | Set `use_sim_time` uniformly; verify timestamps; increase buffer tolerance |
| High CPU or latency with images | Serialization overhead, large messages over DDS | Use composition, shared memory transport, compressed transport, or intra-process communication |
| Controller fails to activate | Missing interfaces, misnamed joints, hardware interface not initialized | Check `ros2 control list_hardware_interfaces` and controller YAML |
| Robot jerks or faults on trajectory start | Non-zero start velocity mismatch, timestamp issues, limits exceeded | Check trajectory continuity, velocity/acceleration limits, controller tolerances |
| Works in simulation but not on hardware | Unmodeled latency, payload errors, driver differences | Compare with recorded data; validate inertial parameters and controller gains |

---

### Standards and Compliance Context

ROS 2 usage in collaborative applications is typically situated within these frameworks:

- **ISO 10218-1/-2**: Safety requirements for industrial robots and robot systems
- **ISO/TS 15066**: Collaborative robot operation (speed and separation monitoring, power and force limiting, hand guiding, safety-rated monitored stop)
- **ISO 13849-1 / IEC 62061**: Functional safety of control systems (Performance Levels, SIL)
- **IEC 61508**: Functional safety of electrical/electronic/programmable systems
- **IEC 62443**: Industrial cybersecurity

Standard revisions and their numbering evolve, so consult the current published versions. Efforts exist to bring ROS 2 into safety-certified contexts (for example, work from the ROS 2 Safety Working Group and commercial safety-certified ROS-based products), but [Unverified] the maturity and certification status of any specific stack should be confirmed with the vendor and a notified body.

**Conclusion**

ROS 2 gives cobotics developers a modular, standards-based, and extensible middleware to integrate manipulators, perception, planning, human interfaces, and simulation. Its strengths in HRC are the mature ecosystem (MoveIt 2, `ros2_control`, TF2, Nav2-style behavior trees), configurable QoS, security tooling, and strong simulation and digital-twin integration. Its limitations concern deterministic real-time behavior without careful engineering and the absence of built-in functional-safety certification, so best practice is to pair ROS 2 application logic with certified safety hardware and rigorous validation.

---

### Related Topics

- MoveIt 2 Motion Planning and MoveIt Servo for Human-Guided Motion
- `ros2_control` Hardware Interface Development and Custom Controllers
- Admittance and Impedance Control Implementation in ROS 2
- Human Pose Estimation Pipelines with Isaac ROS and MediaPipe
- BehaviorTree.CPP for Collaborative Task Orchestration
- Gazebo and Isaac Sim Human Actor Simulation for HRC Scenarios
- Digital Twin Synchronization Architectures (ROS 2, OPC UA, MQTT)
- micro-ROS for Custom End-Effectors and Wearable Sensors
- SROS 2 Hardening and Network Architecture for Industrial Cells
- Real-Time Linux (PREEMPT_RT) Tuning for ROS 2 Control Loops
- Safety-Rated Monitoring Architectures and ISO/TS 15066 Compliance
- ROS 2 Tracing, Profiling, and Latency Budgeting
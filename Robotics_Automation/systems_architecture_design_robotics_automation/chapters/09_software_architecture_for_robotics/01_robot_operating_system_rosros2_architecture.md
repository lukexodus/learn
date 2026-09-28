## Robot Operating System (ROS/ROS2) Architecture


### Overview and Design Philosophy

Robot Operating System (ROS) is not an operating system in the kernel sense — it is a middleware framework that runs atop a host OS (typically Linux) and provides libraries, tools, and conventions for building distributed robotic systems. The core design philosophy centers on **modularity through process isolation**: a robot's software is decomposed into many small, single-purpose programs (nodes) that communicate over well-defined interfaces rather than one monolithic binary.

ROS1 (the original, now end-of-life as of "Noetic Ninjemys," maintained through May 2025) and ROS2 (the current standard, distributions named alphabetically — "Humble Hawksbill," "Iron Irwini," "Jazzy Jalisco," "Kilted Kaiju") share this philosophical core but differ substantially in underlying transport and architecture. ROS2 was a ground-up redesign addressing ROS1's structural weaknesses: no built-in security, a single point of failure in the master node, poor real-time support, and no production-grade multi-robot or embedded story.

### ROS1 Architecture: Master-Based Discovery

ROS1's architecture depends on a centralized **ROS Master** — a single process (`roscore`) that acts as a nameserver and handles registration/lookup for nodes, topics, and services. Nodes advertise topics they publish, subscribe to topics of interest, and offer or call services, all mediated through XML-RPC calls to the master. Once two nodes are matched (a publisher and subscriber on the same topic name), the master steps out of the loop, and the nodes communicate peer-to-peer over TCPROS (or UDPROS) using ROS1's own serialization.

The critical weakness: **the master is a single point of failure**. If `roscore` dies, no new connections can be established (existing peer-to-peer links survive, but the system cannot reconfigure). This made ROS1 unsuitable for production multi-robot fleets or systems requiring high availability.

### ROS2 Architecture: DDS-Based Discovery

ROS2 eliminates the master entirely and delegates discovery, transport, and serialization to the **Data Distribution Service (DDS)** standard, an OMG (Object Management Group) specification widely used in aerospace, defense, and industrial control systems. DDS provides:

- **Decentralized discovery**: nodes broadcast their presence and capabilities (topics, types, QoS) via a discovery protocol (typically Simple Discovery Protocol, SDP) and dynamically form connections with no central broker.
- **Quality of Service (QoS) policies**: fine-grained control over reliability, durability, history, and deadline — critical for real-time robotics where dropped sensor data behaves differently than dropped command data.
- **Pluggable middleware**: ROS2's `rmw` (ROS Middleware) abstraction layer lets you swap DDS vendors (Fast DDS/eProsima, Cyclone DDS, RTI Connext, Zenoh via `rmw_zenoh_cpp`) without changing application code.

```mermaid
graph TB
    subgraph ROS1["ROS1: Centralized Master"]
        M[ROS Master / roscore]
        N1[Node A - Publisher]
        N2[Node B - Subscriber]
        N1 -.XML-RPC registration.-> M
        N2 -.XML-RPC registration.-> M
        M -.match notification.-> N1
        M -.match notification.-> N2
        N1 ==TCPROS peer-to-peer==> N2
    end

    subgraph ROS2["ROS2: Decentralized DDS"]
        RN1[Node A - Publisher]
        RN2[Node B - Subscriber]
        RN1 <-.DDS Discovery SPDP/SEDP.-> RN2
        RN1 ==RTPS over UDP==> RN2
    end
```

### The ROS Computation Graph

Both ROS1 and ROS2 model a running system as a **computation graph**: a network of nodes connected by communication primitives. Understanding this graph is foundational to understanding ROS architecture at any level.

**Nodes** are the atomic unit of computation — a single process (in ROS1) or, more flexibly in ROS2, potentially multiple nodes composed into one process (see "Component Composition" below). A node typically wraps one logical responsibility: a lidar driver, a path planner, a motor controller.

**Topics** implement the publish-subscribe pattern for streaming, asynchronous, many-to-many data flow — sensor readings, odometry, velocity commands. Publishers and subscribers are decoupled; neither needs to know the other exists, only the topic name and message type.

**Services** implement synchronous request-response for operations with a clear call-and-reply semantic, such as "recompute the global costmap now" or "trigger the gripper to close." Services are one-to-one per call and blocking by default.

**Actions** (built on topics and services internally) handle long-running, preemptible tasks with feedback — "navigate to this waypoint," which may take 30 seconds, can be cancelled mid-execution, and should report progress. An action has a goal, feedback stream, and result.

**Parameters** provide per-node configuration (a node's runtime-tunable settings, e.g., a PID gain or a topic remap), accessible and settable at runtime through a parameter server (ROS1) or per-node parameter services (ROS2).

```mermaid
graph LR
    subgraph Sensors
        Lidar[Lidar Driver Node]
        IMU[IMU Driver Node]
        Camera[Camera Driver Node]
    end

    subgraph Perception
        SLAM[SLAM Node]
        ObjDet[Object Detection Node]
    end

    subgraph Planning
        GlobalPlan[Global Planner Node]
        LocalPlan[Local Planner / Controller Node]
    end

    subgraph Actuation
        MotorDrv[Motor Driver Node]
    end

    Lidar -- /scan --> SLAM
    IMU -- /imu/data --> SLAM
    Camera -- /image_raw --> ObjDet
    SLAM -- /map, /odom --> GlobalPlan
    ObjDet -- /detections --> LocalPlan
    GlobalPlan -- /global_plan --> LocalPlan
    LocalPlan -- /cmd_vel --> MotorDrv
```

### Communication Primitives in Detail

#### Topics and Messages

A message is a strongly typed data structure defined in a `.msg` file (ROS1) or `.msg`/`.srv`/`.action` IDL-like files (ROS2), compiled into native language bindings (C++, Python, etc.) at build time. Message fields are primitive types, arrays, or nested message types.



```
# geometry_msgs/msg/Twist.msg
Vector3 linear
Vector3 angular
```

Publishing is fire-and-forget:

```python
# ROS2 Python (rclpy) publisher example
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Twist

class VelocityPublisher(Node):
    def __init__(self):
        super().__init__('velocity_publisher')
        self.publisher_ = self.create_publisher(Twist, 'cmd_vel', 10)
        self.timer = self.create_timer(0.1, self.timer_callback)

    def timer_callback(self):
        msg = Twist()
        msg.linear.x = 0.5
        msg.angular.z = 0.0
        self.publisher_.publish(msg)
```

The `10` above is the QoS history depth — a simplified QoS profile shorthand. ROS2's full QoS system allows independent tuning per publisher/subscriber pairing.

#### Quality of Service (QoS) in ROS2

This is one of the most consequential architectural differences from ROS1 and deserves explicit treatment:

| QoS Policy | Options | Typical Use |
| --- | --- | --- |
| Reliability | `RELIABLE`, `BEST_EFFORT` | Reliable for commands/state; best-effort for high-rate sensor streams (e.g., camera) where a dropped frame is acceptable |
| Durability | `VOLATILE`, `TRANSIENT_LOCAL` | Transient-local lets late-joining subscribers receive the last published message (e.g., a static map) |
| History | `KEEP_LAST(n)`, `KEEP_ALL` | Keep-last bounds memory use; keep-all is rare and risky for high-rate topics |
| Deadline | duration | Node is notified if expected publish rate is not met |
| Liveliness | `AUTOMATIC`, `MANUAL_BY_TOPIC` | Detects node/publisher failure for safety-critical systems |

A publisher and subscriber with **incompatible QoS profiles will silently fail to connect** — this is a common source of "my subscriber callback never fires" bugs for engineers new to ROS2, since there is no runtime error, just an absent connection. `ros2 topic info -v` surfaces QoS mismatches during debugging.

#### Services

```python
# ROS2 service client (rclpy)
from example_interfaces.srv import AddTwoInts
import rclpy
from rclpy.node import Node

class MinimalClient(Node):
    def __init__(self):
        super().__init__('minimal_client')
        self.cli = self.create_client(AddTwoInts, 'add_two_ints')
        while not self.cli.wait_for_service(timeout_sec=1.0):
            self.get_logger().info('service not available, waiting...')
        self.req = AddTwoInts.Request()

    def send_request(self, a, b):
        self.req.a = a
        self.req.b = b
        return self.cli.call_async(self.req)
```

Services block the calling thread by default in synchronous form (`call()`), though `call_async()` returns a future to avoid stalling a node's executor — a critical distinction, since blocking a node's single-threaded executor on a service call can deadlock the graph if the service handler itself depends on that same node's other callbacks.

#### Actions

Actions are composed of three DDS-backed channels: a goal service, a result service, and a feedback topic. The `nav2` (Nav2, the ROS2 navigation stack) `NavigateToPose` action is the canonical example — a client sends a goal pose, receives periodic feedback (current pose, distance remaining), and can cancel mid-execution, with the server returning a terminal result (`SUCCEEDED`, `ABORTED`, `CANCELED`).

```mermaid
sequenceDiagram
    participant Client
    participant ActionServer
    Client->>ActionServer: Goal Request (target pose)
    ActionServer-->>Client: Goal Accepted
    loop Execution
        ActionServer-->>Client: Feedback (distance remaining)
    end
    alt Success
        ActionServer-->>Client: Result: SUCCEEDED
    else Preempted
        Client->>ActionServer: Cancel Request
        ActionServer-->>Client: Result: CANCELED
    end
```

### Node Composition and Executors

ROS2 introduces **component composition**: nodes written as loadable libraries (`rclcpp_components` in C++) can be composed into a single OS process at launch time, rather than always running as separate processes. This is an architectural lever for latency-sensitive pipelines — intra-process communication between composed nodes can bypass DDS serialization entirely, passing shared pointers directly when QoS is compatible.

An **Executor** governs how a node's callbacks (subscriptions, timers, services) are scheduled onto threads:

- `SingleThreadedExecutor`: all callbacks for all nodes managed by the executor run sequentially on one thread. Simple, deterministic, but a slow callback blocks everything else.
- `MultiThreadedExecutor`: callbacks are dispatched across a thread pool, enabling concurrency but requiring careful use of **Callback Groups** (`MutuallyExclusive` or `Reentrant`) to control which callbacks may run concurrently and avoid race conditions on shared node state.

This executor model is a common point of confusion: a node itself does not "own" a thread by default — it is the executor that drives it, and multiple nodes can share one executor and its thread pool.

### The TF2 Transform System

Robots are physical systems with multiple coordinate frames — base link, sensor mounts, map frame, odometry frame — and the relationships between them change over time (a wheel rotates, an arm moves, odometry drifts). **TF2** is ROS's architecture for tracking these relationships as a time-varying tree of coordinate transforms, broadcast over the `/tf` and `/tf_static` topics.

```mermaid
graph TD
    map[map] --> odom[odom]
    odom --> base_link[base_link]
    base_link --> lidar_link[lidar_link]
    base_link --> camera_link[camera_link]
    base_link --> imu_link[imu_link]
```

The `map -> odom -> base_link` chain is conventional in ROS navigation architectures: `map -> odom` is corrected discontinuously by localization (to fix drift), while `odom -> base_link` is continuous, high-frequency dead-reckoning odometry. This separation exists specifically so that consumers needing smooth, continuous motion (a local controller) can use `odom`, while consumers needing globally accurate position (a global planner) use `map`.

### Launch System Architecture

ROS2 launch files (Python-based, `launch_ros`) declaratively describe which nodes to start, with what parameters, remappings, and namespaces, and can express conditional logic, event handlers, and composition into containers.

```python
# ROS2 launch file example
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_robot_bringup',
            executable='motor_controller',
            name='motor_controller',
            parameters=[{'wheel_radius': 0.05, 'max_velocity': 1.5}],
            remappings=[('cmd_vel', 'safe_cmd_vel')]
        ),
    ])
```

Remapping — redirecting a node's default topic/service names at launch time without modifying source — is a key architectural mechanism enabling **node reuse across robots**: the same `motor_controller` binary can be deployed on different robot platforms by remapping its I/O to platform-specific topic names.

### Build System: ament and colcon

ROS2 packages are built via `colcon`, a meta-build tool that orchestrates per-package build systems (`ament_cmake` for C++, `ament_python` for Python) across a workspace, resolving inter-package dependencies via topological sort. The output is an "install space" with a generated `setup.bash`/`local_setup.bash` establishing the `AMENT_PREFIX_PATH` and `PYTHONPATH` needed for runtime package/message discovery.



```
colcon build --symlink-install --packages-select my_robot_pkg
```

`--symlink-install` symlinks Python source and non-compiled resources into the install space rather than copying, letting Python edits take effect without rebuilding — a significant development-loop optimization.

### Real-Time and Embedded Considerations

ROS2's DDS foundation, layered on standard Linux with a non-real-time kernel and Python/C++ garbage-collection-free but still non-deterministic scheduling, does not by itself guarantee hard real-time behavior. Production real-time robotics architectures typically combine:

- A **PREEMPT_RT** patched Linux kernel for deterministic scheduling latency
- `rmw` implementations tuned or certified for real-time use (Cyclone DDS, Connext with real-time configurations)
- Careful executor and callback-group design to bound worst-case callback latency
- Micro-ROS for resource-constrained microcontrollers (MCUs), which implements a subset of the ROS2 client library (`rclc`) atop a real-time OS (FreeRTOS, Zephyr) or bare metal, bridging to the main ROS2 graph via a serial or UDP transport agent

[Inference] The specific real-time guarantees achievable depend heavily on kernel configuration, DDS vendor, and hardware, and should be validated through system-specific latency testing rather than assumed from the framework alone.

### Security Architecture (SROS2)

ROS2's security layer, **SROS2**, builds on the DDS-Security specification to provide authentication, access control, and encryption at the middleware level — addressing a complete absence of security in ROS1, where any process on the network could publish/subscribe to any topic. SROS2 uses X.509 certificates and a keystore to enforce per-node permissions (which topics a node may publish/subscribe/call), critical for any robot deployed outside a fully trusted, isolated network.

### Multi-Robot and Namespace Architecture

DDS's decentralized discovery natively supports multi-robot systems, but without partitioning, all robots on the same network segment would see each other's topics. The standard architectural pattern is **ROS_DOMAIN_ID** partitioning (an environment variable, `0`–`232`, that scopes DDS discovery to isolate independent ROS2 systems on the same physical network) combined with **namespacing** (prefixing each robot's nodes/topics with a unique identifier, e.g., `/robot1/cmd_vel`, `/robot2/cmd_vel`) for robots that must share a domain but remain addressable independently — for example, a fleet manager coordinating multiple robots that still need to observe each other's positions.

**Key Points**

- ROS1 uses a centralized master for discovery (single point of failure); ROS2 uses decentralized DDS-based discovery.
- The computation graph — nodes, topics, services, actions, parameters — is the conceptual model underlying both versions, but ROS2 adds fine-grained QoS control per connection.
- Mismatched QoS profiles between publisher and subscriber cause silent connection failure in ROS2, a frequent debugging pitfall.
- TF2 models coordinate frame relationships as a time-varying tree; the `map -> odom -> base_link` split separates globally corrected pose from continuous odometry.
- Executors (single- vs multi-threaded) govern callback scheduling and are distinct from nodes themselves; callback groups control concurrency safety.
- SROS2 adds authentication/authorization/encryption absent in ROS1.
- Hard real-time behavior requires additional architecture (PREEMPT_RT, tuned `rmw`, micro-ROS) beyond ROS2's defaults.

**Related Topics**

- Nav2 (ROS2 Navigation Stack) architecture and behavior trees
- MoveIt2 motion planning framework architecture
- micro-ROS and embedded/MCU integration patterns
- DDS vendor comparison: Fast DDS, Cyclone DDS, RTI Connext, Zenoh (`rmw_zenoh`)
- ROS2 lifecycle nodes and managed node state machines
- Gazebo/Ignition simulation integration with ROS2
- URDF/Xacro robot description architecture
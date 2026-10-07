## ROS 2 Architecture: Nodes, Topics, Services, Actions


### Overview

ROS 2 (Robot Operating System 2) is a middleware framework for building distributed robotic systems, built on top of the DDS (Data Distribution Service) standard for interprocess communication. Unlike ROS 1's centralized master-based architecture, ROS 2 uses a fully decentralized discovery and communication model, where independent processes called **nodes** communicate through **topics** (asynchronous publish/subscribe), **services** (synchronous request/response), and **actions** (asynchronous, long-running, goal-oriented tasks with feedback and cancellation). This architecture is foundational to simulation workflows, since Gazebo, Isaac Sim, and other simulators typically expose sensor data, actuator commands, and control interfaces to ROS 2 through this same node/topic/service/action model, whether via native bridges or plugin-based transports.

### Key Points

- **Decentralized discovery**: Nodes discover each other automatically via DDS discovery protocols, with no single point of failure equivalent to ROS 1's `roscore`.
- **Communication patterns are chosen by data semantics**: continuous streaming data uses topics, discrete request/response operations use services, and long-running goal-directed tasks use actions.
- **Quality of Service (QoS) is configurable per communication channel**, allowing tuning for reliability, durability, and latency trade-offs appropriate to sensor streams vs. control commands.
- **Language-agnostic**: Nodes can be implemented in C++ (`rclcpp`) or Python (`rclpy`), and interoperate transparently since messages are serialized via a common IDL (Interface Definition Language).
- **Composability**: Multiple nodes can be composed into a single process (component nodes) to reduce serialization/IPC overhead, or run as fully separate processes for fault isolation.

### Nodes

A **node** is the fundamental unit of computation in ROS 2 — a process (or, with composition, a lightweight in-process component) that performs a specific function: reading a sensor, running a controller, performing localization, etc. Each node has a unique name within its namespace and can simultaneously publish/subscribe to topics, offer/call services, and act as an action server/client.

```python
import rclpy
from rclpy.node import Node

class MinimalNode(Node):
    def __init__(self):
        super().__init__('minimal_node')
        self.get_logger().info('Node started')

def main():
    rclpy.init()
    node = MinimalNode()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

Nodes are managed by an **executor**, which controls how callbacks (subscriptions, timers, service handlers) are scheduled onto threads. ROS 2 provides a `SingleThreadedExecutor` (default) and `MultiThreadedExecutor`, as well as callback groups (`MutuallyExclusiveCallbackGroup`, `ReentrantCallbackGroup`) to control concurrency between callbacks within a node.

### Topics (Publish/Subscribe)

Topics implement an asynchronous, many-to-many publish/subscribe pattern for streaming data. A publisher sends messages of a defined type on a named topic; any number of subscribers can receive them independently, with no direct coupling between publisher and subscriber lifecycles.

```python
from std_msgs.msg import Float64

class SensorPublisher(Node):
    def __init__(self):
        super().__init__('sensor_publisher')
        self.publisher = self.create_publisher(Float64, 'sensor/temperature', 10)
        self.timer = self.create_timer(0.1, self.publish_reading)

    def publish_reading(self):
        msg = Float64()
        msg.data = 23.5
        self.publisher.publish(msg)
```

```python
class SensorSubscriber(Node):
    def __init__(self):
        super().__init__('sensor_subscriber')
        self.subscription = self.create_subscription(
            Float64, 'sensor/temperature', self.callback, 10)

    def callback(self, msg):
        self.get_logger().info(f'Received: {msg.data}')
```

**Use cases**: sensor data streams (camera images, LiDAR scans, IMU readings), robot state (joint positions, odometry), and continuous control commands (velocity setpoints).

### Services (Request/Response)

Services implement synchronous, one-to-one request/response communication for discrete operations that complete quickly and produce a single result — analogous to a remote procedure call.

```python
from example_interfaces.srv import AddTwoInts

class AddServer(Node):
    def __init__(self):
        super().__init__('add_server')
        self.srv = self.create_service(AddTwoInts, 'add_two_ints', self.handle_add)

    def handle_add(self, request, response):
        response.sum = request.a + request.b
        return response
```

```python
class AddClient(Node):
    def __init__(self):
        super().__init__('add_client')
        self.client = self.create_client(AddTwoInts, 'add_two_ints')
        self.client.wait_for_service()

    def call(self, a, b):
        req = AddTwoInts.Request()
        req.a, req.b = a, b
        future = self.client.call_async(req)
        return future
```

**Use cases**: triggering a discrete behavior (e.g., "reset odometry"), querying instantaneous state (e.g., "get current map"), or configuration changes. Services should be reserved for fast operations, since the calling node's callback (if using a `MutuallyExclusiveCallbackGroup`) can block waiting for the response, risking deadlock if the server depends on the client's own executor.

### Actions (Goal-Oriented, Asynchronous, Preemptible)

Actions are built on top of topics and services to support long-running tasks that require **feedback** during execution and the ability to be **cancelled**. An action has three communication channels: a goal (service-like request/accept), feedback (topic-like stream during execution), and a result (service-like response upon completion).

```python
from rclpy.action import ActionServer
from custom_interfaces.action import NavigateToPose

class NavigationActionServer(Node):
    def __init__(self):
        super().__init__('navigate_action_server')
        self._action_server = ActionServer(
            self, NavigateToPose, 'navigate_to_pose', self.execute_callback)

    def execute_callback(self, goal_handle):
        feedback_msg = NavigateToPose.Feedback()
        for i in range(100):
            feedback_msg.percent_complete = float(i)
            goal_handle.publish_feedback(feedback_msg)
            # ... perform incremental navigation step ...
        goal_handle.succeed()
        result = NavigateToPose.Result()
        result.success = True
        return result
```

**Use cases**: navigation to a goal pose, executing a manipulation trajectory, or any task where the client needs progress updates and the option to preempt/cancel before completion.

### Communication Pattern Comparison

| Pattern | Direction | Synchronicity | Cardinality | Typical Latency Sensitivity | Example |
| --- | --- | --- | --- | --- | --- |
| Topic | One-way (pub → sub) | Asynchronous | Many-to-many | Streaming, often high-frequency | `/scan`, `/cmd_vel`, `/camera/image_raw` |
| Service | Two-way (req → resp) | Synchronous (blocking client-side) | One-to-one per call | Low-latency, short-lived | `/reset_odometry`, `/get_map` |
| Action | Two-way + feedback stream | Asynchronous, preemptible | One-to-one per goal | Long-running, feedback-driven | `/navigate_to_pose`, `/follow_joint_trajectory` |

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">ROS 2 Node Communication Architecture (svg_diagram)</text>
<rect x="40" y="60" width="180" height="90" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="130" y="90" font-size="13" text-anchor="middle" font-weight="bold">Sensor Node</text>
<text x="130" y="110" font-size="10" text-anchor="middle">e.g. lidar_driver</text>
<text x="130" y="130" font-size="10" text-anchor="middle">publishes /scan</text>
<rect x="40" y="190" width="180" height="90" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="130" y="220" font-size="13" text-anchor="middle" font-weight="bold">Odometry Node</text>
<text x="130" y="240" font-size="10" text-anchor="middle">publishes /odom</text>
<text x="130" y="260" font-size="10" text-anchor="middle">(topic)</text>
<rect x="360" y="60" width="200" height="90" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="460" y="90" font-size="13" text-anchor="middle" font-weight="bold">Localization Node</text>
<text x="460" y="110" font-size="10" text-anchor="middle">subscribes /scan, /odom</text>
<text x="460" y="130" font-size="10" text-anchor="middle">publishes /amcl_pose</text>
<rect x="360" y="190" width="200" height="90" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="460" y="220" font-size="13" text-anchor="middle" font-weight="bold">Map Server Node</text>
<text x="460" y="240" font-size="10" text-anchor="middle">offers service</text>
<text x="460" y="260" font-size="10" text-anchor="middle">/get_map</text>
<rect x="360" y="320" width="200" height="90" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="460" y="350" font-size="13" text-anchor="middle" font-weight="bold">Navigation Node</text>
<text x="460" y="370" font-size="10" text-anchor="middle">action server</text>
<text x="460" y="390" font-size="10" text-anchor="middle">/navigate_to_pose</text>
<rect x="680" y="320" width="180" height="90" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="770" y="350" font-size="13" text-anchor="middle" font-weight="bold">Mission Node</text>
<text x="770" y="370" font-size="10" text-anchor="middle">action client</text>
<text x="770" y="390" font-size="10" text-anchor="middle">sends goal + gets feedback</text>
<line x1="220" y1="105" x2="360" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="290" y="98" font-size="9">topic /scan</text>
<line x1="220" y1="235" x2="360" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="270" y="200" font-size="9">topic /odom</text>
<line x1="460" y1="150" x2="460" y2="190" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arrow3)" />
<text x="470" y="175" font-size="9">service call</text>
<line x1="460" y1="280" x2="460" y2="320" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="470" y="305" font-size="9">pose estimate</text>
<line x1="560" y1="365" x2="680" y2="365" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="580" y="358" font-size="9">action goal/feedback/result</text>
</svg>

### Quality of Service (QoS) Policies

Each publisher/subscriber pair (and, underneath, service/action) negotiates QoS settings that must be compatible for communication to succeed:

| QoS Policy | Options | Typical Use |
| --- | --- | --- |
| Reliability | `RELIABLE` (guaranteed delivery, retransmission) / `BEST_EFFORT` (no retransmission) | `RELIABLE` for commands; `BEST_EFFORT` for high-rate sensor streams (camera, LiDAR) where a dropped frame is acceptable |
| Durability | `VOLATILE` (no history for late subscribers) / `TRANSIENT_LOCAL` (last N samples delivered to late-joining subscribers) | `TRANSIENT_LOCAL` for static/map data; `VOLATILE` for live sensor feeds |
| History | `KEEP_LAST` (buffer depth N) / `KEEP_ALL` | `KEEP_LAST` with small depth for real-time control loops |
| Deadline / Liveliness | Maximum expected period between messages / node liveliness assertion | Detecting sensor or node failure in safety-critical systems |

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy

sensor_qos = QoSProfile(
    depth=10,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    durability=DurabilityPolicy.VOLATILE,
)
```

### Message and Interface Definition

Topics, services, and actions each rely on a strongly typed interface defined in `.msg`, `.srv`, and `.action` files respectively, compiled into language-specific bindings at build time.

```text
# AddTwoInts.srv
int64 a
int64 b
---
int64 sum
```

```text
# NavigateToPose.action
geometry_msgs/PoseStamped target_pose
---
bool success
---
float32 percent_complete
```

An `.action` file's three sections (separated by `---`) define the goal request, the final result, and the periodic feedback message respectively — reflecting the three underlying communication channels (a service-like goal/result pair plus a topic-like feedback stream) that actions are built from.

### Node Graph Introspection Commands

```bash
ros2 node list
ros2 node info /localization_node
ros2 topic list
ros2 topic echo /scan
ros2 topic hz /odom
ros2 service list
ros2 service call /get_map nav_msgs/srv/GetMap
ros2 action list
ros2 action send_goal /navigate_to_pose custom_interfaces/action/NavigateToPose "{target_pose: {...}}"
```

### Simulation Relevance

```mermaid
flowchart LR
    A[Gazebo Simulated Robot] -->|topic: /scan, /camera/image_raw| B[Perception Nodes]
    A -->|topic: /joint_states| C[State Estimation Node]
    B --> D[Planning/Control Node]
    C --> D
    D -->|topic: /cmd_vel| A
    E[Mission Executor] -->|action: /navigate_to_pose| F[Nav2 Action Server]
    F -->|feedback/result| E
    G[Diagnostic Client] -->|service: /reset_simulation| A
```

In a Gazebo-ROS 2 integration (via `ros_gz_bridge` or `gazebo_ros_pkgs`), simulated sensor plugins publish onto standard ROS 2 topics (e.g., `/scan`, `/camera/image_raw`) exactly as physical sensor drivers would, and simulated actuators subscribe to command topics (e.g., `/cmd_vel`) or expose action interfaces (e.g., trajectory-following) identically to real hardware. This topic/service/action parity is what allows a perception, planning, or control stack to be developed and validated entirely in simulation and later deployed to physical hardware with minimal interface changes — the primary practical justification for ROS 2's role as the standard integration layer across the simulation ecosystem.

### Design Considerations

- **Topic vs. service vs. action selection**: Using a service for a task that may take unpredictable time risks blocking the caller; using a topic for a discrete request loses the request/response guarantee; the underlying task's duration and need for feedback/cancellation should drive the choice.
- **QoS mismatches are a common integration failure mode**: A publisher using `BEST_EFFORT` and a subscriber requiring `RELIABLE` will fail to connect silently at the DDS layer; explicit QoS configuration and diagnostic tools (`ros2 topic info -v`) are the standard debugging approach.
- **Executor and callback group design** affects whether concurrent callbacks within a node run in parallel or serialize, which matters for nodes that both serve as an action server and process high-rate topic callbacks. Behavior may vary depending on the specific `rclpy`/`rclcpp` version and configured executor.
- **DDS vendor selection** (e.g., Fast DDS, Cyclone DDS, RTI Connext) can affect discovery performance and QoS feature support; [Unverified] specific performance characteristics vary by DDS implementation, network configuration, and ROS 2 distribution version.

### Next Steps

- ROS 2 launch system and parameter management
- Gazebo-ROS 2 bridge architecture (`ros_gz_bridge`, `gazebo_ros_pkgs`)
- Nav2 action-based navigation stack
- ROS 2 component composition and intra-process communication
- DDS discovery protocols and multi-robot network configuration
- Custom interface (msg/srv/action) design best practices
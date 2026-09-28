## Publishers and Subscribers in rclpy

### Overview

The publisher/subscriber (pub/sub) pattern is ROS2's primary mechanism for asynchronous, many-to-many data flow between nodes. `rclpy` (the Python client library) exposes this through `Node.create_publisher()` and `Node.create_subscription()`, both built on top of the underlying DDS (Data Distribution Service) middleware, which handles actual message transport, discovery, and QoS enforcement transparently to application code.

### Basic Publisher

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class MinimalPublisher(Node):
    def __init__(self):
        super().__init__('minimal_publisher')
        self.publisher_ = self.create_publisher(String, 'topic', 10)
        timer_period = 0.5  # seconds
        self.timer = self.create_timer(timer_period, self.timer_callback)
        self.i = 0

    def timer_callback(self):
        msg = String()
        msg.data = f'Hello World: {self.i}'
        self.publisher_.publish(msg)
        self.get_logger().info(f'Publishing: "{msg.data}"')
        self.i += 1

def main(args=None):
    rclpy.init(args=args)
    node = MinimalPublisher()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

`create_publisher(msg_type, topic_name, qos_profile)` returns a `Publisher` object. The third argument accepts either an integer (interpreted as queue depth with default QoS reliability settings) or a full `QoSProfile` object for fine-grained control.

### Basic Subscriber

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class MinimalSubscriber(Node):
    def __init__(self):
        super().__init__('minimal_subscriber')
        self.subscription = self.create_subscription(
            String,
            'topic',
            self.listener_callback,
            10)
        self.subscription  # prevent unused variable warning

    def listener_callback(self, msg):
        self.get_logger().info(f'I heard: "{msg.data}"')

def main(args=None):
    rclpy.init(args=args)
    node = MinimalSubscriber()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

The callback (`listener_callback`) executes whenever a message arrives, invoked by the executor during `rclpy.spin()`. Message delivery is asynchronous relative to the publisher — there is no direct call/return relationship between publish and callback invocation.

### The `rclpy.spin()` Execution Model

`rclpy.spin(node)` blocks the calling thread and repeatedly polls the node's executor for ready work — incoming messages, timer firings, service calls — dispatching each to its registered callback. By default this uses a `SingleThreadedExecutor`, meaning **callbacks execute one at a time, sequentially**, even if multiple subscriptions or timers are pending simultaneously.

```mermaid
flowchart TD
    A[rclpy.spin node] --> B[SingleThreadedExecutor.spin]
    B --> C{Any callback ready?}
    C -->|Timer fired| D[Execute timer_callback]
    C -->|Message arrived| E[Execute listener_callback]
    C -->|Nothing ready| F[Block/wait]
    D --> C
    E --> C
    F --> C
```

For concurrent callback execution, a `MultiThreadedExecutor` must be explicitly constructed and passed to `rclpy.spin(node, executor=...)`.

### Message Type Structure

Message types (`String`, or any custom `.msg`-generated type) are Python classes with fields matching the `.msg` definition. For example, a custom message defined as:



```
# Pose2D.msg
float64 x
float64 y
float64 theta
```

generates a Python class accessible as:

```python
from my_package.msg import Pose2D

msg = Pose2D()
msg.x = 1.0
msg.y = 2.0
msg.theta = 0.0
```

Field access and mutation is plain attribute access — there is no builder pattern or explicit serialization call needed at the application level; `rclpy` handles serialization to the DDS wire format internally at `publish()` time.

### Quality of Service (QoS) in Publishers and Subscribers

QoS profiles govern reliability, durability, and history behavior of the pub/sub link, and **must be compatible between publisher and subscriber** for a connection to form.

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy

qos_profile = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    history=HistoryPolicy.KEEP_LAST,
    depth=10,
    durability=DurabilityPolicy.VOLATILE
)

self.publisher_ = self.create_publisher(String, 'topic', qos_profile)
```

Key policies:

- **Reliability**: `RELIABLE` (guaranteed delivery, retries) vs. `BEST_EFFORT` (no retries, lower latency — common for high-frequency sensor data like camera frames)
- **History**: `KEEP_LAST` (buffer of `depth` most recent messages) vs. `KEEP_ALL` (bounded only by resource limits)
- **Durability**: `VOLATILE` (no persistence for late-joining subscribers) vs. `TRANSIENT_LOCAL` (late subscribers receive the last published message — common for static/rarely-changing data like a map)

A `RELIABLE` publisher paired with a `BEST_EFFORT` subscriber (or the reverse in the incompatible direction) will fail to establish a connection at the DDS layer — no error is raised in application code, the topic simply shows zero matched endpoints, which is a frequently misdiagnosed silent failure.

### Introspection and Debugging

```bash
ros2 topic list
ros2 topic echo /topic
ros2 topic info /topic --verbose
ros2 topic hz /topic
```

`ros2 topic info --verbose` reports the QoS profile of every publisher/subscriber currently matched (or attempting to match) on a topic — the primary diagnostic tool for QoS incompatibility issues, since it will show a publisher and subscriber both present on a topic yet with zero delivered messages.

### Publisher/Subscriber Data Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Pub/Sub via DDS (svg_diagram)</text>
<rect x="20" y="50" width="180" height="45" class="box" />
<text x="30" y="70" class="txt">MinimalPublisher</text>
<text x="30" y="85" class="txt">create_publisher(String, 'topic')</text>
<rect x="440" y="50" width="180" height="45" class="box" />
<text x="450" y="70" class="txt">MinimalSubscriber</text>
<text x="450" y="85" class="txt">create_subscription(...)</text>
<rect x="230" y="50" width="180" height="45" class="box" />
<text x="245" y="70" class="txt">DDS Middleware</text>
<text x="245" y="85" class="txt">(discovery + transport)</text>
<line x1="200" y1="72" x2="230" y2="72" stroke="#38bdf8" />
<line x1="410" y1="72" x2="440" y2="72" stroke="#38bdf8" />
<rect x="20" y="130" width="600" height="35" class="box" />
<text x="30" y="153" class="txt">QoS check: RELIABLE/BEST_EFFORT, VOLATILE/TRANSIENT_LOCAL must be compatible</text>
<rect x="20" y="180" width="600" height="35" class="box" />
<text x="30" y="203" class="txt">rclpy.spin(node) -&gt; executor dispatches listener_callback(msg)</text>
</svg>

### Common Pitfalls

- Forgetting `self.subscription` retention as an instance attribute in older code styles — if a subscription object is only a local variable and gets garbage-collected, the callback silently stops firing (modern examples avoid this by storing it on `self`, as shown above)
- Assuming `publish()` guarantees delivery — with default or `BEST_EFFORT` QoS, messages can be dropped with no exception raised
- Mismatched QoS between publisher and subscriber producing a silently unconnected topic (zero messages received, no error)
- Blocking or long-running work inside a subscriber callback under a `SingleThreadedExecutor`, which stalls all other callbacks on that node, including its own timers
- Instantiating message objects and reusing the same instance across multiple `publish()` calls without resetting fields, which can propagate stale field values if not all fields are reassigned each cycle

[Inference] Default QoS depth and reliability settings for standard message types (e.g., sensor topics vs. general topics) may differ across ROS2 distributions or be superseded by per-package recommended QoS profiles, so default behavior should be confirmed against the specific message package's documentation rather than assumed uniform.

**Related Topics**

- Custom Message and Service Definition (`.msg`/`.srv` files)
- QoS Profiles for Sensor Data (`sensor_data` preset)
- `MultiThreadedExecutor` and Callback Groups
- Services and Actions in rclpy
- Composable Nodes and Intra-Process Communication
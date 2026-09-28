## ROS1 Communication Patterns


### Overview

ROS 1 provides three primary communication mechanisms between nodes: topics (asynchronous publish/subscribe), services (synchronous request/response), and actions (asynchronous, long-running goal-oriented tasks with feedback and cancellation). These patterns share conceptual names with their ROS 2 counterparts but differ in implementation and API details, since ROS 2 rebuilt communication on DDS rather than ROS 1's master-mediated TCPROS/UDPROS transport. This item covers each pattern's usage in ROS 1 as a foundation for migration comparison.

### Topics: Publish/Subscribe

Topics are the primary mechanism for continuous, asynchronous data flow (sensor readings, state estimates, control commands), following a many-publisher, many-subscriber model with no delivery guarantee to any specific subscriber.

```mermaid
flowchart LR
    A[Publisher Node] -->|/sensor_data topic| B[Subscriber Node 1]
    A -->|/sensor_data topic| C[Subscriber Node 2]
    D[Publisher Node 2] -->|/sensor_data topic| B
```

**Publisher (Python/`rospy`):**

```python
import rospy
from std_msgs.msg import Float32

rospy.init_node('sensor_publisher')
pub = rospy.Publisher('sensor_data', Float32, queue_size=10)
rate = rospy.Rate(10)

while not rospy.is_shutdown():
    msg = Float32()
    msg.data = read_sensor()
    pub.publish(msg)
    rate.sleep()
```

**Subscriber (Python/`rospy`):**

```python
import rospy
from std_msgs.msg import Float32

def callback(msg):
    rospy.loginfo(f"Received: {msg.data}")

rospy.init_node('sensor_subscriber')
sub = rospy.Subscriber('sensor_data', Float32, callback)
rospy.spin()
```

**C++ (`roscpp`) equivalent:**

```cpp
ros::NodeHandle nh;
ros::Publisher pub = nh.advertise<std_msgs::Float32>("sensor_data", 10);
ros::Subscriber sub = nh.subscribe("sensor_data", 10, callback);
```

Unlike ROS 2, topic behavior in ROS 1 has no configurable QoS policy layer — reliability is essentially fixed by the chosen transport (TCPROS by default, reliable; UDPROS as a less common alternative), rather than the rich, independently tunable reliability/durability/history policies ROS 2 exposes per publisher/subscriber pair.

### Services: Synchronous Request/Response

Services provide a blocking call/response pattern for operations expecting a bounded-time result (e.g., "compute inverse kinematics for this pose" or "trigger a calibration routine").

```mermaid
flowchart LR
    A[Client Node] -->|Request| B[Service Server Node]
    B -->|Response| A
```

**Service definition (`.srv` file):**



```
# AddTwoInts.srv
int64 a
int64 b
---
int64 sum
```

**Server (Python):**

```python
import rospy
from my_package.srv import AddTwoInts, AddTwoIntsResponse

def handle_add(req):
    return AddTwoIntsResponse(req.a + req.b)

rospy.init_node('add_two_ints_server')
service = rospy.Service('add_two_ints', AddTwoInts, handle_add)
rospy.spin()
```

**Client (Python):**

```python
import rospy
from my_package.srv import AddTwoInts

rospy.wait_for_service('add_two_ints')
add_two_ints = rospy.ServiceProxy('add_two_ints', AddTwoInts)
response = add_two_ints(3, 5)
print(response.sum)
```

The client call blocks until a response arrives, with no built-in timeout unless explicitly implemented by the caller — a notable contrast with ROS 2 services, which support asynchronous calling patterns and integrate with executor-based timeout/cancellation more naturally.

### Actions: Goal-Oriented, Long-Running Tasks

The `actionlib` package provides ROS 1's action mechanism for tasks that take significant, variable time to complete and benefit from progress feedback and cancellation (e.g., navigation to a goal, a multi-step manipulation sequence).

```mermaid
flowchart TD
    A[Action Client] -->|Goal| B[Action Server]
    B -->|Feedback - periodic| A
    B -->|Result - on completion| A
    A -->|Cancel request| B
```

**Action definition (`.action` file):**



```
# Fibonacci.action
int32 order
---
int32[] sequence
---
int32[] sequence
```

The three sections separated by `---` define the goal, result, and feedback message structures respectively.

**Server (Python, `actionlib`):**

```python
import rospy
import actionlib
from my_package.msg import FibonacciAction, FibonacciFeedback, FibonacciResult

class FibonacciServer:
    def __init__(self):
        self.server = actionlib.SimpleActionServer(
            'fibonacci', FibonacciAction, self.execute, auto_start=False)
        self.server.start()

    def execute(self, goal):
        feedback = FibonacciFeedback()
        result = FibonacciResult()
        sequence = [0, 1]
        for i in range(1, goal.order):
            if self.server.is_preempt_requested():
                self.server.set_preempted()
                return
            sequence.append(sequence[i] + sequence[i - 1])
            feedback.sequence = sequence
            self.server.publish_feedback(feedback)
            rospy.sleep(0.1)
        result.sequence = sequence
        self.server.set_succeeded(result)
```

**Client:**

```python
client = actionlib.SimpleActionClient('fibonacci', FibonacciAction)
client.wait_for_server()
goal = FibonacciGoal(order=10)
client.send_goal(goal, feedback_cb=feedback_callback)
client.wait_for_result()
result = client.get_result()
```

Internally, `actionlib` implements actions as a set of coordinated topics (goal, cancel, status, feedback, result) rather than as a first-class communication primitive — a notable architectural difference from ROS 2, where actions are a natively supported primitive built directly into `rclcpp`/`rclpy` with their own dedicated client library support.

### Communication Pattern Selection

| Pattern | Use Case | Characteristics |
| --- | --- | --- |
| Topic | Continuous data streams | Async, many-to-many, no built-in acknowledgment |
| Service | Quick, bounded-time request/response | Sync, blocking, one-to-one per call |
| Action | Long-running, cancellable tasks with feedback | Async, goal/feedback/result lifecycle, one-to-one per goal |

### Key Contrasts with ROS 2 Communication

| Aspect | ROS 1 | ROS 2 |
| --- | --- | --- |
| Topic QoS | Fixed (TCPROS reliable, or UDPROS best-effort transport choice) | Rich, per-endpoint configurable QoS policies |
| Service call model | Blocking only (`rospy`/`roscpp` client) | Both synchronous and asynchronous calling patterns supported |
| Actions | Built via `actionlib` on top of topics | Native primitive in `rcl`/`rclcpp`/`rclpy` |
| Discovery dependency | Requires reachable `roscore` for all patterns | No central discovery process required |
| Cross-language interop | Same wire format, master-mediated discovery | Same DDS wire format, decentralized discovery |

### Migration Considerations

- Topic publisher/subscriber code translates relatively directly in structure (advertise/publish, subscribe/callback), but QoS profile decisions must be made explicitly in ROS 2 where ROS 1 had no equivalent configuration surface.
- Service client code migrating from ROS 1's blocking call pattern to ROS 2 often benefits from adopting ROS 2's asynchronous service client pattern rather than forcing a blocking-call equivalent, to avoid stalling an executor thread.
- `actionlib`-based ROS 1 actions require a more substantial rewrite than topics or services when porting to ROS 2, since the underlying mechanism (topic-composed vs. native primitive) and client library APIs (`SimpleActionServer`/`SimpleActionClient` vs. `rclcpp_action`/`rclpy.action`) differ significantly rather than being a syntactic rename.

### Common Pitfalls (Historical/Migration Context)

- Relying on ROS 1 service calls without a timeout, causing indefinite blocking if the server becomes unresponsive — a pattern that should not be carried forward uncritically into ROS 2 designs, which offer better async/timeout support.
- Treating `actionlib`'s topic-based implementation details (goal/cancel/status/feedback/result topics) as something application code needs to interact with directly, rather than using the `SimpleActionServer`/`SimpleActionClient` abstractions as intended.
- Assuming topic reliability in ROS 1 (TCPROS) is equivalent to ROS 2's `RELIABLE` QoS in all respects; the underlying transport and delivery guarantees differ enough that behavior should be re-validated after migration, not assumed identical.

**Related Topics**

- ROS1 Architecture and roscore
- ROS2 Actions and rclcpp_action/rclpy.action
- QoS Policies in ROS 2
- ROS1 to ROS2 Migration Strategies
- `actionlib` versus Native ROS 2 Actions
- Service Client Patterns: Sync versus Async
- Message and Service Interface Definition
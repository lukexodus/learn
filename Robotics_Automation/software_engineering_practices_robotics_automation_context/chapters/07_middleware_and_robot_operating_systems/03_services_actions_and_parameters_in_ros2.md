## Services, Actions, and Parameters in ROS2

### Overview

ROS2 provides three core communication paradigms beyond the publish/subscribe topic model: **services** for synchronous request/response calls, **actions** for long-running, preemptible, feedback-generating tasks, and **parameters** for runtime-configurable node state. Each addresses a distinct architectural need in robotics systems, and choosing the wrong one for a given interaction is a common source of design defects.

### Communication Model Comparison

**Key Points**

- Topics: many-to-many, asynchronous, no delivery guarantee to a specific consumer
- Services: one-to-one, synchronous (from the caller's perspective), request → single response
- Actions: one-to-one, asynchronous, goal → (feedback)* → result, preemptible
- Parameters: per-node key-value store, get/set/describe semantics built on services internally

```mermaid
flowchart LR
    subgraph Topics
        A[Publisher] -->|stream| B[Subscriber]
    end
    subgraph Services
        C[Client] -->|request| D[Server]
        D -->|response| C
    end
    subgraph Actions
        E[Action Client] -->|goal| F[Action Server]
        F -->|feedback stream| E
        F -->|result| E
        E -.->|cancel| F
    end
```

---

## Services

### Concept and Use Cases

Services implement remote procedure call (RPC) semantics: a client sends a request and blocks (or asynchronously awaits) until the server returns exactly one response. This suits short-duration, deterministic operations — querying a lookup table, triggering a discrete state change, requesting a single sensor snapshot, or toggling a boolean mode.

Services are unsuitable for operations whose duration is unknown, unbounded, or requires cancellation — for those, actions are the correct choice. [Inference] The common failure mode is using a service for something like "navigate to point X," which blocks the caller and provides no cancellation or progress feedback.

### Service Definition (.srv)

Service interfaces are defined in `.srv` files with the request and response sections separated by `---`.



```
# AddTwoInts.srv
int64 a
int64 b
---
int64 sum
```

This is compiled into request/response message types (`AddTwoInts_Request`, `AddTwoInts_Response`) by the `rosidl` pipeline.

### Server Implementation (Python, rclpy)

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts

class AdderServer(Node):
    def __init__(self):
        super().__init__('adder_server')
        self.srv = self.create_service(
            AddTwoInts, 'add_two_ints', self.add_two_ints_callback)

    def add_two_ints_callback(self, request, response):
        response.sum = request.a + request.b
        self.get_logger().info(f'Incoming request: {request.a} + {request.b}')
        return response

def main():
    rclpy.init()
    node = AdderServer()
    rclpy.spin(node)
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

### Client Implementation (Python, rclpy)

Synchronous-style calls in `rclpy` are actually asynchronous under the hood via futures; blocking is achieved by spinning until the future completes.

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts

class AdderClient(Node):
    def __init__(self):
        super().__init__('adder_client')
        self.cli = self.create_client(AddTwoInts, 'add_two_ints')
        while not self.cli.wait_for_service(timeout_sec=1.0):
            self.get_logger().info('service not available, waiting...')
        self.req = AddTwoInts.Request()

    def send_request(self, a, b):
        self.req.a = a
        self.req.b = b
        future = self.cli.call_async(self.req)
        rclpy.spin_until_future_complete(self, future)
        return future.result()

def main():
    rclpy.init()
    client = AdderClient()
    result = client.send_request(3, 5)
    client.get_logger().info(f'Result: {result.sum}')
    rclpy.shutdown()
```

**Key Points**

- `call_async` never blocks the executor; blocking is caused only by `spin_until_future_complete`
- Calling a service synchronously from inside another callback in a single-threaded executor causes deadlock, since the executor cannot process the response while blocked waiting for it — use a `MultiThreadedExecutor` or reentrant callback groups when a service must be called from within a callback

### CLI Inspection

```bash
ros2 service list
ros2 service type /add_two_ints
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 3, b: 5}"
```

---

## Actions

### Concept and Use Cases

Actions extend the service model with three additional capabilities: **feedback** (intermediate progress updates streamed during execution), **preemption/cancellation** (the client can request the goal be aborted mid-execution), and **goal state tracking** via a formal state machine. This makes actions the correct abstraction for tasks like navigation, arm trajectory execution, or long-running perception pipelines.

Internally, an action is implemented as a composition of two services (goal submission, cancellation) and two topics (feedback, status) under the hood, coordinated by the `rclcpp_action`/`rclpy.action` layer.

### Action Definition (.action)



```
# Fibonacci.action
int32 order
---
int32[] sequence
---
int32[] partial_sequence
```

The three sections, separated by `---`, define **Goal**, **Result**, and **Feedback** respectively.

### Goal State Machine

```mermaid
stateDiagram-v2
    [*] --> Accepted: goal accepted
    [*] --> Rejected: goal rejected
    Accepted --> Executing
    Executing --> Succeeded
    Executing --> Canceling: cancel request
    Executing --> Aborted: server-side failure
    Canceling --> Canceled
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
    Rejected --> [*]
```

### Action Server Implementation (Python, rclpy)

```python
import time
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.node import Node
from example_interfaces.action import Fibonacci

class FibonacciActionServer(Node):
    def __init__(self):
        super().__init__('fibonacci_action_server')
        self._action_server = ActionServer(
            self,
            Fibonacci,
            'fibonacci',
            execute_callback=self.execute_callback,
            goal_callback=self.goal_callback,
            cancel_callback=self.cancel_callback)

    def goal_callback(self, goal_request):
        if goal_request.order < 0:
            return GoalResponse.REJECT
        return GoalResponse.ACCEPT

    def cancel_callback(self, goal_handle):
        return CancelResponse.ACCEPT

    def execute_callback(self, goal_handle):
        feedback_msg = Fibonacci.Feedback()
        feedback_msg.partial_sequence = [0, 1]

        for i in range(1, goal_handle.request.order):
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                result = Fibonacci.Result()
                result.sequence = feedback_msg.partial_sequence
                return result

            feedback_msg.partial_sequence.append(
                feedback_msg.partial_sequence[i] + feedback_msg.partial_sequence[i-1])
            goal_handle.publish_feedback(feedback_msg)
            time.sleep(1)

        goal_handle.succeed()
        result = Fibonacci.Result()
        result.sequence = feedback_msg.partial_sequence
        return result

def main():
    rclpy.init()
    node = FibonacciActionServer()
    rclpy.spin(node)
    rclpy.shutdown()
```

### Action Client Implementation (Python, rclpy)

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from example_interfaces.action import Fibonacci

class FibonacciActionClient(Node):
    def __init__(self):
        super().__init__('fibonacci_action_client')
        self._action_client = ActionClient(self, Fibonacci, 'fibonacci')

    def send_goal(self, order):
        goal_msg = Fibonacci.Goal()
        goal_msg.order = order
        self._action_client.wait_for_server()
        self._send_goal_future = self._action_client.send_goal_async(
            goal_msg, feedback_callback=self.feedback_callback)
        self._send_goal_future.add_done_callback(self.goal_response_callback)

    def goal_response_callback(self, future):
        goal_handle = future.result()
        if not goal_handle.accepted:
            self.get_logger().info('Goal rejected')
            return
        self.get_logger().info('Goal accepted')
        self._get_result_future = goal_handle.get_result_async()
        self._get_result_future.add_done_callback(self.get_result_callback)

    def get_result_callback(self, future):
        result = future.result().result
        self.get_logger().info(f'Result: {result.sequence}')
        rclpy.shutdown()

    def feedback_callback(self, feedback_msg):
        self.get_logger().info(f'Feedback: {feedback_msg.feedback.partial_sequence}')

def main():
    rclpy.init()
    action_client = FibonacciActionClient()
    action_client.send_goal(10)
    rclpy.spin(action_client)
```

**Key Points**

- `goal_callback` and `cancel_callback` allow the server to accept/reject a goal or cancellation before commitment
- `is_cancel_requested` must be polled explicitly inside `execute_callback`; cancellation is cooperative, not preemptive at the OS level
- Only one active goal per client-server pair is typical, though multi-goal handling is supported via goal IDs

### CLI Inspection

```bash
ros2 action list
ros2 action info /fibonacci
ros2 action send_goal /fibonacci example_interfaces/action/Fibonacci "{order: 5}" --feedback
```

---

## Parameters

### Concept and Use Cases

Parameters allow nodes to expose typed, named configuration values that can be set at launch time, queried, and (optionally) modified at runtime without recompilation. Typical uses include PID gains, topic names, sensor thresholds, and feature toggles.

### Parameter Types

ROS2 parameters are strongly typed: `bool`, `int64`, `double`, `string`, `byte[]`, and homogeneous arrays of the above (`bool[]`, `int64[]`, `double[]`, `string[]`). Dynamic typing between calls is disallowed by default unless `dynamic_typing=True` is set on the descriptor.

### Declaring and Using Parameters (Python, rclpy)

```python
import rclpy
from rclpy.node import Node
from rcl_interfaces.msg import ParameterDescriptor

class ParamNode(Node):
    def __init__(self):
        super().__init__('param_node')
        self.declare_parameter(
            'max_speed',
            1.0,
            ParameterDescriptor(description='Maximum linear speed in m/s'))
        self.declare_parameter('robot_name', 'unnamed_bot')

        max_speed = self.get_parameter('max_speed').get_parameter_value().double_value
        self.get_logger().info(f'max_speed = {max_speed}')

        self.add_on_set_parameters_callback(self.parameters_callback)

    def parameters_callback(self, params):
        from rcl_interfaces.msg import SetParametersResult
        for param in params:
            if param.name == 'max_speed' and param.value <= 0:
                return SetParametersResult(successful=False, reason='max_speed must be positive')
        return SetParametersResult(successful=True)
```

**Key Points**

- `declare_parameter` must be called before a parameter can be read or set; undeclared access raises an exception
- `add_on_set_parameters_callback` implements validation logic invoked on every external `set_parameters` request, allowing rejection with a reason string
- Parameters are node-scoped, not global — two nodes may each declare `max_speed` independently

### Setting Parameters via YAML at Launch

```yaml
# config/params.yaml
param_node:
  ros__parameters:
    max_speed: 2.5
    robot_name: "batac_bot_01"
```

```python
# launch file excerpt
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_package',
            executable='param_node',
            name='param_node',
            parameters=['config/params.yaml']
        )
    ])
```

### CLI Inspection

```bash
ros2 param list
ros2 param get /param_node max_speed
ros2 param set /param_node max_speed 3.0
ros2 param dump /param_node
```

### Parameters Are Services Under the Hood

Every node with declared parameters automatically exposes `~/get_parameters`, `~/set_parameters`, `~/list_parameters`, and `~/describe_parameters` services. `ros2 param` CLI commands are thin wrappers around these calls, which is why parameter access participates in the same QoS and discovery model as any other service.

---

## Decision Framework

**Example**

| Interaction | Duration | Feedback needed | Cancelable | Choice |
| --- | --- | --- | --- | --- |
| Query current battery level | Instant | No | N/A | Service |
| Trigger emergency stop | Instant | No | N/A | Service |
| Move arm to pose | Seconds–minutes | Yes | Yes | Action |
| Execute full path plan | Minutes | Yes | Yes | Action |
| Set camera exposure | Instant, config | No | N/A | Parameter |
| Stream lidar scans | Continuous | N/A | N/A | Topic |

---

## Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300">
\<style\>
.box { fill: #1e293b; stroke: #64748b; stroke-width: 1.5; }
.label { fill: #e2e8f0; font-family: monospace; font-size: 13px; }
.title { fill: #f1f5f9; font-family: sans-serif; font-size: 14px; font-weight: bold; }
.arrow { stroke: #94a3b8; stroke-width: 1.5; fill: none; marker-end: url(#arrow); }
\</style\>
<text x="300" y="20" class="title">ROS2 Communication Primitives (svg_diagram)</text>
<rect x="30" y="50" width="180" height="70" rx="6" class="box" />
<text x="45" y="80" class="label">Client Node</text>
<text x="45" y="100" class="label">Service Client</text>
<rect x="270" y="50" width="180" height="70" rx="6" class="box" />
<text x="285" y="80" class="label">Server Node</text>
<text x="285" y="100" class="label">Service Server</text>
<path d="M210,75 L270,75" class="arrow" />
<path d="M270,95 L210,95" class="arrow" />
<text x="215" y="70" class="label" font-size="10">request</text>
<text x="215" y="112" class="label" font-size="10">response</text>
<rect x="30" y="160" width="180" height="100" rx="6" class="box" />
<text x="45" y="185" class="label">Action Client</text>
<text x="45" y="205" class="label">send_goal_async</text>
<text x="45" y="225" class="label">get_result_async</text>
<rect x="270" y="160" width="180" height="100" rx="6" class="box" />
<text x="285" y="185" class="label">Action Server</text>
<text x="285" y="205" class="label">execute_callback</text>
<text x="285" y="225" class="label">goal_handle</text>
<path d="M210,180 L270,180" class="arrow" />
<text x="215" y="175" class="label" font-size="10">goal</text>
<path d="M270,210 L210,210" class="arrow" />
<text x="215" y="205" class="label" font-size="10">feedback*</text>
<path d="M270,240 L210,240" class="arrow" />
<text x="215" y="235" class="label" font-size="10">result</text>
<rect x="510" y="105" width="180" height="100" rx="6" class="box" />
<text x="525" y="130" class="label">Parameter Store</text>
<text x="525" y="150" class="label">~/get_parameters</text>
<text x="525" y="170" class="label">~/set_parameters</text>
<text x="525" y="190" class="label">(service-backed)</text>
</svg>

---

**Related Topics**

- Quality of Service (QoS) profiles for services vs. actions vs. topics
- Callback groups and executor models (`SingleThreadedExecutor` vs `MultiThreadedExecutor`) for avoiding service deadlocks
- Lifecycle nodes and managed state transitions
- `rosidl` interface generation pipeline and custom message packages
- `rcl_interfaces` and dynamic reconfigure patterns
- Composable nodes and intra-process communication
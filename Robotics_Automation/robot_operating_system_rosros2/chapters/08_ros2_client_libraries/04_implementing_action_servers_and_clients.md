## Implementing Action Servers and Clients

### Overview

Actions are ROS2's communication pattern for long-running, preemptible tasks that report incremental progress — the appropriate model whenever an operation is neither a fire-and-forget one-way message (topic) nor a fast synchronous request/response (service). An action combines three interaction points into one interface: a **goal** (request to start), continuous **feedback** (progress updates during execution), and a final **result** (completion outcome), plus built-in support for **cancellation**. Typical use cases include navigation to a waypoint, executing a trajectory, or any operation that runs for a variable and potentially long duration.

### Action Definition (`.action` files)

An action interface is defined in a `.action` file, split into three sections by `---` delimiters: goal, result, and feedback.



```
# Fibonacci.action
int32 order
---
int32[] sequence
---
int32[] partial_sequence
```

As with services, custom actions are conventionally placed in a dedicated interface-only package to avoid circular build dependencies with the nodes that implement them.

### Action Architecture

```mermaid
flowchart TD
    A[Client sends Goal] --> B[Server accepts/rejects Goal]
    B -->|Accepted| C[Server executes, publishes Feedback periodically]
    C --> D[Client may send Cancel Request]
    D -->|Server honors cancel| E[Server returns Canceled Result]
    C --> F[Server completes execution]
    F --> G[Server returns Final Result]
    B -->|Rejected| H[Client notified immediately]
```

Under the hood, an action is implemented as a composition of services (for goal submission, cancellation, and result retrieval) plus a topic (for feedback streaming) — but `rclpy`/`rclcpp` expose this as a unified, higher-level API so application code does not need to manage the underlying services/topics directly.

### Action Server — rclpy

```python
import time
import rclpy
from rclpy.action import ActionServer
from rclpy.node import Node
from example_interfaces.action import Fibonacci

class FibonacciActionServer(Node):
    def __init__(self):
        super().__init__('fibonacci_action_server')
        self._action_server = ActionServer(
            self,
            Fibonacci,
            'fibonacci',
            self.execute_callback)

    def execute_callback(self, goal_handle):
        self.get_logger().info('Executing goal...')
        feedback_msg = Fibonacci.Feedback()
        feedback_msg.partial_sequence = [0, 1]

        for i in range(1, goal_handle.request.order):
            feedback_msg.partial_sequence.append(
                feedback_msg.partial_sequence[i] + feedback_msg.partial_sequence[i - 1])
            self.get_logger().info(f'Feedback: {feedback_msg.partial_sequence}')
            goal_handle.publish_feedback(feedback_msg)
            time.sleep(1)

        goal_handle.succeed()
        result = Fibonacci.Result()
        result.sequence = feedback_msg.partial_sequence
        return result

def main(args=None):
    rclpy.init(args=args)
    fibonacci_action_server = FibonacciActionServer()
    rclpy.spin(fibonacci_action_server)

if __name__ == '__main__':
    main()
```

`goal_handle.publish_feedback()` streams intermediate progress to the client while execution is ongoing. `goal_handle.succeed()` (or `.abort()` / `.canceled()`) must be called to transition the goal to a terminal state before returning the result — omitting this leaves the goal in an inconsistent state on the client side.

### Action Client — rclpy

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
        feedback = feedback_msg.feedback
        self.get_logger().info(f'Received feedback: {feedback.partial_sequence}')

def main(args=None):
    rclpy.init(args=args)
    action_client = FibonacciActionClient()
    action_client.send_goal(10)
    rclpy.spin(action_client)

if __name__ == '__main__':
    main()
```

The client's interaction is fully callback-chained: `send_goal_async()` → `goal_response_callback` (accept/reject) → `get_result_async()` → `get_result_callback` (final result), with `feedback_callback` invoked independently and repeatedly throughout execution.

### Action Server — rclcpp

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_action/rclcpp_action.hpp"
#include "example_interfaces/action/fibonacci.hpp"

using Fibonacci = example_interfaces::action::Fibonacci;
using GoalHandleFibonacci = rclcpp_action::ServerGoalHandle<Fibonacci>;

class FibonacciActionServer : public rclcpp::Node
{
public:
  FibonacciActionServer() : Node("fibonacci_action_server")
  {
    this->action_server_ = rclcpp_action::create_server<Fibonacci>(
      this, "fibonacci",
      std::bind(&FibonacciActionServer::handle_goal, this,
                std::placeholders::_1, std::placeholders::_2),
      std::bind(&FibonacciActionServer::handle_cancel, this, std::placeholders::_1),
      std::bind(&FibonacciActionServer::handle_accepted, this, std::placeholders::_1));
  }

private:
  rclcpp_action::Server<Fibonacci>::SharedPtr action_server_;

  rclcpp_action::GoalResponse handle_goal(
    const rclcpp_action::GoalUUID &,
    std::shared_ptr<const Fibonacci::Goal> goal)
  {
    RCLCPP_INFO(this->get_logger(), "Received goal request with order %d", goal->order);
    return rclcpp_action::GoalResponse::ACCEPT_AND_EXECUTE;
  }

  rclcpp_action::CancelResponse handle_cancel(
    const std::shared_ptr<GoalHandleFibonacci>)
  {
    return rclcpp_action::CancelResponse::ACCEPT;
  }

  void handle_accepted(const std::shared_ptr<GoalHandleFibonacci> goal_handle)
  {
    std::thread{std::bind(&FibonacciActionServer::execute, this, goal_handle)}.detach();
  }

  void execute(const std::shared_ptr<GoalHandleFibonacci> goal_handle)
  {
    auto feedback = std::make_shared<Fibonacci::Feedback>();
    auto & sequence = feedback->partial_sequence;
    sequence.push_back(0);
    sequence.push_back(1);
    auto result = std::make_shared<Fibonacci::Result>();

    for (int i = 1; (i < goal_handle->get_goal()->order) && rclcpp::ok(); ++i) {
      if (goal_handle->is_canceling()) {
        result->sequence = sequence;
        goal_handle->canceled(result);
        return;
      }
      sequence.push_back(sequence[i] + sequence[i - 1]);
      goal_handle->publish_feedback(feedback);
      std::this_thread::sleep_for(std::chrono::milliseconds(1000));
    }

    if (rclcpp::ok()) {
      result->sequence = sequence;
      goal_handle->succeed(result);
    }
  }
};
```

`rclcpp_action` requires **three distinct callbacks** at server construction: `handle_goal` (accept/reject decision), `handle_cancel` (cancel request decision), and `handle_accepted` (invoked once a goal is accepted, responsible for kicking off actual execution — conventionally on a **detached thread**, since blocking inside `handle_accepted` itself would stall the executor).

### Goal State Machine

```mermaid
stateDiagram-v2
    [*] --> Pending
    Pending --> Executing: handle_goal ACCEPT
    Pending --> Rejected: handle_goal REJECT
    Executing --> Succeeded: goal_handle.succeed()
    Executing --> Aborted: goal_handle.abort()
    Executing --> Canceling: cancel request ACCEPTed
    Canceling --> Canceled: goal_handle.canceled()
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
    Rejected --> [*]
```

Every goal handle must reach one of the terminal states (`succeed`, `abort`, `canceled`) — an action server that returns from its execution routine without explicitly transitioning the goal state leaves the client-side future unresolved.

### Command-Line Interaction

```bash
ros2 action list
ros2 action info /fibonacci
ros2 action send_goal /fibonacci example_interfaces/action/Fibonacci "{order: 5}" --feedback
```

The `--feedback` flag streams intermediate feedback messages to the terminal as they arrive, useful for manually verifying an action server's progress reporting during development.

### Action Interaction Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Action Client/Server (svg_diagram)</text>
<rect x="20" y="50" width="220" height="45" class="box" />
<text x="30" y="70" class="txt">ActionClient</text>
<text x="30" y="85" class="txt">send_goal_async()</text>
<rect x="400" y="50" width="220" height="45" class="box" />
<text x="410" y="70" class="txt">ActionServer</text>
<text x="410" y="85" class="txt">handle_goal / execute</text>
<line x1="240" y1="72" x2="400" y2="72" stroke="#38bdf8" />
<text x="255" y="65" class="txt">Goal -&gt;</text>
<line x1="400" y1="100" x2="240" y2="100" stroke="#38bdf8" />
<text x="250" y="118" class="txt">&lt;- Feedback (repeated)</text>
<rect x="120" y="150" width="400" height="35" class="box" />
<text x="130" y="173" class="txt">goal_handle.publish_feedback(feedback) [looped]</text>
<rect x="120" y="200" width="400" height="35" class="box" />
<text x="130" y="223" class="txt">goal_handle.succeed(result) / .canceled(result) / .abort(result)</text>
<rect x="120" y="250" width="400" height="35" class="box" />
<text x="130" y="273" class="txt">Client: get_result_async() -&gt; get_result_callback</text>
</svg>

### Common Pitfalls

- Forgetting to call `goal_handle.succeed()`/`.abort()`/`.canceled()` before returning from the execution routine, leaving the goal state machine stuck and the client's result future unresolved indefinitely
- Executing the goal synchronously inside `handle_accepted` (rclcpp) rather than dispatching to a separate thread, blocking the executor and preventing feedback/cancel processing entirely
- Not checking `goal_handle->is_canceling()` (rclcpp) or an equivalent cancellation flag (rclpy) periodically during long-running execution, making the action effectively non-preemptible despite accepting cancel requests
- Assuming `send_goal_async()` blocks until goal acceptance — it returns a future immediately; acceptance/rejection is only known once that future resolves via its done-callback
- Reusing a single goal handle or action client instance across multiple concurrent goals without accounting for the server's `execute_callback`/`handle_accepted` concurrency model, which can vary based on the server's configured goal execution policy (single-goal vs. multi-goal handling)

[Inference] The exact concurrency policy for handling multiple simultaneous goals sent to the same action server (e.g., whether a new goal preempts an executing one by default) is configurable and has default-behavior nuances that differ across ROS2 distributions and server implementation choices, so multi-goal handling should be explicitly verified rather than assumed.

**Related Topics**

- Services and Actions Comparison: Choosing the Right Communication Pattern
- Goal Concurrency Policies and Preemption Handling
- Callback Groups for Non-Blocking Action Execution
- Navigation2 Action Interfaces (NavigateToPose, FollowPath)
- Custom `.action` Interface Package Structuring
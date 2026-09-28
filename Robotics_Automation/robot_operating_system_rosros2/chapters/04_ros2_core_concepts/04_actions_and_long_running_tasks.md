## Actions and Long Running Tasks

### Overview

Actions are ROS2's communication pattern purpose-built for goal-oriented, long-running, cancellable operations that report progress along the way — navigating to a pose, executing an arm trajectory, running a multi-second calibration. Structurally, an Action is a composition of Services and Topics rather than a wholly separate transport: goal submission and result retrieval use service-like request/response semantics, while feedback streams over a topic-like channel. This section covers `.action` interface definitions, the action server/client API, the goal lifecycle (accept/reject, execute, cancel, succeed/abort), and feedback handling.

### Action Interface Definition (`.action`)

An `.action` file defines three message sections — Goal, Result, and Feedback — separated by two sets of three dashes.

**Example — a custom action definition**

```plaintext
# Fibonacci.action
# Goal
int32 order
---
# Result
int32[] sequence
---
# Feedback
int32[] partial_sequence
```

**Key Points**

- The **Goal** is what the client sends to initiate the action (analogous to a service request); the **Result** is what the server returns upon completion (analogous to a service response); the **Feedback** is an arbitrary number of intermediate messages the server may publish while the goal is executing, which a service has no equivalent for.
- `rosidl` compiles this into goal, result, and feedback message types plus the supporting `SendGoal`, `GetResult`, and `FeedbackMessage` service/topic types that implement the action underneath — application code interacts with the higher-level Action Server/Client API and rarely touches these directly.

### Action Server Implementation

**Example — C++ action server (Fibonacci, the canonical ROS2 tutorial example)**

```cpp
#include "rclcpp_action/rclcpp_action.hpp"
#include "my_action_interfaces/action/fibonacci.hpp"

using Fibonacci = my_action_interfaces::action::Fibonacci;
using GoalHandleFibonacci = rclcpp_action::ServerGoalHandle<Fibonacci>;

class FibonacciActionServer : public rclcpp::Node
{
public:
  FibonacciActionServer() : Node("fibonacci_action_server")
  {
    action_server_ = rclcpp_action::create_server<Fibonacci>(
      this, "fibonacci",
      std::bind(&FibonacciActionServer::handle_goal, this, _1, _2),
      std::bind(&FibonacciActionServer::handle_cancel, this, _1),
      std::bind(&FibonacciActionServer::handle_accepted, this, _1));
  }

private:
  rclcpp_action::Server<Fibonacci>::SharedPtr action_server_;

  rclcpp_action::GoalResponse handle_goal(
    const rclcpp_action::GoalUUID &,
    std::shared_ptr<const Fibonacci::Goal> goal)
  {
    if (goal->order > 100) {
      return rclcpp_action::GoalResponse::REJECT;
    }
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
    auto result = std::make_shared<Fibonacci::Result>();
    auto & sequence = feedback->partial_sequence;
    sequence.push_back(0);
    sequence.push_back(1);

    for (int i = 1; i < goal_handle->get_goal()->order && rclcpp::ok(); ++i) {
      if (goal_handle->is_canceling()) {
        result->sequence = sequence;
        goal_handle->canceled(result);
        return;
      }
      sequence.push_back(sequence[i] + sequence[i - 1]);
      goal_handle->publish_feedback(feedback);
      std::this_thread::sleep_for(std::chrono::milliseconds(500));
    }

    if (rclcpp::ok()) {
      result->sequence = sequence;
      goal_handle->succeed(result);
    }
  }
};
```

**Key Points**

- Three distinct callbacks structure every action server: `handle_goal` (accept or reject a newly-arrived goal, typically based on validating input), `handle_cancel` (respond to a cancellation request, accepting or rejecting it), and `handle_accepted` (invoked once a goal is accepted, responsible for actually executing it — commonly on a separate thread, since the execution callback should not block the callbacks handling new goals or cancellation requests).
- Executing the goal on a detached thread (as above) is a standard pattern specifically because `handle_accepted` runs on the executor's thread(s); a long-running `execute()` called synchronously there would block the server from processing subsequent goal/cancel requests, defeating the purpose of Actions being interruptible.
- `goal_handle->is_canceling()` must be checked periodically within the execution loop for cancellation to actually take effect; cancellation in ROS2 Actions is cooperative, not preemptive — the server code itself must poll for and honor the cancellation request, which is not automatically enforced by the middleware.

### Action Client Implementation

**Example — C++ action client with feedback and result callbacks**

```cpp
auto client = rclcpp_action::create_client<Fibonacci>(node, "fibonacci");

if (!client->wait_for_action_server(std::chrono::seconds(5))) {
  RCLCPP_ERROR(node->get_logger(), "Action server not available");
  return;
}

auto goal_msg = Fibonacci::Goal();
goal_msg.order = 10;

auto send_goal_options = rclcpp_action::Client<Fibonacci>::SendGoalOptions();

send_goal_options.feedback_callback =
  [](GoalHandleFibonacci::SharedPtr, const std::shared_ptr<const Fibonacci::Feedback> feedback) {
    // process partial_sequence updates
  };

send_goal_options.result_callback =
  [](const GoalHandleFibonacci::WrappedResult & result) {
    switch (result.code) {
      case rclcpp_action::ResultCode::SUCCEEDED:
        // use result.result->sequence
        break;
      case rclcpp_action::ResultCode::ABORTED:
      case rclcpp_action::ResultCode::CANCELED:
        // handle failure/cancellation
        break;
    }
  };

client->async_send_goal(goal_msg, send_goal_options);
```

**Key Points**

- `async_send_goal` returns a future for the *goal handle* (whether the goal was accepted), which is distinct from the eventual *result* future — accepting a goal and completing it are separate events, each with its own callback/future in the client API, reflecting that a goal may be accepted but later cancelled or aborted before producing a result.
- The client can request cancellation of an in-progress goal via the goal handle (`client->async_cancel_goal(goal_handle)`), which triggers the server's `handle_cancel` callback — but as noted above, actual cessation of work depends on the server's execution loop cooperatively checking for and honoring that request.

### The Goal Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Pending: Goal submitted
    Pending --> Rejected: handle_goal returns REJECT
    Pending --> Executing: handle_goal returns ACCEPT
    Executing --> Succeeded: goal_handle->succeed()
    Executing --> Aborted: goal_handle->abort()
    Executing --> Canceling: cancel request accepted
    Canceling --> Canceled: goal_handle->canceled()
    Rejected --> [*]
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
```

**Key Points**

- `abort()` is distinct from `canceled()`: abort signals that the server itself determined the goal could not be completed (an internal failure condition, e.g., a detected fault during execution), while `canceled()` signals that the goal was terminated in response to an external cancellation request — client-side handling commonly distinguishes these, since an abort may warrant a retry with different parameters while a cancellation was the client's own choice.
- A goal handle in `Executing` state that never calls `succeed()`, `abort()`, or `canceled()` leaves the client's result future pending indefinitely — action server implementations must ensure every code path through `execute()` terminates in one of these three terminal calls.

### Feedback Handling Considerations

**Key Points**

- Feedback publication frequency is entirely up to the server's implementation — there is no mandated minimum or maximum rate — but [Inference] excessively frequent feedback (e.g., publishing on every iteration of a tight inner loop) can introduce unnecessary DDS traffic and client-side callback overhead disproportionate to the feedback's actual informational value, so throttling feedback to a rate meaningful for a human or supervisory system (e.g., a few Hz) is common practice rather than publishing at the execution loop's native rate.
- A client that only cares about the final result (not progress) can simply omit registering a `feedback_callback`, since feedback and result delivery are independent channels within the action.

### Actions Composed from Services and Topics

```mermaid
flowchart TD
    A[Action Client] -->|"SendGoal (service-like)"| B[Action Server]
    B -->|"Goal accepted/rejected response"| A
    B -->|"Feedback (topic-like stream)"| A
    A -->|"CancelGoal (service-like), optional"| B
    B -->|"GetResult (service-like)"| A
```

**Key Points**

- Understanding this underlying composition explains why `ros2 action list` shows an action as a single named entity, while `ros2 topic list` and `ros2 service list` reveal the underlying `_action/send_goal`, `_action/feedback`, `_action/get_result`, `_action/cancel_goal`, and `_action/status` topics/services that actually implement it — direct introspection of these is rarely necessary but explains the wire-level structure when debugging with lower-level tools.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Action server becomes unresponsive to new goals while executing one | `execute()` run synchronously on the executor's thread instead of a separate thread/callback group | Dispatch execution to a detached thread or a dedicated `ReentrantCallbackGroup` |
| Cancellation requested but goal execution never stops | Server's execution loop doesn't check `is_canceling()` | Poll `is_canceling()` periodically within the execution loop and exit cleanly when true |
| Client's result callback never fires | Goal handle left in `Executing` state — no terminal call (`succeed`/`abort`/`canceled`) reached on some code path | Audit `execute()` for all exit paths, ensuring each reaches a terminal state call |
| Feedback callback never invoked | Server never calls `publish_feedback()`, or client didn't register a `feedback_callback` | Confirm server publishes feedback; confirm client's `SendGoalOptions` includes the callback |
| Goal rejected immediately with no clear reason | `handle_goal` validation logic rejecting based on goal content | Log rejection reasons server-side; verify goal message content against `handle_goal`'s validation |

**Next Steps**

- **Services and Request/Response Communication**
- **Topics and Publish/Subscribe Messaging**
- **Writing Custom `.action` Interfaces and Generated Bindings**
- **Callback Groups and Executors: Structuring Concurrent Action Execution**
- **Nav2's `NavigateToPose` Action as an Applied Real-World Example**
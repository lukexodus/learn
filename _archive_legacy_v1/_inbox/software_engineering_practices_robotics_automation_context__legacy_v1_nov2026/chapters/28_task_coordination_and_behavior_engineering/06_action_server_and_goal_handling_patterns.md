## Action Server and Goal Handling Patterns


### Overview

An **action** is the ROS 2 communication pattern for long-running, preemptable tasks that report progress, such as navigating to a pose, executing a trajectory, grasping an object, or running a docking sequence. A client sends a **goal**, the server accepts or rejects it, the server publishes **feedback** while the goal executes, and the goal ends with a **result** and a terminal status. The client can **cancel** the goal at any time.

Actions are built from existing primitives. Three services (send goal, cancel goal, get result) and two topics (feedback, status) are generated for each action name.

| Pattern | Semantics | Suited to |
| --- | --- | --- |
| Topic | Continuous, one-way stream, no acknowledgment | Sensor data, commands that are continuously overwritten |
| Service | One request, one prompt response, blocking-style | Queries, quick configuration changes |
| Action | Goal with acceptance, progress feedback, cancellation, and a final result | Tasks that take seconds to minutes and may need to be stopped |

**Key Points**

- A goal passes through a defined **state machine** with six statuses: unknown, accepted, executing, canceling, succeeded, canceled, and aborted. The last three are terminal. Exactly one terminal state is reached per accepted goal.
- The server decides in a **goal callback** whether to accept or reject, in a **cancel callback** whether to allow cancellation, and in an **accepted callback** or execute callback how to run the goal.
- **Cancellation is cooperative.** Accepting a cancel request only moves the goal to `CANCELING`. The execute loop must notice the request, stop actuation safely, and report `canceled`.
- A goal ended by the server without a client request is **aborted**. A goal ended because the client asked is **canceled**. Keeping the two distinct lets clients react correctly.
- Rejected goals never enter the state machine, and the client learns only that the goal was not accepted. Use rejection for cheap, stateless validation and an explicit result code for failures that need an explanation.
- The execute callback blocks for the duration of the goal, so concurrency design (callback groups, executors, threads) is part of the action design. A blocked executor that cannot process cancel requests is a common defect.
- Worst-case cancellation latency is bounded by how often the loop checks for cancellation plus the time to stop safely: $t_{cancel} \le T_{poll} + t_{stop}$.
- Every result should carry an **outcome code** that is meaningful on all terminal paths (success, abort reasons, cancel), not only on success.

### Action Interface Definition

An action is defined in a `.action` file with three sections separated by `---`: goal, result, feedback.

**Example** (`robot_actions/action/MoveTo.action`)

```text
# Goal: desired target and speed
float32 target_x
float32 target_y
float32 speed          # m/s, must be > 0
---
# Result: outcome code and residual error
uint8 OUTCOME_OK = 0
uint8 OUTCOME_OBSTRUCTED = 1
uint8 OUTCOME_TIMEOUT = 2
uint8 OUTCOME_INVALID = 3
uint8 OUTCOME_PREEMPTED = 4
uint8 OUTCOME_CANCELED = 5
uint8 outcome
float32 final_error
---
# Feedback: progress while executing
float32 distance_remaining
float32 x
float32 y
```

Generate the interface in an interface package with `rosidl_generate_interfaces`:

```cmake
find_package(rosidl_default_generators REQUIRED)
rosidl_generate_interfaces(${PROJECT_NAME}
  "action/MoveTo.action"
)
ament_export_dependencies(rosidl_default_runtime)
```

```xml
<buildtool_depend>rosidl_default_generators</buildtool_depend>
<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

**Interface design guidelines**

| Section | Guideline |
| --- | --- |
| Goal | Express intent and constraints (target, tolerance, speed limit, deadline), not low-level commands. Include units and frames in field names or comments. |
| Result | Include an outcome code with named constants, and any final measurements the caller needs. Fill it on every terminal path. |
| Feedback | Provide progress, current estimate, and phase. Keep messages small, because they are published at a regular rate. |
| Naming | Use verbs for the action name (`move_to`, `grasp`, `dock`) and keep the type name in the interface package. |
| Evolution | Adding fields is easier than changing meanings. Treat constants as a public API. |

### Protocol Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" font-family="sans-serif" font-size="13">
<title>Action Protocol: Services and Topics (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Action Protocol: Services and Topics (svg_diagram)</text>
<rect x="40" y="50" width="170" height="240" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="125" y="160" text-anchor="middle" font-weight="bold" fill="currentColor">Action client</text>
<text x="125" y="182" text-anchor="middle" font-size="11" fill="currentColor">send, cancel, observe</text>
<rect x="570" y="50" width="170" height="240" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="655" y="160" text-anchor="middle" font-weight="bold" fill="currentColor">Action server</text>
<text x="655" y="182" text-anchor="middle" font-size="11" fill="currentColor">accept, execute, report</text>
<line x1="210" y1="95" x2="570" y2="95" stroke="currentColor" stroke-width="2" marker-start="url(#ah)" marker-end="url(#ah)" />
<text x="390" y="87" text-anchor="middle" font-size="12" fill="currentColor">_action/send_goal (service: goal, accepted?)</text>
<line x1="210" y1="140" x2="570" y2="140" stroke="currentColor" stroke-width="2" marker-start="url(#ah)" marker-end="url(#ah)" />
<text x="390" y="132" text-anchor="middle" font-size="12" fill="currentColor">_action/cancel_goal (service: cancel request, code)</text>
<line x1="210" y1="185" x2="570" y2="185" stroke="currentColor" stroke-width="2" marker-start="url(#ah)" marker-end="url(#ah)" />
<text x="390" y="177" text-anchor="middle" font-size="12" fill="currentColor">_action/get_result (service: status, result)</text>
<line x1="570" y1="230" x2="210" y2="230" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="390" y="222" text-anchor="middle" font-size="12" fill="currentColor">_action/feedback (topic: progress)</text>
<line x1="570" y1="270" x2="210" y2="270" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="390" y="262" text-anchor="middle" font-size="12" fill="currentColor">_action/status (topic: goal statuses)</text>
<text x="390" y="312" text-anchor="middle" font-size="12" fill="currentColor">Three services carry control and result, and two topics carry progress and status.</text>
</svg>

| Interface | Purpose | Notes |
| --- | --- | --- |
| `send_goal` service | The client sends the goal and receives acceptance or rejection. | The goal UUID is assigned by the client. |
| `cancel_goal` service | The client asks to cancel one goal, all goals, or goals before a time. | The response carries a return code and the goals that are now canceling. |
| `get_result` service | The client asks for the final status and result of a goal. | The server keeps results for a limited time after a terminal state (the `result_timeout` option). |
| `feedback` topic | The server publishes progress for active goals. | Consumers may miss messages (for example, when joining late). |
| `status` topic | The server publishes the status of all tracked goals. | Used by clients and tools to follow goal states. The default profile is defined by the underlying action stack and may keep the latest status for late joiners. |

### Goal State Machine

```mermaid
stateDiagram-v2
    [*] --> Accepted: goal accepted
    [*] --> Rejected: goal rejected
    Accepted --> Executing: execute
    Accepted --> Canceling: cancel accepted
    Executing --> Canceling: cancel accepted
    Executing --> Succeeded: succeed
    Executing --> Aborted: abort
    Canceling --> Canceled: canceled
    Canceling --> Succeeded: finished anyway
    Canceling --> Aborted: failed while stopping
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
    Rejected --> [*]
```

| Status | Value | Meaning | Terminal |
| --- | --- | --- | --- |
| `STATUS_UNKNOWN` | 0 | Status has not been set. | No |
| `STATUS_ACCEPTED` | 1 | Accepted and awaiting execution. | No |
| `STATUS_EXECUTING` | 2 | Currently being executed. | No |
| `STATUS_CANCELING` | 3 | The client asked to cancel and the server accepted the request. | No |
| `STATUS_SUCCEEDED` | 4 | The goal was achieved. | Yes |
| `STATUS_CANCELED` | 5 | The goal ended after an external cancel request. | Yes |
| `STATUS_ABORTED` | 6 | The server ended the goal without an external request. | Yes |

**Cancel response codes** returned by the `cancel_goal` service:

| Code | Meaning |
| --- | --- |
| `ERROR_NONE` | The cancel request was accepted for at least one goal. |
| `ERROR_REJECTED` | The server's cancel callback rejected the request. |
| `ERROR_UNKNOWN_GOAL_ID` | No goal with this ID is known to the server. |
| `ERROR_GOAL_TERMINATED` | The goal had already reached a terminal state. |

### Server Callback Model

| Callback | Called when | Decision or duty | Default behavior (Python) |
| --- | --- | --- | --- |
| Goal callback | A new goal request arrives | Return accept or reject. Keep it fast and side-effect free. | Accepts every goal |
| Cancel callback | A cancel request arrives for a known active goal | Return accept or reject the cancellation. | Rejects cancellation |
| Accepted callback | After a goal is accepted | Start, queue, or defer execution. Must return promptly. | Starts execution immediately |
| Execute callback | The goal begins executing (Python) | Do the work, publish feedback, set the terminal state, return the result. | None (required) |

**Key Points**

- In `rclpy`, the default cancel callback rejects every cancel request. A server that should be cancelable must supply its own cancel callback.
- If the execute callback returns without setting a terminal state, the server treats the goal as aborted and logs a warning. Always set the terminal state explicitly.
- In `rclcpp_action`, all three callbacks are supplied when the server is created, and the accepted callback must not block. Long-running work belongs in a separate thread or executor task.
- A goal can be accepted with deferred execution (`ACCEPT_AND_DEFER` in C++), in which case the server calls the goal handle's `execute()` later. This supports queues and scheduling.
- A cancel request may arrive while a goal is still in `ACCEPTED`. The server should handle a goal that becomes `CANCELING` before it ever executes.

### Python Reference Server

The server below implements validation, a configurable concurrency policy (`preempt` or `queue`), cooperative cancellation, a timeout, and result codes for every terminal path. It simulates straight-line motion at a given speed. It requires a multi-threaded executor, because goal execution blocks while cancel and goal requests must still be processed.

**Example**

```python
import math
import threading
import time
from collections import deque

import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.callback_groups import ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node

from robot_actions.action import MoveTo


class MoveToServer(Node):
    def __init__(self):
        super().__init__("move_to_server")
        self.declare_parameter("policy", "preempt")   # preempt | queue
        self.declare_parameter("max_speed", 1.0)
        self.declare_parameter("timeout_s", 30.0)

        self._lock = threading.Lock()
        self._active = None          # goal handle currently executing
        self._pending = deque()      # deferred goal handles (queue policy)
        self._x, self._y = 0.0, 0.0  # simulated robot position

        self._server = ActionServer(
            self, MoveTo, "move_to",
            execute_callback=self.execute,
            goal_callback=self.on_goal,
            cancel_callback=self.on_cancel,
            handle_accepted_callback=self.on_accepted,
            callback_group=ReentrantCallbackGroup(),
            result_timeout=30,
        )

    # ---- admission: cheap, stateless validation only
    def on_goal(self, goal):
        max_speed = self.get_parameter("max_speed").value
        finite = math.isfinite(goal.target_x) and math.isfinite(goal.target_y)
        if not finite or not (0.0 < goal.speed <= max_speed):
            self.get_logger().warn("rejecting invalid goal")
            return GoalResponse.REJECT
        return GoalResponse.ACCEPT

    # ---- cancellation: allow it; the execute loop performs the stop
    def on_cancel(self, goal_handle):
        return CancelResponse.ACCEPT

    # ---- concurrency policy
    def on_accepted(self, goal_handle):
        policy = self.get_parameter("policy").value
        start = False
        with self._lock:
            if self._active is None or not self._active.is_active:
                self._active, start = goal_handle, True
            elif policy == "preempt":
                self._active.abort()          # server-initiated end -> ABORTED
                self._active, start = goal_handle, True
            else:                             # queue
                self._pending.append(goal_handle)
        if start:
            goal_handle.execute()

    def _is_current(self, goal_handle):
        with self._lock:
            return goal_handle is self._active and goal_handle.is_active

    def _on_finished(self, goal_handle):
        nxt = None
        with self._lock:
            if self._active is goal_handle:
                self._active = None
                if self._pending:
                    nxt = self._pending.popleft()
                    self._active = nxt
        if nxt is not None:
            nxt.execute()

    def _stop_motion(self):
        self.get_logger().info("motion stopped")   # command zero velocity here

    # ---- execution
    def execute(self, goal_handle):
        goal = goal_handle.request
        result, feedback = MoveTo.Result(), MoveTo.Feedback()
        dt, t0 = 0.1, time.monotonic()
        timeout_s = self.get_parameter("timeout_s").value
        try:
            while True:
                if not self._is_current(goal_handle):
                    # Preempted: abort() was already called by the new goal.
                    result.outcome = MoveTo.Result.OUTCOME_PREEMPTED
                    return result
                if goal_handle.is_cancel_requested:
                    self._stop_motion()
                    result.outcome = MoveTo.Result.OUTCOME_CANCELED
                    result.final_error = self._distance(goal)
                    goal_handle.canceled()
                    return result
                dist = self._distance(goal)
                if dist < 0.01:
                    result.outcome = MoveTo.Result.OUTCOME_OK
                    result.final_error = dist
                    goal_handle.succeed()
                    return result
                if time.monotonic() - t0 > timeout_s:
                    self._stop_motion()
                    result.outcome = MoveTo.Result.OUTCOME_TIMEOUT
                    result.final_error = dist
                    goal_handle.abort()
                    return result

                step = min(goal.speed * dt, dist)
                with self._lock:
                    self._x += step * (goal.target_x - self._x) / dist
                    self._y += step * (goal.target_y - self._y) / dist
                feedback.distance_remaining = dist - step
                feedback.x, feedback.y = self._x, self._y
                goal_handle.publish_feedback(feedback)
                time.sleep(dt)   # simulated work; use real device waits in practice
        finally:
            self._on_finished(goal_handle)

    def _distance(self, goal):
        return math.hypot(goal.target_x - self._x, goal.target_y - self._y)


def main():
    rclpy.init()
    node = MoveToServer()
    executor = MultiThreadedExecutor()
    executor.add_node(node)
    try:
        executor.spin()
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Observations**

- Validation lives in the goal callback, and the loop never trusts that a goal is still current. After each iteration boundary it re-checks whether it was preempted or canceled.
- Every terminal path sets both a goal state (`succeed`, `abort`, `canceled`) and a result outcome, so a client can distinguish a timeout abort from a preemption abort.
- `time.sleep` is acceptable here only because the multi-threaded executor and the reentrant callback group let other callbacks (including cancel requests) run concurrently.
- A deferred goal that is canceled while queued reaches `execute()` already in the canceling path, and the first loop iteration reports it as canceled.

### Python Reference Client

**Example**

```python
import rclpy
from action_msgs.msg import GoalStatus
from rclpy.action import ActionClient
from rclpy.node import Node

from robot_actions.action import MoveTo


class MoveToClient(Node):
    def __init__(self):
        super().__init__("move_to_client")
        self._client = ActionClient(self, MoveTo, "move_to")
        self._goal_handle = None
        self._cancel_timer = None
        self.done = False

    def send(self, x, y, speed, cancel_after=None):
        if not self._client.wait_for_server(timeout_sec=5.0):
            self.get_logger().error("action server unavailable")
            self.done = True
            return
        goal = MoveTo.Goal(target_x=x, target_y=y, speed=speed)
        future = self._client.send_goal_async(goal, feedback_callback=self._on_feedback)
        future.add_done_callback(self._on_response)
        if cancel_after is not None:
            self._cancel_timer = self.create_timer(cancel_after, self._cancel_once)

    def _on_response(self, future):
        handle = future.result()
        if not handle.accepted:
            self.get_logger().warn("goal rejected")
            self.done = True
            return
        self._goal_handle = handle
        handle.get_result_async().add_done_callback(self._on_result)

    def _on_feedback(self, msg):
        self.get_logger().info(f"remaining {msg.feedback.distance_remaining:.2f} m")

    def _on_result(self, future):
        wrapped = future.result()
        names = {GoalStatus.STATUS_SUCCEEDED: "SUCCEEDED",
                 GoalStatus.STATUS_CANCELED: "CANCELED",
                 GoalStatus.STATUS_ABORTED: "ABORTED"}
        self.get_logger().info(
            f"finished {names.get(wrapped.status, wrapped.status)} "
            f"outcome={wrapped.result.outcome}")
        self.done = True

    def _cancel_once(self):
        self._cancel_timer.cancel()
        if self._goal_handle is not None:
            self._goal_handle.cancel_goal_async()


def main():
    rclpy.init()
    node = MoveToClient()
    node.send(3.0, 4.0, 1.0)              # distance 5 m at 1 m/s
    while rclpy.ok() and not node.done:
        rclpy.spin_once(node, timeout_sec=0.1)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output** (abbreviated, timestamps omitted)

```text
[INFO] [move_to_client]: remaining 4.90 m
[INFO] [move_to_client]: remaining 4.80 m
...
[INFO] [move_to_client]: remaining 0.00 m
[INFO] [move_to_client]: finished SUCCEEDED outcome=0
```

With `node.send(3.0, 4.0, 1.0, cancel_after=2.0)` the feedback stops at roughly 3 m remaining and the final line reads `finished CANCELED outcome=5`.

### C++ Server and Client

The C++ API makes the callback structure explicit. `handle_accepted` must return immediately, so execution runs in a separate thread.

**Example** (server)

```cpp
#include <cmath>
#include <functional>
#include <memory>
#include <thread>

#include "rclcpp/rclcpp.hpp"
#include "rclcpp_action/rclcpp_action.hpp"
#include "robot_actions/action/move_to.hpp"

class MoveToServer : public rclcpp::Node
{
public:
  using MoveTo = robot_actions::action::MoveTo;
  using GoalHandle = rclcpp_action::ServerGoalHandle<MoveTo>;

  MoveToServer() : Node("move_to_server")
  {
    using namespace std::placeholders;
    server_ = rclcpp_action::create_server<MoveTo>(
      this, "move_to",
      std::bind(&MoveToServer::handle_goal, this, _1, _2),
      std::bind(&MoveToServer::handle_cancel, this, _1),
      std::bind(&MoveToServer::handle_accepted, this, _1));
  }

private:
  rclcpp_action::GoalResponse handle_goal(
    const rclcpp_action::GoalUUID &, std::shared_ptr<const MoveTo::Goal> goal)
  {
    const bool finite = std::isfinite(goal->target_x) && std::isfinite(goal->target_y);
    if (!finite || !(goal->speed > 0.0f)) {
      return rclcpp_action::GoalResponse::REJECT;
    }
    return rclcpp_action::GoalResponse::ACCEPT_AND_EXECUTE;
  }

  rclcpp_action::CancelResponse handle_cancel(const std::shared_ptr<GoalHandle>)
  {
    return rclcpp_action::CancelResponse::ACCEPT;
  }

  void handle_accepted(const std::shared_ptr<GoalHandle> gh)
  {
    // Return quickly; execute in a separate thread (see lifetime note below).
    std::thread{std::bind(&MoveToServer::execute, this, std::placeholders::_1), gh}.detach();
  }

  void execute(const std::shared_ptr<GoalHandle> gh)
  {
    const auto goal = gh->get_goal();
    auto feedback = std::make_shared<MoveTo::Feedback>();
    auto result = std::make_shared<MoveTo::Result>();
    const double dt = 0.1;
    rclcpp::Rate rate(10);

    while (rclcpp::ok()) {
      if (gh->is_canceling()) {
        result->outcome = MoveTo::Result::OUTCOME_CANCELED;
        gh->canceled(result);
        return;
      }
      const double dx = goal->target_x - x_;
      const double dy = goal->target_y - y_;
      const double dist = std::hypot(dx, dy);
      if (dist < 0.01) {
        result->outcome = MoveTo::Result::OUTCOME_OK;
        result->final_error = static_cast<float>(dist);
        gh->succeed(result);
        return;
      }
      const double step = std::min(goal->speed * dt, dist);
      x_ += step * dx / dist;
      y_ += step * dy / dist;
      feedback->distance_remaining = static_cast<float>(dist - step);
      feedback->x = static_cast<float>(x_);
      feedback->y = static_cast<float>(y_);
      gh->publish_feedback(feedback);
      rate.sleep();
    }
    if (gh->is_active()) {          // shutdown while executing
      result->outcome = MoveTo::Result::OUTCOME_TIMEOUT;
      gh->abort(result);
    }
  }

  rclcpp_action::Server<MoveTo>::SharedPtr server_;
  double x_{0.0}, y_{0.0};
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<MoveToServer>());
  rclcpp::shutdown();
  return 0;
}
```

**Lifetime note.** Detached threads may still run after the node is destroyed. Production servers track their threads (or use a thread pool) and join them in the destructor, and protect shared state such as `x_` and `y_` with a mutex when several goals can run.

**Example** (client)

```cpp
using MoveTo = robot_actions::action::MoveTo;
using GoalHandle = rclcpp_action::ClientGoalHandle<MoveTo>;

auto client = rclcpp_action::create_client<MoveTo>(node, "move_to");
if (!client->wait_for_action_server(std::chrono::seconds(5))) {
  RCLCPP_ERROR(node->get_logger(), "action server unavailable");
  return;
}

auto goal = MoveTo::Goal();
goal.target_x = 3.0f; goal.target_y = 4.0f; goal.speed = 1.0f;

auto options = rclcpp_action::Client<MoveTo>::SendGoalOptions();
options.goal_response_callback = [node](GoalHandle::SharedPtr handle) {
  if (!handle) RCLCPP_WARN(node->get_logger(), "goal rejected");
};
options.feedback_callback =
  [node](GoalHandle::SharedPtr, const std::shared_ptr<const MoveTo::Feedback> fb) {
    RCLCPP_INFO(node->get_logger(), "remaining %.2f m", fb->distance_remaining);
  };
options.result_callback = [node](const GoalHandle::WrappedResult & r) {
  switch (r.code) {
    case rclcpp_action::ResultCode::SUCCEEDED: break;
    case rclcpp_action::ResultCode::ABORTED:   break;
    case rclcpp_action::ResultCode::CANCELED:  break;
    default: break;
  }
  RCLCPP_INFO(node->get_logger(), "outcome=%u", r.result->outcome);
};
client->async_send_goal(goal, options);
```

The goal response callback signature has changed across ROS 2 distributions (older releases pass a shared future, newer ones pass the goal handle directly), so match the signature of your installed version. The client API also offers `async_cancel_goal`, `async_cancel_all_goals`, and `async_cancel_goals_before`.

### Goal Admission Patterns

| Pattern | Mechanism | Use when | Caution |
| --- | --- | --- | --- |
| Stateless validation | Reject in the goal callback on malformed or out-of-range fields | Cheap checks that need no explanation | The client sees only a rejection with no reason |
| Stateful rejection | Reject when the server is busy or in the wrong mode | The server supports a single task and callers should retry later | Guard the "busy" test with a lock to avoid races between concurrent requests |
| Accept then abort with code | Accept, then abort with an outcome such as `OUTCOME_INVALID` | Failures that need a reason, or checks that depend on live state (reachability, resource availability) | Costs a full goal lifecycle |
| Capability gating | Reject when a required resource or mode is unavailable | The robot may be in a fault, teleoperation, or maintenance mode | Publish the reason through a status topic or diagnostics |
| Rate limiting | Reject or delay goals arriving faster than a defined rate | Protecting a slow downstream system | Make the policy visible in the interface documentation |

### Concurrency Policies

| Policy | Behavior | Implementation notes |
| --- | --- | --- |
| Reject while busy | The new goal is rejected if one is active | Simplest. Callers must handle rejection and retry. |
| Preempt | The new goal replaces the active one. The old goal ends `ABORTED`. | The old execute loop must notice it is no longer current and stop touching shared state. |
| Queue (FIFO) | Goals wait for earlier ones | Use deferred execution. Worst-case wait for goal $k$ is $W_k = \sum_{i<k} S_i$ over the service times of earlier goals. |
| Priority queue | Higher-priority goals run first | Define aging to avoid starvation, and decide whether a higher-priority goal may preempt. |
| Parallel goals | Several goals run at once | Only for goals using disjoint resources. Each goal needs its own state and its own resource claim. |
| Latest-wins coalescing | Only the newest pending goal is kept | Suitable for continuously updated targets. |

**Preemption hand-off checklist**

1. Mark the old goal as ended (`abort()`), so the client sees a definite terminal state.
2. Ensure the old loop observes that it is no longer current and exits without issuing further commands.
3. Decide whether the new goal starts from a stopped state or blends from the current motion, and document it.
4. Use a lock around the "current goal" reference, because accepted callbacks and execute loops run concurrently.

### Cancellation Patterns

| Pattern | Description |
| --- | --- |
| Cooperative polling | The execute loop checks the cancel flag every iteration and stops safely. |
| Event-driven cancel | A cancel callback sets a flag or signals a condition variable that wakes a blocked worker. |
| Non-cancelable phase | The cancel callback rejects requests during a phase that must not be interrupted (for example, a gripper closing on a held object), and the phase boundary is documented. |
| Cancel propagation | A server that delegates to child actions cancels each active child when its own goal is canceled or aborted. |
| Cancel with cleanup | On cancel, the server stops actuation, releases resources, and then reports `canceled`. |
| Cancel-all and cancel-before | The client cancels all goals or those before a time, which is useful when a mission changes. |

**Key Points**

- Always stop actuation before reporting `canceled`. A terminal state tells the client the robot is no longer working on the goal.
- A goal that completes while a cancel request is pending may legitimately end `SUCCEEDED` or `ABORTED`. Clients must handle all three terminal statuses after requesting cancellation.
- The cancel return code reports what the server decided about the request, and the goal's terminal status reports what finally happened. Treat them separately.
- Measure cancellation latency in tests, and compare it with the stopping distance or time the application tolerates.

### Feedback and Result Patterns

| Topic | Guideline |
| --- | --- |
| Feedback rate | Publish at a bounded rate (for example 2 to 10 Hz), not at every control cycle. |
| Feedback content | Progress, a phase identifier, and the key estimate the client needs. Avoid large payloads. |
| Missed feedback | Treat feedback as best-effort progress, and do not depend on every message for correctness. Rely on the result for final facts. |
| Result completeness | Fill the outcome code and measurements on every terminal path, including cancel and abort. |
| Result retention | The server keeps results for a limited time (`result_timeout`). A client that requests the result later than that may receive an unknown-goal response. Retrieve results promptly, or record them on the client side. |
| Late join | A client that connects mid-goal can observe the status topic, but it cannot retrieve the goal handle of goals it did not send. |
| Outcome taxonomy | Use named constants for reasons such as obstructed, timeout, invalid, preempted, and hardware fault. |

### Timeouts and Liveness

| Mechanism | Where | Purpose |
| --- | --- | --- |
| Server deadline | Execute loop | Abort with a timeout outcome if the goal exceeds its allowed duration. |
| Client deadline | Client | Send a cancel request if no result arrives in time, then wait for the terminal state. |
| Progress watchdog | Server or client | Detect a stall when feedback shows no progress for a defined period. |
| Server availability | Client | `wait_for_server` before sending, and handle a server that disappears mid-goal. |
| Result wait bound | Client | Never wait forever on the result future. Combine it with a deadline and cancel. |

Server disappearance is a distinct failure from goal failure. A client whose server stops responding should stop treating the goal as active, report a communication failure, and decide whether to resend after the server returns, taking into account that the goal may or may not have been executed.

### Callback Groups and Executors

| Configuration | Behavior | Consequence |
| --- | --- | --- |
| Single-threaded executor, blocking execute callback | The executor is occupied until the goal ends | Cancel requests and other callbacks cannot run, so cancellation appears broken. |
| Multi-threaded executor, mutually exclusive group | Callbacks in the group run one at a time | An execute callback still blocks cancel handling in the same group. |
| Multi-threaded executor, reentrant group | Callbacks of the group may run concurrently | Execute loops, goal callbacks, and cancel callbacks coexist. Shared state needs locks. |
| C++ with a worker thread per goal | `handle_accepted` returns immediately | Standard C++ pattern. The worker polls `is_canceling()`. |
| Non-blocking, timer-driven execution | A timer advances the goal each tick | No blocked executor threads. The goal state lives in members and is updated by timer callbacks. |

**Key Points**

- For blocking execute callbacks in Python, use a multi-threaded executor and a reentrant callback group for the action server.
- Never wait on a future from inside a callback by calling `spin_until_future_complete` on the same node. Poll the future or restructure the code as callbacks.
- Document the thread-safety assumptions of any shared state that the execute loops and the accepted callback touch.

### Composite Actions and Action Chaining

A server often implements its goal by calling other actions (for example, "dock" calls "navigate" then "align" then "connect"). The composite server is both a server and a client, and it must manage the lifetime of its child goals.

| Concern | Guideline |
| --- | --- |
| Cancel propagation | When the parent is canceled or aborted, cancel any active child goal and wait for its terminal state before reporting. |
| Deadline propagation | Give each child a deadline derived from the remaining parent time budget. |
| Result mapping | Translate child outcomes into the parent's outcome codes, and keep the underlying cause in a message or diagnostic. |
| Feedback aggregation | Report parent-level progress (phase and overall fraction), not a raw copy of child feedback. |
| Failure isolation | Decide per child whether a failure aborts the parent or triggers an alternative. |
| Resource ownership | The parent acquires resources once and holds them across children. |

**Example** (cancel propagation to a child goal, sketched)

```python
def run_child(self, goal_handle, child_client, child_goal, poll=0.05):
    send_future = child_client.send_goal_async(child_goal)
    while not send_future.done():
        time.sleep(poll)
    child = send_future.result()
    if not child.accepted:
        return "rejected"

    result_future = child.get_result_async()
    while not result_future.done():
        if goal_handle.is_cancel_requested or not goal_handle.is_active:
            child.cancel_goal_async()          # propagate cancellation
            while not result_future.done():    # wait for the child's terminal state
                time.sleep(poll)
            return "canceled"
        time.sleep(poll)
    return "finished"
```

This code relies on a multi-threaded executor so the client futures complete while the loop polls them.

### Actions in Behavior and State Machine Frameworks

A **behavior tree** is a tree of control and leaf nodes that is ticked from the root and returns success, failure, or running. A **finite state machine** is a set of states with outcome-labeled transitions. Both commonly wrap actions as leaves or states.

| Framework element | Mapping to an action |
| --- | --- |
| Behavior tree action leaf | Sends the goal on its first tick, returns `RUNNING` while the goal is active, and maps the terminal status to `SUCCESS` or `FAILURE`. When the leaf is halted by a parent, it must cancel the goal. Wrapper base classes such as `RosActionNode` in BehaviorTree.ROS2 follow this pattern. [Version-dependent] |
| State machine action state | Sends the goal on entry, waits for the result, and returns an outcome derived from the terminal status. Preemption of the state cancels the goal. |
| Skill with a start, stop, result interface | An action server is a natural implementation of such an interface, with goal parameters as skill parameters. |

**Key Points**

- An executive that abandons a branch without cancelling its action leaves the robot executing a goal nobody is monitoring. Halt handling must cancel.
- Map all three terminal statuses explicitly. A canceled goal is usually not a failure of the task. It is the executive's own decision.
- Keep timeouts in one place. If both the executive and the server enforce deadlines, define which one wins and what result code each produces.

### Introspection and Command-Line Tools

```bash
ros2 action list -t                         # actions with their types
ros2 action info /move_to                   # clients and servers
ros2 interface show robot_actions/action/MoveTo

ros2 action send_goal /move_to robot_actions/action/MoveTo \
  "{target_x: 3.0, target_y: 4.0, speed: 1.0}" --feedback

ros2 topic echo /move_to/_action/status     # goal states as they change
ros2 service list | grep move_to            # the generated services
```

The generated names follow the pattern `<action>/_action/send_goal`, `<action>/_action/cancel_goal`, `<action>/_action/get_result`, `<action>/_action/feedback`, and `<action>/_action/status`. The `send_goal` command line tool is suitable for manual tests, and it cancels the goal if interrupted.

### Testing

| Scenario | Check |
| --- | --- |
| Valid goal | Accepted, feedback arrives, ends `SUCCEEDED` with the success outcome. |
| Invalid goal | Rejected, with no state change on the server. |
| Cancel during execution | Cancel code `ERROR_NONE`, goal ends `CANCELED`, actuation stopped, result outcome set. |
| Cancel after completion | Cancel code `ERROR_GOAL_TERMINATED`, status unchanged. |
| Cancel of an unknown goal | Cancel code `ERROR_UNKNOWN_GOAL_ID`. |
| Preemption | Old goal ends `ABORTED` with the preempted outcome, new goal executes, and no commands from the old loop appear after the switch. |
| Queued goals | Goals run in order, and a canceled queued goal is reported canceled when its turn arrives. |
| Timeout | Goal ends `ABORTED` with the timeout outcome and actuation stopped. |
| Server restart | Clients detect loss of the server and recover without leaking state. |
| Result retention | A result requested after the retention period is handled gracefully. |
| Cancel latency | Measured end to end under load, and compared with the application's budget. |

**Example** (a helper for integration tests)

```python
import rclpy


def send_and_wait(node, client, goal, timeout=10.0):
    fut = client.send_goal_async(goal)
    rclpy.spin_until_future_complete(node, fut, timeout_sec=timeout)
    handle = fut.result()
    if handle is None or not handle.accepted:
        return None                      # rejected or no response
    rfut = handle.get_result_async()
    rclpy.spin_until_future_complete(node, rfut, timeout_sec=timeout)
    return rfut.result()                 # has .status and .result
```

Run the server in a launch test or a separate process, and assert on both the terminal status and the outcome code. Test the decision logic (validation, policy selection, outcome mapping) as plain functions without ROS where possible.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying on the default cancel callback in `rclpy` | Every cancel request is rejected | Provide a cancel callback that returns accept when cancellation is supported. |
| Blocking execute callback on a single-threaded executor | Cancel and new goals are not processed | Use a multi-threaded executor and a reentrant group, or a timer-driven design. |
| Returning from execute without setting a terminal state | The goal is silently treated as aborted | Set `succeed`, `abort`, or `canceled` on every path, including exceptions. |
| Reporting `canceled` before stopping actuation | The robot keeps moving after the client believes it stopped | Stop first, then report. |
| Ignoring the canceling state of queued goals | Queued goals are never finalized | Check the cancel flag at the start of execution. |
| Shared state touched by an old goal after preemption | Interleaved commands | Check that the goal is still current before each command. |
| Treating cancel acceptance as completion | Premature assumptions in the client | Wait for the terminal status. |
| Work in the goal or accepted callback | The server stops responding | Keep these callbacks short and move work to the execute path. |
| Missing outcome codes on cancel and abort | Clients cannot distinguish failure causes | Fill the result on every terminal path. |
| Retrieving results after retention expires | Unknown-goal errors | Fetch results promptly and record them. |
| Detached threads outliving the node (C++) | Crashes at shutdown | Track and join worker threads. |
| Unbounded waits on futures | Hung clients | Combine waits with deadlines and cancellation. |
| Treating server disappearance as goal failure | Wrong recovery decisions | Handle loss of the server as a separate condition. |

### Design Checklist

1. Define the goal, result, and feedback with units, frames, and outcome constants.
2. Decide the concurrency policy (reject, preempt, queue, parallel) and document it in the interface.
3. Validate cheaply in the goal callback, and use result codes for failures that need explanation.
4. Provide a cancel callback, and define which phases can be canceled.
5. Make the execute loop poll for cancellation and preemption, and bound its worst-case iteration time.
6. Stop actuation before reporting `canceled`, `aborted`, or `succeeded`.
7. Fill the result on every terminal path.
8. Choose executor and callback group settings that match blocking behavior.
9. Add deadlines on both sides, with a clear rule for which one applies.
10. Propagate cancellation and deadlines through composite actions.
11. Test cancel, preempt, queue, timeout, and server-loss scenarios and measure cancel latency.

**Conclusion**

Action servers coordinate long-running robot tasks through a small, well-defined protocol: a goal that is accepted or rejected, progress feedback, cooperative cancellation, and a final result with one terminal status. Reliable servers make four decisions explicit: how goals are admitted, what happens when a second goal arrives (reject, preempt, queue, or run in parallel), how cancellation reaches the hardware, and what outcome code each terminal path reports. Correct executor and callback group configuration keeps cancel requests responsive while goals execute. Composite servers cancel and time-bound their child goals, and executives such as behavior trees and state machines cancel actions when they abandon a branch. Tests that exercise cancellation, preemption, timeouts, and server loss are what turn the protocol's guarantees into dependable behavior.

**Related Topics**

- ROS 2 callback groups, executors, and thread safety
- Quality of service profiles for action topics and services
- Behavior tree action nodes and halt handling
- State machine states that wrap action clients
- Lifecycle nodes and action servers that depend on managed resources
- Skill-based task programming with actions as skill interfaces
- Goal queues, priorities, and scheduling for multi-task robots
- Deadline propagation and timeout design in layered executives
- Diagnostics and monitoring of action servers
- Action introspection and logging tools
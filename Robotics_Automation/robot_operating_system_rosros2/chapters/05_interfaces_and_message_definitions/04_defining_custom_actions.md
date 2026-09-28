## Defining Custom Actions


### Overview

Custom actions extend the goal/feedback/result pattern (covered structurally in prior Actions material) to application-specific long-running, cancellable operations — a custom trajectory execution, a domain-specific search or exploration task, a multi-stage calibration routine. This section covers `.action` file syntax and structure, package/build integration alongside custom messages and services, designing effective goal/feedback/result fields, and conventions distinguishing when a custom action is the right interface choice versus a custom service.

### `.action` File Syntax

An `.action` file defines three field lists — Goal, Result, and Feedback — separated by two lines of three dashes each, building on the same field syntax as `.msg` and `.srv` files.

**Example — a custom action definition**

```plaintext
# ExploreArea.action
# Goal
geometry_msgs/Polygon boundary
float32 min_frontier_size
---
# Result
int32 frontiers_explored
float64 total_distance_traveled
bool completed_fully
---
# Feedback
geometry_msgs/Point current_position
int32 frontiers_remaining
float32 percent_area_covered
```

**Key Points**

- The three sections compile to three distinct generated types (`ExploreArea::Goal`, `ExploreArea::Result`, `ExploreArea::Feedback`), consumed respectively by the client (populating Goal), the server (populating Result upon completion), and the server during execution (populating Feedback repeatedly, as covered in prior Actions material).
- The same primitive types, arrays, constants, and cross-package nested-message rules established for `.msg` and `.srv` files apply identically across all three sections of an `.action` file — there is no additional syntax specific to actions beyond the two-separator, three-section structure.

### Package Structure and Build Integration

Custom actions are conventionally placed in an `action/` directory within the same interfaces package pattern used for messages and services.

**Example — a combined interfaces package**

```plaintext
my_msgs/
├── package.xml
├── CMakeLists.txt
├── msg/
│   └── FrontierInfo.msg
├── srv/
│   └── ClassifyImage.srv
└── action/
    └── ExploreArea.action
```

**Example — `CMakeLists.txt` listing all three interface types together**

```cmake
rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/FrontierInfo.msg"
  "srv/ClassifyImage.srv"
  "action/ExploreArea.action"
  DEPENDENCIES geometry_msgs
)
```

**Key Points**

- Actions have an additional implicit build dependency beyond what messages and services require: `action_msgs`, which provides the `GoalStatus`, `GoalInfo`, and related types underlying every action's status-tracking machinery — most current `ament_cmake`/`rosidl` tooling adds this dependency automatically when an `.action` file is present in the package, but [Unverified] this automatic behavior and its exact scope is worth confirming against the specific ROS2 distribution in use, since build tooling around actions has seen incremental changes across releases.

### Designing Goal Fields

**Key Points**

- A well-designed Goal should contain everything the server needs to *begin* the operation, but nothing more — parameters that only affect *how* progress is reported (as opposed to what the operation actually does) more naturally belong as fixed server-side configuration (a parameter, set via the mechanisms in prior Parameters material) rather than a per-goal field, unless genuinely varying per-call is a real requirement.
- Where a goal has natural validity constraints (e.g., `min_frontier_size` above should be positive), the corresponding `handle_goal` server callback (from prior Actions material) is the appropriate place to validate and reject invalid goals early, rather than accepting an invalid goal and discovering the problem partway through execution.

### Designing Feedback Fields

**Key Points**

- Feedback fields should represent genuinely *incremental* progress information a client can meaningfully act on or display — a percentage complete, a current position, a count of subtasks finished — rather than duplicating the entire eventual Result on every feedback message, which would be both wasteful (larger messages published more frequently) and semantically confusing (is this feedback the actual final result, or an intermediate snapshot?).
- [Inference] Feedback field design benefits from asking "what would a supervisory UI or monitoring node want to display while this is running?" — a progress bar needs a percentage or fraction-complete value; a map-building visualization might want a current pose; a batch-processing task might want a count of items completed versus remaining. Fields that don't serve an identifiable consumer are candidates for removal rather than inclusion "just in case."

### Designing Result Fields

**Key Points**

- The Result should capture the *outcome* of the completed (or cancelled/aborted) operation — following the same `success`/explanation convention discussed for services, a boolean or status-code field indicating the terminal outcome is a common and useful inclusion, since the client's `result_callback` (from prior Actions material) already receives a separate `ResultCode` (`SUCCEEDED`/`ABORTED`/`CANCELED`) at the API level, but a result-level field can carry more nuanced, application-specific outcome detail beyond that coarse three-way classification.
- Result fields populated on a `canceled()` or `abort()` termination (rather than only on `succeed()`) are worth designing deliberately — the example in the prior Actions material's Fibonacci server populates a partial sequence into the result even on cancellation, illustrating that a well-designed Result type should remain meaningful and populate-able even for a non-`SUCCEEDED` terminal outcome.

### Using a Custom Action in Server and Client Code

**Example — referencing the generated action type (C++)**

```cpp
#include "my_msgs/action/explore_area.hpp"

using ExploreArea = my_msgs::action::ExploreArea;
using GoalHandleExploreArea = rclcpp_action::ServerGoalHandle<ExploreArea>;
```

**Example — Python equivalent**

```python
from my_msgs.action import ExploreArea
```

**Key Points**

- As with messages and services, the generated naming follows a consistent, predictable transformation: `ExploreArea.action` becomes `my_msgs/action/explore_area.hpp` (C++ header path) and `my_msgs::action::ExploreArea` (namespaced class), or is importable as `from my_msgs.action import ExploreArea` in Python — the `Goal`, `Result`, and `Feedback` nested types are then accessed as `ExploreArea::Goal`, `ExploreArea_Feedback`, etc. (C++) or `ExploreArea.Goal`, `ExploreArea.Feedback` (Python), following the same pattern established for services' `Request`/`Response`.

### Action vs Service vs Message: Choosing the Right Interface

```mermaid
flowchart TD
    A{Does the operation need<br/>cancellation or progress feedback?} -->|Yes| B[Define a custom Action]
    A -->|No| C{Is it a request expecting<br/>a single direct response?}
    C -->|Yes| D[Define a custom Service]
    C -->|No| E{Is it continuous or<br/>event-driven data, no direct response?}
    E -->|Yes| F[Define a custom Message,<br/>publish on a Topic]
```

**Key Points**

- This decision structure mirrors, and directly builds on, the Services-vs-Topics-vs-Actions architectural criteria introduced in prior Actions material — the addition here is that once the interface *category* is chosen, the actual field-level design of the Goal/Result/Feedback (or Request/Response, or plain message) follows the principles above, tailored to what a client genuinely needs to send and a server genuinely needs to report.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Build fails referencing action-status types | Missing `action_msgs` dependency not automatically resolved by the current toolchain version | Explicitly add `action_msgs` to `package.xml` and `DEPENDENCIES` if automatic resolution doesn't cover it |
| Feedback messages feel redundant with the final result | Feedback fields designed as a full mirror of Result fields rather than genuinely incremental progress indicators | Redesign feedback to represent only progress-relevant information (percentage, current sub-step, counts) |
| Client can't distinguish *why* a goal was aborted versus cancelled | Result type has no outcome/explanation field, relying solely on the coarse `ResultCode` enum | Add an application-specific status/explanation field to the Result, populated on all terminal paths including abort/cancel |
| An operation modeled as a custom Action feels like overkill | The operation is actually fast and non-cancellable in practice, and Action machinery adds unneeded complexity | Reconsider whether a Service better fits; use the decision flow above rather than defaulting to Actions for anything "important-sounding" |
| Goal accepted despite obviously invalid parameters | No validation performed in the `handle_goal` callback | Add validation logic in `handle_goal`, rejecting clearly invalid goals before execution begins |

**Next Steps**

- **Actions and Long-Running Tasks: Server/Client Implementation Deep Dive**
- **Defining Custom Services: `.srv` Syntax and Design**
- **Defining Custom Messages: `.msg` Syntax and Package Structure**
- **`action_msgs` and the GoalStatus Lifecycle**
- **Behavior Trees: Wrapping Custom Actions as BT Action Nodes**
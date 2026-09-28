## Waypoint Following and Sequential Goals

### Overview

Waypoint following extends Nav2's single-goal navigation into multi-goal task execution: rather than issuing one `NavigateToPose` call at a time from an external application, the `waypoint_follower` server accepts an ordered list of poses and autonomously navigates to each in sequence, optionally performing a configurable task (a "waypoint task executor") at each stop before proceeding to the next. This is the standard mechanism for patrol routes, inspection tours, multi-stop delivery, and any workflow requiring a robot to visit several locations in one coordinated mission.

### Architecture

```mermaid
flowchart TD
    A["FollowWaypoints action goal:<br/>ordered list of PoseStamped"] --> B[waypoint_follower]
    B --> C{For each waypoint<br/>in sequence}
    C --> D["Invoke NavigateToPose<br/>(same underlying bt_navigator logic)"]
    D --> E{Arrived?}
    E -->|Yes| F["Waypoint Task Executor<br/>plugin (optional)"]
    E -->|No, failed| G{Waypoint failure policy}
    F --> H[Proceed to next waypoint]
    G -->|Skip and continue| H
    G -->|Abort entire mission| I[Report mission failure]
    H --> C
```

**Key Points**

- `waypoint_follower` does not implement its own independent navigation logic — it drives the same `bt_navigator`/behavior-tree-based navigation used for single-goal requests, once per waypoint in sequence, meaning all the planning, control, and recovery behavior covered elsewhere in Nav2's architecture applies identically to each individual leg of a waypoint mission.
- Because each waypoint leg is a full independent navigation task, per-waypoint recovery behaviors (covered under recovery behaviors and error handling) apply exactly as they would for a standalone single-goal request — a blocked path to waypoint 3 triggers the same recovery escalation logic as it would for any other single navigation goal.

### The `FollowWaypoints` Action Interface

```python
from nav2_simple_commander.robot_navigator import BasicNavigator
from geometry_msgs.msg import PoseStamped

nav = BasicNavigator()
nav.waitUntilNav2Active()

waypoints = [pose1, pose2, pose3]  # list of PoseStamped
nav.followWaypoints(waypoints)

while not nav.isTaskComplete():
    feedback = nav.getFeedback()
    print(f'Executing waypoint {feedback.current_waypoint}')
```

**Key Points**

- The `FollowWaypoints` action's feedback reports which waypoint index is currently being executed, allowing an external application to track mission progress without needing to independently poll or infer position relative to the planned route — this mirrors the general feedback-during-execution pattern common to long-running ROS2 actions.
- Using `nav2_simple_commander`'s Python API for waypoint missions follows the same pythonic interaction pattern introduced under the Nav2 architecture overview for single-goal navigation, extended here to accept a list rather than a single pose.

### Waypoint Task Executors

A **waypoint task executor** is a pluggable behavior invoked once the robot successfully arrives at each waypoint, before proceeding to the next — this is the mechanism for attaching application-specific actions to a route (taking a sensor reading, triggering a photo capture, waiting for a fixed dwell time, signaling a docking or pickup operation) without embedding that logic into the waypoint-following server itself.

```yaml
waypoint_follower:
  ros__parameters:
    waypoint_task_executor_plugin: "wait_at_waypoint"
    wait_at_waypoint:
      plugin: "nav2_waypoint_follower::WaitAtWaypoint"
      waypoint_pause_duration: 5000  # milliseconds
```

**Key Points**

- Following the same `nav2_core` plugin extension pattern used throughout Nav2's planners, controllers, and recovery behaviors, a custom waypoint task executor (e.g., one triggering an external inspection camera capture, or publishing a custom message signaling arrival to another subsystem) can be implemented and swapped in without modifying `waypoint_follower`'s core sequencing logic.
- A task executor that itself takes significant time (e.g., waiting for a manipulation task to complete, or a lengthy sensor scan) directly extends the total mission duration for that leg — mission timing estimates for a waypoint route should generally account for both travel time between waypoints and the cumulative time spent in task executors at each stop, not travel time alone.

### Waypoint Failure Policies

Because a multi-waypoint mission can encounter a navigation failure at any individual leg, `waypoint_follower` exposes a configurable policy for how to handle a failed waypoint:

| Policy | Behavior |
| --- | --- |
| Skip failed waypoint and continue | The mission proceeds to the next waypoint in the list, logging or reporting the failed one, rather than aborting the entire route |
| Abort entire mission on any failure | A single failed waypoint stops the whole sequence, requiring external intervention or a fresh mission request to resume |

```mermaid
flowchart TD
    A[Waypoint N navigation fails<br/>after recovery attempts exhausted] --> B{stop_on_failure parameter}
    B -->|false| C[Log failure, proceed to waypoint N+1]
    B -->|true| D[Abort mission,<br/>report failure to caller]
```

**Key Points**

- `[Inference]` The appropriate failure policy depends heavily on the mission's semantics: an inspection patrol visiting many independent locations generally benefits from skip-and-continue (one blocked location shouldn't abort visits to all the others), whereas a mission where waypoint order or completeness is itself critical (e.g., a sequential multi-stage delivery where later stops depend on earlier ones having succeeded) more often warrants abort-on-failure, so this parameter should be set deliberately per mission type rather than left at a default without consideration.
- Regardless of the chosen policy, the mission-level `FollowWaypoints` action result reports which specific waypoints failed (when using skip-and-continue), giving the calling application the information needed to decide on follow-up action (retry the failed subset later, alert an operator) rather than only a binary overall success/failure signal.

### Ordering and Route Optimization Considerations

**Key Points**

- `waypoint_follower` executes waypoints strictly in the order provided in the request — it does not perform its own traveling-salesperson-style route optimization to minimize total travel distance or time across the given waypoint set; an application requiring optimized visitation order must compute that ordering itself (or via a separate route-optimization tool) before submitting the ordered list to `FollowWaypoints`.
- `[Inference]` For missions with many waypoints where travel efficiency matters, computing route order upstream (accounting for the actual costmap-based travel cost between waypoints, not just straight-line distance) is likely to produce meaningfully better overall mission time than an arbitrarily or naively ordered waypoint list, though the appropriate optimization approach depends on the specific number of waypoints and how dynamic the environment's costmap is expected to be during mission execution.

### Practical Applications

| Use Case | Pattern |
| --- | --- |
| Security/inspection patrol | Fixed loop of waypoints, `wait_at_waypoint` task executor for a brief dwell/scan at each |
| Multi-room cleaning route | Sequential room-entry waypoints, skip-on-failure policy so one blocked room doesn't halt the whole route |
| Warehouse pick/delivery | Ordered pickup-then-dropoff waypoints where sequence matters, abort-on-failure policy since later stops depend on earlier ones |
| Environmental/sensor survey | Densely spaced waypoints across a survey area, custom task executor triggering a sensor capture at each stop |

**Related Topics**

- Nav2 Architecture Overview
- Behavior Trees for Navigation Logic
- Recovery Behaviors and Error Handling
- Global and Local Planners
- Fiducial Markers and AprilTag Detection (docking/task-executor integration context)
## Recovery Behaviors and Error Handling

### Overview

Recovery behaviors are Nav2's mechanism for autonomously responding to navigation failures — a blocked path, a stuck robot, a stale or invalid costmap state — without requiring operator intervention for every transient problem. Rather than being fixed built-in fallback logic (as in ROS1's `move_base`), recovery behaviors in Nav2 are individually pluggable actions hosted by the `behavior_server` and invoked through the behavior tree exactly like any other navigation action, making recovery strategy itself a configurable, extensible part of the navigation logic rather than hardcoded framework behavior.

### Why Recovery Behaviors Are Necessary

Navigation failures fall into several categories, each requiring a different kind of response:

| Failure Category | Example | Typical Recovery |
| --- | --- | --- |
| Path blocked by transient obstacle | A person or object temporarily in the path | `Wait`, then retry planning |
| Robot physically stuck | Wheel slip, wedged against furniture | `BackUp`, then retry |
| Costmap contains stale/incorrect data | Sensor briefly occluded, producing incorrect obstacle marking | `Spin` (refreshes costmap via full sensor sweep), or `ClearCostmapAroundRobot` |
| Planner cannot find any valid path | Genuinely blocked route, or overly conservative costmap inflation | Escalating retries with alternating strategies, eventually failing the task back to the caller |

**Key Points**

- Different failure categories genuinely require different responses — a `Wait` behavior does nothing to help a robot that is physically wedged, and a `BackUp` does nothing to help stale costmap data — which is precisely why Nav2 provides multiple distinct recovery behavior types rather than one generic "try again" fallback, and why authoring an effective recovery strategy (as covered under behavior trees) means matching the right recovery to the right failure signature rather than applying a single fallback universally.

### Built-in Recovery Behaviors

| Behavior | Action |
| --- | --- |
| `Spin` | Rotates the robot in place by a specified angle, refreshing sensor coverage of the immediate surroundings and clearing stale costmap data along the way |
| `Wait` | Pauses for a specified duration, useful for transient obstacles expected to clear on their own |
| `BackUp` | Drives the robot backward by a specified distance at a specified speed, useful for extracting from a stuck or overly-close-to-obstacle situation |
| `DriveOnHeading` | Drives forward/backward along a specified heading for a specified distance, a more general form of `BackUp` |
| `AssistedTeleop` | Temporarily hands control to a teleoperation source while still applying collision-avoidance constraints, useful for scenarios requiring brief human intervention without fully aborting autonomous behavior |
| `ClearCostmapAroundRobot` / `ClearEntireCostmap` | Explicitly clears costmap data (around the robot or globally), addressing cases where stale obstacle marking is itself the blocking issue rather than a genuine physical obstacle |

```mermaid
flowchart TD
    A[Navigation Failure Detected] --> B{Failure Type}
    B -->|Transient obstacle likely| C[Wait]
    B -->|Possibly stuck/too close| D[BackUp]
    B -->|Stale costmap suspected| E[Spin or ClearCostmapAroundRobot]
    B -->|Requires human judgment| F[AssistedTeleop]
    C --> G{Retry Navigation}
    D --> G
    E --> G
    G -->|Still failing after retries| H[Escalate: report failure to caller]
```

**Key Points**

- Each recovery behavior is hosted as its own action server plugin inside the `behavior_server`, following the same `nav2_core` plugin extension pattern used for planners and controllers — a custom recovery behavior specific to a deployment's own failure modes (e.g., a behavior that requests a door to be opened via a building automation integration) can be added without modifying `behavior_server`'s core implementation.
- `ClearCostmapAroundRobot` addresses a subtly different problem than the physical-motion recovery behaviors: it targets cases where the *costmap's belief* about the world is wrong (stale obstacle data lingering after the actual obstacle has moved), rather than cases where the robot's *physical situation* is the problem — misdiagnosing a stale-costmap failure as a physical-stuck failure (and attempting `BackUp` repeatedly) will not resolve it, since the underlying issue is data staleness, not motion.

### Escalating Recovery via `RoundRobin` and Retry Counts

As introduced under behavior tree structure, recovery behaviors are commonly composed inside a `RoundRobin` node cycling through multiple distinct strategies on successive failures, wrapped in a `RecoveryNode` bounding the total retry count:

```xml
<RecoveryNode number_of_retries="6" name="NavigateRecovery">
  <PipelineSequence name="NavigateWithReplanning">
    <RateController hz="1.0">
      <ComputePathToPose goal="{goal}" path="{path}"/>
    </RateController>
    <FollowPath path="{path}"/>
  </PipelineSequence>
  <ReactiveFallback name="RecoveryFallback">
    <GoalUpdated/>
    <RoundRobin>
      <ClearCostmapAroundRobot name="ClearLocalCostmap"/>
      <Spin spin_dist="1.57"/>
      <Wait wait_duration="5"/>
      <BackUp backup_dist="0.15" backup_speed="0.025"/>
    </RoundRobin>
  </ReactiveFallback>
</RecoveryNode>
```

**Key Points**

- Escalation order matters: placing a cheap, low-disruption recovery (`ClearCostmapAroundRobot`, which involves no robot motion at all) before more disruptive physical recovery behaviors (`BackUp`, which moves the robot and consumes time/battery) means the tree attempts the least costly plausible fix first, only escalating to more disruptive strategies if the cheaper attempts don't resolve the underlying failure.
- `GoalUpdated` as the first branch of the `ReactiveFallback` allows an in-progress recovery sequence to be immediately abandoned if the navigation goal itself changes during recovery (e.g., an operator issues a new goal) — without this check, the tree would otherwise complete its current recovery attempt against a now-stale goal before recognizing the goal has changed.
- The bounded `number_of_retries` on the outer `RecoveryNode` is what prevents indefinite recovery cycling in a genuinely unrecoverable situation — once exhausted, the entire navigation task reports failure back to whatever invoked it (an application node, an operator interface, `nav2_simple_commander`), which is the appropriate point for that caller to decide on further action (alerting an operator, aborting the task, trying an entirely different goal).

### Collision Monitor: Proactive Safety Independent of Recovery

Distinct from reactive recovery behaviors triggered after a failure has already occurred, the **Collision Monitor** independently watches raw sensor data for imminent collision or dangerous situations, and can intervene (e.g., halting the robot) faster than the main behavior-tree-mediated navigation loop, providing a safety layer that does not depend on the primary navigation logic correctly detecting a problem first.

```mermaid
flowchart LR
    A[Raw Sensor Data] --> B[Collision Monitor]
    B -->|Imminent collision detected| C["Override /cmd_vel<br/>independent of controller_server"]
    A --> D[Normal costmap/obstacle layers]
    D --> E[controller_server<br/>normal reactive path-following]
```

**Key Points**

- `[Inference]` The Collision Monitor's independence from the main behavior-tree/costmap pipeline is a deliberate safety-architecture choice: a bug, misconfiguration, or unexpected edge case anywhere in the costmap, planner, or controller chain does not need to be individually anticipated and handled for the Collision Monitor's direct sensor-to-safety-response path to still function, providing a layer of defense that does not share the same failure modes as the primary navigation logic it supplements.

### Diagnosing Recurring Recovery Failures

| Symptom | Likely Underlying Cause |
| --- | --- |
| Robot repeatedly fails at the same location | Costmap inflation too conservative for available space at that location, or a genuinely difficult geometric bottleneck the current planner/controller combination cannot handle |
| Recovery succeeds but navigation fails again shortly after | Underlying cause of the original failure was not actually addressed by the recovery attempted — mismatch between failure type and recovery strategy |
| `BackUp` or `Spin` recovery itself fails or collides | Recovery behavior's own motion parameters (distance, speed) not validated against the immediate local environment before execution |
| Task escalates to full failure frequently despite recovery attempts | `number_of_retries` may be reasonable but the chosen recovery behaviors don't address the actual recurring failure mode — revisit which behaviors are included in the `RoundRobin`, not just how many retries are allowed |

**Key Points**

- A pattern of recovery "succeeding" (the behavior completes without its own error) but navigation subsequently failing again almost immediately is a strong signal that the selected recovery behavior does not actually address the true underlying failure cause — this is the recovery-strategy analog of treating a symptom rather than the underlying problem, and warrants revisiting the failure-category-to-recovery-behavior mapping rather than simply increasing retry counts.

**Related Topics**

- Behavior Trees for Navigation Logic
- Global and Local Planners
- Costmaps and Costmap Layers
- Nav2 Architecture Overview
- Debugging Transform Tree Issues
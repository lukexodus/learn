## Exception Handling and Recovery Behaviors


### Overview

Robotic and automation systems operate in the physical world, where sensors are noisy, actuators stall, networks drop packets, and the environment changes without notice. **Exception handling** is the set of mechanisms that detect abnormal conditions and keep them from propagating uncontrolled. **Recovery behaviors** are the deliberate actions a system takes afterward to return to nominal operation, degrade gracefully, or reach a safe state.

Task coordination layers such as state machines, behavior trees, and task planners are where most recovery logic lives. These layers decide *what to do next* when a skill, such as a grasp, a navigation goal, or a scan, does not complete as planned.

**Key Points**

- Exception handling answers "how do we notice and contain a fault?" Recovery answers "what do we do about it?" Both must be designed together.
- Faults differ in nature (transient, persistent, safety-critical), so the response should differ too: retry, fallback, reset, replan, safe stop, or escalate.
- Every recovery path must be bounded in attempts, in time, and in the actions it may take.
- Software recovery complements hardware safety functions (emergency stop, safe torque off) and never replaces them.
- Recovery logic is only trustworthy if it is exercised through fault-injection testing.

### Foundational Concepts

- **Fault, Error, Failure**: A *fault* is a root cause (a loose connector). An *error* is the incorrect internal state it produces (a stale encoder value). A *failure* is the externally visible deviation from the specification (the arm drifts off target).
- **Finite State Machine (FSM)**: A model with a finite set of states and event-driven transitions between them. Recovery is typically expressed as dedicated error or recovering states with explicit exit transitions.
- **Behavior Tree (BT)**: A tree of nodes that is *ticked* periodically. Each node returns `SUCCESS`, `FAILURE`, or `RUNNING`. Composite nodes such as Sequence and Fallback (also called Selector) combine children, and decorator nodes such as Retry modify a single child's result.
- **Idempotency**: An operation is idempotent if executing it multiple times has the same effect as executing it once. Idempotent actions (move to a pose, open a gripper) are safe to retry. Non-idempotent actions (dispense a fixed dose, increment a counter) need guards.
- **Watchdog**: A monitor that expects a periodic "kick" or heartbeat. If the kick is missing for longer than a timeout, the watchdog triggers a handler.
- **Safe State**: A condition in which the system poses no unacceptable risk, for example motion stopped with brakes engaged and tooling de-energized.
- **Graceful Degradation**: Continuing at reduced capability (lower speed, fewer sensors, smaller workspace) instead of stopping entirely.

### Failure Taxonomy

| Category | Examples | Typical Detection | Typical First Response |
| --- | --- | --- | --- |
| Transient | Dropped message, momentary sensor dropout, bus CRC error | Timeout, checksum, single-sample outlier | Retry with backoff |
| Perception | Occluded camera, low-confidence detection, calibration drift | Confidence threshold, plausibility check | Re-sense, change viewpoint, fall back to alternate sensor |
| Actuation | Gripper slip, motor stall, joint limit hit | Current spike, encoder mismatch, action result code | Retry with altered parameters, reset actuator |
| Planning | No collision-free path, IK failure, planner timeout | Planner status, deadline expiry | Replan with relaxed constraints, clear stale map data |
| Communication | Lost peer, network partition, middleware discovery failure | Heartbeat loss, liveliness event | Reconnect, switch to local autonomy, reassign task |
| Resource | CPU overload, memory exhaustion, low battery | Health metrics, thresholds | Shed load, degrade, return to dock |
| Software logic | Null dereference, unhandled state, invalid configuration | Exceptions, assertions, schema validation | Restart component, roll back configuration |
| Safety-critical | Human in zone, light curtain tripped, force limit exceeded | Safety-rated inputs, force/torque monitors | Immediate protective stop, latch fault |

### Error Lifecycle: Detect, Contain, Recover, Report

1. **Detect**: Observe the abnormal condition through status codes, exceptions, timeouts, watchdogs, or plausibility checks.
2. **Contain**: Stop the fault from spreading. Halt dependent motion, discard suspect data, and mark downstream consumers as stale.
3. **Classify**: Decide whether the fault is transient, persistent, or safety-critical. This decides which recovery path is eligible.
4. **Recover**: Execute the bounded recovery policy (retry, fallback, reset, replan).
5. **Verify**: Confirm recovery with fresh sensing rather than assumed success.
6. **Report**: Emit structured diagnostics and logs, and update the task result so higher layers know what happened.

### Detection Mechanisms

#### Status Codes, Exceptions, and Result Types

| Mechanism | Strengths | Weaknesses | Typical Use |
| --- | --- | --- | --- |
| Error codes / enums | Explicit, cheap, deterministic | Easy to ignore, verbose propagation | Hardware drivers, real-time loops |
| Exceptions | Separate error path from logic, automatic unwinding | Latency of the throw path can be hard to bound, may be disabled in embedded builds | High-level application logic, initialization |
| Result types (`std::expected`, Rust `Result`) | Compiler-enforced handling, no hidden control flow | Slightly more verbose | Library APIs, safety-conscious code |
| Action result messages | Cross-process, carries error code and text | Requires schema design | Skill servers, task-level coordination |

#### Timeouts and Deadlines

Every blocking call, service request, and action goal should have a bounded wait. A missing timeout turns a transient fault into a hang. Prefer **deadlines** (absolute time by which the whole operation must finish) over per-step timeouts when several steps are chained, so the budget is shared.

#### Watchdogs and Heartbeats

```python
import time

class Watchdog:
    """Polled watchdog: call kick() on every healthy cycle, poll() from a supervisor loop."""

    def __init__(self, timeout_s: float, on_timeout):
        self.timeout_s = timeout_s
        self.on_timeout = on_timeout
        self._last_kick = time.monotonic()
        self._tripped = False

    def kick(self) -> None:
        self._last_kick = time.monotonic()
        self._tripped = False

    def poll(self) -> None:
        elapsed = time.monotonic() - self._last_kick
        if elapsed > self.timeout_s and not self._tripped:
            self._tripped = True          # fire once per outage
            self.on_timeout()

# Usage: stop the base if the velocity command stream goes silent for 0.5 s
def stop_base():
    print("cmd_vel watchdog expired: commanding zero velocity")

cmd_vel_watchdog = Watchdog(timeout_s=0.5, on_timeout=stop_base)
```

Use `time.monotonic()` rather than wall-clock time, because wall-clock time can jump when the system clock is adjusted.

#### Plausibility and Sanity Checks

- **Range checks**: values within physical limits (joint angle, battery voltage).
- **Rate-of-change checks**: a position that jumps 2 m in one cycle indicates a sensor or localization fault.
- **Cross-sensor consistency**: wheel odometry versus IMU yaw rate versus visual odometry.
- **Command/feedback agreement**: if the commanded velocity is nonzero and the encoder reports none for several cycles, suspect a stall or brake.

#### Health Monitoring and Diagnostics

Components should publish a health summary with graded severity (for example OK, WARN, ERROR, STALE). A supervisor aggregates these into a system health level that drives degradation policy. In ROS 2 this role is commonly filled by the diagnostics message types and aggregator tooling, though any structured health-reporting scheme works.

### Exception Handling Constructs

#### Custom Exception Hierarchy

A typed hierarchy lets handlers respond by *category* instead of matching message strings.

```python
import functools
import random
import time
from contextlib import contextmanager


class RobotError(Exception):
    """Base class for all domain errors."""

class TransientError(RobotError):
    """Likely to succeed on retry (bus glitch, momentary dropout)."""

class PersistentError(RobotError):
    """Will not succeed on retry without intervention (dead sensor)."""

class SafetyError(RobotError):
    """Requires immediate protective action; never retried automatically."""


def retry(max_attempts=4, base=0.1, factor=2.0, cap=2.0, retry_on=(TransientError,)):
    """Retry with capped exponential backoff and full jitter.

    Only exception types listed in retry_on are retried. Everything else,
    including SafetyError, propagates immediately.
    """
    def decorator(fn):
        @functools.wraps(fn)
        def wrapper(*args, **kwargs):
            for attempt in range(max_attempts):
                try:
                    return fn(*args, **kwargs)
                except retry_on:
                    if attempt == max_attempts - 1:
                        raise                      # budget exhausted: escalate
                    delay = random.uniform(0, min(cap, base * factor ** attempt))
                    time.sleep(delay)
        return wrapper
    return decorator


@contextmanager
def motion_guard(robot):
    """Guarantee a defined end state whether motion succeeds or fails.

    `robot` is a hypothetical driver exposing enable(), emergency_stop(),
    stop_motion(), and disable().
    """
    robot.enable()
    try:
        yield robot
    except SafetyError:
        robot.emergency_stop()                    # protective action first
        raise                                     # then let supervisors see it
    finally:
        robot.stop_motion()                       # always leave motion halted
        robot.disable()


@retry(max_attempts=3)
def read_force_sensor(sensor):
    value = sensor.read()                         # may raise TransientError
    if abs(value) > 150.0:
        raise SafetyError(f"force limit exceeded: {value} N")
    return value
```

Design notes:

- `retry` is *selective*: it never retries `SafetyError`.
- `finally` guarantees cleanup on every exit path, including exceptions that are not caught locally.
- Catch `Exception` broadly only at an explicit *boundary* (such as a task node wrapper) where the error is converted to a status and reported. Do not use bare `except:`, which would also swallow `KeyboardInterrupt` and `SystemExit`.

#### Real-Time Considerations

- Throwing exceptions can introduce latency that is hard to bound, and some embedded toolchains disable them. Many real-time guidelines therefore keep exceptions out of the hard real-time control loop and use status codes there. Actual behavior varies by compiler, runtime, and platform.
- In C++, rely on **RAII** (resource acquisition is initialization) so destructors release locks, handles, and enable lines during stack unwinding.
- Avoid dynamic allocation, blocking I/O, and logging calls that may block inside the control cycle. Defer reporting to a non-real-time thread through a lock-free queue.
- Hardware abstraction layers commonly signal per-cycle failure through a return code (for example an `OK`/`ERROR` enum in ros2_control hardware interfaces), which lets the controller manager react without exceptions in the fast path.

### Recovery Strategy Catalog

#### Retry

Repeat the same action in the hope the cause was transient. Valid only for idempotent or safely repeatable actions, with a bounded attempt count.

If each independent attempt succeeds with probability $p$, the probability that at least one of $n$ attempts succeeds is:

$$P_{success} = 1 - (1 - p)^n$$

For $p = 0.7$ and $n = 3$, $P_{success} = 1 - 0.3^3 = 0.973$. This assumes attempts are statistically independent. A persistent fault such as a bent finger breaks that assumption, and retries only waste time, so classify before retrying.

#### Backoff and Jitter

Immediate retries can hammer a struggling bus, driver, or remote service. **Exponential backoff** spaces attempts out, and **jitter** randomizes them so that many clients do not retry in lockstep. With base delay $t_0$, factor $b$, and cap $t_{max}$, "full jitter" draws the delay for attempt $n$ uniformly:

$$t_n = U\big(0,\ \min(t_{max},\ t_0 \cdot b^{n})\big)$$

#### Retry with Parameter Variation

Repeating identical parameters repeats identical failures for deterministic faults. Vary the input on each attempt:

- Grasp: shift the approach offset, change grasp width, or rotate the gripper by a small angle.
- Planning: increase planning time, loosen tolerances, or switch planner.
- Localization: add particles or trigger a global relocalization.

#### Fallback (Alternate Method)

Switch to a different way of achieving the same goal: a secondary planner, a backup sensor, a teleoperation request, or a conservative controller.

#### Graceful Degradation

Continue with reduced capability. Define discrete **degradation levels** with entry and exit conditions, for example:

- Level 0: nominal, full speed.
- Level 1: reduced speed because one range sensor is stale.
- Level 2: crawl mode because localization covariance is high.
- Level 3: stop and request assistance.

Use hysteresis on level changes (a stricter condition to *leave* a degraded level than to enter it), otherwise the system will flap between levels.

#### Rollback and Compensation

For multi-step tasks, a failure midway may leave the world partially changed. A **compensating action** reverses or neutralizes completed steps. For example, if "pick part" succeeded but "place part" failed, the compensation is "return the part to the source bin" so the cell state is consistent for the next cycle. Record the completed steps so the supervisor knows what to compensate.

#### Reset and Reinitialize

Restart the faulty component (re-home an axis, power-cycle a camera, restart a driver process, clear a costmap). Use this when the component's internal state is suspect. Make resets idempotent and bounded, and verify the component's health afterward before resuming.

#### Replan

When the failure invalidates the current plan (a blocked corridor, an unreachable pose), generate a new plan from the *current* sensed state, not from the state the old plan assumed.

#### Safe Stop

Bring the system to a safe state when recovery is not possible or the fault is safety-critical. Common stop categories from the IEC 60204-1 family:

- **Category 0**: immediate removal of power to the actuators (uncontrolled stop).
- **Category 1**: controlled stop with power available to decelerate, then power removed.
- **Category 2**: controlled stop with power remaining available to the actuators.

The right category depends on the risk assessment for the machine. It is a hazard-analysis decision, not a coding convenience.

#### Escalation

Pass the problem to a higher authority: the parent task, the fleet manager, or a human operator, with enough context (error code, timestamps, last known state, attempted recoveries) to act on.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 250" width="800" height="250" font-family="sans-serif">
<title>Recovery Escalation Ladder (svg_diagram)</title>
<rect width="800" height="250" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold">Recovery Escalation Ladder (svg_diagram)</text>
<rect x="14" y="50" width="112" height="90" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="70" y="76" text-anchor="middle" font-size="14" font-weight="bold">L0</text>
<text x="70" y="100" text-anchor="middle" font-size="13">Retry</text>
<text x="70" y="120" text-anchor="middle" font-size="11">backoff</text>
<rect x="146" y="50" width="112" height="90" rx="8" fill="#e6f2d0" stroke="#444444" />
<text x="202" y="76" text-anchor="middle" font-size="14" font-weight="bold">L1</text>
<text x="202" y="100" text-anchor="middle" font-size="13">Fallback</text>
<text x="202" y="120" text-anchor="middle" font-size="11">alternate method</text>
<rect x="278" y="50" width="112" height="90" rx="8" fill="#f5f0c8" stroke="#444444" />
<text x="334" y="76" text-anchor="middle" font-size="14" font-weight="bold">L2</text>
<text x="334" y="100" text-anchor="middle" font-size="13">Reset</text>
<text x="334" y="120" text-anchor="middle" font-size="11">component</text>
<rect x="410" y="50" width="112" height="90" rx="8" fill="#fbe3c0" stroke="#444444" />
<text x="466" y="76" text-anchor="middle" font-size="14" font-weight="bold">L3</text>
<text x="466" y="100" text-anchor="middle" font-size="13">Replan</text>
<text x="466" y="120" text-anchor="middle" font-size="11">new plan</text>
<rect x="542" y="50" width="112" height="90" rx="8" fill="#f8c9c0" stroke="#444444" />
<text x="598" y="76" text-anchor="middle" font-size="14" font-weight="bold">L4</text>
<text x="598" y="100" text-anchor="middle" font-size="13">Safe stop</text>
<text x="598" y="120" text-anchor="middle" font-size="11">safe state</text>
<rect x="674" y="50" width="112" height="90" rx="8" fill="#e9c0d8" stroke="#444444" />
<text x="730" y="76" text-anchor="middle" font-size="14" font-weight="bold">L5</text>
<text x="730" y="100" text-anchor="middle" font-size="13">Escalate</text>
<text x="730" y="120" text-anchor="middle" font-size="11">operator</text>
<line x1="126" y1="95" x2="144" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="258" y1="95" x2="276" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="390" y1="95" x2="408" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="522" y1="95" x2="540" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="654" y1="95" x2="672" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="400" y="175" text-anchor="middle" font-size="12">Recovery at any level returns the system to nominal operation</text>
<line x1="14" y1="195" x2="784" y2="195" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="400" y="220" text-anchor="middle" font-size="12">Cost, latency, and loss of autonomy increase with each level</text>
</svg>

#### Availability and Recovery Time

System availability depends on both how often it fails and how quickly it recovers:

$$A = \frac{MTBF}{MTBF + MTTR}$$

With $MTBF = 100$ h and $MTTR = 0.5$ h, $A \approx 0.995$. Cutting $MTTR$ to $0.1$ h through automatic recovery raises $A$ to about $0.999$. Fast, reliable automatic recovery often improves availability more than marginally reducing failure frequency.

### Recovery in Finite State Machines

An FSM expresses recovery explicitly: the structure of the machine *is* the recovery policy.

```mermaid
flowchart TD
    A([Idle]) -->|task received| B[Executing]
    B -->|success| A
    B -->|fault detected| C{Classify fault}
    C -->|transient| D[Retry with backoff]
    C -->|persistent| E[Fallback behavior]
    C -->|safety critical| H[Safe stop]
    D -->|recovered| B
    D -->|attempts exhausted| E
    E -->|recovered| B
    E -->|failed| F[Component reset]
    F -->|recovered| B
    F -->|failed| G[Replan or escalate]
    G -->|new plan accepted| B
    G -->|no plan available| H
    H -->|operator acknowledge| A
```

**Example**

A transition table for a grasp skill with explicit recovery outcomes:

| State | Outcome | Next State |
| --- | --- | --- |
| `APPROACH` | `succeeded` | `GRASP` |
| `APPROACH` | `failed` | `REPLAN` |
| `GRASP` | `succeeded` | `LIFT` |
| `GRASP` | `retry` | `GRASP` (attempt counter incremented) |
| `GRASP` | `failed` | `RESET_GRIPPER` |
| `RESET_GRIPPER` | `succeeded` | `GRASP` |
| `RESET_GRIPPER` | `failed` | `SAFE_STOP` |
| `REPLAN` | `succeeded` | `APPROACH` |
| `REPLAN` | `failed` | `SAFE_STOP` |
| `SAFE_STOP` | `acknowledged` | `IDLE` |

FSM recovery guidelines:

- Give every state an outcome for failure. A state with no failure transition is an unhandled exception in graph form.
- Keep attempt counters in the machine's context data and reset them on a successful exit, so a stale count does not poison a later task.
- Use **hierarchical states** so that a single transition from a parent state (for example "any fault in `Manipulation` goes to `Recovering`") covers all child states, which avoids duplicating error transitions.
- Use **history states** where supported to resume the interrupted sub-state after recovery.
- Make `SAFE_STOP` a latched state that requires an explicit acknowledgment, so a flickering fault cannot automatically re-enable motion.

### Recovery in Behavior Trees

Behavior trees express recovery through composition:

- **Fallback (Selector)** tries children left to right and returns `SUCCESS` as soon as one succeeds. The primary behavior is the first child and recovery alternatives follow.
- **Sequence** runs children in order and fails as soon as one fails. Recovery wrappers are usually placed around a sequence.
- **Retry decorator** (commonly `RetryUntilSuccessful`) re-ticks its child up to $N$ times.
- **Reactive variants** re-evaluate earlier conditions every tick, which lets a high-priority condition (such as "goal updated" or "battery low") interrupt a running recovery.
- **Blackboard** entries can carry error codes and context so recovery nodes can choose an appropriate response.

#### Recovery Pattern in a Navigation Tree

The following XML follows the structure used by navigation stacks such as Nav2: a `RecoveryNode` runs its first child and, on failure, runs its second child (the recovery) and tries the first child again, up to a retry limit.

```xml
<root main_tree_to_execute="NavigateWithRecovery">
  <BehaviorTree ID="NavigateWithRecovery">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <RecoveryNode number_of_retries="1" name="ComputePathToPose">
            <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
          </RecoveryNode>
        </RateController>
        <RecoveryNode number_of_retries="1" name="FollowPath">
          <FollowPath path="{path}" controller_id="FollowPath"/>
          <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
        </RecoveryNode>
      </PipelineSequence>
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Spin spin_dist="1.57"/>
          <Wait wait_duration="5"/>
          <BackUp backup_dist="0.30" backup_speed="0.05"/>
        </RoundRobin>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

Node names, ports, and the default recovery sequence differ between Nav2 releases and configurations, so verify this structure against the installed version [Unverified for any specific release]. The pattern is the point: local recovery (clear a costmap, then retry) is nested inside the skill, and broader recovery (spin, wait, back up) wraps the whole navigation pipeline.

#### Self-Contained Behavior Tree with Recovery

This minimal, framework-free implementation demonstrates retry, fallback, exception-to-status conversion, and a safe-stop abort path.

```python
from enum import Enum


class Status(Enum):
    SUCCESS = "SUCCESS"
    FAILURE = "FAILURE"
    RUNNING = "RUNNING"          # unused here: all leaves are synchronous


class Node:
    def __init__(self, name):
        self.name = name

    def tick(self) -> Status:
        raise NotImplementedError


class Action(Node):
    """Leaf node. Converts exceptions and falsy results to FAILURE (exception boundary)."""

    def __init__(self, name, fn):
        super().__init__(name)
        self.fn = fn

    def tick(self):
        try:
            ok = self.fn()
        except Exception as exc:
            print(f"  [{self.name}] raised {type(exc).__name__}: {exc}")
            return Status.FAILURE
        status = Status.SUCCESS if ok else Status.FAILURE
        print(f"  [{self.name}] -> {status.value}")
        return status


class Sequence(Node):
    def __init__(self, name, children):
        super().__init__(name)
        self.children = children

    def tick(self):
        for child in self.children:
            if child.tick() is not Status.SUCCESS:
                return Status.FAILURE
        return Status.SUCCESS


class Fallback(Node):
    def __init__(self, name, children):
        super().__init__(name)
        self.children = children

    def tick(self):
        for child in self.children:
            if child.tick() is Status.SUCCESS:
                return Status.SUCCESS
        return Status.FAILURE


class RetryUntilSuccessful(Node):
    def __init__(self, name, child, attempts):
        super().__init__(name)
        self.child = child
        self.attempts = attempts

    def tick(self):
        for attempt in range(1, self.attempts + 1):
            print(f"  <{self.name}> attempt {attempt}/{self.attempts}")
            if self.child.tick() is Status.SUCCESS:
                return Status.SUCCESS
        return Status.FAILURE


class ForceFailure(Node):
    """Runs the child, then reports FAILURE regardless (used for abort paths)."""

    def __init__(self, name, child):
        super().__init__(name)
        self.child = child

    def tick(self):
        self.child.tick()
        return Status.FAILURE


class Flaky:
    """Test double: fails a set number of times, then succeeds."""

    def __init__(self, name, fail_times, exc=None):
        self.name = name
        self.remaining = fail_times
        self.exc = exc

    def __call__(self):
        if self.remaining > 0:
            self.remaining -= 1
            if self.exc:
                raise self.exc(f"{self.name} timed out")
            return False
        return True


def build(scan_failures, grasp_failures):
    scan = Flaky("scan_part", scan_failures, TimeoutError)
    grasp = Flaky("grasp", grasp_failures)

    pick_and_place = Sequence("PickAndPlace", [
        RetryUntilSuccessful("RetryScan", Action("scan_part", scan), 2),
        Fallback("GraspWithRecovery", [
            RetryUntilSuccessful("RetryGrasp", Action("grasp", grasp), 3),
            Sequence("ResetAndRegrasp", [
                Action("reset_gripper", lambda: True),
                Action("grasp", grasp),
            ]),
        ]),
        Action("place", lambda: True),
    ])

    return Fallback("Mission", [
        pick_and_place,
        ForceFailure("AbortToSafeState", Action("safe_stop", lambda: True)),
    ])


if __name__ == "__main__":
    scenarios = [("A: recoverable", (1, 2)), ("B: unrecoverable", (0, 5))]
    for label, (scan_fail, grasp_fail) in scenarios:
        print(f"Scenario {label}")
        result = build(scan_fail, grasp_fail).tick()
        print(f"Mission result: {result.value}\n")
```

**Output**

```text
Scenario A: recoverable
  <RetryScan> attempt 1/2
  [scan_part] raised TimeoutError: scan_part timed out
  <RetryScan> attempt 2/2
  [scan_part] -> SUCCESS
  <RetryGrasp> attempt 1/3
  [grasp] -> FAILURE
  <RetryGrasp> attempt 2/3
  [grasp] -> FAILURE
  <RetryGrasp> attempt 3/3
  [grasp] -> SUCCESS
  [place] -> SUCCESS
Mission result: SUCCESS

Scenario B: unrecoverable
  <RetryScan> attempt 1/2
  [scan_part] -> SUCCESS
  <RetryGrasp> attempt 1/3
  [grasp] -> FAILURE
  <RetryGrasp> attempt 2/3
  [grasp] -> FAILURE
  <RetryGrasp> attempt 3/3
  [grasp] -> FAILURE
  [reset_gripper] -> SUCCESS
  [grasp] -> FAILURE
  [safe_stop] -> SUCCESS
Mission result: FAILURE
```

In Scenario B, the final status is `FAILURE` even though `safe_stop` itself succeeded. The mission did not complete, and the caller must be told so. Do not let a successful recovery action mask an unsuccessful task.

### Recovery in ROS 2

#### Lifecycle Nodes

A managed (lifecycle) node has primary states `Unconfigured`, `Inactive`, `Active`, and `Finalized`, plus transition states. If a transition callback raises an error, the node enters `ErrorProcessing` and its `on_error` callback runs. Returning `SUCCESS` from `on_error` moves the node back to `Unconfigured` so it can be reconfigured. Returning `FAILURE` or `ERROR` moves it to `Finalized`. This gives a standard, supervisable reset path for drivers and skill servers.

#### Action Servers

Actions are the natural boundary for task-level error reporting. The server decides whether a goal ends in success, abort, or cancel, and the result message should carry a machine-readable error code so callers can pick a recovery.

```python
# `Pick` is a hypothetical custom action with a result field `error_code`.
def execute_callback(self, goal_handle):
    result = Pick.Result()
    try:
        self.arm.pick(goal_handle.request.target)
    except TransientError as exc:
        self.get_logger().warn(f"Transient fault during pick: {exc}")
        result.error_code = ErrorCode.TRANSIENT
        goal_handle.abort()
        return result
    except SafetyError as exc:
        self.get_logger().error(f"Safety fault during pick: {exc}")
        self.arm.emergency_stop()
        result.error_code = ErrorCode.SAFETY
        goal_handle.abort()
        return result
    result.error_code = ErrorCode.NONE
    goal_handle.succeed()
    return result
```

The caller (a BT action node or state) maps `TRANSIENT` to a retry, `PERSISTENT` to a fallback or reset, and `SAFETY` to a latched stop.

#### Communication Health

Middleware quality-of-service settings provide built-in detection: a *deadline* event fires when an expected message does not arrive in time, and a *liveliness* event fires when a publisher stops asserting itself. Subscribing to these events (through the client library's event-callback options) turns silent communication loss into an explicit trigger for degradation or reconnection.

### Task-Level and Multi-Robot Coordination

#### Supervisors and Restart Policies

A **supervisor** monitors child components and applies a restart policy when one fails. Useful policy parameters:

- **Restart intensity**: at most $k$ restarts within a window $T$. Beyond that, stop restarting and escalate, so a crash loop does not run forever.
- **Strategy**: restart only the failed child, restart the child and everything that depends on it, or restart the whole group.
- **Backoff** between restarts, with jitter.

#### Circuit Breaker

When a dependency (a planning service, a cloud API, a remote perception node) keeps failing, stop calling it for a cooldown period instead of waiting on timeouts every time. The breaker has three states: *closed* (normal), *open* (calls rejected immediately and a fallback used), and *half-open* (a trial call after the cooldown decides whether to close again).

#### Saga-Style Compensation

For a long task made of steps $s_1, s_2, \dots, s_n$, each step with a compensating action $c_i$ that undoes it, a failure at step $s_k$ triggers $c_{k-1}, c_{k-2}, \dots, c_1$ in reverse order. This keeps the world consistent when a task is abandoned partway.

#### Multi-Robot Failure Handling

- **Heartbeat loss** from a robot marks its tasks as unowned. A coordinator can reassign them using whatever allocation scheme the fleet uses (for example, auction or priority queue).
- **Leases**: a robot holds a task only for a bounded time unless it renews, which prevents duplicated work after a network partition.
- **Idempotent task IDs** let a reassigned task avoid repeating completed steps.
- **Local autonomy mode**: on losing the coordinator, a robot completes or safely abandons its current task rather than stopping in a hazardous location.

### Safety Considerations

- Software recovery is not a safety function. Protective functions such as emergency stop and safe torque off belong in safety-rated hardware or certified safety controllers, with software reacting to them.
- **Never auto-retry safety faults.** A tripped light curtain or force-limit violation should latch and require a deliberate reset.
- **Restart interlocks**: after a protective stop, require an explicit operator acknowledgment and a check that the hazard is cleared before motion is re-enabled.
- **Fail toward the safe state**: define the default behavior on loss of power, loss of communication, and loss of heartbeat as de-energized or braked.
- **Bound recovery motion**: recovery actions that move the robot (backing up, spinning) must obey the same speed, force, and workspace limits as normal motion, and should be disabled when people are nearby unless risk-assessed.
- Standards such as ISO 10218 (industrial robots) and ISO 13849 (safety-related control systems) govern the formal process. Consult the currently applicable editions for your application.

### Observability and Post-Mortem

- **Structured logs**: record a stable error code, component, severity, timestamp, task ID, and key state values, not just free text.
- **Recovery trace**: log each recovery attempt with its type, parameters, and outcome so the history of a failure can be reconstructed.
- **Black-box recording**: keep a rolling buffer of sensor and command data that is saved when a fault triggers (for example, a bag recording), enabling offline analysis.
- **Metrics worth tracking**: recovery success rate per fault class, mean time to recover ($MTTR$), retries per task, escalations per hour, and time spent in degraded modes.
- **Avoid masking**: a recovery that always "works" can hide a deteriorating component. Alert on rising retry rates even when tasks still succeed.

### Testing Recovery Behaviors

Recovery code runs rarely in production, which makes it a common home for latent bugs. Test it deliberately:

- **Unit tests**: verify exception classification, retry limits, and that safety errors propagate.
- **Fault injection**: wrap drivers with test doubles that drop messages, add latency, return corrupt values, or raise at configurable rates.
- **Simulation**: inject sensor dropouts, blocked paths, and actuator stalls in a simulator before touching hardware.
- **Hardware-in-the-loop**: use controlled faults on real hardware, such as unplugging a sensor, to exercise real timing.
- **Soak tests**: run for long periods with random fault injection and check for leaks, retry storms, and states that never recover.

```python
import pytest


def test_retry_recovers_after_transient_errors(monkeypatch):
    monkeypatch.setattr("time.sleep", lambda s: None)   # keep the test fast
    calls = {"n": 0}

    @retry(max_attempts=3)
    def flaky():
        calls["n"] += 1
        if calls["n"] < 3:
            raise TransientError("bus glitch")
        return "ok"

    assert flaky() == "ok"
    assert calls["n"] == 3


def test_retry_does_not_swallow_safety_errors():
    @retry(max_attempts=5)
    def unsafe():
        raise SafetyError("light curtain tripped")

    with pytest.raises(SafetyError):
        unsafe()
```

### Design Guidelines and Anti-Patterns

| Anti-Pattern | Why It Hurts | Better Practice |
| --- | --- | --- |
| Swallowing exceptions (`except: pass`) | Hides faults, leaves system in unknown state | Catch specific types, log, and convert to a status |
| Infinite retry | Hangs the task, hammers failing hardware | Bounded attempts and a total deadline |
| Retrying non-idempotent actions blindly | Duplicated side effects | Check state first, or use idempotency keys |
| Identical-parameter retries for deterministic faults | Repeats the same failure | Vary parameters or switch strategy |
| Recovery that depends on the failed component | Recovery cannot execute | Use independent resources for recovery paths |
| Assuming the world state after failure | Plans on stale data | Re-sense before replanning |
| Flapping between states | Oscillation, wear, instability | Hysteresis and minimum dwell times |
| Auto-clearing safety faults | Unsafe restart | Latch and require acknowledgment |
| Success status after a failed task | Misleads callers and metrics | Report the task outcome separately from recovery success |
| Untested recovery paths | Fail when first needed | Fault injection in simulation and on hardware |

**Conclusion**

Reliable robotic and automation software treats failure as a normal, designed-for condition. Detection comes from status codes, exceptions, timeouts, watchdogs, and plausibility checks. Classification separates transient, persistent, and safety-critical faults. Recovery is composed from a bounded ladder: retry, fallback, reset, replan, safe stop, and escalation. State machines and behavior trees give these policies explicit, inspectable structure, and middleware features such as lifecycle states and action results provide the standard seams for reporting and supervision. Hardware safety functions remain the final protection, and fault-injection testing is what shows whether the recovery logic actually works.

**Related Topics**

- Behavior tree design patterns (reactive sequences, parallel nodes, blackboard design)
- Hierarchical and concurrent state machine design
- Safety-rated control systems and functional safety standards
- Fault detection and isolation (FDI) and model-based diagnosis
- Redundancy architectures (dual-channel, triple modular redundancy)
- Real-time scheduling and deterministic execution
- Fleet management, task allocation, and multi-robot fault tolerance
- Fault injection and chaos-style testing for robotic systems
- Observability: structured logging, tracing, and black-box recording
- Human-in-the-loop recovery and teleoperation handoff
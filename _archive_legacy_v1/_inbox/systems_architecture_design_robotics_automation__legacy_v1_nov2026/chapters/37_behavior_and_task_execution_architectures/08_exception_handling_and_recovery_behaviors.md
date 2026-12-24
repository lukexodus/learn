## Exception Handling and Recovery Behaviors


### Overview

Robots and automated cells operate in uncertain, partially observable environments with imperfect sensors, actuators, networks, and software. **Exception handling** is the set of mechanisms that detect that something has deviated from the intended execution. **Recovery behaviors** are the deliberate actions the system takes in response: retrying, repositioning, replanning, degrading, asking for help, or stopping safely.

In a behavior and task execution architecture, this capability decides whether a single transient fault becomes a mission failure or a logged non-event. Most of the engineering effort in production robotic systems goes into these off-nominal paths, not the nominal one.

**Key Points**

- Detection, classification, response, and verification are separate concerns. Keep them in separate components or layers so they can be tested and evolved independently.
- Recovery should be a **ladder**, from cheapest and most local (retry) to most expensive and global (replan, human assistance, safe stop). Escalate only when a rung's budget is exhausted.
- Every recovery action needs a bounded budget (attempts, time, or both). Unbounded retries turn faults into livelocks.
- Recovery must never override an independent safety function. Application-level recovery is not a safety function.
- Recovery paths are exercised rarely, so they rot unless they are tested deliberately and logged observably.

### Terminology

The standard dependability chain, from the fault-tolerance literature, is:

- **Fault**: the adjudged or hypothesized cause of an error, such as a loose connector, a software defect, or an unexpected obstacle.
- **Error**: the part of the system state that deviates from the correct state, such as a wrong encoder reading or a stale pose.
- **Failure**: the delivered service deviates from the specification, such as the robot not reaching the goal.

Related terms used in this article:

- **Exception**: a runtime event that interrupts normal control flow. It is either a language-level construct (such as `throw`) or an architectural signal (such as a `FAILURE` status or an `ABORTED` goal).
- **Fault tolerance**: continuing to deliver service, possibly degraded, in the presence of faults.
- **Graceful degradation**: reducing capability (speed, accuracy, features) instead of failing outright.
- **Safe state**: a system configuration in which no unacceptable risk exists, such as de-energized actuators or a held position.
- **Recovery**: actions that return the system from an erroneous state to a correct or acceptable state.

### Failure Taxonomy for Robotic and Automation Systems

| Domain | Typical faults | Typical detection | Typical first response |
| --- | --- | --- | --- |
| Perception | Occlusion, dropout, drift, calibration error, false positives | Residual or innovation tests, confidence thresholds, sensor cross-checks | Re-acquire from another viewpoint, switch sensor, hold last valid estimate briefly |
| Actuation | Stall, slip, overcurrent, following error, saturation | Current and torque limits, position-error monitors, encoder plausibility | Reduce load or speed, re-home, retry motion |
| Manipulation | Missed grasp, slipped object, collision, jammed part | Gripper width and force, vision verification, force/torque spikes | Open, retreat, re-grasp from a different pose |
| Navigation | Blocked path, localization loss, oscillation, stuck | Progress monitors, costmap state, covariance growth | Clear stale obstacles, back up, rotate in place, replan |
| Planning | No solution, timeout, invalid plan | Planner status, deadline monitors | Relax constraints, alternate planner, replan from the new state |
| Communication | Packet loss, jitter, partition, peer crash | Heartbeats, sequence-number gaps, deadline misses | Reconnect, switch to a local fallback, hold safe |
| Software and compute | Crash, deadlock, memory exhaustion, overrun | Watchdogs, process supervisors, health topics | Restart the component, fail over to a standby |
| Process and task | Wrong part, missing material, precondition violated | Postcondition checks, barcode and vision checks | Reject part, request material, replan the task |
| Human and environment | Intrusion, unexpected contact, power loss | Safety scanners, light curtains, protective-stop inputs | Protective stop, wait for clearance, resume per procedure |

A useful classification for choosing the response is **severity and persistence**:

1. **Transient**: likely to disappear on retry (a sensor glitch, a momentary slip).
2. **Recoverable**: needs a corrective action before retrying (reopen the gripper, clear stale map data).
3. **Persistent**: the local approach will not work, so a higher layer must change strategy (replan, reallocate, assist).
4. **Safety-critical**: go to the safe state immediately and do not attempt autonomous recovery.

### Layered Architecture for Fault Handling

Behavior architectures commonly separate three layers, often called deliberative, executive (or sequencing), and skill (or reactive) layers. The deliberative layer plans tasks, the executive sequences and monitors them, and the skill layer runs controllers and drivers. Faults are handled at the **lowest layer that has enough information and authority to fix them**, and anything it cannot fix is propagated upward as a structured report.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="sans-serif" font-size="13">
<title>Layered Fault Handling and Escalation (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-weight="bold">Layered Fault Handling and Escalation (svg_diagram)</text>
<rect x="30" y="45" width="520" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="290" y="68" text-anchor="middle" font-weight="bold">Deliberative layer: task planner / mission manager</text>
<text x="290" y="90" text-anchor="middle" font-size="12">Replan, reallocate tasks, request human help</text>
<rect x="30" y="140" width="520" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="290" y="163" text-anchor="middle" font-weight="bold">Executive layer: behavior tree / state machine</text>
<text x="290" y="185" text-anchor="middle" font-size="12">Retry, fallback, alternative skill, timeouts, escalation</text>
<rect x="30" y="235" width="520" height="70" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="290" y="258" text-anchor="middle" font-weight="bold">Skill layer: controllers, drivers, local reflexes</text>
<text x="290" y="280" text-anchor="middle" font-size="12">Limits, saturation handling, driver restart, local retry</text>
<rect x="30" y="330" width="520" height="50" rx="8" fill="#eceff1" stroke="#455a64" />
<text x="290" y="360" text-anchor="middle" font-weight="bold">Hardware: sensors, actuators, drives</text>
<line x1="575" y1="305" x2="575" y2="60" stroke="#c62828" stroke-width="2" />
<polygon points="575,48 569,62 581,62" fill="#c62828" />
<text x="585" y="180" font-size="12" fill="#c62828">failure reports</text>
<text x="585" y="196" font-size="12" fill="#c62828">(unrecovered)</text>
<line x1="520" y1="118" x2="520" y2="232" stroke="#1565c0" stroke-width="2" stroke-dasharray="5,4" />
<polygon points="520,236 514,222 526,222" fill="#1565c0" />
<text x="440" y="130" font-size="12" fill="#1565c0">recovery commands</text>
<rect x="640" y="130" width="125" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="702" y="160" text-anchor="middle" font-weight="bold">Monitors</text>
<text x="702" y="180" text-anchor="middle" font-size="12">watchdogs,</text>
<text x="702" y="196" text-anchor="middle" font-size="12">diagnostics,</text>
<text x="702" y="212" text-anchor="middle" font-size="12">progress checks</text>
<rect x="640" y="290" width="125" height="90" rx="8" fill="#ffebee" stroke="#c62828" />
<text x="702" y="320" text-anchor="middle" font-weight="bold">Safety layer</text>
<text x="702" y="340" text-anchor="middle" font-size="12">independent,</text>
<text x="702" y="356" text-anchor="middle" font-size="12">safety-rated</text>
<text x="702" y="372" text-anchor="middle" font-size="12">stop functions</text>
</svg>

Design consequences of this layering:

- **Local first**: a controller that saturates handles it without involving the task planner.
- **Structured propagation**: a layer reports upward a typed fault (code, severity, context), not a bare boolean.
- **Single authority per decision**: one component decides whether to retry or escalate for a given fault, which avoids two layers fighting.
- **Independent safety**: the safety layer is separate from the autonomy stack and acts regardless of what the executive is doing.

### Signaling Faults: Mechanisms and Conventions

| Ecosystem | Signaling mechanism | Notes |
| --- | --- | --- |
| C++ / Python / Java | Language exceptions | Convenient at the executive level. In hard real-time loops, unwinding cost is implementation-dependent and can be hard to bound, so many real-time codebases use `noexcept` and error codes or `expected`-style return types. |
| Rust, modern C++ | `Result<T,E>`, `std::expected` (C++23) | Errors are visible in function signatures. |
| Behavior trees | Node status: `SUCCESS`, `FAILURE`, `RUNNING` | Failure is a normal outcome handled by structure (fallbacks, retries). |
| State machines | Named outcomes and error transitions | Outcomes such as `succeeded`, `retry`, `failed` map to edges. |
| ROS 2 actions | Goal result states: `SUCCEEDED`, `ABORTED`, `CANCELED` | `ABORTED` means the server gave up. `CANCELED` means a client request was honored. |
| ROS 2 managed (lifecycle) nodes | States: `Unconfigured`, `Inactive`, `Active`, `Finalized`, plus error processing | A failing transition invokes an error callback. Returning success sends the node back to `Unconfigured`. A failure result sends it to `Finalized`. |
| PLC / IEC 61131-3 | Function-block outputs such as `Error` and `ErrorID`, with `Done`, `Busy`, `CommandAborted` for motion blocks | The PLCopen motion-control convention. |
| Robot vendor languages | Error handlers with retry or escalate directives | For example, ABB RAPID's `ERROR` section with `RETRY`, `TRYNEXT`, `RAISE`, `RETURN`. |
| Process automation | State models (PackML, ISA-88) | Dedicated aborting, holding, and stopping states (see below). |

**Guideline**: translate low-level exceptions into **domain-level faults** at layer boundaries. A caught `TimeoutError` from a socket becomes a `DriverLost` fault with a code and context. Upper layers should not need to know about the socket.

### Detection

#### Heartbeats, Watchdogs, and Deadlines

A **watchdog** is a timer that must be periodically reset ("kicked") by a healthy component. If it expires, a fault is raised. A **heartbeat** is a periodic message with the same purpose across processes or hosts. **Deadline monitors** check that periodic work completes within its period.

Typical parameters:

- Timeout $T_{wd}$ is set to a few multiples of the expected period $T$ (for example $3T$) so that one late message does not trip it.
- Detection latency is bounded by $T_{wd} + T$.

#### Residual and Plausibility Tests

For a sensor model with prediction $\hat{y}_k$ and measurement $y_k$, the residual is:

$$r_k = y_k - \hat{y}_k$$

A simple monitor flags a fault if $|r_k| > \tau$ for $m$ consecutive samples (debouncing). For a Kalman-style estimator with innovation covariance $S_k$, a chi-square test on the normalized innovation squared is standard:

$$d_k^2 = r_k^{\top} S_k^{-1} r_k > \chi^2_{\alpha,n}$$

Here $n$ is the measurement dimension and $\alpha$ the false-alarm probability. Sustained exceedance indicates an inconsistent sensor or model.

#### Progress Monitors

Many failures are "nothing happened" failures that no exception reports (a stuck robot, a hung planner). Progress monitors compare an expected quantity against elapsed time:

- Distance to goal should decrease by at least $\epsilon$ within a window $W$.
- A gripper should reach a commanded width within $T_{grip}$.
- A queue should drain.

#### Postcondition Verification

Never assume a command succeeded because it returned without error. Verify the postcondition independently:

- After a grasp, check gripper width and, if available, a force or vision signal.
- After a placement, check that the part is where expected.
- After a restart, check that the component publishes valid data.

#### Self-Diagnostics and Health Aggregation

Components publish structured health (status, error code, message, key-value diagnostics). An aggregator reduces them to a system health level that the executive subscribes to. Alarm design should follow established practice, such as the alarm-management principles in ISA-18.2, to avoid alarm floods.

### Response Strategies

The strategies below are listed roughly from least to most disruptive.

1. **Ignore or log**: benign, with no effect on task success.
2. **Retry**: re-execute the same action. Only valid for transient faults and idempotent (or safely repeatable) actions.
3. **Corrective retry**: apply a corrective action, then retry (reopen the gripper, clear stale map cells, re-home an axis).
4. **Alternative action**: use a different method for the same goal (a different grasp pose, a different planner, a secondary sensor).
5. **Replan**: compute a new plan from the current actual state, and possibly with a changed world model.
6. **Rollback or compensation**: undo or neutralize partial effects, then restart from a known checkpoint.
7. **Degrade**: continue with reduced capability (lower speed, wider margins, manual teleoperation).
8. **Escalate to a human or supervisory system**: request assistance with a clear description of the problem and options.
9. **Safe stop**: bring the system to a safe state and wait.

```mermaid
flowchart TD
    A[Skill reports failure or monitor trips] --> B{Classify fault}
    B -->|Safety critical| G[Safe stop and report]
    B -->|Transient| C[Retry with backoff]
    C -->|Success| Z[Resume task]
    C -->|Budget exhausted| D[Corrective action or alternative strategy]
    B -->|Recoverable| D
    D -->|Success| Z
    D -->|Fails| E[Replan or re-task at higher layer]
    B -->|Persistent| E
    E -->|Success| Z
    E -->|Fails| F[Degrade mode or request human assistance]
    F -->|Resolved| Z
    F -->|Timeout| G
```

### Quantitative Design of Retry and Recovery

#### Retry Budget and Expected Cost

If each attempt succeeds independently with probability $p$, the probability that at least one of $k$ attempts succeeds is:

$$P_{succ}(k) = 1 - (1 - p)^k$$

For a target success probability $P^{*}$ the number of attempts needed is:

$$k \ge \frac{\ln(1 - P^{*})}{\ln(1 - p)}$$

For example, with $p = 0.6$ and $P^{*} = 0.99$, about $k = 6$ attempts are needed. The independence assumption is optimistic. Faults caused by a persistent condition (a miscalibrated camera, an object in an impossible pose) are strongly correlated across attempts, so repeating the *same* action gives rapidly diminishing returns. Changing something between attempts (the grasp pose, the viewpoint) raises the effective $p$.

#### Backoff with Jitter

For retries that depend on a shared resource (a network service, a bus, a human), use exponential backoff with jitter to avoid synchronized retry storms:

$$t_n = \min\left(t_{\max},\; t_0 \cdot b^{\,n}\right) + U(0, j)$$

Here $t_0$ is the base delay, $b$ the growth factor (commonly 2), $t_{\max}$ the cap, and $U(0,j)$ a uniform random jitter. In control loops, backoff delays are usually unnecessary or harmful, and a fixed short pause (or none) is typical.

#### Time Budgeting

Total recovery time must fit the process or task time budget:

$$T_{rec} = T_{detect} + T_{decide} + T_{act} < T_{allowed}$$

For safety-relevant situations, $T_{allowed}$ comes from the hazard analysis (process safety time, or the fault-tolerant time interval in automotive terminology). For ordinary tasks, it comes from the cycle time or mission deadline. A recovery that exceeds its budget must itself escalate.

#### Availability

Recovery speed directly affects availability:

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

Automated recovery reduces mean time to repair (MTTR) from "operator walks over" to "seconds," often improving availability more than reducing the fault rate does.

### Execution Models and Their Recovery Idioms

#### Finite and Hierarchical State Machines

A state machine represents task phases as states, and outcomes as transitions. Recovery is explicit: error outcomes lead to recovery states, which lead back to the nominal path or to a terminal failure state.

- **Strengths**: clear semantics, easy visualization, natural for sequential procedures.
- **Weaknesses**: transition explosion when many states share the same error handling. Hierarchical state machines mitigate this by attaching error transitions to a parent state, so all children inherit them.
- Common implementations: SMACH, YASMIN, FlexBE, and state-chart libraries.

#### Behavior Trees

A **behavior tree (BT)** is a tree of nodes that is "ticked" periodically from the root. Each node returns `SUCCESS`, `FAILURE`, or `RUNNING`. Control nodes define composition:

- **Sequence**: ticks children in order, and fails at the first failure.
- **Fallback (Selector)**: ticks children in order, and succeeds at the first success.
- **Reactive variants**: re-evaluate earlier children each tick, which permits preemption.
- **Decorators**: modify a child's behavior. Commonly used for recovery are `RetryUntilSuccessful`, `Timeout`, `ForceSuccess`, `Inverter`, and `Repeat`.

Recovery in a BT is **structural**: a `Fallback` whose first child is the nominal action and whose later children are recovery actions expresses "try this, else that." Retry and timeout are decorators, so the nominal logic stays uncluttered.

#### Plan Repair and Replanning

In deliberative architectures (task planners, hierarchical task networks, PDDL-based executives), a failed action invalidates the plan's assumptions. The usual responses are:

- **Replan from the current state**: sound and general, but potentially slow.
- **Plan repair**: patch the existing plan locally.
- **Contingency planning**: precompute branches for anticipated failures.

The executive must update the world model with what actually happened before replanning, or the planner will reproduce the same failing plan.

#### Industrial State Models: PackML

In process and packaging automation, the PackML state model (ISA-TR88.00.02, derived from the ISA-88 batch concepts) defines standard states. Aborting, holding, and stopping are first-class. The diagram below is simplified:

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting: Reset
    Resetting --> Idle
    Idle --> Starting: Start
    Starting --> Execute
    Execute --> Completing: State complete
    Completing --> Complete
    Complete --> Resetting: Reset
    Execute --> Holding: Hold
    Holding --> Held
    Held --> Unholding: Unhold
    Unholding --> Execute
    Execute --> Suspending: Suspend
    Suspending --> Suspended
    Suspended --> Unsuspending: Unsuspend
    Unsuspending --> Execute
    Execute --> Stopping: Stop
    Stopping --> Stopped
    Execute --> Aborting: Abort
    Aborting --> Aborted
    Aborted --> Clearing: Clear
    Clearing --> Stopped
```

- **Hold/Held** supports recoverable interruptions that preserve the process state (a downstream jam).
- **Suspend/Suspended** reflects an external condition (a starved or blocked line) rather than a machine fault.
- **Abort/Aborted/Clearing** handles serious faults, and the *Abort* command can be issued from most states. Clearing requires deliberate action, so the machine does not restart on its own after a serious fault.

#### Robot Controller Error Handlers

Vendor robot languages provide routine-level handlers. A sketch in the style of ABB RAPID (syntax abbreviated, so check the controller's reference for exact semantics):



```
PROC PickPart()
    VAR num nRetries := 0;
    MoveL pApproach, v500, z10, tool0;
    MoveL pPick, v100, fine, tool0;
    SetDO doGripClose, 1;
    WaitDI diGripOK, 1 \MaxTime:=2;    ! raises ERR_WAIT_MAXTIME on timeout
    MoveL pLift, v300, z10, tool0;
  ERROR
    IF ERRNO = ERR_WAIT_MAXTIME THEN
        nRetries := nRetries + 1;
        IF nRetries <= 3 THEN
            SetDO doGripClose, 0;      ! re-actuate gripper
            WaitTime 0.3;
            SetDO doGripClose, 1;
            RETRY;                     ! re-executes the faulting instruction
        ELSE
            RAISE;                     ! escalate to the calling routine
        ENDIF
    ENDIF
ENDPROC
```

This shows the generic pattern: a bounded corrective retry that escalates by re-raising when the budget is exhausted.

### Example: Behavior Tree with Recovery Fallbacks

**Example**

A BehaviorTree.CPP-style (v4 XML) pick task. The robot detects the object, plans and executes a grasp, and verifies the grasp. Failures at each step are handled by retries, an alternative grasp strategy, and finally escalation. Node names such as `DetectObject` are application-defined custom nodes.

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="PickWithRecovery">
    <Fallback name="PickOrEscalate">

      <!-- Nominal path with bounded retries and per-step timeouts -->
      <RetryUntilSuccessful num_attempts="3">
        <Sequence name="NominalPick">
          <Timeout msec="3000">
            <Action ID="DetectObject" object="{object_pose}"/>
          </Timeout>
          <Timeout msec="5000">
            <Action ID="PlanGrasp" object="{object_pose}" grasp="{grasp}"/>
          </Timeout>
          <Timeout msec="10000">
            <Action ID="ExecuteGrasp" grasp="{grasp}"/>
          </Timeout>
          <Action ID="VerifyGrasp"/>
        </Sequence>
      </RetryUntilSuccessful>

      <!-- Alternative strategy: reposition, re-perceive, use an alternate grasp planner -->
      <Sequence name="AlternativePick">
        <Action ID="OpenGripperAndRetreat"/>
        <Action ID="RepositionForNewView"/>
        <Action ID="DetectObject" object="{object_pose}"/>
        <Action ID="PlanGraspAlternate" object="{object_pose}" grasp="{grasp}"/>
        <Action ID="ExecuteGrasp" grasp="{grasp}"/>
        <Action ID="VerifyGrasp"/>
      </Sequence>

      <!-- Escalation: ask for help, then fail the task if unresolved -->
      <Sequence name="Escalate">
        <Action ID="MoveToSafePose"/>
        <Timeout msec="120000">
          <Action ID="RequestHumanAssistance" reason="pick_failed"/>
        </Timeout>
      </Sequence>

    </Fallback>
  </BehaviorTree>
</root>
```

Semantics of this tree (behavior can vary with the library version and node implementations):

1. The nominal sequence runs. A failure of any child fails the sequence, which `RetryUntilSuccessful` retries up to three times.
2. If the retries are exhausted, the outer `Fallback` moves to the alternative strategy.
3. If that also fails, the escalation branch brings the robot to a safe pose and waits for a human, up to a timeout.
4. The tree returns `FAILURE` only if every branch fails, so the parent task can decide what to do next.

**Design notes**

- `OpenGripperAndRetreat` should be idempotent and safe regardless of where the previous attempt stopped. Retries often begin from an unknown partial state.
- Each retry should restore a known precondition (clear or reset the relevant blackboard entries) so stale data does not poison the next attempt.
- The two `Timeout` decorators bound the time of each phase. Without them, a hung planner blocks the entire fallback chain.

### Example: Navigation Recovery Tree

Navigation stacks commonly use a recovery tree around the navigation sequence. A representative structure (modeled on the default tree of the Nav2 navigation stack, with names and attributes that vary by distribution and version):

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="NavigateWithRecovery">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
        </RateController>
        <FollowPath path="{path}" controller_id="FollowPath"/>
      </PipelineSequence>
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Sequence name="ClearingActions">
            <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
          </Sequence>
          <Spin spin_dist="1.57"/>
          <Wait wait_duration="5"/>
          <BackUp backup_dist="0.30" backup_speed="0.05"/>
        </RoundRobin>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

How it works:

- `RecoveryNode` ticks its first child (the navigation pipeline). If it fails, the node ticks its second child (the recovery), then retries the first child, up to `number_of_retries` times. If the recovery itself fails, the node fails.
- `RoundRobin` cycles through recovery actions across successive failures (clear the costmaps, spin, wait, back up). Each recovery targets a different fault hypothesis: stale obstacle data, a blind spot, a transient dynamic obstacle, or a wedged position.
- `ReactiveFallback` with `GoalUpdated` makes recovery preemptible: if the operator issues a new goal, the recovery is abandoned immediately.

### Example: Executive with a Typed Fault Hierarchy

**Example**

A framework-neutral Python executive (non-real-time code) that classifies faults by severity, applies corrective actions, enforces attempt and time budgets, and escalates.

```python
import logging
import random
import time
from dataclasses import dataclass
from enum import Enum, auto

log = logging.getLogger("executive")


class Severity(Enum):
    TRANSIENT = auto()     # retry the same action
    RECOVERABLE = auto()   # corrective action, then retry
    PERSISTENT = auto()    # needs a higher layer
    SAFETY = auto()        # safe state immediately, never retry


class RobotFault(Exception):
    severity = Severity.RECOVERABLE

    def __init__(self, code, msg="", context=None):
        super().__init__(f"{code}: {msg}")
        self.code = code
        self.context = context or {}


class GraspSlip(RobotFault):
    severity = Severity.TRANSIENT


class NoGraspPose(RobotFault):
    severity = Severity.RECOVERABLE


class DriverLost(RobotFault):
    severity = Severity.PERSISTENT


class ProtectiveStop(RobotFault):
    severity = Severity.SAFETY


@dataclass
class RetryPolicy:
    max_attempts: int = 3
    base_delay: float = 0.2
    factor: float = 2.0
    max_delay: float = 2.0
    jitter: float = 0.1
    deadline: float = 15.0          # total wall-clock budget in seconds

    def delay(self, n: int) -> float:
        return min(self.max_delay, self.base_delay * self.factor ** n) \
               + random.uniform(0.0, self.jitter)


def run_with_recovery(action, recoveries, policy, safe_stop, escalate):
    """Run `action`, applying typed recovery. Returns the action result or the
    escalation result. `recoveries` maps fault classes to idempotent corrective
    callables. `safe_stop` and `escalate` are supplied by the caller."""
    start = time.monotonic()
    for attempt in range(policy.max_attempts):
        try:
            return action()
        except RobotFault as fault:
            log.warning("attempt=%d code=%s severity=%s ctx=%s",
                        attempt, fault.code, fault.severity.name, fault.context)

            if fault.severity is Severity.SAFETY:
                safe_stop(fault)            # never retry a safety fault
                raise

            if fault.severity is Severity.PERSISTENT:
                break                       # local retries will not help

            delay = policy.delay(attempt)
            if time.monotonic() - start + delay > policy.deadline:
                log.error("recovery deadline exceeded")
                break

            corrective = recoveries.get(type(fault))
            if corrective is not None:
                try:
                    corrective(fault)       # must be idempotent and bounded
                except RobotFault as nested:
                    log.error("corrective action failed: %s", nested.code)
                    break
            time.sleep(delay)

    return escalate()


# Usage (illustrative stubs):
# result = run_with_recovery(
#     action=lambda: pick(object_id),
#     recoveries={GraspSlip: open_gripper, NoGraspPose: reperceive},
#     policy=RetryPolicy(max_attempts=3, deadline=12.0),
#     safe_stop=hold_position_and_disable,
#     escalate=request_human_assistance,
# )
```

**Output**

With `GraspSlip` raised twice and then success, the log shows two warnings (`attempt=0` and `attempt=1`, severity `TRANSIENT`), and the third attempt returns the result. With a `ProtectiveStop`, `safe_stop` is called once and the exception propagates, with no retry. With `DriverLost`, the loop exits immediately and `escalate()` runs.

Design points illustrated by this code:

- The fault hierarchy encodes *policy* (severity), so handlers stay generic.
- A safety-class fault short-circuits all recovery logic.
- Corrective actions are themselves guarded, because a recovery can fail too.
- Both an attempt budget and a wall-clock deadline bound the loop.
- Every fault produces a structured log record.

### Recovery from Software and Process Faults

#### Supervision and Restart

A **supervisor** monitors components and restarts them on failure, borrowing from supervision-tree designs in fault-tolerant systems. Considerations:

- **Restart intensity limit**: if a component restarts more than $N$ times in a window, stop restarting and escalate. Otherwise a crash loop consumes resources and hides the fault.
- **State restoration**: restart must re-establish required state (configuration, calibration, last commanded mode). Use checkpoints or have the supervisor re-run initialization.
- **Dependency order**: restart dependents after their dependencies are healthy.
- **Managed lifecycle**: components with explicit lifecycle states can be deactivated, cleaned up, and reactivated without killing the process.

#### Redundancy and Failover

- **Cold standby**: a spare is started on failure (slow recovery, low cost).
- **Warm or hot standby**: a spare runs continuously and takes over quickly. Requires state synchronization and a reliable failure detector.
- **Voting (for example 2-of-3)**: used for critical sensors. Disagreement is itself a fault signal.

Failure detectors on asynchronous networks cannot be perfect, so false suspicion must be tolerated. Fencing (making sure the old primary stops acting) prevents split-brain situations where two controllers drive the same actuator.

#### Compensation and Checkpointing

For multi-step tasks with side effects, record **checkpoints** of task progress. If a later step fails irrecoverably, either:

- **Roll forward** from the last checkpoint using the current state, or
- **Compensate**: execute an inverse or neutralizing action for completed steps (return the part to the feeder, retract the tool). This is the same idea as the saga pattern in distributed transactions.

Not every action has an inverse (dispensed adhesive, cut material), so design the process to place irreversible steps late and guard them with strong preconditions.

### Safety Boundaries

Autonomous recovery operates **inside** a safety envelope that it cannot widen.

- **Stop categories** (IEC 60204-1): category 0 is an uncontrolled stop by immediate removal of power, category 1 is a controlled stop with power available to achieve the stop and then removed, and category 2 is a controlled stop with power left available.
- **Drive safety functions** (IEC 61800-5-2) include Safe Torque Off (STO), Safe Stop 1 and 2 (SS1, SS2), Safe Operating Stop (SOS), and Safely-Limited Speed (SLS).
- Safety functions are normally implemented in certified, independent hardware or safety controllers, with performance levels or safety integrity levels determined under standards such as ISO 13849-1 and IEC 62061. Industrial robot requirements are in ISO 10218.
- Application-level recovery logic is **not** a safety function unless it is developed and validated as one. A recovery behavior must never bypass, mute, or delay a protective stop, and restarts after a protective stop should follow a defined, often operator-confirmed, resumption procedure.
- Recovery motions (backing up, spinning, re-grasping) must be validated against the same collision and speed constraints as nominal motions, and often against *tighter* ones, since the system is in an off-nominal state.

This is design guidance, not compliance advice. Applicable standards and required risk assessment depend on the machine, jurisdiction, and application.

### Observability and Operator Interaction

- **Structured fault records**: timestamp, component, fault code, severity, context (pose, task step, parameters), recovery action taken, and outcome. Stable fault codes enable statistics and trend analysis.
- **Black-box recording**: a ring buffer of recent sensor, command, and state data that is persisted when a fault occurs, so the lead-up can be reconstructed.
- **Recovery metrics**: recovery rate per fault code, mean time to recover, escalation rate, and retries per task. A rising retry rate is an early warning of wear or drift even while tasks still succeed.
- **Operator interfaces**: when escalating, present what failed, what was already tried, the current state, and the available options (retry, skip, abort, take over manually). Provide a defined **resume** path that re-validates preconditions before continuing.

### Testing Recovery Behaviors

Recovery code is exercised rarely in production, so it must be exercised deliberately in test.

- **Fault injection**: deliberately introduce faults (dropped messages, frozen sensors, failed actions, delayed responses) to verify detection and recovery. This applies at unit, simulation, and hardware-in-the-loop levels.
- **Scenario catalog**: derive test cases from a failure-mode analysis (FMEA-style), so each identified failure mode has a test and an expected response.
- **State-machine properties**: verify that from every reachable state a safe state is reachable, that no recovery loop is unbounded, and that safety faults always preempt other handling.
- **Timing tests**: confirm that $T_{rec}$ meets its budget under load, and that detection thresholds do not produce false alarms during normal transients.
- **Soak and chaos-style runs**: long-duration tests with random faults reveal resource leaks and recovery livelocks.

### Multi-Robot and Distributed Considerations

- **Task reallocation**: when a robot fails, its tasks return to a pool for reassignment (for example through auction or contract-net-style protocols).
- **Failure detection**: peers detect failure by missing heartbeats, and the timeout trades detection speed against false positives.
- **Coordination hazards**: recovery by one robot (backing up, spinning) can affect others in shared space, so recovery motions need reservation or yielding rules.
- **Consistency**: after a partition, robots may hold divergent views of task ownership. Use leases or epochs so that stale owners relinquish tasks.

### Anti-Patterns

| Anti-pattern | Why it hurts | Better approach |
| --- | --- | --- |
| Swallowing exceptions (empty `catch`) | Hides faults and leaves state corrupted | Log, translate to a typed fault, and decide explicitly |
| Infinite retry | Livelock, resource exhaustion, hidden failures | Bounded attempts and deadline, then escalate |
| Retrying non-idempotent actions blindly | Duplicates side effects | Check postconditions, use idempotent commands, or compensate |
| Global catch-all that masks safety faults | Defeats safety behavior | Classify severity first, and let safety faults bypass generic handlers |
| Recovery without verification | Assumes success | Verify the postcondition after every recovery |
| Same action repeated unchanged | Correlated failures never clear | Change something (pose, viewpoint, parameters) between attempts |
| Recovery tightly coupled to nominal code | Hard to test, and clutters logic | Separate recovery structure (fallbacks, decorators, handlers) |
| Cascading restarts | One failure triggers many | Restart intensity limits and dependency-aware supervision |
| Silent degradation | Operators unaware of reduced capability | Surface degraded modes in status and logs |

### Design Checklist

1. Enumerate failure modes per skill and component, and classify each by severity and persistence.
2. Define typed faults with stable codes, and translate low-level errors at layer boundaries.
3. Specify detection for each mode (heartbeat, residual, progress, postcondition) with thresholds and debounce.
4. Assign each fault a handler at the lowest capable layer, and define the escalation path.
5. Bound every retry and recovery by attempts and time. Define what happens when the budget is exhausted.
6. Make corrective actions idempotent and safe from any partial state.
7. Keep the safety layer independent, and ensure recovery cannot bypass it.
8. Log structured fault records, and record data around faults.
9. Test every recovery path with injected faults, and review recovery metrics in operation.

**Conclusion**

Exception handling and recovery in robotic systems is an architectural property, not a try/catch afterthought. It combines layered detection (heartbeats, residual tests, progress and postcondition checks), typed fault classification, a ladder of bounded recovery strategies (retry, corrective action, alternative, replan, degrade, escalate, safe stop), and an independent safety layer. Behavior trees and state machines make the recovery structure explicit and testable. Quantitative reasoning about retry budgets, backoff, and time-to-recover keeps the design honest, and fault injection keeps it working. The measure of a good design is that most faults resolve locally and quietly, the rest escalate with clear context, and nothing ever recovers its way past a safety boundary.

**Related Topics**

- Behavior tree design: reactive nodes, blackboards, and tick semantics
- Hierarchical state machines and statecharts for task sequencing
- Task planning, plan monitoring, and plan repair
- Fault detection and isolation: observers, residual generation, and statistical tests
- Safety architectures: safety PLCs, safe stop functions, and risk assessment (ISO 10218, ISO 13849)
- Watchdogs, heartbeats, and runtime verification
- Supervision trees, redundancy, and failover patterns
- ROS 2 actions, lifecycle nodes, and diagnostics
- PackML and ISA-88 state models for automation
- Fault injection and resilience testing for robotic systems
- Human-robot handover of control: teleoperation, shared autonomy, and assisted recovery
- Multi-robot task reallocation and failure-tolerant coordination
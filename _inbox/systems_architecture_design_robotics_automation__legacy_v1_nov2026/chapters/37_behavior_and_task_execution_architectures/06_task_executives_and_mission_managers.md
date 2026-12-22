## Task Executives and Mission Managers


### Prerequisites

A task executive turns a high-level goal into supervised, step-by-step execution on a robot. A mission manager sits above it and owns the larger objective, including which tasks to run, in what order, and what to do when the plan breaks. Before either, we need a few building blocks. We start with a concrete analogy, then extract the principles.

**Analogy: a film production.** The producer decides which scenes will be shot this week and what happens if it rains (the mission manager). The assistant director runs the set: calls "action," checks that the actors and crew are ready, stops the take if something goes wrong, and reports back (the task executive). The actors and camera operators perform the actual work (skills and controllers). The producer does not tell the camera operator how to pan, and the camera operator does not decide which scenes get shot.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Task | A unit of work with a goal, parameters, and an outcome | "Deliver tote 17 to station C" |
| Mission | A collection of tasks with an overall objective, constraints, and a lifetime | "Complete the morning restocking round" |
| Skill | An executable capability with a defined interface and lifecycle | `NavigateTo`, `PickObject` |
| Plan | An ordered or partially ordered set of tasks or skills expected to achieve a goal | `[Navigate(A), Pick(tote), Navigate(C), Place(tote)]` |
| Executive | The component that dispatches plan steps, monitors them, and reacts to outcomes | A process that starts `NavigateTo` and watches for failure |
| World model | The robot's representation of its own state and the environment | `battery = 62%`, `at(robot, A)` |
| Precondition / postcondition | A condition required before a step starts, or expected after it succeeds | Pre: `gripper_empty`. Post: `holding(tote)` |
| Monitoring | Comparing observed execution against expectations | Detecting that navigation is taking twice the expected time |
| Replanning | Producing a new plan when the current one can no longer succeed | Choosing a different route after a blocked corridor |
| Layered architecture | A design with separate layers operating at different time scales | Deliberation (seconds to minutes), execution (tens of milliseconds to seconds), control (milliseconds) |

**Key Points**

- A mission manager answers "what should we be accomplishing, and is it still feasible?" A task executive answers "what step is running, did it work, and what do we do now?"
- Neither component performs motion control. They start, supervise, and cancel skills that do.
- Both rely on explicit contracts: parameters, preconditions, postconditions, and failure outcomes.

### Roles and Responsibilities

The terms *task executive*, *mission manager*, *mission executive*, *supervisor*, and *task manager* are used inconsistently across projects and papers. [Unverified] Some systems use one component for both roles, and some split them into more than two layers. The separation below is a common conceptual decomposition, not a universal standard.

| Concern | Mission manager | Task executive |
| --- | --- | --- |
| Scope | Whole mission, possibly multiple robots or phases | One task or plan at a time |
| Time scale | Minutes to hours | Seconds to minutes |
| Primary question | Which tasks, in what priority, under which constraints? | Is the current step running correctly? |
| Inputs | Operator requests, schedules, fleet state, resource levels | A task or plan, world-model updates, skill results |
| Outputs | Task requests, priorities, mission status | Skill start and cancel commands, task result |
| Failure response | Reprioritize, reassign, abort mission, request help | Retry, apply a recovery, escalate to the mission manager |
| Typical state | Task queue, mission progress, constraints | Active step, retry counters, timers |
| Interfaces to humans | Mission definition, progress reporting, approvals | Rarely direct, mostly through the mission manager |

#### Responsibilities of a Task Executive

1. **Dispatch.** Start the right skill with bound parameters at the right time.
2. **Precondition checking.** Verify that required conditions hold before starting a step.
3. **Monitoring.** Track progress, timeouts, invariants, and resource health while a step runs.
4. **Postcondition verification.** Check sensing against the expected effect rather than trusting reported success.
5. **Failure handling.** Apply retries, local recoveries, or alternative methods, and escalate when local handling is exhausted.
6. **Synchronization.** Coordinate steps that run in parallel and handle their joins.
7. **Resource handling.** Acquire exclusive resources before a step and release them on every exit path.
8. **Cancellation and preemption.** Stop running steps safely when a higher-priority task or a fault arrives.
9. **Reporting.** Publish status, progress, and failure reasons with timestamps.

#### Responsibilities of a Mission Manager

1. **Mission definition and validation.** Accept missions in a structured form and check feasibility against capabilities and constraints.
2. **Task generation and sequencing.** Decompose the mission into tasks, directly or through a planner.
3. **Prioritization and scheduling.** Order tasks by priority, deadlines, and resource availability.
4. **Task allocation.** In multi-robot systems, assign tasks to robots by capability and cost.
5. **Constraint management.** Enforce mission-level limits such as time budgets, energy budgets, and keep-out zones.
6. **Contingency management.** Decide what to do when tasks fail repeatedly or become infeasible.
7. **Operator interaction.** Present status and request approvals or decisions.
8. **Mission-level state.** Track completed, active, pending, and failed tasks, and persist that state across restarts.

### Architectural Placement

```mermaid
flowchart TD
    subgraph Human["Operator interface"]
        OP["Mission definition, approvals, monitoring"]
    end
    subgraph Mission["Mission layer"]
        MM["Mission manager: queue, priorities, constraints, contingencies"]
        PL["Planner or scheduler (optional)"]
    end
    subgraph Exec["Executive layer"]
        TE["Task executive: dispatch, monitor, recover"]
        RM["Resource manager"]
    end
    subgraph Skills["Skill layer"]
        S1["Navigate"]
        S2["Pick"]
        S3["Dock"]
    end
    subgraph Ctrl["Control and safety layer"]
        C["Controllers, drivers, safety monitor"]
    end
    WM["World model / state estimate"]
    OP --> MM
    MM <--> PL
    MM -->|"task requests"| TE
    TE -->|"status, failures"| MM
    TE --> RM
    TE -->|"start / cancel"| S1
    TE -->|"start / cancel"| S2
    TE -->|"start / cancel"| S3
    S1 --> C
    S2 --> C
    S3 --> C
    WM --> MM
    WM --> TE
    C -->|"faults, estop"| TE
```

This is a variant of the classic three-layer pattern (deliberation, sequencing or executive, and reactive control) that appears throughout the robotics literature. Layer boundaries differ between systems.

**Key Points**

- Information flows down as *requests* (do this task) and up as *status and failures* (this happened). Each layer reacts to failures it can handle and escalates the rest.
- The control and safety layer must keep working if the executive stalls. The executive supervises motion but does not replace low-level protection.
- The world model is a shared dependency. Executives read it for precondition and postcondition checks, and the mission manager reads it for feasibility and scheduling.

### Task Representation

An executive needs tasks in a form it can run and check. A common structure:

| Field | Purpose | Example |
| --- | --- | --- |
| `task_id` | Unique identifier for tracking | `deliver_0042` |
| `type` | Which task template or skill composition to run | `deliver_tote` |
| `parameters` | Bound inputs with types and units | `tote_id: "17"`, `target: "C"` |
| `priority` | Ordering relative to other tasks | `5` |
| `deadline` | Time constraint, if any | `+600 s` |
| `preconditions` | Must hold before start | `battery > 30` |
| `success_condition` | Defines success | `at(tote_17, C)` |
| `failure_policy` | What to do on failure | `retry: 2, then escalate` |
| `resources` | Required assets | `arm`, `base` |
| `preemptible` | Whether it may be interrupted | `true` |
| `compensation` | Cleanup if aborted midway | `return_to_safe_pose` |

**Example: task definition (illustrative YAML, not a standard schema).**

```yaml
task:
  id: deliver_0042
  type: deliver_tote
  priority: 5
  deadline_s: 600
  parameters:
    tote_id: "17"
    pickup: station_A
    dropoff: station_C
  preconditions:
    - battery_pct > 30
    - not estop_active
  steps:
    - {skill: navigate_to, args: {goal: "{pickup}"}, timeout_s: 120}
    - {skill: pick_object, args: {object: "{tote_id}"}, timeout_s: 30, retries: 2}
    - {skill: navigate_to, args: {goal: "{dropoff}"}, timeout_s: 120}
    - {skill: place_object, args: {object: "{tote_id}", at: "{dropoff}"}, timeout_s: 30}
  success_condition: "at(tote_{tote_id}, {dropoff})"
  on_failure:
    - {when: pick_object.failed, do: report_and_request_help}
  compensation:
    - {skill: return_to_safe_pose}
```

Keeping tasks declarative lets the same executive run many task types, and lets static checks (are all referenced skills known, are all parameters bound) run before execution.

### Task Network Models

Executives run plans with different structures. The structure determines what concurrency and synchronization the executive must support.

| Model | Description | Typical use |
| --- | --- | --- |
| Linear sequence | Steps in fixed order | Simple procedures |
| Conditional plan | Branches on observations at run time | Plans with sensing outcomes |
| Task tree / hierarchy | Compound tasks decompose into subtasks | Hierarchical task networks |
| Directed acyclic graph (DAG) | Steps with dependencies, some in parallel | Multi-resource tasks |
| Temporal network | Steps with duration and timing constraints | Missions with deadlines |
| State machine or behavior tree | Reactive control structures over skills | Reactive supervision |

**Dependency graph execution.** For a task graph $G = (V, E)$ where an edge $(u, v)$ means $u$ must finish before $v$ starts, a step is *ready* when all its predecessors have succeeded and its resources are free. The executive repeatedly starts ready steps.

**Critical path.** With step durations $d_v$, the minimum possible completion time of a DAG is the longest path through it:

$$T_{min} = \max_{p \in \text{paths}} \sum_{v \in p} d_v$$

Steps off the critical path have slack, which gives the executive room to delay or retry them without delaying the whole task. Durations are estimates, so measure them from logs and treat them as ranges.

**Example: a small DAG executor (Python).**

```python
from dataclasses import dataclass, field
from enum import Enum
from typing import Callable, Dict, List, Set

class Status(Enum):
    PENDING = 0
    RUNNING = 1
    SUCCEEDED = 2
    FAILED = 3

@dataclass
class Step:
    name: str
    deps: List[str] = field(default_factory=list)
    resources: Set[str] = field(default_factory=set)
    ticks_needed: int = 1                 # stand-in for real execution time
    status: Status = Status.PENDING
    _elapsed: int = 0

def run_dag(steps: Dict[str, Step], fail: Set[str] = frozenset(), max_ticks=50):
    held: Set[str] = set()
    for t in range(max_ticks):
        # 1) advance running steps
        for s in steps.values():
            if s.status == Status.RUNNING:
                s._elapsed += 1
                if s.name in fail:
                    s.status = Status.FAILED
                    held -= s.resources
                elif s._elapsed >= s.ticks_needed:
                    s.status = Status.SUCCEEDED
                    held -= s.resources
        # 2) start ready steps whose resources are free
        for s in steps.values():
            if s.status == Status.PENDING:
                deps_ok = all(steps[d].status == Status.SUCCEEDED for d in s.deps)
                if deps_ok and not (s.resources & held):
                    s.status = Status.RUNNING
                    held |= s.resources
                    print(f"t={t}: start {s.name}")
        if all(s.status in (Status.SUCCEEDED, Status.FAILED) for s in steps.values()):
            break
        # steps blocked by a failed dependency can never start: stop early
        if not any(s.status == Status.RUNNING for s in steps.values()):
            blocked = [s.name for s in steps.values() if s.status == Status.PENDING]
            if blocked:
                print(f"blocked: {blocked}")
                break
    return {n: s.status.name for n, s in steps.items()}

steps = {
    "navigate_A": Step("navigate_A", resources={"base"}, ticks_needed=3),
    "pick":       Step("pick", deps=["navigate_A"], resources={"arm"}, ticks_needed=2),
    "scan":       Step("scan", deps=["navigate_A"], resources={"camera"}, ticks_needed=2),
    "navigate_C": Step("navigate_C", deps=["pick", "scan"], resources={"base"}, ticks_needed=3),
}
print(run_dag(steps))
```

**Output**

```text
t=0: start navigate_A
t=3: start pick
t=3: start scan
t=5: start navigate_C
{'navigate_A': 'SUCCEEDED', 'pick': 'SUCCEEDED', 'scan': 'SUCCEEDED', 'navigate_C': 'SUCCEEDED'}
```

`pick` and `scan` run in parallel because they need different resources and depend only on `navigate_A`. `navigate_C` waits for both. The sketch omits timeouts, retries, and cancellation, which a real executive needs.

### The Execution Cycle

A task executive runs a monitoring loop that repeats at a fixed rate.

```mermaid
flowchart TD
    A["Receive task"] --> B["Validate: parameters, skills known, preconditions"]
    B -->|"invalid"| X["Reject with reason"]
    B -->|"valid"| C["Select ready steps"]
    C --> D["Acquire resources"]
    D -->|"unavailable"| W["Wait or fail by policy"]
    D -->|"granted"| E["Start skills"]
    E --> F["Monitor: progress, timeouts, invariants, world model"]
    F -->|"running"| F
    F -->|"step done"| G["Verify postconditions"]
    F -->|"fault or timeout"| H["Failure handling"]
    G -->|"ok"| I{"More steps?"}
    G -->|"violated"| H
    I -->|"yes"| C
    I -->|"no"| J["Release resources, report success"]
    H --> K{"Recovery available?"}
    K -->|"retry or alternative"| C
    K -->|"no"| L["Cancel running steps, compensate, release, escalate"]
```

**Key Points**

- Validation happens before any motion starts. Rejecting an infeasible task early is cheaper and safer than failing mid-run.
- Postcondition verification is a separate step from "the skill returned success." The skill reports a claim, and the executive checks it.
- Failure handling always ends either in a new attempt or in a clean abort with compensation, resource release, and escalation. There is no path that silently stalls.

### Execution State Machine of a Task

Each task instance follows a uniform lifecycle, which lets the mission manager supervise any task generically.

```mermaid
stateDiagram-v2
    [*] --> Queued
    Queued --> Validating : dispatch
    Validating --> Rejected : invalid
    Validating --> Running : valid
    Running --> Succeeded : success_condition_met
    Running --> Failed : unrecoverable
    Running --> Suspended : preempt
    Suspended --> Running : resume
    Suspended --> Aborting : cancel
    Running --> Aborting : cancel
    Aborting --> Aborted : stopped_and_compensated
    Succeeded --> [*]
    Failed --> [*]
    Aborted --> [*]
    Rejected --> [*]
```

[Unverified] Action frameworks and industrial standards define similar but not identical goal states (for example, ROS 2 actions define accepted, executing, canceling, succeeded, canceled, and aborted). Check the specification of the framework you use.

**Suspend and resume are not free.** Resuming a task after preemption is only safe if the world still matches the task's assumptions. A robot that was carrying a tote when it was preempted may need a re-verification step before resuming.

### Failure Handling Strategies

An executive needs an explicit failure policy. Common building blocks, ordered from most local to most global:

| Strategy | Description | When appropriate |
| --- | --- | --- |
| Retry | Repeat the same step | Transient failures such as a failed grasp attempt |
| Retry with modification | Repeat with changed parameters | A different grasp pose or approach angle |
| Local recovery | Run a corrective step, then retry | Clearing a costmap, backing up |
| Alternative method | Use a different skill for the same effect | Suction grasp after a pinch grasp failed |
| Skip and continue | Omit an optional step | Non-essential inspection |
| Replan | Request a new plan from the planner | The current plan can no longer reach the goal |
| Safe stop and escalate | Reach a safe state and request help | Repeated failures, safety violations |
| Abort mission | End the mission | Infeasible or unsafe to continue |

**Retry budget.** If an action succeeds with probability $p$ per attempt and attempts are independent, the probability of at least one success in $n$ attempts is

$$P_{success}(n) = 1 - (1 - p)^n$$

For $p = 0.7$ and $n = 3$, this gives $1 - 0.3^3 = 0.973$. The independence assumption often fails in practice, since a failure caused by a persistent condition (an occluded object, a blocked door) repeats on every attempt. [Inference] Retries help most against transient causes and least against persistent ones, which is why a retry limit should be followed by a different strategy and not by more retries.

**Example: failure policy engine (Python).**

```python
from dataclasses import dataclass
from enum import Enum, auto
from typing import List

class Outcome(Enum):
    SUCCESS = auto()
    FAILURE = auto()
    TIMEOUT = auto()

class Action(Enum):
    RETRY = auto()
    RECOVER = auto()
    ALTERNATIVE = auto()
    ESCALATE = auto()

@dataclass
class Policy:
    max_retries: int = 2
    has_recovery: bool = False
    has_alternative: bool = False

def decide(policy: Policy, outcome: Outcome, attempts: int, recovered: bool) -> Action:
    if outcome == Outcome.SUCCESS:
        raise ValueError("no failure to handle")
    if attempts <= policy.max_retries:
        return Action.RETRY if (recovered or not policy.has_recovery) else Action.RECOVER
    if policy.has_alternative:
        return Action.ALTERNATIVE
    return Action.ESCALATE

p = Policy(max_retries=2, has_recovery=True, has_alternative=False)
history = []
attempts, recovered = 0, False
for _ in range(5):
    attempts += 1
    act = decide(p, Outcome.FAILURE, attempts, recovered)
    history.append((attempts, act.name))
    if act == Action.RECOVER:
        recovered = True
    if act == Action.ESCALATE:
        break
print(history)
```

**Output**

```text
[(1, 'RECOVER'), (2, 'RETRY'), (3, 'ESCALATE')]
```

The executive runs the recovery once, retries, and then escalates because no alternative method exists. Every failure ends in a defined action.

### Implementation Pattern 1: Table-Driven Task Executive

A compact executive that runs a sequence of skill steps with timeouts, retries, postcondition checks, and cancellation. It is a teaching implementation: skills are simulated, and threading, persistence, and real middleware are omitted.

```python
import time
from dataclasses import dataclass, field
from enum import Enum
from typing import Any, Callable, Dict, List, Optional

class SkillStatus(Enum):
    RUNNING = 1
    SUCCEEDED = 2
    FAILED = 3

class Skill:
    """Non-blocking skill interface."""
    def start(self, args: Dict[str, Any]) -> None: ...
    def poll(self) -> SkillStatus: ...
    def cancel(self) -> None: ...       # must be safe at any time

@dataclass
class StepSpec:
    skill: str
    args: Dict[str, Any]
    timeout_s: float = 30.0
    retries: int = 0
    post: Optional[Callable[[Dict[str, Any]], bool]] = None   # postcondition on the world model

@dataclass
class TaskResult:
    ok: bool
    reason: str = ""
    log: List[str] = field(default_factory=list)

class TaskExecutive:
    def __init__(self, skills: Dict[str, Skill], world: Dict[str, Any],
                 period_s: float = 0.1, estop: Callable[[], bool] = lambda: False):
        self.skills, self.world = skills, world
        self.period_s, self.estop = period_s, estop

    def run(self, steps: List[StepSpec]) -> TaskResult:
        res = TaskResult(ok=False)
        for idx, step in enumerate(steps):
            attempts = 0
            while True:
                attempts += 1
                skill = self.skills[step.skill]
                res.log.append(f"step {idx} {step.skill} attempt {attempts}")
                skill.start(step.args)
                t0 = time.monotonic()
                outcome = None
                while outcome is None:
                    if self.estop():
                        skill.cancel()
                        res.reason = "estop"
                        return res
                    status = skill.poll()
                    if status == SkillStatus.SUCCEEDED:
                        outcome = "ok"
                    elif status == SkillStatus.FAILED:
                        outcome = "failed"
                    elif time.monotonic() - t0 > step.timeout_s:
                        skill.cancel()
                        outcome = "timeout"
                    else:
                        time.sleep(self.period_s)
                if outcome == "ok":
                    if step.post is None or step.post(self.world):
                        break                                   # step verified, go to next
                    outcome = "postcondition_violated"
                res.log.append(f"  -> {outcome}")
                if attempts > step.retries:
                    res.reason = f"step {idx} {step.skill}: {outcome}"
                    return res                                  # escalate to caller
        res.ok = True
        return res
```

**Example: running it with a simulated skill.**

```python
class FakeSkill(Skill):
    def __init__(self, ticks, fail_first=False):
        self.ticks, self.fail_first, self.calls, self._n = ticks, fail_first, 0, 0
    def start(self, args):
        self.calls += 1; self._n = 0
    def poll(self):
        self._n += 1
        if self._n < self.ticks:
            return SkillStatus.RUNNING
        if self.fail_first and self.calls == 1:
            return SkillStatus.FAILED
        return SkillStatus.SUCCEEDED
    def cancel(self):
        pass

world = {"holding": "tote17"}
ex = TaskExecutive(
    {"navigate": FakeSkill(2), "pick": FakeSkill(2, fail_first=True)},
    world, period_s=0.01)
result = ex.run([
    StepSpec("navigate", {"goal": "A"}, timeout_s=1.0),
    StepSpec("pick", {"object": "tote17"}, timeout_s=1.0, retries=1,
             post=lambda w: w.get("holding") == "tote17"),
])
print(result.ok)
print("\n".join(result.log))
```

**Output**

```text
True
step 0 navigate attempt 1
step 1 pick attempt 1
  -> failed
step 1 pick attempt 2
```

**Key Points**

- Skills are polled, not awaited, so the loop can service e-stop, timeouts, and cancellation on every cycle.
- The postcondition check is separate from the skill's own status, which catches a skill that reported success without achieving the effect.
- When retries are exhausted, the executive returns a failure with a reason and does not decide mission-level consequences. That is the mission manager's job.
- The e-stop check here is an application-level reaction. A safety-rated emergency stop belongs in dedicated safety hardware.

### Implementation Pattern 2: Mission Manager with a Priority Queue

A minimal mission manager that holds a queue of tasks, runs the highest-priority eligible task, and reacts to task results.

```python
import heapq
import itertools
from dataclasses import dataclass, field
from enum import Enum
from typing import Callable, Dict, List, Optional

class TaskState(Enum):
    QUEUED = "queued"
    RUNNING = "running"
    DONE = "done"
    FAILED = "failed"
    DROPPED = "dropped"

@dataclass(order=True)
class QueuedTask:
    sort_key: tuple
    name: str = field(compare=False)
    run: Callable[[], bool] = field(compare=False)       # returns True on success
    max_attempts: int = field(compare=False, default=1)
    attempts: int = field(compare=False, default=0)
    precondition: Callable[[Dict], bool] = field(compare=False, default=lambda w: True)
    state: TaskState = field(compare=False, default=TaskState.QUEUED)

class MissionManager:
    def __init__(self, world: Dict):
        self.world = world
        self._heap: List[QueuedTask] = []
        self._counter = itertools.count()     # tie-breaker keeps FIFO order within a priority
        self.history: List[str] = []

    def submit(self, name, priority, run, max_attempts=1, precondition=lambda w: True):
        # Lower number = higher priority.
        t = QueuedTask((priority, next(self._counter)), name, run, max_attempts,
                       precondition=precondition)
        heapq.heappush(self._heap, t)

    def step(self) -> bool:
        """Run one scheduling decision. Returns False when the queue is empty."""
        if not self._heap:
            return False
        deferred, chosen = [], None
        while self._heap:
            t = heapq.heappop(self._heap)
            if t.precondition(self.world):
                chosen = t
                break
            deferred.append(t)                 # not eligible yet, keep it queued
        for t in deferred:
            heapq.heappush(self._heap, t)
        if chosen is None:
            self.history.append("no eligible task")
            return False
        chosen.state = TaskState.RUNNING
        chosen.attempts += 1
        ok = chosen.run()
        if ok:
            chosen.state = TaskState.DONE
            self.history.append(f"{chosen.name}: done")
        elif chosen.attempts < chosen.max_attempts:
            chosen.state = TaskState.QUEUED
            heapq.heappush(self._heap, chosen) # same priority, requeued
            self.history.append(f"{chosen.name}: retry queued")
        else:
            chosen.state = TaskState.FAILED
            self.history.append(f"{chosen.name}: failed, escalating")
        return True

world = {"battery": 25}
mm = MissionManager(world)

def charge():
    world["battery"] = 90
    return True

mm.submit("deliver_1", priority=5, run=lambda: True,
          precondition=lambda w: w["battery"] > 30)
mm.submit("charge", priority=1, run=charge)
mm.submit("inspect", priority=9, run=lambda: False, max_attempts=2)

while mm.step():
    pass
print("\n".join(mm.history))
```

**Output**

```text
charge: done
deliver_1: done
inspect: retry queued
inspect: failed, escalating
```

The `charge` task runs first because of its priority. `deliver_1` becomes eligible only after the battery recovers, and `inspect` is retried once and then escalated. The example uses a simple priority rule. Real mission managers add deadlines, preemption of running tasks, and fleet-level allocation.

### Preemption and Priority

When a higher-priority task arrives while another is running, the mission manager must decide whether to preempt.

| Policy | Behavior | Risk |
| --- | --- | --- |
| Non-preemptive | The running task finishes first | High-priority work waits, possibly too long |
| Preemptive with abort | Cancel the running task, discard progress | Wasted work, possible unsafe half-finished state |
| Preemptive with suspend | Pause the running task, resume later | Resume assumptions may no longer hold |
| Preemptive at safe points | Interrupt only at defined checkpoints | Bounded latency, needs checkpoint design |

**Design rules.**

- Mark each task as preemptible or not, and define a *compensation* action for aborts (return the arm to a safe pose, release the held object).
- Define *safe points* inside long tasks, so preemption occurs at a known stable state.
- Treat resuming as a new validation, not as a continuation of stale assumptions.
- Keep a small, fixed set of priority levels with documented meanings. A priority scale that grows organically becomes unmaintainable.

**Priority inversion.** A low-priority task holding an exclusive resource (the arm) can block a high-priority task that needs it. Mitigations include preempting the holder, limiting how long any task may hold a resource, and designing tasks so resources are held for short, bounded intervals.

### Resource Management

The executive coordinates exclusive assets such as arms, grippers, docks, and shared corridors.

1. Each step declares the resources it needs.
2. The executive acquires all exclusive resources before starting the step, or does not start.
3. Resources are released on success, failure, and abort alike.
4. Acquisition follows a fixed order (for example alphabetical by resource name) to prevent circular waits.
5. Consumables (battery, material) are tracked in the world model, and the mission manager checks them against mission budgets.

**Energy budget check (illustrative).** For a mission of tasks $i = 1 \dots n$ with estimated energy use $e_i$, current charge $E$, and a reserve $E_{res}$, a simple feasibility check is

$$\sum_{i=1}^{n} e_i + E_{res} \le E$$

If the check fails, the mission manager inserts a charging task or drops low-priority tasks. The estimates $e_i$ carry uncertainty, so the reserve should reflect measured variation, not a guess.

### Integrating a Planner

Task executives often work with a planner. The division of labor:

| Component | Responsibility |
| --- | --- |
| Planner | Produces a plan from a goal, a world model, and skill descriptions (preconditions and effects) |
| Mission manager | Decides when to request a plan and under which constraints |
| Executive | Runs the plan, monitors it, reports deviations |

**Plan-execute-monitor-replan loop.**

```mermaid
flowchart LR
    G["Goal"] --> P["Plan"]
    P --> E["Execute step"]
    E --> M["Monitor and verify"]
    M -->|"as expected"| N{"Plan complete?"}
    N -->|"no"| E
    N -->|"yes"| D["Goal achieved"]
    M -->|"deviation or failure"| R{"Plan still valid?"}
    R -->|"yes, repair locally"| E
    R -->|"no"| P
```

**Replanning triggers.** Common triggers are a failed step with no local recovery, a violated precondition for an upcoming step, a significant world-model change (a new obstacle, a new task), and a deadline at risk.

**Design cautions.**

- **Replanning cost and latency.** A planner that takes several seconds leaves the robot waiting or running a stale plan. Decide what the executive does *while* replanning (hold position, continue safe steps).
- **Plan stability.** Frequent replanning can make behavior erratic. Prefer local repair first and require a minimum benefit before switching plans.
- **Model fidelity.** A planner is only as good as its symbolic model. Verify postconditions at run time to detect divergence between the model and reality.
- **Bounded planning.** Give the planner a time limit and define a fallback if it times out.

### Executive Frameworks and Languages

Several lines of work provide reusable executives. [Unverified] Maintenance status and ROS 2 support differ for each. Check the current repository and documentation before choosing one.

| Approach | Character |
| --- | --- |
| Plan execution languages (for example PLEXIL, a plan language developed in the aerospace community) | Declarative plans with explicit node states, conditions, and synchronization, designed for verifiable execution |
| Procedural reasoning systems (PRS and descendants such as OpenPRS) | Libraries of procedures selected by context, with goal-directed execution and run-time reconsideration |
| Robot programming languages (for example RAP, TDL, and similar historical systems) | Task description languages with concurrency, monitoring, and recovery constructs |
| State machine libraries (for example SMACH, YASMIN, FlexBE in ROS) | Explicit mode and outcome-based transitions between skills |
| Behavior tree libraries (for example BehaviorTree.CPP, py_trees) | Reactive tree structure over skills |
| Skill-based and BT-based mission frameworks in ROS 2 | Skills as action servers, orchestrated by trees or state machines |
| Workflow engines and general business-process tools | Durable, persistent orchestration, adapted to robotics in some deployments |

**Choosing among them.**

- **State machines** suit modal logic and recovery protocols.
- **Behavior trees** suit large reactive task logic with many fallbacks.
- **Plan languages and PRS-style systems** suit systems that need explicit plan structure, verification, or run-time procedure selection.
- **Workflow engines** suit long-running, persistent missions where survival across restarts matters more than millisecond reaction.

[Inference] A common pragmatic combination is a state machine for system modes, a behavior tree or plan-language executive inside the operating mode, and a planner invoked by the mission manager for goal-directed sequencing. This reflects typical practice and not a benchmarked result.

### ROS 2 Mapping

| Concept | ROS 2 mechanism |
| --- | --- |
| Skill invocation, feedback, result, cancel | Action client and server |
| Mission or task request from operator or fleet manager | An action or service on the mission manager node, or a message on a command topic |
| Mission and task status publication | A status topic with a defined message type, published at a fixed rate and on change |
| World-model facts | Topics, a state service, or a dedicated knowledge-base node |
| Executive lifecycle (configure, activate, deactivate) | Managed (lifecycle) node |
| Fault and e-stop events | Dedicated topic with reliable QoS, plus hardware safety underneath |
| Parameters (timeouts, retry limits, priorities) | Node parameters loaded from YAML |
| Mission persistence | A database or file written on every task state change |

**Example: executive node skeleton calling a navigation action (ROS 2, Python, simplified).**

```python
import rclpy
from rclpy.node import Node
from rclpy.action import ActionClient
from nav2_msgs.action import NavigateToPose
from action_msgs.msg import GoalStatus

class ExecutiveNode(Node):
    def __init__(self):
        super().__init__("task_executive")
        self.declare_parameter("nav_timeout_s", 120.0)
        self.nav = ActionClient(self, NavigateToPose, "navigate_to_pose")
        self.goal_handle = None
        self._deadline = None

    def start_navigation(self, pose):
        goal = NavigateToPose.Goal()
        goal.pose = pose
        self._deadline = self.get_clock().now().nanoseconds + int(
            self.get_parameter("nav_timeout_s").value * 1e9)
        self.nav.send_goal_async(goal).add_done_callback(self._on_goal_response)
        self.create_timer(0.1, self._monitor)          # periodic monitoring

    def _on_goal_response(self, future):
        self.goal_handle = future.result()
        if not self.goal_handle.accepted:
            self.get_logger().error("navigation goal rejected")
            return
        self.goal_handle.get_result_async().add_done_callback(self._on_result)

    def _on_result(self, future):
        status = future.result().status
        if status == GoalStatus.STATUS_SUCCEEDED:
            self.get_logger().info("navigation succeeded")   # verify postconditions here
        else:
            self.get_logger().warning(f"navigation ended with status {status}")
        self.goal_handle = None

    def _monitor(self):
        if self.goal_handle and self.get_clock().now().nanoseconds > self._deadline:
            self.get_logger().warning("navigation timeout, cancelling")
            self.goal_handle.cancel_goal_async()
```

Callbacks should push events to a queue consumed by the executive's decision logic instead of making decisions inside the callback thread, so decisions stay single-threaded and ordered.

### Persistence and Recovery from Restarts

Missions can outlive a process. Power cycles, software crashes, and operator restarts happen during multi-hour missions.

**What to persist.**

- Mission definition and the list of tasks with their states.
- For the active task, the step index and bound parameters.
- Counters that affect policy (retries used, time budget consumed).
- World-model facts that cannot be re-observed (a held object's identity).

**Recovery principles.**

1. **Write state changes before acting on them (write-ahead).** Record "starting step 3" before sending the command, so a crash leaves a trace.
2. **Do not blindly resume.** After a restart, re-observe the world and decide whether to resume, retry the step, or restart the task. The physical state may differ from the stored state.
3. **Make steps idempotent where possible.** "Navigate to A" is naturally safe to repeat. "Dispense 10 ml" is not, so it needs a stored marker or a verification step.
4. **Reach a safe state first.** On restart, the first action is to confirm that the robot is stopped and safe.

**Example: write-ahead task log (Python).**

```python
import json, os, time

class TaskLog:
    def __init__(self, path):
        self.path = path

    def append(self, record: dict):
        record["t"] = time.time()
        with open(self.path, "a", encoding="utf-8") as f:
            f.write(json.dumps(record) + "\n")
            f.flush()
            os.fsync(f.fileno())          # durable before the action starts

    def last_incomplete(self):
        """Return the last 'step_started' record without a matching 'step_done'."""
        pending = None
        if not os.path.exists(self.path):
            return None
        with open(self.path, encoding="utf-8") as f:
            for line in f:
                r = json.loads(line)
                if r["event"] == "step_started":
                    pending = r
                elif r["event"] == "step_done" and pending and r["step"] == pending["step"]:
                    pending = None
        return pending

log = TaskLog("/tmp/mission.log")
log.append({"event": "step_started", "task": "deliver_0042", "step": 2})
# ... crash here ...
print(log.last_incomplete())
```

`fsync` forces the record to storage, at a latency cost per write. Choose the granularity of logging from how expensive it is to repeat or lose a step.

### Human-in-the-Loop Operation

Many deployed systems keep a human involved at the mission level.

| Interaction | Purpose | Design note |
| --- | --- | --- |
| Mission approval | Human reviews the plan before start | Present the plan in terms the operator understands, with constraints visible |
| Confirmation gates | Specific steps wait for approval | Define timeouts and what happens if no response arrives |
| Help requests | Executive escalates when stuck | Include the failure reason, current state, and suggested options |
| Teleoperation takeover | Human directly controls a skill | Needs a clean handover of control authority and a defined resume procedure |
| Mission modification | Operator changes priorities or adds tasks | Validate the change against constraints before accepting it |
| Pause, hold, and abort commands | Operator control | Must be available at all times and processed at high priority |

**Key Points.**

- Define a *control authority* model: who is allowed to command the robot at each moment (autonomy, operator, safety system), and how authority transfers.
- A help request without the failure reason and recent context forces the operator to reconstruct what happened.
- A confirmation gate with no timeout can stall a mission indefinitely. Decide whether the default on timeout is to continue, hold, or abort, and base that on risk.

### Multi-Robot Mission Management

With several robots, the mission manager becomes a coordinator.

**Common responsibilities.**

- **Allocation.** Match tasks to robots by capability, location, battery, and load, for example with an assignment-style optimization or auction methods.
- **Deconfliction.** Prevent robots from competing for shared resources (corridors, chargers, workstations).
- **Monitoring.** Track every robot's status and detect lost robots through heartbeats.
- **Reallocation.** Reassign tasks when a robot fails or becomes unavailable.

**Architectural options.**

| Option | Description | Trade-off |
| --- | --- | --- |
| Centralized | One mission manager allocates for the whole fleet | Simple global optimization, single point of failure, network dependence |
| Decentralized | Robots negotiate among themselves (auction-style) | Resilient, harder to analyze and debug |
| Hierarchical | Fleet manager assigns to per-robot mission managers | Balances global view with local autonomy |

A robot that loses contact with a central manager needs defined behavior: continue the current task, hold, or return to a safe location. That behavior must be decided in advance, as part of the design, and tested.

### Observability

An executive that cannot be inspected cannot be trusted or debugged.

- **State logging.** Every task and step state transition, with timestamps and the reason.
- **Decision logging.** Why a retry, recovery, or escalation was chosen, including the counters involved.
- **World-model snapshots.** Record the facts used by precondition and postcondition checks when they were evaluated.
- **Live status.** Publish current mission, task, and step, with progress and any pending requests.
- **Replay.** Log inputs so a failed mission can be replayed offline against a new version of the executive.
- **Metrics.** Task success rate, mean task duration, retry counts, escalation counts, time spent waiting on resources.

**Example: structured log entry.**

```json
{"t": 1735689600.412, "mission": "restock_07", "task": "deliver_0042",
 "step": 2, "skill": "pick_object", "event": "step_failed",
 "reason": "postcondition_violated", "attempt": 1, "max_attempts": 3,
 "decision": "retry_with_modification", "world": {"holding": null, "gripper_empty": true}}
```

Structured records can be queried, aggregated, and replayed. Free-text logs are difficult to analyze at scale.

### Testing and Verification

**Unit tests.** Test the decision logic (failure policy, scheduling, priority rules) with simulated skills and a fake clock.

```python
def test_postcondition_failure_triggers_retry_then_escalates():
    world = {"holding": None}
    ex = TaskExecutive({"pick": FakeSkill(1)}, world, period_s=0.001)
    res = ex.run([StepSpec("pick", {"object": "x"}, timeout_s=0.5, retries=1,
                           post=lambda w: w.get("holding") == "x")])
    assert res.ok is False
    assert "postcondition_violated" in res.reason
    assert sum("attempt" in line for line in res.log) == 2
```

**Further test layers.**

- **Timeout tests.** Use a skill that never finishes and assert that the executive cancels it and reports a timeout.
- **Cancellation tests.** Cancel in every task state and assert resources are released and compensation runs.
- **Preemption tests.** Submit a high-priority task during a low-priority one and assert the specified policy (suspend, abort, or wait for a safe point).
- **Restart tests.** Kill the executive mid-step and assert that recovery follows the persisted state and re-observes the world.
- **Fault injection in simulation.** Inject skill failures, delayed results, sensor dropouts, and lost communications.
- **Property checks.** Randomize event sequences and assert invariants, for example "no two steps hold the same exclusive resource" and "every task ends in a terminal state."
- **Model checking.** For safety-relevant executives, translate the task state machine and resource rules to a model checker (NuSMV, SPIN, UPPAAL) and verify properties such as absence of deadlock. This takes effort, so apply it where the cost of failure justifies it.
- **Mission-level simulation.** Run complete missions against a simulator with randomized disturbances and collect success-rate statistics.

### Common Pitfalls

- **Executive and mission manager merged without boundaries.** Mission-level policy ends up buried in step-level code and cannot be changed or tested separately.
- **Trusting skill success.** Skipping postcondition verification lets symbolic state diverge from physical state.
- **Blocking calls in the monitoring loop.** A synchronous wait for a skill result freezes timeouts, cancellation, and emergency handling.
- **Unbounded retries.** Retrying a persistent fault hides it and wastes time and energy.
- **No compensation on abort.** A task aborted midway leaves the arm extended or an object held, and the next task fails mysteriously.
- **Resuming on stale assumptions.** Resuming a suspended task without re-validating the world.
- **Resources not released on every exit path.** A leaked exclusive resource blocks the whole system.
- **Priority inversion.** A low-priority task holding a resource needed by a high-priority task.
- **Replanning without a plan-stability policy.** Rapid plan switching causes erratic behavior.
- **Missing escalation path.** A failed task with no one to tell leaves the robot idle or looping.
- **No persistence.** A restart mid-mission loses all progress and the robot cannot tell what is already done.
- **Blind resume after restart.** Using stored state without re-observing the world.
- **Confirmation gates without timeouts.** A mission waiting indefinitely for an operator who is not there.
- **Hidden policy in code.** Retry limits, timeouts, and priorities hard-coded in many places instead of configured and documented.
- **Treating the executive as the safety system.** Application-level supervision can stall, be misconfigured, or crash. Safety-rated functions need dedicated hardware and a functional safety process.

### Design Checklist

| Check | Question |
| --- | --- |
| Separation | Are mission-level decisions (what, when, whether) separate from step-level supervision (is it working)? |
| Task contract | Does each task declare parameters, preconditions, success condition, failure policy, resources, and compensation? |
| Validation | Are tasks validated before any motion starts? |
| Non-blocking | Does the monitoring loop stay responsive to cancel, timeout, and fault events? |
| Verification | Are postconditions checked against sensing and not assumed? |
| Failure policy | Does every failure end in retry, recovery, alternative, or escalation, with bounded retries? |
| Cancellation | Does every task support safe cancellation with compensation and resource release? |
| Preemption | Are priority levels, preemption policy, and safe points defined? |
| Resources | Are exclusive resources acquired in a fixed order and released on every exit path? |
| Persistence | Is state written before acting, and is recovery based on re-observation? |
| Human interaction | Are authority transfer, confirmation timeouts, and help-request contents defined? |
| Multi-robot | Are allocation, deconfliction, and lost-contact behavior specified? |
| Observability | Are state transitions and decisions logged with timestamps and replayable? |
| Configuration | Are timeouts, limits, and priorities configurable and documented with units? |
| Safety | Are safety-rated functions independent of the executive? |
| Testing | Are timeout, cancel, preempt, restart, and fault-injection tests in place? |

**Conclusion**

Task executives and mission managers divide the problem of autonomous operation by time scale and by question. The mission manager owns the objective: which tasks, in what priority, under which constraints, and what to do when a task cannot be completed. The task executive owns the step: dispatching skills, monitoring them, verifying their effects, applying bounded recovery, and escalating when local options run out. Both depend on explicit contracts for tasks and skills, a world model that supports precondition and postcondition checks, a uniform task lifecycle, careful resource handling, and a defined path for every failure. Robust designs keep the monitoring loop non-blocking, verify rather than trust reported success, define preemption and compensation behavior in advance, persist state in a way that supports safe restart, and keep safety-rated protection independent of application-level supervision. Because terminology, frameworks, and component boundaries differ between projects, confirm the semantics of the tools you adopt and write the boundary decisions down.

**Related Topics**

- Skill and capability models, with pre- and postcondition contracts
- Behavior trees and hierarchical state machines as executive structures
- Task planning with PDDL and hierarchical task networks (HTN)
- Plan execution languages and procedural reasoning systems
- Multi-robot task allocation, auctions, and fleet management
- World models, knowledge bases, and state estimation
- ROS 2 actions, lifecycle nodes, and Nav2 orchestration
- Temporal planning, scheduling, and deadline-aware execution
- Runtime monitoring, fault detection, isolation, and recovery (FDIR)
- Human-robot teaming, shared autonomy, and teleoperation handover
- Functional safety and safety-rated supervision
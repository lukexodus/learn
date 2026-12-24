## Plan Execution Monitoring


### Prerequisites

Plan execution monitoring is the practice of continuously checking whether a robot's actual behavior and the actual world still match what a plan assumed, and of deciding what to do when they do not. Before the monitoring machinery, we need a few building blocks. We start with a concrete analogy, then extract the principles.

**Analogy: a road trip with a navigator.** A driver follows a planned route. The navigator watches the map, the clock, and the fuel gauge. The navigator notices when a road is closed (the world differs from the plan), when the car is running slower than expected (execution differs from the plan), and when the fuel will not last to the next station (a future step will fail). The navigator does not drive. They report deviations and suggest a response: keep going, take a detour, or stop and ask. A plan execution monitor plays the navigator's role for a robot.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Plan | An ordered or partially ordered set of steps expected to achieve a goal | `[Navigate(A), Pick(tote), Navigate(C), Place(tote)]` |
| Execution | The act of running plan steps through skills and controllers | An action server driving the base to A |
| World state | The robot's belief about itself and its environment | `at(robot, A)`, `battery = 62%` |
| Expectation | What the plan predicts about state, timing, or resources at a point in execution | "After `Pick`, `holding(tote)` is true" |
| Precondition | A condition required before a step starts | `gripper_empty` |
| Postcondition (effect) | A condition expected after a step succeeds | `holding(tote)` |
| Invariant | A condition that must hold throughout a step | `speed <= 0.25 m/s near humans` |
| Monitor | A component that evaluates expectations against observations | A node checking `holding(tote)` after `Pick` |
| Discrepancy (deviation) | A mismatch between expectation and observation | The gripper reports empty after a "successful" grasp |
| Fault | A cause of a discrepancy, such as a sensor failure or a slipped object | A worn gripper pad |
| Replanning | Producing a new plan when the current one can no longer succeed | Choosing a different route after a blocked corridor |
| Plan repair | Modifying the existing plan locally instead of starting from scratch | Inserting a `ClearObstacle` step before `Navigate` |

**Key Points**

- Monitoring answers three questions: *Is the step progressing as expected? Did it achieve its effect? Will the rest of the plan still work?*
- A discrepancy is only useful if it is detected soon enough to act, and diagnosed well enough to choose the right response.
- A skill's own "success" report is a claim. Monitoring is the independent check on that claim.

### Why Monitoring Is Needed

Plans are built from models, and models are wrong in small ways. Typical sources of divergence between plan and reality:

- **Actuation uncertainty.** A grasp slips, wheels slip, a door opens only partway.
- **Perception uncertainty.** An object pose estimate is off, or a person is missed.
- **Environment dynamics.** People, doors, and other robots change the world during execution.
- **Model errors.** Action durations, energy use, and effects are approximations.
- **Faults.** Sensors drop out, actuators degrade, communications fail.
- **Exogenous events.** A new task arrives, a deadline moves, a zone is closed.

Without monitoring, a robot executes the remaining plan on false assumptions. The cost grows with the time between the divergence and its detection, because later steps compound the error.

### What to Monitor

Monitoring targets fall into distinct categories, and each calls for different techniques.

| Category | Question | Example check |
| --- | --- | --- |
| Preconditions | Can this step start safely? | `reachable(object)` and `gripper_empty` before `Pick` |
| Progress | Is the step advancing? | Distance to goal decreasing over a window |
| Timing | Is the step on schedule? | Elapsed time versus expected duration range |
| Invariants | Is a constraint being respected throughout? | `force <= max_force` on every cycle |
| Postconditions | Did the step achieve its effect? | `holding(tote)` verified by gripper width and weight |
| Resources | Will resources last? | Battery versus the energy needed for remaining steps |
| Plan validity | Is the rest of the plan still feasible? | Remaining steps' preconditions still predicted to hold |
| Environment | Did the world change in a way that matters? | A new obstacle on the planned path |
| Health | Are the robot's components working? | Sensor heartbeat, actuator temperature, communication link |
| Safety | Is the robot within safe operating limits? | Separation distance to people |

### Architecture of an Execution Monitor

```mermaid
flowchart TD
    subgraph Plan["Plan layer"]
        PL["Plan with expectations (pre, post, invariants, timing)"]
    end
    subgraph Exec["Executive"]
        EX["Dispatch and supervision"]
    end
    subgraph Mon["Monitoring layer"]
        PM["Precondition monitor"]
        PRM["Progress and timing monitor"]
        IM["Invariant monitor"]
        PoM["Postcondition verifier"]
        RM["Resource and energy monitor"]
        VM["Plan validity monitor"]
        HM["Health monitor"]
    end
    subgraph Diag["Diagnosis and response"]
        DG["Discrepancy classifier and diagnosis"]
        RS["Response selector: continue, retry, repair, replan, escalate"]
    end
    subgraph Sense["Sensing and world model"]
        WM["World model / state estimate"]
        SN["Sensors and skill feedback"]
    end
    SN --> WM
    WM --> PM
    WM --> PRM
    WM --> IM
    WM --> PoM
    WM --> RM
    WM --> VM
    SN --> HM
    PL --> PM
    PL --> PoM
    PL --> VM
    EX -->|"current step"| PM
    EX -->|"current step"| PRM
    PM --> DG
    PRM --> DG
    IM --> DG
    PoM --> DG
    RM --> DG
    VM --> DG
    HM --> DG
    DG --> RS
    RS -->|"commands"| EX
```

**Key Points**

- Monitors read the *world model*, which is itself an estimate. A monitor is only as reliable as the state estimate it reads, so uncertainty in the estimate must be carried through to the monitor's verdict.
- Several specialized monitors feed one diagnosis and response stage. This keeps detection (is something wrong?) separate from decision (what do we do?).
- The monitoring layer must keep running even if the plan layer is busy, for example while a planner computes a replan.

### Expectations: Annotating Plans for Monitoring

Monitoring requires that the plan carry machine-checkable expectations. Each step is annotated with the facts the monitor needs.

| Annotation | Meaning | Example for `Pick(tote)` |
| --- | --- | --- |
| Preconditions | Must hold at start | `at(robot, A)`, `gripper_empty` |
| Postconditions | Expected at success | `holding(tote)` |
| Invariants | Must hold throughout | `force_n <= 20` |
| Duration range | Expected time bounds | 4 to 10 s (measured range) |
| Progress measure | Quantity that should change monotonically | Gripper aperture decreasing |
| Resource use | Expected consumption | 0.4% battery |
| Sensing method | How the postcondition is verified | Gripper width plus weight sensor |
| Failure modes | Known ways the step can fail | `no_grasp_found`, `slip_detected`, `timeout` |

**Example: step with expectations (illustrative YAML, not a standard schema).**

```yaml
step:
  id: pick_tote
  skill: pick_object
  args: {object: tote_17}
  expectations:
    pre:
      - gripper_empty
      - reachable(tote_17)
    invariants:
      - {expr: "force_n <= 20.0", check_hz: 50}
    progress:
      - {signal: gripper_aperture_mm, trend: decreasing, window_s: 2.0, min_change: 1.0}
    duration_s: {min: 2.0, max: 12.0}
    post:
      - {expr: "holding(tote_17)", verify_with: [gripper_width, load_cell], settle_s: 0.5}
    resources: {battery_pct: 0.4}
  failure_modes: [no_grasp_found, slip_detected, timeout]
```

**Design notes.**

- *Settle time* on postconditions avoids false negatives from sensors that need a moment to stabilize.
- *Verify-with* names the evidence. A postcondition checked by two independent sensors is more trustworthy than one checked by a single sensor.
- Annotations belong in a single descriptor shared by the planner, executive, and monitor, so they cannot drift apart.

### Monitoring Techniques

#### Condition Monitoring (Pre, Post, Invariant)

The simplest and most common form. Each condition is a predicate over the world model.

**Evaluating under uncertainty.** A world-model fact such as `holding(tote)` comes from sensing and is not certain. A binary check hides that. Three-valued verdicts are more honest and more useful:

| Verdict | Meaning | Typical action |
| --- | --- | --- |
| `HOLDS` | Evidence supports the condition | Continue |
| `VIOLATED` | Evidence contradicts the condition | Trigger failure handling |
| `UNKNOWN` | Evidence is missing, stale, or ambiguous | Gather more evidence, wait, or treat as violated by policy |

**Example: three-valued condition evaluation (Python).**

```python
import time
from dataclasses import dataclass
from enum import Enum
from typing import Callable, Dict, Optional, Tuple

class Verdict(Enum):
    HOLDS = "holds"
    VIOLATED = "violated"
    UNKNOWN = "unknown"

@dataclass
class Condition:
    name: str
    evaluate: Callable[[Dict], Optional[bool]]   # True / False / None (cannot tell)
    max_age_s: float = 0.5                        # staleness limit for the inputs
    keys: Tuple[str, ...] = ()                    # world-model keys the check depends on

def check(cond: Condition, world: Dict, now: float) -> Verdict:
    # Missing or stale inputs make the verdict UNKNOWN rather than a guess.
    for k in cond.keys:
        entry = world.get(k)
        if entry is None:
            return Verdict.UNKNOWN
        _, stamp = entry
        if now - stamp > cond.max_age_s:
            return Verdict.UNKNOWN
    result = cond.evaluate({k: world[k][0] for k in cond.keys})
    if result is None:
        return Verdict.UNKNOWN
    return Verdict.HOLDS if result else Verdict.VIOLATED

now = time.monotonic()
world = {"gripper_width_mm": (18.0, now), "load_n": (4.2, now - 3.0)}  # load reading is stale

holding = Condition(
    "holding(tote)",
    evaluate=lambda w: (w["gripper_width_mm"] > 5.0 and w["load_n"] > 1.0),
    keys=("gripper_width_mm", "load_n"),
)
print(check(holding, world, now).value)
```

**Output**

```text
unknown
```

The load reading is three seconds old, which exceeds its freshness limit, so the verdict is `UNKNOWN` and not a confident `HOLDS`. A policy then decides what `UNKNOWN` means for each condition. For conditions guarding motion, treating `UNKNOWN` as a violation (fail closed) is a common choice.

#### Timing and Progress Monitoring

A step that is still running is not necessarily healthy. Two checks catch stalls:

1. **Deadline check.** The elapsed time exceeds the expected maximum.
2. **Progress check.** A monotone progress signal has not improved over a window.

Progress checks catch stuck steps much earlier than a long timeout. A navigation step with a 120 s timeout that has not reduced its distance to the goal for 10 s is probably stuck, and waiting out the remaining 110 s wastes time.

**Example: progress watchdog (Python).**

```python
import time
from collections import deque

class ProgressMonitor:
    """Flags a step as stalled when a signal expected to decrease has not decreased enough."""
    def __init__(self, window_s: float, min_improvement: float):
        self.window_s = window_s
        self.min_improvement = min_improvement
        self.samples = deque()      # (time, value)

    def update(self, t: float, value: float) -> str:
        self.samples.append((t, value))
        while self.samples and t - self.samples[0][0] > self.window_s:
            self.samples.popleft()
        if t - self.samples[0][0] < self.window_s * 0.9:
            return "warming_up"                   # not enough history yet
        best = min(v for _, v in self.samples)
        improvement = self.samples[0][1] - best
        return "ok" if improvement >= self.min_improvement else "stalled"

pm = ProgressMonitor(window_s=5.0, min_improvement=0.2)   # metres of distance-to-goal
t0 = 0.0
readings = [(0, 10.0), (1, 9.0), (2, 8.1), (3, 8.1), (4, 8.1), (5, 8.1), (6, 8.1), (7, 8.1)]
for t, d in readings:
    print(t, pm.update(t0 + t, d))
```

**Output**

```text
0 warming_up
1 warming_up
2 warming_up
3 warming_up
4 warming_up
5 ok
6 ok
7 stalled
```

At time 5 the window still includes earlier progress, so the verdict is `ok`. At time 7 the window covers only the flat readings, so the monitor reports `stalled`. The window length trades detection speed against false alarms: a short window detects stalls quickly but also flags legitimate pauses, such as a robot waiting for a person to pass.

**Duration envelopes.** Instead of a single timeout, learn an expected duration distribution from logs. If durations for a step are well described by a mean $\mu$ and standard deviation $\sigma$, a simple alert threshold is

$$t_{alert} = \mu + k\,\sigma$$

with $k$ chosen from the cost of false alarms against the cost of late detection. Real durations are often skewed, so the percentile of the empirical distribution (for example the 99th) is often more appropriate than a Gaussian assumption.

#### Postcondition Verification

After a step reports success, the monitor verifies the expected effect from independent evidence.

- **Redundant sensing.** Combine two or more evidence sources (gripper width and load cell).
- **Settling.** Wait a short interval before reading, so transients do not cause false results.
- **Active verification.** When passive evidence is ambiguous, perform a cheap test: lift slightly and check that the load remains, or view the object from a verification pose.
- **Tolerance.** Use ranges, not exact values. A placed object is "at the target" within a stated tolerance.

**Key Points**

- A postcondition failure on a step that reported success is the most important discrepancy to catch, because the robot otherwise proceeds believing something false.
- Verification has a cost in time. Decide per step whether the consequence of a false success justifies it.

#### Plan Validity Monitoring (Look-Ahead)

Checking only the current step misses problems that will occur later. Plan validity monitoring projects the current world state forward through the remaining plan and checks that each future precondition is still expected to hold.

Let the current state be $s$ and the remaining steps be $a_k, \dots, a_n$ with preconditions $\text{pre}(a_i)$ and effects as defined by the plan. Simulating effects forward gives predicted states $\hat{s}_k, \dots, \hat{s}_n$, where $\hat{s}_k = s$ and each subsequent state is obtained by applying the effects of the preceding step. The remaining plan is *valid* when

$$\text{pre}(a_i) \subseteq \hat{s}_i \quad \text{for all } i = k, \dots, n$$

and the goal holds at the end:

$$G \subseteq \hat{s}_{n+1}$$

**Example: the plan is invalidated before the faulty step is reached.**

Plan: `Navigate(A→B)`, `Pick(tote at B)`, `Navigate(B→C)`, `Place(tote at C)`. During the first step, perception reports that `tote` is now at `D`, not `B`. The current step (navigation) is still healthy, but forward projection shows `Pick` requires `at(tote, B)`, which no longer holds. The monitor flags plan invalidity immediately and avoids driving to the wrong place.

**Example: forward validity check over a STRIPS-style plan (Python).**

```python
from dataclasses import dataclass
from typing import FrozenSet, List, Optional, Tuple

@dataclass(frozen=True)
class Op:
    name: str
    pre: FrozenSet[str]
    add: FrozenSet[str]
    delete: FrozenSet[str]

def first_invalid(state: FrozenSet[str], plan: List[Op],
                  goal: FrozenSet[str]) -> Optional[Tuple[int, str]]:
    """Return (index, missing_fact) of the first violated precondition, or the goal gap."""
    s = set(state)
    for i, op in enumerate(plan):
        missing = op.pre - s
        if missing:
            return i, sorted(missing)[0]
        s = (s - op.delete) | op.add
    gap = goal - s
    if gap:
        return len(plan), sorted(gap)[0]
    return None

nav_b = Op("Navigate(A,B)", frozenset({"at(robot,A)"}), frozenset({"at(robot,B)"}), frozenset({"at(robot,A)"}))
pick = Op("Pick(tote)", frozenset({"at(robot,B)", "at(tote,B)", "gripper_empty"}),
          frozenset({"holding(tote)"}), frozenset({"gripper_empty", "at(tote,B)"}))
nav_c = Op("Navigate(B,C)", frozenset({"at(robot,B)"}), frozenset({"at(robot,C)"}), frozenset({"at(robot,B)"}))
place = Op("Place(tote,C)", frozenset({"at(robot,C)", "holding(tote)"}),
           frozenset({"at(tote,C)", "gripper_empty"}), frozenset({"holding(tote)"}))
plan = [nav_b, pick, nav_c, place]
goal = frozenset({"at(tote,C)"})

state_ok = frozenset({"at(robot,A)", "at(tote,B)", "gripper_empty"})
state_moved = frozenset({"at(robot,A)", "at(tote,D)", "gripper_empty"})   # tote was moved
print(first_invalid(state_ok, plan, goal))
print(first_invalid(state_moved, plan, goal))
```

**Output**

```text
None
(1, 'at(tote,B)')
```

For the changed state, the monitor reports that step index 1 (`Pick`) will fail because `at(tote,B)` no longer holds. This is a symbolic check. It depends on the plan's effects being accurate, and it cannot detect failures the symbolic model does not represent.

A refinement is to monitor only the facts a remaining step actually *relies on*, which keeps the cost low. This is sometimes called monitoring the *relevant* part of the state, often implemented by regressing the goal back through the plan to compute the facts each suffix of the plan requires. [Unverified] Names and formulations for this idea vary across the planning literature, so consult the specific source you follow.

#### Resource and Energy Monitoring

Resources are consumed along the plan, so feasibility is a function of the remaining plan. For remaining steps with estimated consumption $e_i$, current level $E$, and reserve $E_{res}$:

$$\sum_{i=k}^{n} e_i + E_{res} \le E$$

When the margin shrinks, the monitor warns early so the mission layer can insert a recharge step or drop low-priority work. Estimates $e_i$ should be updated from observed consumption on the current mission. A robot that is using energy 30% faster than modeled invalidates the original estimates, and the monitor should use the observed rate.

#### Environment and Health Monitoring

- **Environment change detection.** Compare the current map or object set against the one used at planning time. A new obstacle on the planned path is a discrepancy even if the current step has not noticed it.
- **Heartbeats.** Each critical component (sensor driver, skill server, communication link) publishes a periodic heartbeat. A missed heartbeat window raises a health discrepancy.
- **Sensor plausibility.** Check readings against physical limits and against each other (wheel odometry versus inertial estimate).
- **Degradation trends.** Track slowly worsening quantities (motor current, temperature, grasp success rate) to catch faults before they cause failures.

### Statistical and Model-Based Detection

Hand-written conditions catch anticipated problems. Model-based methods catch deviations from expected *behavior* without enumerating every failure.

**Residual-based detection.** A model predicts a signal $\hat{y}_t$ and the monitor compares it with the measurement $y_t$. The residual is

$$r_t = y_t - \hat{y}_t$$

A fault is flagged when residuals are persistently large. Using a threshold on a single sample is noisy, so a common approach accumulates evidence over time.

**CUSUM (cumulative sum) detector.** To detect a sustained positive shift in the residual, accumulate

$$S_t = \max\bigl(0,\; S_{t-1} + r_t - \delta\bigr)$$

where $\delta$ is a small allowance that absorbs normal noise. An alarm is raised when $S_t > h$ for a chosen threshold $h$. Larger $h$ gives fewer false alarms and slower detection.

**Example: CUSUM on a velocity-tracking residual (Python).**

```python
def cusum(residuals, delta=0.05, h=0.5):
    s, alarms = 0.0, []
    for t, r in enumerate(residuals):
        s = max(0.0, s + r - delta)
        alarms.append((t, round(s, 3), s > h))
    return alarms

# Commanded minus measured speed (m/s): small noise, then a persistent shortfall (a dragging wheel)
res = [0.01, -0.02, 0.02, 0.00, 0.12, 0.14, 0.13, 0.15, 0.14, 0.16]
for t, s, alarm in cusum(res):
    print(t, s, "ALARM" if alarm else "")
```

**Output**

```text
0 0.0 
1 0.0 
2 0.0 
3 0.0 
4 0.07 
5 0.16 
6 0.24 
7 0.34 
8 0.43 
9 0.54 ALARM
```

The first four noisy samples stay below the allowance and accumulate nothing. The sustained shortfall accumulates until the alarm at sample 9. The parameters $\delta$ and $h$ are tuning choices that depend on the noise level and the cost of a missed detection versus a false alarm, and they must be tuned from recorded data.

**Other approaches.** [Inference] Commonly used options include state-estimator innovation checks (for example, monitoring the normalized innovation of a Kalman filter), learned anomaly detectors trained on nominal logs, and runtime verification of temporal-logic properties. Learned detectors need representative nominal data and can behave unpredictably outside it, so validate them on held-out and fault-injected data before relying on them.

#### Runtime Verification with Temporal Properties

Some expectations involve sequences and timing. Temporal logics express them, and a runtime monitor checks a stream of events against the formula.

**Example properties (informal).**

- "Whenever `estop` is raised, motion stops within 0.5 s."
- "After a `grasp` command, either `holding` or `grasp_failed` is reported within 15 s."
- "The gripper never opens while the arm is moving."

In metric temporal logic, the first property can be written as

$$\Box\,\bigl(\text{estop} \rightarrow \Diamond_{[0,\,0.5\text{ s}]}\,\text{stopped}\bigr)$$

Read as: always, if `estop` holds then within 0.5 seconds `stopped` holds.

**Example: bounded-response monitor (Python).**

```python
class BoundedResponse:
    """Checks: every 'trigger' event is followed by a 'response' event within 'bound' seconds."""
    def __init__(self, trigger: str, response: str, bound: float):
        self.trigger, self.response, self.bound = trigger, response, bound
        self.pending = []               # trigger timestamps awaiting a response

    def on_event(self, name: str, t: float):
        violations = []
        if name == self.trigger:
            self.pending.append(t)
        elif name == self.response:
            self.pending.clear()        # simplification: one response satisfies all pending triggers
        # Any pending trigger older than the bound is a violation
        still = []
        for tt in self.pending:
            if t - tt > self.bound:
                violations.append(f"no '{self.response}' within {self.bound}s of '{self.trigger}' at t={tt}")
            else:
                still.append(tt)
        self.pending = still
        return violations

m = BoundedResponse("grasp_cmd", "holding", 15.0)
events = [("grasp_cmd", 0.0), ("tick", 5.0), ("tick", 14.0), ("tick", 16.0)]
for name, t in events:
    v = m.on_event(name, t)
    if v:
        print(t, v)
```

**Output**

```text
16.0 ["no 'holding' within 15.0s of 'grasp_cmd' at t=0.0"]
```

The violation is reported at the first event after the deadline passes. A production monitor would use a timer so it fires exactly at the deadline, and would handle overlapping triggers precisely instead of clearing all pending triggers on one response. Tools for runtime verification of temporal properties exist for several ecosystems. [Unverified] Their maintenance status and ROS 2 support vary, so check current documentation before adopting one.

### Discrepancy Classification and Diagnosis

Detecting a discrepancy is only the first half. The response depends on what kind it is.

| Discrepancy class | Typical cause | Typical response |
| --- | --- | --- |
| Transient | Momentary sensor noise, brief occlusion | Wait and re-check, then continue |
| Step failure (local) | Failed grasp, blocked path | Retry, modify parameters, local recovery |
| Model error | Duration, effect, or energy estimate was wrong | Update the model, replan if feasibility changed |
| World change | Object moved, door closed, new obstacle | Plan repair or replan |
| Component fault | Sensor dropout, actuator degradation | Degrade capability, switch to an alternative, escalate |
| Safety violation | Limit exceeded, person too close | Safe stop, then escalate |
| Goal change | New task, priority change, cancellation | Preempt, reprioritize |

**Diagnosis approaches.**

- **Rule-based.** Map discrepancy signatures to causes (`holding` false plus load low plus aperture closed means the object slipped or was missed).
- **Hypothesis testing.** Maintain candidate explanations and run discriminating checks, such as re-observing the object.
- **Model-based diagnosis.** Compare observations with the predictions of models under each fault hypothesis, and select the hypotheses consistent with the evidence. [Unverified] This is a large research area with many formulations, so consult a dedicated reference for details.
- **Learning from logs.** Cluster past failures and associate them with their resolutions to build a diagnosis table.

**Example: signature-based diagnosis (Python).**

```python
def diagnose_grasp(obs: dict) -> str:
    """Classify a failed grasp from three boolean observations."""
    aperture_closed = obs["gripper_closed_fully"]
    load_present = obs["load_detected"]
    object_visible = obs["object_visible_at_grasp_pose"]
    if aperture_closed and not load_present and not object_visible:
        return "missed_object_or_object_moved"      # re-perceive, then replan the grasp
    if aperture_closed and not load_present and object_visible:
        return "missed_grasp"                       # retry with a modified pose
    if not aperture_closed and load_present:
        return "wedged_or_oversized_object"         # change grasp type, check object model
    if not aperture_closed and not load_present:
        return "gripper_fault_suspected"            # health check, escalate
    return "ambiguous"

print(diagnose_grasp({"gripper_closed_fully": True, "load_detected": False,
                      "object_visible_at_grasp_pose": False}))
```

**Output**

```text
missed_object_or_object_moved
```

The point is that different evidence leads to different recoveries. Retrying the same grasp pose when the object has moved wastes an attempt, while re-perceiving first targets the actual cause.

### Response Selection

After classification, the response selector picks an action, preferring the least disruptive option that addresses the cause.

```mermaid
flowchart TD
    D["Discrepancy detected"] --> S{"Safety-relevant?"}
    S -->|"yes"| SS["Safe stop, escalate"]
    S -->|"no"| T{"Transient?"}
    T -->|"yes"| W["Wait and re-check"]
    W -->|"cleared"| C["Continue"]
    W -->|"persists"| L
    T -->|"no"| L{"Local recovery available and budget left?"}
    L -->|"yes"| R["Retry or local recovery"]
    R -->|"success"| C
    R -->|"fails"| P
    L -->|"no"| P{"Plan repairable?"}
    P -->|"yes"| PR["Repair plan locally"]
    P -->|"no"| RP{"Replanning feasible within limits?"}
    RP -->|"yes"| NP["Replan"]
    RP -->|"no"| E["Escalate to mission manager or operator"]
    PR --> C
    NP --> C
```

**Design rules for response selection.**

1. **Safety first.** A safety-relevant discrepancy bypasses all other logic and leads to a safe state.
2. **Least disruptive first.** Prefer waiting, retrying, and local recovery to replanning, and replanning to aborting.
3. **Bounded effort.** Every retry, repair, and replan has a budget. When a budget is exhausted, escalate.
4. **No silent stalls.** Every path ends in continuing, a new plan, or an escalation with a reason.
5. **Hysteresis.** Do not switch responses on every flicker of a noisy monitor. Require a discrepancy to persist for a stated number of cycles before acting, unless it is safety-relevant.

### Plan Repair and Replanning

| Option | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Local repair | Insert or substitute steps to fix the broken part | Fast, preserves the rest of the plan | May miss globally better plans |
| Plan-space repair | Edit the plan structure (reorder, replace) | Reuses prior work | More complex to implement |
| Full replan | Plan from the current state to the goal | Handles any divergence | Latency, risk of plan instability |
| Contingent switching | Switch to a precomputed alternative branch | Instant response | Only covers anticipated cases |

**Practical guidance.**

- **Decide what the robot does while replanning.** Hold position, continue steps that remain valid, or move to a safe waiting pose. A planner call that takes seconds leaves the robot idle or running a stale plan otherwise.
- **Limit planning time and define a fallback.** If the planner times out, escalate or fall back to a conservative behavior.
- **Prefer stability.** Switching plans repeatedly makes behavior erratic. Require that a new plan offer a clear benefit before replacing a still-valid one.
- **Carry forward the failure information.** Tell the planner what failed (an object is not at B, a corridor is blocked) so it does not regenerate the same failing plan.
- **Update the model.** If a duration or effect estimate was wrong, record it so later plans use better estimates.

**Example: replan trigger with hysteresis and budget (Python).**

```python
class ReplanGate:
    """Allows a replan only if the discrepancy persisted and budget remains."""
    def __init__(self, persist_cycles=3, max_replans=2, min_interval_s=5.0):
        self.persist_cycles = persist_cycles
        self.max_replans = max_replans
        self.min_interval_s = min_interval_s
        self.count = 0
        self.replans = 0
        self.last_replan_t = float("-inf")

    def update(self, discrepancy_present: bool, t: float) -> str:
        self.count = self.count + 1 if discrepancy_present else 0
        if self.count < self.persist_cycles:
            return "hold"
        if self.replans >= self.max_replans:
            return "escalate"
        if t - self.last_replan_t < self.min_interval_s:
            return "hold"
        self.replans += 1
        self.last_replan_t = t
        self.count = 0
        return "replan"

g = ReplanGate()
for t, d in [(0, True), (1, True), (2, True), (3, True), (4, True), (5, True), (12, True), (13, True), (14, True)]:
    print(t, g.update(d, t))
```

**Output**

```text
0 hold
1 hold
2 replan
3 hold
4 hold
5 hold
12 hold
13 hold
14 replan
```

The first replan fires at time 2 after three consecutive discrepancy cycles. A second would be blocked until the minimum interval passes, and a third would escalate because the budget of two replans is exhausted. These values are placeholders, and they should be set from the cost of replanning and the dynamics of the environment.

### Implementation Pattern: Integrated Execution Monitor

A compact monitor that combines precondition checks, invariants, a timeout, a postcondition check, and a response decision. It is a teaching implementation: skills are simulated, and threading, middleware, and persistence are omitted.

```python
import time
from dataclasses import dataclass, field
from enum import Enum
from typing import Callable, Dict, List, Optional

class Verdict(Enum):
    HOLDS = 1
    VIOLATED = 2
    UNKNOWN = 3

class Response(Enum):
    CONTINUE = "continue"
    RETRY = "retry"
    REPLAN = "replan"
    ESCALATE = "escalate"
    SAFE_STOP = "safe_stop"

@dataclass
class Expectation:
    name: str
    check: Callable[[Dict], Verdict]
    safety: bool = False

@dataclass
class StepExpectations:
    pre: List[Expectation] = field(default_factory=list)
    invariants: List[Expectation] = field(default_factory=list)
    post: List[Expectation] = field(default_factory=list)
    timeout_s: float = 30.0
    max_retries: int = 1

@dataclass
class MonitorReport:
    response: Response
    reason: str

def monitor_step(exp: StepExpectations, world: Dict,
                 start_skill: Callable[[], None],
                 poll_skill: Callable[[], str],        # "running" | "succeeded" | "failed"
                 cancel_skill: Callable[[], None],
                 period_s: float = 0.05) -> MonitorReport:
    attempts = 0
    while True:
        attempts += 1
        # 1) Preconditions (UNKNOWN is treated as not satisfied: fail closed)
        for e in exp.pre:
            if e.check(world) != Verdict.HOLDS:
                return MonitorReport(Response.REPLAN, f"precondition {e.name} not satisfied")
        start_skill()
        t0 = time.monotonic()
        outcome: Optional[str] = None
        while outcome is None:
            # 2) Invariants on every cycle
            for e in exp.invariants:
                v = e.check(world)
                if v == Verdict.VIOLATED:
                    cancel_skill()
                    r = Response.SAFE_STOP if e.safety else Response.RETRY
                    return MonitorReport(r, f"invariant {e.name} violated")
            # 3) Skill status and timeout
            status = poll_skill()
            if status == "succeeded":
                outcome = "succeeded"
            elif status == "failed":
                outcome = "failed"
            elif time.monotonic() - t0 > exp.timeout_s:
                cancel_skill()
                outcome = "timeout"
            else:
                time.sleep(period_s)
        # 4) Postconditions: verify the claim of success
        if outcome == "succeeded":
            bad = [e.name for e in exp.post if e.check(world) != Verdict.HOLDS]
            if not bad:
                return MonitorReport(Response.CONTINUE, "step verified")
            outcome = f"postcondition_unmet:{','.join(bad)}"
        # 5) Choose a response with a bounded retry budget
        if attempts <= exp.max_retries:
            continue
        return MonitorReport(Response.ESCALATE, f"{outcome} after {attempts} attempts")
```

**Example: a skill that reports success without achieving the effect.**

```python
world = {"holding": False, "force_n": 5.0}

def cond_holding(w): return Verdict.HOLDS if w["holding"] else Verdict.VIOLATED
def cond_force(w):   return Verdict.HOLDS if w["force_n"] <= 20.0 else Verdict.VIOLATED

exp = StepExpectations(
    invariants=[Expectation("force<=20", cond_force, safety=True)],
    post=[Expectation("holding(tote)", cond_holding)],
    timeout_s=1.0, max_retries=1)

state = {"n": 0}
def start(): state["n"] = 0
def poll():
    state["n"] += 1
    return "running" if state["n"] < 3 else "succeeded"   # claims success but never sets holding
def cancel(): pass

report = monitor_step(exp, world, start, poll, cancel, period_s=0.001)
print(report.response.value, "-", report.reason)
```

**Output**

```text
escalate - postcondition_unmet:holding(tote) after 2 attempts
```

**Key Points**

- The skill claimed success twice, and the postcondition check caught the false claim both times. Without that independent check, the plan would continue with `holding(tote)` assumed true.
- A safety-flagged invariant maps to a safe stop, and a non-safety invariant maps to a retry. The distinction is declared in the expectation, not hard-coded in the monitor.
- `UNKNOWN` is treated as unsatisfied for preconditions and postconditions, which is the fail-closed policy. Choose the policy per condition from the consequence of a wrong assumption.
- This monitor makes decisions in the same loop that polls the skill. In a real system, keep the safety-rated stop in dedicated hardware, because application-level monitoring can stall or crash.

### Monitoring in Common Architectures

| Architecture | Where monitoring fits |
| --- | --- |
| Behavior tree | Condition leaves guard actions under memoryless parents, decorators add timeouts and retries, postcondition leaves follow actions |
| Hierarchical state machine | Invariants and interrupts on superstates, guards on transitions, timeouts as events from entry-started timers |
| Plan-based executive | Expectations attached to plan steps, a monitor evaluates them, failures feed a repair or replan loop |
| Skill-based system | The executor checks skill preconditions on start, invariants each cycle, and postconditions on success |
| ROS 2 actions | Feedback supports progress monitoring, result status gives the skill claim, a separate monitor verifies effects |

**Behavior tree sketch: guarded and verified action.**

```xml
<Sequence>
  <Precondition_ReachableObject object="{tote}"/>
  <ReactiveSequence>
    <Invariant_ForceWithinLimit max="20.0"/>
    <Timeout msec="12000">
      <PickObject object="{tote}"/>
    </Timeout>
  </ReactiveSequence>
  <Verify_Holding object="{tote}" settle_ms="500"/>
</Sequence>
```

The invariant sits in a memoryless parent so it is re-checked every tick, the timeout converts a stall into a failure, and the final verification leaf checks the effect independently of the skill's own result. [Unverified] Node names here are illustrative, and exact control-node names and memory semantics vary by library and version.

### ROS 2 Mapping

| Monitoring concept | ROS 2 mechanism |
| --- | --- |
| Skill progress | Action feedback messages |
| Skill claim of success or failure | Action result status |
| Condition evaluation | Subscriptions to state topics, queries to a world-model node |
| Heartbeats and health | Periodic status topics, lifecycle node states, diagnostics (`diagnostic_msgs`) |
| Discrepancy events | A dedicated event topic with reliable QoS |
| Timeouts and periodic checks | Timers inside the monitor node |
| Parameters (limits, windows, thresholds) | Node parameters loaded from YAML |
| Logging and replay | `rosbag2` recordings of state, feedback, and monitor events |

**Example: monitor node skeleton with a heartbeat watchdog (ROS 2, Python, simplified).**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class HealthMonitor(Node):
    def __init__(self):
        super().__init__("health_monitor")
        self.declare_parameter("heartbeat_timeout_s", 1.0)
        self.last_seen = {}
        self.create_subscription(String, "heartbeat", self.on_heartbeat, 10)
        self.event_pub = self.create_publisher(String, "monitor_events", 10)
        self.create_timer(0.2, self.check)

    def on_heartbeat(self, msg: String):
        # msg.data carries the component name
        self.last_seen[msg.data] = self.get_clock().now()

    def check(self):
        now = self.get_clock().now()
        limit = self.get_parameter("heartbeat_timeout_s").value
        for name, t in self.last_seen.items():
            age = (now - t).nanoseconds * 1e-9
            if age > limit:
                ev = String()
                ev.data = f"heartbeat_lost:{name}"
                self.event_pub.publish(ev)
                self.get_logger().warning(f"{name} heartbeat lost ({age:.2f}s)")
```

Callbacks should record observations, and decisions should be made in one place (the check timer or a queue consumer), so that ordering and thresholds stay consistent. Use the same clock source (including simulated time) for all timestamps, because mixing wall time and simulated time produces false staleness verdicts.

### Tuning and Evaluating a Monitor

A monitor is a classifier, so it has error rates that must be measured.

| Outcome | Meaning | Consequence |
| --- | --- | --- |
| True positive | A real discrepancy is detected | Correct response possible |
| False positive | An alarm without a real problem | Unnecessary stops, lost throughput, operator distrust |
| False negative | A real discrepancy is missed | Execution continues on false assumptions |
| Detection latency | Time from onset to detection | Longer latency compounds error |

For $TP$ true positives, $FP$ false positives, and $FN$ false negatives:

$$\text{precision} = \frac{TP}{TP + FP} \qquad \text{recall} = \frac{TP}{TP + FN}$$

**Tuning guidance.**

- **Start from costs.** A false stop costs time. A missed grasp failure may cost a damaged part. Set thresholds from these costs, not from a default.
- **Use recorded data.** Replay logged missions, including injected faults, through the monitor and measure precision, recall, and latency.
- **Separate safety from convenience.** Safety-relevant checks favor recall (accepting more false alarms). Efficiency-related checks can favor precision.
- **Watch for alarm fatigue.** If operators learn to ignore a monitor because it cries wolf, its real alarms are lost too.
- **Re-tune after changes.** A new gripper, floor surface, or software version shifts nominal behavior and invalidates thresholds.

### Observability

- **Log every verdict transition** (`HOLDS` to `VIOLATED`, and so on) with a timestamp, the step, the condition name, and the evidence values used.
- **Record the world-model snapshot** at the moment of each discrepancy, so the failure can be reproduced offline.
- **Record the decision and its reason** (which response was chosen, which counters and budgets applied).
- **Publish live status** of the monitors so an operator sees what is being watched and what is currently flagged.
- **Collect metrics:** discrepancy counts by class, detection latency, retry and replan counts, escalation rate, and false-alarm rate estimated from operator feedback.

**Example: structured discrepancy record.**

```json
{"t": 1735689600.412, "mission": "restock_07", "task": "deliver_0042", "step": "pick_tote",
 "monitor": "postcondition", "condition": "holding(tote_17)", "verdict": "violated",
 "evidence": {"gripper_width_mm": 0.8, "load_n": 0.1, "age_ms": 40},
 "class": "missed_grasp", "response": "retry_with_modified_pose",
 "attempt": 1, "retries_left": 1}
```

### Testing and Verification

**Unit tests for monitors.** Feed scripted observation streams and assert verdicts, including boundary cases (a value exactly at its limit, a reading exactly at the staleness limit).

```python
def test_stale_input_gives_unknown():
    now = 10.0
    world = {"gripper_width_mm": (18.0, now), "load_n": (4.2, now - 3.0)}
    cond = Condition("holding", lambda w: w["gripper_width_mm"] > 5 and w["load_n"] > 1,
                     max_age_s=0.5, keys=("gripper_width_mm", "load_n"))
    assert check(cond, world, now) == Verdict.UNKNOWN

def test_progress_monitor_flags_stall():
    pm = ProgressMonitor(window_s=3.0, min_improvement=0.5)
    out = [pm.update(t, 5.0) for t in range(0, 6)]
    assert out[-1] == "stalled"
```

**Further test layers.**

- **Fault injection.** Inject sensor dropouts, stuck sensors, delayed messages, false-success skills, and moved objects, and assert detection, classification, and response.
- **Latency tests.** Measure time from fault onset to monitor verdict, and assert it stays below the bound the response needs.
- **False-alarm tests.** Replay long nominal logs and count alarms. Any alarm on nominal data is a false positive to investigate.
- **Staleness and clock tests.** Verify behavior when timestamps jump, clocks pause, or simulated time is used.
- **Hysteresis tests.** Feed signals oscillating around a threshold and assert the response does not flap.
- **Budget tests.** Assert that retry and replan budgets are enforced and that exhaustion produces an escalation.
- **Property checks.** Randomize event sequences and assert invariants such as "every discrepancy results in a logged response" and "a safety-flagged violation always results in a safe stop."
- **Replay regression.** Re-run recorded failing missions against new monitor versions and compare verdicts.
- **Model checking.** For safety-relevant monitor and response logic, verify properties such as the absence of a state in which a safety violation is ignored. This takes effort, so reserve it for logic where the cost of failure justifies it.

### Common Pitfalls

- **Trusting skill success.** Treating the skill's own status as ground truth lets the plan proceed on false effects.
- **Checking only the current step.** Missing look-ahead lets a problem surface only when its step is reached, after time and energy are wasted.
- **Binary verdicts on uncertain data.** Hiding missing or stale evidence behind true or false produces confident wrong answers.
- **Stale world-model reads.** Evaluating conditions on old data without checking timestamps.
- **Thresholds from guesses.** Timeouts and limits chosen without measured distributions cause false alarms or late detection.
- **No hysteresis.** A noisy monitor that flips responses on every cycle makes behavior erratic.
- **Unbounded retries and replans.** Persistent faults hidden by repeated attempts, or oscillation between plans.
- **Replanning without carrying failure information.** The planner regenerates the same failing plan.
- **Monitoring blocked by planning.** A monitor that runs in the same thread as a slow planner call goes blind during replanning.
- **Ignoring the cost of verification.** Verifying everything adds latency, and verifying nothing hides failures. Decide per step.
- **Mixed clocks.** Wall time versus simulated time produces false staleness and false timeouts.
- **Alarm fatigue.** Operators ignore a monitor that produces frequent false alarms.
- **Monitors that disagree with the planner's model.** Expectations maintained separately from plan operators drift apart. Generate both from one descriptor.
- **No response mapping.** Detecting a discrepancy without a defined response leaves the robot stalled or looping.
- **Treating the monitor as the safety system.** Application-level monitoring can stall, be misconfigured, or crash. Safety-rated functions need dedicated hardware and a functional safety process.

### Design Checklist

| Check | Question |
| --- | --- |
| Expectations | Does every plan step carry machine-checkable preconditions, postconditions, invariants, and duration ranges? |
| Single source | Are plan operators, monitor expectations, and documentation generated from one descriptor? |
| Verdicts | Do monitors distinguish holds, violated, and unknown, with a stated policy for unknown? |
| Freshness | Are timestamps checked, and do all components use the same clock source? |
| Progress | Are stalls detected by progress measures and not only by long timeouts? |
| Verification | Are postconditions verified from independent evidence, with settle times and tolerances? |
| Look-ahead | Is the remaining plan checked for validity against the current state? |
| Resources | Are energy and consumables projected against the remaining plan using observed rates? |
| Diagnosis | Is each discrepancy classified so the response matches the cause? |
| Response policy | Does every discrepancy map to continue, retry, repair, replan, escalate, or safe stop? |
| Budgets | Do retries, repairs, and replans have limits, minimum intervals, and escalation on exhaustion? |
| Hysteresis | Must non-safety discrepancies persist before triggering a response? |
| Concurrency | Does monitoring keep running during planning and other long operations? |
| Tuning | Are thresholds set from measured data and costs, and are precision, recall, and latency evaluated? |
| Observability | Are verdicts, evidence, decisions, and world snapshots logged with timestamps and replayable? |
| Safety | Are safety-rated functions independent of the application-level monitor? |
| Testing | Are fault-injection, latency, false-alarm, clock, and replay tests in place? |

**Conclusion**

Plan execution monitoring closes the loop between what a plan assumed and what the world actually did. It watches several things at once: preconditions before a step, progress and timing while it runs, invariants throughout, postconditions after it, resources across the remaining plan, and the validity of the rest of the plan given the current state. Robust monitors annotate plans with machine-checkable expectations, use three-valued verdicts so missing or stale evidence is not mistaken for certainty, verify skill claims against independent evidence, and look ahead and not only at the current step. Detection feeds a classification and diagnosis stage, and a response selector chooses the least disruptive action that addresses the cause, always with bounded budgets, hysteresis against flapping, and an escalation path for every failure. Model-based detectors, temporal runtime verification, and learned anomaly detection extend coverage beyond hand-written conditions, and they need tuning and evaluation against recorded nominal and faulty data. Because monitors are classifiers with real error rates, measure precision, recall, and latency, and keep safety-rated protection independent of application-level monitoring.

**Related Topics**

- Task executives, mission managers, and failure-handling policies
- Skill and capability models with pre- and postcondition contracts
- Behavior trees and hierarchical state machines as supervision structures
- Task planning, plan repair, and replanning (PDDL, HTN)
- State estimation, world models, and uncertainty representation
- Fault detection, isolation, and recovery (FDIR) and model-based diagnosis
- Runtime verification and temporal logics (MTL, STL) for robotics
- Anomaly detection from nominal logs and its validation
- ROS 2 diagnostics, lifecycle nodes, and rosbag-based replay
- Human-in-the-loop escalation and operator interfaces
- Functional safety and safety-rated supervision
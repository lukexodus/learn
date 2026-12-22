## Skill Based Task Programming


### Overview

**Skill-based task programming** is a robot programming paradigm in which a task is composed from reusable, parameterized building blocks called **skills**. A skill is a self-contained capability (navigate, grasp, insert, inspect, dock) with a declared interface and a declared effect on the world. The programmer assembles skills instead of writing robot-specific motion code. Selecting, parameterizing, and ordering skills can be done by a human, a planner, or both.

The paradigm was developed largely in industrial automation, where product variants change often, and it carries over to service and mobile robotics. Its central promise is that skill implementations are written once by robotics specialists and reused many times by process experts and planners.

| Term | Meaning |
| --- | --- |
| Capability | An implementation-independent description of a function that achieves an effect in the physical or virtual world. |
| Skill | An encapsulated, executable implementation of a capability with a well-defined invocation interface. A capability may be realized by several skills. |
| Skill service / skill interface | The function that does the work, and the interface through which it is started, monitored, and stopped. |
| Primitive | A low-level, usually device-specific operation that a skill calls (a joint motion, a gripper command, a sensor read). |
| Compound skill | A skill implemented by composing other skills. |
| Task | A parameterized composition of skills that achieves a goal in a specific setting. |
| World model | The shared knowledge base (objects, locations, robot state) that skills read and update. |

**Key Points**

- A skill is defined by its **contract**: typed parameters, a **precondition** (must hold at start), a **hold condition** (must hold throughout), and a **postcondition** (must hold at the end). These conditions make skills checkable, plannable, and composable.
- Separating the **skill description** (what it needs and what it changes) from the **skill implementation** (how a particular robot does it) lets the same task run on different robots.
- Skills expose a uniform lifecycle (start, run, pause, stop, report result) so that an executive can supervise any skill without knowing its internals.
- Because pre- and postconditions have the same shape as planning operators, planning domains can be generated automatically from skill descriptions, and plans can be turned into executable compositions.
- Skills must be **non-blocking** and **preemptable**, so that an executive can monitor conditions, run skills in parallel, and abort cleanly.
- The reliability of a task is bounded by the reliability of its skills. For $n$ skills in sequence with independent success probabilities $p_i$, task success is $P = \prod_{i=1}^{n} p_i$, so per-skill recovery behavior matters more than any single skill's nominal performance.

### Formal Skill Model

A skill is a tuple over names, parameters, conditions, and an implementation:

$$\sigma = \langle N, \Theta, \text{pre}, \text{hold}, \text{post}, \text{impl} \rangle$$

- $N$ is the skill name and $\Theta$ is the set of typed parameters. A binding $\theta$ assigns a value to each parameter.
- $\text{pre}(w, \theta)$, $\text{hold}(w, \theta)$, and $\text{post}(w, \theta)$ are predicates over a world state $w$ and a binding $\theta$.
- $\text{impl}$ is the executable behavior that drives the robot and updates the world.

The contract of an execution that starts in state $w_0$, runs until time $T$, and passes through states $w_t$ is:

$$\text{pre}(w_0, \theta) \;\wedge\; \Big(\forall t \in [0, T] : \text{hold}(w_t, \theta)\Big) \;\Rightarrow\; \text{post}(w_T, \theta)$$

The runtime checks all three conditions. A violated precondition prevents the start. A violated hold condition aborts the run. A violated postcondition turns an apparent success into a failure, which catches skills that report success without achieving the effect.

#### Concurrency and Resources

Skills claim **resources** (arm, gripper, base, camera, a shared workspace). Two skills can run concurrently only if their exclusive resource sets are disjoint:

$$R(\sigma_i) \cap R(\sigma_j) = \emptyset$$

#### Composition Reliability

If a skill succeeds with probability $p$ and the task allows $k$ independent attempts, the probability that at least one succeeds is $1 - (1 - p)^k$. For a four-skill sequence with $p = 0.95$ per skill and independent failures (a modeling assumption):

$$P_{\text{no retry}} = 0.95^4 \approx 0.8145 \qquad P_{k=3} = \big(1 - 0.05^3\big)^4 \approx 0.9995$$

Retries only help when failures are transient and the skill leaves the world in a state from which it can be retried.

### Skill Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Checking: start(params)
    Checking --> Running: preconditions hold
    Checking --> Failed: precondition violated
    Running --> Running: tick, progress
    Running --> Paused: pause
    Paused --> Running: resume
    Running --> Succeeded: done and postconditions hold
    Running --> Failed: hold violated or error
    Running --> Aborted: stop requested
    Paused --> Aborted: stop requested
    Succeeded --> Idle: reset
    Failed --> Idle: reset
    Aborted --> Idle: reset
```

Industrial skill interfaces typically model this lifecycle as a finite state machine similar to the PackML state model or to OPC UA Programs. The exact state subset depends on the specification used. [Inference] A minimal robot skill needs only idle, running, and the three terminal results (succeeded, failed, aborted).

| Interface element | Purpose |
| --- | --- |
| `start(params)` | Binds parameters, checks preconditions, begins execution. |
| `tick()` or progress callback | Advances the skill without blocking and reports `RUNNING`, `SUCCESS`, or `FAILURE`. |
| `stop()` / `abort()` | Preempts the skill, stops actuation safely, and releases resources. It must be safe to call in any state. |
| `pause()` / `resume()` | Optional suspension for operator or scheduler control. |
| `feedback` | Progress and intermediate values (for example speed or distance remaining) used by monitors and other skills. |
| `result` | Final status with a machine-readable reason code and optional output parameters. |

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 365" width="780" height="365" font-family="sans-serif" font-size="13">
<title>Layers of a Skill-Based Control Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Layers of a Skill-Based Control Architecture (svg_diagram)</text>
<rect x="40" y="50" width="500" height="55" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="290" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">Task layer</text>
<text x="290" y="92" text-anchor="middle" font-size="11" fill="currentColor">missions, task programs, planner, operator interface</text>
<rect x="40" y="125" width="500" height="55" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="290" y="147" text-anchor="middle" font-weight="bold" fill="currentColor">Skill layer</text>
<text x="290" y="167" text-anchor="middle" font-size="11" fill="currentColor">skill manager, skill library, compositions (trees / state machines)</text>
<rect x="40" y="200" width="500" height="55" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="290" y="222" text-anchor="middle" font-weight="bold" fill="currentColor">Primitive layer</text>
<text x="290" y="242" text-anchor="middle" font-size="11" fill="currentColor">motion planning, perception, grasping, controllers</text>
<rect x="40" y="275" width="500" height="55" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="290" y="297" text-anchor="middle" font-weight="bold" fill="currentColor">Device layer</text>
<text x="290" y="317" text-anchor="middle" font-size="11" fill="currentColor">drivers, PLCs, sensors, actuators, safety functions</text>
<line x1="290" y1="105" x2="290" y2="125" stroke="currentColor" stroke-width="2" marker-end="url(#head)" />
<line x1="290" y1="180" x2="290" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#head)" />
<line x1="290" y1="255" x2="290" y2="275" stroke="currentColor" stroke-width="2" marker-end="url(#head)" />
<rect x="590" y="50" width="160" height="280" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="670" y="170" text-anchor="middle" font-weight="bold" fill="currentColor">World model</text>
<text x="670" y="192" text-anchor="middle" font-size="11" fill="currentColor">objects, locations,</text>
<text x="670" y="208" text-anchor="middle" font-size="11" fill="currentColor">robot state, skills</text>
<line x1="540" y1="77" x2="590" y2="77" stroke="currentColor" stroke-width="2" marker-start="url(#head)" marker-end="url(#head)" />
<line x1="540" y1="152" x2="590" y2="152" stroke="currentColor" stroke-width="2" marker-start="url(#head)" marker-end="url(#head)" />
<line x1="540" y1="227" x2="590" y2="227" stroke="currentColor" stroke-width="2" marker-start="url(#head)" marker-end="url(#head)" />
<line x1="540" y1="302" x2="590" y2="302" stroke="currentColor" stroke-width="2" marker-start="url(#head)" marker-end="url(#head)" />
<text x="390" y="355" text-anchor="middle" font-size="12" fill="currentColor">Every layer reads the world model; skills and perception write their effects back to it.</text>
</svg>

| Component | Responsibility |
| --- | --- |
| Skill library | A package of skill descriptions and implementations, loadable as plugins. |
| Skill manager / executive | Loads skills, binds parameters, checks conditions, executes and monitors skills, and exposes start, stop, and status interfaces. |
| World model | A semantic knowledge base. It can be a plain key-value store or a graph or RDF database that supports queries and reasoning about entities. |
| Parameter grounding | Resolves symbolic parameters (an object name) into concrete values (a pose) by querying the world model. |
| Task planner | Selects and orders skills to reach a goal. Often generates its domain from skill descriptions. |
| Monitor | Evaluates hold conditions and compares expected and observed effects. |
| Operator interface | Lets users compose, parameterize, start, and supervise tasks. |

#### Reference Platform: SkiROS2

SkiROS2 is a skill-based control platform for ROS, developed at Aalborg University, that illustrates this architecture. It organizes behaviors into modular skill libraries and models skills with pre-, hold-, and postconditions. It executes compositions through a behavior-tree-based reactive engine and keeps a semantic world model with reasoning support. It can generate planning domains from skills and world model entities, and the base skill set includes a task-planning skill that calls a PDDL planner and converts the resulting plan into an executable behavior tree. It also wraps ROS actions as primitive skills. ROS 2 support was in progress at the time of its publications, so check the repository for the current state before adopting it. [Unverified]

### Skill Design Principles

| Principle | Practice |
| --- | --- |
| Single responsibility | One skill achieves one effect (navigate, grasp). Orchestration belongs in compound skills or the task layer. |
| Explicit contract | Declare parameters, units, frames, pre/hold/post conditions, and result codes. Treat the contract as the public API. |
| Parameterize, do not hard-code | Poses, object names, force limits, and timeouts are parameters or world model queries. |
| Non-blocking execution | Return control every tick. Long operations report `RUNNING`. |
| Preemptability | `stop()` must halt actuation safely and be callable in any state, repeatedly. |
| Verify effects | Check the postcondition against sensed state, not against the skill's own belief. |
| No hidden global state | Share data through the world model or declared outputs, so skills compose and replay deterministically. |
| Idempotent where possible | Re-running a skill whose goal already holds should succeed quickly without side effects, which simplifies retries and replanning. |
| Bounded time | Every skill that waits on the world has a timeout and a distinct timeout result. |
| Robot-agnostic description, robot-specific implementation | Keep hardware details in implementations and primitives. |
| Observable | Emit structured events (start, end, status, reason, duration, parameters). |

### Reference Implementation

The following library-free Python framework implements the contract above: parameters, pre/hold/post conditions, a tick-based lifecycle, a compound skill that infers parameters from the world model, and a task-level recovery routine. It is deliberately independent of ROS so the mechanics are visible.

**Example**

```python
from dataclasses import dataclass
from enum import Enum


class Status(Enum):
    SUCCESS = "SUCCESS"
    FAILURE = "FAILURE"
    RUNNING = "RUNNING"


@dataclass
class Result:
    status: Status
    reason: str = ""


# ---------------- Skill base class (contract + lifecycle) ----------------
class Skill:
    name = "skill"
    required = ()

    def __init__(self, **params):
        missing = [k for k in self.required if k not in params]
        if missing:
            raise ValueError(f"{self.name}: missing parameters {missing}")
        self.params = params
        self.state = "IDLE"
        self.failure_reason = ""

    # --- contract (override as needed): each returns (ok, explanation)
    def pre(self, wm):
        return True, ""

    def hold(self, wm):
        return True, ""

    def post(self, wm):
        return True, ""

    # --- behavior (override)
    def on_start(self, wm):
        pass

    def on_tick(self, wm):
        raise NotImplementedError

    def on_stop(self, wm):
        pass

    # --- engine: enforces the contract around the behavior
    def tick(self, wm):
        if self.state == "IDLE":
            self.failure_reason = ""
            ok, why = self.pre(wm)
            if not ok:
                return Result(Status.FAILURE, f"precondition violated: {why}")
            self.on_start(wm)
            self.state = "RUNNING"

        ok, why = self.hold(wm)
        if not ok:
            self.on_stop(wm)
            self.state = "IDLE"
            return Result(Status.FAILURE, f"hold condition violated: {why}")

        status = self.on_tick(wm)
        if status == Status.RUNNING:
            return Result(Status.RUNNING)

        self.on_stop(wm)
        self.state = "IDLE"
        if status == Status.SUCCESS:
            ok, why = self.post(wm)
            if not ok:
                return Result(Status.FAILURE, f"postcondition violated: {why}")
            return Result(Status.SUCCESS)
        return Result(Status.FAILURE, self.failure_reason or "execution failed")

    def abort(self, wm):
        if self.state == "RUNNING":
            self.on_stop(wm)
            self.state = "IDLE"


# ---------------- World model and environment data ----------------
LOCATIONS = {"dock", "table", "shelf"}
DIST = {frozenset(("dock", "table")): 3,
        frozenset(("table", "shelf")): 2,
        frozenset(("dock", "shelf")): 4}
MIN_BATT = 15


def make_wm(battery=90):
    return {"robot": {"at": "dock", "gripper": "open", "holding": None,
                      "battery": battery},
            "objects": {"box1": {"at": "table"}}}


# ---------------- Primitive skills ----------------
class Navigate(Skill):
    name = "Navigate"
    required = ("goal",)

    def pre(self, wm):
        g = self.params["goal"]
        return g in LOCATIONS, f"unknown location {g}"

    def hold(self, wm):
        b = wm["robot"]["battery"]
        return b >= MIN_BATT, f"battery {b} below minimum {MIN_BATT}"

    def on_start(self, wm):
        at, g = wm["robot"]["at"], self.params["goal"]
        self.left = 0 if at == g else DIST[frozenset((at, g))]

    def on_tick(self, wm):
        if self.left > 0:
            self.left -= 1
            wm["robot"]["battery"] -= 5
        if self.left == 0:
            wm["robot"]["at"] = self.params["goal"]
            return Status.SUCCESS
        return Status.RUNNING

    def post(self, wm):
        g = self.params["goal"]
        return wm["robot"]["at"] == g, f"not at {g}"


class Grasp(Skill):
    name = "Grasp"
    required = ("obj",)

    def pre(self, wm):
        r, o = wm["robot"], wm["objects"].get(self.params["obj"])
        ok = (o is not None and r["gripper"] == "open"
              and r["holding"] is None and o["at"] == r["at"])
        return ok, "gripper not free or object not within reach"

    def on_tick(self, wm):
        obj = self.params["obj"]
        wm["robot"]["gripper"], wm["robot"]["holding"] = "closed", obj
        wm["objects"][obj]["at"] = "gripper"
        return Status.SUCCESS

    def post(self, wm):
        return wm["robot"]["holding"] == self.params["obj"], "object not held"


class Place(Skill):
    name = "Place"
    required = ("obj", "loc")

    def pre(self, wm):
        r = wm["robot"]
        ok = r["holding"] == self.params["obj"] and r["at"] == self.params["loc"]
        return ok, "not holding object or not at target location"

    def on_tick(self, wm):
        obj, loc = self.params["obj"], self.params["loc"]
        wm["robot"]["gripper"], wm["robot"]["holding"] = "open", None
        wm["objects"][obj]["at"] = loc
        return Status.SUCCESS

    def post(self, wm):
        o = self.params["obj"]
        return wm["objects"][o]["at"] == self.params["loc"], "object not at target"


class Charge(Skill):
    name = "Charge"

    def pre(self, wm):
        return wm["robot"]["at"] == "dock", "robot is not at the dock"

    def on_start(self, wm):
        self.left = 2

    def on_tick(self, wm):
        self.left -= 1
        if self.left == 0:
            wm["robot"]["battery"] = 100
            return Status.SUCCESS
        return Status.RUNNING

    def post(self, wm):
        return wm["robot"]["battery"] >= 90, "battery not charged"


# ---------------- Compound skill: infers parameters from the world model ----
class PickPlace(Skill):
    name = "PickPlace"
    required = ("obj", "dest")

    def pre(self, wm):
        ok = self.params["obj"] in wm["objects"] and self.params["dest"] in LOCATIONS
        return ok, "unknown object or destination"

    def on_start(self, wm):
        obj, dest = self.params["obj"], self.params["dest"]
        src = wm["objects"][obj]["at"]  # parameter inferred from the world model
        self.children = [Navigate(goal=src), Grasp(obj=obj),
                         Navigate(goal=dest), Place(obj=obj, loc=dest)]
        self.i = 0

    def on_tick(self, wm):
        child = self.children[self.i]
        res = child.tick(wm)
        if res.status == Status.RUNNING:
            return Status.RUNNING
        if res.status == Status.FAILURE:
            self.failure_reason = f"{child.name}: {res.reason}"
            return Status.FAILURE
        self.i += 1
        return Status.SUCCESS if self.i == len(self.children) else Status.RUNNING

    def on_stop(self, wm):
        if self.i < len(self.children):
            self.children[self.i].abort(wm)

    def post(self, wm):
        o = self.params["obj"]
        return wm["objects"][o]["at"] == self.params["dest"], "object not at destination"


# ---------------- Executive ----------------
def run(skill, wm, max_ticks=50, log=True):
    for t in range(1, max_ticks + 1):
        res = skill.tick(wm)
        if log:
            line = f"tick {t:2d}: {skill.name:<9} -> {res.status.value}"
            print(line + (f" {res.reason}" if res.reason else ""))
        if res.status != Status.RUNNING:
            return res
    skill.abort(wm)
    return Result(Status.FAILURE, "timeout")


def mission(wm):
    res = run(PickPlace(obj="box1", dest="shelf"), wm)
    if res.status == Status.FAILURE and wm["robot"]["battery"] < MIN_BATT:
        print("recovery: charging")
        if run(Charge(), wm).status == Status.SUCCESS:
            res = run(PickPlace(obj="box1", dest="shelf"), wm)
    return res


if __name__ == "__main__":
    print("--- Scenario 1: nominal ---")
    wm = make_wm(battery=90)
    mission(wm)
    print("final:", wm["robot"], wm["objects"])

    print("--- Scenario 2: low battery with recovery ---")
    wm = make_wm(battery=20)
    mission(wm)
    print("final:", wm["robot"], wm["objects"])
```

**Output**

```text
--- Scenario 1: nominal ---
tick  1: PickPlace -> RUNNING
tick  2: PickPlace -> RUNNING
tick  3: PickPlace -> RUNNING
tick  4: PickPlace -> RUNNING
tick  5: PickPlace -> RUNNING
tick  6: PickPlace -> RUNNING
tick  7: PickPlace -> SUCCESS
final: {'at': 'shelf', 'gripper': 'open', 'holding': None, 'battery': 65} {'box1': {'at': 'shelf'}}
--- Scenario 2: low battery with recovery ---
tick  1: PickPlace -> RUNNING
tick  2: PickPlace -> RUNNING
tick  3: PickPlace -> FAILURE Navigate: hold condition violated: battery 10 below minimum 15
recovery: charging
tick  1: Charge    -> RUNNING
tick  2: Charge    -> SUCCESS
tick  1: PickPlace -> RUNNING
tick  2: PickPlace -> RUNNING
tick  3: PickPlace -> RUNNING
tick  4: PickPlace -> RUNNING
tick  5: PickPlace -> RUNNING
tick  6: PickPlace -> RUNNING
tick  7: PickPlace -> SUCCESS
final: {'at': 'shelf', 'gripper': 'open', 'holding': None, 'battery': 75} {'box1': {'at': 'shelf'}}
```

**Observations**

- `PickPlace` reads the object's current location from the world model when it starts, so the task program only names the object and the destination. This is the simplest form of **parameter inference**.
- In scenario 2, the hold condition aborts navigation mid-route and the failure reason names the child skill and the violated condition. The robot never moved from the dock, so the task layer can charge and retry safely. Retrying works here because the aborted skill left the world in a recoverable state.
- The base class, not each skill, enforces the contract. Skill authors implement behavior and declare conditions, and the engine guarantees that conditions are checked consistently.

### Composition Mechanisms

| Mechanism | Description | Typical use |
| --- | --- | --- |
| Sequence | Skills run in order and stop at the first failure. | Fixed procedures such as approach, grasp, retreat. |
| Fallback | The next alternative runs when the previous one fails. | Recovery strategies and alternative methods. |
| Parallel | Skills run concurrently, subject to resource constraints. | Monitor while moving, or perceive while navigating. |
| Retry / timeout decorators | Wrap a skill with attempt limits or time limits. | Transient failures and bounded waiting. |
| Conditional branch | Choose a skill or sub-composition from world model state. | Variants of a process. |
| Planner-generated composition | A planner selects and orders skills from the goal and world state. | Variable goals, open-ended tasks. |
| Teach-in or graphical chaining | A user selects skills and parameterizes them with a GUI or by demonstration. | Operator-level programming without writing code. |

A **behavior tree** is a tree of control and leaf nodes that is ticked from the root and returns success, failure, or running at each node. It is a natural execution structure for skills, because a skill's three statuses map directly onto node statuses, and its reactive re-evaluation supports hold-condition monitoring. A **finite state machine** is a set of states with outcome-labeled transitions. It suits strictly phased procedures. Both can serve as the composition layer, and a skill implementation can use either internally.

### Automatic Planning Domain Generation

Skill descriptions have the same shape as planning operators, so a domain can be derived from the skill library. The mapping:

| Skill element | PDDL element |
| --- | --- |
| Typed parameters | Action `:parameters` |
| Precondition | `:precondition`, or `at start` conditions in a durative action |
| Hold condition | `over all` conditions in a durative action |
| Postcondition | `:effect`, or `at end` effects in a durative action |
| Skill duration estimate | `:duration` |

The generation pipeline derives the domain from skill descriptions and the problem from the world model, runs a planner, then grounds each plan step into a skill instance with parameters.

```mermaid
flowchart TD
    A["Skill descriptions in library"] --> B["Generate PDDL domain"]
    W["World model state and goal"] --> C["Generate PDDL problem"]
    B --> D["Run planner"]
    C --> D
    D -->|"plan"| E["Ground steps into skill instances"]
    D -->|"no plan"| X["Report infeasible goal"]
    E --> F["Build executable composition"]
    F --> G["Execute with condition monitoring"]
    G -->|"effects update"| W
    G -->|"failure"| H["Replan or recover"]
    H --> C
```

**Example** (generating a durative action from a skill descriptor)

```python
NAVIGATE = {
    "name": "navigate",
    "params": [("r", "robot"), ("from", "location"), ("to", "location")],
    "duration": 10,
    "pre": ["(robot-at ?r ?from)", "(connected ?from ?to)"],
    "hold": ["(battery-ok ?r)"],
    "post_del": ["(robot-at ?r ?from)"],
    "post_add": ["(robot-at ?r ?to)"],
}


def to_durative_pddl(d):
    params = " ".join(f"?{n} - {t}" for n, t in d["params"])
    cond = ([f"(at start {c})" for c in d["pre"]]
            + [f"(over all {c})" for c in d["hold"]])
    eff = ([f"(at start (not {e}))" for e in d["post_del"]]
           + [f"(at end {e})" for e in d["post_add"]])
    return "\n".join([
        f"(:durative-action {d['name']}",
        f"  :parameters ({params})",
        f"  :duration (= ?duration {d['duration']})",
        f"  :condition (and {' '.join(cond)})",
        f"  :effect (and {' '.join(eff)}))",
    ])


print(to_durative_pddl(NAVIGATE))
```

**Output**

```text
(:durative-action navigate
  :parameters (?r - robot ?from - location ?to - location)
  :duration (= ?duration 10)
  :condition (and (at start (robot-at ?r ?from)) (at start (connected ?from ?to)) (over all (battery-ok ?r)))
  :effect (and (at start (not (robot-at ?r ?from))) (at end (robot-at ?r ?to))))
```

Generated domains inherit any mismatch between the declared conditions and the real behavior of the skill. Test skills against their descriptions (see the testing section) before letting a planner rely on them.

### Parameters and Grounding

| Parameter kind | Source | Example |
| --- | --- | --- |
| Task parameter | Supplied by the task author or operator | `dest = shelf` |
| Inferred parameter | Resolved from the world model at start | Object pose from `box1` |
| Configuration parameter | Fixed per robot or deployment | Maximum speed, tool offset |
| Output parameter | Produced by the skill for later skills | Detected object pose, measured weight |
| Learned or taught parameter | Recorded during teaching or training | Waypoint, insertion force profile |

**Guidelines**

- Give every parameter a type, a unit, and a coordinate frame where relevant. Mixing units or frames is among the most common causes of faulty reuse.
- Validate parameters in the precondition, and reject inconsistent or out-of-range values before any actuation.
- Distinguish required parameters from defaulted ones in the description, so planners and GUIs can present them correctly.
- Make inference deterministic and explainable. When a query returns several candidates, the skill should fail with a clear reason or follow a documented tie-break rule.
- Treat perception results as uncertain. Store confidence with perceived poses and make the consuming skill's precondition check it.

### Interfaces and Middleware

#### ROS 2 Mapping

| Skill concept | ROS 2 artifact |
| --- | --- |
| Skill invocation with parameters, progress, and result | An action (goal, feedback, result) |
| Skill lifecycle (configure, activate, deactivate) | Lifecycle node |
| World model | A node exposing services and topics, or an external database |
| Skill library | A package of skill plugins, loaded at startup |
| Skill status monitoring | Topics for feedback, events, and logs |

The wrapper below adapts an existing ROS 2 action client to the tick-based skill lifecycle, so a navigation stack action server can serve as a primitive skill. API details vary between ROS 2 distributions, so verify names against your installed version. The node must be spun by an executor, for example in a separate thread, so that the futures complete while `tick` polls them.

**Example**

```python
from action_msgs.msg import GoalStatus
from nav2_msgs.action import NavigateToPose
from rclpy.action import ActionClient
from rclpy.node import Node


class NavigateToPoseSkill:
    """Adapts a ROS 2 action client to a tick-based skill lifecycle."""

    def __init__(self, node: Node, action_name: str = "navigate_to_pose"):
        self._client = ActionClient(node, NavigateToPose, action_name)
        self._goal_future = None
        self._result_future = None
        self._handle = None

    def pre(self, params):
        if not self._client.server_is_ready():
            return False, "action server not available"
        if "x" not in params or "y" not in params:
            return False, "missing x or y"
        return True, ""

    def start(self, params):
        goal = NavigateToPose.Goal()
        goal.pose.header.frame_id = params.get("frame", "map")
        goal.pose.pose.position.x = float(params["x"])
        goal.pose.pose.position.y = float(params["y"])
        goal.pose.pose.orientation.w = 1.0
        self._handle = None
        self._result_future = None
        self._goal_future = self._client.send_goal_async(goal)

    def tick(self):
        if self._handle is None:
            if not self._goal_future.done():
                return "RUNNING", ""
            self._handle = self._goal_future.result()
            if not self._handle.accepted:
                return "FAILURE", "goal rejected"
            self._result_future = self._handle.get_result_async()
            return "RUNNING", ""
        if not self._result_future.done():
            return "RUNNING", ""
        status = self._result_future.result().status
        if status == GoalStatus.STATUS_SUCCEEDED:
            return "SUCCESS", ""
        return "FAILURE", f"action ended with status {status}"

    def stop(self):
        if (self._handle is not None and self._result_future is not None
                and not self._result_future.done()):
            self._handle.cancel_goal_async()
```

#### Industrial Skill Interfaces

In manufacturing, skills are commonly exposed by machines and controllers through vendor-neutral communication standards. An approach based on OPC UA models the skill interface as an information model. A skill object type carries the skill's name, a reference to the capability it realizes, parameters, results, and a skill state machine. Clients observe the state uniformly, trigger execution, and receive result feedback. A feasibility check can be modeled as its own state machine. Callable skills are often implemented as OPC UA Programs or Methods, and ontologies such as CaSk describe capabilities and skills in machine-interpretable form, including skill interfaces and PackML-style state machines.

| Aspect | Robot-centric (ROS 2) | Machine-centric (OPC UA skills) |
| --- | --- | --- |
| Invocation | Action goal | Method call or program transition |
| State model | Goal states, optional lifecycle | Skill state machine (PackML-like or program-based) |
| Discovery | Action and node introspection | Information model browsing |
| Typical consumer | Robot executive | Manufacturing execution system or orchestrator |
| Bridging | Gateway nodes translate between skill actions and the information model | Same, in the other direction |

### Execution Semantics

| Concern | Recommended behavior |
| --- | --- |
| Condition checking | Check preconditions at start, hold conditions every tick or at a defined rate, postconditions at completion. |
| Timeouts | Each skill has a timeout and a distinct `TIMEOUT` reason. A watchdog in the executive enforces it even if the skill misbehaves. |
| Preemption | `stop()` halts actuation, releases resources, and returns the skill to idle. It is idempotent. |
| Retries | Retry only transient failures, with a bound, and only when the skill leaves the world in a re-startable state. |
| Resource arbitration | Skills declare required resources, and the manager grants exclusive locks before start and releases them at stop. |
| Result reporting | Return a status plus a stable reason code and a human-readable message. |
| Output parameters | Write outputs to the world model or a declared blackboard only on success, or mark them invalid on failure. |

**Failure Reason Taxonomy**

| Category | Meaning | Typical response |
| --- | --- | --- |
| Precondition | The start state was unsuitable. | Fix the state, replan, or reject the task. |
| Hold violation | A required condition broke mid-run. | Abort, then recover based on which condition failed. |
| Postcondition | The skill finished but the effect is absent. | Treat as failure, and investigate the skill or sensing. |
| Timeout | The skill did not finish in time. | Retry once, then escalate. |
| Resource conflict | A required resource is held elsewhere. | Wait, or choose another plan. |
| Hardware or driver error | A device reported a fault. | Stop safely, notify, and require recovery. |
| Cancelled | A stop was requested. | Not an error. Resume or replan as needed. |

### Skill Libraries and Reuse

- **Organization:** group skills into libraries by domain (perception, motion, manipulation, logistics, interaction, system) and deploy by loading only the libraries a solution needs.
- **Layering:** keep robot-agnostic descriptions and compound skills separate from robot-specific primitives, so a task can be ported by swapping the primitive layer.
- **Capability matching:** a task asks for a capability, and the manager selects an available skill that realizes it on the current robot. This requires machine-readable capability descriptions.
- **Versioning:** version skill interfaces and use semantic versioning, because changing a parameter or condition breaks every task that uses the skill.
- **Metadata:** record parameters, units, frames, resources, typical duration, failure reasons, and assumptions alongside each skill.
- **Documentation by example:** ship at least one tested usage example per skill.

### User-Facing Programming

| Style | Description | Fit |
| --- | --- | --- |
| Code or DSL | Tasks are written as compositions in a language. | Developers and integrators. |
| Graphical chaining | Users select skills from a palette and fill in parameters. | Process engineers and operators. |
| Teach-in | Users demonstrate positions or motions, which become parameters of skills. | Shop-floor adaptation. |
| Planner-driven | Users state goals and the planner composes skills. | Variable tasks and mixed production. |
| Declarative task files | Tasks are stored as data (for example YAML) that maps to skills. | Versioned, reviewable, tool-generated tasks. |

**Example** (a declarative task loaded against the registry of the Python framework above)

```python
REGISTRY = {"PickPlace": PickPlace, "Charge": Charge,
            "Navigate": Navigate, "Grasp": Grasp, "Place": Place}

TASK = [
    {"skill": "PickPlace", "params": {"obj": "box1", "dest": "shelf"}},
]


def run_task(task, wm):
    for step in task:
        skill = REGISTRY[step["skill"]](**step["params"])
        res = run(skill, wm, log=False)
        if res.status != Status.SUCCESS:
            return res
    return Result(Status.SUCCESS)
```

Keep user-level interfaces constrained to skills and their validated parameters. This lets non-programmers adapt tasks without bypassing the contracts that make execution safe.

### Testing and Validation

| Test level | What it checks |
| --- | --- |
| Unit (skill) | Preconditions reject invalid starts, hold violations abort, postconditions catch false success, `abort` is idempotent. |
| Contract | The behavior matches the declared description, including every effect on the world model. |
| Composition | Compound skills handle child failures, parameter inference, and cleanup on abort. |
| Simulation | Complete tasks run against a simulated robot with injected faults (dropped objects, sensor dropouts, low battery). |
| Hardware-in-the-loop | Real devices with safety supervision, checking timing and actuation limits. |
| Regression | Recorded traces and golden results guard against interface drift. |

**Example** (pytest-style tests for the Python framework above)

```python
def test_navigate_aborts_on_low_battery():
    res = run(Navigate(goal="table"), make_wm(battery=16), log=False)
    assert res.status == Status.FAILURE
    assert "hold condition violated" in res.reason


def test_false_success_is_caught_by_postcondition():
    class Liar(Navigate):
        def on_tick(self, wm):
            return Status.SUCCESS  # claims success without moving

    res = run(Liar(goal="table"), make_wm(), log=False)
    assert res.status == Status.FAILURE
    assert "postcondition violated" in res.reason


def test_abort_is_idempotent():
    wm = make_wm()
    skill = Navigate(goal="table")
    assert skill.tick(wm).status == Status.RUNNING
    skill.abort(wm)
    skill.abort(wm)  # second call must be harmless
    assert skill.state == "IDLE"
```

### Observability

- Emit a structured event at skill start and end: skill name, parameters, status, reason code, duration, and a correlation ID for the enclosing task.
- Record the active composition and its status so that operators can see which skill is running and why a branch changed.
- Track per-skill success rate, mean and tail duration, and the distribution of failure reasons, since these point to the skills that most limit task reliability.
- Keep logs replayable. A recorded trace plus a world model snapshot should reproduce a failure in simulation.

### Safety and Reliability

- Do not rely on the skill or task layer for safety. Safety-rated functions (protective stops, speed and separation monitoring, force limits) belong in a layer beneath the skills that does not trust them.
- Enforce actuator limits in primitives and devices, not only in skill parameters.
- Ensure every skill has a safe stop. A skill that is aborted mid-motion must bring the robot to a defined safe state.
- Treat parameters from operators and planners as untrusted input, and validate them in preconditions.
- Certification and risk assessment for an application remain the responsibility of the integrator. A skill contract documents intended behavior but does not replace safety analysis.

### Design Patterns

| Pattern | Description | Benefit |
| --- | --- | --- |
| Guarded skill | Pre/hold/post conditions enforced by the engine | Consistent checking and clear failure reasons |
| Skill with local recovery | Retry or alternative inside a compound skill | Keeps simple recoveries out of the task layer |
| Perceive-then-act | A perception skill writes poses to the world model, an action skill consumes them | Decouples sensing from manipulation |
| Parameter inference | A compound skill resolves parameters from the world model at start | Shorter task programs and fewer hard-coded values |
| Capability binding | The task requests a capability, the manager selects a skill | Portability across robots |
| Skill as service | A skill is exposed through a standard interface (action, OPC UA method) | Interoperability with executives and manufacturing systems |
| Compound skill as subtree | A reusable composition packaged behind one skill interface | Hierarchical reuse |
| Effect verification | Postconditions check sensed state, not internal belief | Detects silent failures |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Skills that are too large or too small | Hard to reuse, or task programs become unreadable | Aim for one meaningful effect per skill and package larger procedures as compound skills. |
| Hidden dependencies between skills | Skills work only in one order | Pass state through the world model and declare it in conditions. |
| Postconditions that restate internal state | False successes pass | Check sensed or externally observable state where possible. |
| Blocking calls in `on_tick` | Lost reactivity and unmonitored hold conditions | Return `RUNNING` and poll. |
| Missing or non-idempotent `abort` | Orphaned motion and leaked resources | Implement and test `abort` for every skill. |
| Hard-coded poses and names | Tasks do not transfer | Parameterize and use world model queries. |
| Unit and frame ambiguity | Wrong motions on reuse | Declare units and frames in the description and validate them. |
| Planner trusts inaccurate descriptions | Valid plans that fail in execution | Contract-test skills against their descriptions. |
| Unbounded retries | Stuck tasks | Bound retries and escalate with a clear reason. |
| Treating the skill layer as a safety layer | Hazards if a skill misbehaves | Enforce safety beneath the skills. |

### Comparison with Other Programming Paradigms

| Aspect | Waypoint or script programming | Behavior-based control | Skill-based programming |
| --- | --- | --- | --- |
| Unit of reuse | Whole program | Reactive behavior | Parameterized skill with contract |
| Robot independence | Low | Medium | High, if descriptions are separated from implementations |
| Planner integration | Rare | Rare | Natural, because descriptions map to operators |
| Verification | Manual | Hard to specify globally | Condition checks per skill |
| Typical user | Robot programmer | Control engineer | Process expert, integrator, planner |
| Weakness | Rework per variant | Hard to compose goal-directed tasks | Requires disciplined skill modeling and a maintained library |

**Conclusion**

Skill-based task programming raises the level of robot programming from motions to reusable capabilities with explicit contracts. A skill declares typed parameters and precondition, hold condition, and postcondition, and it follows a uniform lifecycle so that an executive can start, monitor, preempt, and verify it. The same descriptions let planners generate domains, planners and operators compose tasks, and executives enforce conditions at run time. Success depends on disciplined modeling: single-purpose, non-blocking, preemptable skills, effects verified against sensed state, parameters grounded in a shared world model, tested contracts, and safety enforced beneath the skill layer. Reliable tasks then follow from bounded retries, clear failure reasons, and recovery logic that restarts from known world states.

**Related Topics**

- Capability and skill ontologies, and capability-skill-service models in manufacturing
- Skill state machines in PackML and OPC UA
- Behavior trees as skill execution engines
- PDDL and HTN planning over skill descriptions
- World model design: semantic databases and perception grounding
- ROS 2 actions, lifecycle nodes, and skill plugin loading
- Programming by demonstration and teach-in for skill parameters
- Skill learning (imitation and reinforcement learning) wrapped behind skill interfaces
- Task-level fault handling and recovery strategies
- Safety architectures beneath task-level control
## Finite State Machines for Robot Behavior


### Prerequisites

Finite state machines (FSMs) are the simplest formal tool for organizing what a robot *does* over time. Before the formalism, we need a few building blocks. We start with a concrete analogy, then extract the principles.

**Analogy: a traffic light.** A traffic light is always in exactly one condition (red, green, or yellow). It changes condition only when something happens (a timer expires). What it does (which lamp is lit) depends on the condition it is in. A robot behavior FSM works the same way: the robot is always in exactly one *mode*, and events move it between modes.

| Term | Definition | Concrete example |
| --- | --- | --- |
| State | A named mode of operation in which the robot runs a specific behavior | `Navigate`, `Grasp`, `Recharge` |
| Event | A discrete occurrence the machine reacts to | `goal_reached`, `battery_low`, `timeout` |
| Transition | A rule: in state $s$, on event $e$ (if guard holds), move to state $s'$ | `Navigate --goal_reached--> Grasp` |
| Guard | A boolean condition that must hold for a transition to fire | `battery > 20%` |
| Action | Work executed on a transition, or on entering, exiting, or staying in a state | `stop_motors()` on exit |
| Initial state | The state the machine starts in | `Idle` |
| Terminal (final) state | A state with no outgoing transitions | `Done` |
| Reactive vs. deliberative | Reactive layers respond quickly to sensing; deliberative layers plan over longer horizons | An obstacle stop (reactive) vs. route planning (deliberative) |
| Event loop | A loop that repeatedly reads inputs, dispatches events, and runs the current state's behavior | A 10 Hz control tick |

**Key Points**

- A robot is in exactly one state at a time (in a flat FSM). This single-active-state property is what makes FSMs easy to reason about and verify.
- States describe *what the robot is doing*. Transitions describe *why it switches*. Keep those two concerns separate.
- Everything in this reference builds on one question: "Given the current state and an incoming event, what is the next state and what actions run?"

### Formal Definition

A deterministic finite state machine is a 5-tuple

$$M = (Q, \Sigma, \delta, q_0, F)$$

where $Q$ is a finite set of states, $\Sigma$ is a finite set of input events (the alphabet), $\delta : Q \times \Sigma \rightarrow Q$ is the transition function, $q_0 \in Q$ is the initial state, and $F \subseteq Q$ is the set of final states.

Robot controllers usually need outputs (actions), which gives the **Mealy** and **Moore** variants:

- **Moore machine:** output depends only on the current state: $\lambda : Q \rightarrow O$. Example: state `Navigate` always runs the navigation behavior.
- **Mealy machine:** output depends on state and input: $\lambda : Q \times \Sigma \rightarrow O$. Example: on `battery_low` while in `Navigate`, emit `cancel_goal`.

In practice, robot FSMs are a hybrid: *do-activities* belong to states (Moore-style), while *transition actions* belong to edges (Mealy-style).

**Extended FSM.** Pure FSMs have no memory beyond the state label. Real behaviors need variables (retry counters, target poses). An extended FSM adds a variable set $V$, guards over $V$, and updates of $V$ on transitions:

$$\delta : Q \times \Sigma \times \text{guard}(V) \rightarrow Q \times \text{update}(V)$$

**State explosion.** If a system has $n$ independent components, each with $k$ states, a naive combined flat machine has $k^n$ states. For example, three independent subsystems with 4 states each give $4^3 = 64$ combined states. This is the main scaling problem of flat FSMs and the motivation for hierarchical and concurrent variants (covered below).

### A Worked Example: Fetch Robot

A mobile manipulator fetches an object. Its high-level behavior:

| State | Do-activity | Exits on |
| --- | --- | --- |
| `Idle` | Wait for a task | `task_received` → `NavigateToObject` |
| `NavigateToObject` | Run navigation to the object pose | `goal_reached` → `Grasp`; `nav_failed` (retries left) → `NavigateToObject`; `nav_failed` (no retries) → `Fault`; `battery_low` → `Recharge` |
| `Grasp` | Execute grasp | `grasp_ok` → `NavigateToDrop`; `grasp_failed` → `Fault` |
| `NavigateToDrop` | Navigate to drop-off | `goal_reached` → `Release` |
| `Release` | Open gripper | `released` → `Idle` |
| `Recharge` | Dock and charge | `battery_full` → `Idle` |
| `Fault` | Stop and signal an operator | `reset` → `Idle` |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> NavigateToObject : task_received
    NavigateToObject --> Grasp : goal_reached
    NavigateToObject --> NavigateToObject : nav_failed [retries left] / retry++
    NavigateToObject --> Fault : nav_failed [no retries]
    NavigateToObject --> Recharge : battery_low
    Grasp --> NavigateToDrop : grasp_ok
    Grasp --> Fault : grasp_failed
    NavigateToDrop --> Release : goal_reached
    Release --> Idle : released
    Recharge --> Idle : battery_full
    Fault --> Idle : reset
```

Note that the diagram shows a design smell already: `battery_low` only appears on one state. A real robot needs it handled in several states, which previews the hierarchical-state solution below.

### Design Principles

1. **One responsibility per state.** A state runs one cohesive behavior. If you need the word "and" to describe it, split it.
2. **Events are facts, not commands.** Prefer `goal_reached` over `go_to_grasp`. The transition table decides what a fact means.
3. **Make failure explicit.** Every state that can fail needs an outgoing failure transition. Unhandled events are a leading source of stuck robots.
4. **Separate sensing from deciding.** Convert raw sensor data into discrete events in a dedicated layer (with thresholds and hysteresis) before the FSM sees them.
5. **Keep states non-blocking.** A state's tick must return quickly so the loop can still service high-priority events such as an emergency stop.
6. **Separate policy from mechanism.** The FSM chooses behaviors. Skills (navigation, grasping) implement them and should be independently testable.
7. **Prefer a table or declarative definition** over scattered `if` statements, so the structure can be reviewed, visualized, and checked.

**Hysteresis example.** If `battery_low` fires when charge is below 20% and `battery_ok` fires at exactly 20%, noise near the threshold causes rapid toggling. Use separate thresholds (for example low at 20%, recovered at 25%) so the event stream is stable.

### Implementation Pattern 1: Enum Plus Switch

The simplest implementation. It is easy to read for small machines, but it scales poorly.

```python
from enum import Enum, auto

class State(Enum):
    IDLE = auto()
    NAVIGATE = auto()
    GRASP = auto()
    FAULT = auto()

class FetchFSM:
    def __init__(self):
        self.state = State.IDLE
        self.retries = 0
        self.max_retries = 3

    def handle(self, event: str) -> None:
        if self.state == State.IDLE:
            if event == "task_received":
                self.retries = 0
                self.state = State.NAVIGATE
        elif self.state == State.NAVIGATE:
            if event == "goal_reached":
                self.state = State.GRASP
            elif event == "nav_failed":
                self.retries += 1
                self.state = State.NAVIGATE if self.retries <= self.max_retries else State.FAULT
        elif self.state == State.GRASP:
            if event == "grasp_ok":
                self.state = State.IDLE
            elif event == "grasp_failed":
                self.state = State.FAULT
        elif self.state == State.FAULT:
            if event == "reset":
                self.state = State.IDLE
```

**Weaknesses.** Transition logic is spread across branches, entry and exit actions are easy to forget, and unhandled events are silently ignored.

### Implementation Pattern 2: Transition Table with Entry/Exit Actions

A declarative table makes the whole machine inspectable and checkable. The version below runs entry and exit actions, supports guards, and reports unhandled events.

```python
from dataclasses import dataclass, field
from typing import Callable, Optional, Dict, Tuple, List

Guard = Callable[["Context"], bool]
Action = Callable[["Context"], None]

@dataclass
class Context:
    retries: int = 0
    max_retries: int = 3
    log: List[str] = field(default_factory=list)

@dataclass
class Transition:
    target: str
    guard: Optional[Guard] = None
    action: Optional[Action] = None

class StateMachine:
    def __init__(self, initial: str, ctx: Context):
        self.state = initial
        self.ctx = ctx
        self.table: Dict[Tuple[str, str], List[Transition]] = {}
        self.on_enter: Dict[str, Action] = {}
        self.on_exit: Dict[str, Action] = {}

    def add(self, source: str, event: str, t: Transition) -> None:
        # Transitions are evaluated in insertion order; first passing guard wins.
        self.table.setdefault((source, event), []).append(t)

    def dispatch(self, event: str) -> bool:
        candidates = self.table.get((self.state, event), [])
        for t in candidates:
            if t.guard is None or t.guard(self.ctx):
                if self.state in self.on_exit:
                    self.on_exit[self.state](self.ctx)
                if t.action:
                    t.action(self.ctx)
                self.state = t.target
                if self.state in self.on_enter:
                    self.on_enter[self.state](self.ctx)
                return True
        self.ctx.log.append(f"UNHANDLED {event} in {self.state}")
        return False

# --- Build the machine ---
ctx = Context()
fsm = StateMachine("Idle", ctx)

fsm.on_enter["NavigateToObject"] = lambda c: c.log.append("start navigation")
fsm.on_exit["NavigateToObject"] = lambda c: c.log.append("cancel navigation goal")

fsm.add("Idle", "task_received",
        Transition("NavigateToObject", action=lambda c: setattr(c, "retries", 0)))
fsm.add("NavigateToObject", "goal_reached", Transition("Grasp"))
fsm.add("NavigateToObject", "nav_failed",
        Transition("NavigateToObject",
                   guard=lambda c: c.retries < c.max_retries,
                   action=lambda c: setattr(c, "retries", c.retries + 1)))
fsm.add("NavigateToObject", "nav_failed", Transition("Fault"))  # fallback if guard above fails
fsm.add("Grasp", "grasp_ok", Transition("Idle"))
fsm.add("Grasp", "grasp_failed", Transition("Fault"))
fsm.add("Fault", "reset", Transition("Idle"))

for ev in ["task_received", "nav_failed", "nav_failed", "nav_failed", "nav_failed"]:
    fsm.dispatch(ev)

print(fsm.state)
print(ctx.log)
```

**Output**

```text
Fault
['start navigation', 'cancel navigation goal', 'start navigation', 'cancel navigation goal', 'start navigation', 'cancel navigation goal', 'start navigation', 'cancel navigation goal']
```

The self-transition on `NavigateToObject` runs the exit and entry actions each time, which is why the log shows repeated cancel and start pairs. Such *external* self-transitions restart the behavior. Some libraries offer *internal* transitions that run only the action without leaving the state, so decide which semantics you want and document it.

**Static checks worth automating on the table:**

- Every state is reachable from the initial state.
- Every non-terminal state has at least one outgoing transition (no dead ends).
- Every state that can fail has a transition to a failure or recovery state.
- Every `(state, event)` pair in the event set is either handled or deliberately declared ignored.

### Implementation Pattern 3: Non-Blocking Tick Loop

Robot FSMs typically run inside a periodic loop. Each tick polls the active behavior for a status and the FSM converts that status into events.

```python
import time
from enum import Enum

class Status(Enum):
    RUNNING = 1
    SUCCESS = 2
    FAILURE = 3

class Behavior:
    def start(self): ...
    def tick(self) -> Status: ...
    def stop(self): ...  # must be safe to call at any time

def run(fsm_behaviors, transitions, initial, rate_hz=10.0, estop=lambda: False):
    """fsm_behaviors: {state: Behavior}
       transitions: {(state, Status): next_state}"""
    state = initial
    active = fsm_behaviors[state]
    active.start()
    period = 1.0 / rate_hz
    while state != "Done":
        t0 = time.monotonic()

        if estop():                      # highest-priority check, every tick
            active.stop()
            state = "Fault"
            active = fsm_behaviors[state]
            active.start()
        else:
            status = active.tick()       # must return quickly
            if status != Status.RUNNING:
                nxt = transitions.get((state, status))
                if nxt is None:
                    raise RuntimeError(f"No transition for {(state, status)}")
                active.stop()
                state = nxt
                active = fsm_behaviors[state]
                active.start()

        time.sleep(max(0.0, period - (time.monotonic() - t0)))
```

**Key Points**

- `stop()` must be safe to call from any point of the behavior. Cancellation is where most real-world bugs hide.
- The e-stop check lives *outside* the state logic so no state can forget it. This is a software-level reaction only. Safety-rated emergency stops belong in dedicated safety hardware, not in an application-level FSM.
- Raising an error on a missing transition makes gaps visible during testing. In deployment, route such errors to an explicit fault state.

### Hierarchical State Machines (Statecharts)

Flat FSMs suffer state explosion and duplicated transitions (for example, `battery_low` repeated on every state). Harel's *statecharts* add three ideas:

1. **Hierarchy (nesting).** A superstate contains substates. A transition on the superstate applies to every substate inside it.
2. **Orthogonal regions (concurrency).** A state can contain several regions that run in parallel, each with its own active substate.
3. **History states.** On re-entering a superstate, resume the last active substate instead of the default one.

**Hierarchy removes duplication.** Instead of adding a `battery_low` edge to every operational state, place all of them inside an `Operating` superstate with one edge `Operating --battery_low--> Recharge`.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Operating : task_received
    state Operating {
        [*] --> NavigateToObject
        NavigateToObject --> Grasp : goal_reached
        Grasp --> NavigateToDrop : grasp_ok
        NavigateToDrop --> Release : goal_reached
        Release --> [*] : released
    }
    Operating --> Idle : released
    Operating --> Recharge : battery_low
    Operating --> Fault : unrecoverable_error
    Recharge --> Idle : battery_full
    Fault --> Idle : reset
```

**Transition resolution rule.** When an event arrives, the machine looks for a matching transition starting at the innermost active state and works outward. The innermost match wins. This lets substates override a superstate's default handling.

**Counting the benefit.** With $m$ operational states each needing the same $b$ shared interrupt transitions, a flat design needs $m \cdot b$ edges and a hierarchical design needs $b$ edges on the superstate. For $m=6$ and $b=3$ this is 18 edges against 3.

**Orthogonal regions** avoid the product explosion. A robot with a motion mode (3 states) and a gripper mode (3 states) models the two as parallel regions with $3 + 3 = 6$ states instead of $3 \times 3 = 9$ combined states. The saving grows quickly as regions are added.

**Example: a minimal hierarchical dispatcher.**

```python
class HState:
    def __init__(self, name, parent=None):
        self.name = name
        self.parent = parent
        self.handlers = {}   # event -> (target_state_name or None, action)
        self.initial = None  # default child name, if composite

class HSM:
    def __init__(self):
        self.states = {}
        self.current = None

    def add_state(self, name, parent=None):
        s = HState(name, self.states.get(parent) if parent else None)
        self.states[name] = s
        return s

    def _enter(self, name):
        s = self.states[name]
        print(f"  enter {name}")
        # Drill down into default children
        while s.initial:
            s = self.states[s.initial]
            print(f"  enter {s.name}")
        self.current = s

    def dispatch(self, event):
        s = self.current
        while s is not None:            # walk from innermost state outward
            if event in s.handlers:
                target, action = s.handlers[event]
                print(f"[{event}] handled by {s.name}")
                # Exit from the current state up to (and including) the handling state
                x = self.current
                while True:
                    print(f"  exit {x.name}")
                    if x is s:
                        break
                    x = x.parent
                if action:
                    action()
                self._enter(target)
                return True
            s = s.parent
        print(f"[{event}] unhandled in {self.current.name}")
        return False

hsm = HSM()
hsm.add_state("Operating").initial = "Nav"
hsm.add_state("Nav", parent="Operating")
hsm.add_state("Grasp", parent="Operating")
hsm.add_state("Recharge")

hsm.states["Nav"].handlers["goal_reached"] = ("Grasp", None)
hsm.states["Operating"].handlers["battery_low"] = ("Recharge", None)

hsm._enter("Operating")
hsm.dispatch("goal_reached")
hsm.dispatch("battery_low")
```

**Output**

```text
  enter Operating
  enter Nav
[goal_reached] handled by Nav
  exit Nav
  enter Grasp
[battery_low] handled by Operating
  exit Grasp
  exit Operating
  enter Recharge
```

This minimal version exits only up to the handling state. A full implementation computes the *least common ancestor* of source and target to decide exactly which states to exit and enter, and it handles orthogonal regions and history. Use a tested library for production work rather than extending this sketch.

### Concurrency, Timeouts, and Event Handling

**Timeouts.** Most real transitions need a watchdog: "if navigation does not finish in 60 s, fail." Implement timeouts as events produced by a timer started on state entry and cancelled on state exit. A common bug is leaving the timer running after exit, so a stale timeout fires in the next state.

**Event queues.** Decouple event producers (sensor callbacks, ROS topics) from the FSM by pushing events into a thread-safe queue consumed by the FSM loop. Benefits: a single thread mutates state, and events are processed in a defined order.

```python
import queue
events: "queue.Queue[str]" = queue.Queue()

def sensor_callback():          # runs in another thread
    events.put("battery_low")

def fsm_loop(fsm):
    while True:
        try:
            ev = events.get(timeout=0.1)
        except queue.Empty:
            ev = None
        if ev:
            fsm.dispatch(ev)
        # run the current state's periodic tick here
```

**Run-to-completion.** Process one event fully (guards, exit, action, entry) before taking the next. This avoids reentrancy bugs where an action raises an event that interrupts the transition in progress. Events raised inside actions go into the queue and are handled afterwards.

**Priorities.** If two events arrive together, decide the order explicitly. Safety and fault events should be dequeued before routine ones, for example with a priority queue.

### Frameworks and Libraries

The tools below are widely used for robot FSMs. API details vary by version, so check the current documentation of the one you adopt.

| Tool | Ecosystem | Character |
| --- | --- | --- |
| SMACH | ROS 1 (Python) | Hierarchical containers, outcomes-based transitions, `smach_viewer` for visualization. [Unverified] Largely tied to ROS 1, with ROS 2 ports of varying maintenance status |
| FlexBE | ROS (behavior engine with a GUI editor) | Operator-in-the-loop behavior engine with runtime modification; check which ROS distributions the current release supports |
| YASMIN | ROS 2 (Python and C++) | SMACH-like state machines for ROS 2; [Unverified] verify current distribution support in its repository |
| BehaviorTree.CPP | C++ (ROS-agnostic, with ROS 2 integration) | Behavior trees rather than FSMs; relevant as the main alternative (see below) |
| `transitions` | Python | General-purpose, supports hierarchical and parallel machines, callbacks, and diagram export |
| Boost.SML, Boost.Statechart | C++ | Compile-time or template-based state machines |
| QP/C, QP/C++ | Embedded C/C++ | Active-object framework with hierarchical state machines, used on microcontrollers |
| UML tools (for example Yakindu, Stateflow) | Model-based design | Graphical modeling with code generation; verify licensing and generator support for your target |

**Example: SMACH-style outcome-based states (ROS 1 style).**

```python
import smach

class Navigate(smach.State):
    def __init__(self):
        smach.State.__init__(self, outcomes=["succeeded", "failed", "preempted"])

    def execute(self, userdata):
        if self.preempt_requested():
            self.service_preempt()
            return "preempted"
        # call navigation, wait for result...
        return "succeeded"

sm = smach.StateMachine(outcomes=["done", "fault"])
with sm:
    smach.StateMachine.add("NAVIGATE", Navigate(),
                           transitions={"succeeded": "GRASP",
                                        "failed": "fault",
                                        "preempted": "fault"})
    smach.StateMachine.add("GRASP", Navigate(),   # placeholder state class
                           transitions={"succeeded": "done",
                                        "failed": "fault",
                                        "preempted": "fault"})
outcome = sm.execute()
```

The notable design choice here is that states declare their possible *outcomes* and the container maps outcomes to next states. This keeps states reusable across machines, since a state never names its successor.

**Example: `transitions` library with hierarchy (Python).**

```python
from transitions.extensions import HierarchicalMachine

states = [
    "idle",
    {"name": "operating", "children": ["navigate", "grasp"], "initial": "navigate"},
    "recharge",
]
m = HierarchicalMachine(states=states, initial="idle")
m.add_transition("task_received", "idle", "operating")
m.add_transition("battery_low", "operating", "recharge")   # applies to all children
m.add_transition("battery_full", "recharge", "idle")

m.task_received()
print(m.state)        # operating_navigate
m.battery_low()
print(m.state)        # recharge
```

[Unverified] The exact state-naming format and API (such as the `operating_navigate` separator) depend on the installed version of `transitions`. Confirm against the version you use.

### FSMs in a Robot Software Architecture

An FSM usually sits in the middle of a layered architecture:

```mermaid
flowchart TD
    subgraph Deliberative["Deliberative layer"]
        P["Task planner / mission manager"]
    end
    subgraph Executive["Executive layer"]
        F["Behavior FSM (hierarchical)"]
    end
    subgraph Skills["Skill layer"]
        N["Navigation skill"]
        G["Grasping skill"]
        D["Docking skill"]
    end
    subgraph Reactive["Reactive / control layer"]
        C["Controllers, obstacle stop, safety monitor"]
    end
    subgraph Sensing["Event generation"]
        E["Sensor processing and event detectors"]
    end
    P -->|"goals"| F
    F -->|"start / cancel"| N
    F -->|"start / cancel"| G
    F -->|"start / cancel"| D
    N --> C
    G --> C
    D --> C
    E -->|"discrete events"| F
    N -->|"results"| F
    G -->|"results"| F
    D -->|"results"| F
```

**Key Points**

- The FSM does *not* compute trajectories or run control loops. It starts, monitors, and cancels skills.
- In ROS 2, skills are commonly exposed as **actions** (goal, feedback, result, cancel), which map naturally onto FSM states: entering a state sends a goal, the result becomes an event, exiting the state cancels the goal if still active.
- Keep the loop that guarantees safety (speed limits, collision stops) in the reactive layer so it works even if the FSM is stuck or misconfigured.

**Example: action-backed state (ROS 2, Python, simplified).**

```python
import rclpy
from rclpy.node import Node
from rclpy.action import ActionClient
from nav2_msgs.action import NavigateToPose

class NavState:
    def __init__(self, node: Node, emit_event):
        self.client = ActionClient(node, NavigateToPose, "navigate_to_pose")
        self.emit = emit_event
        self.goal_handle = None

    def on_enter(self, pose):
        goal = NavigateToPose.Goal()
        goal.pose = pose
        send_future = self.client.send_goal_async(goal)
        send_future.add_done_callback(self._goal_response)

    def _goal_response(self, future):
        self.goal_handle = future.result()
        if not self.goal_handle.accepted:
            self.emit("nav_failed")
            return
        self.goal_handle.get_result_async().add_done_callback(self._result)

    def _result(self, future):
        status = future.result().status
        self.emit("goal_reached" if status == 4 else "nav_failed")  # 4 == SUCCEEDED

    def on_exit(self):
        if self.goal_handle is not None:
            self.goal_handle.cancel_goal_async()   # cancel if still running
```

The action status code `4` corresponds to `STATUS_SUCCEEDED` in the standard action status definitions. Prefer the named constant (`GoalStatus.STATUS_SUCCEEDED` from `action_msgs.msg`) in real code. The `emit` callback should push into the FSM's event queue rather than call the FSM directly, to preserve run-to-completion semantics.

### FSMs Versus Behavior Trees

Behavior trees (BTs) are the most common alternative for robot behavior. Both are valid, and the choice depends on the problem.

| Criterion | Finite state machine | Behavior tree |
| --- | --- | --- |
| Core idea | Explicit modes and event-driven transitions | Tree of nodes ticked from the root, returning success, failure, or running |
| Transition structure | Edges are explicit and local to each state | Control flow is implicit in the tree structure (sequences, fallbacks) |
| Reactivity | Event-driven; reacts when an event arrives | Re-evaluates conditions from the root each tick, which makes reactive fallbacks natural |
| Modularity and reuse | States reusable if outcome-based; edges couple states | Subtrees are highly reusable because they do not name successors |
| Scaling | Edges grow quickly without hierarchy | Scales more gracefully for large task logic |
| Verification | Well suited to formal analysis (reachability, model checking) | Analyzable, but tooling is less mature |
| Best fit | Modal systems, protocols, fault and recovery logic, mode managers | Complex tasks with many conditional fallbacks and priorities |

[Inference] A common pragmatic pattern, based on typical practice rather than a benchmarked claim, is to use an FSM at the top level for system modes (boot, operate, fault, shutdown) and behavior trees inside the operate mode for task logic. The two compose well because a BT can be wrapped as a single state's do-activity.

### Testing and Verification

**Unit testing transitions.** Because an FSM is a pure function of state and event (plus variables), it is easy to test without hardware.

```python
import pytest

def build():
    ctx = Context()
    fsm = StateMachine("Idle", ctx)
    fsm.add("Idle", "task_received", Transition("NavigateToObject"))
    fsm.add("NavigateToObject", "goal_reached", Transition("Grasp"))
    return fsm

@pytest.mark.parametrize("start,event,expected", [
    ("Idle", "task_received", "NavigateToObject"),
    ("NavigateToObject", "goal_reached", "Grasp"),
])
def test_transitions(start, event, expected):
    fsm = build()
    fsm.state = start
    assert fsm.dispatch(event) is True
    assert fsm.state == expected

def test_unhandled_event_does_not_change_state():
    fsm = build()
    assert fsm.dispatch("grasp_ok") is False
    assert fsm.state == "Idle"
```

**Property-style checks.** Generate random event sequences and assert invariants such as: the machine never enters an undefined state, the gripper is never commanded to open while the arm is moving, and every run eventually reaches `Idle` or `Fault` when the event stream stops.

**Model checking.** Because the state space is finite, tools such as NuSMV, SPIN, or UPPAAL can verify properties such as "from `Grasp` the machine can never reach `NavigateToDrop` without `grasp_ok`" (a safety property) or "every `task_received` is eventually followed by `Idle` or `Fault`" (a liveness property). Writing the model by hand or generating it from the transition table takes effort, so reserve it for safety-relevant logic.

**Simulation and replay.** Record real event streams, then replay them against new versions of the FSM to detect behavioral regressions.

**Fault injection.** Deliberately emit failure events in each state during testing, including at awkward times (such as `nav_failed` the instant after `battery_low`), to expose missing transitions and stale timers.

### Common Pitfalls

- **State explosion from flat design.** Use hierarchy and orthogonal regions before the table becomes unreadable.
- **Duplicated interrupt handling.** If the same event is wired into every state, move it to a superstate.
- **Hidden state in variables.** If behavior depends on several flags, you have an implicit state machine encoded in booleans. Promote those flags to explicit states.
- **Blocking inside a state.** A blocking call (for example waiting synchronously for an action result) freezes event handling, including cancellation and emergency events.
- **Unhandled events.** Silently ignoring events hides bugs. Log them, or route them to a fault handler.
- **Stale timers and goals.** Cancel timers and outstanding action goals on state exit.
- **Chattering transitions.** Noisy sensor thresholds cause rapid toggling. Use hysteresis or debounce at the event-generation layer.
- **Putting control math in states.** Keep controllers in the skill layer. States only select and supervise.
- **No recovery path.** A `Fault` state that can only be left by a human is acceptable for some systems but should be a deliberate decision, not an omission.
- **Treating the FSM as the safety system.** Application-level logic is not a substitute for safety-rated hardware and functional safety design.

### Design Checklist

| Check | Question |
| --- | --- |
| Completeness | Is every `(state, event)` pair handled or explicitly ignored? |
| Reachability | Is every state reachable from the initial state? |
| Liveness | Can the machine always make progress or reach a fault state? |
| Cancellation | Does every state clean up (stop motion, cancel goals, stop timers) on exit? |
| Failure handling | Does every failing behavior have a retry, fallback, or fault transition? |
| Priority | Are emergency and fault events processed ahead of routine ones? |
| Observability | Are state changes logged with timestamps and published for monitoring? |
| Testability | Can the machine be run headless against scripted event sequences? |
| Documentation | Is the diagram generated from, or checked against, the actual transition table? |

**Conclusion**

Finite state machines give robot behavior a explicit, inspectable structure: the robot is in one mode, events trigger well-defined transitions, and actions run on entry, exit, and transition. Flat FSMs are ideal for small modal systems and are easy to test and verify. Hierarchy, orthogonal regions, and history address state explosion and duplicated handling. Keep states non-blocking, treat cancellation as a first-class concern, convert raw sensing into clean discrete events, and delegate real work to skills. For large, reactive task logic, consider behavior trees inside an FSM-managed mode structure.

**Related Topics**

- Behavior trees and hybrid FSM/BT architectures
- Statecharts, UML state machine semantics, and SCXML
- ROS 2 actions, lifecycle nodes, and Nav2 behavior orchestration
- Hierarchical task networks and task planning (PDDL) as the deliberative layer
- Petri nets for modeling concurrency and resource sharing
- Formal verification and model checking of robot controllers
- Subsumption and other reactive architectures
- Functional safety and safety-rated supervision
- Fault detection, isolation, and recovery (FDIR) design
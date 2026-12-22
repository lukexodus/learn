## Hierarchical State Machines


### Prerequisites

A hierarchical state machine (HSM) extends the ordinary finite state machine so that states can contain other states. Before the hierarchy, we need the flat machine it grows out of. We start with a concrete analogy, then extract the principles.

**Analogy: a company org chart.** A company policy such as "everyone leaves the building during a fire alarm" is written once at the company level, not separately for every employee. A department can override that policy for its own staff (the fire marshals stay). An HSM works the same way: a rule attached to a parent state applies to every child inside it, and a child can override the parent's rule.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Finite state machine (FSM) | A model in which a system is in exactly one state at a time and events trigger transitions between states | A traffic light cycling red, green, yellow |
| State | A named mode of operation | `Navigate`, `Grasp`, `Recharge` |
| Event | A discrete occurrence the machine reacts to | `goal_reached`, `battery_low` |
| Transition | A rule: in state $s$, on event $e$ (if a guard holds), move to $s'$ and run an action | `Navigate --goal_reached--> Grasp` |
| Guard | A boolean condition that must hold for a transition to fire | `retries < 3` |
| Entry / exit action | Code that runs when a state is entered or left | `stop_motors()` on exit |
| State explosion | Growth of the number of states or edges as independent concerns are combined | 3 independent components with 4 states each give $4^3 = 64$ combined states |
| Event queue | A buffer that holds incoming events so the machine handles them one at a time | A thread-safe queue fed by sensor callbacks |

**Key Points**

- A flat FSM has exactly one active state. An HSM has one active *path* of states from an outermost state down to an innermost (leaf) state.
- Hierarchy answers two scaling problems of flat FSMs: duplicated transitions (the same interrupt wired into many states) and state explosion (combined states for independent concerns).
- The formal source of these ideas is David Harel's *statecharts* (1987). UML state machines are a widely used descendant. Exact semantics differ slightly between formalisms and libraries, so consult the documentation of the one you adopt.

### The Problem Hierarchy Solves

Consider a mobile manipulator with six operational states: `NavigateToObject`, `Grasp`, `Lift`, `NavigateToDrop`, `Release`, `Retract`. Three events (`battery_low`, `estop`, `unrecoverable_error`) must interrupt every one of these states.

In a flat FSM, each of the 6 states needs 3 interrupt edges:

$$E_{flat} = m \cdot b = 6 \times 3 = 18 \text{ edges}$$

where $m$ is the number of operational states and $b$ is the number of shared interrupts. In an HSM, the six states live inside one `Operating` superstate, and the three interrupts attach to it once:

$$E_{hier} = b = 3 \text{ edges}$$

The saving is not only fewer lines. It removes a class of bugs: with 18 hand-written edges, forgetting one leaves a state that ignores the emergency event. With the superstate, the rule cannot be forgotten for any current or future substate.

### Core Concepts

#### Composite and Leaf States

- A **composite (super) state** contains one or more substates.
- A **leaf (simple) state** contains none.
- The **active configuration** is the chain of active states from the top level down to one leaf. If the machine is in `Operating.Grasp`, then both `Operating` and `Grasp` are active.

#### Initial Substate

Every composite state declares a default child. Entering the composite (without naming a specific descendant) enters that default, recursively, until a leaf is reached.

#### Event Dispatch: Innermost First

When an event arrives, the machine searches for a handler starting at the active leaf and works outward through its ancestors. The first state that has a matching (and enabled) transition handles the event.

- If a leaf handles it, the leaf's rule is used (this is *overriding* the parent's behavior).
- If the leaf does not handle it, the parent is asked, then the grandparent, and so on.
- If no state on the path handles it, the event is unhandled (a design decision: ignore, log, or fault).

This is the mechanism behind the org-chart analogy.

#### Least Common Ancestor (LCA) and Exit/Entry Order

When a transition crosses state boundaries, the machine must decide which states to leave and which to enter. The rule:

1. Find the **least common ancestor** of the source and target states.
2. **Exit** states from the active leaf up to, but not including, the LCA (innermost first).
3. Run the transition **action**.
4. **Enter** states from just below the LCA down to the target (outermost first), then drill into default children if the target is composite.

**Example.** Source `Operating.Grasp`, target `Recharge` (a sibling of `Operating` under the root).

- LCA is the root.
- Exit order: `Grasp`, then `Operating`.
- Action runs.
- Entry order: `Recharge`.

**Example.** Source `Operating.Grasp`, target `Operating.NavigateToDrop`.

- LCA is `Operating`.
- Exit order: `Grasp` only. `Operating` stays active, so its entry and exit actions do not run.
- Entry order: `NavigateToDrop`.

This is why cleanup placed in `Operating`'s exit action runs only when the whole operating mode is left, not on every internal step.

#### External, Local, and Internal Transitions

These three differ in what happens to the source state when the target is inside or equal to it. Terminology and defaults vary between tools, so check your library.

| Kind | Behavior | Typical use |
| --- | --- | --- |
| External | Exits the source state and re-enters the target, even when the target is the source or a descendant | Restart a behavior (cancel and resend a navigation goal) |
| Local | A transition from a composite to one of its own substates that does not exit the composite | Switch substate without disturbing the parent |
| Internal | Runs an action without any exit or entry | Count retries, update a variable |

#### History States

A **history pseudo-state** remembers which substate of a composite was last active, so re-entering the composite resumes there instead of the default child.

- **Shallow history** remembers only the last active direct child.
- **Deep history** remembers the last active leaf at any depth.

**Example.** The robot is in `Operating.Grasp` when `battery_low` sends it to `Recharge`. After `battery_full`, a transition into `Operating` via its history state returns to `Grasp` rather than restarting at `NavigateToObject`. Whether resuming is *safe* is a design question: a half-finished grasp may need re-verification, so history is often combined with an explicit "re-check" substate.

### Orthogonal Regions (Concurrency)

An **orthogonal composite state** contains two or more **regions** that run in parallel. Each region has its own active substate, so the active configuration becomes a tree rather than a single path.

**State-count saving.** Suppose a robot has a motion mode (3 states) and a gripper mode (3 states).

- Flat product machine: $3 \times 3 = 9$ states.
- Two orthogonal regions: $3 + 3 = 6$ states.

For $r$ regions with $k$ states each, the flat count is $k^r$ and the orthogonal count is $r \cdot k$. For $r=4$, $k=4$ this is 256 against 16.

```mermaid
stateDiagram-v2
    [*] --> Operating
    state Operating {
        [*] --> Motion
        state Motion {
            [*] --> Stopped
            Stopped --> Moving : move_cmd
            Moving --> Stopped : arrived
            Moving --> Blocked : obstacle
            Blocked --> Moving : clear
        }
        --
        [*] --> Gripper
        state Gripper {
            [*] --> Open
            Open --> Closing : close_cmd
            Closing --> Holding : contact
            Holding --> Open : release_cmd
        }
    }
```

**Design caution.** Truly independent regions are rare. Regions usually need to synchronize (for example, do not close the gripper while the arm is still moving). Options:

- **Guards that read the other region's state.** Simple, but couples the regions.
- **Events sent between regions.** Preserves encapsulation, but ordering must be defined.
- **A coordinating parent state.** Moves the shared rule up one level.

Support for orthogonal regions varies widely between libraries, and some do not implement it at all. [Unverified] Verify support, and the execution order of regions, in your chosen tool before relying on them.

### Run-to-Completion Semantics

HSMs are normally specified with **run-to-completion (RTC)** processing: one event is handled entirely (guard evaluation, exit actions, transition action, entry actions) before the next event is taken from the queue.

Reasons:

- It avoids reentrancy, where an action raises an event that interrupts the transition currently in progress.
- State is always consistent between events.
- It makes behavior deterministic for a given event sequence.

Events generated inside actions are placed in the queue and processed afterward. Actions must therefore be short and non-blocking, because a slow action delays every other event, including emergency events.

### Worked Example: Fetch Robot as an HSM

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> Idle : self_test_ok
    Boot --> Fault : self_test_failed
    Idle --> Operating : task_received
    state Operating {
        [*] --> NavigateToObject
        NavigateToObject --> Grasp : goal_reached
        NavigateToObject --> NavigateToObject : nav_failed [retries left] / retry++
        Grasp --> NavigateToDrop : grasp_ok
        NavigateToDrop --> Release : goal_reached
        Release --> [*] : released
    }
    Operating --> Idle : released
    Operating --> Recharge : battery_low
    Operating --> Fault : unrecoverable_error
    Operating --> Fault : nav_failed [no retries]
    Recharge --> Idle : battery_full
    Fault --> Idle : reset
```

Observations:

- `battery_low`, `unrecoverable_error` and `estop` are written once on `Operating`.
- The retry self-transition is an external self-transition on `NavigateToObject`, so it restarts the navigation behavior each time.
- `Operating`'s exit action can stop the base and cancel any outstanding action goal for every exit path, including faults.

### Implementation Pattern 1: Hierarchical Table-Driven Dispatcher

The implementation below computes the least common ancestor, so it runs exit and entry actions in the correct order. It is a teaching implementation: it supports hierarchy, guards, transition actions, entry/exit actions, an event queue with run-to-completion, and unhandled-event reporting. It does not implement orthogonal regions or history.

```python
from __future__ import annotations
from collections import deque
from dataclasses import dataclass, field
from typing import Callable, Deque, Dict, List, Optional

Guard = Callable[["Ctx"], bool]
Action = Callable[["Ctx"], None]

@dataclass
class Ctx:
    retries: int = 0
    max_retries: int = 2
    log: List[str] = field(default_factory=list)

@dataclass
class Edge:
    target: str
    guard: Optional[Guard] = None
    action: Optional[Action] = None

class State:
    def __init__(self, name: str, parent: Optional["State"] = None,
                 initial: Optional[str] = None):
        self.name = name
        self.parent = parent
        self.initial = initial                 # default child name if composite
        self.on_enter: Optional[Action] = None
        self.on_exit: Optional[Action] = None
        self.edges: Dict[str, List[Edge]] = {}

    def path_to_root(self) -> List["State"]:
        s, out = self, []
        while s is not None:
            out.append(s)
            s = s.parent
        return out                              # [self, parent, ..., root]

class HSM:
    def __init__(self, ctx: Ctx):
        self.ctx = ctx
        self.states: Dict[str, State] = {}
        self.current: Optional[State] = None
        self.queue: Deque[str] = deque()
        self._running = False

    # ---- construction ----
    def add_state(self, name, parent=None, initial=None) -> State:
        p = self.states[parent] if parent else None
        s = State(name, p, initial)
        self.states[name] = s
        return s

    def add_edge(self, source, event, target, guard=None, action=None):
        self.states[source].edges.setdefault(event, []).append(
            Edge(target, guard, action))

    # ---- helpers ----
    def _lca(self, a: State, b: State) -> Optional[State]:
        ancestors_a = {id(s) for s in a.path_to_root()}
        for s in b.path_to_root():
            if id(s) in ancestors_a:
                return s
        return None

    def _drill(self, s: State) -> State:
        while s.initial:
            s = self.states[s.initial]
            self._enter_one(s)
        return s

    def _enter_one(self, s: State):
        self.ctx.log.append(f"enter {s.name}")
        if s.on_enter:
            s.on_enter(self.ctx)

    def _exit_one(self, s: State):
        self.ctx.log.append(f"exit {s.name}")
        if s.on_exit:
            s.on_exit(self.ctx)

    # ---- lifecycle ----
    def start(self, name: str):
        target = self.states[name]
        chain = list(reversed(target.path_to_root()))   # root ... target
        for s in chain:
            self._enter_one(s)
        self.current = self._drill(target)

    def post(self, event: str):
        """Thread-safety note: guard this with a lock if called from other threads."""
        self.queue.append(event)
        if not self._running:
            self._run()

    def _run(self):
        self._running = True
        try:
            while self.queue:
                self._dispatch(self.queue.popleft())
        finally:
            self._running = False

    def _dispatch(self, event: str):
        # Search innermost -> outermost for an enabled transition.
        for handler in self.current.path_to_root():
            for edge in handler.edges.get(event, []):
                if edge.guard is None or edge.guard(self.ctx):
                    self._take(handler, edge)
                    return
        self.ctx.log.append(f"UNHANDLED {event} in {self.current.name}")

    def _take(self, handler: State, edge: Edge):
        target = self.states[edge.target]
        # External semantics: if target is handler or inside it, the handler is exited and re-entered.
        lca = self._lca(handler, target)
        if lca is handler or lca is target:
            lca = handler.parent            # external transition: step above the handler

        # 1) Exit from the active leaf up to (not including) the LCA
        s = self.current
        while s is not lca:
            self._exit_one(s)
            s = s.parent
        # 2) Transition action
        if edge.action:
            edge.action(self.ctx)
        # 3) Enter from just below the LCA down to the target
        down = []
        s = target
        while s is not lca:
            down.append(s)
            s = s.parent
        for s in reversed(down):
            self._enter_one(s)
        # 4) Drill into defaults if target is composite
        self.current = self._drill(target)

# ---- Build the fetch-robot HSM ----
ctx = Ctx()
m = HSM(ctx)
m.add_state("Root", initial="Idle")
m.add_state("Idle", parent="Root")
m.add_state("Operating", parent="Root", initial="NavigateToObject")
m.add_state("NavigateToObject", parent="Operating")
m.add_state("Grasp", parent="Operating")
m.add_state("Recharge", parent="Root")
m.add_state("Fault", parent="Root")

m.states["Operating"].on_exit = lambda c: c.log.append("  (cleanup: stop base, cancel goals)")

m.add_edge("Idle", "task_received", "Operating",
           action=lambda c: setattr(c, "retries", 0))
m.add_edge("NavigateToObject", "goal_reached", "Grasp")
m.add_edge("NavigateToObject", "nav_failed", "NavigateToObject",
           guard=lambda c: c.retries < c.max_retries,
           action=lambda c: setattr(c, "retries", c.retries + 1))
m.add_edge("NavigateToObject", "nav_failed", "Fault")      # fallback when guard fails
m.add_edge("Operating", "battery_low", "Recharge")          # written once for all substates
m.add_edge("Recharge", "battery_full", "Idle")
m.add_edge("Fault", "reset", "Idle")

m.start("Root")
for ev in ["task_received", "goal_reached", "battery_low", "battery_full"]:
    m.post(ev)
print("state:", m.current.name)
print("\n".join(ctx.log))
```

**Output**

```text
state: Idle
enter Root
enter Idle
exit Idle
enter Operating
enter NavigateToObject
exit NavigateToObject
enter Grasp
exit Grasp
exit Operating
  (cleanup: stop base, cancel goals)
enter Recharge
exit Recharge
enter Idle
```

**Key Points**

- `battery_low` is defined only on `Operating` but fires from `Grasp`, because the dispatcher walks outward from the leaf.
- The exit order on `battery_low` is `Grasp`, then `Operating`, then the `Operating` cleanup action runs once as part of leaving it.
- The first `nav_failed` edge has a guard and the second is a fallback. Edges for the same event are tried in insertion order, so ordering is part of the design and must be documented. Some tools instead require guards to be mutually exclusive.
- Because the active-state search stops at the first enabled transition, a child's edge overrides a parent's edge for the same event.

### Implementation Pattern 2: State Pattern in C++ (Hierarchical Dispatch via Parent Chain)

In embedded or real-time code, an HSM is often written with a handler function per state that either returns "handled" or delegates to its parent.

```cpp
#include <cstdio>

enum class Sig { TaskReceived, GoalReached, BatteryLow, BatteryFull, Reset };
enum class Result { Handled, Transition, Unhandled };

struct Hsm;
using Handler = Result (*)(Hsm&, Sig);

struct StateDef {
  const char* name;
  const StateDef* parent;
  Handler handler;
};

struct Hsm {
  const StateDef* current;
  const StateDef* pending;   // set by a handler when it requests a transition
};

extern const StateDef kRoot, kIdle, kOperating, kNavigate, kGrasp, kRecharge;

Result rootH(Hsm&, Sig)      { return Result::Unhandled; }
Result idleH(Hsm& h, Sig s)  {
  if (s == Sig::TaskReceived) { h.pending = &kNavigate; return Result::Transition; }
  return Result::Unhandled;
}
Result operatingH(Hsm& h, Sig s) {
  if (s == Sig::BatteryLow)   { h.pending = &kRecharge; return Result::Transition; }
  return Result::Unhandled;
}
Result navigateH(Hsm& h, Sig s) {
  if (s == Sig::GoalReached)  { h.pending = &kGrasp; return Result::Transition; }
  return Result::Unhandled;       // delegates BatteryLow upward to operatingH
}
Result graspH(Hsm&, Sig)     { return Result::Unhandled; }
Result rechargeH(Hsm& h, Sig s) {
  if (s == Sig::BatteryFull)  { h.pending = &kIdle; return Result::Transition; }
  return Result::Unhandled;
}

const StateDef kRoot      {"Root",      nullptr,     rootH};
const StateDef kIdle      {"Idle",      &kRoot,      idleH};
const StateDef kOperating {"Operating", &kRoot,      operatingH};
const StateDef kNavigate  {"Navigate",  &kOperating, navigateH};
const StateDef kGrasp     {"Grasp",     &kOperating, graspH};
const StateDef kRecharge  {"Recharge",  &kRoot,      rechargeH};

void dispatch(Hsm& h, Sig s) {
  // Walk from the active state toward the root until some handler claims the event.
  for (const StateDef* st = h.current; st != nullptr; st = st->parent) {
    if (st->handler(h, s) == Result::Transition) {
      // A production version would compute the LCA and run exit/entry actions here.
      std::printf("%s -> %s\n", h.current->name, h.pending->name);
      h.current = h.pending;
      return;
    }
  }
  std::printf("unhandled in %s\n", h.current->name);
}

int main() {
  Hsm h{&kIdle, nullptr};
  dispatch(h, Sig::TaskReceived);
  dispatch(h, Sig::GoalReached);
  dispatch(h, Sig::BatteryLow);
  dispatch(h, Sig::BatteryFull);
}
```

**Output**

```text
Idle -> Navigate
Navigate -> Grasp
Grasp -> Recharge
Recharge -> Idle
```

The notable idea is that "unhandled" means "ask my parent." This is the same dispatch rule as the Python version, expressed in the style used by embedded statechart frameworks. Entry and exit hooks, the LCA computation, and run-to-completion queuing are omitted for brevity. In production, use a tested framework rather than extending this sketch.

### Implementation Pattern 3: Using a Library (Python `transitions`)

The `transitions` library offers hierarchical machines. [Unverified] The exact state-name separator, callback names, and parallel-state support depend on the installed version. Confirm against its documentation.

```python
from transitions.extensions import HierarchicalMachine

states = [
    "idle",
    {"name": "operating",
     "children": ["navigate", "grasp"],
     "initial": "navigate"},
    "recharge",
]

m = HierarchicalMachine(states=states, initial="idle")
m.add_transition("task_received", "idle", "operating")
m.add_transition("goal_reached", "operating_navigate", "operating_grasp")
m.add_transition("battery_low", "operating", "recharge")   # parent-level source
m.add_transition("battery_full", "recharge", "idle")

m.task_received()
m.goal_reached()
m.battery_low()
print(m.state)
```

The central point is that `battery_low` is declared with the parent as its source. Whether that source applies to every substate, and how it is spelled, is version-dependent behavior, so test it.

### Mapping HSMs to Robot Architectures

HSMs typically sit in the **executive layer** between deliberative planning and skill execution.

```mermaid
flowchart TD
    subgraph Deliberative["Deliberative layer"]
        P["Mission planner"]
    end
    subgraph Executive["Executive layer: HSM"]
        T["Top-level modes: Boot, Idle, Operating, Recharge, Fault"]
        T --> O["Operating: task sequencing"]
        O --> S1["Navigate"]
        O --> S2["Grasp"]
        O --> S3["Release"]
    end
    subgraph Skills["Skill layer"]
        K1["Navigation action server"]
        K2["Grasp action server"]
        K3["Gripper controller"]
    end
    subgraph Reactive["Reactive and safety layer"]
        R["Obstacle stop, speed limits, safety monitor"]
    end
    P -->|"goals"| T
    S1 -->|"send goal / cancel"| K1
    S2 -->|"send goal / cancel"| K2
    S3 -->|"send goal / cancel"| K3
    K1 --> R
    K2 --> R
    K3 --> R
    R -->|"events: estop, fault"| T
```

**Common layered use of hierarchy:**

| Level | Typical content | Event scope |
| --- | --- | --- |
| Top | System modes: Boot, Operating, Recharge, Fault, Shutdown | Power, faults, operator commands |
| Middle | Task phases inside a mode | Task-level success and failure |
| Leaf | A single skill invocation | Skill result: succeeded, failed, canceled |

**Interrupt placement rule.** Put each interrupt at the *lowest* level that still covers every state it must preempt. An emergency stop belongs near the top. A "retry grasp" rule belongs on the grasp-phase superstate.

**ROS 2 mapping.**

- A leaf state's entry action sends an action goal. The action result is converted into an event, and the state's exit action cancels the goal if it is still active.
- Convert callbacks into events pushed onto the machine's queue instead of calling the machine from the callback thread, to preserve run-to-completion.
- Managed (lifecycle) nodes already implement a small flat state machine for node lifecycle. A task-level HSM complements that machine and does not replace it.

### Design Guidelines

1. **Group by shared reaction.** Put states under a superstate when they share the same response to an event, not merely because they are conceptually related.
2. **Keep depth shallow.** [Inference] Three or four levels covers most robot behaviors in practice, and deeper nesting tends to make dispatch paths hard to reason about. This is a rule of thumb, not a measured limit.
3. **Place cleanup on the superstate's exit.** This guarantees cleanup on every exit path.
4. **Make overriding deliberate.** If a child overrides a parent's event rule, comment it. Silent overrides are a common source of surprise.
5. **Prefer explicit initial substates.** Always declare the default child of a composite state.
6. **Use history sparingly.** Resuming after an interruption can be unsafe if the world changed. Pair history with a re-validation step.
7. **Make guard ordering explicit.** Either require mutually exclusive guards or document the evaluation order.
8. **Handle every event deliberately.** At the top state, add a catch-all that logs or routes to fault handling.
9. **Hysteresis and debouncing at the event source.** Convert noisy sensing into clean discrete events before the HSM sees it.
10. **Keep actions short.** Long work belongs in skills, not in entry or exit actions.

### Hierarchical State Machines Versus Alternatives

| Criterion | Flat FSM | Hierarchical SM | Behavior tree |
| --- | --- | --- | --- |
| Shared interrupts | Duplicated per state | Written once on a superstate | Handled by fallback and condition nodes near the root |
| Concurrency | Product explosion | Orthogonal regions (tool-dependent) | Parallel nodes |
| Reuse of parts | Low | Moderate, as substates can be moved with their parent | High, since subtrees do not name successors |
| Formal verification | Straightforward | Feasible by flattening to an equivalent FSM, with a possibly large state space | Less mature tooling |
| Strength | Small modal systems | Mode management, fault and recovery logic | Large reactive task logic |

[Inference] A common pattern, based on general practice and not a benchmark, is an HSM for system modes with a behavior tree inside the `Operating` mode for task logic. A behavior tree can be wrapped as a leaf state's do-activity.

### Testing and Verification

**Transition tests.** Test each `(state, event)` pair, including inherited ones.

```python
import pytest

def build():
    c = Ctx()
    machine = HSM(c)
    machine.add_state("Root", initial="Idle")
    machine.add_state("Idle", parent="Root")
    machine.add_state("Operating", parent="Root", initial="Nav")
    machine.add_state("Nav", parent="Operating")
    machine.add_state("Grasp", parent="Operating")
    machine.add_state("Recharge", parent="Root")
    machine.add_edge("Nav", "goal_reached", "Grasp")
    machine.add_edge("Operating", "battery_low", "Recharge")
    machine.start("Root")
    return machine

@pytest.mark.parametrize("path,expected", [
    (["goal_reached"], "Grasp"),
])
def test_basic(path, expected):
    machine = build()
    machine.current = machine.states["Nav"]
    for e in path:
        machine.post(e)
    assert machine.current.name == expected

@pytest.mark.parametrize("leaf", ["Nav", "Grasp"])
def test_inherited_interrupt(leaf):
    machine = build()
    machine.current = machine.states[leaf]
    machine.post("battery_low")
    assert machine.current.name == "Recharge"      # the superstate rule applies to every substate
```

**Exit/entry order tests.** Assert the exact log of exit and entry events for transitions that cross multiple levels. Order bugs are the most common HSM defects.

**Checks to automate on the model:**

- Every composite state declares an initial substate.
- Every state is reachable from the initial state.
- No transition targets a nonexistent state.
- No non-terminal leaf is a dead end.
- Every `(leaf, event)` pair is either handled somewhere on its ancestor path or declared ignored.

**Flattening and model checking.** An HSM with finite depth and regions can be flattened to an equivalent flat FSM, and then analyzed with model checkers such as NuSMV, SPIN, or UPPAAL. This allows checks such as "from any state under `Operating`, `estop` leads to `Fault`" (a safety property). The flattened machine can be much larger than the hierarchical source, so reserve this for safety-relevant logic.

**Fault injection.** Fire interrupts at awkward moments (for example `battery_low` during a state's entry action, or during a retry transition) and verify that cleanup runs exactly once.

### Common Pitfalls

- **Wrong LCA handling.** Exiting or entering too many or too few states, which runs cleanup at the wrong time or skips it.
- **Confusing external and internal self-transitions.** An external self-transition restarts the behavior and runs exit and entry actions. An internal one does not.
- **Ambiguous guard order.** Two enabled transitions for one event with undocumented priority.
- **History resuming into an unsafe state.** The world may have changed while the robot was interrupted.
- **Blocking actions.** A blocking entry action prevents the queue from being served, which delays emergency events.
- **Cross-region coupling.** Orthogonal regions that read each other's state become hidden coupling.
- **Stale timers and goals.** Timers started on entry must be cancelled on exit of the *owning* state, and action goals must be canceled in the exit action.
- **Over-nesting.** A hierarchy built from conceptual categories instead of shared reactions becomes harder to read than the flat machine.
- **Treating the HSM as the safety system.** Application-level logic does not replace safety-rated hardware and functional safety design.
- **Assuming all tools share semantics.** Statechart implementations differ in transition priority, region execution order, and history behavior. Read the documentation of the tool you choose.

### Design Checklist

| Check | Question |
| --- | --- |
| Hierarchy | Does each superstate group states that genuinely share a reaction? |
| Initial states | Does every composite state declare a default child? |
| Interrupt placement | Is each interrupt attached at the lowest level covering all states it must preempt? |
| Overrides | Are child overrides of parent rules deliberate and documented? |
| Cleanup | Does every state that starts something (motion, timers, goals) stop it on exit? |
| Semantics | Are external, local, and internal transitions chosen on purpose? |
| History | Is resuming after interruption safe, or does it need re-validation? |
| Guards | Are guards mutually exclusive, or is evaluation order documented? |
| Run-to-completion | Are events queued and processed one at a time, with short non-blocking actions? |
| Observability | Are the full active state path and every transition logged with timestamps? |

**Conclusion**

Hierarchical state machines keep the explicit, inspectable behavior of finite state machines while avoiding their two main scaling problems. Nesting lets shared reactions be written once on a superstate and overridden where needed, and orthogonal regions replace multiplicative state counts with additive ones. The essential mechanics are innermost-first event dispatch, least-common-ancestor exit and entry ordering, and run-to-completion event processing. Use hierarchy to group states by shared reaction, keep actions short, place cleanup on the superstate's exit, and verify exit and entry order with tests. Because tools differ in semantics, confirm transition priority, region ordering, and history behavior in the framework you adopt.

**Related Topics**

- Statecharts, UML state machine semantics, and SCXML
- Orthogonal regions and inter-region synchronization patterns
- History states and safe resumption after interruption
- Behavior trees and hybrid HSM/BT architectures
- ROS 2 actions, lifecycle nodes, and Nav2 behavior orchestration
- Active-object frameworks and embedded HSM implementations
- Model checking of hierarchical machines
- Fault detection, isolation, and recovery (FDIR) design
- Functional safety and safety-rated supervision
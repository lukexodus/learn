## State Machines and Statecharts


### Overview

A **state machine** models a system as a finite set of *states*, a set of *events* (inputs), and *transitions* that move the system from one state to another in response to events. It is a behavioral model: it answers "what does the system do, given its history and the event that just arrived?" A **statechart** is Harel's extension of the flat state machine. It adds hierarchy (nested states), orthogonality (concurrent regions), broadcast communication, and history. These make large reactive systems tractable.

In robotics and automation, state machines appear everywhere: robot operating modes, safety supervisors, motor drive control, task sequencing, communication protocols, PLC sequences, and device lifecycles. They are a core artifact of Model-Based Engineering because the same model can be reviewed by domain experts, simulated, formally verified, and used to generate code.

**Key Points**

- A state machine is *reactive*: it is driven by events and runs indefinitely rather than computing a single result and terminating.
- Flat machines suffer from **state explosion**. Statecharts mitigate this through hierarchy and concurrency.
- Semantics matter: run-to-completion processing, event queuing, and transition priority determine behavior, and these vary between formalisms (UML, SCXML, Stateflow, Harel's original). Behavior may vary between tools, so consult each tool's documented semantics.
- Explicit state models make safety properties such as "an e-stop always leads to a safe state" checkable.

### Formal Foundations

#### Finite State Machines

A deterministic finite state machine (FSM) is defined as a tuple:

$$M = (Q, \Sigma, \delta, q_0, F)$$

where:

- $Q$ is a finite set of states,
- $\Sigma$ is a finite input alphabet (events),
- $\delta: Q \times \Sigma \to Q$ is the transition function,
- $q_0 \in Q$ is the initial state,
- $F \subseteq Q$ is the (optional) set of accepting or final states.

For *controllers*, output is added, giving two classic variants:

| Variant | Output function | Output depends on | Typical use |
| --- | --- | --- | --- |
| **Moore machine** | $\lambda: Q \to \Gamma$ | State only | Mode indicators, actuator enable flags |
| **Mealy machine** | $\lambda: Q \times \Sigma \to \Gamma$ | State and input event | Reactive commands, protocol responses |

Moore outputs are stable during a state's lifetime and easy to reason about. Mealy machines typically need fewer states but react to input glitches more directly.

#### Extended State Machines

Pure FSMs encode all memory in $Q$. Real systems need numeric data such as retry counters, distances, and timers. An **extended state machine** adds a set of variables $V$ (the *extended state*), guards $g(V, e)$ evaluated on transitions, and actions that update $V$:

$$\delta: Q \times \Sigma \times \text{Guard}(V) \to Q \times \text{Action}(V)$$

Extended state machines keep the diagram small (a counter variable instead of ten near-identical states) at the cost of making exhaustive analysis harder, because the reachable configuration space is $|Q| \times |\text{dom}(V)|$.

#### The State Explosion Problem

If a system consists of $n$ independent components, where component $i$ has $k_i$ states, a flat FSM must represent the Cartesian product:

$$|Q_{flat}| = \prod_{i=1}^{n} k_i$$

A statechart with orthogonal regions represents the same behavior with roughly:

$$|Q_{statechart}| = \sum_{i=1}^{n} k_i$$

For example, a mobile manipulator with 5 independent subsystems of 4 states each requires $4^5 = 1024$ flat states versus $5 \times 4 = 20$ region states.

### Harel Statecharts

David Harel introduced statecharts in 1987 ("Statecharts: A Visual Formalism for Complex Systems") as "state machines + depth + orthogonality + broadcast communication". The key constructs are described below.

#### Hierarchy (Composite States)

A **composite state** (OR-state) contains substates, and exactly one substate is active at a time. When a composite state is active, so is exactly one of its children. Hierarchy provides two benefits:

1. **Shared behavior (group transitions):** A transition defined on a parent applies to all children. A single `estop` transition on an `Operational` state replaces one `estop` arrow per child.
2. **Abstraction:** The overview diagram shows only top-level modes. Detail is revealed by zooming in.

Transition resolution follows an *innermost-first* rule. The active leaf state gets the first chance to handle an event, and unhandled events bubble up to ancestors. A child can therefore override its parent's behavior.

#### Orthogonal Regions (Concurrency)

An **orthogonal state** (AND-state) has two or more *regions*, each with its own active substate. All regions are active simultaneously when the parent is active. The complete system state is the tuple of active states across all regions, a *configuration*.

#### Entry, Exit, and Transition Actions

| Action kind | When it runs | Typical robotics use |
| --- | --- | --- |
| **Entry** | On entering a state | Enable motor driver, start a timer, publish a mode change |
| **Exit** | On leaving a state | Disable actuator, cancel timers, release resources |
| **Transition action** | While taking a transition (between exit and entry) | Log the event, send an acknowledgment |
| **Internal transition** | Handles an event without exit or entry | Update a sensor reading while remaining in state |
| **Do / activity** | While a state is active | Periodic control loop (implementation-defined) |

For an external transition, the order is: exit actions (innermost to outermost) → transition action → entry actions (outermost to innermost).

#### History Pseudostates

A **history pseudostate** lets a composite state remember its last active substate:

- **Shallow history (H):** remembers the last active direct child.
- **Deep history (H*):** remembers the full nested configuration.

Example: After a temporary `Paused` interruption, a robot resumes in whichever navigation substate it was in rather than restarting from the initial substate.

#### Other Pseudostates and Constructs

- **Initial pseudostate:** the default entry substate of a region.
- **Final state:** signals completion of a region or composite state and can trigger a *completion transition*.
- **Choice:** a dynamic branch where guards are evaluated when the branch is reached.
- **Junction:** a static branch that merges or splits transition paths.
- **Fork / Join:** enter or synchronize multiple orthogonal regions.
- **Deferred events:** events held in a queue until the machine reaches a state that can handle them.
- **Time events:** transitions triggered by timeouts, such as `after(5s)`.

### Execution Semantics

#### Run-to-Completion (RTC)

Most modern statechart formalisms (including UML state machines and SCXML) process one event at a time and complete all resulting transitions and actions before dequeuing the next event. This provides:

- **Atomicity:** no other event interrupts a transition's action sequence.
- **Determinism:** given a configuration and an event sequence, the outcome is reproducible (assuming deterministic guards and no concurrency conflicts).
- **Simple reasoning:** entry, exit, and transition actions do not need to be reentrant with respect to the machine itself.

The corollary is that actions must be short and non-blocking. A blocking call inside an action stalls the whole machine and every event behind it.

#### Transition Selection and Priority

1. Start from the active leaf state(s).
2. Find enabled transitions, meaning those whose event matches and whose guard evaluates to true.
3. If an enabled transition exists on a state, it takes priority over enabled transitions on that state's ancestors (innermost wins).
4. If no transition is enabled in a state, check its parent, then continue upward.
5. If none is found, the event is discarded (the UML default) or handled by a policy you define, such as logging or raising an error.

For orthogonal regions, each region independently selects a transition for the same event. If transitions in different regions conflict (for example, both exit the same ancestor), the formalism defines conflict resolution. This varies between tools and should be checked in the tool documentation.

#### External, Local, and Internal Transitions

- **External:** exits the source state (and re-enters the target), even for self-transitions. Entry and exit actions run.
- **Local** (UML): when the target is a substate of the source, the source is not exited.
- **Internal:** never leaves the state. No entry or exit actions run.

#### Semantic Variants

Harel's original formulation used a *synchrony hypothesis* with zero-time micro-steps. UML uses RTC with an event queue. Stateflow, SCXML, and STATEMATE each differ in conflict resolution, event broadcast ordering, and treatment of internally generated events. Models are therefore not automatically portable between tools. [Inference] A model validated in one tool may behave differently after import into another, so revalidate after any migration.

### Statechart Diagrams

#### Hierarchical Robot Mode Statechart

The following diagram shows a hierarchical robot-mode statechart. The `estop` transition is defined once on the `Operational` composite state and applies to all of its substates.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="sans-serif" font-size="13">
<text x="20" y="26" font-size="15" font-weight="bold" fill="currentColor">Robot Mode Statechart (svg_diagram)</text>
<circle cx="35" cy="132" r="6" fill="currentColor" />
<line x1="41" y1="132" x2="68" y2="132" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="70" y="108" width="110" height="48" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="137" text-anchor="middle" fill="currentColor">Idle</text>
<line x1="180" y1="132" x2="258" y2="132" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="219" y="124" text-anchor="middle" font-size="11" fill="currentColor">start</text>
<rect x="260" y="60" width="330" height="190" rx="14" fill="none" stroke="currentColor" stroke-width="1.8" />
<text x="275" y="82" font-weight="bold" fill="currentColor">Operational</text>
<circle cx="282" cy="146" r="5" fill="currentColor" />
<line x1="287" y1="146" x2="298" y2="146" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="300" y="122" width="90" height="48" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="345" y="151" text-anchor="middle" fill="currentColor">Navigating</text>
<rect x="470" y="122" width="90" height="48" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="515" y="151" text-anchor="middle" fill="currentColor">Avoiding</text>
<line x1="390" y1="134" x2="468" y2="134" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="429" y="128" text-anchor="middle" font-size="11" fill="currentColor">obstacle</text>
<line x1="468" y1="158" x2="392" y2="158" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="429" y="174" text-anchor="middle" font-size="11" fill="currentColor">clear</text>
<rect x="290" y="310" width="110" height="48" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="345" y="339" text-anchor="middle" fill="currentColor">Fault</text>
<line x1="345" y1="250" x2="345" y2="308" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="353" y="284" font-size="11" fill="currentColor">estop (group transition)</text>
<polyline points="290,334 125,334 125,158" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="205" y="326" text-anchor="middle" font-size="11" fill="currentColor">reset</text>
</svg>

#### Concurrent Regions

The diagram below shows orthogonal regions for a mobile manipulator, with locomotion and gripper behavior evolving independently while both are subject to a shared `estop`.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Active : enable
    state Active {
        [*] --> Stopped
        Stopped --> Driving : cmd_vel
        Driving --> Stopped : cmd_zero
        --
        [*] --> GripperOpen
        GripperOpen --> GripperClosed : grasp
        GripperClosed --> GripperOpen : release
    }
    Active --> Fault : estop
    Fault --> Idle : reset
```

### Implementation Patterns

#### Pattern 1: Switch-Case (Flat FSM)

The simplest approach uses an enum and a `switch`. It is adequate for small machines but scales poorly.

```c
typedef enum { ST_IDLE, ST_RUNNING, ST_FAULT } State;
typedef enum { EV_START, EV_STOP, EV_ERROR, EV_RESET } Event;

State handle_event(State s, Event e) {
    switch (s) {
    case ST_IDLE:
        if (e == EV_START) { motor_enable(); return ST_RUNNING; }
        break;
    case ST_RUNNING:
        if (e == EV_STOP)  { motor_disable(); return ST_IDLE; }
        if (e == EV_ERROR) { motor_disable(); return ST_FAULT; }
        break;
    case ST_FAULT:
        if (e == EV_RESET) { return ST_IDLE; }
        break;
    }
    return s; /* unhandled event: remain in current state */
}
```

**Drawbacks:** duplicated actions across branches (note `motor_disable()` appears twice), no hierarchy, and no enforced entry/exit semantics.

#### Pattern 2: Table-Driven

Transitions are data, which makes the machine easy to audit, generate, and check for completeness.

```c
typedef struct {
    State    from;
    Event    event;
    bool   (*guard)(void);
    void   (*action)(void);
    State    to;
} Transition;

static const Transition table[] = {
    { ST_IDLE,    EV_START, NULL, motor_enable,  ST_RUNNING },
    { ST_RUNNING, EV_STOP,  NULL, motor_disable, ST_IDLE    },
    { ST_RUNNING, EV_ERROR, NULL, motor_disable, ST_FAULT   },
    { ST_FAULT,   EV_RESET, NULL, NULL,          ST_IDLE    },
};
```

A generic dispatcher loops over the table, so all machines share one engine and the table can be validated by tooling.

#### Pattern 3: State Pattern (Object-Oriented)

Each state is an object implementing a common interface, and the context delegates events to the current state object. This localizes state-specific behavior and suits languages with polymorphism (C++, Java, Python, C#). Hierarchy must be added manually, for example by having a state delegate unhandled events to a parent state object.

#### Pattern 4: Hierarchical State Machine with Run-to-Completion

The example below implements innermost-first event handling, external transitions with least-common-ancestor (LCA) computation, entry/exit ordering, and an RTC event queue.

**Example**

```python
from collections import deque
from dataclasses import dataclass
from typing import Callable, Optional


def log(msg):
    return lambda m: print(msg)


@dataclass(eq=False)
class State:
    name: str
    parent: Optional["State"] = None
    entry: Callable = lambda m: None
    exit: Callable = lambda m: None
    initial: Optional["State"] = None  # set only for composite states

    def path(self):
        """Return the chain of states from the root down to this state."""
        chain, s = [], self
        while s is not None:
            chain.append(s)
            s = s.parent
        return list(reversed(chain))


@dataclass
class Transition:
    source: State
    event: str
    target: Optional[State]           # None means an internal transition
    guard: Callable = lambda m, d: True
    action: Callable = lambda m, d: None


class Machine:
    def __init__(self, root, transitions):
        self.transitions = transitions
        self.queue = deque()
        self._busy = False
        self.current = root
        root.entry(self)
        self._drill_down()

    def _drill_down(self):
        # Enter default substates until a leaf state is reached
        while self.current.initial is not None:
            self.current = self.current.initial
            self.current.entry(self)

    @staticmethod
    def _lca(a, b):
        # Lowest common *proper* ancestor (so external self-transitions exit and re-enter)
        ancestors, s = set(), a.parent
        while s is not None:
            ancestors.add(s)
            s = s.parent
        s = b.parent
        while s is not None:
            if s in ancestors:
                return s
            s = s.parent
        return None

    def dispatch(self, event, data=None):
        self.queue.append((event, data))
        if self._busy:
            return                     # already processing: event is queued (RTC)
        self._busy = True
        try:
            while self.queue:
                self._step(*self.queue.popleft())
        finally:
            self._busy = False

    def _step(self, event, data):
        s = self.current
        while s is not None:           # innermost state first, then ancestors
            for t in self.transitions:
                if t.source is s and t.event == event and t.guard(self, data):
                    self._fire(t, data)
                    return
            s = s.parent
        # No enabled transition: event is discarded

    def _fire(self, t, data):
        if t.target is None:           # internal transition: no exit/entry
            t.action(self, data)
            return
        lca = self._lca(t.source, t.target)
        s = self.current
        while s is not lca:            # exit from the active leaf up to the LCA
            s.exit(self)
            s = s.parent
        t.action(self, data)
        path = t.target.path()
        start = path.index(lca) + 1 if lca is not None else 0
        for st in path[start:]:        # enter from below the LCA down to the target
            st.entry(self)
        self.current = t.target
        self._drill_down()


# --- Model ---
root = State("Root", entry=log("enter Root"))
idle = State("Idle", root, log("enter Idle"), log("exit Idle"))
oper = State("Operational", root, log("enter Operational"), log("exit Operational"))
nav = State("Navigating", oper, log("enter Navigating"), log("exit Navigating"))
avoid = State("Avoiding", oper, log("enter Avoiding"), log("exit Avoiding"))
fault = State("Fault", root, log("enter Fault"), log("exit Fault"))
root.initial = idle
oper.initial = nav

transitions = [
    Transition(idle, "start", oper),
    Transition(nav, "obstacle", avoid),
    Transition(avoid, "clear", nav),
    Transition(oper, "estop", fault,
               action=lambda m, d: print("action: engage brake")),  # group transition
    Transition(fault, "reset", idle),
]

m = Machine(root, transitions)
for ev in ["start", "obstacle", "estop", "reset"]:
    print(f"> {ev}")
    m.dispatch(ev)
```

**Output**

```text
enter Root
enter Idle
> start
exit Idle
enter Operational
enter Navigating
> obstacle
exit Navigating
enter Avoiding
> estop
exit Avoiding
exit Operational
action: engage brake
enter Fault
> reset
exit Fault
enter Idle
```

**Key Points**

- `estop` is declared only on `Operational`, yet it fires correctly while the machine is in `Avoiding`. The dispatcher walks from leaf to ancestors.
- Exit actions run innermost to outermost, then the transition action, then entry actions outermost to innermost.
- The `_busy` flag plus queue gives run-to-completion behavior: an action that calls `dispatch` enqueues the event rather than reentering the machine.
- This sketch omits orthogonal regions, history, deferred events, timers, and local transitions. Production frameworks handle these, and exact semantics vary by framework.

### Declarative Formats: SCXML

**SCXML** (State Chart XML) is a W3C Recommendation that defines a standard, executable XML notation for statecharts, based on Harel semantics and UML concepts. It supports composite states, `<parallel>` regions, `<history>`, `<final>`, data models, and delayed events via `<send>`.

**Example**

```xml
<scxml xmlns="http://www.w3.org/2005/07/scxml" version="1.0"
       initial="idle" datamodel="ecmascript">

  <state id="idle">
    <transition event="start" target="operational"/>
  </state>

  <state id="operational" initial="navigating">
    <!-- Group transition: applies to every substate -->
    <transition event="estop" target="fault"/>

    <state id="navigating">
      <transition event="obstacle" target="avoiding"/>
    </state>

    <state id="avoiding">
      <onentry>
        <send id="avoidTimer" event="avoid_timeout" delay="5s"/>
      </onentry>
      <onexit>
        <cancel sendid="avoidTimer"/>
      </onexit>
      <transition event="clear" target="navigating"/>
      <transition event="avoid_timeout" target="fault"/>
    </state>
  </state>

  <state id="fault">
    <transition event="reset" target="idle"/>
  </state>
</scxml>
```

The `<send>` / `<cancel>` pair implements a watchdog: entering `Avoiding` starts a timer, and leaving it cancels the timer, so a stuck avoidance maneuver escalates to `fault`.

### State Machines in Robotics and Automation

| Domain | Use of state machines | Notes |
| --- | --- | --- |
| **ROS 2 lifecycle (managed) nodes** | Standardized node lifecycle: *Unconfigured*, *Inactive*, *Active*, *Finalized*, with transition states such as *Configuring* and *Activating* and an error-processing state | Transitions like `configure`, `activate`, `deactivate`, `cleanup`, `shutdown` allow deterministic startup and shutdown ordering of a system |
| **ROS task executives** | Libraries such as SMACH and FlexBE structure high-level robot behavior as state machines | Available features vary by version and ROS distribution |
| **Motor and drive control** | Drive profiles such as CiA 402 define a power-state machine for servo drives | Enable/disable sequences are safety-relevant |
| **Motion control (PLC)** | PLCopen motion control defines a state diagram for axes (e.g., standstill, motion, stopping, error stop) | Function blocks must respect the axis state |
| **PLC sequencing** | IEC 61131-3 Sequential Function Chart (SFC) expresses step/transition sequences | Related to, but distinct from, statecharts |
| **Safety supervision** | Modes such as *Normal*, *Reduced Speed*, *Protective Stop*, *Emergency Stop* | Often implemented on a separate safety controller |
| **Communication protocols** | Connection lifecycle, handshake, retry logic | Timers and guards are essential |
| **Model-based tools** | Simulink Stateflow, SysML state machine diagrams, UML-RT, Yakindu, QP framework | Code generation is common; check each tool's semantic documentation |

#### Comparison with Related Formalisms

| Formalism | Strength | Weakness | Typical fit |
| --- | --- | --- | --- |
| **Flat FSM** | Simple, easy to verify | State explosion | Small protocols, single-mode devices |
| **Statechart (HSM)** | Hierarchy, concurrency, shared behavior | Complex semantics, tool-dependent | Robot modes, device lifecycles |
| **Behavior tree** | Modular, reusable, reactive composition | Weaker at expressing explicit modes and long-lived state | High-level task behavior, decision logic |
| **Petri net** | Rigorous concurrency and resource analysis | Less intuitive for reactive control | Workflow and resource-contention analysis |
| **SFC (IEC 61131-3)** | Native PLC sequencing | Limited hierarchy (varies by vendor) | Industrial sequences |

Statecharts and behavior trees are often used together: a statechart manages coarse operating modes and safety, while a behavior tree or task planner runs inside a mode such as `Operational`.

### Verification and Validation

Because a state machine is an explicit, finite (or bounded) model, it supports analysis that ad hoc code cannot.

#### Static Model Checks

- **Reachability:** every state can be reached from the initial state.
- **Determinism:** no two enabled transitions from the same state on the same event with overlapping guards.
- **Completeness:** every (state, event) pair is either handled or intentionally ignored, and this policy is documented.
- **Deadlock and livelock freedom:** no state, other than intended terminal states, lacks exit paths.
- **Trap-state detection:** no unintended states from which recovery is impossible (for example, a `Fault` state with no `reset`).

#### Formal Verification

Model checkers such as NuSMV/nuXmv (untimed) or UPPAAL (timed automata) verify temporal-logic properties over all reachable behaviors. A typical safety requirement in Computation Tree Logic (CTL) is that on every execution path, whenever an emergency stop occurs, the brake is eventually engaged:

$$\mathbf{AG}\left(\text{estop} \Rightarrow \mathbf{AF}\,\text{brake\_engaged}\right)$$

Here $\mathbf{AG}$ means "for all paths, globally" and $\mathbf{AF}$ means "for all paths, eventually". A stricter bounded-response requirement (for example, brake engaged within 100 ms) requires a timed formalism. Proving properties on the model does not prove them for the deployed system unless the implementation is generated from, or shown equivalent to, the model. [Inference] Manual re-implementation of a verified model reintroduces the risk that verification was meant to remove.

#### Test Coverage Criteria

| Criterion | Requirement |
| --- | --- |
| **State coverage** | Every state is visited at least once |
| **Transition coverage** | Every transition is fired at least once |
| **Guard (condition) coverage** | Each guard is exercised as both true and false |
| **N-switch coverage** | Every sequence of $N+1$ consecutive transitions is exercised (0-switch equals transition coverage) |
| **Negative testing** | Unhandled events are injected in every state to confirm the documented policy (ignore, log, or fault) |

In robotics, combine model-level tests with simulation and hardware-in-the-loop testing, since timing, sensor noise, and actuator dynamics fall outside the state model.

### Design Guidelines

**Key Points**

1. **Model modes, not just steps.** States should represent meaningful, durable conditions (for example, `Charging`, `Homing`, `Protective Stop`), not single instructions.
2. **Use hierarchy for shared behavior.** Put cross-cutting transitions such as `estop`, `shutdown`, and `low_battery` on a parent state.
3. **Keep guards pure.** Guards should be side-effect free and fast so they can be evaluated multiple times.
4. **Keep actions short and non-blocking.** Long operations belong in activities, threads, or asynchronous services that report completion by *raising events*.
5. **Make event-handling policy explicit.** Decide and document whether unhandled events are ignored, logged, or treated as errors.
6. **Handle timeouts.** Every state that waits on an external response should have a timeout transition (a watchdog) to avoid indefinite hangs.
7. **Design fault paths first.** Define what happens on sensor loss, communication failure, and actuator fault before the nominal flow. Prefer transitions to a known safe state.
8. **Single source of truth.** Encode mode in the state machine rather than in scattered boolean flags.
9. **Name events as facts, commands as commands.** Distinguish *notifications* (`obstacle_detected`) from *requests* (`start_mission`). This clarifies who owns the decision.
10. **Prefer generated or table-driven code** over hand-written nested conditionals when the machine is safety-relevant or large.

#### Common Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| **Boolean flag soup** (`is_moving`, `is_error`, `is_homing`…) | Implicit states, impossible combinations | Replace with an explicit state variable or statechart |
| **God state** | One state does everything through internal branches | Split into substates |
| **Blocking actions** | Stalls event processing, violates RTC | Use asynchronous activities that emit completion events |
| **Hidden state in globals** | Model and behavior diverge | Keep all mode-relevant data in the model's extended state |
| **Unbounded retry loops** | Livelock, resource exhaustion | Use a counter guard and an escalation transition |
| **Missing fault recovery** | Trap state, requires power-cycle | Define `reset` or recovery transitions and review each fault state |
| **Copy-pasted transitions** | Inconsistent maintenance | Hoist to a parent state |

### Model-Based Engineering Workflow

1. **Capture requirements** as scenarios and properties (for example, "on `estop`, brake engaged within the safety time").
2. **Model** the behavior as a statechart in a tool supporting the chosen notation (UML/SysML, Stateflow, SCXML, etc.).
3. **Simulate** the model against scenarios, including fault injection.
4. **Analyze** using static checks and model checking.
5. **Generate code** or interpret the model at runtime, preserving traceability from requirement to state and transition.
6. **Test** at the model level, software-in-the-loop, and hardware-in-the-loop.
7. **Maintain** the model as the authoritative specification and regenerate rather than hand-edit generated code.

**Conclusion**

State machines provide a precise, analyzable vocabulary for the mode-driven behavior of robots and automated systems. Flat FSMs are sufficient for small, single-concern controllers. As complexity grows, statecharts contribute hierarchy for shared behavior, orthogonal regions to avoid state explosion, history for resumption, and run-to-completion execution for predictable reasoning. Because semantics differ between formalisms and tools, engineers should pin down the exact execution semantics of their chosen notation, keep actions short and non-blocking, design fault and timeout paths explicitly, and verify the model with both static analysis and testing. When the model is treated as the source of truth and code is generated from it, the same artifact serves as specification, documentation, and implementation.

**Related Topics**

- UML and SysML state machine diagrams (notation and metamodel)
- Simulink Stateflow modeling and code generation
- Behavior trees versus hierarchical state machines for robot task control
- ROS 2 managed (lifecycle) nodes and system bring-up orchestration
- Timed automata and UPPAAL model checking
- Temporal logics (LTL, CTL) for safety requirements
- Petri nets and workflow modeling
- IEC 61131-3 Sequential Function Charts and IEC 61499 function blocks
- Active Object pattern and event-driven RTOS frameworks (QP)
- Formal semantics of SCXML and executable statechart interpreters
- Model-based testing and automatic test generation from state models
- Safety architectures (ISO 13849, IEC 61508) and safe-state design
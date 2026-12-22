## Hierarchical State Machines and Statecharts


### Overview

A **hierarchical state machine (HSM)** extends the flat **finite state machine (FSM)** by allowing states to contain other states. A **statechart**, introduced by David Harel in 1987, further adds orthogonal (concurrent) regions, history pseudostates, broadcast communication, and timing constructs. Statecharts are the formalism behind UML state machines, SCXML (W3C), Simulink Stateflow, and many robot-supervision frameworks.

The motivation is the **state explosion** and **edge explosion** of flat FSMs. A flat FSM with $n$ independent components of $k$ states each requires $k^n$ composite states, and a global event such as `emergency_stop` requires a transition from every state. Statecharts address both problems with two structural mechanisms:

$$\text{Statecharts} = \text{FSM} + \text{depth (hierarchy)} + \text{orthogonality (concurrency)} + \text{broadcast communication}$$

**Key Points**

- Hierarchy factors out shared behavior: a transition on a superstate applies to all of its substates.
- Orthogonal regions replace a Cartesian product of states with a sum of region sizes in the drawn model. The semantic state space remains the product.
- Semantics (event queuing, priority, conflict resolution, step definition) differ between Harel's original, UML, SCXML, and Stateflow. Behavior may vary between tools and versions, so verify against the target tool's documentation.

---

### 1. Formal Model

#### 1.1 State Hierarchy as a Tree

States form a rooted tree $H = (S, \text{parent}, \text{root})$. Each state $s$ has a type:

| Type | Definition |
| --- | --- |
| **Basic (simple) state** | No children |
| **Composite (XOR, OR) state** | Exactly one child active when the composite is active |
| **Orthogonal (AND) state** | Contains $\ge 2$ regions; one child active in *each* region simultaneously |

A **configuration** is the maximal set of simultaneously active states. It is a rooted subtree satisfying: the root is active; if a composite state is active, exactly one of its children is active; if an orthogonal state is active, exactly one child in each of its regions is active.

Every active basic state implies all its ancestors are active. The set of active basic states (the "leaf configuration") determines the full configuration.

#### 1.2 Transitions

A transition is a tuple:

$$t = (\text{source},\ \text{event},\ [\text{guard}],\ /\text{action},\ \text{target})$$

written `event [guard] / action`. Source and target may be at any level of the hierarchy, including different levels, which is the key difference from flat FSMs.

#### 1.3 Least Common Ancestor and Exit/Entry Sets

When a transition fires, the states left and entered are determined by the **least common ancestor (LCA)** of source and target (in UML terms, the LCA of the *external* transition's source and target, taking the containing region):

$$\text{Exit set} = \{ s \mid s \text{ is a proper descendant of LCA, is active, and lies on the path to (or below) the source}\}$$



$$\text{Entry set} = \{ s \mid s \text{ lies on the path from LCA down to the target, plus default entries below the target}\}$$

Execution order is **exit actions (innermost to outermost) → transition action → entry actions (outermost to innermost)**.

**Transition kinds:**

| Kind | Behavior |
| --- | --- |
| **External** | Exits the source and re-enters the target, even if the target is a descendant of the source |
| **Local (UML)** | Target is a descendant of the source; the source is not exited |
| **Internal** | No state change; runs an action without exit/entry |
| **Self-transition** | External transition with source = target: exits then re-enters |

#### 1.4 Priority and Conflict Resolution

If an event enables transitions at several hierarchy levels within the same region, most formalisms give priority to the transition whose source is the **deepest (innermost)** state, so substates can override inherited superstate behavior. This is a common UML and SCXML convention, but Stateflow and Harel's original semantics differ in details, so check the target tool.

---

### 2. Core Constructs

#### 2.1 Superstates and Behavior Inheritance

A transition defined on a superstate is inherited by all substates, eliminating duplicated edges.

**Example: robot operating modes**

```mermaid
stateDiagram-v2
    [*] --> Powered
    state Powered {
        [*] --> Idle
        Idle --> Navigating: goal_received
        Navigating --> Idle: goal_reached
        Navigating --> Recovering: path_blocked
        Recovering --> Navigating: replan_ok
        Recovering --> Idle: replan_failed
    }
    Powered --> EStop: emergency_stop
    EStop --> Powered: reset
```

One `emergency_stop` edge on `Powered` replaces three edges (one per substate) in the flat equivalent. With $m$ substates and $g$ global events, hierarchy removes $(m-1)\cdot g$ edges.

#### 2.2 Entry, Exit, and Do Activities

| Construct | Semantics |
| --- | --- |
| `entry / action` | Runs on every entry to the state, regardless of which transition was taken |
| `exit / action` | Runs on every exit |
| `do / activity` | Ongoing behavior while the state is active, interruptible by any exiting transition |

Entry and exit actions guarantee **resource symmetry**: motor enable on entry pairs with motor disable on exit, so no exit path can forget the cleanup. This is the primary robustness advantage over putting actions on transitions.

#### 2.3 Initial and Final Pseudostates

- **Initial pseudostate** `[*]`: designates the default substate entered when a composite state is entered from outside.
- **Final state**: signals completion of a composite state and can trigger a **completion (triggerless) transition**.

#### 2.4 Orthogonal Regions (Concurrency)

An orthogonal state contains regions separated by dashed lines. All regions are active simultaneously and react to the same events independently.

**Example: mobile manipulator**

```mermaid
stateDiagram-v2
    [*] --> Active
    state Active {
        state Base {
            [*] --> BaseStopped
            BaseStopped --> BaseMoving: drive_cmd
            BaseMoving --> BaseStopped: arrived
        }
        --
        state Arm {
            [*] --> ArmFolded
            ArmFolded --> ArmReaching: reach_cmd
            ArmReaching --> ArmFolded: fold_cmd
        }
        --
        state Gripper {
            [*] --> GripOpen
            GripOpen --> GripClosed: close_cmd
            GripClosed --> GripOpen: open_cmd
        }
    }
    Active --> Faulted: fault
    Faulted --> Active: clear
```

**Complexity comparison:** the flat product has $2 \times 2 \times 2 = 8$ composite states plus 8 fault-related edges, while the orthogonal model draws $2+2+2 = 6$ basic states and a single `fault` edge. The semantic state space is still the product, but the *specification* stays linear in size.

#### 2.3.1 Cross-Region Communication

Regions coordinate through:

- **Shared events (broadcast):** an event dispatched to the chart is seen by all regions.
- **Guards on state predicates:** `[in(GripClosed)]` (Harel's `in(state)` condition, or Stateflow's `in()`).
- **Generated events:** an action in one region raises an event that another region consumes (`/ send(arm_ready)`).
- **Shared variables**, at the cost of hidden coupling and race risk.

Prefer explicit events over shared variables. State predicates create structural dependencies between regions and reduce modularity.

#### 2.5 History Pseudostates

| Type | Symbol | Behavior on re-entry |
| --- | --- | --- |
| **Shallow history** | `H` | Restores the last active *direct* substate of the composite; that substate's own children use their defaults |
| **Deep history** | `H*` | Restores the full last active configuration at all nesting levels |

**Example:** a `Navigating` mode with substates `Approach`, `Dock`, `Align`. An interrupt goes to `Teleop`; when teleop ends, a transition to `Navigating.H*` resumes in the exact prior substate rather than restarting.

History is a form of memory that is not expressible in the flat FSM without duplicating states per interruption point.

#### 2.6 Choice, Junction, Fork, and Join

| Pseudostate | Purpose |
| --- | --- |
| **Junction** (static conditional) | Merges or splits transitions; guards evaluated at *transition selection* time |
| **Choice** (dynamic conditional) | Guards evaluated when the choice is *reached*, after earlier actions of the same compound transition executed |
| **Fork** | One transition enters several regions of an orthogonal state simultaneously |
| **Join** | Several region transitions synchronize into one outgoing transition |
| **Entry / exit points** | Named connection points to a composite state's interior, preserving encapsulation |

#### 2.7 Deferred Events and Internal Queue

A state may **defer** an event: it is held in a queue and re-dispatched when the machine reaches a state that does not defer it. This avoids losing commands that arrive at inconvenient times (for example, deferring `new_goal` while in `Docking`).

#### 2.8 Timeouts and Time Events

- `after(5 s)` (UML): fires when the state has been active for 5 seconds.
- `tm(n)` / `after(n, sec)` (Stateflow), `<send delay="5s">` (SCXML).

Timers are started on entry and cancelled on exit. Every waiting state should carry a timeout transition to a fault or retry state.

---

### 3. Execution Semantics

#### 3.1 Run-to-Completion (RTC)

UML and most implementations process one event fully (transition selection, all exit/transition/entry actions, and any resulting completion transitions) before dequeuing the next. RTC guarantees that observers never see a half-updated configuration and that event handling is atomic with respect to other events in the same machine.

```mermaid
flowchart TD
    A[Dequeue event] --> B[Select enabled transitions per region, deepest source first]
    B --> C{Conflicts?}
    C -- Yes --> D[Resolve by priority: inner over outer, then document order]
    C -- No --> E[Compute LCA, exit and entry sets]
    D --> E
    E --> F[Run exit actions innermost to outermost]
    F --> G[Run transition actions]
    G --> H[Run entry actions outermost to innermost]
    H --> I{Completion or eventless transitions enabled?}
    I -- Yes --> B
    I -- No --> J[Configuration stable: next event]
```

#### 3.2 Semantic Variants

Different statechart dialects disagree on details. Harel's original semantics allows *micro-steps* within a *macro-step* and *synchronous* broadcast within one step. Pnueli-Shalev formalized "sequences of micro-steps" with causality rules. UML uses an asynchronous event queue and RTC. SCXML uses a well-defined algorithm with internal and external queues. Simulink Stateflow uses graphical-position-based ordering for some conflicts. [Inference] Porting a chart between tools without re-verifying event ordering and simultaneity rules is a likely source of behavioral differences.

#### 3.3 Determinism

A chart is deterministic if, for every reachable configuration and event, at most one maximal set of non-conflicting transitions is enabled. Two sources of nondeterminism are overlapping guards at the same priority and interleaving of orthogonal regions when the semantics do not fix an order. Well-designed charts use mutually exclusive guards and avoid dependence on region ordering.

---

### 4. Flattening and Formal Analysis

#### 4.1 Flattening to an FSM

Every statechart with finite data can be compiled into an equivalent flat FSM by:

1. Enumerating all valid configurations (product of region choices, respecting hierarchy).
2. Expanding each superstate transition to every contained configuration.
3. Applying the RTC semantics to each (configuration, event) pair.

The number of flat states is bounded by:

$$|C| \le \prod_{r \in \text{regions}} |S_r|$$

and is exponential in the number of orthogonal regions in the worst case. Statecharts are therefore **exponentially more succinct** than flat FSMs, at the price of exponentially larger verification problems in the worst case.

#### 4.2 Verification

- **Model checking:** statecharts are translated to SMV/NuSMV, SPIN/Promela, or timed automata (UPPAAL) for checking temporal properties. Tools with statechart front ends include Simulink Design Verifier (Stateflow), UML-to-model-checker translators, and SCXML analyzers. Availability varies.
- **Typical properties:** unreachable states and dead transitions; livelock from eventless transition cycles; non-determinism; mutual exclusion between regions; safety such as $\mathbf{G}(\text{in(EStop)} \Rightarrow \neg\text{motors\_enabled})$; liveness such as $\mathbf{G}(\text{goal\_received} \Rightarrow \mathbf{F}\,\text{goal\_reached} \vee \mathbf{F}\,\text{Faulted})$.
- **Abstraction:** hierarchy supports **compositional verification**, checking a composite's contract in isolation, and **abstracting** substates behind a superstate for high-level properties.

#### 4.3 Supervisory Control Connection

Hierarchical structure aligns with **hierarchical supervisory control** (interface-based decomposition) and **modular supervisory control** (one supervisor per specification, composed by synchronous product). Each orthogonal region can be a plant component automaton, with statechart constructs providing a structured representation of the composed plant.

---

### 5. Implementation Techniques

#### 5.1 Nested Switch

Simple but has poor scalability, and entry/exit ordering must be hand-written.

#### 5.2 State Table with Hierarchy Traversal

Each state stores a `parent` pointer, an `entry`, `exit`, and handler function. Dispatch walks from the active leaf upward until a handler consumes the event.

#### 5.3 Quantum Leaps-Style HSM (Hierarchical Dispatch with Function Pointers)

The widely used embedded approach (Samek's QP framework) implements each state as a handler function that returns a status: `HANDLED`, `TRAN` (transition taken), or `SUPER` (delegate to parent). The dispatcher computes the LCA path at run time and invokes exit and entry handlers.

**Example (Python, minimal hierarchical dispatch with entry/exit and LCA):**

```python
class State:
    def __init__(self, name, parent=None):
        self.name, self.parent = name, parent
        self.on_entry = lambda ctx: None
        self.on_exit = lambda ctx: None
        self.transitions = {}   # event -> (guard, action, target)

    def path(self):
        s, p = self, []
        while s: p.append(s); s = s.parent
        return p                # leaf ... root

class HSM:
    def __init__(self, root, initial_leaf):
        self.ctx, self.current = {}, initial_leaf
        for s in reversed(initial_leaf.path()):   # enter root -> leaf
            s.on_entry(self.ctx)

    def dispatch(self, event):
        s = self.current
        while s:                                   # innermost handler wins
            t = s.transitions.get(event)
            if t and t[0](self.ctx):
                guard, action, target = t
                self._transition(s, target, action)
                return True
            s = s.parent                           # inherit from superstate
        return False                               # event ignored

    def _transition(self, source, target, action):
        src_path = self.current.path()
        tgt_path = target.path()
        lca = next(s for s in src_path if s in tgt_path[1:] or s in tgt_path)
        if lca is source or lca is target:         # external transition semantics
            lca = lca.parent
        for s in src_path:                         # exit innermost -> outermost
            if s is lca: break
            s.on_exit(self.ctx)
        action(self.ctx)
        enter = []
        for s in tgt_path:
            if s is lca: break
            enter.append(s)
        for s in reversed(enter):                  # enter outermost -> innermost
            s.on_entry(self.ctx)
        self.current = target

# Build: Powered { Idle, Navigating }, EStop
root = State("root")
powered = State("Powered", root)
idle = State("Idle", powered)
nav = State("Navigating", powered)
estop = State("EStop", root)

for s, msg in [(powered, "motors on"), (nav, "planner on"), (estop, "brake")]:
    s.on_entry = (lambda m: lambda ctx: print("enter:", m))(msg)
for s, msg in [(powered, "motors off"), (nav, "planner off")]:
    s.on_exit = (lambda m: lambda ctx: print("exit:", m))(msg)

always = lambda ctx: True
idle.transitions["goal"] = (always, lambda c: None, nav)
powered.transitions["estop"] = (always, lambda c: None, estop)   # inherited by all substates

m = HSM(root, idle)
m.dispatch("goal")
m.dispatch("estop")
```

**Output:**



```
enter: motors on
exit: planner off
exit: motors off
enter: brake
```

Line 1 is printed at construction (entering `Powered`, then `Idle`, which has no entry action). The `goal` transition from `Idle` to `Navigating` is between siblings, so `Powered` is not exited, but `Navigating` prints `enter: planner on` when entered. The full printed sequence therefore includes `enter: planner on` after the first line. A complete trace is:



```
enter: motors on
enter: planner on
exit: planner off
exit: motors off
enter: brake
```

The `estop` transition, defined once on `Powered`, fired while `Navigating` was active, exited `Navigating` and then `Powered`, and entered `EStop`. This demonstrates behavior inheritance and correct exit ordering. The sketch omits orthogonal regions, history, deferral, and pseudostates, and its LCA handling for self-transitions is simplified.

#### 5.4 Code Generation and Frameworks

- **Model-based:** Stateflow (Embedded Coder), IBM Rhapsody, Enterprise Architect, Cameo, Yakindu Statechart Tools (now itemis CREATE), QM/QP.
- **Libraries:** Boost.Statechart, Boost.SML, Boost.MSM (C++); `transitions` with `HierarchicalMachine`, `python-statemachine` (Python); XState (JavaScript/TypeScript, SCXML-inspired, with actors); SCION and Apache Commons SCXML.
- **ROS:** SMACH supports nested state machines and concurrence containers; FlexBE provides behavior-engine style hierarchical state machines with operator interaction; `ros2_scxml`-style integrations exist [Unverified: maintenance status varies by distribution]. Behavior trees are an alternative in many navigation stacks.
- **PLC:** IEC 61131-3 SFC supports parallel branches (AND-divergence) and macro steps, giving a limited hierarchical form. IEC 61499 function blocks with ECC (Execution Control Charts) are flat state machines per block, composed hierarchically at the application level.

---

### 6. Design Patterns for Robotics and Automation

#### 6.1 Mode Hierarchy Pattern

Top-level modes (`Off`, `Init`, `Standby`, `Operating`, `Fault`, `EStop`) form the first tier. Operating sub-behaviors sit below. Global safety events attach at the top tier.

#### 6.2 Supervisor / Worker Orthogonal Pattern

One orthogonal region handles **health monitoring** (battery, comms heartbeat, thermal), another handles **task execution**. The monitor region raises events consumed by the task region (for example, `low_battery` → `ReturnToDock`).

#### 6.3 Error-Recovery Ladder

Substates escalate: `Retry` → `Reinitialize` → `Degraded` → `SafeStop`, each with a timeout and a counter guard in an extended state machine (for example, `[retries < 3]`).

#### 6.4 Interruptible Task with History

Tasks that can be preempted (teleoperation override, human-proximity slowdown) return through a history pseudostate to resume exactly where they left off.

#### 6.5 Layered Statecharts

Coordinate multiple abstraction levels: a **mission** chart (`GoToRoom` → `PickObject` → `Deliver`) invokes **skill** charts (`Grasp`, `NavigateTo`), which command **control-level** charts (`Servo`). Each layer exposes events and completion signals only, keeping interfaces narrow.

#### 6.6 Worked Example: Automated Guided Vehicle (AGV)

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> Running: self_test_ok
    Boot --> Faulted: self_test_fail
    state Running {
        [*] --> Idle
        state Mission {
            [*] --> Travel
            Travel --> Docking: near_station
            Docking --> Loading: docked
            Loading --> Travel: load_done
            Travel --> Yield: human_detected
            Yield --> Travel: path_clear
        }
        Idle --> Mission: job_assigned
        Mission --> Idle: job_complete
        Mission --> Charging: low_battery
        Charging --> Idle: charged
    }
    Running --> Faulted: hw_fault
    Running --> EStop: estop_pressed
    EStop --> Running: reset_ok
    Faulted --> Boot: service_reset
```

Design notes for this example:

- `hw_fault` and `estop_pressed` are single edges on `Running`, so they preempt every nested mission substate.
- `Mission` exit action: stop the drive and release the station reservation, guaranteeing cleanup on completion, low-battery preemption, or fault.
- `Yield` holds a timeout (`after(30 s) → Faulted`) to prevent indefinite blocking.
- Returning from `Charging` to `Mission` could use `Mission.H` (history) if the job should resume; this chart returns to `Idle` for simplicity.

---

### 7. Comparison with Related Formalisms

| Formalism | Hierarchy | Concurrency | Data | Analysis | Typical use |
| --- | --- | --- | --- | --- | --- |
| Flat FSM | No | Product only | No | Excellent (decidable, minimizable) | Small controllers, protocols |
| Statecharts / HSM | Yes | Orthogonal regions | Extended (variables, guards) | Good via translation; state explosion | Mode logic, UI, supervision |
| Petri nets | Optional (hierarchical nets) | Native | Tokens (counters) | Reachability, invariants | Resource sharing, workflows |
| Behavior trees | Tree structure | Parallel nodes | Blackboard | Limited formal tooling | Robot task logic, game AI |
| Sequential Function Charts | Macro steps | Parallel branches | Variables | PLC-oriented | Industrial sequencing |
| Timed / hybrid automata | Via composition | Via composition | Clocks / continuous | Decidable subclasses | Real-time and hybrid verification |

**Statecharts versus behavior trees:** statecharts model *reactive* mode-based logic with explicit transitions, and behavior trees model *reactive task selection* by re-ticking from the root, giving natural modularity but no explicit state persistence. [Inference] Combining both (behavior tree at task level, statechart for hardware modes) is a common practical compromise, though best practice depends on team and toolchain.

---

### 8. Common Pitfalls

- **Overusing hierarchy or history:** deep nesting with many history pseudostates makes behavior hard to predict. Limit depth to what genuinely factors shared behavior.
- **Hidden coupling via shared variables or `in()` guards** between orthogonal regions, causing order-dependent races.
- **Event storms and eventless-transition cycles** producing livelock inside one RTC step. Ensure completion transitions terminate.
- **Non-atomic actions:** long or blocking actions inside entry/exit/transition handlers violate RTC timing assumptions. Offload to activities or tasks.
- **Unexpected exit/entry on self-transitions and external transitions to descendants**, which reset substates and re-run actions. Use internal or local transitions when reset is not intended.
- **Ambiguity from simultaneous events** or multi-region conflicts when the semantics are underspecified.
- **Unbounded event queues** in embedded targets, with dropped events or memory exhaustion. Define queue size, overflow policy, and deferral bounds.
- **Semantic mismatch on tool migration** (UML, Stateflow, SCXML, XState differ on priority, history, and parallel-region ordering).
- **Untested guards on inherited transitions:** a superstate transition silently applies to new substates added later. Review inherited behavior when extending a chart.
- **Diagram-code drift:** hand-edited generated code no longer matches the model. Keep the model authoritative and regenerate.

---

### 9. Testing and Validation Checklist

1. **Configuration coverage:** every basic state and every valid orthogonal combination of interest visited.
2. **Transition coverage:** every explicit and inherited transition exercised at least once from a substate.
3. **Entry/exit action symmetry tests:** confirm resources are released on every exit path, including fault paths.
4. **Timeout tests:** inject missing events to verify each waiting state escapes.
5. **History tests:** interrupt and resume at every substate that history covers.
6. **Fuzz and property-based tests** on random event sequences checking invariants such as "motors disabled in `EStop`".
7. **Model-checking counterexample replay** as regression tests.
8. **Hardware-in-the-loop** for timing-sensitive charts, where scheduling and I/O latency may alter behavior relative to simulation.

---

**Conclusion**

Hierarchical state machines and statecharts scale the FSM formalism to real robotic and automation systems by introducing nesting (shared behavior and entry/exit symmetry), orthogonal regions (concurrency without product-state drawing), and history (interruption and resumption). Their run-to-completion semantics, entry/exit ordering by least common ancestor, and priority rules make behavior precise, but these details vary between UML, SCXML, and Stateflow, so verification against the chosen tool is essential. Sound practice combines a shallow, well-factored hierarchy, explicit event-based communication between regions, timeouts on all waiting states, atomic short actions, and model checking of safety and liveness properties.

**Related Topics**

- Harel statechart semantics and Pnueli-Shalev micro-step semantics
- SCXML algorithm and W3C interpretation
- UML state machine metamodel and RTC event processing
- Simulink Stateflow semantics and code generation
- Hierarchical and modular supervisory control theory
- Timed automata and UPPAAL for statechart verification
- Behavior trees versus hierarchical state machines in ROS 2
- Petri nets and hierarchical coloured Petri nets
- Actor model and XState actors
- IEC 61499 execution control charts and IEC 61131-3 SFC
- Runtime verification and monitor synthesis for statecharts
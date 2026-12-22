## Choosing Between State Machines and Behavior Trees


### Overview

Two formalisms dominate task-level control in robotics and automation. The decision between them is an engineering trade-off, not a question of expressive power.

- A **finite state machine (FSM)** has a finite set of states and an explicit transition relation. In the outcome-based form used by SMACH, FlexBE, and YASMIN, each state runs a unit of work and returns one outcome label from a declared set. A transition table maps each `(state, outcome)` pair to the next state or to a terminal outcome.
- A **behavior tree (BT)** is a rooted tree that is *ticked* from the root at a fixed or event-driven rate. Control nodes (Sequence, Fallback, Parallel) route the tick to children, and leaf nodes (conditions and actions) return `SUCCESS`, `FAILURE`, or `RUNNING`. Libraries include BehaviorTree.CPP and py_trees.

For an outcome-based FSM, the number of explicit edges is:

$$|E| = \sum_{s \in S} |O_s|$$

Every declared outcome of every state is an edge that a human must author and maintain. A BT has no transition table. Its control flow is implied by the tree structure and re-evaluated at each tick.

**Key Points**

- With a blackboard (a shared key-value store) and arbitrary leaf code, both formalisms can describe any behavior. The practical differences are in *modularity*, *reactivity*, *verifiability*, *observability*, and *operator interaction*.
- FSMs make **sequencing and modes** explicit. BTs make **priorities and reactions** explicit.
- A BT re-evaluates its conditions from the root every tick, so preemption is the default behavior. An FSM reacts to a change only through a transition that was drawn for it.
- When $m$ global interrupts (emergency stop, low battery, obstacle) must be honored from every one of $n$ task states, a flat FSM needs on the order of $n \cdot m$ interrupt edges. A hierarchical FSM (superstate) needs $m$, and a BT needs $m$ branches in a reactive fallback.
- Hybrids are common and often optimal. An FSM chooses a **mode** and a BT runs the **mission logic** inside a mode, or a BT leaf wraps a strict protocol implemented as an FSM.

### Fundamental Differences

| Dimension | State Machine | Behavior Tree |
| --- | --- | --- |
| Unit of structure | State plus transition table | Node plus tick propagation |
| Control flow | Explicit, authored per outcome | Implicit in tree shape |
| Current position | A single active state (or nested path) | A set of nodes with `RUNNING` status |
| Reactivity | Only via drawn transitions | Natural, since conditions are re-checked each tick |
| Adding a global interrupt | Edges from many states, or a superstate | One new branch near the root |
| Reuse | State reuse depends on outcome design | Subtrees are reusable, and leaves have no knowledge of successors |
| Memory of progress | Intrinsic, because the active state is the memory | Explicit, through memory composites or blackboard flags |
| Concurrency | Orthogonal regions or concurrence containers | Parallel composite |
| Execution model | Event-driven or blocking states | Periodic tick, with non-blocking leaves |
| Formal analysis | Mature (reachability, deadlock, model checking) | Published results exist, but tooling is less mature [Inference] |
| Typical visualization | State diagram | Tree diagram with per-node status |

### Same Behavior in Both Formalisms

The following library-free Python implements the same mission in both styles. The robot navigates for four steps. If the battery falls below 20% it must stop and dock. The scripted battery drops at tick 3.

**Example**

```python
# ---------- Finite state machine (outcome-based, table-driven) ----------
def navigate(ctx):
    if ctx["battery"] < 20:
        return "low_battery"
    ctx["steps"] += 1
    return "arrived" if ctx["steps"] >= 4 else "running"


def dock(ctx):
    return "docked"


STATES = {"NAVIGATE": navigate, "DOCK": dock}
TRANSITIONS = {
    "NAVIGATE": {"running": "NAVIGATE", "arrived": "DONE", "low_battery": "DOCK"},
    "DOCK": {"docked": "DONE"},
}


def run_fsm(battery_for_tick, max_ticks=10):
    ctx = {"steps": 0, "battery": 100.0}
    state = "NAVIGATE"
    for t in range(1, max_ticks + 1):
        ctx["battery"] = battery_for_tick(t)
        outcome = STATES[state](ctx)
        state = TRANSITIONS[state][outcome]
        print(f"t{t}: {outcome} -> {state}")
        if state == "DONE":
            break


# ---------- Behavior tree (minimal tick engine) ----------
SUCCESS, FAILURE, RUNNING = "SUCCESS", "FAILURE", "RUNNING"


class Node:
    def tick(self, ctx):
        raise NotImplementedError

    def halt(self, ctx):
        pass


class Condition(Node):
    def __init__(self, fn):
        self.fn = fn

    def tick(self, ctx):
        return SUCCESS if self.fn(ctx) else FAILURE


class Navigate(Node):
    def __init__(self):
        self.running = False

    def tick(self, ctx):
        if not self.running:
            self.running = True
            ctx["steps"] = 0
        ctx["steps"] += 1
        if ctx["steps"] >= 4:
            self.running = False
            return SUCCESS
        return RUNNING

    def halt(self, ctx):
        if self.running:
            print("  [Navigate] halted")
            self.running = False


class Dock(Node):
    def tick(self, ctx):
        return SUCCESS


class ReactiveSequence(Node):
    def __init__(self, *children):
        self.children = children

    def tick(self, ctx):
        for i, child in enumerate(self.children):
            status = child.tick(ctx)
            if status != SUCCESS:
                for later in self.children[i + 1:]:
                    later.halt(ctx)
                return status
        return SUCCESS

    def halt(self, ctx):
        for child in self.children:
            child.halt(ctx)


class Fallback(Node):
    def __init__(self, *children):
        self.children = children

    def tick(self, ctx):
        for i, child in enumerate(self.children):
            status = child.tick(ctx)
            if status != FAILURE:
                for later in self.children[i + 1:]:
                    later.halt(ctx)
                return status
        return FAILURE

    def halt(self, ctx):
        for child in self.children:
            child.halt(ctx)


def run_bt(battery_for_tick, max_ticks=10):
    ctx = {"steps": 0, "battery": 100.0}
    tree = Fallback(
        ReactiveSequence(Condition(lambda c: c["battery"] >= 20), Navigate()),
        Dock(),
    )
    for t in range(1, max_ticks + 1):
        ctx["battery"] = battery_for_tick(t)
        status = tree.tick(ctx)
        print(f"t{t}: {status}")
        if status != RUNNING:
            break


if __name__ == "__main__":
    battery = lambda t: 80.0 if t < 3 else 15.0
    print("--- FSM ---")
    run_fsm(battery)
    print("--- BT ---")
    run_bt(battery)
```

**Output**

```text
--- FSM ---
t1: running -> NAVIGATE
t2: running -> NAVIGATE
t3: low_battery -> DOCK
t4: docked -> DONE
--- BT ---
t1: RUNNING
t2: RUNNING
  [Navigate] halted
t3: SUCCESS
```

**Observations**

- The FSM reaches `DOCK` at tick 3 but executes the docking state at tick 4. The BT halts navigation and executes `Dock` in the same tick. Whether an FSM runs the next state in the same cycle depends on the framework and on how the executor loop is written.
- The FSM's interrupt is an edge authored inside `NAVIGATE`. To make the battery check effective in a second state, the same `low_battery` outcome and edge would have to be duplicated there.
- The BT's interrupt is a condition at the head of a reactive sequence. Any action placed after it in that sequence is covered automatically, and the action is halted when the condition fails.

### Scaling Behavior

Consider $n$ task states and $m$ global interrupts, each of which must be handled from any task state.

| Structure | Interrupt-related authoring cost |
| --- | --- |
| Flat FSM | About $n \cdot m$ edges, plus return edges |
| Hierarchical FSM (superstate with shared transitions) | About $m$ edges on the superstate |
| BT with reactive fallback | $m$ new branches near the root |

$$|E_{\text{flat}}| \approx n \cdot m \qquad |E_{\text{hierarchical}}| \approx m \qquad |B_{\text{BT}}| \approx m$$

Hierarchical FSMs (statecharts) close most of this gap. If your framework supports nested machines and shared outer transitions, the scaling argument for BTs weakens considerably. Plain outcome-based machines, where a nested machine exposes only terminal outcomes, require the interrupt to be modeled explicitly at each level.

Concurrency produces a similar effect. A flat FSM over $k$ independent components with $n$ states each needs up to $n^k$ product states. Concurrent or hierarchical decomposition keeps this near $k \cdot n$. BTs reach the same decomposition through a Parallel composite.

### Decision Criteria

| Prefer an FSM when | Prefer a BT when |
| --- | --- |
| The task is a strict **phase sequence or protocol** (handshake, calibration routine, docking procedure) | The task is a **prioritized set of behaviors** that compete or preempt each other |
| The system has well-defined **modes** (idle, teach, run, fault) with controlled entry and exit | Behaviors must be **re-evaluated continuously** against the world |
| **Auditability** matters, such as a regulated or safety-argued sequence | **Modularity and reuse** matter, and teams add behaviors incrementally |
| A **human operator** must gate or approve transitions | Behaviors are composed from a **library of subtrees** by different developers |
| The current state must be a **single, loggable value** | Interrupts, recoveries, and fallbacks multiply over time |
| The team already works in a statechart or PLC sequential-function-chart idiom | The ecosystem already provides a BT executor (for example, a navigation stack) |

### Decision Flow

```mermaid
flowchart TD
    A["Define the task-level behavior"] --> B{"Must running work be preempted by world changes, from many triggers?"}
    B -- "Yes" --> C{"Is strict, auditable phase ordering also required?"}
    B -- "No, few or none" --> D{"Is the logic mainly a phased procedure or protocol?"}
    C -- "Yes" --> H["Hybrid: FSM for modes, BT inside the active mode"]
    C -- "No" --> E["Behavior tree"]
    D -- "Yes" --> F["State machine"]
    D -- "No" --> G{"Do behaviors need reuse across many missions?"}
    G -- "Yes" --> E
    G -- "No" --> F
    H --> I{"Does an operator need to gate transitions?"}
    I -- "Yes" --> J["FSM owns the gated transitions; BT leaves stay non-blocking"]
    I -- "No" --> K["Keep the hybrid; expose BT status for monitoring"]
```

### Weighted Scoring

When the choice is not obvious, score each option against weighted criteria. For options $k$ and criteria $i$ with weights $w_i$ (summing to 1) and scores $s_{k,i} \in \{1,\dots,5\}$:

$$S_k = \sum_{i} w_i \, s_{k,i}$$

**Example** (a mobile manipulation service robot; the scores are illustrative judgments, not measurements [Speculation])

| Criterion | Weight | FSM score | BT score |
| --- | --- | --- | --- |
| Reactivity to world changes | 0.25 | 2 | 5 |
| Modularity and reuse | 0.20 | 3 | 5 |
| Verifiability and auditability | 0.20 | 5 | 3 |
| Operator supervision | 0.15 | 4 | 2 |
| Team familiarity | 0.10 | 3 | 3 |
| Tooling and ecosystem fit | 0.10 | 4 | 4 |

$$S_{\text{FSM}} = 0.50 + 0.60 + 1.00 + 0.60 + 0.30 + 0.40 = 3.40$$



$$S_{\text{BT}} = 1.25 + 1.00 + 0.60 + 0.30 + 0.30 + 0.40 = 3.85$$

Treat a near tie as a signal to consider a hybrid. The weights should come from project risk, not from preference. A system with a hard operator-approval requirement would raise the supervision weight and could flip the result.

### Scenario Guide

| Scenario | Suggested structure | Rationale |
| --- | --- | --- |
| Fixed pick-and-place cell with a defined cycle | FSM | A linear cycle with a few failure branches, and the cycle position is easy to log |
| Mobile manipulation with obstacles and battery limits | BT, optionally under an FSM mode layer | Frequent preemption and recovery |
| Autonomous docking or calibration sequence | FSM | A strict protocol where order and completeness matter |
| Supervised inspection with operator approval | FSM (operator-gated) with BT leaves | Gated transitions and auditable progress |
| Social or interactive robot with many simultaneous drives | BT | Priority-based, reactive action selection |
| Industrial line sequencing aligned with PLC practice | FSM or statechart | Matches the existing sequential-control idiom |
| Multi-robot coordination at the task level | BT per robot, FSM for protocol steps | Reactive local behavior with explicit negotiation protocols |

### Hybrid Architectures

#### Mode FSM with Mission BT

The FSM owns coarse operating modes and safety transitions. The BT handles mission logic only while the machine is in the mission mode.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="13">
<title>Hybrid Architecture: Mode FSM with Mission Behavior Tree (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Hybrid Architecture: Mode FSM with Mission Behavior Tree (svg_diagram)</text>
<rect x="30" y="120" width="120" height="50" rx="10" fill="none" stroke="currentColor" stroke-width="2" />
<text x="90" y="150" text-anchor="middle" font-weight="bold" fill="currentColor">IDLE</text>
<rect x="240" y="50" width="300" height="205" rx="12" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">MISSION (ticks a behavior tree)</text>
<rect x="330" y="85" width="120" height="30" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="105" text-anchor="middle" font-size="12" fill="currentColor">Fallback</text>
<rect x="262" y="150" width="136" height="30" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="330" y="170" text-anchor="middle" font-size="12" fill="currentColor">ReactiveSequence</text>
<rect x="425" y="150" width="90" height="30" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="470" y="170" text-anchor="middle" font-size="12" fill="currentColor">Dock</text>
<rect x="262" y="210" width="80" height="30" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="302" y="230" text-anchor="middle" font-size="12" fill="currentColor">BatteryOK</text>
<rect x="352" y="210" width="80" height="30" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="392" y="230" text-anchor="middle" font-size="12" fill="currentColor">Navigate</text>
<line x1="375" y1="115" x2="340" y2="150" stroke="currentColor" stroke-width="1.5" />
<line x1="405" y1="115" x2="460" y2="150" stroke="currentColor" stroke-width="1.5" />
<line x1="315" y1="180" x2="302" y2="210" stroke="currentColor" stroke-width="1.5" />
<line x1="345" y1="180" x2="385" y2="210" stroke="currentColor" stroke-width="1.5" />
<rect x="610" y="120" width="120" height="50" rx="10" fill="none" stroke="currentColor" stroke-width="2" />
<text x="670" y="150" text-anchor="middle" font-weight="bold" fill="currentColor">FAULT</text>
<line x1="150" y1="135" x2="240" y2="135" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="195" y="127" text-anchor="middle" font-size="11" fill="currentColor">start</text>
<line x1="240" y1="160" x2="150" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="195" y="176" text-anchor="middle" font-size="11" fill="currentColor">tree done</text>
<line x1="540" y1="145" x2="610" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="575" y="137" text-anchor="middle" font-size="11" fill="currentColor">estop</text>
<path d="M670,170 L670,290 L90,290 L90,172" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="283" text-anchor="middle" font-size="11" fill="currentColor">reset (estop cleared)</text>
</svg>

**Example**

```python
class ModeFSM:
    """Owns coarse modes and safety; ticks the mission tree only in MISSION."""

    def __init__(self, mission_tree):
        self.mode = "IDLE"
        self.tree = mission_tree

    def step(self, ctx, command=None):
        # Safety transition: highest priority, valid from any mode
        if ctx.get("estop") and self.mode != "FAULT":
            if self.mode == "MISSION":
                self.tree.halt(ctx)   # cancel in-flight work cleanly
            self.mode = "FAULT"
            return self.mode

        if self.mode == "IDLE" and command == "start":
            self.mode = "MISSION"
        elif self.mode == "MISSION":
            status = self.tree.tick(ctx)
            if status != RUNNING:
                self.mode = "IDLE"
        elif self.mode == "FAULT" and command == "reset" and not ctx.get("estop"):
            self.mode = "IDLE"
        return self.mode
```

The mode layer stays small and auditable, and the reactive complexity lives in the tree. Note that `step` calls `halt` on the tree when it leaves `MISSION` abnormally, because a tree that is simply no longer ticked leaves its `RUNNING` actions active.

#### Other Combination Patterns

| Pattern | Description | Use when |
| --- | --- | --- |
| BT leaf wrapping an FSM | A leaf action runs a protocol machine to completion and reports one status | One step is a strict multi-phase procedure inside a reactive mission |
| FSM state running a BT | An FSM state ticks a subtree until it returns a terminal status | A phased procedure has one phase with reactive internals |
| Hierarchical FSM only | Superstates share interrupt transitions | The team wants one formalism and the framework supports nesting |
| BT with explicit mode variable | A blackboard `mode` key gates branches via conditions | Few modes, with logic that is mostly reactive |

### Operational Considerations

| Concern | State Machine | Behavior Tree |
| --- | --- | --- |
| Observability | Log the active state and the outcome | Log per-node status snapshots, and keep recordings for replay |
| Debugging | Trace the sequence of `(state, outcome)` pairs | Inspect which branch preempted which, and why a condition flipped |
| Testing | Check that every outcome has a target and every terminal outcome is reachable | Script blackboard inputs over many ticks and assert statuses, including the halt path |
| Data flow | Userdata or blackboard keys declared per state | Blackboard with implicit coupling between nodes; restrict write access |
| Timing | Bounded by each state's poll period or blocking duration | Reaction latency bounded by the tick period plus the worst-case single-tick duration: $t_{react} \le T_{tick} + t_{tick,max}$ |
| Cleanup on preemption | Exit callbacks or cancellation handlers | Halt callbacks on every `RUNNING`-capable node |
| Authoring tools | Visual editors exist for some FSM frameworks | Visual editors exist for BT frameworks, with XML as the common interchange format |

### Migration Signals

#### From FSM toward BT

- The same interrupt outcome (low battery, obstacle) is copy-pasted into many states.
- Adding one new behavior requires editing the transition tables of several existing states.
- The state diagram is dominated by recovery edges that all lead to the same handler.
- Developers describe the logic as "if X is true at any time, drop everything and do Y."

#### From BT toward FSM

- The blackboard accumulates mode flags that conditions read to decide which branch is active, which reimplements states informally.
- Memory composites and one-shot decorators are stacked to enforce ordering.
- Reviewers cannot answer "what is the system doing now?" without reading several node statuses.
- A strict sequence with required completion order is split into many conditions, and the order is hard to see.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Choosing by familiarity alone | Structural fit problems appear as the system grows | Score the criteria above with the real requirements |
| Using a BT as a disguised FSM through mode flags | Hidden state, hard to verify | Move the modes to an explicit FSM layer |
| Duplicating interrupt edges across states | Maintenance errors and missed cases | Use a superstate, a reactive fallback, or a hybrid |
| Blocking calls in leaves or states | Loss of reactivity or stalled cycles | Make work non-blocking and poll for completion |
| Dropping a `RUNNING` action without halting it | Orphaned goals or continued motion | Implement halt and exit handlers and test the preemption path |
| Putting high-rate control in the task layer | Missed deadlines, jitter | Keep real-time loops in controllers, and let the task layer select behaviors |
| Expecting identical timing across frameworks | Surprising one-tick differences | Define the executor semantics and test the traces |

### Framework Mapping

| Formalism | Frameworks (refresher) |
| --- | --- |
| Outcome-based state machines | SMACH (Python, ROS 1), FlexBE (Python with graphical editor and operator autonomy levels), YASMIN (ROS 2, Python and C++) |
| Statecharts and hierarchical machines | SMACC2 (ROS 2, C++) and general statechart libraries; check each framework's nesting and shared-transition support |
| Behavior trees | BehaviorTree.CPP (C++, XML trees, typed ports), py_trees (Python, blackboard permissions), Groot (visual editor and monitor for BehaviorTree.CPP) |

**Conclusion**

Choose by the structure of the problem. Use a **state machine** when the task is a controlled sequence of phases, when operator gating or auditability dominates, or when the current state must be one explicit value. Use a **behavior tree** when behaviors compete by priority, when interrupts and recoveries multiply, or when reusable subtrees are the main unit of development. Use a **hybrid** when the system has both coarse operating modes and reactive mission logic: an FSM owns modes and safety transitions, and a BT runs inside the active mode. In every case, keep leaves non-blocking, implement halt and exit handlers, keep real-time control outside the task layer, and test the preemption paths.

**Related Topics**

- Hierarchical state machines and statecharts
- Behavior tree composite semantics (reactive versus memory variants)
- Blackboard design, key ownership, and thread safety
- Formal verification of FSMs (reachability, deadlock analysis, model checking)
- Safety supervisors and watchdogs beneath task-level control
- Task planning (PDDL and HTN) producing executable trees or machines
- Runtime monitoring, logging, and replay of task execution
- Operator-in-the-loop autonomy and approval gating
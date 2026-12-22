## Finite State Machines


### Overview

A **finite state machine (FSM)** is a mathematical model of computation with a finite number of states, a set of inputs (events), and rules that determine transitions between states. FSMs are the foundational formalism for **discrete event systems (DES)** in robotics and automation: PLC sequencing, robot task supervision, protocol handlers, mode management in mobile robots, gripper and conveyor control, and safety interlocks all reduce to FSMs or their extensions.

Unlike continuous-time dynamic models described by differential equations, an FSM evolves only when discrete events occur. Its behavior is fully determined by the current state and the incoming event (deterministic case), which makes it analyzable, verifiable, and directly implementable in software or logic hardware.

**Key Points**

- An FSM has finite memory: its entire history is summarized by the current state.
- FSMs recognize exactly the **regular languages**; they cannot count unboundedly (for example, matching arbitrarily nested parentheses).
- Determinism, completeness, and reachability are the primary design-quality properties to verify.
- Practical designs extend the basic model with hierarchy, concurrency, timers, and data variables, at the cost of the simple analytical guarantees.

---

### 1. Formal Definition

#### 1.1 Deterministic Finite Automaton (DFA) as Recognizer

A DFA is a 5-tuple:

$$M = (Q, \Sigma, \delta, q_0, F)$$

- $Q$: finite set of states
- $\Sigma$: finite input alphabet (events)
- $\delta: Q \times \Sigma \to Q$: transition function
- $q_0 \in Q$: initial state
- $F \subseteq Q$: set of accepting (marked) states

The **extended transition function** $\hat{\delta}: Q \times \Sigma^* \to Q$ is defined recursively:

$$\hat{\delta}(q, \varepsilon) = q, \qquad \hat{\delta}(q, wa) = \delta(\hat{\delta}(q, w), a)$$

The **language** accepted is $L(M) = \{ w \in \Sigma^* \mid \hat{\delta}(q_0, w) \in F \}$.

#### 1.2 Nondeterministic Finite Automaton (NFA)

An NFA replaces $\delta$ with $\delta: Q \times (\Sigma \cup \{\varepsilon\}) \to 2^Q$, allowing multiple or spontaneous ($\varepsilon$) transitions. NFAs and DFAs accept the same class of languages. The **subset construction** converts an NFA with $n$ states into a DFA with up to $2^n$ states (worst case exponential blow-up).

#### 1.3 Transducers: Moore and Mealy Machines

For control, the machine must produce outputs, not only accept or reject.

**Moore machine:** output depends on state only.

$$M = (Q, \Sigma, \Lambda, \delta, \lambda, q_0), \quad \lambda: Q \to \Lambda$$

**Mealy machine:** output depends on state and input.

$$\lambda: Q \times \Sigma \to \Lambda$$

| Property | Moore | Mealy |
| --- | --- | --- |
| Output function | $\lambda(q)$ | $\lambda(q, \sigma)$ |
| Output timing | Changes on state entry (synchronous with clock) | Can change immediately with input (may glitch if asynchronous) |
| State count | Typically more states | Typically fewer states |
| Robustness to input noise | Higher (outputs isolated from inputs) | Lower |

Any Mealy machine can be converted to an equivalent Moore machine (and vice versa), usually with a change in state count.

#### 1.4 Supervisory-Control View (Controlled DES)

In Ramadge-Wonham supervisory control theory, the plant is an automaton $G = (Q, \Sigma, \delta, q_0, Q_m)$ where $\Sigma = \Sigma_c \cup \Sigma_{uc}$ splits into **controllable** events (can be disabled by a supervisor) and **uncontrollable** events (cannot). The generated language is $L(G)$ and the marked language is $L_m(G)$. A supervisor $S$ restricts $G$ so that the closed-loop language satisfies a specification $K$. Existence of such a supervisor is characterized by **controllability**:

$$\overline{K}\,\Sigma_{uc} \cap L(G) \subseteq \overline{K}$$

where $\overline{K}$ is the prefix closure of $K$. The condition states that no uncontrollable event, once feasible in the plant, may leave the prefix-closed specification.

---

### 2. Representations

#### 2.1 State Transition Diagram

Nodes are states, directed edges are transitions labeled `event / output` (Mealy) or `event` (Moore, with output on the node).

**Example: pick-and-place gripper controller**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Approaching: start_cmd
    Approaching --> Grasping: at_target
    Grasping --> Lifting: grip_closed
    Grasping --> Fault: grip_timeout
    Lifting --> Placing: at_place_pos
    Placing --> Releasing: at_place_target
    Releasing --> Idle: grip_open
    Fault --> Idle: reset
    Approaching --> Fault: obstacle_detected
```

#### 2.2 Transition Table

| State | `start_cmd` | `at_target` | `grip_closed` | `grip_timeout` | `reset` |
| --- | --- | --- | --- | --- | --- |
| Idle | Approaching | Idle | Idle | Idle | Idle |
| Approaching | Approaching | Grasping | Approaching | Approaching | Approaching |
| Grasping | Grasping | Grasping | Lifting | Fault | Grasping |
| Fault | Fault | Fault | Fault | Fault | Idle |

Unspecified events keep the state unchanged (self-loop). Making this explicit is what **completeness** means: every state defines a response to every event.

#### 2.3 Matrix and Algebraic Forms

For an NFA or a labeled graph, the transition structure can be encoded as adjacency matrices $A_\sigma \in \{0,1\}^{n \times n}$, one per event. Acceptance of a word $w = \sigma_1 \cdots \sigma_k$ is then:

$$\pi_0^T A_{\sigma_1} A_{\sigma_2} \cdots A_{\sigma_k} \mathbf{f} > 0$$

where $\pi_0$ is the indicator vector of the initial state and $\mathbf{f}$ is the indicator vector of accepting states. This formulation supports reachability computation and connects FSMs to Markov-chain analysis when entries become probabilities.

#### 2.4 Regular Expressions and Equivalence

Kleene's theorem states that regular expressions, DFAs, and NFAs are equivalent in expressive power. Sequences such as "start, then zero or more retries, then done" map directly to \texttt{start\ (retry)^*\ done}
.

---

### 3. Design and Analysis Properties

#### 3.1 Reachability and Trim Automata

A state $q$ is **reachable** if there exists $w \in \Sigma^*$ with $\hat{\delta}(q_0, w) = q$. A state is **coreachable** (or live) if some path leads to a marked state. An automaton is **trim** if every state is both reachable and coreachable.

Reachable set computation is a breadth-first search with complexity $O(|Q| \cdot |\Sigma|)$ for a DFA.

- **Unreachable states** are dead design and can be removed.
- **Non-coreachable states** indicate **deadlock** (no transition available) or **livelock** (cycles that never reach a marked state).

#### 3.2 Determinism and Completeness

- **Deterministic:** for each $(q, \sigma)$ at most one successor. Required for predictable controllers.
- **Complete:** for each $(q, \sigma)$ at least one successor. Required for total-function implementation.

Incomplete or nondeterministic specifications are common sources of field bugs, as behavior for unspecified pairs then depends on implementation.

#### 3.3 DFA Minimization

Two states $p, q$ are **equivalent** if for all $w \in \Sigma^*$, $\hat{\delta}(p, w) \in F \iff \hat{\delta}(q, w) \in F$. The **minimal DFA** for a regular language is unique up to isomorphism (Myhill-Nerode theorem).

**Hopcroft's algorithm** partitions states by refinement in $O(|\Sigma|\,|Q| \log |Q|)$ time:

1. Start with partition $\{F, Q \setminus F\}$.
2. Repeatedly split a block $B$ if some event $\sigma$ sends its members into different blocks.
3. Stop when no block splits. Each final block becomes one state.

**Myhill-Nerode:** the number of states in the minimal DFA equals the number of equivalence classes of the relation $x \sim_L y \iff \forall z: xz \in L \Leftrightarrow yz \in L$. A language with infinitely many classes (for example, $\{a^n b^n\}$) is not regular.

#### 3.4 Closure and Composition

Regular languages are closed under union, intersection, complement, concatenation, and Kleene star. Intersection is realized by the **product construction**:

$$M_1 \times M_2 = (Q_1 \times Q_2,\ \Sigma,\ \delta((q_1,q_2),\sigma) = (\delta_1(q_1,\sigma), \delta_2(q_2,\sigma)),\ (q_{0,1}, q_{0,2}),\ F_1 \times F_2)$$

**Synchronous (parallel) composition** $G_1 \| G_2$ lets components move independently on private events and jointly on shared events. Its state space can reach $|Q_1| \cdot |Q_2|$, which is the source of **state explosion** in multi-component systems: $n$ components with $k$ states each can yield $k^n$ composite states.

---

### 4. Implementation Patterns

#### 4.1 Switch-Case (Table-Free)

```c
typedef enum { IDLE, APPROACHING, GRASPING, LIFTING, FAULT } State;
typedef enum { EV_START, EV_AT_TARGET, EV_GRIP_CLOSED, EV_TIMEOUT, EV_RESET } Event;

State step(State s, Event e) {
    switch (s) {
    case IDLE:
        if (e == EV_START) return APPROACHING;
        break;
    case APPROACHING:
        if (e == EV_AT_TARGET) return GRASPING;
        break;
    case GRASPING:
        if (e == EV_GRIP_CLOSED) return LIFTING;
        if (e == EV_TIMEOUT)     return FAULT;
        break;
    case FAULT:
        if (e == EV_RESET) return IDLE;
        break;
    default:
        return FAULT;  /* defensive: illegal state value */
    }
    return s;          /* unhandled event: stay */
}
```

Simple and readable, but adding states and events scales poorly and unhandled pairs are easy to miss without static checks.

#### 4.2 Table-Driven

```c
#define N_STATES 5
#define N_EVENTS 5

static const State T[N_STATES][N_EVENTS] = {
    /*            START        AT_TARGET  GRIP_CLOSED TIMEOUT  RESET */
    /* IDLE  */  {APPROACHING, IDLE,      IDLE,       IDLE,    IDLE},
    /* APPR  */  {APPROACHING, GRASPING,  APPROACHING, APPROACHING, APPROACHING},
    /* GRASP */  {GRASPING,    GRASPING,  LIFTING,    FAULT,   GRASPING},
    /* LIFT  */  {LIFTING,     LIFTING,   LIFTING,    LIFTING, LIFTING},
    /* FAULT */  {FAULT,       FAULT,     FAULT,      FAULT,   IDLE},
};

State step(State s, Event e) { return T[s][e]; }
```

The table is data, so it can be generated from a specification, checked for completeness, and reviewed by non-programmers. Memory cost is $O(|Q|\,|\Sigma|)$.

#### 4.3 State Pattern (Object-Oriented) and Function Pointers

Each state is an object or function implementing `on_event()`, `on_entry()`, and `on_exit()`. This suits languages with polymorphism and gives natural places for entry and exit actions.

#### 4.4 Python Example with Actions and Guards

```python
from enum import Enum, auto

class S(Enum):
    IDLE = auto(); APPROACH = auto(); GRASP = auto(); LIFT = auto(); FAULT = auto()

TRANSITIONS = {
    (S.IDLE,     "start"):       (S.APPROACH, lambda ctx: ctx.setdefault("log", []).append("moving")),
    (S.APPROACH, "at_target"):   (S.GRASP,    lambda ctx: ctx["log"].append("closing gripper")),
    (S.GRASP,    "grip_closed"): (S.LIFT,     lambda ctx: ctx["log"].append("lifting")),
    (S.GRASP,    "timeout"):     (S.FAULT,    lambda ctx: ctx["log"].append("fault")),
    (S.FAULT,    "reset"):       (S.IDLE,     lambda ctx: ctx["log"].append("reset")),
}

class FSM:
    def __init__(self):
        self.state = S.IDLE
        self.ctx = {}

    def dispatch(self, event):
        key = (self.state, event)
        if key not in TRANSITIONS:
            return False              # event ignored in this state
        nxt, action = TRANSITIONS[key]
        action(self.ctx)              # transition action
        self.state = nxt
        return True

fsm = FSM()
for ev in ["start", "at_target", "grip_closed"]:
    fsm.dispatch(ev)
print(fsm.state, fsm.ctx["log"])
```

**Output:**



```
S.LIFT ['moving', 'closing gripper', 'lifting']
```

#### 4.5 Libraries and Tools

- **Python:** `transitions`, `python-statemachine`.
- **ROS ecosystem:** SMACH (ROS 1), FlexBE, and behavior trees (BehaviorTree.CPP) as an alternative for task-level logic. Availability and maintenance status vary by ROS distribution.
- **C++:** Boost.Statechart, Boost.MSM (Meta State Machine), SML.
- **Model-based:** Simulink Stateflow, UML/SysML state machines, SCXML (W3C standard for statecharts).
- **PLC:** IEC 61131-3 Sequential Function Charts and Structured Text `CASE` statements.
- **Verification:** model checkers such as NuSMV, SPIN, and UPPAAL (timed).

---

### 5. Extensions Beyond Basic FSMs

#### 5.1 Hierarchical State Machines (Statecharts)

Harel statecharts add:

- **Superstates (nesting):** transitions defined on a superstate apply to all substates, eliminating duplicated edges (for example, one `emergency_stop` transition on the `Operating` superstate covers all its substates).
- **Orthogonal regions (concurrency):** independent sub-machines run in parallel within one state, avoiding the Cartesian-product explosion.
- **History states:** resume the last active substate upon re-entry.
- **Entry, exit, and do-activities.**

UML state machines and SCXML implement these concepts. Event-processing semantics (run-to-completion, event deferral, conflict resolution) differ between tools and must be checked in the target tool's documentation.

#### 5.2 Extended FSMs (EFSM)

Add data variables $V$ and guarded transitions:

$$\sigma\,[g(V)]\,/\,V := u(V)$$

A guard $g$ enables the transition and an update $u$ modifies variables. EFSMs are compact (a counter of retries requires one variable instead of many states) but the reachable state space becomes $|Q| \times |\mathrm{dom}(V)|$ and, with unbounded variables, analysis is undecidable in general.

#### 5.3 Timed Automata

Add real-valued clocks $x \in X$ with guards such as $x \le 5$ and resets. Reachability is decidable using the **region/zone abstraction** (Alur-Dill). Used to verify timeouts, watchdogs, and real-time deadlines. UPPAAL is the standard tool.

#### 5.4 Petri Nets (Comparison)

Petri nets model concurrency and resource sharing with places, transitions, and tokens. They represent unbounded counters (in contrast to FSMs) and give compact models of concurrent processes. The reachability graph of a bounded Petri net is an FSM.

#### 5.5 Probabilistic and Weighted Automata

Markov chains and Markov decision processes (MDPs) attach probabilities to transitions. Used for reliability analysis and planning under uncertainty.

#### 5.6 Behavior Trees versus FSMs

| Aspect | FSM | Behavior tree |
| --- | --- | --- |
| Structure | Graph of states and transitions | Tree of nodes ticked from the root |
| Reactivity | Event-driven | Re-evaluated each tick |
| Modularity | Transitions couple states | Subtrees are reusable and self-contained |
| Scaling | Edge count can grow quadratically | Typically grows more linearly with behaviors |

Both are common in robotics task logic. Choice depends on team practice and the need for formal analysis (FSMs generally support more direct verification).

---

### 6. Formal Verification

#### 6.1 Properties

Properties are commonly stated in temporal logic:

- **Safety** ("something bad never happens"): $\mathbf{G}\,\neg(\text{gripper\_open} \wedge \text{arm\_moving\_fast} \wedge \text{payload\_held})$
- **Liveness** ("something good eventually happens"): $\mathbf{G}(\text{request} \Rightarrow \mathbf{F}\,\text{grant})$
- **Reachability**, **deadlock freedom**, and **fairness** conditions.

#### 6.2 Model Checking

Explicit-state model checking enumerates the reachable state graph and checks a property, returning a **counterexample trace** when violated. Symbolic checking (BDDs, SAT/SMT) handles larger spaces. Complexity is dominated by state explosion; mitigations include abstraction, partial-order reduction, symmetry reduction, and compositional reasoning.

#### 6.3 Supervisor Synthesis

Given plant $G$ and specification $E$, compute the **supremal controllable sublanguage** $\sup C(K)$ with $K = L(G) \cap L(E)$. The algorithm iteratively removes states from which an uncontrollable event leads outside the specification until a fixed point is reached. Tools include Supremica and libFAUDES.

#### 6.4 Testing

- **State coverage:** every state visited.
- **Transition coverage:** every edge exercised.
- **W-method / Wp-method:** generates test suites that detect output and transfer faults for a bounded number of extra states.
- **Property-based and fuzz testing** on the event stream.

---

### 7. Practical Design Guidelines for Robotics and Automation

1. **Define events precisely.** Separate external events (sensor edges, commands) from internal events (timeouts, completion flags), and debounce noisy sensors before they become events.
2. **Make the machine total.** Specify behavior for every state-event pair, including a defined response (ignore, log, or fault) for unexpected events.
3. **Include explicit fault and safe states** reachable from every operating state via a single high-priority event (for example, e-stop), ideally implemented using a superstate.
4. **Use timeouts for every waiting state** to prevent silent deadlock when a sensor or actuator fails.
5. **Keep actions short and non-blocking** in the transition handler; long computations belong in separate tasks. Real-time behavior depends on scheduler and platform.
6. **Separate the FSM from I/O.** Feed the FSM abstract events and have it emit abstract commands, so it can be unit-tested with scripted event sequences and simulated plants.
7. **Prefer Moore-style outputs** (outputs associated with states) for safety-critical actuation, since outputs then change only on defined state entry.
8. **Guard against state explosion** by using hierarchy and orthogonal regions, or decomposing into communicating machines with narrow interfaces.
9. **Log state transitions** with timestamps for post-hoc diagnosis.
10. **Version and review the transition table** as a controlled artifact.

**Example: Complexity of a conveyor cell.** Three independent conveyors, each with states {Stopped, Running, Jammed} (3 states), yield $3^3 = 27$ composite states in a flat model. Modeling them as three orthogonal regions requires only 9 states to draw, with cross-coupling captured in a small number of synchronizing events.

---

### 8. Worked Example: Supervisor for a Shared Workspace

Two robots $R_1$ and $R_2$ share a zone $Z$. Each robot is an automaton with states {Outside, Inside} and events $\text{enter}_i$ (controllable), $\text{exit}_i$ (uncontrollable, the robot leaves when done).

**Specification:** never both Inside simultaneously (mutual exclusion).

**Plant:** $G = G_1 \| G_2$ with 4 composite states: (Out,Out), (In,Out), (Out,In), (In,In).

**Synthesis:** the forbidden state (In,In) is reached only via $\text{enter}_1$ from (Out,In) or $\text{enter}_2$ from (In,Out). Both are controllable, so the supervisor disables $\text{enter}_1$ at (Out,In) and $\text{enter}_2$ at (In,Out). Resulting supervisor has states {(Out,Out), (In,Out), (Out,In)} and satisfies controllability because the only disabled events are controllable.

If instead $\text{enter}_i$ were uncontrollable (for example, a robot that cannot be held), the specification would not be controllable, and the supervisor would need to act earlier (by disabling a preceding controllable event) or the specification would have to be relaxed.

```mermaid
stateDiagram-v2
    [*] --> OutOut
    OutOut --> InOut: enter1
    OutOut --> OutIn: enter2
    InOut --> OutOut: exit1
    OutIn --> OutOut: exit2
    note right of InOut: enter2 disabled here
    note right of OutIn: enter1 disabled here
```

---

### 9. Limitations

- **Finite memory:** cannot represent unbounded counters or stacks without state-space blow-up (use pushdown automata, EFSMs, or Petri nets).
- **No native continuous dynamics:** hybrid automata are required when continuous state evolution and discrete switching interact.
- **State explosion** under parallel composition.
- **Diagram sprawl:** flat diagrams become unreadable beyond a few dozen states, motivating hierarchy.
- **Semantic ambiguity** across tools (event queuing, priority, simultaneous events), so behavior may vary between implementations.

---

**Conclusion**

Finite state machines provide a compact, analyzable, and directly implementable formalism for the discrete logic of robotic and automated systems. Their formal foundations (DFA/NFA equivalence, minimization, closure under product composition, and supervisory control theory) support rigorous verification and synthesis, while practical extensions (hierarchy, guards, timers, concurrency) make them usable at industrial scale. Sound practice combines total, deterministic specifications with explicit fault handling, timeout-guarded waiting states, separation from I/O, and automated verification.

**Related Topics**

- Supervisory control theory and supremal controllable sublanguages
- Hierarchical state machines and Harel statecharts
- Timed automata and UPPAAL verification
- Petri nets and concurrency modeling
- Hybrid automata and hybrid systems verification
- Temporal logics (LTL, CTL) and model checking
- Behavior trees for robot task planning
- Regular expressions, Kleene's theorem, and Myhill-Nerode
- IEC 61131-3 Sequential Function Charts and PLC state logic
- Runtime verification and monitor synthesis
- Probabilistic automata and MDP-based planning
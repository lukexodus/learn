## Verification of Behavior Trees, State Machines, and Neural Networks


### Overview

Robot software is organized into three kinds of artifact, and each needs a different verification approach.

- **State machines** encode operating modes and safety interlocks: Idle, Moving, Holding, Fault.
- **Behavior trees (BTs)** encode task-level decision logic as a tree that is re-evaluated ("ticked") at a fixed rate. Nodes return `SUCCESS`, `FAILURE`, or `RUNNING`.
- **Neural networks (NNs)** implement perception, prediction, or control policies that no one wrote by hand and that have no human-readable specification.

State machines and BTs are discrete reactive programs with small structured state spaces, so exhaustive analysis (model checking) is usually feasible. Neural networks are continuous, high-dimensional functions. They are verified by reasoning about **sets of inputs** with bound propagation, constraint solving, or probabilistic certification.

**Key Points**

- Verification is relative to a **model** and a **specification**. A machine-checked result about a BT or FSM abstraction does not cover the executor, timing, hardware, or environment unless those are modeled or monitored.
- **Semantics must match the executor.** Hierarchical state machines and BT libraries differ in how they handle transition priority, `RUNNING`, memory nodes, and event queues. Verify the semantics that actually run on the robot.
- Common structural defects in FSMs and BTs (missing safety-event handlers, fallbacks that fall through on failure, stale preconditions) are found by lightweight explicit-state checks long before heavier tools are needed.
- Neural-network verification of ReLU networks is **NP-complete** in general. Practical tools trade **completeness** (an exact answer) for **scalability** (bound propagation that may answer "unknown").
- A network certificate holds only for the **input region and property** stated. It says nothing about inputs outside that region, which is why runtime monitors of the operational domain belong in the assurance argument.
- Composition matters more than any single artifact. A network's verified output guarantee becomes an **assumption** for the BT or state machine that consumes it, and a monitor should check that assumption at run time.

### Foundations

#### Background refreshers

- **Model checking** exhaustively explores the reachable states of a finite model and reports either "property holds" or a **counterexample trace**.
- **Linear Temporal Logic (LTL)** states properties of each execution using $X$ (next), $F$ (eventually), $G$ (always), and $U$ (until). **Computation Tree Logic (CTL)** adds path quantifiers: $A$ (all paths) and $E$ (some path). For example, $AG\,EF\,\text{Idle}$ means "from every reachable state, Idle can still be reached".
- A **safety** property says something bad never happens and has finite counterexamples. A **liveness** property says something good eventually happens, and its counterexamples are infinite executions, so it usually needs fairness assumptions about the environment.
- An **assume-guarantee contract** pairs an assumption on a component's environment with a guarantee the component provides when the assumption holds.
- A **runtime monitor** checks one observed execution against a formal property and reports a verdict.

#### Types of evidence

| Evidence | Meaning | Typical source |
| --- | --- | --- |
| Proof | Holds for all behaviors of the model | Theorem prover, inductive invariant |
| Exhaustive check | Holds for all behaviors of a finite model | Model checker |
| Certified bound | Holds for every input in a stated region | NN bound propagation, SMT, MILP |
| Statistical bound | Holds with stated confidence | Randomized smoothing, sampling |
| Test evidence | No violation found on sampled executions | Coverage-based or adversarial testing |
| Runtime verdict | Holds on the observed execution | Monitor |

The strength of a system-level claim is that of its weakest link. A safety case that combines a model-checked BT with a statistically validated network is, overall, a statistical claim and should be reported as such.

#### Comparison of the three artifacts

| Aspect | State machine | Behavior tree | Neural network |
| --- | --- | --- | --- |
| State space | Finite control states plus optional data | Blackboard variables, node memory, action progress | Continuous, high-dimensional input space |
| Main properties | Interlocks, determinism, recoverability, deadlock freedom | Precondition before action, fallback coverage, no stuck `RUNNING`, mutual exclusion in parallel nodes | Local robustness, input-output bounds, monotonicity, fairness |
| Main techniques | Static checks, model checking, model-based testing | Translation to a transition system plus model checking, runtime monitors | Bound propagation, SMT/MILP, branch and bound, smoothing |
| Evidence type | Exhaustive on the model | Exhaustive on the model | Certificate on a region, or statistical |
| Typical limitation | Semantic variants, data and timing abstraction | Executor semantics, action outcome modeling | Scalability, specification gap, floating point |

```mermaid
flowchart TD
    A["Artifact to verify"] --> B{"Kind?"}
    B -->|"State machine"| C["Extract transition system with the executor's semantics"]
    B -->|"Behavior tree"| D["Encode ticks as transitions, actions as nondeterministic outcomes"]
    B -->|"Neural network"| E["Fix input region and property: robustness or input-output"]
    C --> F["Structural lint, then model checking with LTL and CTL"]
    D --> F
    E --> G{"Size and need for completeness?"}
    G -->|"Small or critical"| H["Complete methods: SMT, MILP, branch and bound"]
    G -->|"Large"| I["Incomplete methods: bound propagation, certified training, smoothing"]
    F --> J["Proof on the model or counterexample trace"]
    H --> J
    I --> K["Certificate on the region, or inconclusive"]
    J --> L["Runtime monitors guard the model assumptions"]
    K --> L
```

### State Machine Verification

#### Models and semantic variation points

A finite state machine is $M=(Q,q_0,\Sigma,\delta)$ with states $Q$, an initial state $q_0$, an event alphabet $\Sigma$, and a transition relation $\delta\subseteq Q\times\Sigma\times Q$. Mealy machines add outputs on transitions. **Extended** machines add data variables and guards, which makes the state space potentially infinite. **Hierarchical state machines (statecharts)** add nested states, orthogonal regions (parallel sub-machines), and history states.

Robotic frameworks that implement such machines include SMACH, FlexBE, and YASMIN, SCXML-based engines, and Simulink Stateflow [Unverified: framework maintenance status varies].

Statechart semantics have **variation points** that change which behaviors exist, so a model checker must be given the semantics of the executor in use:

| Variation point | Why it matters |
| --- | --- |
| Transition priority between parent and child states | Determines which of two enabled transitions fires |
| Run-to-completion step and internal event queue | Determines ordering of events generated by actions |
| Entry/exit action order on external versus internal transitions | Changes side effects such as stopping a motor |
| History states | Re-entry may restore a stale sub-state |
| Orthogonal regions sharing variables | Interleaving order creates races |
| Timeout events | Depend on the clock source and tick granularity |

#### Properties to verify

| Category | Property | Formal flavor |
| --- | --- | --- |
| Well-formedness | Deterministic transitions, valid initial state, no orphan states | Structural |
| Safety interlock | Emergency stop always leads to Fault: $G(\text{estop}\to X\,\text{Fault})$ | LTL |
| Forbidden behavior | Fault can only be left through a reset | Invariant on transitions |
| Reachability | Every state is reachable from the initial state | $EF$ |
| Recoverability | $AG\,EF\,\text{Idle}$ | CTL |
| Liveness | A started motion eventually completes, under fairness assumptions | LTL with fairness |
| Timing | Timeouts fire within bounds, dwell times respected | Timed automata, metric temporal logics |
| Conformance | Implementation behaves as the specification machine | Equivalence checking, conformance testing |

#### Techniques

1. **Structural linting** checks determinism, completeness for safety-critical events, reachability, and recoverability by graph traversal. It is cheap and catches many real defects.
2. **Model checking** translates the machine and its environment into the input language of a checker such as NuSMV, SPIN, or UPPAAL and checks LTL, CTL, or timed properties.
3. **Deductive verification** proves data-dependent invariants for extended machines with unbounded variables.
4. **Model-based testing** generates tests from the specification machine. Transition coverage and transition-pair coverage are common criteria. Conformance-testing methods such as the W-method give fault-detection guarantees when the implementation has a bounded number of extra states.
5. **Runtime monitoring** checks the same interlock properties on the deployed system, covering semantics the model abstracts away.

#### Example: structural and reachability checks

A mode machine for a pick-and-place arm. The draft contains two defects: no emergency-stop handler in `Holding`, and a shortcut out of `Fault` that bypasses reset.

```python
from collections import defaultdict, deque

STATES = ["Idle", "Moving", "Gripping", "Holding", "Fault"]
INIT, MUST_HANDLE = "Idle", ["estop"]

T = [
    ("Idle", "start", "Moving"), ("Moving", "arrived", "Gripping"),
    ("Gripping", "grip_ok", "Holding"), ("Holding", "release", "Idle"),
    ("Idle", "estop", "Fault"), ("Moving", "estop", "Fault"),
    ("Gripping", "estop", "Fault"),
    ("Fault", "reset", "Idle"),
    ("Fault", "start", "Moving"),            # defect: leaves Fault without a reset
]                                            # defect: no ("Holding", "estop", ...)

def reach(start, graph):
    seen, q = {start}, deque([start])
    while q:
        for n in graph[q.popleft()]:
            if n not in seen:
                seen.add(n)
                q.append(n)
    return seen

def check(T):
    problems, out = [], defaultdict(list)
    succ, pred = defaultdict(set), defaultdict(set)
    for s, e, d in T:
        out[(s, e)].append(d)
        succ[s].add(d)
        pred[d].add(s)
    # 1. determinism (the table has no guards, so duplicate keys are conflicts)
    for (s, e), ds in out.items():
        if len(set(ds)) > 1:
            problems.append(f"nondeterministic: ({s}, {e}) -> {sorted(set(ds))}")
    # 2. safety-critical events are handled in every state and routed to Fault
    for s in STATES:
        for e in MUST_HANDLE:
            if s != "Fault" and out.get((s, e)) != ["Fault"]:
                problems.append(f"unhandled safety event: ({s}, {e})")
    # 3. reachability from the initial state
    fwd = reach(INIT, succ)
    problems += [f"unreachable state: {s}" for s in STATES if s not in fwd]
    # 4. recoverability: every reachable state can return to INIT (AG EF Idle)
    back = reach(INIT, pred)
    problems += [f"no path back to {INIT}: {s}" for s in sorted(fwd - back)]
    # 5. Fault may only be left through Idle
    for s, e, d in T:
        if s == "Fault" and d not in ("Idle", "Fault"):
            problems.append(f"illegal exit from Fault: ({s}, {e}) -> {d}")
    return problems

problems = check(T)
print(f"{len(problems)} problem(s) in the draft machine:")
for p in problems:
    print("  -", p)

T_fixed = [t for t in T if t != ("Fault", "start", "Moving")] + [("Holding", "estop", "Fault")]
print("fixed machine:", check(T_fixed) or "no problems")
```

**Output**



```
2 problem(s) in the draft machine:
  - unhandled safety event: (Holding, estop)
  - illegal exit from Fault: (Fault, start) -> Moving
fixed machine: no problems
```

The first defect is a **completeness** gap on a safety event. In the draft, an emergency stop while holding a part is silently ignored. The second is a **forbidden edge** that lets the arm restart without the operator's reset. This check is purely structural. It does not model guards, data, timing, or hierarchy, so a clean result is a necessary condition and not a safety proof.

#### Example: model checking the same machine in NuSMV

The environment is modeled as a free input `event` that is chosen nondeterministically at every step.

```smv
MODULE main
VAR
  state : {Idle, Moving, Gripping, Holding, Fault};
  event : {no_event, start, arrived, grip_ok, release, estop, reset};
ASSIGN
  init(state) := Idle;
  next(state) := case
    event = estop & state != Fault     : Fault;       -- highest priority
    state = Idle     & event = start   : Moving;
    state = Moving   & event = arrived : Gripping;
    state = Gripping & event = grip_ok : Holding;
    state = Holding  & event = release : Idle;
    state = Fault    & event = reset   : Idle;
    TRUE                               : state;       -- unhandled events are ignored
  esac;

-- Safety interlock: an e-stop always yields Fault on the next step
LTLSPEC G (event = estop -> X (state = Fault))
-- Fault is left only through reset to Idle
LTLSPEC G (state = Fault -> X (state = Fault | state = Idle))
-- Recoverability
CTLSPEC AG EF (state = Idle)
-- Liveness: expected to FAIL, since the environment may never send `arrived`
-- (or may always preempt with estop), so a fairness or progress assumption is needed
LTLSPEC G (state = Moving -> F (state = Holding))
```

The first three specifications are expected to hold, and the fourth is expected to return a counterexample. Exact output formatting varies by NuSMV version [Unverified]. The failing liveness property illustrates a general rule: liveness claims require **explicit environment assumptions**. A bare fairness constraint on a single event is often insufficient, because the environment may satisfy it in other states while still preempting the property in the state of interest [Inference].

#### Common pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Verifying a flattened model whose semantics differ from the executor | Proof about the wrong machine | Take semantics from the deployed framework, and test the model against executions |
| Safety events handled only in some states | Interlock silently ignored | Check "must-handle" events in every state |
| Guards with side effects or timing dependence | Hidden nondeterminism | Keep guards pure, and model clocks explicitly |
| Event queue overflow or reordering ignored | Lost or reordered events | Bound the queue in the model and check overflow behavior |
| History states restoring stale sub-states | Unsafe resume after a fault | Clear history on fault, and verify re-entry |
| Unbounded data variables | Infinite state space | Abstract to finite domains, or use deductive proof |

### Behavior Tree Verification

#### Refresher on behavior trees

A behavior tree is a rooted tree whose internal nodes control the flow of execution and whose leaves are **conditions** (read-only checks) or **actions** (which command the robot). On every **tick** the root propagates a tick down the tree, and each node returns a status:

| Node | Behavior on tick |
| --- | --- |
| **Sequence** | Ticks children left to right. Returns `FAILURE` or `RUNNING` as soon as a child does. Returns `SUCCESS` if all succeed |
| **Fallback (Selector)** | Ticks children left to right. Returns `SUCCESS` or `RUNNING` as soon as a child does. Returns `FAILURE` if all fail |
| **Parallel** | Ticks all children, and combines statuses by a success/failure threshold |
| **Decorator** | Transforms one child's status (Inverter, ForceSuccess, Retry(n), Timeout) |
| **Condition** | Returns `SUCCESS` or `FAILURE` from the blackboard (shared key-value store) |
| **Action** | Starts or continues work, returning `RUNNING` while in progress |

Some libraries provide **reactive** variants, which re-evaluate earlier children on every tick and can preempt a running child, and **memory** variants, which resume at the running child. Differences in `RUNNING` handling, memory nodes, and parallel thresholds exist between libraries (for example BehaviorTree.CPP and py_trees) and between versions [Unverified: version-specific details], so extract the semantics from the executor you deploy.

#### Properties

| Category | Property |
| --- | --- |
| Well-formedness | Decorators have exactly one child. Subtree references are acyclic. Blackboard keys are defined and typed before use |
| Safety precondition | An action is ticked only when its safety precondition holds, for example $G(\text{ticked}_{Release}\to\text{holding}\wedge\text{at\_place})$ |
| Safety priority | When emergency stop is active, only the halt action is ticked |
| Mutual exclusion | Conflicting actions (two commands to one actuator) are never ticked in the same tick, especially under Parallel |
| Fallback coverage | Every failure of a critical action leads to a handled recovery or a safe state |
| Liveness | The goal is eventually reached, under stated assumptions on action outcomes: $GF\,\text{task\_done}$ with fairness |
| No stuck `RUNNING` | Every `RUNNING` action terminates or times out |
| Timing | Worst-case tick duration is smaller than the tick period |

#### Formal encoding

A BT can be translated into a **transition system** in which one tick is one transition. The environment (condition inputs and action outcomes) is nondeterministic.

| BT element | Encoding in a model checker |
| --- | --- |
| Tick | One global transition, composed with the environment |
| Sequence and Fallback | Status propagation: a child is ticked iff earlier siblings returned `SUCCESS` (Sequence) or `FAILURE` (Fallback) |
| Memory nodes | An extra state variable holding the index of the running child |
| Action leaf | Nondeterministic outcome (`SUCCESS`, `FAILURE`, `RUNNING`), constrained by an **action contract**, plus an effect on the blackboard |
| Condition leaf | Boolean expression over blackboard variables, with environment inputs left free |
| Retry and Timeout decorators | Counters or clocks in the state |
| Blackboard | Finite-domain state variables |
| Subtree | Inlined, or instantiated as a module |

The nondeterminism assigned to action outcomes is where the **action contracts** enter. A contract might say "MoveToPlace returns `SUCCESS` only if the arm reached the place pose". Verification of the BT then holds for any action behavior consistent with its contract, and the actions themselves are verified separately.

#### Example: explicit-state verification of a pick-and-place tree

The checker enumerates every nondeterministic action outcome and every emergency-stop input at each tick, and searches all reachable blackboard states for an action that is ticked while its precondition is false. It models reactive (memoryless) semantics, and `RUNNING` is treated as "no effect this tick, and the action may be preempted".

```python
from collections import deque
from typing import NamedTuple

SUCCESS, FAILURE, RUNNING = "SUCCESS", "FAILURE", "RUNNING"

class BB(NamedTuple):                       # blackboard: finite-domain variables
    estop: bool
    holding: bool
    at_pick: bool
    at_place: bool

COND = {
    "estop":    lambda s: s.estop,
    "no_estop": lambda s: not s.estop,
    "holding":  lambda s: s.holding,
}
# action: (safety precondition, effect applied when the tick returns SUCCESS)
ACT = {
    "Halt":        (lambda s: True,
                    lambda s: s),
    "MoveToPick":  (lambda s: not s.estop,
                    lambda s: s._replace(at_pick=True, at_place=False)),
    "Grasp":       (lambda s: s.at_pick and not s.estop,
                    lambda s: s._replace(holding=True)),
    "MoveToPlace": (lambda s: s.holding and not s.estop,
                    lambda s: s._replace(at_place=True, at_pick=False)),
    "Release":     (lambda s: s.at_place and s.holding and not s.estop,
                    lambda s: s._replace(holding=False)),
}

def seq(*c): return ("seq", c)
def fb(*c):  return ("fb", c)
def cond(n): return ("cond", n)
def act(n):  return ("act", n)

def _children(children, s, stop_on, final):
    results, frontier = [], [(s, ())]
    for child in children:
        nxt = []
        for st, v in frontier:
            for status, st2, v2 in tick(child, st):
                if status in stop_on:
                    results.append((status, st2, v + v2))
                else:
                    nxt.append((st2, v + v2))
        frontier = nxt
    return results + [(final, st, v) for st, v in frontier]

def tick(node, s):
    """All nondeterministic outcomes of one tick: (status, new blackboard, violations)."""
    kind, arg = node
    if kind == "cond":
        return [(SUCCESS if COND[arg](s) else FAILURE, s, ())]
    if kind == "act":
        pre, effect = ACT[arg]
        viol = () if pre(s) else (f"{arg} ticked with precondition false in {s}",)
        return [(RUNNING, s, viol), (FAILURE, s, viol), (SUCCESS, effect(s), viol)]
    if kind == "seq":
        return _children(arg, s, (FAILURE, RUNNING), SUCCESS)
    return _children(arg, s, (SUCCESS, RUNNING), FAILURE)      # "fb"

def verify(root):
    init = BB(False, False, False, False)
    seen, queue = {init}, deque([(init, 0)])
    while queue:
        s, depth = queue.popleft()
        for estop in (False, True):                  # the environment moves first
            for _, s2, viol in tick(root, s._replace(estop=estop)):
                if viol:
                    return f"VIOLATION at depth {depth + 1}: {viol[0]}"
                if s2 not in seen:
                    seen.add(s2)
                    queue.append((s2, depth + 1))
    return f"OK: {len(seen)} reachable blackboard states, no precondition violated"

task = [fb(cond("holding"), seq(act("MoveToPick"), act("Grasp"))),
        act("MoveToPlace"), act("Release")]

buggy = fb(seq(cond("estop"), act("Halt")),
           seq(*task))                                  # task branch has no e-stop guard
fixed = fb(seq(cond("estop"), act("Halt")),
           seq(cond("no_estop"), *task))                # guard condition added

print("buggy:", verify(buggy))
print("fixed:", verify(fixed))
```

**Output**



```
buggy: VIOLATION at depth 1: MoveToPick ticked with precondition false in BB(estop=True, holding=False, at_pick=False, at_place=False)
fixed: OK: 10 reachable blackboard states, no precondition violated
```

**Why the buggy tree fails.** The safety branch is `Sequence(estop?, Halt)`. If `Halt` returns `FAILURE` (for example, the stop command is rejected), the Sequence fails, the root **Fallback falls through** to the task branch, and the robot starts moving while the emergency stop is active. This defect is invisible in testing unless the test forces a failing `Halt`, yet it appears immediately in the exhaustive search. The guard `no_estop` at the head of the task branch is the standard fix. Alternative fixes are a `ForceSuccess` decorator on `Halt`, or an action contract stating that `Halt` never returns `FAILURE`.

**Scope of the result.** The model abstracts actions to atomic effects with nondeterministic outcomes. It does not cover action durations, preemption cleanup, tick timing, or blackboard races between asynchronous nodes.

#### Related research and tools

Research on BT verification includes frameworks that treat BTs as hybrid dynamical systems and give sufficient conditions for safety and finite-time success (Colledanchise and Ögren), work on modular verification of reactive architectures including BTs (Biggar and colleagues), and translators from BT libraries to model checkers (for example BehaVerify, which targets nuXmv from py_trees trees) as well as UPPAAL-based approaches. Names, scope, and maintenance status of these tools should be verified before adoption [Unverified].

#### Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Fallback falls through on a failed safety action | Task runs during emergency stop | Guard condition at the head of every non-safety branch |
| Memory Sequence ignores changed conditions | Stale precondition: the arm keeps moving after the guard turns false | Use reactive nodes for safety guards, or verify memory semantics explicitly |
| Parallel children writing the same blackboard key or actuator | Races, conflicting commands | Verify mutual exclusion, and give each resource a single owner |
| Unbounded Retry or `RUNNING` without Timeout | Livelock, stuck task | Bound retries, and add timeouts with a defined failure path |
| Action `halt()` leaves actuators energized | Unsafe state after preemption | Specify and test the halt contract of every action |
| Tick period shorter than worst-case tick duration | Missed deadlines, delayed reaction | Analyze or measure worst-case execution time |
| Mismatch between library semantics and the model | Proof about a different tree | Validate the model against recorded executions of the real executor |

### Neural Network Verification

#### Refresher and specifications

A feedforward ReLU network computes $f:\mathbb{R}^n\to\mathbb{R}^m$ by alternating affine maps and ReLU activations:

$$z_{k+1}=W_k\,x_k+b_k\qquad x_{k+1}=\max(z_{k+1},0)$$

Typical specifications:

| Specification | Formal statement |
| --- | --- |
| **Local robustness** (classifier) | $\forall x:\ \lVert x-x_0\rVert_\infty\le\epsilon\ \Rightarrow\ \forall j\ne c:\ f_c(x)-f_j(x)>0$ |
| **Input-output property** | $x\in P\ \Rightarrow\ f(x)\in Q$ for a precondition region $P$ and postcondition region $Q$ (for example, the output bounds in collision-avoidance advisory networks) |
| **Monotonicity** | Output is non-decreasing in a chosen input |
| **Lipschitz bound** | $\lVert f(x)-f(x')\rVert\le L\,\lVert x-x'\rVert$ |
| **Fairness** | Output is unchanged when a protected attribute is altered |
| **Closed-loop safety** | A plant controlled by the network never enters an unsafe set over a time horizon |

A verifier proves a property by showing that **no counterexample** exists. Equivalently, it asserts the negation of the property and shows that the resulting constraint system is unsatisfiable (UNSAT). A satisfying assignment is a counterexample input.

#### Complexity and method landscape

Verifying even simple input-output properties of ReLU networks is **NP-complete** (Katz et al., 2017), because each unstable ReLU introduces a case split.

| Family | Soundness | Completeness | Scalability | Examples |
| --- | --- | --- | --- | --- |
| Interval bound propagation (IBP) | Sound | Incomplete, loose | Very high | Basic bound propagation, certified training |
| Linear relaxation (CROWN, DeepPoly) | Sound | Incomplete, tighter | High | auto_LiRPA, ERAN [Unverified: tool lineage] |
| Zonotope and star-set propagation | Sound | Incomplete | Medium to high | DeepZ, NNV |
| Branch and bound (BaB) with relaxations | Sound | Complete | Medium | alpha-beta-CROWN, MN-BaB |
| SMT-based | Sound | Complete | Low to medium | Reluplex, Marabou |
| MILP-based | Sound | Complete | Low to medium | Big-M encodings with a MILP solver |
| Lipschitz certification | Sound | Incomplete, often loose | High | Lipschitz-constrained training |
| Randomized smoothing | Probabilistic | Incomplete | High | Certified L2 robustness for large networks |

The annual VNN-COMP competition standardizes benchmarks, with ONNX models and VNN-LIB property files, which makes comparing tools easier [Unverified: format details evolve].

#### Bound propagation

**Interval bound propagation.** Represent the input region as a box with center $\mu$ and radius $r$. An affine layer maps it to a box with:

$$\mu'=W\mu+b\qquad r'=|W|\,r$$

and a ReLU maps $[l,u]$ to $[\max(l,0),\max(u,0)]$. IBP is cheap and sound but loose, since it ignores correlations between neurons.

**Linear relaxation.** For an **unstable** neuron whose pre-activation bounds satisfy $l<0<u$, the ReLU output $y=\max(z,0)$ is replaced by the convex **triangle relaxation**:

$$y\ge 0\qquad y\ge z\qquad y\le\frac{u}{u-l}\,(z-l)$$

Neurons with $u\le 0$ are fixed to $0$, and neurons with $l\ge 0$ are fixed to the identity. CROWN and DeepPoly propagate **linear** lower and upper bounds backward through the network, so bounds on an output are linear functions of the input that are then maximized over the input region. The cost is polynomial in network size.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" role="img">
<title>ReLU Triangle Relaxation (svg_diagram)</title>
<rect width="700" height="320" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">ReLU Triangle Relaxation (svg_diagram)</text>
<line x1="130" y1="220" x2="570" y2="220" stroke="#333333" stroke-width="1.5" />
<line x1="350" y1="240" x2="350" y2="50" stroke="#333333" stroke-width="1.5" />
<text x="570" y="240" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333333">z (pre-activation)</text>
<text x="358" y="58" font-family="sans-serif" font-size="12" fill="#333333">y</text>
<polygon points="230,220 350,220 470,100" fill="#cfe8ff" fill-opacity="0.8" stroke="#1f77b4" stroke-width="1.5" />
<polyline points="170,220 350,220 500,70" fill="none" stroke="#111111" stroke-width="2.5" />
<line x1="230" y1="220" x2="470" y2="100" stroke="#d62728" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="230" y1="214" x2="230" y2="226" stroke="#333333" stroke-width="1.5" />
<line x1="470" y1="214" x2="470" y2="226" stroke="#333333" stroke-width="1.5" />
<text x="230" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">l</text>
<text x="470" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">u</text>
<text x="150" y="120" font-family="sans-serif" font-size="12" fill="#111111">Black: y = ReLU(z)</text>
<text x="150" y="140" font-family="sans-serif" font-size="12" fill="#d62728">Dashed: y ≤ u(z − l)/(u − l)</text>
<text x="150" y="160" font-family="sans-serif" font-size="12" fill="#1f77b4">Shaded: y ≥ 0, y ≥ z, and the chord above</text>
<text x="60" y="284" font-family="sans-serif" font-size="11" fill="#333333">Example bounds l = -2, u = 2. Bound propagation replaces the kinked curve with this convex region</text>
<text x="60" y="300" font-family="sans-serif" font-size="11" fill="#333333">(or with a linear bound inside it), which makes the verification problem tractable but possibly inconclusive.</text>
</svg>

#### Complete methods

**MILP encoding.** For an unstable neuron with $l<0<u$, introduce a binary variable $a\in\{0,1\}$ (active or inactive) and the constraints:

$$y\ge 0\qquad y\ge z\qquad y\le z-l\,(1-a)\qquad y\le u\,a$$

With $a=1$ these force $y=z$, and with $a=0$ they force $y=0$. Tighter pre-activation bounds $l,u$ (from bound propagation) shrink the number of binary variables and make the solver faster.

**SMT (Reluplex and Marabou).** The ReLU constraint is handled lazily: the solver works with linear constraints, and splits on ReLUs only when a candidate solution violates a ReLU relation.

**Branch and bound.** Pick an unstable neuron and split the problem into two subproblems, active ($z\ge 0$, $y=z$) and inactive ($z\le 0$, $y=0$). Each subproblem has tighter relaxations. The verifier prunes subproblems whose bounds already prove the property, and stops with a counterexample if one is found by evaluating the network at candidate points. Modern verifiers combine this with GPU-accelerated bound propagation.

#### Example: interval bounds versus linear relaxation

A two-neuron network $f(x)=\max(x_1-x_2,0)+\max(x_1+x_2,0)$ over the box $[-1,1]^2$, with the property $f(x)\le 3.5$.

```python
import numpy as np

W1 = np.array([[1., -1.], [1., 1.]]); b1 = np.zeros(2)
W2 = np.array([[1., 1.]]);            b2 = np.zeros(1)

def forward(x):
    return W2 @ np.maximum(W1 @ x + b1, 0.0) + b2

def ibp_affine(W, b, lo, hi):
    mid, rad = (hi + lo) / 2, (hi - lo) / 2
    m, r = W @ mid + b, np.abs(W) @ rad
    return m - r, m + r

def ibp(lo, hi):
    zl, zu = ibp_affine(W1, b1, lo, hi)                       # pre-activation bounds
    hl, hu = np.maximum(zl, 0), np.maximum(zu, 0)             # post-ReLU bounds
    return (zl, zu), ibp_affine(W2, b2, hl, hu)

def relaxed_upper(lo, hi):
    """Upper bound on the scalar output via the triangle relaxation (one backward pass)."""
    (zl, zu), _ = ibp(lo, hi)
    a, c, coef_z = W2[0], b2[0], np.zeros(2)
    for i in range(2):
        l, u = zl[i], zu[i]
        if u <= 0:                  # inactive: relu(z) = 0
            continue
        if l >= 0:                  # active: relu(z) = z
            coef_z[i] += a[i]
            continue
        if a[i] >= 0:               # need an upper bound on relu(z): the chord
            s = u / (u - l)
            coef_z[i] += a[i] * s
            c += a[i] * (-s * l)
        else:                       # need a lower bound on relu(z): a line through the origin
            coef_z[i] += a[i] * (1.0 if u >= -l else 0.0)
    wx = coef_z @ W1                # substitute z = W1 x + b1
    c += coef_z @ b1
    return c + np.sum(np.where(wx >= 0, wx * hi, wx * lo))   # maximize a linear form over the box

lo, hi = np.array([-1., -1.]), np.array([1., 1.])
_, (ol, ou) = ibp(lo, hi)
grid = np.linspace(-1, 1, 201)
vals = [forward(np.array([p, q]))[0] for p in grid for q in grid]
thr = 3.5

print(f"IBP bounds         : [{ol[0]:.2f}, {ou[0]:.2f}]")
print(f"Linear relaxation  : upper bound {relaxed_upper(lo, hi):.2f}")
print(f"Sampled (not sound): [{min(vals):.2f}, {max(vals):.2f}]")
print(f"property out <= {thr} -> IBP: {ou[0] <= thr} | relaxation: {relaxed_upper(lo, hi) <= thr}")
```

**Output**



```
IBP bounds         : [0.00, 4.00]
Linear relaxation  : upper bound 3.00
Sampled (not sound): [0.00, 2.00]
property out <= 3.5 -> IBP: False | relaxation: True
```

IBP ignores the correlation between the two hidden neurons and returns $[0,4]$, which cannot prove the property. The linear relaxation yields the sound bound $3.0$, which proves it. The exact maximum is $2.0$, so even the relaxation is loose. Sampling reports the near-exact range but is **not sound**: it can never prove the absence of a rare violation. A complete method (branch and bound or MILP) would close the remaining gap.

#### Example: complete verification with Marabou

```python
from maraboupy import Marabou

net = Marabou.read_onnx("perception_head.onnx")
x = net.inputVars[0].flatten()
y = net.outputVars[0].flatten()

x0, eps = nominal_input, 0.01            # nominal input (NumPy array) and L-infinity radius
for i, v in enumerate(x):
    net.setLowerBound(v, float(x0[i] - eps))
    net.setUpperBound(v, float(x0[i] + eps))

# Negated property: class 0 is NOT strictly the top score, i.e. y0 - y1 <= 0
net.addInequality([y[0], y[1]], [1.0, -1.0], 0.0)

result, values, stats = net.solve()      # [Unverified] return signature varies by version
# UNSAT: no counterexample exists, so class 0 beats class 1 on the whole box
# SAT:   `values` contains a concrete counterexample input
```

Two details matter. A tie ($y_0=y_1$) is counted as a counterexample, which is the conservative choice. For a classifier with many classes, one query per competing class is needed, or an encoding of "some other class scores at least as high".

#### Probabilistic certification: randomized smoothing

For large networks, **randomized smoothing** builds a smoothed classifier $g(x)=\arg\max_c\Pr[f(x+\eta)=c]$ with Gaussian noise $\eta\sim\mathcal{N}(0,\sigma^2 I)$. If the top class has probability at least $\underline{p_A}$ and every other class at most $\overline{p_B}$, then $g$ is constant within an $\ell_2$ radius:

$$R=\frac{\sigma}{2}\Big(\Phi^{-1}(\underline{p_A})-\Phi^{-1}(\overline{p_B})\Big)$$

where $\Phi^{-1}$ is the standard normal quantile. The probabilities are estimated by Monte Carlo sampling, so the certificate holds **with a stated confidence** (for example $1-\alpha$), not with certainty. It certifies the smoothed classifier $g$, and the deployed system must actually use $g$ (with the sampling overhead) for the guarantee to apply.

**Lipschitz-based certificates.** If the logit margin at $x_0$ is $m$ and the margin function has Lipschitz constant $L$ with respect to the chosen norm, then the prediction is unchanged for perturbations of norm below $m/L$. These certificates are cheap, but the bound on $L$ is often loose for unconstrained networks.

#### Training for verifiability

Networks trained only for accuracy are usually hard to verify. Techniques such as adversarial training, certified training (training against IBP or CROWN-style bounds), and Lipschitz-constrained architectures make networks easier to certify, usually at some cost in clean accuracy [Inference: the trade-off size depends on the task and method].

#### Closed-loop verification

When a network is a controller or part of a perception-control loop, the property concerns the **closed-loop** behavior. Verifiers combine network output bounds with a reachability computation for the plant (flowpipes over a time horizon). The result is a sound over-approximation of reachable states, which is conservative and works over bounded horizons. Tools in this area include NNV and JuliaReach-based approaches [Unverified: capabilities and maintenance].

#### Testing and runtime support

| Technique | Purpose | Strength of evidence |
| --- | --- | --- |
| Adversarial and search-based testing | Finds counterexamples to robustness or safety requirements | Falsification only |
| Metamorphic testing | Checks relations such as invariance to small brightness changes | Test evidence |
| Differential testing | Compares float32 against quantized or compiled versions, or versions of the model | Detects deployment drift |
| Coverage criteria such as neuron coverage | Measures test thoroughness | Weak correlation with fault detection [Inference] |
| Input-domain monitor (operational design domain check, out-of-distribution detection) | Flags inputs where the certificate does not apply | Runtime guard for the certified region |
| Output plausibility monitor and safety shield | Overrides or rejects unsafe network outputs | Runtime enforcement |

#### Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Specification gap | An $\epsilon$-ball in pixel space does not capture lighting, weather, or occlusion | Define perturbation families that match the operational domain, and test them separately |
| Verifying a different model than the deployed one | Preprocessing, normalization, or quantization left out | Include preprocessing in the verified graph, and compare exported and deployed outputs |
| Real-arithmetic assumptions | Floating-point execution can deviate from the verified real-valued semantics | Add margins, use verifiers that account for rounding where available [Unverified], and test deployed numerics |
| Verifying softmax outputs | Nonlinearity complicates bounds | Verify logit margins instead |
| Treating "unknown" as "unsafe" or "safe" | Wrong conclusions | Report three outcomes: verified, falsified, inconclusive |
| Certificates applied outside the region | No guarantee for inputs beyond the verified set | Monitor input-domain membership at run time |
| Averaging certified accuracy over a dataset | Verified fraction on test inputs says little about unseen conditions | Report the property, region, and verification time per input |
| Ignoring training-set shift | Network behavior changes after retraining | Re-verify after every model update, and version certificates with the model |

### Integrating the Three Artifacts

#### Layered assurance

In a typical robot stack the network feeds predicates to a BT, and the BT and a mode state machine command the actuators.

```mermaid
flowchart LR
    PERC["Perception network: output bounds and robustness certificate on the operational domain"] --> PRED["Safe predicates: obstacle_clear only if the margin holds"]
    PRED --> BT["Behavior tree: task logic, model checked with action contracts"]
    BT --> FSM["Mode state machine: interlocks, estop, recovery"]
    FSM --> ACT["Actuation and low-level control"]
    ACT --> ENV["Plant and environment"]
    ENV --> PERC
    MON["Runtime monitors: input domain, predicate consistency, deadlines"] -.-> PERC
    MON -.-> BT
    MON -.-> FSM
```

#### Contracts between layers

| Interface | Guarantee (provider) | Assumption (consumer) | Evidence |
| --- | --- | --- | --- |
| Network to predicate layer | Output margin $\ge m$ for all inputs in the certified region, or a stated certified radius | Input lies in the operational domain | Network certificate plus input-domain monitor |
| Predicate layer to BT | `obstacle_clear` is true only if the network's margin condition holds (conservative threshold) | Predicate computed from the verified network output | Unit tests and model checking of the predicate logic |
| BT to action | Action is ticked only when its precondition holds | Action returns statuses consistent with its contract | Model checking of the BT against action contracts |
| Action to state machine | Halt completes within a stated time | Emergency-stop signal reaches the executor in bounded time | Timing analysis, runtime deadline monitor |
| State machine to actuators | Fault state commands a safe stop | Mode transitions follow the verified machine | Model checking, conformance testing |

An assumption not discharged by a neighbor's guarantee, and not monitored, is an undocumented risk. The contracts should be versioned together with the artifacts, and any change to a guarantee triggers re-verification of the consumers.

#### Workflow

1. **Define requirements per layer** and trace each formal property to a system-level requirement.
2. **Extract models** from the actual artifacts: transition tables from the state machine, the tree and blackboard from the BT, the exported graph from the network.
3. **Check structure first** (lint, well-formedness), then temporal properties, then network certificates.
4. **Validate the models** against recorded executions of the real system, to catch semantic mismatches early.
5. **Run falsification and seeded-bug tests.** Inject known defects (a missing handler, a fall-through fallback, a perturbation the network misclassifies) and confirm that the tooling catches them.
6. **Deploy monitors** for emergency-stop priority, deadlines, input-domain membership, and the assumptions the proofs rely on.
7. **Gate in CI.** Re-run structural checks, model checks, and network verification on every change, and treat inconclusive results as failures that need review.
8. **Feed field data back.** Violations and out-of-domain inputs update the models, the operational domain, and the training data.

#### System-level pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Each layer verified in isolation with incompatible assumptions | Interfaces silently break | Write and check contracts between layers |
| Probabilistic network claim treated as deterministic in the BT | Predicates overstate confidence | Use conservative thresholds, and propagate the confidence statement into the safety case |
| Verification skipped after model or tree updates | Stale evidence | Re-run checks in CI, and version certificates |
| Monitors share failure modes with the monitored component | Both fail together | Independent execution paths and inputs for safety monitors |
| Proof treated as a substitute for validation | The specification may be wrong | Review specifications with domain experts, and keep scenario-based validation |

**Conclusion**

State machines, behavior trees, and neural networks need different verification toolkits, but the same discipline applies. Make the model faithful to the deployed semantics, state the property and the region it covers, report what kind of evidence was obtained, and monitor the assumptions at run time. State machines and behavior trees are small enough for exhaustive model checking, and cheap structural checks find many real defects, such as unhandled safety events and fall-through fallbacks. Neural networks require reasoning about sets of inputs: bound propagation scales but may be inconclusive, complete methods are exact but limited in size, and probabilistic certification covers large networks with a confidence statement. The strongest assurance arguments connect the layers through explicit contracts, so that a network's certified output guarantee becomes a monitored assumption of the tree, and the tree's verified behavior sits inside a state machine that enforces the safety interlocks.

**Related Topics**

- Statechart semantics (UML, SCXML, Stateflow) and formal translation to model checkers
- Model-based testing and conformance testing methods for state machines
- Timed automata models of BTs and state machines (UPPAAL)
- Hybrid-systems modeling of behavior trees and their safety conditions
- Action contracts and assume-guarantee verification of reactive architectures
- Bound propagation methods (IBP, CROWN, DeepPoly) and branch-and-bound verifiers
- SMT and MILP encodings of piecewise-linear networks
- Certified training and Lipschitz-constrained architectures
- Randomized smoothing and conformal prediction for probabilistic guarantees
- Closed-loop neural-network controller verification and reachability
- Operational design domain specification and out-of-distribution monitoring
- Runtime assurance and safety shields for learning-enabled components
- Safety cases and assurance arguments for systems with learned components
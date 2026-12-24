## Petri Nets and Workflow Modeling


### Overview

A **Petri net** is a mathematical modeling formalism for describing concurrent, asynchronous, distributed, and non-deterministic systems. It combines a graphical notation (places, transitions, arcs, tokens) with a rigorous algebraic semantics, which allows models to be both visualized and formally analyzed. In robotics and automation, Petri nets are used to model task coordination, multi-robot synchronization, manufacturing cells, resource sharing, communication protocols, and business or operational workflows.

**Workflow modeling** with Petri nets applies this formalism to processes composed of tasks, routing constructs (sequence, choice, parallelism, iteration), and shared resources. A specialized subclass, the **workflow net (WF-net)**, provides structural constraints that make correctness properties such as soundness decidable and analyzable.

**Key Points**

- Petri nets are bipartite directed graphs: arcs connect places to transitions or transitions to places, never place to place or transition to transition.
- State is represented by a **marking**, a distribution of tokens over places.
- Behavior is defined by the **firing rule**: a transition is enabled when its input places hold enough tokens, and firing consumes and produces tokens.
- Concurrency is modeled natively: independent enabled transitions may fire in any order or in parallel.
- Formal analysis (reachability, boundedness, liveness, deadlock detection) is possible for many net classes.
- Workflow nets and soundness give a principled correctness criterion for process models.

---

### Formal Definition

#### Place/Transition Net

A **place/transition net (P/T net)** is a tuple $N = (P, T, F, W, M_0)$ where:

- $P$ is a finite set of **places**.
- $T$ is a finite set of **transitions**, with $P \cap T = \emptyset$.
- $F \subseteq (P \times T) \cup (T \times P)$ is the **flow relation** (set of arcs).
- $W : F \to \mathbb{N}^{+}$ is the **arc weight** function (default 1).
- $M_0 : P \to \mathbb{N}$ is the **initial marking**.

For a node $x \in P \cup T$:

- Preset: $\bullet x = \{ y \mid (y, x) \in F \}$
- Postset: $x \bullet = \{ y \mid (x, y) \in F \}$

#### Firing Rule

A marking $M$ assigns a token count to each place. A transition $t$ is **enabled** at $M$ if:

$$\forall p \in \bullet t : M(p) \ge W(p, t)$$

Firing an enabled transition $t$ yields a new marking $M'$:

$$M'(p) = M(p) - W(p, t) + W(t, p)$$

where $W(x, y) = 0$ if $(x, y) \notin F$. This is written $M \xrightarrow{t} M'$.

#### State Equation

Using the **incidence matrix** $C \in \mathbb{Z}^{|P| \times |T|}$ with $C(p, t) = W(t, p) - W(p, t)$, if a firing sequence $\sigma$ leads from $M_0$ to $M$, then:

$$M = M_0 + C \cdot \vec{\sigma}$$

where $\vec{\sigma}$ is the Parikh vector (firing counts per transition). This is a **necessary but not sufficient** condition for reachability.

---

### Graphical Notation

| Element | Symbol | Meaning |
| --- | --- | --- |
| Place | Circle | Condition, state, or resource holder |
| Transition | Rectangle or bar | Event, action, or task |
| Arc | Directed arrow | Flow of tokens; label gives weight |
| Token | Filled dot or number | Unit of state or resource |
| Inhibitor arc | Arc ending in a small circle | Transition enabled only if the place is empty (extended nets) |

#### Basic Net Example

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 200" width="640" height="200" font-family="sans-serif" font-size="13">
<title>Simple Pick-and-Place Petri Net (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Pick-and-Place Cycle (svg_diagram)</text>
<circle cx="70" cy="100" r="28" fill="#fff" stroke="#333" stroke-width="2" />
<circle cx="70" cy="100" r="5" fill="#333" />
<text x="70" y="150" text-anchor="middle">p1: idle</text>
<rect x="150" y="80" width="14" height="40" fill="#333" />
<text x="157" y="140" text-anchor="middle">t1: grasp</text>
<circle cx="250" cy="100" r="28" fill="#fff" stroke="#333" stroke-width="2" />
<text x="250" y="150" text-anchor="middle">p2: holding</text>
<rect x="330" y="80" width="14" height="40" fill="#333" />
<text x="337" y="140" text-anchor="middle">t2: place</text>
<circle cx="430" cy="100" r="28" fill="#fff" stroke="#333" stroke-width="2" />
<text x="430" y="150" text-anchor="middle">p3: placed</text>
<rect x="510" y="80" width="14" height="40" fill="#333" />
<text x="517" y="140" text-anchor="middle">t3: reset</text>
<line x1="98" y1="100" x2="148" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="166" y1="100" x2="220" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="278" y1="100" x2="328" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="346" y1="100" x2="400" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="458" y1="100" x2="508" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<path d="M517,80 C517,30 70,30 70,70" fill="none" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
</svg>

**Explanation:** The single token in `p1` (idle) enables `t1`. Firing `t1` moves the token to `p2` (holding), enabling `t2`, and so on. `t3` returns the token to `p1`, closing the cycle. The net is a **state machine** (each transition has exactly one input and one output place).

---

### Fundamental Behavioral Constructs

#### Sequence, Choice, Concurrency, Synchronization

| Construct | Structure | Behavior |
| --- | --- | --- |
| Sequence | $p_1 \to t_1 \to p_2 \to t_2 \to p_3$ | Ordered execution |
| Exclusive choice (conflict) | One place with multiple output transitions | Only one may consume the token |
| Fork (AND-split) | One transition with multiple output places | Creates parallel branches |
| Join (AND-join) | One transition with multiple input places | Waits for all branches |
| Merge (XOR-join) | Multiple transitions feeding one place | Any branch continues the flow |
| Mutual exclusion | Shared resource place with one token | Only one consumer at a time |

```mermaid
flowchart LR
    p0((start)) --> tSplit[t_fork]
    tSplit --> pA((branchA))
    tSplit --> pB((branchB))
    pA --> tA[t_taskA]
    pB --> tB[t_taskB]
    tA --> pA2((doneA))
    tB --> pB2((doneB))
    pA2 --> tJoin[t_join]
    pB2 --> tJoin
    tJoin --> pEnd((end))
```

**Explanation:** `t_fork` is an AND-split producing tokens in both branch places; `t_join` is enabled only when both `doneA` and `doneB` hold tokens, providing synchronization.

---

### Behavioral Properties

#### Reachability

A marking $M$ is **reachable** from $M_0$ if there exists a firing sequence $\sigma$ with $M_0 \xrightarrow{\sigma} M$. The reachability problem is decidable for general P/T nets, but its complexity is very high (known to be non-elementary; Ackermann-complete per recent results).

#### Boundedness

- A place $p$ is **$k$-bounded** if $M(p) \le k$ for every reachable marking $M$.
- A net is **bounded** if all places are bounded; **safe** if all places are 1-bounded.
- Boundedness ensures finite state space and is critical for modeling finite resources (e.g., buffer capacity, robot count).

#### Liveness

- A transition $t$ is **live** if, from every reachable marking, some firing sequence enables $t$.
- Liveness levels L0 (dead) through L4 (live) classify how often a transition can fire.
- A live net has no global deadlock and no transition that becomes permanently disabled.

#### Deadlock

A **deadlock** is a reachable marking in which no transition is enabled. Detection is typically done through reachability/coverability analysis, siphon/trap analysis, or model checking.

#### Reversibility and Home State

- **Reversible:** $M_0$ is reachable from every reachable marking.
- **Home state:** a marking reachable from every reachable marking.

Reversibility is important for cyclic automation cells that must always be able to return to a reset state.

#### Conservativeness

A net is **conservative** if the weighted sum of tokens is invariant, which models conservation of physical resources (for example, a fixed pool of grippers).

---

### Analysis Techniques

#### Coverability Tree / Graph

For unbounded nets, the reachability graph is infinite. The **Karp–Miller coverability tree** introduces the symbol $\omega$ to represent an unbounded token count, yielding a finite structure that decides boundedness and coverability.

#### Reachability Graph

For bounded nets, enumerate all markings and firing transitions. State-space explosion is the principal limitation; techniques such as partial-order reduction and symbolic representations (BDDs) mitigate it.

#### Structural Analysis with Invariants

**P-invariants** are vectors $y \ge 0$ satisfying:

$$y^{T} C = 0$$

Then $y^{T} M = y^{T} M_0$ for all reachable $M$, giving a conserved weighted token sum.

**T-invariants** are vectors $x \ge 0$ satisfying:

$$C \cdot x = 0$$

They identify firing sequences that return the net to the same marking (cyclic behavior).

#### Siphons and Traps

- A **siphon** is a set of places $S$ with $\bullet S \subseteq S \bullet$; once empty, it stays empty.
- A **trap** is a set $Q$ with $Q \bullet \subseteq \bullet Q$; once marked, it stays marked.
- An empty siphon implies dead transitions; siphon analysis is widely used for deadlock prevention in **flexible manufacturing systems**.

#### Model Checking

Petri nets can be translated into temporal logic verification tasks (LTL, CTL). Properties like "a robot never enters the shared zone while another is inside" can be expressed and verified.

---

### Extended Petri Net Classes

| Class | Extension | Typical Use |
| --- | --- | --- |
| **Colored Petri Nets (CPN)** | Tokens carry typed data; arcs have expressions; guards on transitions | Protocols, data-dependent workflows |
| **Timed Petri Nets** | Delays attached to places or transitions | Cycle-time and throughput analysis |
| **Stochastic Petri Nets (SPN/GSPN)** | Exponentially distributed firing delays | Performance and reliability evaluation |
| **Hierarchical Petri Nets** | Substitution transitions/subnets | Managing model complexity |
| **Inhibitor-arc nets** | Enable on zero tokens | Priority, absence tests (Turing-complete with inhibitors) |
| **Petri nets with priorities** | Priority among conflicting transitions | Emergency handling |
| **Object/Nets-within-Nets** | Tokens are themselves nets | Multi-agent and mobile systems |
| **Time Petri Nets (TPN)** | Firing intervals $[a, b]$ | Real-time verification |

#### Colored Petri Net Example

In a CPN, a token has a **color** (data type). Consider a warehouse robot scheduler:

```plaintext
colset ROBOT   = with R1 | R2 | R3;
colset TASK    = record id:INT * dest:STRING;
colset JOB     = product ROBOT * TASK;

var r : ROBOT;
var t : TASK;

place IdleRobots : ROBOT      -- initial: 1`R1 ++ 1`R2 ++ 1`R3
place PendingTasks : TASK
place Executing : JOB
place Completed : TASK

transition Assign
    input  (IdleRobots, r), (PendingTasks, t)
    output (Executing, (r, t))
    guard  [#dest t <> "blocked"]

transition Finish
    input  (Executing, (r, t))
    output (IdleRobots, r), (Completed, t)
```

**Explanation:** `Assign` binds a robot `r` and a task `t` and moves them to `Executing`. The guard prevents assignment of tasks flagged as blocked. `Finish` returns the robot to the idle pool and records the completed task. The notation above is illustrative pseudo-syntax inspired by CPN ML; exact syntax depends on the tool (e.g., CPN Tools).

---

### Workflow Nets (WF-nets)

#### Definition

A Petri net $N$ is a **workflow net** if:

1. It has a single **source place** $i$ with $\bullet i = \emptyset$.
2. It has a single **sink place** $o$ with $o \bullet = \emptyset$.
3. Every node lies on a path from $i$ to $o$. Equivalently, the **short-circuited net** $\bar{N}$, obtained by adding a transition $t^{*}$ from $o$ to $i$, is strongly connected.

The initial marking places one token in $i$; the goal is to reach a marking with one token in $o$ and none elsewhere.

#### Soundness

A WF-net is **sound** if:

1. **Option to complete:** from every marking reachable from $[i]$, the marking $[o]$ is reachable.
2. **Proper completion:** any reachable marking with a token in $o$ has no other tokens.
3. **No dead transitions:** every transition can fire in some reachable marking.

Soundness of a WF-net is equivalent to the short-circuited net $\bar{N}$ being **live and bounded** (van der Aalst). For classical WF-nets, soundness is decidable.

**Key Points**

- Soundness rules out deadlocks, livelocks, garbage tokens left behind, and unreachable tasks.
- **Free-choice WF-nets** admit polynomial-time soundness checking (via Commoner's theorem and Rank Theorem for free-choice nets).
- Relaxed variants exist (e.g., **relaxed soundness**, **weak soundness**, **generalized soundness**) for models with intentional deviations or multiple cases.

#### Workflow Patterns in Petri Nets

| Pattern | Petri Net Realization |
| --- | --- |
| Sequence | Chain of place–transition–place |
| Parallel split (AND-split) | Transition with multiple output places |
| Synchronization (AND-join) | Transition with multiple input places |
| Exclusive choice (XOR-split) | Place with multiple output transitions |
| Simple merge (XOR-join) | Place with multiple input transitions |
| Multi-choice (OR-split) | Requires transitions for each subset combination or colored/extended nets |
| Deferred choice | Place whose output transitions are triggered by external events |
| Milestone | Test arc / read arc on a milestone place |
| Cancellation | Reset arcs (extended nets) |
| Loop (iteration) | Back arc from later place to earlier place |

**Example: Approval Workflow with Rework Loop**

```mermaid
flowchart LR
    i((i)) --> tSubmit[submit]
    tSubmit --> pReview((in_review))
    pReview --> tApprove[approve]
    pReview --> tReject[reject]
    tReject --> pRework((rework))
    pRework --> tRevise[revise]
    tRevise --> pReview
    tApprove --> o((o))
```

**Explanation:** `in_review` is an exclusive-choice place: exactly one of `approve` or `reject` consumes the token. The rework loop returns to `in_review`. Because every reachable marking can still reach `[o]` (assuming `approve` remains fireable), the net satisfies the option-to-complete condition.

---

### Petri Nets for Robotics and Automation

#### Application Areas

- **Discrete-event control of manufacturing cells:** machines, buffers, AGVs, and robots modeled as places and resources.
- **Multi-robot coordination:** shared-zone access, task allocation, rendezvous, and formation phase switching.
- **Robot mission specification:** hierarchical task plans with recovery transitions.
- **Supervisory control:** synthesizing controllers that prevent forbidden markings (control-place synthesis via P-invariants).
- **PLC programming:** translation of nets to IEC 61131-3 code, and its close relative **GRAFCET / Sequential Function Chart (SFC)**, which is derived from Petri net concepts.
- **Protocol and middleware verification:** message passing, handshakes, and timeouts in distributed control systems.

#### Mutual Exclusion for Shared Workspace

Two robots share a workspace zone guarded by a resource place `zone_free` holding one token.

```mermaid
flowchart LR
    a0((A_idle)) --> aEnter[A_enter]
    zone((zone_free)) --> aEnter
    aEnter --> a1((A_in_zone))
    a1 --> aExit[A_exit]
    aExit --> a0
    aExit --> zone

    b0((B_idle)) --> bEnter[B_enter]
    zone --> bEnter
    bEnter --> b1((B_in_zone))
    b1 --> bExit[B_exit]
    bExit --> b0
    bExit --> zone
```

**Explanation:** Both `A_enter` and `B_enter` require the single token in `zone_free`. Whichever fires first consumes it, blocking the other until the exit transition returns the token. A P-invariant over $\{zone\_free, A\_in\_zone, B\_in\_zone\}$ with weights $(1, 1, 1)$ proves that at most one robot is inside the zone:

$$M(zone\_free) + M(A\_in\_zone) + M(B\_in\_zone) = 1$$

#### Deadlock in Multi-Resource Sharing

Two robots each need two tools (T1, T2) but acquire them in opposite order. A circular wait forms:

- Robot A holds T1, waits for T2.
- Robot B holds T2, waits for T1.

The marking where both hold one tool and both tool places are empty is a **deadlock**. Siphon analysis identifies the set $\{T1, T2, A\_holds\_T1, B\_holds\_T2\}$ as a siphon that can become empty. Remedies include imposing a global acquisition order, adding a control place limiting concurrent entrants, or acquiring both tools atomically in a single transition.

---

### Petri Nets vs. Other Modeling Formalisms

| Aspect | Petri Nets | Finite State Machines | BPMN | UML Activity / SysML Activity |
| --- | --- | --- | --- | --- |
| Concurrency | Native | Requires product construction | Supported (gateways) | Supported (fork/join) |
| Formal semantics | Rigorous, mathematical | Rigorous | Informal (execution semantics partly defined) | Semi-formal |
| Analysis | Deadlock, boundedness, invariants | Reachability | Limited without translation | Limited without translation |
| Resource modeling | Tokens | Awkward | Data objects, pools | Object nodes, tokens (informal) |
| Tool support | CPN Tools, TINA, PIPE, Snoopy, WoPeD | Broad | Broad | Broad |

Within Model-Based Systems Engineering (MBSE), activity models from SysML or BPMN are often **translated** to Petri nets to leverage formal verification. Token semantics in UML/SysML activity diagrams are directly inspired by Petri nets.

---

### Tools and Standards

| Tool | Purpose |
| --- | --- |
| **CPN Tools** | Colored, timed, hierarchical Petri nets with simulation and state-space analysis |
| **TINA** | Time Petri net analysis, model checking (LTL/SE-LTL) |
| **PIPE / PIPE2** | Educational P/T net editor and analyzer |
| **Snoopy / Charlie** | Editing and structural analysis of multiple net classes |
| **WoPeD** | Workflow net editing and soundness verification |
| **ProM** | Process mining framework with Petri net discovery and conformance checking |
| **PM4Py** | Python process mining library supporting Petri net objects |
| **Renew** | Reference nets (nets-within-nets), Java-based |
| **LoLA / Tapaal** | Model checking and verification engines |

**Standards:** ISO/IEC 15909 (High-level Petri nets: concepts, definitions, graphical notation; and the **PNML** transfer format in Part 2). **PNML (Petri Net Markup Language)** provides an XML interchange format between tools.

---

### Implementation Example: Simulating a Petri Net in Python

```python
from dataclasses import dataclass, field
from typing import Dict, List, Tuple
import random


@dataclass
class PetriNet:
    places: Dict[str, int]                                  # place -> token count
    transitions: Dict[str, Tuple[Dict[str, int], Dict[str, int]]] = field(default_factory=dict)
    # transition -> (inputs {place: weight}, outputs {place: weight})

    def enabled(self) -> List[str]:
        result = []
        for t, (inputs, _) in self.transitions.items():
            if all(self.places.get(p, 0) >= w for p, w in inputs.items()):
                result.append(t)
        return result

    def fire(self, t: str) -> None:
        inputs, outputs = self.transitions[t]
        if t not in self.enabled():
            raise RuntimeError(f"Transition {t} is not enabled")
        for p, w in inputs.items():
            self.places[p] -= w
        for p, w in outputs.items():
            self.places[p] = self.places.get(p, 0) + w

    def run(self, max_steps: int = 20, seed: int = 0) -> List[str]:
        rng = random.Random(seed)
        trace = []
        for _ in range(max_steps):
            candidates = self.enabled()
            if not candidates:
                break  # deadlock or terminal marking
            t = rng.choice(candidates)
            self.fire(t)
            trace.append(t)
        return trace


# Mutual exclusion example: two robots, one shared zone
net = PetriNet(
    places={
        "A_idle": 1, "A_in": 0,
        "B_idle": 1, "B_in": 0,
        "zone_free": 1,
    },
    transitions={
        "A_enter": ({"A_idle": 1, "zone_free": 1}, {"A_in": 1}),
        "A_exit":  ({"A_in": 1}, {"A_idle": 1, "zone_free": 1}),
        "B_enter": ({"B_idle": 1, "zone_free": 1}, {"B_in": 1}),
        "B_exit":  ({"B_in": 1}, {"B_idle": 1, "zone_free": 1}),
    },
)

trace = net.run(max_steps=12, seed=42)
print("Trace:", trace)
print("Final marking:", net.places)

# Safety assertion: never both inside the zone
assert not (net.places["A_in"] > 0 and net.places["B_in"] > 0)
```

**Output**

```plaintext
Trace: ['A_enter', 'A_exit', 'B_enter', 'B_exit', ...]
Final marking: {'A_idle': 1, 'A_in': 0, 'B_idle': 1, 'B_in': 0, 'zone_free': 1}
```

The exact trace depends on the random seed and Python's `random` implementation; the trace shown is illustrative. The mutual-exclusion invariant holds at every step by construction of the net.

#### Reachability Analysis with Process Mining Library

```python
import pm4py
from pm4py.objects.petri_net.obj import PetriNet, Marking
from pm4py.objects.petri_net.utils import petri_utils

net = PetriNet("approval")
i = PetriNet.Place("i"); o = PetriNet.Place("o")
review = PetriNet.Place("in_review"); rework = PetriNet.Place("rework")
for p in (i, o, review, rework):
    net.places.add(p)

submit  = PetriNet.Transition("submit",  "submit")
approve = PetriNet.Transition("approve", "approve")
reject  = PetriNet.Transition("reject",  "reject")
revise  = PetriNet.Transition("revise",  "revise")
for t in (submit, approve, reject, revise):
    net.transitions.add(t)

petri_utils.add_arc_from_to(i, submit, net)
petri_utils.add_arc_from_to(submit, review, net)
petri_utils.add_arc_from_to(review, approve, net)
petri_utils.add_arc_from_to(approve, o, net)
petri_utils.add_arc_from_to(review, reject, net)
petri_utils.add_arc_from_to(reject, rework, net)
petri_utils.add_arc_from_to(rework, revise, net)
petri_utils.add_arc_from_to(revise, review, net)

im = Marking({i: 1})
fm = Marking({o: 1})
```

**Note:** API names and module paths in PM4Py may vary across versions; consult the installed version's documentation before use. [Unverified] for specific version compatibility.

---

### Workflow Modeling Methodology

1. **Identify actors, resources, and tasks.** Decide which entities are tokens (cases, robots) and which are places (states, buffers).
2. **Model the control flow.** Use the pattern table to represent sequence, choice, parallelism, and iteration.
3. **Add resources.** Represent shared resources as places with tokens; connect them to acquiring and releasing transitions.
4. **Define the initial marking.** For WF-nets: one token in the source place.
5. **Validate structurally.** Check WF-net conditions (single source, single sink, connectedness).
6. **Verify behaviorally.** Check soundness, boundedness, liveness, and application-specific safety properties.
7. **Refine.** Add time, data (colors), or hierarchy as needed; re-verify.
8. **Implement or export.** Generate controller code, PNML, or executable workflow definitions.

```mermaid
flowchart TD
    A[Identify tasks and resources] --> B[Model control flow]
    B --> C[Add resource places]
    C --> D[Define initial marking]
    D --> E[Structural validation]
    E --> F[Behavioral verification]
    F -->|violations found| B
    F -->|properties hold| G[Refine: time / data / hierarchy]
    G --> H[Implement or export]
```

---

### Common Modeling Pitfalls

- **Unbounded places** due to missing capacity limits, typically produced by transitions with no input constraint. Add complementary places to model finite buffers.
- **Implicit choice vs. deferred choice confusion:** placing a decision in the wrong node (transition vs. place) changes semantics.
- **Improper synchronization:** an AND-join fed by an XOR-split can deadlock, because only one branch produces a token. Match split and join types (structured, well-nested blocks).
- **Garbage tokens:** an AND-split followed by an XOR-join may leave stray tokens, violating proper completion.
- **State-space explosion:** modeling identical robots as separate copies multiplies states; use colored nets or symmetry reduction.
- **Ignoring timing:** purely logical nets cannot verify deadlines; use timed nets when temporal correctness matters.

---

### Conclusion

Petri nets provide a compact, formally grounded language for concurrency, synchronization, and resource sharing, all central concerns in robotic and automated systems. Workflow nets specialize the formalism for process models, with soundness serving as the primary correctness criterion. Combined with extensions (colored, timed, stochastic) and mature analysis tools, Petri nets support both design-time verification and run-time execution of automation logic within a Model-Based Engineering process. Behavioral claims about specific tools and verification complexity may vary by version and net class.

### Next Steps

**Related Topics**

- Colored Petri Nets and CPN Tools workflows
- Timed and Stochastic Petri Nets for performance evaluation
- Supervisory Control Theory and control-place synthesis
- GRAFCET and Sequential Function Chart (IEC 61131-3)
- BPMN to Petri net translation
- Process mining and conformance checking
- SysML activity diagrams and formal verification
- Model checking with LTL/CTL (TINA, TAPAAL, LoLA)
- Siphon-based deadlock prevention in flexible manufacturing systems
- Behavior Trees vs. Petri nets for robot task planning
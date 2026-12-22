## Petri Nets and Timed Automata


### Overview

**Petri nets** and **timed automata** are two formal modeling languages for discrete-event and real-time behavior. A **Petri net** is a bipartite graph of **places**, **transitions**, and **tokens** that models concurrency, synchronization, resource sharing, and causality. A **timed automaton** is a finite automaton extended with real-valued **clocks**, **guards**, **resets**, and **invariants**, so that it can model and verify systems whose correctness depends on quantitative time.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, these formalisms model manufacturing sequences, resource contention (robots, buffers, AGVs), communication protocols with timeouts, and real-time controllers. Their value lies in **formal analysis**: properties such as deadlock freedom, boundedness, reachability, and timing bounds can be checked exhaustively rather than sampled by testing.

**Key Points**

- Petri nets emphasize **concurrency and resource flow**; timed automata emphasize **precise timing constraints** on a state machine.
- Both are **formal, analyzable** models with dedicated tools (e.g., TINA, CPN Tools, PIPE, UPPAAL).
- **Timed Petri nets** and **time Petri nets** add time to Petri nets; **networks of timed automata** add parallel composition to timed automata. The two families are related, and translations between them exist under restrictions.
- Verification by exhaustive state-space exploration faces **state explosion**, mitigated by abstraction, symbolic representation, and reduction techniques.
- Tool semantics and supported features vary. Verify the exact semantics of the tool in use.

### Historical Context

| Period | Milestone |
| --- | --- |
| 1962 | Carl Adam Petri introduces net-based models of concurrent processes in his dissertation |
| 1970s | Petri net theory develops (reachability, liveness, structural analysis); Merlin and Farber introduce time Petri nets (1976) |
| 1980s | Ramchandani and others define timed Petri nets; Jensen begins work on Coloured Petri Nets |
| 1990 | Alur and Dill introduce timed automata (published in full in 1994) |
| 1990s | Tools such as UPPAAL, Kronos, and HyTech appear; region and zone abstractions mature |
| 2000s-2020s | Statistical model checking, priced/weighted timed automata, timed games, and stochastic extensions broaden application |

Dates reflect the general public record. Consult primary sources for exact details.

### Petri Nets

#### Formal Definition

A **place/transition (P/T) net** is a tuple:

$$N = (P,\ T,\ F,\ W,\ M_0)$$

where $P$ is a finite set of places, $T$ a finite set of transitions with $P \cap T = \emptyset$, $F \subseteq (P \times T) \cup (T \times P)$ the flow relation (arcs), $W : F \to \mathbb{N}^+$ the arc weights, and $M_0 : P \to \mathbb{N}$ the **initial marking**.

A **marking** $M$ assigns a number of tokens to each place. It represents the global state.

#### Firing Rule

For a transition $t$, the **preset** ${}^{\bullet}t$ is the set of input places and the **postset** $t^{\bullet}$ the set of output places.

- $t$ is **enabled** in marking $M$ if every input place $p$ holds at least $W(p,t)$ tokens:

$$\forall p \in {}^{\bullet}t:\ M(p) \geq W(p, t)$$

- Firing $t$ yields a new marking $M'$, written $M \xrightarrow{t} M'$:

$$M'(p) = M(p) - W(p,t) + W(t,p)$$

with $W(p,t) = 0$ or $W(t,p) = 0$ where no arc exists.

#### Semantic Interpretation

| Element | Typical Meaning in CPS |
| --- | --- |
| **Place** | Condition, buffer, machine state, resource pool |
| **Token** | Item, job, resource unit, or control permission |
| **Transition** | Event, operation, or activity |
| **Arc** | Causal or flow relationship |
| **Marking** | System state at an instant |

#### Basic Structural Patterns

| Pattern | Structure | Models |
| --- | --- | --- |
| **Sequence** | $t_1 \to p \to t_2$ | Causal ordering |
| **Choice (conflict)** | One place feeding two transitions | Nondeterministic selection |
| **Fork (AND-split)** | One transition feeding two places | Parallel activation |
| **Join (AND-join / synchronization)** | Two places feeding one transition | Rendezvous |
| **Mutual exclusion** | Shared resource place with a token | Exclusive access |
| **Producer-consumer** | Buffer place between two processes | Bounded or unbounded queue |

#### Example: Two Machines Sharing One Robot

Two machines each need a robot to unload a part. A single robot token enforces mutual exclusion.

```mermaid
flowchart LR
    subgraph M1[Machine 1]
        P1i((M1 Idle)) --> T1a[M1 request] --> P1w((M1 Waiting))
        P1w --> T1b[M1 unload start] --> P1u((M1 Unloading))
        P1u --> T1c[M1 unload end] --> P1i
    end
    subgraph M2[Machine 2]
        P2i((M2 Idle)) --> T2a[M2 request] --> P2w((M2 Waiting))
        P2w --> T2b[M2 unload start] --> P2u((M2 Unloading))
        P2u --> T2c[M2 unload end] --> P2i
    end
    R((Robot Free))
    R --> T1b
    T1c --> R
    R --> T2b
    T2c --> R
```

Initial marking: one token in each of `M1 Idle`, `M2 Idle`, and `Robot Free`. Because `Robot Free` holds a single token, the transitions `M1 unload start` and `M2 unload start` cannot both fire from the same token, so the two machines never unload at the same time.

A place invariant expresses this formally. If $p_{u1}$, $p_{u2}$, and $p_r$ denote the marking of the two unloading places and the robot place, then:

$$M(p_{u1}) + M(p_{u2}) + M(p_r) = 1$$

holds in every reachable marking, which proves mutual exclusion.

#### Analysis: Reachability and the State Equation

The **reachability set** $R(N, M_0)$ is the set of markings reachable by firing sequences. The **incidence matrix** $C$ has entries $C(p,t) = W(t,p) - W(p,t)$. If a firing sequence $\sigma$ leads from $M_0$ to $M$, then:

$$M = M_0 + C \cdot \vec{\sigma}$$

where $\vec{\sigma}$ is the vector counting how often each transition fires in $\sigma$. This **state equation** provides a necessary (not sufficient) condition for reachability.

**Invariants** derive from the incidence matrix:

- A **P-invariant** is a vector $y \geq 0$ with $y^{T} C = 0$; the weighted token sum $y^{T} M$ remains constant across firings (conservation, e.g., resource counts).
- A **T-invariant** is a vector $x \geq 0$ with $C\,x = 0$; firing the transitions the indicated number of times returns to the same marking (a cyclic behavior).

#### Behavioral Properties

| Property | Definition | Practical Meaning |
| --- | --- | --- |
| **Reachability** | Marking $M$ is in $R(N, M_0)$ | Can the system reach a given state? |
| **Boundedness** | Every place is bounded by some $k$ in all reachable markings | No unbounded buffer growth |
| **Safeness** | 1-boundedness | Place holds at most one token |
| **Liveness** | Every transition can always eventually fire again (levels L0-L4) | No part of the system permanently dies |
| **Deadlock freedom** | Every reachable marking enables at least one transition | System never freezes |
| **Reversibility** | The initial marking is reachable from every reachable marking | System can always reset |
| **Persistence** | An enabled transition stays enabled until it fires | No preemption by conflicts |
| **Fairness** | Bounded or unconditional fair firing | Starvation avoidance |

#### Decidability and Complexity

- Reachability for general Petri nets is **decidable** (Mayr, 1981; Kosaraju, 1982) but with extremely high complexity. The problem is known to be non-elementary (Czerwiński et al., 2019, showed Ackermann-completeness in later work). Practical tools rely on bounded exploration, structural methods, and specialized algorithms.
- **Boundedness** is decidable via the **coverability tree** (Karp-Miller), which uses the symbol $\omega$ to represent unbounded growth.
- Adding **inhibitor arcs** (arcs that enable a transition only when a place is empty) makes the model Turing-complete, so reachability and liveness become undecidable in general.

#### Petri Net Extensions

| Extension | Adds | Use |
| --- | --- | --- |
| **Coloured Petri Nets (CPN)** | Typed tokens (colors), arc expressions, guards | Compact models of data-carrying systems; CPN Tools |
| **Time Petri nets (Merlin-Farber)** | Firing interval $[a, b]$ per transition | Timing bounds and real-time analysis |
| **Timed Petri nets** | Durations attached to transitions or places | Performance evaluation |
| **Stochastic Petri nets (SPN)** | Exponentially distributed firing delays | Performance and reliability; equivalent to a continuous-time Markov chain |
| **Generalized SPN (GSPN)** | Immediate and timed transitions | Performance modeling with priorities |
| **Hierarchical Petri nets** | Substitution transitions and modules | Large-scale models |
| **Object-oriented / reference nets** | Nested nets, dynamic instantiation | Dynamic systems |
| **Inhibitor and reset arcs** | Zero-test and token clearing | Expressiveness, at a decidability cost |
| **Workflow nets** | Single source and sink place | Business and manufacturing process modeling; soundness analysis |
| **Grafcet / SFC** | Step-transition sequential control | PLC programming (IEC 60848, IEC 61131-3); Petri-net-like semantics |

#### Time Petri Nets (TPN)

In a time Petri net, each transition $t$ has a static interval $[\alpha_t, \beta_t]$, with $0 \leq \alpha_t \leq \beta_t \leq \infty$. Once enabled, $t$ cannot fire before $\alpha_t$ time units and must fire no later than $\beta_t$ unless disabled by another transition. The state-space is represented with **state classes** (a marking plus a firing-domain polyhedron of clock differences), which allows finite abstractions in the bounded case. Boundedness and reachability for TPNs are undecidable in general, but many practical classes (bounded TPNs) can be analyzed by state class graph tools such as TINA.

#### Stochastic Analysis of GSPNs

For an SPN with exponentially distributed firing rates, the underlying reachability graph forms a **continuous-time Markov chain (CTMC)** with generator matrix $Q$. The steady-state distribution $\pi$ satisfies:

$$\pi Q = 0, \qquad \sum_i \pi_i = 1$$

Throughput and utilization are derived from $\pi$. This applies only when the model is bounded and ergodic.

#### Worked Example: Producer-Consumer Buffer

A producer places parts into a buffer of capacity $K = 2$, and a consumer removes them. The buffer is modeled with two complementary places: `Full` (initially 0 tokens) and `Free` (initially 2 tokens).

Let $M(\text{Full}) = f$ and $M(\text{Free}) = g$. Transition `produce` consumes one token from `Free` and adds one to `Full`. Transition `consume` does the reverse.

The incidence-matrix reasoning gives the P-invariant:

$$M(\text{Full}) + M(\text{Free}) = 2$$

**Output**

Since $f + g = 2$ always, $f \leq 2$ in every reachable marking. The buffer is therefore **2-bounded**, and overflow is structurally impossible. The reachable markings are $(f,g) \in \{(0,2),(1,1),(2,0)\}$, so the reachability graph has three states.

### Timed Automata

#### Formal Definition

A **timed automaton** (Alur-Dill) is a tuple:

$$\mathcal{A} = (L,\ l_0,\ C,\ \Sigma,\ E,\ \mathit{Inv})$$

where $L$ is a finite set of **locations**, $l_0 \in L$ the initial location, $C$ a finite set of real-valued **clocks**, $\Sigma$ a finite set of **actions**, $E \subseteq L \times \mathcal{B}(C) \times \Sigma \times 2^{C} \times L$ the set of **edges**, and $\mathit{Inv} : L \to \mathcal{B}(C)$ assigns **invariants** to locations.

An edge $(l, g, a, r, l')$ goes from $l$ to $l'$ with **guard** $g$, action $a$, and clock reset set $r \subseteq C$. Guards and invariants are conjunctions of constraints of the form $x \bowtie n$ or $x - y \bowtie n$ with $\bowtie\ \in \{<, \leq, =, \geq, >\}$ and $n$ a natural number (or rational constant).

#### Semantics

A **state** is a pair $(l, v)$ of a location and a clock valuation $v : C \to \mathbb{R}_{\geq 0}$. There are two kinds of transitions:

- **Delay transition**: time elapses by $d \geq 0$, and all clocks advance uniformly, allowed only if the invariant holds throughout:

$$(l, v) \xrightarrow{d} (l, v + d) \quad \text{if } \forall d' \in [0, d]:\ v + d' \models \mathit{Inv}(l)$$

- **Discrete transition**: an edge fires if the guard is satisfied and the target invariant holds after resets:

$$(l, v) \xrightarrow{a} (l', v') \quad \text{if } v \models g,\ v' = v[r := 0],\ v' \models \mathit{Inv}(l')$$

The state space is **uncountably infinite** because clocks are real-valued. Decidability comes from finite abstractions.

#### Key Modeling Ideas

| Construct | Role |
| --- | --- |
| **Clock** | Measures elapsed time since last reset; all clocks advance at rate 1 |
| **Guard** | Restricts when an edge may fire ("not before 3 s") |
| **Invariant** | Forces the automaton to leave a location before a time bound ("must leave within 5 s") |
| **Reset** | Restarts a clock at an edge |
| **Urgent / committed location** | Time cannot elapse; committed locations additionally force the next step to leave (UPPAAL) |
| **Broadcast / binary channel** | Synchronization between parallel automata |

Guards enforce **lower bounds**, and invariants enforce **upper bounds**. This distinction is a common source of modeling errors: a guard alone can never force an action to happen.

#### Example: Conveyor Timeout Monitor

A conveyor starts, and a sensor must detect an item within 5 seconds, or a fault is raised.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Waiting: start / x := 0
    Waiting --> Detected: sensor [x >= 1 and x <= 5]
    Waiting --> Fault: timeout [x == 5]
    Detected --> Idle: done
    Fault --> Idle: reset
```

Textual description of the constraints:

- Location `Waiting` has invariant $x \leq 5$, so time cannot pass beyond 5 s in that location.
- Edge `sensor` has guard $1 \leq x \leq 5$.
- Edge `timeout` has guard $x = 5$, so it is the only choice once the invariant is about to be violated.

In UPPAAL-style notation, a location invariant and edge annotations are written as follows.

```plaintext
Location Waiting:   invariant  x <= 5
Edge Waiting -> Detected:   guard x >= 1 && x <= 5;   sync sensor?;
Edge Waiting -> Fault:      guard x >= 5;             sync timeout!;
Edge Idle -> Waiting:       sync start?;              assign x = 0;
```

The syntax is representative of UPPAAL editor conventions; verify against the tool's documentation and version.

#### Networks of Timed Automata

Real systems are modeled as **parallel compositions** of timed automata communicating through **channels** and **shared variables**. A synchronization on channel `a` occurs when one automaton executes `a!` (send) and another `a?` (receive) simultaneously. **Broadcast channels** let one sender synchronize with all ready receivers. The composed system has a location vector and a joint clock valuation.

#### Region and Zone Abstractions

To decide reachability, the infinite state space is reduced to a finite one.

- **Region abstraction** (Alur-Dill): clock valuations are partitioned into finitely many equivalence classes based on integer parts and the ordering of fractional parts, with the maximum constant $M$ used in constraints. The number of regions is bounded by:

$$|C|! \cdot 2^{|C|} \cdot \prod_{x \in C} (2 M_x + 2)$$

where $M_x$ is the largest constant compared to clock $x$. The count is exponential in the number of clocks.

- **Zone abstraction**: a **zone** is a convex set of clock valuations described by a conjunction of difference constraints $x_i - x_j \bowtie c$. Zones are represented by **Difference Bound Matrices (DBM)** and are the practical basis of tools such as UPPAAL. Zone-based algorithms need **extrapolation (widening)** to guarantee termination, and correctness has been studied for various extrapolation operators.

**Complexity**: reachability (emptiness) for timed automata is **PSPACE-complete**. Language inclusion (equivalence) is undecidable in general for nondeterministic timed automata, although it is decidable for deterministic ones.

#### Worked Example: Timed Property Check

Consider two automata: a `Sender` that transmits a message and expects an acknowledgement, and a `Receiver` that acknowledges after a processing delay between 2 ms and 4 ms. The network delay is bounded by 1 ms each way.

The maximum round-trip time is:

$$RTT_{max} = d_{net} + d_{proc}^{max} + d_{net} = 1 + 4 + 1 = 6\ \text{ms}$$

**Output**

If the sender's retransmission timeout is set to 5 ms, model checking would find a scenario where the sender retransmits although the acknowledgement is still in transit (a spurious retransmission). Setting the timeout to at least 6 ms removes this scenario under the stated delay bounds. The result depends on the assumed bounds and ignores clock drift between the two nodes.

### Property Specification and Verification

#### Temporal Logics

| Logic | Used With | Notes |
| --- | --- | --- |
| **CTL / LTL** | Untimed Petri nets and automata | Standard branching-time and linear-time logics |
| **TCTL** | Timed automata | CTL with time-bounded operators |
| **UPPAAL query language** | Networks of timed automata | A fragment of TCTL |
| **MITL / STL / MTL** | Timed and hybrid traces | Metric temporal logics with time intervals |

UPPAAL queries commonly use:

```plaintext
A[] not deadlock                     // safety: no deadlock in any reachable state
A[] (Sender.Waiting imply x <= 6)    // safety: time-bounded invariant
E<> Receiver.Ack                     // reachability: acknowledgement is possible
Sender.Sent --> Sender.Acked         // liveness: leads-to
A<> Sender.Done                      // inevitability
```

The query grammar shown follows the UPPAAL convention; other tools use different notations.

An example bounded-response TCTL property:

$$\mathbf{AG}\big(\text{request} \Rightarrow \mathbf{AF}_{\leq 10\,\text{ms}}\ \text{response}\big)$$

meaning every request is guaranteed a response within 10 ms on all paths.

#### Verification Workflow

```mermaid
flowchart TD
    REQ[Requirements: safety, timing, resources] --> MOD[Formal Model: Petri net or timed automata]
    MOD --> SIM[Interactive Simulation]
    SIM --> SPEC[Formalize Properties: CTL, TCTL, LTL]
    SPEC --> MC[Model Checking]
    MC --> RES{Property Holds?}
    RES -->|Yes| ACC[Accept, Document Assumptions]
    RES -->|No| CEX[Counterexample Trace]
    CEX --> DIAG[Diagnose: model error or design flaw]
    DIAG --> MOD
    ACC --> IMPL[Implementation and Testing]
    IMPL -->|Measured timing| MOD
```

Counterexample traces are a major practical benefit: they show a concrete sequence leading to the violation.

### Extensions of Timed Automata

| Extension | Adds | Use |
| --- | --- | --- |
| **Priced / weighted timed automata** | Costs on locations and edges (energy, money) | Optimal scheduling, energy-aware planning |
| **Stochastic timed automata (UPPAAL SMC)** | Probability distributions over delays and choices | Statistical model checking of performance and reliability |
| **Timed games (UPPAAL Stratego / TIGA)** | Controllable and uncontrollable edges | Controller synthesis under timing constraints |
| **Hybrid automata** | Continuous variables with differential equations | Physical process dynamics; reachability is undecidable in general |
| **Probabilistic timed automata** | Probabilistic choices | Protocol reliability (PRISM) |
| **Parametric timed automata** | Unknown timing parameters | Parameter synthesis (IMITATOR); most problems undecidable in general |

Timed automata are a decidable subclass of **hybrid automata** in which every continuous variable is a clock with derivative equal to 1.

### Comparison: Petri Nets versus Timed Automata

| Aspect | Petri Nets | Timed Automata |
| --- | --- | --- |
| **Primary strength** | Concurrency, resources, causality | Precise quantitative timing |
| **State representation** | Marking (token distribution) | Location plus clock valuation |
| **Time** | Optional (time, timed, stochastic extensions) | Intrinsic (clocks) |
| **Unbounded resources** | Naturally (unbounded places) | Finite locations; unbounded counters need integer variables |
| **Graphical clarity for parallelism** | High, without product-state blow-up | Composition via product; explicit channels |
| **Decidability** | Reachability decidable (untimed P/T); undecidable with inhibitor arcs or general time | Reachability decidable (PSPACE-complete) |
| **Typical tools** | CPN Tools, TINA, PIPE, GreatSPN, Snoopy | UPPAAL, Kronos, IMITATOR, PRISM (for probabilistic variants) |
| **Typical use** | Workflow, manufacturing flow, deadlock/liveness | Protocol timing, real-time scheduling, timeout logic |
| **Relationship** | Time Petri nets and timed automata can be translated into each other under restrictions | Translation is not always exact; expressiveness depends on class |

The expressiveness relationship is subtle. Bounded time Petri nets are generally translatable to timed automata, while unrestricted classes differ in expressiveness, so translation should be verified rather than assumed.

### Tools

| Tool | Formalism | Notes |
| --- | --- | --- |
| **UPPAAL** | Timed automata (with SMC, Stratego, TIGA variants) | Academic and commercial licensing; verify the license terms for the intended use |
| **TINA** | Time Petri nets | State class graph construction and model checking |
| **CPN Tools** | Coloured Petri nets | Simulation, state-space analysis, performance evaluation |
| **PIPE, Snoopy, GreatSPN** | P/T, stochastic, and generalized stochastic nets | Analysis and simulation |
| **Kronos, IMITATOR** | Timed and parametric timed automata | Research tools |
| **PRISM, Storm** | Probabilistic models | Probabilistic model checking |
| **Romeo** | Time Petri nets | Model checking and simulation |
| **MATLAB/Simulink Stateflow, Modelica** | Related state-based simulation | Not formal Petri or timed automata verifiers, but often the source of translations |

Tool names, capabilities, and licensing change over time, and several are research-oriented, so confirm current status before adoption.

### Application to CPS and Industry 4.0

| Use Case | Formalism | Typical Question |
| --- | --- | --- |
| **Flexible manufacturing cell** | Petri net | Can the shared robot and buffers deadlock? |
| **AGV traffic management** | Petri net or timed automata | Can two vehicles occupy the same intersection? |
| **Real-time communication (e.g., fieldbus, TSN)** | Timed automata | Does the protocol meet its end-to-end deadline? |
| **PLC program verification (SFC, ST)** | Petri net or timed automata (via translation) | Are interlocks and sequences safe and live? |
| **Safety controller with timeouts** | Timed automata | Does the watchdog always trigger within its bound? |
| **Batch and workflow processes** | Workflow net | Is the process sound (always terminates properly)? |
| **Throughput and availability** | Stochastic Petri net | What is the expected utilization or downtime? |
| **Scheduling and planning** | Priced timed automata | What schedule minimizes energy or makespan? |
| **Digital twin behavior checking** | Either, as executable model | Does observed behavior conform to the model? |

Translations from IEC 61131-3 programs and IEC 61499 function blocks to timed automata or Petri nets are an active research and tooling area, and coverage of language features is typically partial.

### Design Guidelines

- **Choose the formalism by the question**: resource and concurrency questions suggest Petri nets; hard timing bounds suggest timed automata.
- **Abstract deliberately**: include only the behavior and time constants relevant to the property.
- **Keep models small and modular**: use hierarchy, templates, and parameterized components.
- **Document the environment assumptions**: unverified assumptions about the environment (delays, arrival rates) undermine verification results.
- **Distinguish guards from invariants** in timed automata: use invariants to force progress and guards to restrict when actions may occur.
- **Check for timelocks** (states where time cannot progress and no action is possible), which invalidate verification.
- **Use small integer time units** and scale the model, since large constants inflate the state space.
- **Validate by simulation first**, then verify formally, and inspect counterexamples carefully.
- **Feed measured timing data** (execution times, network delays) back into model parameters.
- **Version-control models** with the properties and queries that accompany them.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing guards with invariants | Model allows infinite delay, so liveness proofs are vacuous | Add invariants to enforce upper bounds |
| Timelock or zeno behavior | Meaningless verification results | Check `A[] not deadlock` and ensure time progress |
| Unbounded places in Petri nets | Infinite state space | Add capacity places (complementary places) or analyze with coverability |
| State explosion | Verification runs out of memory or time | Abstraction, reduction, symmetry, compositional verification |
| Modeling implementation timing as exact | False assurance | Use intervals and worst-case bounds, and validate on hardware |
| Ignoring clock drift and synchronization | Distributed timing errors | Model drift bounds where relevant |
| Assuming tool semantic equivalence | Different results across tools | Study each tool's firing semantics (e.g., single-server versus infinite-server, urgency) |
| Verifying the model, not the system | Model-implementation gap | Use conformance testing, monitoring, and code-level verification |
| Overly broad properties | Uninformative "true" results | Specify precise, requirement-derived properties |
| Wrong time-Petri-net firing semantics | Incorrect timing bounds | Confirm strong versus weak time semantics and enabling memory policy |

### Conclusion

Petri nets and timed automata are complementary formal models for the discrete-event and real-time aspects of cyber-physical systems. Petri nets excel at expressing concurrency, synchronization, and resource contention, and support structural analyses such as place and transition invariants. Timed automata add real-valued clocks, guards, and invariants to state machines, and their decidable reachability problem underpins model checkers such as UPPAAL. Extensions (coloured, stochastic, priced, probabilistic, and game-based) widen their reach to performance evaluation, optimization, and controller synthesis. In Industry 4.0 settings, they help engineers prove absence of deadlock, bounded timing, and safe interlocking before deployment. Their reliability depends on faithful abstraction, explicit assumptions, careful use of tool-specific semantics, and validation against the real system.

### Related Topics

- Coloured Petri nets and CPN Tools workflow
- Time Petri nets, state classes, and TINA analysis
- Stochastic and generalized stochastic Petri nets
- Region and zone abstractions, DBMs, and extrapolation
- UPPAAL modeling patterns and query language
- Statistical model checking and UPPAAL Stratego
- Priced timed automata and optimal scheduling
- Hybrid automata and hybrid systems verification
- Workflow nets and soundness verification
- Translation of SFC/Grafcet and IEC 61131-3 programs to formal models
- Metric temporal logics (MITL, STL) and runtime monitoring
- Controller synthesis and timed games for CPS
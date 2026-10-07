## Temporal Logic (LTL, CTL, MTL)


### Overview

Temporal logic extends classical propositional and predicate logic with operators that express how a property's truth value changes *over time* or across sequences of system states — enabling formal specification of properties that static logic cannot express, such as "the system will eventually reach a safe state" or "a request is always eventually followed by a response." Linear Temporal Logic (LTL), Computation Tree Logic (CTL), and Metric Temporal Logic (MTL) are three of the most widely used temporal logic variants, each suited to different classes of system behavior and verification technique. Within V&V, temporal logic is the primary formalism for specifying properties of **reactive and concurrent systems** — systems whose correctness depends on the ordering, persistence, or timing of behavior across an execution, not merely a single input-output relationship, making it foundational to model checking (covered separately) and central to specifying robotics and real-time control system requirements.

### Why Temporal Logic Matters for V&V

- **Reactive system properties are inherently temporal**: Requirements like "the emergency stop must take effect within 100ms of activation" or "the robot never enters the exclusion zone while an operator is present" cannot be expressed as a simple pre/postcondition pair (as in Hoare Logic/Design by Contract) — they concern behavior across an entire execution trace or timed sequence of states.
- **Distinguishes safety from liveness**: Temporal logic gives precise formal vocabulary to two fundamental correctness categories — **safety properties** ("something bad never happens") and **liveness properties** ("something good eventually happens") — a distinction that is often only informally gestured at in natural-language requirements but is formally checkable once expressed temporally.
- **Direct input to model checking**: Temporal logic formulas are the standard specification language consumed by model checkers (e.g., SPIN, NuSMV, UPPAAL), which exhaustively verify whether a system model satisfies the formula across all reachable states — connecting specification directly to automated, exhaustive verification.

```mermaid
graph TD
    A[Temporal Logic Family] --> B[LTL — Linear Temporal Logic]
    A --> C[CTL — Computation Tree Logic]
    A --> D[MTL — Metric Temporal Logic]
    B --> B1[Single execution path per formula evaluation]
    B --> B2[No explicit branching quantifiers]
    C --> C1[Branching time — quantifies over paths]
    C --> C2[A = for all paths, E = exists a path]
    D --> D1[Adds real-valued time bounds to LTL/CTL operators]
    D --> D2[Required for real-time/timing constraint specification]
```

### Linear Temporal Logic (LTL)

LTL reasons about a *single, linear* execution trace — a sequence of states extending infinitely into the future — evaluating whether a formula holds along that one path. It does not have explicit path-quantification operators; each formula implicitly describes what must hold on the (single) path being considered.

**Core temporal operators**:

- **X (Next)**: $X\phi$ — $\phi$ holds in the next state.
- **F (Finally/Eventually)**: $F\phi$ — $\phi$ holds at some point in the future (including possibly now).
- **G (Globally/Always)**: $G\phi$ — $\phi$ holds at every state from now onward.
- **U (Until)**: $\phi \, U \, \psi$ — $\phi$ holds continuously until $\psi$ becomes true, and $\psi$ must eventually hold.
- **W (Weak Until)**: A variant of Until that does not require $\psi$ to ever hold, if $\phi$ holds forever instead.

**Example LTL specifications**:

$$G(\text{obstacle\_detected} \rightarrow F \, \text{stop\_command\_issued})$$

"It is always the case that if an obstacle is detected, a stop command is eventually issued" — a classic reactive safety-adjacent liveness property for a robotics collision-avoidance system.

$$G(\lnot \text{exclusion\_zone\_breach})$$

"It is always the case that an exclusion zone breach does not occur" — a pure safety property, the canonical form $G(\lnot \text{bad})$.

**Key Points**

- LTL is well-suited to specifying properties of a *single, non-branching* system execution and integrates naturally with automata-theoretic model checking (LTL formulas are translated into Büchi automata for verification against a system model), making it the dominant specification logic for tools such as SPIN.
- LTL cannot express certain branching-time properties directly — e.g., "there exists a path along which the system can always eventually recover" is naturally a CTL-style statement, not a single-trace LTL statement.

### Computation Tree Logic (CTL)

CTL is a **branching-time** temporal logic: rather than evaluating a formula against one linear trace, it evaluates properties over the tree of all possible future executions branching from a given state, using explicit **path quantifiers** combined with temporal operators.

**Path quantifiers**:

- **A (for All paths)**: The following temporal property must hold on every possible future execution branch.
- **E (there Exists a path)**: The following temporal property must hold on at least one possible future execution branch.

Every CTL temporal operator (X, F, G, U) must be immediately preceded by a path quantifier (A or E) — unlike LTL, a bare `Fφ` is not a well-formed CTL formula; it must be `AFφ` or `EFφ`.

**Example CTL specifications**:

$$AG(\text{low\_battery} \rightarrow EF \, \text{returned\_to\_dock})$$

"On every possible execution, whenever low battery occurs, there exists some possible future execution branch on which the robot returns to dock" — expressing *reachability* of a recovery state as a possibility, rather than a guarantee, which is a distinctly branching-time notion.

$$AG(\text{critical\_fault} \rightarrow AX \, \text{safe\_mode\_engaged})$$

"On every execution, whenever a critical fault occurs, in the very next state on every possible continuation, safe mode is engaged" — combining universal path quantification with the next-state operator for an immediate-response safety guarantee.

**Key Points**

- CTL is the specification logic underlying symbolic model checkers such as NuSMV/SMV, which exploit CTL's tree structure for efficient verification via Binary Decision Diagrams (BDDs).
- LTL and CTL are formally incomparable in expressive power: some properties expressible in LTL cannot be expressed in CTL, and vice versa (e.g., CTL's "there exists a path where P holds infinitely often" has no direct LTL equivalent, since LTL commits to reasoning about a single path at formula-evaluation time). **CTL*** is a unifying superset logic that subsumes both, at the cost of higher verification complexity.

### Metric Temporal Logic (MTL)

MTL extends LTL by attaching **explicit real-valued time bounds** to temporal operators, addressing a fundamental limitation of both LTL and CTL: neither can express *how quickly* something must happen, only that it eventually or always does — both are **qualitative** temporal logics, whereas real-time and robotics systems frequently require **quantitative** timing guarantees.

**Bounded temporal operators**:

- $F_{[a,b]}\phi$ — $\phi$ holds at some point within the time interval $[a,b]$ from now.
- $G_{[a,b]}\phi$ — $\phi$ holds throughout the entire time interval $[a,b]$ from now.
- $\phi \, U_{[a,b]} \, \psi$ — $\phi$ holds until $\psi$ becomes true, and $\psi$ becomes true within $[a,b]$.

**Example MTL specification**:

$$G(\text{emergency\_stop\_triggered} \rightarrow F_{[0, 0.1]} \, \text{motors\_halted})$$

"It is always the case that when emergency stop is triggered, motors are halted within 0.1 seconds" — directly encoding a hard real-time deadline requirement, which neither plain LTL nor CTL can express without the metric time bound.

**Key Points**

- MTL (and its close relative, **Signal Temporal Logic, STL**, commonly used for specifying properties of continuous/hybrid signals rather than discrete states) is the appropriate specification formalism whenever a V&V requirement includes an explicit timing deadline, response-time bound, or duration constraint — a very common requirement category in robotics and embedded real-time control systems.
- Verifying MTL properties is generally more computationally expensive than LTL/CTL, since the underlying model checker must reason about real-valued or densely sampled time in addition to discrete state transitions; tools such as UPPAAL (for timed automata) are commonly used specifically because they are designed around this metric-time verification problem.

### Comparison Summary

| Aspect | LTL | CTL | MTL |
| --- | --- | --- | --- |
| Time model | Linear (single trace) | Branching (tree of paths) | Linear, with metric time bounds |
| Path quantification | Implicit (one path) | Explicit (A / E) | Implicit (one path), like LTL |
| Timing constraints | Not expressible | Not expressible | Explicitly expressible (intervals) |
| Typical model checker | SPIN | NuSMV/SMV | UPPAAL (timed automata) |
| Best suited for | Reactive protocol/logic properties | Existence-of-recovery-path properties | Real-time/hard-deadline properties |

### Safety vs. Liveness Properties

**Key Points**

- A **safety property** has the canonical form $G(\lnot \text{bad})$ — "a bad thing never happens." Safety violations are always demonstrable by a *finite* execution prefix (a single bad state occurring is sufficient evidence of violation), making safety properties generally more tractable to verify and to test against.
- A **liveness property** has the canonical form $G F(\text{good})$ or $F(\text{good})$ — "a good thing eventually (and/or infinitely often) happens." Liveness violations, in the general case, require reasoning about an *infinite* execution (the good thing never happening, ever), which is why liveness verification typically relies on model checking's ability to reason about infinite behavior via cycle detection in the system model, rather than finite testing alone.
- [Inference] Because liveness properties concern infinite behavior, pure testing (which only ever observes finite executions) can demonstrate liveness violations only heuristically (e.g., "it hasn't happened within N steps, which is suspicious") rather than definitively, making liveness properties a domain where model checking provides verification value that testing fundamentally cannot replicate, though the practical significance of this gap depends on how directly liveness properties matter for a given system's requirements.

### Temporal Logic in Robotics V&V

- **Mission and task specification**: LTL is commonly used in robotics to formally specify high-level mission requirements for motion/task planning (e.g., "eventually visit region A, and never enter region B until region A has been visited"), with synthesis techniques automatically generating a robot controller provably satisfying the LTL specification.
- **Timed safety requirements**: MTL/STL are the natural fit for the pervasive real-time deadline requirements in robotic control (actuator response times, sensor sampling deadlines, communication timeout bounds), often verified against **timed automata** models using tools like UPPAAL.
- **Signal Temporal Logic (STL) for continuous behavior monitoring**: [Inference] STL's ability to reason about continuous-valued signals (rather than purely discrete states) makes it a commonly cited fit for runtime monitoring of robotic sensor/control signal properties (e.g., "velocity never exceeds bound X for more than duration Y"), complementing offline model checking with online verification during actual operation, though adoption maturity varies across the robotics tooling ecosystem.

### Common Pitfalls

- Attempting to express a hard real-time deadline requirement in plain LTL or CTL, which structurally cannot represent quantitative time bounds — MTL/STL or timed-automata-based formalisms are required instead
- Conflating safety and liveness properties when writing specifications, leading to a formula that is verifiable via finite counterexample search being treated as if it required (harder) infinite-trace liveness verification, or vice versa
- Assuming LTL and CTL are interchangeable or that one strictly subsumes the other — their genuinely incomparable expressive power means the choice must be driven by whether the property is inherently single-trace or branching-time in nature
- Underestimating the computational cost of MTL/timed verification relative to untimed LTL/CTL model checking, which can make naively specified timed properties intractable to verify at scale without careful model abstraction

### Related Topics

- Model Checking and State Space Exploration
- Formal Specification Languages (Z, VDM, B-Method)
- Timed Automata and Real-Time System Verification (UPPAAL)
- Design by Contract and Hoare Logic
- Runtime Verification and Online Monitoring
- Signal Temporal Logic for Continuous/Hybrid Systems
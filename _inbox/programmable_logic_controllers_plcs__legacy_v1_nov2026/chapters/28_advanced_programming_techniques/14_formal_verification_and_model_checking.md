## Formal Verification and Model Checking


### Overview

Formal verification uses mathematical models and automated reasoning to prove that a PLC program satisfies a stated requirement for every input sequence the model allows, not just the sequences a test engineer thought of. **Model checking** is the most widely used technique. It builds a finite-state model of the program and exhaustively explores its reachable states against properties written in a precise language such as temporal logic. If a property fails, the checker returns a **counterexample**, a concrete input sequence that leads to the violation.

PLC programs are good candidates for formal methods for four reasons:

1. **Cyclic, discrete execution:** the scan cycle (read inputs, execute logic, write outputs) maps naturally onto a state transition system.
2. **Mostly Boolean and small-integer data:** interlocks, sequences, and state machines have manageable state spaces.
3. **Safety and availability stakes:** an unreachable-but-forgotten edge case (simultaneous inputs, restart after power loss) can cause equipment damage or injury.
4. **Long lifetimes:** programs are modified for decades, so properties that can be re-checked automatically protect against regressions.

**Key Points**

- Verification proves a **model** against a **specification**. It does not prove that the specification is correct, that wiring and sensors behave as assumed, or that the compiler and PLC runtime are faultless.
- A successful proof is only as strong as the **environment assumptions** (what the inputs are allowed to do). Document and review them as carefully as the properties.
- State-space explosion is the main practical limit. Abstraction, bounded data ranges, and decomposition are standard remedies.
- Formal verification complements testing, simulation, and code review. It does not replace commissioning tests or functional safety lifecycle activities.
- Tool features, syntax, supported PLC languages, and output formats vary by tool and version. Verify against the documentation of the specific tool you use.

---

### Core Concepts and Terminology

| Term | Concise Definition |
| --- | --- |
| State | An assignment of values to every variable that influences future behavior (memory bits, timers, counters, retained values) |
| Transition system | A set of states, initial states, and a transition relation describing how one scan moves the system from one state to the next |
| Kripke structure | A transition system whose states are labelled with the atomic propositions true in them; the standard semantic model for temporal logic |
| Property | A statement about system behavior that is either satisfied or violated by the model |
| Safety property | "Something bad never happens" (violations are always witnessed by a finite trace) |
| Liveness property | "Something good eventually happens" (violations require an infinite trace, such as a loop) |
| Invariant | A condition that holds in every reachable state |
| Temporal logic | A logic that expresses properties over sequences of states (LTL) or trees of possible futures (CTL) |
| Counterexample | A trace (finite, or a finite prefix followed by a loop) demonstrating that a property is violated |
| State explosion | Exponential growth of the number of states with the number of variables |
| Abstraction | A simplified model that over-approximates the behavior of the real system |
| Spurious counterexample | A counterexample caused by over-approximation or missing assumptions that cannot occur in the real system |
| Fairness constraint | An assumption that some condition recurs infinitely often, used to exclude unrealistic infinite behaviors |
| Bounded model checking (BMC) | Searching for violations up to a fixed depth $k$ by solving a SAT/SMT problem |
| Inductive invariant | A property that holds initially and is preserved by every transition, so it holds for all reachable states |
| Assume-guarantee contract | A component specification of the form "if the environment satisfies $A$, the component guarantees $G$" |

---

### Verification, Testing, and Simulation Compared

| Aspect | Testing / Simulation | Static Analysis | Model Checking | Deductive Proof |
| --- | --- | --- | --- | --- |
| Coverage of input sequences | Only those executed | Syntactic or abstract | All sequences within the model | All sequences, for arbitrary parameters |
| Result on failure | Observed failure | Warning (may be false) | Concrete counterexample | Failed proof (needs interpretation) |
| Automation | High | High | High (push-button) | Low to medium (expert-guided) |
| Typical limit | Cost of enumerating scenarios | Precision | State explosion | Human effort |
| Typical PLC use | FAT/SAT, regression tests | Coding rule checks, runtime errors | Interlocks, sequences, state machines | Reusable library blocks, safety kernels |

---

### Formal Model of a PLC Program

#### Scan Cycle as a Transition System

A PLC program with state variables $v_1,\dots,v_n$ and inputs $i \in I$ is modeled as a transition system $M = (S, S_0, T, L)$, where:

- $S$ is the set of states, $S \subseteq D_1 \times \dots \times D_n$ with $D_j$ the domain of variable $v_j$.
- $S_0 \subseteq S$ is the set of initial states (after cold start, or after a warm restart for retentive variables).
- $T \subseteq S \times S$ is the transition relation.
- $L$ labels each state with the atomic propositions that hold in it.

One scan executes the program statements sequentially, which is a composition of per-statement functions:

$$F = F_k \circ F_{k-1} \circ \dots \circ F_1$$



$$s' = F(s, i), \qquad T(s, s') \iff \exists\, i \in I : s' = F(s, i)$$

Outputs are produced at the end of the scan: $o = G(s, i)$. Because the input vector $i$ can take any value allowed by the environment model in every scan, the model is nondeterministic even though the program itself is deterministic.

The size of the state space is the product of the variable domain sizes:

$$|S| = \prod_{j=1}^{n} |D_j|$$

**Example**

A program with 64 `BOOL` variables and ten 16-bit `INT` variables has

$$|S| = 2^{64} \cdot \left(2^{16}\right)^{10} = 2^{224} \approx 2.7 \times 10^{67}$$

states, which cannot be enumerated explicitly. Symbolic and SAT/SMT-based methods can still handle many such programs because the reachable set is represented implicitly [Inference: practical success depends on program structure].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="100%" role="img" aria-label="PLC Program as a Transition System (svg_diagram)">
<title>PLC Program as a Transition System (svg_diagram)</title>
<rect x="0" y="0" width="780" height="320" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">PLC Program as a Transition System (svg_diagram)</text>
<rect x="20" y="95" width="150" height="100" rx="6" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="95" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Environment</text>
<text x="95" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Inputs i: any value</text>
<text x="95" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">allowed by assumptions</text>
<text x="95" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">in every scan</text>
<rect x="205" y="55" width="340" height="205" rx="8" fill="#fff4e0" stroke="#a15c00" />
<text x="375" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC scan: s' = F(s, i)</text>
<rect x="217" y="90" width="90" height="50" rx="5" fill="#ffffff" stroke="#a15c00" />
<text x="262" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1 Read</text>
<text x="262" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">inputs</text>
<rect x="320" y="90" width="110" height="50" rx="5" fill="#ffffff" stroke="#a15c00" />
<text x="375" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2 Execute logic</text>
<text x="375" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(in order)</text>
<rect x="443" y="90" width="92" height="50" rx="5" fill="#ffffff" stroke="#a15c00" />
<text x="489" y="111" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3 Write</text>
<text x="489" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">outputs</text>
<rect x="280" y="188" width="190" height="55" rx="5" fill="#fdf6d8" stroke="#a15c00" />
<text x="375" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Retained state s</text>
<text x="375" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">memory bits, timers, counters</text>
<line x1="170" y1="115" x2="215" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<line x1="307" y1="115" x2="318" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<line x1="430" y1="115" x2="441" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<line x1="355" y1="140" x2="355" y2="186" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<line x1="395" y1="188" x2="395" y2="142" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<rect x="590" y="55" width="170" height="90" rx="6" fill="#f3e8fd" stroke="#5b2a86" />
<text x="675" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Property monitor</text>
<text x="675" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Checks invariants and</text>
<text x="675" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">temporal formulas</text>
<rect x="590" y="180" width="170" height="80" rx="6" fill="#e6f7e9" stroke="#1e6b2e" />
<text x="675" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Verdict</text>
<text x="675" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Holds for all reachable</text>
<text x="675" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">states, or counterexample</text>
<line x1="535" y1="115" x2="588" y2="100" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<line x1="675" y1="145" x2="675" y2="178" stroke="#333333" stroke-width="1.5" marker-end="url(#fvarr)" />
<text x="390" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">The checker explores every input sequence the environment model permits.</text>
</svg>

**Key Points**

- Properties are evaluated at scan boundaries. Intermediate values inside a scan (before outputs are written) are invisible to the environment and are normally not part of a property.
- Statements execute **in order**. A later statement reads the already-updated value of a variable assigned earlier in the same scan, while an earlier statement reads the value retained from the previous scan. The model must preserve this order (see the arbitration example below).
- IEC 61131-3 leaves some behaviors implementation-defined (for example, initialization details and evaluation order in graphical languages), and vendors differ. Confirm that the model matches the target runtime.

---

### Specifying Properties

#### Temporal Logics

| Logic | Time Model | Typical Operators | Strength |
| --- | --- | --- | --- |
| LTL (Linear Temporal Logic) | One path at a time | $X$ (next), $F$ (eventually), $G$ (always), $U$ (until), $W$ (weak until) | Natural for "for every execution, ..." requirements; supports fairness assumptions in the formula |
| CTL (Computation Tree Logic) | Tree of possible futures | $AX, EX, AF, EF, AG, EG, A[\cdot U \cdot], E[\cdot U \cdot]$ | Branching statements such as "it is always possible to return to idle"; efficient fixpoint algorithms |
| MTL / TCTL (real-time extensions) | Continuous or discrete time bounds | Bounded operators such as $F_{\le 5\,s}$ | Explicit timing requirements; usually need timed-automata tools |

In CTL, the path quantifier ($A$ for all paths, $E$ for some path) must prefix every temporal operator. The following operators are defined through fixpoints over the set of states satisfying $p$:

$$EF\,p = \mu Z.\,(p \lor EX\,Z) \qquad AG\,p = \nu Z.\,(p \land AX\,Z)$$

Here $\mu$ is the least fixpoint and $\nu$ the greatest fixpoint.

An invariant property $P$ holds if the reachable set lies inside $P$:

$$Reach = \mu Z.\,\big(S_0 \cup Post(Z)\big), \qquad M \models G\,P \iff Reach \subseteq P$$

where $Post(Z)$ is the set of successors of states in $Z$.

#### Specification Patterns for PLC Requirements

| Pattern | Meaning | LTL Template | PLC Example |
| --- | --- | --- | --- |
| Absence / mutual exclusion | A condition never occurs | $G\,\neg P$ | $G\,\neg(OpenCmd \land CloseCmd)$ |
| Universality / interlock | A condition always holds | $G\,P$ | $G\,(EStop \rightarrow \neg Motor)$ |
| Existence | A condition occurs at least once | $F\,P$ | $F\,Idle$ |
| Response | A trigger is eventually followed by a reaction | $G\,(S \rightarrow F\,P)$ | $G\,(StartCmd \rightarrow F\,Running)$ |
| Precedence | An event happens only after another | $\neg P\;W\;S$ | $\neg Heater\;W\;FanOn$ |
| Stability / latching | A state persists until a release condition | $G\,(P \rightarrow (P\;W\;R))$ | $G\,(Run \rightarrow (Run\;W\;(Stop \lor EStop \lor Fault)))$ |
| Recoverability (CTL) | A state is reachable from everywhere | $AG\,EF\,P$ | $AG\,EF\,Idle$ |
| Bounded response | A reaction within $N$ scans | $G\,(S \rightarrow F_{[0,N]}\,P)$ | Pump stops within 20 scans of dry-level |

Bounded temporal operators are not available in every tool. A portable alternative is a **monitor**: an auxiliary counter added to the model that counts scans since the trigger, with an invariant relating it to $N$.

#### Property Classes Specific to PLC Software

| Class | Example | Typical Technique |
| --- | --- | --- |
| Safety interlocks | Press cannot cycle while the guard door is open | Invariant checking |
| Sequence correctness | Steps of a batch sequence occur in the allowed order | LTL/CTL on step variables |
| Deadlock freedom | A state machine always has an enabled transition | $AG\,EX\,\top$ style checks, reachability |
| Restart behavior | After power restoration, no output energizes before a start command | Properties over the initial states of warm and cold restart |
| Runtime-error freedom | No division by zero, array index in bounds, no integer overflow | Abstract interpretation, BMC |
| Timing | Output deactivated within a bounded number of scans | Monitors, timed automata |
| Determinism and race freedom | Outputs do not depend on task interleaving | Multi-task models, interleaving semantics |

---

### Model Checking Algorithms and Techniques

| Technique | Idea | Strength | Limitation |
| --- | --- | --- | --- |
| Explicit-state | Enumerate states one by one, store visited states | Simple, good counterexamples, supports partial-order reduction | Memory grows with the number of states |
| Symbolic (BDD-based) | Represent sets of states as Boolean functions in binary decision diagrams | Handles very large Boolean state spaces | BDD size can blow up for arithmetic |
| Bounded model checking (SAT/SMT) | Unroll the transition relation $k$ times and ask a solver for a violation | Fast bug finding, supports bit-vectors and arithmetic | Proves nothing beyond depth $k$ by itself |
| k-induction | Prove a base case and an inductive step of depth $k$ | Gives unbounded proofs | Needs inductive (or strengthened) properties |
| IC3 / PDR | Incrementally build an inductive strengthening of the property | Effective unbounded safety proofs on hardware-like models | Tool-dependent performance |
| CEGAR (abstraction-refinement) | Verify an abstraction, refine it using spurious counterexamples | Scales to larger programs | Refinement loop may not terminate |
| Abstract interpretation | Over-approximate variable values (intervals, relations) | Sound proofs of runtime-error freedom | False alarms from imprecision |
| Theorem proving | Machine-checked proofs, possibly interactive | Arbitrary systems and parameters | Requires expertise and effort |

#### Bounded Model Checking Formula

For initial predicate $I$, transition relation $T$, and safety property $P$, the depth-$k$ query is:

$$BMC_k = I(s_0) \;\land\; \bigwedge_{j=0}^{k-1} T(s_j, s_{j+1}) \;\land\; \bigvee_{j=0}^{k} \neg P(s_j)$$

A satisfying assignment is a counterexample of length at most $k$. If the formula is unsatisfiable, no violation exists within $k$ scans, which is a proof only when $k$ reaches a completeness threshold (for example, the diameter of the reachable state graph).

#### k-Induction

A safety property $P$ holds for all reachable states if both of the following are unsatisfiable:

$$\text{Base: } I(s_0) \land \bigwedge_{j=0}^{k-1} T(s_j,s_{j+1}) \land \bigvee_{j=0}^{k} \neg P(s_j)$$



$$\text{Step: } \bigwedge_{j=0}^{k} P(s_j) \;\land\; \bigwedge_{j=0}^{k} T(s_j,s_{j+1}) \;\land\; \neg P(s_{k+1})$$

For $k = 0$ (plain induction) the step case asks whether any state satisfying $P$ can step to a state violating $P$. A failing step case can be caused by an **unreachable** pre-state, which means the property is true but not inductive. Increasing $k$ or adding strengthening invariants usually resolves this.

#### Complexity

LTL model checking is PSPACE-complete in the size of the formula and the compactly represented system. The model itself can be exponential in the number of variables. This is why state-space reduction is central in practice.

#### State-Space Reduction Techniques

| Technique | Effect |
| --- | --- |
| Cone-of-influence reduction (slicing) | Remove variables that cannot influence the property |
| Data abstraction | Replace `REAL` or large integers with intervals, enumerations, or saturating counters |
| Bounded domains | Restrict inputs and counters to the ranges the process allows |
| Scan-time abstraction | Replace timers with scan counters (see the timer section below) |
| Decomposition | Verify subsystems separately with assume-guarantee contracts |
| Symmetry reduction | Exploit identical instances (for example, equal pump or valve blocks) |
| Partial-order reduction | Skip equivalent interleavings in multi-task models |

---

### Verification Workflow

```mermaid
flowchart TD
    A["Collect requirements (safety, process, functional)"] --> B["Formalize as properties: invariants, LTL, CTL"]
    B --> C["Extract model from PLC source (ST, FBD, LD, SFC)"]
    C --> D["Define environment assumptions and initial states"]
    D --> E["Run model checker or solver"]
    E --> F{"Result?"}
    F -- "Property holds" --> G["Record proof, tool version, assumptions, model hash"]
    F -- "Counterexample" --> H["Replay trace in simulator or test bench"]
    H --> I{"Reproduced on real logic?"}
    I -- "Yes" --> J["Fix program or correct requirement"]
    I -- "No" --> K["Refine model or add justified assumption"]
    J --> E
    K --> E
    F -- "Out of memory or time" --> L["Abstract, slice, bound data, or use BMC and k-induction"]
    L --> E
    G --> M["Re-run automatically on every program change"]
```

#### Choosing a Technique

```mermaid
flowchart TD
    A["What do you need to establish?"] --> B{"Property type"}
    B -- "Runtime errors, overflow, bounds" --> C["Abstract interpretation or BMC on code"]
    B -- "Safety invariant on Boolean logic" --> D["Symbolic model checking or IC3"]
    B -- "Sequence or liveness" --> E["LTL or CTL model checking with fairness assumptions"]
    B -- "Real-time bound" --> F{"Scan time roughly constant?"}
    F -- "Yes" --> G["Scan-counter abstraction plus invariant"]
    F -- "No" --> H["Timed automata or interval bounds on scan time"]
    B -- "Reusable library block, arbitrary parameters" --> I["Deductive proof or contract-based verification"]
```

---

### Translating PLC Semantics to Models

| PLC Construct | Modeling Approach | Caveat |
| --- | --- | --- |
| `BOOL` | Boolean variable | None |
| `INT`, `DINT`, `USINT` | Bounded integer or fixed-width bit-vector | Overflow and wraparound must match the target runtime; unsigned types need unsigned semantics |
| `REAL`, `LREAL` | Intervals, fixed-point approximation, or SMT floating-point theory | Floating point greatly increases solver cost; rounding behavior is platform-dependent |
| `TON`, `TOF`, `TP` | Scan-counter abstraction or timed automata | Accuracy depends on scan-time assumptions |
| `R_TRIG`, `F_TRIG` | A retained "previous value" bit | The previous value updates every scan, including when the block is skipped |
| `CTU`, `CTD`, `CTUD` | Bounded counter with saturation | Domain bounds must match the counter data type |
| Function block instances | One state record (or module instance) per instance | Instance-specific state persists between calls |
| `VAR RETAIN` | Initial value depends on cold or warm start | Model both restart modes as distinct initial-state sets |
| Arrays | Fixed-size arrays or separate variables | Index bounds are verification targets |
| `FOR`/`WHILE` loops | Unroll up to a proven bound | Termination must be established separately |
| Pointers, references | Abstract or forbid in verified code | Aliasing complicates the model |
| Sequential Function Chart | Step variables and transition conditions | Transition evaluation order and simultaneous firing rules are implementation-specific |
| Ladder Diagram | Translate networks in execution order | Network order determines which values later rungs see |
| Multiple tasks and interrupts | Interleaving of task bodies with preemption points | Data consistency between tasks is a frequent defect source |
| I/O image | Inputs sampled once at the start of the scan | Direct (immediate) I/O instructions break this assumption |

#### Timers as Scan Counters

When the scan time $T_{scan}$ is approximately constant, a timer with preset $PT$ expires after about

$$n = \left\lceil \frac{PT}{T_{scan}} \right\rceil$$

scans. If the scan time varies between $T_{min}$ and $T_{max}$, the number of scans to expiry lies in the interval

$$\left\lceil \frac{PT}{T_{max}} \right\rceil \le n \le \left\lceil \frac{PT}{T_{min}} \right\rceil$$

A sound proof of "the timer has **not** yet expired" should use the larger bound, and a sound proof of "the timer **has** expired" should use the smaller bound.

**Example**

For $PT = 2\,\text{s}$ and $T_{scan} = 100\,\text{ms}$: $n = 20$ scans. The exact off-by-one behavior depends on how the runtime accumulates elapsed time [Inference]. Validate the abstraction against the target controller or its simulator.

#### Environment Modeling

The environment model constrains what inputs can do. Three common choices:

| Environment Model | Description | Risk |
| --- | --- | --- |
| Free inputs | Every input takes any value in every scan | May produce unrealistic counterexamples (for example, a limit switch for "open" and "closed" both true) |
| Constrained inputs | Add invariants, such as mutual exclusion of limit switches | Wrong constraints hide real defects (unsound proofs) |
| Closed-loop plant model | Model the process (tank level, valve travel time) that reacts to outputs | More realistic, larger model, and the plant model itself needs validation |

Treat every environment constraint as an **assumption to be justified** (for example, by sensor datasheets, wiring review, or independent monitoring) and list it in the verification report. Sensor faults, wire breaks, and stuck contacts are only covered if they are modeled as possible input behaviors.

---

### Worked Example: Motor Start/Stop Interlock

#### Program Under Verification

```iecst
PROGRAM MotorCtrl
VAR_INPUT
    Start : BOOL;
    Stop  : BOOL;
    EStop : BOOL;   // TRUE = emergency stop demanded (already decoded from the NC chain)
    Fault : BOOL;
END_VAR
VAR_OUTPUT
    Run   : BOOL;
END_VAR

Run := (Start OR Run) AND NOT Stop AND NOT EStop AND NOT Fault;
END_PROGRAM
```

The seal-in term `Run` makes the motor latch on after `Start`. All stop conditions dominate.

#### Requirements

| ID | Requirement | Formalization |
| --- | --- | --- |
| R1 | The motor shall never run while an emergency stop is demanded | $G\,(EStop \rightarrow \neg Run)$ |
| R2 | The motor shall never run while a fault is active | $G\,(Fault \rightarrow \neg Run)$ |
| R3 | A running motor shall only stop because of a stop condition | $G\,(Run \rightarrow X\,(Run \lor Stop \lor EStop \lor Fault))$ |
| R4 | From every reachable state, the motor can be started | $AG\,EF\,Run$ |
| R5 (intentionally too strong) | Pressing `Start` without `Stop` shall always start the motor | $G\,((Start \land \neg Stop) \rightarrow Run)$ |

#### NuSMV Model

`Run` is modeled as the output computed in the current scan from the current inputs and the output retained from the previous scan. Inputs are declared without assignments, so they are unconstrained.

```smv
MODULE main
VAR
  start : boolean;   -- inputs: unconstrained, any value may occur in every scan
  stop  : boolean;
  estop : boolean;
  fault : boolean;
  mem   : boolean;   -- Run as retained from the previous scan
DEFINE
  run := (start | mem) & !stop & !estop & !fault;   -- output of the current scan
ASSIGN
  init(mem) := FALSE;
  next(mem) := run;

-- R1, R2: safety invariants
INVARSPEC estop -> !run;
INVARSPEC fault -> !run;

-- R3: latching behavior
LTLSPEC G (run -> X (run | stop | estop | fault));

-- R4: recoverability
SPEC AG EF run;

-- R5: intentionally too strong
INVARSPEC (start & !stop) -> run;
```

Run it with:

```bash
NuSMV motor.smv
```

**Output** (formatting varies by NuSMV version; the counterexample shown is one of several the tool may return)

```text
-- invariant estop -> !run  is true
-- invariant fault -> !run  is true
-- specification G (run -> X (((run | stop) | estop) | fault))  is true
-- specification AG (EF run)  is true
-- invariant (start & !stop) -> run  is false
-- as demonstrated by the following execution sequence
Trace Description: AG alphabetic Counterexample
Trace Type: Counterexample
-> State: 1.1 <-
  start = TRUE
  stop = FALSE
  estop = TRUE
  fault = FALSE
  mem = FALSE
```

**Interpretation**

- R1 to R4 hold for all $2^5 = 32$ states and all input sequences. Each state has $2^4 = 16$ successors because the four inputs are free, giving $32 \times 16 = 512$ transitions.
- R5 fails because `EStop` (or `Fault`) overrides `Start`. This is the desired behavior, and the counterexample shows the requirement was **worded incorrectly**. The corrected requirement is $G\,((Start \land \neg Stop \land \neg EStop \land \neg Fault) \rightarrow Run)$, which holds.

**Key Points**

- A counterexample does not always indicate a program bug. It can also expose an incomplete or contradictory requirement.
- The corrected R5 is a "start-ability" requirement. It matters because an over-restrictive program (for example, one that never starts) would still satisfy R1 and R2.

---

### Worked Example: Two-Pump Arbitration (Sequential Semantics and Liveness)

#### Program Under Verification

```iecst
PROGRAM PumpArb
VAR_INPUT
    Req1, Req2 : BOOL;
END_VAR
VAR_OUTPUT
    Pump1, Pump2 : BOOL;
END_VAR

Pump1 := Req1 AND NOT Pump2;    // reads Pump2 from the previous scan
Pump2 := Req2 AND NOT Pump1;    // reads the Pump1 value just computed in this scan
END_PROGRAM
```

The two assignments are not symmetric. The second statement sees the **updated** `Pump1`, which is why the model uses separate names for the values before and after each assignment (a form of static single assignment).

#### NuSMV Model

```smv
MODULE main
VAR
  req1 : boolean;
  req2 : boolean;
  p1   : boolean;    -- Pump1 retained from the previous scan
  p2   : boolean;    -- Pump2 retained from the previous scan
DEFINE
  p1_new := req1 & !p2;        -- Pump1 := Req1 AND NOT Pump2;
  p2_new := req2 & !p1_new;    -- Pump2 := Req2 AND NOT Pump1;
ASSIGN
  init(p1) := FALSE;
  init(p2) := FALSE;
  next(p1) := p1_new;
  next(p2) := p2_new;

-- Safety: never both pumps on after a scan
INVARSPEC !(p1_new & p2_new);

-- Liveness without assumptions
LTLSPEC (G req2) -> F p2_new;

-- Liveness with a fairness assumption on the environment
LTLSPEC ((G F !req1) & (G req2)) -> F p2_new;
```

**Output** (abbreviated and illustrative)

```text
-- invariant !(p1_new & p2_new)  is true
-- specification (G req2 -> F p2_new)  is false
-- as demonstrated by the following execution sequence
Trace Type: Counterexample
-> State: 2.1 <-
  req1 = TRUE
  req2 = TRUE
  p1 = FALSE
  p2 = FALSE
-- Loop starts here
-> State: 2.2 <-
  p1 = TRUE
-> State: 2.3 <-
-- specification ((G F !req1 & G req2) -> F p2_new)  is true
```

**Interpretation**

- Mutual exclusion holds, because if `Pump1` is set in a scan the second statement forces `Pump2` to `FALSE`.
- Starvation is possible: if `Req1` stays `TRUE` forever, `Pump1` runs forever and `Pump2` never starts. This is a **liveness** failure, shown by the loop in the counterexample. Whether it is acceptable is a requirements decision (non-preemptive priority to pump 1 may be intended).
- With the environment fairness assumption "`Req1` is released infinitely often," the response property holds. The assumption is stated explicitly in the formula, which keeps it visible to reviewers.

---

### Worked Example: Timer Abstraction and a Restart Defect

#### Program Under Verification

```iecst
PROGRAM DryRunGuard
VAR_INPUT
    Start    : BOOL;
    LowLevel : BOOL;
END_VAR
VAR_OUTPUT
    Pump : BOOL;
END_VAR
VAR
    tDelay : TON;
END_VAR

tDelay(IN := LowLevel, PT := T#2S);
Pump := (Pump OR Start) AND NOT tDelay.Q;
END_PROGRAM
```

**Requirement:** the pump shall not run once `LowLevel` has been continuously `TRUE` for 2 s (20 scans at 100 ms).

#### NuSMV Model

An independent **monitor** counter (`lowrun`) counts consecutive low-level scans. The requirement is checked against the monitor rather than against the timer inside the implementation.

```smv
MODULE main
VAR
  start  : boolean;
  low    : boolean;
  cnt    : 0..20;       -- TON abstraction: scans with IN continuously TRUE (saturates at 20)
  lowrun : 0..25;       -- specification monitor
  mem    : boolean;     -- Pump retained from the previous scan
DEFINE
  cnt_new := case
               !low    : 0;
               cnt < 20 : cnt + 1;
               TRUE    : 20;
             esac;
  dly_q      := (cnt_new = 20);
  pump       := (start | mem) & !dly_q;
  lowrun_new := case
                  !low      : 0;
                  lowrun < 25 : lowrun + 1;
                  TRUE      : 25;
                esac;
ASSIGN
  init(cnt)    := 0;
  init(lowrun) := 0;
  init(mem)    := FALSE;
  next(cnt)    := cnt_new;
  next(lowrun) := lowrun_new;
  next(mem)    := pump;

INVARSPEC lowrun_new >= 20 -> !pump;
```

NuSMV may emit range warnings for the saturating expressions depending on the version. Widen the declared ranges if that happens.

The property holds for this model, because the timer input is `LowLevel` alone, so the count stays saturated while the level stays low.

#### Defective Variant

A common modification gates the timer with the pump state so that the timer "only runs while pumping":

```iecst
tDelay(IN := LowLevel AND Pump, PT := T#2S);   // defect
```

In the model, replace the counter condition with `!(low & mem)`:

```smv
  cnt_new := case
               !(low & mem) : 0;
               cnt < 20     : cnt + 1;
               TRUE         : 20;
             esac;
```

The checker now reports a violation. The counterexample is roughly 22 scans long: with `LowLevel` held `TRUE` and `Start` held `TRUE`, the pump runs for about 20 scans, the timer expires and stops it, the timer resets because `Pump` is `FALSE`, and `Start` restarts the pump immediately while the level is still low.

**Key Points**

- The defect is invisible in most functional tests because it requires a long, specific input pattern (low level plus a held start command).
- A depth-$k$ BMC run finds this violation at $k \approx 22$. A plain depth-5 check would pass, so choose bounds from the timing of the process, not arbitrarily.
- The independent monitor makes the requirement independent of the implementation structure.

---

### Using an SMT Solver Directly (Python and Z3)

For small programs, an SMT solver can check inductive invariants without a dedicated model checker. The following script encodes the 16-bit `INT` counter of a bounded-counter program and checks an invariant by 1-induction.

```iecst
IF Cnt >= 10 THEN
    Cnt := 0;
ELSE
    Cnt := Cnt + 1;
END_IF;
```

```python
from z3 import BitVecs, BitVecVal, If, And, Not, Solver, unsat

# INT is a 16-bit signed integer; bit-vectors model wraparound exactly
Cnt, CntN = BitVecs("Cnt CntN", 16)

init  = (Cnt == 0)
trans = (CntN == If(Cnt >= 10, BitVecVal(0, 16), Cnt + 1))   # signed comparison

def prop(v):
    return And(v >= 0, v <= 10)

def check(*constraints):
    s = Solver()
    s.add(*constraints)
    return s.check(), s

# Base case: every initial state satisfies the property
r, _ = check(init, Not(prop(Cnt)))
print("Base case:", "holds" if r == unsat else "FAILS")

# Inductive step: property preserved by one scan
r, s = check(prop(Cnt), trans, Not(prop(CntN)))
print("Inductive step:", "holds" if r == unsat else f"FAILS {s.model()}")
```

**Output**

```text
Base case: holds
Inductive step: holds
```

Changing the condition to `Cnt > 10` (an off-by-one defect) makes the step case fail with a model equivalent to `Cnt = 10, CntN = 11` (variable order in the printed model may differ).

**Key Points**

- Because the property is inductive, it holds for **all** reachable states, independent of how many scans the controller runs. A BMC run to depth 20 could not give that guarantee by itself.
- A failed inductive step does not by itself prove a real defect. The pre-state may be unreachable, in which case the property needs strengthening (for example, adding $Cnt \ge 0$ and $Cnt \le 10$ as a combined invariant).
- Bit-vector encoding reproduces integer wraparound. Mathematical (unbounded) integers would hide overflow defects.

---

### Analyzing Results

| Result | Meaning | Action |
| --- | --- | --- |
| Property holds | True for the model under the stated assumptions | Archive property, assumptions, tool and version, and a hash of the model source |
| Counterexample, reproduced in simulation | Real defect or requirement error | Fix the program or correct the requirement, then re-verify |
| Counterexample, not reproducible | Spurious: missing environment constraint, abstraction too coarse, or incorrect initial state | Refine the model; justify any added assumption |
| Timeout / out of memory | State-space explosion | Slice, abstract data, bound domains, decompose, or switch to BMC / k-induction |
| Vacuous pass | Property holds because its antecedent can never occur | Add a reachability check ($EF$ of the trigger) to ensure the property is exercised |
| Unexpected pass of a deliberately wrong property | Model or property is mis-specified | Include "must-fail" sanity properties in the suite |

**Vacuity check example:** for a response property $G\,(S \rightarrow F\,P)$, also verify $EF\,S$. If the trigger $S$ is unreachable, the response property is trivially true and proves nothing.

---

### Compositional Verification with Contracts

For large programs, verify each function block against an assume-guarantee contract and combine the results:

$$\langle A \rangle \; C \; \langle G \rangle$$

This reads: if the inputs of component $C$ satisfy assumption $A$, then $C$ satisfies guarantee $G$. If the guarantee of one component implies the assumption of the component it feeds, the chain of contracts gives a system-level property without verifying the monolithic program.

**Example: Contract for a Valve Control Block**

| Part | Content |
| --- | --- |
| Assume | `OpenCmd` and `CloseCmd` are never both `TRUE` for more than one scan; `PosOpen` and `PosClosed` are never both `TRUE` |
| Guarantee | `OpenOut` and `CloseOut` are never both `TRUE`; `OpenOut` is `FALSE` whenever `Interlock` is `TRUE` |

Library blocks verified once against such a contract can be reused across projects. Each project then only needs to show that its use of the block satisfies the contract's assumptions.

---

### Tools and Ecosystem

| Tool / Approach | Category | Typical Role | Notes |
| --- | --- | --- | --- |
| NuSMV / nuXmv | Symbolic model checkers | LTL and CTL checking; nuXmv adds SMT-based and IC3-style engines | SMV input language; nuXmv's license terms differ from NuSMV's [Unverified: check current license] |
| SPIN | Explicit-state model checker | LTL checking of concurrent models in Promela, partial-order reduction | Suited to multi-task interleaving models |
| UPPAAL | Timed-automata model checker | Real-time properties with continuous clocks | Used when scan-count abstraction is too coarse |
| PLCverif (CERN) | PLC-specific verification platform | Translates PLC code to verification back ends; pattern-based requirements | [Unverified: supported languages, back ends, and release status vary by version] |
| Arcade.PLC | Academic PLC verification framework | Verification of IEC 61131-3 programs | [Unverified: maintenance status and language coverage] |
| CBMC / ESBMC | Bounded model checkers for C | Check C code produced from PLC logic for runtime errors and assertions | Requires a faithful PLC-to-C translation |
| Z3 / CVC5 | SMT solvers | Custom BMC, k-induction, and invariant checks | Used as the engine in many tools |
| Kind 2 / Lustre, SCADE | Synchronous dataflow verification | Models with cyclic dataflow semantics close to FBD | Requires modeling or translating the PLC logic |
| Simulink Design Verifier | Model-based verification | Properties of Simulink models used for PLC code generation | Verifies the model, not the generated PLC code, unless the generation step is also assured |
| TLA+ (TLC, Apalache) | System-level specification | Specifying distributed or multi-controller protocols | Not tied to PLC languages |
| Frama-C / WP, Why3, Coq, Isabelle | Deductive verification | Proofs about C code or abstract models of library blocks | High effort and expertise required |
| Static analysis in PLC IDEs | Pattern and rule checkers | Coding rule violations, unused or uninitialized variables | Not a substitute for temporal property checking |

**Key Points**

- Translation from PLC code to the model is a **trusted step**. Prefer automated, tested translators over hand translation, and review hand-built models against the code on each change.
- The compiler, runtime, and hardware are outside the verified model unless separately assured.

---

### Integrating Verification into Engineering Practice

#### Continuous Checking

Treat models and properties as versioned artifacts next to the PLC source. A simple script can fail a build when any property is violated:

```bash
#!/usr/bin/env bash
set -uo pipefail
status=0
for model in models/*.smv; do
  echo "Checking ${model}"
  out=$(NuSMV ''${model}" 2>&1)
  rc=$?
  echo "${out}"
  if [ ${rc} -ne 0 ] || echo ''${out}" | grep -q "is false"; then
    echo "FAILED: ${model}" >&2
    status=1
  fi
done
exit ${status}
```

The text matched by `grep` and the exit codes depend on the tool and version. Verify them against your installation.

#### Typical Activities by Lifecycle Phase

| Phase | Formal Activity |
| --- | --- |
| Requirements | Write requirements in a form that can be turned into temporal formulas (pattern-based wording) |
| Design | Check state machines and sequences before implementation |
| Implementation | Verify safety interlocks and library blocks; run runtime-error analysis |
| Modification | Re-run the full property suite; add properties for the changed behavior |
| Commissioning | Use counterexamples as test cases on the real or simulated controller |
| Maintenance | Archive the verification evidence with the software release |

#### Role in Functional Safety

Functional safety standards such as IEC 61508 and its sector derivatives list formal methods among the techniques recommended for software at higher integrity levels. The exact recommendation strength per Safety Integrity Level is defined in the standard's tables, so consult the current edition [Unverified]. A model checker run does not by itself constitute compliance. The tool's own qualification and the scope of the verification need to be justified within the project's safety case.

---

### Limitations

| Limitation | Consequence | Mitigation |
| --- | --- | --- |
| State explosion | Large programs cannot be checked monolithically | Abstraction, slicing, decomposition |
| Model fidelity | The proof applies to the model, not the deployed binary | Validated translators, simulation replay, conformance tests |
| Environment assumptions | Wrong or missing assumptions give false confidence or spurious failures | Review assumptions, test them against plant behavior, use closed-loop models where justified |
| Requirement correctness | Proving a wrong requirement is of no value | Review properties with process and safety engineers; include sanity and vacuity checks |
| Timing | Scan-time jitter, task preemption, and communication delays complicate real-time claims | Interval bounds, timed automata, measured worst-case scan time |
| Floating point | Expensive to verify, rounding is platform-dependent | Interval abstraction, restrict analog logic to simple comparisons |
| Hardware and wiring faults | Out of scope unless modeled | Model failure modes explicitly; use independent safety devices |
| Vendor semantics | Differences in initialization, evaluation order, and data types | Test the model's assumptions against the target runtime |

---

### Best Practices

1. **Write the property before the proof effort.** A short list of precise safety invariants (interlocks, mutual exclusions, restart behavior) gives most of the value.
2. **Keep verified logic small and structured.** Restrict verified code to a subset without pointers, unbounded loops, or hidden state, and keep interlock logic separate from process sequencing.
3. **Model initialization explicitly.** Cover cold start, warm start, and restart after a power loss, including retentive variables.
4. **Preserve execution order.** Translate statements in scan order and keep the before/after values of variables distinct.
5. **State and justify every environment assumption.** Store assumptions beside the properties.
6. **Check for vacuity and include "must-fail" properties.** This confirms the model can actually exhibit the behaviors the properties talk about.
7. **Use independent monitors for timing and counting requirements,** rather than reusing the implementation's own timer.
8. **Replay counterexamples** on a simulator or test bench to confirm and to build regression tests.
9. **Combine techniques.** Use model checking for control logic, abstract interpretation for runtime errors, SMT for arithmetic, and testing for integration and hardware behavior.
10. **Version and re-run.** Archive tool versions, models, and results, and re-check on every change.
11. **Reduce before you scale.** Slice and bound the model first, and reach for heavier algorithms only when the reduced model remains too large.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Checker runs out of memory | Too many variables or wide integers | Slice the model, narrow data ranges, use BMC or IC3-based engines |
| Property passes trivially | Antecedent unreachable (vacuity), or the model over-constrains inputs | Add reachability checks and review environment constraints |
| Counterexample looks physically impossible | Free inputs allow impossible combinations | Add justified input constraints or a plant model |
| Counterexample not reproducible in the simulator | Model differs from the real execution order or initialization | Compare assignment order, initial values, and timer semantics |
| Proof holds in the model but a defect appears on the controller | Unmodeled behavior: multitasking, immediate I/O, scan-time variation, or vendor semantics | Extend the model; add task interleaving or timing bounds |
| k-induction step case fails but BMC finds nothing | Property is true but not inductive | Increase $k$ or add strengthening invariants |
| Timer property fails by one scan | Off-by-one in the timer abstraction | Calibrate the abstraction against the target runtime |
| Liveness property fails with a loop | Starvation or missing fairness assumption | Decide whether the behavior is acceptable; add an explicit fairness assumption or change the logic |
| Solver gives "unknown" or times out | Nonlinear arithmetic or floating point | Abstract arithmetic to comparisons or intervals |
| Results differ between tool versions | Semantics or default options changed | Pin the tool version and record it with the evidence |

---

### Practice Exercises

1. Model the motor example with a second output, `Brake`, which must be energized only when `Run` is `FALSE` and the motor is still moving. Write three properties (one invariant, one LTL, one CTL) and verify them.
2. Introduce a retentive `Run` variable and model both a cold start and a warm restart. Write and check the property "no output energizes in the first scan after power restoration unless a new start command is present." Find the defect if `Run` is declared `RETAIN`.
3. Extend the two-pump arbitration to three pumps with a rotating priority bit. Prove mutual exclusion and prove the response property under the assumption that every request is released infinitely often.
4. Build a scan-counter abstraction of a `TON` for $PT = 5\,\text{s}$ with a scan time between 8 ms and 12 ms. Compute the interval of scan counts and decide which bound is sound for a claim that an output "has not yet" switched.
5. Using Z3 (or another SMT solver), check by induction that a saturating counter implemented with a 16-bit `INT` never leaves the range 0 to 100. Introduce an off-by-one defect and read the failing model.
6. Write five requirements for a conveyor sequence in plain language, convert each to a specification pattern, formalize it in LTL or CTL, and add a vacuity check for every response property.
7. Create a CI script that runs the model checker on all models in a directory and fails the build when a property is violated or the tool exits abnormally.

**Conclusion**

Formal verification and model checking give PLC engineers an exhaustive way to check interlocks, sequences, restart behavior, and timing bounds that conventional testing can easily miss. The method works by modeling the scan cycle as a transition system, stating requirements in invariants and temporal logic, and letting a checker or solver search all input sequences allowed by the environment model. Its reliability depends on faithful translation of PLC semantics (execution order, initialization, timers), carefully justified environment assumptions, and well-formed properties checked for vacuity. Counterexamples are valuable in both directions: they expose program defects and they expose flawed requirements. Because of state explosion, practical use relies on small structured logic, abstraction, bounded data, and assume-guarantee decomposition, combined with testing and the project's wider safety lifecycle. Confirm tool behavior, syntax, and semantics against the documentation of the specific verification tools and PLC platform in use.

**Related Topics**

- Temporal logic specification patterns and requirements formalization
- PLC static analysis and abstract interpretation for runtime-error freedom
- SAT/SMT-based bounded model checking, k-induction, and IC3/PDR
- Timed automata and real-time verification with UPPAAL
- Assume-guarantee contracts and library block verification
- IEC 61508 and IEC 61511 software safety lifecycle and verification evidence
- Virtual commissioning and plant models for closed-loop verification
- Test generation from counterexamples and model-based testing
- Safety PLC programming and certified function blocks
- Continuous integration for PLC projects (version control, automated verification, regression suites)
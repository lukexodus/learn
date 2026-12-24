## Formal Specification Languages


### Overview and Motivation

A **formal specification language** is a language with a precise syntax and a mathematically defined semantics, used to state *what* a system must do, or *how* it is abstractly structured, without ambiguity. In Robotics & Automation, formal specifications describe the intended behavior of controllers, supervisors, mission planners, safety interlocks, and communication between components. They are the input for:

- **Model checking**, which exhaustively explores a finite or abstracted state space against a property.
- **Theorem proving**, which gives deductive proofs of properties, including for infinite-state and hybrid systems.
- **Runtime verification**, which synthesizes monitors that check executions against a specification online.
- **Reactive synthesis**, which constructs a controller that is correct by construction from a temporal specification.
- **Test generation and simulation oracles**, where the specification decides pass or fail.

Natural-language requirements such as "the robot shall stop quickly when a person enters the cell" are ambiguous on *quickly*, *stop*, *enters the cell*, and on what happens if the condition recurs. Formalization forces those choices to be made explicit and checkable.

**Key Points**

- A specification describes the *problem* (required properties), while a model or implementation describes a *solution*. Verification checks the relation between the two.
- A language is defined by three parts: syntax (well-formed expressions), semantics (what they mean, for example sets of traces or transition systems), and a proof or analysis theory (how properties are checked).
- No single language fits all aspects. Real projects combine languages, for example temporal logic for requirements, timed automata for timing, and a model-based language for architecture.

### Foundational Concepts (Refresher)

**Transition system.** A labeled transition system is a tuple $TS = (S, S_0, Act, \rightarrow, AP, L)$, where $S$ is the set of states, $S_0 \subseteq S$ the initial states, $Act$ the actions, $\rightarrow \subseteq S \times Act \times S$ the transition relation, $AP$ the atomic propositions, and $L: S \to 2^{AP}$ the labeling function. A **Kripke structure** is the same idea with unlabeled transitions. An execution yields a **trace**, an (infinite) sequence of label sets $L(s_0)L(s_1)L(s_2)\ldots$.

**Safety and liveness.**

- A **safety property** says "something bad never happens". Any violation is witnessed by a finite prefix, for example "two AGVs are never in the same zone".
- A **liveness property** says "something good eventually happens". Violation requires an infinite behavior, for example "every pick request is eventually served".
- Every linear-time property is an intersection of a safety and a liveness property (Alpern–Schneider decomposition).
- **Fairness** assumptions, such as weak and strong fairness, rule out unrealistic schedulings that would falsify liveness.

**Linear time vs. branching time.** Linear-time logics such as LTL reason about individual execution paths. Branching-time logics such as CTL quantify over paths from a state. Neither subsumes the other: $\mathbf{AG}\,\mathbf{EF}\,home$ ("from any reachable state, a home state remains reachable") is a CTL property with no LTL equivalent, while some LTL fairness properties have no CTL equivalent.

### Taxonomy of Formal Specification Languages

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-label="Taxonomy of formal specification languages (svg_diagram)">
<title>Taxonomy of Formal Specification Languages (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Taxonomy of Formal Specification Languages (svg_diagram)</text>
<rect x="340" y="50" width="220" height="44" rx="8" fill="#1f3a5f" stroke="#0d1f36" />
<text x="450" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Formal Specification Languages</text>
<g stroke="#555555" stroke-width="1.5" fill="none">
<path d="M450 94 V120" />
<path d="M90 120 H810" />
<path d="M90 120 V150" />
<path d="M270 120 V150" />
<path d="M450 120 V150" />
<path d="M630 120 V150" />
<path d="M810 120 V150" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<rect x="10" y="150" width="160" height="52" rx="6" fill="#dbe9f9" stroke="#3a6ea5" />
<text x="90" y="172" text-anchor="middle" font-weight="bold">Temporal Logics</text>
<text x="90" y="190" text-anchor="middle">LTL, CTL, MTL, STL</text>



```
<rect x="190" y="150" width="160" height="52" rx="6" fill="#e3f4e1" stroke="#4c9a45" />
<text x="270" y="172" text-anchor="middle" font-weight="bold">Automata / Nets</text>
<text x="270" y="190" text-anchor="middle">TA, Hybrid, Petri, SCT</text>

<rect x="370" y="150" width="160" height="52" rx="6" fill="#fdf0d5" stroke="#c48a1a" />
<text x="450" y="172" text-anchor="middle" font-weight="bold">Model-Based</text>
<text x="450" y="190" text-anchor="middle">Z, B, Event-B, TLA+, Alloy</text>

<rect x="550" y="150" width="160" height="52" rx="6" fill="#f6e0f0" stroke="#a04c8f" />
<text x="630" y="172" text-anchor="middle" font-weight="bold">Process Algebras</text>
<text x="630" y="190" text-anchor="middle">CSP, CCS, mCRL2</text>

<rect x="730" y="150" width="160" height="52" rx="6" fill="#fde2e0" stroke="#c0504d" />
<text x="810" y="172" text-anchor="middle" font-weight="bold">Synchronous</text>
<text x="810" y="190" text-anchor="middle">Lustre, SCADE, Esterel</text>
```

</g>
<g stroke="#555555" stroke-width="1.5" fill="none">
<path d="M450 260 V290" />
<path d="M150 290 H750" />
<path d="M150 290 V320" />
<path d="M450 290 V320" />
<path d="M750 290 V320" />
</g>
<rect x="290" y="226" width="320" height="34" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="450" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Cross-cutting and domain-specific layers</text>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<rect x="30" y="320" width="240" height="70" rx="6" fill="#f2f2f2" stroke="#777777" />
<text x="150" y="342" text-anchor="middle" font-weight="bold">Requirements Capture</text>
<text x="150" y="360" text-anchor="middle">FRET (FRETish), patterns,</text>
<text x="150" y="376" text-anchor="middle">structured natural language</text>



```
<rect x="330" y="320" width="240" height="70" rx="6" fill="#f2f2f2" stroke="#777777" />
<text x="450" y="342" text-anchor="middle" font-weight="bold">Robotics / Automation DSLs</text>
<text x="450" y="360" text-anchor="middle">RoboChart, BIP, GenoM,</text>
<text x="450" y="376" text-anchor="middle">Spectra, CIF, PLC models</text>

<rect x="630" y="320" width="240" height="70" rx="6" fill="#f2f2f2" stroke="#777777" />
<text x="750" y="342" text-anchor="middle" font-weight="bold">Hybrid / Cyber-Physical</text>
<text x="750" y="360" text-anchor="middle">Differential dynamic logic,</text>
<text x="750" y="376" text-anchor="middle">hybrid automata, STL</text>
```

</g>
<text x="450" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Top row: paradigm families. Bottom row: layers that combine or specialize them.</text>
</svg>

### Temporal Logic Specification

Temporal logics specify how propositions about the system evolve over time. They are the dominant notation for *requirements* in robotics, because mission and safety rules are naturally "always", "eventually", and "until" statements.

#### Linear Temporal Logic (LTL)

**Syntax:**

$$\varphi ::= \top \mid p \mid \neg\varphi \mid \varphi \wedge \varphi \mid \mathbf{X}\,\varphi \mid \varphi\ \mathbf{U}\ \varphi$$

**Semantics** over an infinite word $\sigma = \sigma_0\sigma_1\sigma_2\ldots$ with $\sigma_i \subseteq AP$:

- $\sigma, i \models p$ iff $p \in \sigma_i$
- $\sigma, i \models \mathbf{X}\,\varphi$ iff $\sigma, i+1 \models \varphi$
- $\sigma, i \models \varphi\ \mathbf{U}\ \psi$ iff $\exists k \ge i$ such that $\sigma, k \models \psi$ and $\forall j$ with $i \le j < k$, $\sigma, j \models \varphi$

**Derived operators:** $\mathbf{F}\varphi \equiv \top\ \mathbf{U}\ \varphi$ (eventually), $\mathbf{G}\varphi \equiv \neg\mathbf{F}\neg\varphi$ (always), and $\varphi\ \mathbf{W}\ \psi \equiv (\varphi\ \mathbf{U}\ \psi) \vee \mathbf{G}\varphi$ (weak until).

| Intent | LTL |
| --- | --- |
| Safety: never collide | $\mathbf{G}\,\neg collision$ |
| Liveness: each request served | $\mathbf{G}\,(request \rightarrow \mathbf{F}\,served)$ |
| Persistence: eventually stable | $\mathbf{F}\,\mathbf{G}\,stable$ |
| Recurrence: patrol forever | $\mathbf{G}\,\mathbf{F}\,atA \wedge \mathbf{G}\,\mathbf{F}\,atB$ |
| Precedence: no grasp before detect | $\neg grasp\ \mathbf{W}\ detected$ |

#### Computation Tree Logic (CTL)

CTL pairs a path quantifier ($\mathbf{A}$ all paths, $\mathbf{E}$ some path) with a temporal operator ($\mathbf{X}, \mathbf{F}, \mathbf{G}, \mathbf{U}$). Examples:

- $\mathbf{AG}\,\neg unsafe$ (invariant)
- $\mathbf{AG}\,(req \rightarrow \mathbf{AF}\,ack)$ (inevitable response)
- $\mathbf{AG}\,\mathbf{EF}\,home$ (recoverability: the robot can always return home)

CTL model checking is linear in the model size and formula size, while LTL model checking is PSPACE-complete in the formula size (and linear in the model).

#### Metric and Signal Temporal Logics (MTL, STL)

Real-time and cyber-physical requirements need explicit time bounds. **Metric Temporal Logic** adds intervals to operators, for example $\mathbf{F}_{[0,100]}$. **Signal Temporal Logic** further interprets formulas over continuous-time, real-valued signals $x: \mathbb{R}_{\ge 0} \to \mathbb{R}^n$:

$$\varphi ::= \mu \mid \neg\varphi \mid \varphi \wedge \varphi \mid \varphi\ \mathbf{U}_{[a,b]}\ \varphi, \qquad \mu:\ f(x) \ge 0$$

STL admits a **quantitative robustness semantics** that measures how strongly a signal satisfies or violates a formula:

$$\rho(f(x) \ge 0, x, t) = f(x(t)) \qquad \rho(\neg\varphi, x, t) = -\rho(\varphi, x, t)$$



$$\rho(\varphi \wedge \psi, x, t) = \min\big(\rho(\varphi,x,t),\ \rho(\psi,x,t)\big)$$



$$\rho(\mathbf{G}_{[a,b]}\varphi, x, t) = \inf_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t') \qquad \rho(\mathbf{F}_{[a,b]}\varphi, x, t) = \sup_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t')$$

A positive $\rho$ implies satisfaction and a negative $\rho$ implies violation. Robustness enables falsification (minimizing $\rho$ by search), controller parameter tuning, and monitoring with graded alarms.

**Example**

A collaborative manipulator with separation distance $d(t)$ in meters and end-effector speed $v(t)$ in m/s:

$$\varphi_{sep} = \mathbf{G}_{[0,T]}\Big( d(t) < 0.5 \ \rightarrow\ v(t) \le 0.25 \Big)$$



$$\varphi_{stop} = \mathbf{G}_{[0,T]}\Big( d(t) < 0.2 \ \rightarrow\ \mathbf{F}_{[0,0.3]}\ \big(v(t) \le 0.01\big) \Big)$$

The numeric thresholds are illustrative. Real values derive from a risk assessment under the applicable safety standard (for example ISO 10218 and ISO/TS 15066).

### Automata-Based and Net-Based Specification

#### Finite Automata and Discrete Event Systems

A **deterministic finite automaton** $G = (Q, \Sigma, \delta, q_0, Q_m)$ generates the language $L(G)$ and marks the language $L_m(G)$. In **Supervisory Control Theory (SCT)**, a *plant* $G$ models the uncontrolled behavior, the event set is split into controllable events $\Sigma_c$ and uncontrollable events $\Sigma_{uc}$, and a *specification* is a language $K \subseteq L(G)$. A supervisor enforcing $K$ exists iff $K$ is **controllable** (plus a nonblocking condition for marked languages):

$$\overline{K}\,\Sigma_{uc} \cap L(G) \subseteq \overline{K}$$

If $K$ is not controllable, the **supremal controllable sublanguage** $\sup C(K)$ is computed. This makes SCT a *specification-to-synthesis* paradigm for manufacturing cells, conveyors, and interlocks. Typical tools are Supremica and the CIF toolset of Eclipse ESCET.

#### Timed Automata

A timed automaton is a tuple $\mathcal{A} = (L, l_0, C, \Sigma, E, Inv)$ with locations $L$, a finite set of real-valued clocks $C$, edges $E \subseteq L \times \mathcal{G}(C) \times \Sigma \times 2^C \times L$ (guard, action, clock resets), and location invariants $Inv$. Guards are conjunctions of constraints $x \bowtie c$ with $\bowtie \in \{<, \le, =, \ge, >\}$ and $c \in \mathbb{N}$. The infinite timed state space is abstracted into finitely many **regions** (and, in practice, **zones** stored as difference bound matrices), which makes reachability decidable. Properties are expressed in a TCTL subset, as in UPPAAL.

#### Hybrid Automata

A hybrid automaton $H = (Q, X, Init, Flow, Inv, E, Guard, Reset)$ couples discrete modes $Q$ with continuous variables $X \subseteq \mathbb{R}^n$ evolving per mode under a flow $\dot{x} = f_q(x)$. Reachability is undecidable in general, so verification relies on restricted subclasses (for example rectangular or linear hybrid automata), reachable-set over-approximation (flowpipes), or deductive proof.

#### Petri Nets

A Petri net $N = (P, T, F, W, M_0)$ has places $P$, transitions $T$, flow relation $F$, weights $W$, and initial marking $M_0$. A transition $t$ is enabled at marking $M$ iff $M(p) \ge W(p,t)$ for all input places $p$, and firing yields $M'(p) = M(p) - W(p,t) + W(t,p)$. Petri nets specify resource sharing, concurrency, and synchronization in flexible manufacturing systems. Analyzable properties include boundedness, liveness, deadlock-freedom, and reversibility.

#### Statecharts and Hierarchical State Machines

**Statecharts** add hierarchy (nested states), orthogonal regions (concurrency), history, and broadcast communication to state machines. UML state machines, SCXML, and many PLC/robot frameworks use variants of them. [Unverified] Behavior trees, widely used in ROS 2 navigation stacks, have several published formalizations but no single standardized formal semantics, so check which semantics a given verification tool assumes.

### Model-Based (State-Oriented) Specification Languages

These languages model the system as abstract state plus operations, and state invariants and pre/postconditions over them.

| Language | Foundation | Key Idea | Tooling (examples) |
| --- | --- | --- | --- |
| **Z** | Typed set theory, first-order logic | *Schemas* combine state and operations; schema calculus composes them | Z/EVES, CZT |
| **B / Event-B** | Set theory, refinement calculus | Stepwise *refinement* with proof obligations; Event-B models systems as guarded events | Atelier B, Rodin, ProB |
| **VDM** | Logic of partial functions | Explicit/implicit operation specs, executable subsets | Overture |
| **TLA+** | Temporal logic of actions over untyped set theory | A system is $Init \wedge \Box[Next]_{vars} \wedge Fairness$ | TLC, Apalache, TLAPS |
| **Alloy** | Relational logic (Alloy 6 adds temporal operators) | Lightweight, bounded analysis via SAT solving | Alloy Analyzer |

The B method was used industrially for the safety-critical software of the driverless Paris Métro Line 14, which shows its applicability to automated transport systems.

#### TLA+ in Depth

A TLA+ specification describes all permitted behaviors as a temporal formula:

$$Spec \ \triangleq\ Init \ \wedge\ \Box[Next]_{vars} \ \wedge\ \mathrm{WF}_{vars}(A)$$

$\Box[Next]_{vars}$ means every step is either a $Next$ step or leaves $vars$ unchanged (stuttering). This enables refinement, where an implementation spec implies an abstract spec. $\mathrm{WF}_{vars}(A)$ is weak fairness: if action $A$ stays enabled forever, it eventually occurs.

#### Event-B Essentials

- A **context** holds static sets, constants, and axioms.
- A **machine** holds variables, invariants, and events, each event being `when guards then actions`.
- **Proof obligations** include invariant preservation (INV), guard strengthening, and simulation in refinement steps.
- **Refinement** adds detail (new variables, split events) while preserving the abstract behavior.

### Process Algebras

Process algebras specify systems as communicating concurrent processes with compositional operators.

- **CSP** (Communicating Sequential Processes) offers prefix ($a \to P$), external choice ($P \square Q$), internal choice ($P \sqcap Q$), parallel composition ($P \parallel_A Q$, synchronizing on $A$), and hiding ($P \setminus A$). Its semantic models (traces $\mathcal{T}$, failures $\mathcal{F}$, failures-divergences $\mathcal{FD}$) support *refinement checking* $Spec \sqsubseteq_{\mathcal{M}} Impl$.
- **CCS** and the $\pi$-calculus model communication via complementary actions and bisimulation equivalence.
- **mCRL2** adds data types and supports modal $\mu$-calculus property checking, with applications in industrial control software.

Refinement checking is especially natural for component-based robotics, where an implementation must *behave no worse* than its abstract specification.

### Synchronous Languages

Synchronous languages assume a *perfect synchrony hypothesis*: computation in each logical instant is instantaneous and deterministic. This matches cyclic PLC and embedded control execution.

- **Lustre / SCADE** is a declarative dataflow language where each variable is a stream, for example `x = 0 -> pre x + 1`. Safety properties are written as synchronous observers (Boolean streams that must always be true) and checked by tools like Kind 2 and SCADE Design Verifier.
- **Esterel** is an imperative reactive language with preemption constructs.
- **Signal** is a polychronous dataflow language.
- **Lingua Franca** is a reactor-based coordination language that targets deterministic concurrency across distributed components.

### Domain-Specific and Robotics-Oriented Languages

| Language / Tool | Purpose | Notes |
| --- | --- | --- |
| **FRET** (NASA) | Structured natural-language requirements (FRETish) translated into temporal logic | Supports realizability checking and export to verification tools |
| **RoboChart / RoboStar** | State-machine-based robotic controller modeling with CSP semantics | Verified with FDR refinement checking |
| **BIP** | Component framework with behavior, interaction, priority | Correctness by construction for architectures |
| **GenoM3** | Generates functional-layer components for robotic middleware | Formal models can be generated for model checkers |
| **Spectra / Slugs / Strix** | GR(1) and LTL reactive synthesis | Generate controllers from assume-guarantee specs |
| **TuLiP** | Synthesis for cyber-physical systems from temporal logic | Combines discrete synthesis with continuous control |
| **KeYmaera X** | Theorem prover for hybrid systems (differential dynamic logic) | Proves safety of hybrid programs |
| **PLCverif** | Verification of PLC programs | Translates PLC code into verifiable models |
| **UPPAAL** | Timed-automata modeling and TCTL checking | Widely used for timing analysis |
| **SysML v2 / KerML** | Systems modeling language with a formal semantic foundation | Tooling and verification flows are still maturing [Inference] |

Tool capabilities and supported language subsets vary by version, so verify against current documentation.

#### Reactive Synthesis with GR(1)

Generalized Reactivity(1) specifications split the world into environment assumptions and system guarantees:

$$\Big(\theta_e \wedge \mathbf{G}\rho_e \wedge \bigwedge_{i} \mathbf{G}\mathbf{F} J^e_i\Big) \ \rightarrow\ \Big(\theta_s \wedge \mathbf{G}\rho_s \wedge \bigwedge_{j} \mathbf{G}\mathbf{F} J^s_j\Big)$$

Here $\theta$ are initial conditions, $\rho$ are transition constraints, and $J$ are justice (recurrence) goals. GR(1) synthesis runs in polynomial time in the state space, whereas full LTL synthesis is 2EXPTIME-complete. This makes GR(1) practical for robot mission and reactive task planning, where the environment (human, obstacles) is unpredictable.

#### Differential Dynamic Logic

$d\mathcal{L}$ specifies properties of hybrid programs with the modal operator $[\alpha]\phi$ ("after every run of program $\alpha$, $\phi$ holds"). A simplified braking-safety statement for a robot or vehicle with position $x$, speed $v$, stopping limit $S$, and deceleration $b$:

$$v \ge 0 \ \wedge\ v^2 \le 2b(S - x) \ \wedge\ b > 0 \ \rightarrow\ \big[\{x' = v,\ v' = -b \ \&\ v \ge 0\}\big]\ x \le S$$

The quantity $v^2 + 2bx$ is constant along the flow, which gives the differential invariant used in the proof. This example is deliberately simplified. Realistic models include a discrete controller loop, sensing delay, and actuation uncertainty.

### Specification Patterns

**Specification patterns** are reusable templates that map common intent to formulas, which reduces errors from writing temporal logic by hand.

| Pattern | Global-scope LTL | Meaning |
| --- | --- | --- |
| Absence | $\mathbf{G}\,\neg p$ | $p$ never occurs |
| Universality | $\mathbf{G}\,p$ | $p$ always holds |
| Existence | $\mathbf{F}\,p$ | $p$ occurs at least once |
| Response | $\mathbf{G}\,(p \rightarrow \mathbf{F}\,q)$ | every $p$ is followed by $q$ |
| Precedence | $\neg q\ \mathbf{W}\ p$ | $q$ cannot occur before $p$ |
| Bounded response | $\mathbf{G}\,(p \rightarrow \mathbf{F}_{[0,d]}\,q)$ | $q$ within $d$ time units of $p$ |

Each pattern has **scope variants**: globally, before $r$, after $q$, between $q$ and $r$, and after $q$ until $r$. Robotic mission pattern catalogues extend these with robot-specific templates such as *Visit*, *Sequenced Visit*, *Patrolling*, *Avoidance*, and *Delayed Reaction*. [Inference] A small set of patterns covers most mission requirements in practice, but any given project should validate coverage against its own requirements.

### Worked Examples

#### Example 1: LTL Mission for a Mobile Robot

Atomic propositions: `at_A`, `at_B`, `at_C` (region occupancy), `obstacle` (occupied cell), `low_batt`, `at_charger`.

$$\varphi_{mission} = \underbrace{\mathbf{G}\mathbf{F}\,at\_A \wedge \mathbf{G}\mathbf{F}\,at\_B \wedge \mathbf{G}\mathbf{F}\,at\_C}_{\text{patrol}} \ \wedge\ \underbrace{\mathbf{G}\,\neg obstacle}_{\text{safety}} \ \wedge\ \underbrace{\mathbf{G}\,(low\_batt \rightarrow \mathbf{F}\,at\_charger)}_{\text{energy}}$$

**Key Points**

- The patrol goals are recurrence properties (liveness), so the robot must keep visiting all three regions forever.
- Safety and energy constraints interact. If charging is far away and `low_batt` can occur in every step, the specification may be unrealizable, which is why *realizability checking* before synthesis matters.
- A sanity check is to confirm the specification admits at least one trace, and that it is not satisfied trivially, for example because `low_batt` never becomes true in the model.

#### Example 2: TLA+ Specification of AGV Zone Reservation

```tla
---- MODULE AgvZones ----
EXTENDS Naturals

CONSTANTS AGVs, Zones
VARIABLES pos, lock
vars == \<\<pos, lock\>\>

TypeOK == /\ pos  \in [AGVs  -> Zones \cup {"none"}]
          /\ lock \in [Zones -> AGVs  \cup {"free"}]

Init == /\ pos  = [a \in AGVs  |-> "none"]
        /\ lock = [z \in Zones |-> "free"]

Enter(a, z) == /\ pos[a] = "none"
               /\ lock[z] = "free"
               /\ pos'  = [pos  EXCEPT ![a] = z]
               /\ lock' = [lock EXCEPT ![z] = a]

Leave(a) == /\ pos[a] # "none"
            /\ lock' = [lock EXCEPT ![pos[a]] = "free"]
            /\ pos'  = [pos  EXCEPT ![a] = "none"]

Next == \E a \in AGVs : Leave(a) \/ \E z \in Zones : Enter(a, z)

Spec == Init /\ [][Next]_vars /\ \A a \in AGVs : WF_vars(Leave(a))

\* Safety: no two distinct AGVs occupy the same zone
MutualExclusion == \A a, b \in AGVs :
    (a # b /\ pos[a] # "none") => pos[a] # pos[b]

\* Liveness: any AGV inside a zone eventually leaves it
EventuallyLeaves == \A a \in AGVs :
    (pos[a] # "none") ~> (pos[a] = "none")
====
```

**Output** (illustrative, not an actual tool run)

- With `AGVs = {a1, a2}` and `Zones = {z1, z2}`, TLC would check `TypeOK` and `MutualExclusion` as invariants and `EventuallyLeaves` as a temporal property over a small state space.
- If the guard `lock[z] = "free"` were removed from `Enter`, a counterexample trace of this form would be reported: `Init` → `Enter(a1, z1)` → `Enter(a2, z1)`, violating `MutualExclusion`.
- The inductive invariant underlying the proof is $pos[a] = z \Rightarrow lock[z] = a$, which the lock discipline maintains.

#### Example 3: Timed Automaton and TCTL Queries for a Conveyor Gate

Model (textual description):

- **Gate automaton** with locations `Open`, `Closing`, `Closed` and a clock $x$. The edge `Open → Closing` fires on `close!` and resets $x := 0$. The location `Closing` has invariant $x \le 2$ and its outgoing edge to `Closed` has guard $x \ge 1$.
- **Conveyor automaton** with locations `Moving` and `Stopped`. It moves only when the gate is `Closed` or an item is flagged safe.

Queries in UPPAAL syntax:



```
A[] not deadlock
A[] (Conveyor.Moving imply Gate.Closed)
E<> Gate.Closed
Gate.Closing --> Gate.Closed
```

These check deadlock freedom, a safety invariant, reachability (to rule out a vacuous model), and a leads-to property. The timing constraint (closing takes between 1 and 2 time units) is enforced by the guard and invariant, so the leads-to property holds with a bounded delay.

#### Example 4: Event-B Machine for a Robot Cell Interlock



```
machine RobotCell
variables door mode
invariants
  @inv1 door ∈ {OPEN, CLOSED}
  @inv2 mode ∈ {IDLE, RUNNING}
  @inv3 door = OPEN ⇒ mode ≠ RUNNING        // safety interlock
events
  event INITIALISATION
    then @a1 door := CLOSED  @a2 mode := IDLE
  end
  event start
    where @g1 door = CLOSED  @g2 mode = IDLE
    then  @a1 mode := RUNNING
  end
  event stop
    where @g1 mode = RUNNING
    then  @a1 mode := IDLE
  end
  event open_door
    where @g1 mode = IDLE
    then  @a1 door := OPEN
  end
  event close_door
    then  @a1 door := CLOSED
  end
end
```

This is schematic Rodin-style notation. Exact syntax depends on the tool. The proof obligations generated include showing that `start` preserves `inv3` (guarded by `door = CLOSED`) and that `open_door` preserves `inv3` (guarded by `mode = IDLE`). Removing either guard makes a proof obligation fail, which pinpoints the design flaw.

#### Example 5: CSP Handshake Between Controller and Robot



```
channel cmd, execute, ack

CTRL  = cmd -> ack -> CTRL
ROBOT = cmd -> execute -> ack -> ROBOT
SYSTEM = CTRL [| {| cmd, ack |} |] ROBOT

SPEC = cmd -> execute -> ack -> SPEC

assert SPEC [T= SYSTEM
assert SYSTEM :[deadlock free [F]]
```

The trace refinement check confirms every behavior of `SYSTEM` is permitted by `SPEC`, and the second assertion checks absence of deadlock in the failures model. Both assertions are expressed in FDR's machine-readable CSP (CSP<sub>M</sub>).

#### Example 6: Structured Requirement in FRETish



```
In AUTO mode when light_curtain_breached the robot shall
within 100 milliseconds satisfy speed = 0
```

The requirement decomposes into scope (`In AUTO mode`), condition (`when light_curtain_breached`), component (`the robot`), timing (`within 100 milliseconds`), and response (`satisfy speed = 0`). An approximate temporal-logic reading is:

$$\mathbf{G}\Big( (mode = AUTO \wedge breached) \rightarrow \mathbf{F}_{[0,100\,\mathrm{ms}]}\ (speed = 0) \Big)$$

This is a simplification. The exact formula generated by a tool depends on its treatment of the scope, of the point in time at which the condition becomes true, and of the discrete-time semantics.

### Specification and Verification Workflow

```mermaid
flowchart TD
    A["Informal requirements and hazard analysis"] --> B["Formalize: patterns, structured language, temporal logic"]
    B --> C{"Specification sanity checks"}
    C -->|"vacuous, inconsistent, or unrealizable"| B
    C -->|"consistent and realizable"| D["Build abstract model: automata, TLA+, Event-B, CSP"]
    D --> E{"Verification route"}
    E --> F["Model checking: exhaustive exploration"]
    E --> G["Theorem proving: invariants and refinement"]
    E --> H["Reactive synthesis: controller from spec"]
    F --> I{"Property holds?"}
    G --> I
    H --> J["Generated controller"]
    I -->|"No: counterexample"| K["Analyze trace: fix model or spec"]
    K --> D
    I -->|"Yes"| L["Refine toward implementation: code generation or PLC/ROS code"]
    J --> L
    L --> M["Runtime monitors and simulation oracles from the same spec"]
    M --> N["Field data and incidents feed back to requirements"]
    N --> A
```

**Key Points**

- Formalization is iterative. Counterexamples frequently reveal errors in the *specification* itself rather than in the model.
- The same formal artifact can drive verification, monitoring, and testing, which reduces the gap between documentation and implementation.
- Verification results are valid only for the *model and environment assumptions*. Sensor noise, actuator wear, and unmodeled physics remain outside the guarantee unless explicitly modeled.

### Quality Criteria for Specifications

A good formal specification should be:

- **Consistent**: no contradictory requirements. An unsatisfiable formula trivially "proves" everything.
- **Complete (enough)**: covers normal, degraded, and fault modes. Full completeness is rarely provable, so use coverage analysis against hazards.
- **Realizable**: for reactive systems, a controller must exist that satisfies the guarantees against all permitted environment behaviors.
- **Non-vacuous**: implications must not be satisfied merely because the antecedent never occurs. Vacuity checks and mutation of the specification help detect this.
- **Minimal and abstract**: constrain what is required without over-specifying the implementation.
- **Traceable**: each formal property links back to a source requirement or hazard.

**Common Pitfalls**

- Misusing $\mathbf{X}$ (next) in discrete-time models. The meaning of "next" depends on the sampling period.
- Confusing "always eventually" ($\mathbf{G}\mathbf{F}$) with "eventually always" ($\mathbf{F}\mathbf{G}$), which are very different guarantees.
- Omitting fairness assumptions, which produces spurious liveness counterexamples, or adding unjustified ones, which hides real starvation.
- State space explosion in model checking, typically mitigated by abstraction, symmetry reduction, compositional (assume-guarantee) reasoning, or symbolic and SAT-based techniques.
- The gap between the continuous physical world and discrete abstractions. Discretization can hide behavior between samples.

### Comparison of Language Families

| Family | Best For | Strengths | Limitations |
| --- | --- | --- | --- |
| Temporal logics (LTL/CTL/STL) | Requirements and properties | Concise, tool-rich, enable synthesis and monitoring | Hard to read when nested, do not describe structure |
| Automata / Petri nets / SCT | Plant models, supervisors, protocols | Intuitive, algorithmic analysis, synthesis | State explosion, limited data handling |
| Timed / hybrid automata | Real-time and cyber-physical behavior | Explicit time and dynamics | Undecidability for rich hybrid classes |
| Model-based (Z, B, Event-B, TLA+, Alloy) | Architecture and stepwise design | Rich data, refinement, proof | Steeper learning curve, less direct continuous dynamics |
| Process algebras | Concurrency and protocols | Compositionality, refinement checking | Real-time and data need extensions |
| Synchronous languages | Cyclic embedded control | Determinism, certified code generation | Less suited to asynchronous distributed systems |
| Domain-specific (FRET, RoboChart, BIP) | Robotics engineering workflows | Domain abstractions, lower entry barrier | Narrower ecosystems, tool-version dependence |

### Tooling Landscape

| Task | Representative Tools |
| --- | --- |
| Explicit and symbolic model checking | SPIN (Promela), NuSMV/nuXmv, TLC, Apalache, UPPAAL, mCRL2 |
| Refinement checking | FDR (CSP) |
| Proof assistants and provers | Rodin/Atelier B, TLAPS, KeYmaera X, Isabelle, Coq |
| Reactive synthesis | Spectra, Slugs, Strix, TuLiP |
| Runtime verification | RTAMT (STL), R2U2, Copilot, ROSMonitoring |
| Requirement capture | FRET |
| Supervisory control | Supremica, CIF (Eclipse ESCET) |

Tool names and capabilities change across releases. Consult the current documentation before adopting one for a safety-critical workflow.

**Conclusion**

Formal specification languages give robotics and automation engineers an unambiguous, machine-analyzable statement of intended behavior. Temporal logics capture requirements, automata and Petri nets capture plant and supervisor behavior, model-based languages and process algebras capture architecture and refinement, synchronous languages bridge to certified implementations, and hybrid formalisms address continuous dynamics. The practical skill is choosing the right language for each concern, validating the specification itself (consistency, non-vacuity, realizability), and connecting it to verification, synthesis, and runtime monitoring, while stating clearly which environment assumptions the guarantees rely on.

**Related Topics**

- Linear and branching-time model checking algorithms (Büchi automata, symbolic BDD/SAT techniques)
- Supervisory control theory: controllability, observability, and modular synthesis
- Timed and hybrid automata verification (zones, flowpipe reachability)
- Reactive synthesis: GR(1) realizability and controller extraction
- Runtime verification and monitor synthesis for STL and MTL
- Refinement calculi and correct-by-construction development (Event-B, B method)
- Contract-based design and assume-guarantee reasoning for component architectures
- Verification of PLC (IEC 61131-3) and function block (IEC 61499) programs
- Formal verification of ROS 2 systems and behavior trees
- Safety standards and assurance cases (ISO 13849, IEC 61508, ISO 10218) and the role of formal evidence
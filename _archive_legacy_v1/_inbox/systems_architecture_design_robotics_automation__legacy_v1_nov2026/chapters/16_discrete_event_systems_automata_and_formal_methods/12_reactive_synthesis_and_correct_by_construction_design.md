## Reactive Synthesis and Correct by Construction Design


### Overview and Motivation

**Reactive synthesis** is the automatic construction of a controller (a *strategy*) from a formal specification of an ongoing, interactive system, such that the controller is guaranteed to satisfy the specification against *every* permitted behavior of its environment. The controller is **correct by construction**: no separate verification step is needed to establish that the specification holds, provided the specification, the environment assumptions, and the synthesis tool are correct.

A **reactive system** maintains a continuing interaction with its environment, reading inputs (sensor values, human actions, events) and producing outputs (actuator commands, mode changes) without a designated termination point. Robots, conveyors, PLC-controlled cells, autonomous vehicles, and mission planners are all reactive.

Reactive synthesis contrasts with the usual *design-then-verify* loop:

- **Design-then-verify:** an engineer writes a controller by hand, then checks it by model checking, theorem proving, or testing. Failures lead to redesign.
- **Synthesize:** the engineer writes only the *what* (specification and assumptions). A tool either returns a controller that provably satisfies it or reports that none exists (the specification is **unrealizable**).

**Key Points**

- Synthesis is a two-player game between the **system** (controller) and the **environment**. The controller wins if it can respond to every environment move so that the resulting infinite play satisfies the specification.
- Unrealizability is an informative outcome: it reveals conflicting requirements, missing environment assumptions, or physically impossible goals early, before implementation.
- Guarantees are relative to the **specification, the environment assumptions, and the abstraction** linking the discrete model to the physical system. Synthesized controllers do not protect against violations of assumptions.

### Foundational Concepts (Refresher)

**Linear Temporal Logic (LTL).** A logic over infinite traces with operators $\mathbf{X}$ (next), $\mathbf{F}$ (eventually), $\mathbf{G}$ (always), and $\mathbf{U}$ (until). A trace $\sigma = \sigma_0\sigma_1\ldots$ has each $\sigma_i$ as the set of propositions true at step $i$.

**Safety and liveness.** A *safety* property is violated by a finite prefix (for example $\mathbf{G}\,\neg collision$). A *liveness* property can only be violated by an infinite behavior (for example $\mathbf{G}\,(request \rightarrow \mathbf{F}\,served)$).

**Finite-state transducer (Mealy/Moore machine).** A finite-state machine mapping input sequences to output sequences. In a Mealy machine, outputs depend on the current state and the current input, while in a Moore machine outputs depend only on the current state.

**$\omega$-automata.** Finite automata over infinite words. A **Büchi** automaton accepts a run that visits an accepting state infinitely often. A **parity** automaton assigns each state a priority (a natural number) and accepts a run if the minimal priority seen infinitely often is even. **Rabin** and **Streett** automata use pairs of sets. Deterministic parity automata are the standard target for LTL synthesis because they yield simple games.

**Game graph.** A directed graph whose vertices are partitioned between two players. A *play* is an infinite path, a *winning condition* is a set of plays, and a *strategy* for a player maps play prefixes to the next move. A strategy is *memoryless* if it depends only on the current vertex.

### The Reactive Synthesis Problem

**Church's problem** (1957) asks: given a specification $\varphi$ relating input sequences to output sequences, does a finite-state transducer exist whose every input-output behavior satisfies $\varphi$, and if so, construct it.

Partition the atomic propositions as $AP = \mathcal{I} \,\dot\cup\, \mathcal{O}$ (inputs controlled by the environment, outputs controlled by the system). The controller is a function

$$f: (2^{\mathcal{I}})^{+} \rightarrow 2^{\mathcal{O}}$$

mapping each nonempty finite input history to an output valuation. **Realizability**: does there exist $f$ such that for every infinite input sequence $i_0 i_1 \ldots$, the combined trace $(i_0 \cup f(i_0))\,(i_1 \cup f(i_0 i_1))\ldots$ satisfies $\varphi$? **Synthesis** additionally extracts $f$ as a finite-state machine.

**Complexity.** Synthesis from full LTL is **2EXPTIME-complete** (Pnueli and Rosner, 1989): the specification is translated to a nondeterministic Büchi automaton (exponential), determinized to a parity or Rabin automaton (another exponential), and the resulting game is solved. Fragments such as GR(1) are solvable in polynomial time in the state space, which makes them the practical workhorse in robotics.

### Synthesis as a Two-Player Game

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-label="Reactive synthesis pipeline (svg_diagram)">
<title>Reactive Synthesis Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Reactive Synthesis Pipeline (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<rect x="20" y="110" width="160" height="90" rx="8" fill="#dbe9f9" stroke="#3a6ea5" />
<text x="100" y="140" text-anchor="middle" font-weight="bold">Specification</text>
<text x="100" y="160" text-anchor="middle">LTL / GR(1) with</text>
<text x="100" y="178" text-anchor="middle">assumptions and goals</text>



```
<rect x="215" y="110" width="160" height="90" rx="8" fill="#fdf0d5" stroke="#c48a1a" />
<text x="295" y="140" text-anchor="middle" font-weight="bold">Automaton / Game</text>
<text x="295" y="160" text-anchor="middle">Build game arena and</text>
<text x="295" y="178" text-anchor="middle">winning condition</text>

<rect x="410" y="110" width="160" height="90" rx="8" fill="#e3f4e1" stroke="#4c9a45" />
<text x="490" y="140" text-anchor="middle" font-weight="bold">Solve Game</text>
<text x="490" y="160" text-anchor="middle">Fixpoint computation:</text>
<text x="490" y="178" text-anchor="middle">winning region</text>

<rect x="605" y="110" width="130" height="90" rx="8" fill="#f6e0f0" stroke="#a04c8f" />
<text x="670" y="140" text-anchor="middle" font-weight="bold">Extract</text>
<text x="670" y="160" text-anchor="middle">Strategy as</text>
<text x="670" y="178" text-anchor="middle">finite transducer</text>

<rect x="765" y="110" width="120" height="90" rx="8" fill="#fde2e0" stroke="#c0504d" />
<text x="825" y="140" text-anchor="middle" font-weight="bold">Implement</text>
<text x="825" y="160" text-anchor="middle">Code, PLC, or</text>
<text x="825" y="178" text-anchor="middle">ROS node</text>

<rect x="215" y="270" width="355" height="56" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="392" y="292" text-anchor="middle" font-weight="bold">Unrealizable?</text>
<text x="392" y="312" text-anchor="middle">Counter-strategy: environment behavior that defeats the system</text>
```

</g>
<g stroke="#444444" stroke-width="1.8" fill="none" marker-end="url(#a1)">
<path d="M180 155 H213" />
<path d="M375 155 H408" />
<path d="M570 155 H603" />
<path d="M735 155 H763" />
<path d="M490 202 V268" />
</g>
</svg>

The game construction proceeds as follows.

1. **Translate** the specification $\varphi$ to a deterministic $\omega$-automaton $\mathcal{A}_\varphi$ (deterministic parity in the general LTL case).
2. **Build the arena** as the product of the automaton with the input/output alphabet. At each round the environment picks an input letter, then the system picks an output letter, and the automaton moves.
3. **Solve** for the **winning region** $W_{sys}$, the set of vertices from which the system has a winning strategy. The game is **determined**: from every vertex, exactly one player has a winning strategy.
4. **Check** whether the initial vertex lies in $W_{sys}$ (realizable) and extract a finite-memory strategy (parity games admit memoryless winning strategies on the game graph).

### Classical Game-Solving Building Blocks

#### Safety Games

The system must keep the play inside a safe set $Safe \subseteq V$ forever. Define the **controllable predecessor** operator:

$$\text{CPre}(X) = \{\, v \mid \forall\, i \in 2^{\mathcal{I}}.\ \exists\, o \in 2^{\mathcal{O}}.\ \delta(v, i, o) \in X \,\}$$

(the set of vertices from which the system can force the next vertex into $X$, whatever input arrives). The winning region is the **greatest fixpoint**:

$$W_{safe} = \nu X.\ \big(Safe \cap \text{CPre}(X)\big)$$

computed by starting from $Safe$ and repeatedly removing vertices that the environment can push out, until stable.

#### Reachability Games

The system must eventually reach a target set $T$. The winning region is the **least fixpoint**:

$$W_{reach} = \mu X.\ \big(T \cup \text{CPre}(X)\big)$$

computed by starting from $T$ and repeatedly adding vertices from which the system can force progress toward the set already won.

#### Büchi and Generalized Büchi Games

To visit an accepting set $F$ infinitely often, the system wins from $v$ if it can repeatedly reach $F$. The winning region is a nested fixpoint:

$$W_{B\ddot{u}chi} = \nu Y.\ \mu X.\ \big((F \cap \text{CPre}(Y)) \cup \text{CPre}(X)\big)$$

Nested fixpoint alternation corresponds to the structure of the winning condition. Parity games with $d$ priorities need alternation depth $d$.

### GR(1): Generalized Reactivity of Rank 1

GR(1) (Piterman, Pnueli, and Sa'ar, 2006) is a fragment of LTL that captures a large class of practical specifications in the form *environment assumptions imply system guarantees*:

$$\underbrace{\Big(\theta_e \wedge \mathbf{G}\,\rho_e \wedge \bigwedge_{i=1}^{m} \mathbf{G}\mathbf{F}\, J^e_i\Big)}_{\text{environment assumptions}} \ \rightarrow\ \underbrace{\Big(\theta_s \wedge \mathbf{G}\,\rho_s \wedge \bigwedge_{j=1}^{n} \mathbf{G}\mathbf{F}\, J^s_j\Big)}_{\text{system guarantees}}$$

| Component | Meaning | Robotics example |
| --- | --- | --- |
| $\theta_e$ | Initial environment condition | Human starts outside the cell |
| $\rho_e$ | Environment transition constraint (safety assumption) | A person cannot teleport between zones |
| $J^e_i$ | Environment justice (fairness) assumptions | The door is opened infinitely often |
| $\theta_s$ | Initial system condition | Robot starts at home |
| $\rho_s$ | System transition constraint (safety guarantee) | Never enter an occupied cell |
| $J^s_j$ | System justice (liveness) goals | Visit each station infinitely often |

**Why GR(1) is practical.** Solving a GR(1) game needs a three-nested fixpoint computation and runs in time $O(n\cdot m \cdot |\Sigma|^{3})$ in the size of the state space $|\Sigma|$ (with $m$ and $n$ counting assumption and guarantee justice conditions), which is polynomial in the state space, unlike the doubly-exponential cost of full LTL synthesis. The state space itself is exponential in the number of propositions, so symbolic (BDD-based) implementations are standard.

**The GR(1) winning-region fixpoint (conceptual form).**

$$Z_j = \nu Z.\ \bigvee\ \text{over } j\text{-th system justice goal}\ \ \mu Y.\ \nu X.\ \Big( J^s_j \wedge \text{CPre}(Z_{j\oplus 1}) \ \vee\ \text{CPre}(Y) \ \vee\ \neg J^e_i \wedge \text{CPre}(X) \Big)$$

Here $j \oplus 1$ is cyclic increment over the system goals and the environment-justice index $i$ is cycled as well. The three nested fixpoints encode: (outer) cycling through all system goals, (middle) making progress towards the current goal, (inner) waiting while the environment fails to satisfy its own justice assumption, which releases the system from its obligation. [Inference] The exact indexing conventions vary across presentations and tools, so consult the algorithm description of a specific tool before relying on this form.

**Counter-strategies and unrealizable cores.** When the specification is unrealizable, the tool can extract a **counter-strategy** (an environment behavior that forces the system to fail) and an **unrealizable core** (a minimal subset of guarantees that is already unrealizable). These are central debugging aids.

**Example: GR(1) Specification for a Warehouse Robot**

Inputs (environment): `human_near`, `pick_req`. Outputs (system): `at_shelf`, `at_dock`, `slow_mode`.



```
ENV:
  init:   !human_near & !pick_req
  safety: G( pick_req -> X(pick_req | at_dock) )   // a request stays until served at dock
  live:   GF !human_near                            // human does not stay near forever

SYS:
  init:   at_dock & !at_shelf & !slow_mode
  safety: G( !(at_shelf & at_dock) )                // cannot be in both places
  safety: G( human_near -> X slow_mode )            // slow down near humans
  live:   GF at_shelf
  live:   GF at_dock
```

**Output** (illustrative)

- If `GF !human_near` is removed and the environment may keep `human_near` true forever, the system can still satisfy the *safety* guarantee (stay in slow mode), but whether `GF at_shelf` remains achievable depends on whether moving is permitted in slow mode. If the movement constraint forbids it, the tool reports **unrealizable** and returns a counter-strategy: the environment holds `human_near` true forever.
- With the fairness assumption present, the tool reports **realizable** and produces a finite-state controller with modes such as *go to shelf*, *go to dock*, and *slow*, switching on inputs.

The safety rule `G( !(at_shelf & at_dock) )` with a transition rule `X(...)` would, in a real model, also be coupled to movement dynamics (one-step adjacency in a grid). That coupling is part of the abstraction and is omitted here for brevity.

### Specification Design for Synthesis

**Assumptions are part of the contract.** A typical unrealizable specification lacks an assumption. A good specification states what the environment is allowed to do (for example, "obstacles appear only in cells adjacent to current observed positions", "a human eventually leaves the aisle") and guarantees only what the system can achieve under those assumptions. Overly strong assumptions make the specification **vacuously realizable** (for example, assumptions that are themselves unsatisfiable), so synthesis "succeeds" for the wrong reason.

**Checks to apply before trusting a result:**

| Check | Purpose |
| --- | --- |
| **Assumption satisfiability** | Ensure the environment assumptions admit at least one environment behavior, so the implication is not vacuous |
| **Assumption non-blocking** | Ensure the environment can always make a legal move (no dead-end states), otherwise the system wins trivially |
| **Realizability** | Determine whether a controller exists |
| **Unrealizable core analysis** | Isolate conflicting guarantees |
| **Simulation of the synthesized controller** | Confirm intended behavior against environment scenarios not captured in the spec |
| **Mutation or removal of guarantees** | Detect guarantees that are redundant or too weak |

**Assume-guarantee structure.** Environment assumptions are obligations on *other* components or on the physical world. In an assume-guarantee contract $(A, G)$ a component promises $G$ whenever its environment ensures $A$. For multi-component systems, each component's guarantee should discharge the assumptions of the others (composition conditions must be checked with care because circular reasoning is unsound in general).

**Weak-until and "spec patterns".** Writing safety and liveness specifications as instances of patterns (absence, universality, response, precedence, bounded response) reduces errors. Robotic patterns such as *visit*, *patrol*, *avoid*, and *follow* have known GR(1) encodings.

### Other Synthesis Approaches

#### LTL Synthesis via Automata (Full LTL)

The classical pipeline translates $\varphi$ to a Büchi automaton, determinizes it (Safra's construction yields Rabin automata, more modern constructions yield parity automata), and solves the resulting game. Modern tools use optimizations such as **Safraless** procedures (avoid determinization via bounded synthesis or universal co-Büchi automata), **symbolic** representations, and **decomposition** of the specification into independent parts. Practical tools include Strix (parity-game based) and Acacia+ (antichain-based).

#### Bounded Synthesis

**Bounded synthesis** fixes a bound $k$ on the number of states of the controller and encodes the question "does a controller with at most $k$ states satisfying $\varphi$ exist?" as a constraint problem (SAT or SMT). It searches for the smallest controller, iterating over $k$, and is useful when small implementations matter (resource-limited embedded targets).

#### Synthesis for Finite Traces (LTLf)

Many robotic tasks are *finite-horizon* (complete a delivery, then stop). **LTL on finite traces (LTLf)** synthesis translates the specification to a deterministic *finite* automaton and solves a simple reachability game, which is often much cheaper in practice than infinite-trace synthesis, although the translation to DFA can be doubly exponential in the worst case. [Inference] When a mission has a definite end, LTLf is usually a better modelling choice than infinite-trace LTL.

#### Supervisory Control Theory (SCT)

In **supervisory control theory** (Ramadge and Wonham) for discrete event systems, a plant $G$ has controllable events $\Sigma_c$ and uncontrollable events $\Sigma_{uc}$, and a specification language $K \subseteq L(G)$ describes allowed behavior. A supervisor enforcing $K$ exists iff $K$ is **controllable**:

$$\overline{K}\,\Sigma_{uc} \cap L(G) \subseteq \overline{K}$$

If not, the **supremal controllable sublanguage** $\sup C(K)$ gives the most permissive safe supervisor, computed by a fixpoint iteration. Non-blocking synthesis adds a marked-language condition. SCT is a form of reactive synthesis specialized to event-based plants and is widely used for manufacturing cells, conveyors, and interlocks. Typical tools include Supremica and the CIF toolset of Eclipse ESCET.

#### Quantitative and Probabilistic Synthesis

- **Mean-payoff and energy games** synthesize controllers that optimize average cost or keep a resource level (battery charge) non-negative forever.
- **Stochastic games and MDPs** handle probabilistic environments. Probabilistic model checkers (for example PRISM, Storm) synthesize policies that maximize the probability of satisfying a temporal specification. Guarantees then are probabilistic rather than absolute.

#### Synthesis for Hybrid and Cyber-Physical Systems

Discrete synthesis assumes a finite abstraction of the continuous dynamics. The standard **abstraction-based** flow is:

1. Partition the continuous state space into cells (symbolic states) and define transitions through reachability analysis under bounded disturbances.
2. Obtain a finite transition system that *over-approximates* or is *bisimilar to* the dynamics. For **approximate bisimulation**, behaviors differ by at most a bound $\varepsilon$ in state distance.
3. Synthesize a discrete controller on the abstraction with GR(1) or LTL synthesis.
4. **Refine** the discrete controller into a continuous controller (hybrid controller) that implements each discrete transition with continuous control laws, so the physical trajectory satisfies the specification up to the abstraction error.

Tools in this area include **TuLiP** (temporal-logic planning, combining discrete synthesis with continuous control) and **SCOTS** (symbolic controller synthesis by abstraction). The finite abstraction grows exponentially with the state dimension, which limits this approach to systems of modest dimension. [Inference] In higher-dimensional robots, practitioners often decompose the system (high-level discrete mission layer plus low-level continuous controllers verified separately) rather than abstract the full dynamics.

### Correct-by-Construction Design Beyond Synthesis

**Correct by construction (CbC)** is a broader design philosophy: a design process in which correctness is established incrementally through steps that are themselves provably correctness-preserving, rather than retroactively. Reactive synthesis is one realization. Others include:

| Approach | Mechanism | Examples |
| --- | --- | --- |
| **Automatic synthesis** | Controller generated from spec | GR(1), LTL, SCT, bounded synthesis |
| **Stepwise refinement** | Each refinement step discharges proof obligations so the concrete model implements the abstract one | Event-B, B method |
| **Contract-based design** | Components built against assume-guarantee contracts, composed using verified composition rules | Contract-based design frameworks, interface theories |
| **Verified code generation** | A generator or compiler whose output provably preserves semantics | Certified compilers, verified synchronous-language compilers |
| **Architecture-based design** | Architectural styles and connectors enforce properties by construction (for example deadlock-freedom) | BIP (behavior, interaction, priority) |
| **Safe-by-design runtime layers** | A verified shield or safety filter constrains an unverified component | Shielding, simplex architecture, control barrier function filters |

**Refinement as a CbC mechanism.** A concrete system $C$ refines an abstract specification $A$ (written $A \sqsubseteq C$) when every behavior of $C$ is a behavior of $A$. Refinement is **transitive** and supports **stepwise development**: if $A \sqsubseteq M_1 \sqsubseteq M_2 \sqsubseteq \ldots \sqsubseteq C$, then properties established for $A$ and preserved by refinement hold for $C$. Safety properties are preserved by trace refinement, while liveness preservation requires extra conditions (for example fairness or progress obligations on the refinement).

### Tools and Ecosystem

| Tool | Approach | Notes |
| --- | --- | --- |
| **Spectra** and its tools (Spectra Tools) | GR(1) specification language and synthesis | Includes unrealizable-core analysis and a dedicated development environment |
| **Slugs** | GR(1) synthesis (BDD-based) | Used in robot mission planning research |
| **Strix** | Full LTL synthesis via parity games | Strong performer in the SYNTCOMP competition |
| **Acacia+** | LTL synthesis, antichain-based | Safraless approach |
| **BoSy** | Bounded synthesis | Finds small controllers via SAT/QBF |
| **TuLiP** | GR(1) plus continuous abstraction for cyber-physical systems | Python-based toolbox |
| **SCOTS** | Symbolic abstraction-based controller synthesis | Targets nonlinear systems with safety and reachability goals |
| **Supremica / CIF (ESCET)** | Supervisory control theory | Industrial automation oriented |
| **PRISM / Storm** | Probabilistic models and policy synthesis | MDPs and stochastic games |
| **FRET** | Structured requirements with translation to temporal logic | Can feed realizability checking and synthesis flows |
| **Lingua Franca, BIP** | Deterministic coordination and architecture | CbC through construction rules |

The annual **SYNTCOMP** competition benchmarks reactive synthesis tools, and its format (for example the TLSF specification format) is a common interchange notation. Tool availability, maintenance, and supported language features change between releases, so verify against current documentation before adopting one.

### Worked Examples

#### Example 1: Safety Game on a Grid (Fixpoint by Hand)

A robot moves on a line of four cells $\{0,1,2,3\}$. The environment may place an obstacle in cell 1 or cell 2 at each step, *after* seeing the robot's position but *before* the robot's next move is executed (for simplicity the robot moves one cell left or right, or stays, and is blocked only if the target cell holds an obstacle). The safety requirement is that the robot never occupies the cell where an obstacle currently is, and never leaves $\{0,\ldots,3\}$.

To keep the example tractable, define the game abstractly: a vertex is the robot position $p$. The environment chooses a blocked set $B \in \{\{1\},\{2\}\}$. The system chooses $p' \in \{p-1, p, p+1\}\cap\{0,..,3\}$ with $p' \notin B$. The safe set is $Safe = \{0,1,2,3\}$.

**Compute the winning region:** the system must always have a legal move. From $p = 0$: options $\{0, 1\}$. If $B = \{1\}$, stay at 0 is legal. If $B=\{2\}$, both are legal. So position 0 is always safe. From $p = 1$: options $\{0,1,2\}$. For $B=\{1\}$ move to 0 or 2, for $B=\{2\}$ stay or move to 0. A legal move always exists. From $p=3$: options $\{2,3\}$, and $3$ is never blocked. A legal move always exists.

$$W_{safe} = \nu X.\ \big(Safe \cap \text{CPre}(X)\big) = \{0,1,2,3\}$$

The fixpoint is reached in one iteration because every vertex has a legal response to every environment choice that stays within the safe set. The resulting strategy is: "move to (or stay at) any neighbor not in $B$", which is memoryless.

#### Example 2: A Simple GR(1) Liveness Game and Why an Assumption Matters

System output $g$ (grant), environment input $r$ (request). Specification:

$$\big(\mathbf{G}\mathbf{F}\,\neg r \ \wedge\ \mathbf{G}(r \rightarrow \mathbf{X}\,r \vee \mathbf{X}\,\neg r)\big)\ \rightarrow\ \big(\mathbf{G}(r \rightarrow \mathbf{F}\,g)\ \wedge\ \mathbf{G}\,(g \rightarrow \mathbf{X}\,\neg g)\big)$$

This example is deliberately simple. The second conjunct of the assumption is trivially true, and the first is an environment fairness assumption. The guarantee requires that every request is eventually granted, and that grants are never issued in consecutive steps.

**Analysis:** The system can follow the strategy "grant whenever $r$ holds and no grant was issued in the previous step." If $r$ is held true for two steps, the system grants at the first step, cannot grant at the second, and grants again at the third step only if $r$ is still true then. Because of the assumption $\mathbf{G}\mathbf{F}\,\neg r$, $r$ does not stay true forever, but the obligation "every $r$ eventually followed by $g$" must hold for each occurrence of $r$, including one at a time when $g$ was just issued. A pending request at the moment of a cooled-down grant is served one step later, and $r$ may have dropped by then. The specification as written asks that $r \rightarrow \mathbf{F}\,g$ holds at the instant $r$ is true, and the requirement $\mathbf{F}\,g$ includes the current step and all future steps, so a grant one step later satisfies it. The strategy above therefore satisfies the guarantee.

**Key Points**

- Each guarantee has to hold at every position, not only at the first request. Reasoning about the *timing of obligations* against the *cooldown safety constraint* is what the game solver automates.
- If the cooldown were two steps and requests could arrive every step, the obligations could pile up and, without a matching assumption on request spacing, the specification would become unrealizable. The tool would report a counter-strategy: the environment asserting $r$ at every step until the cooldown prevents a timely grant, while still satisfying $\mathbf{G}\mathbf{F}\,\neg r$ by dropping $r$ only rarely. [Inference] Whether this specific variant is unrealizable depends on whether the response obligation is required within a bounded time, so check the variant with a tool.

#### Example 3: Supervisory Control of a Shared Machine

Two robots $R_1$ and $R_2$ each cycle through states *idle → requesting → using → idle*. Events: $req_i$ (uncontrollable, triggered by the robot), $start_i$ (controllable, permission to use), $done_i$ (uncontrollable).

**Plant:** product of the two robot automata.

**Specification:** $K$ = behaviors in which $R_1$ and $R_2$ are never both in *using*.

**Synthesis procedure (supremal controllable sublanguage):**

1. Identify plant states violating the specification, namely (*using*, *using*).
2. Remove them. The remaining language may allow an uncontrollable event to lead into a removed state. The events leading into (*using*, *using*) are $start_1$ or $start_2$, which are both *controllable*, so they can be disabled.
3. Iterate until no uncontrollable event leaves the remaining language.

**Result:** the supervisor disables $start_2$ whenever $R_1$ is *using*, and $start_1$ whenever $R_2$ is *using*. This is the mutual-exclusion policy, derived rather than hand-coded. Since it never disables an uncontrollable event, it is **controllable**, and because it disables only when necessary, it is the **maximally permissive** safe supervisor.

**Output** (illustrative supervisor as a rule table)

| Plant state $(R_1, R_2)$ | Enabled controllable events |
| --- | --- |
| (requesting, idle) | $start_1$ |
| (using, requesting) | none (wait for $done_1$) |
| (requesting, requesting) | $start_1$, $start_2$ (only one may be chosen, policy decides) |
| (idle, using) | none for $R_1$; $start_1$ not yet relevant |

This supervisor by itself guarantees safety (mutual exclusion). It does not guarantee *fairness* between the robots. If starvation must be excluded, a nonblocking or fairness requirement must be added to the specification, and the synthesis must be repeated.

#### Example 4: Extracting Code from a Synthesized Controller

A synthesized strategy is typically a Mealy machine with a finite set of states $Q$, an initial state $q_0$, a transition function $\delta: Q \times 2^{\mathcal{I}} \to Q$, and an output function $\lambda: Q \times 2^{\mathcal{I}} \to 2^{\mathcal{O}}$. A straightforward implementation is a table-driven state machine:

```python
# Illustrative table-driven controller extracted from a synthesized Mealy machine.
# State names and transitions are placeholders for a real tool's output.

DELTA = {  # (state, (human_near, pick_req)) -> next state
    ("DOCK", (0, 0)): "DOCK",
    ("DOCK", (0, 1)): "GO_SHELF",
    ("DOCK", (1, 0)): "DOCK_SLOW",
    ("DOCK", (1, 1)): "DOCK_SLOW",
    ("GO_SHELF", (0, 0)): "DOCK",
    ("GO_SHELF", (0, 1)): "GO_SHELF",
    ("GO_SHELF", (1, 0)): "DOCK_SLOW",
    ("GO_SHELF", (1, 1)): "GO_SHELF_SLOW",
    ("DOCK_SLOW", (0, 0)): "DOCK",
    ("DOCK_SLOW", (0, 1)): "GO_SHELF",
    ("DOCK_SLOW", (1, 0)): "DOCK_SLOW",
    ("DOCK_SLOW", (1, 1)): "DOCK_SLOW",
    ("GO_SHELF_SLOW", (0, 0)): "DOCK",
    ("GO_SHELF_SLOW", (0, 1)): "GO_SHELF",
    ("GO_SHELF_SLOW", (1, 0)): "DOCK_SLOW",
    ("GO_SHELF_SLOW", (1, 1)): "GO_SHELF_SLOW",
}
OUTPUT = {  # state -> (at_shelf, at_dock, slow_mode); Moore-style for simplicity
    "DOCK": (0, 1, 0),
    "DOCK_SLOW": (0, 1, 1),
    "GO_SHELF": (1, 0, 0),
    "GO_SHELF_SLOW": (1, 0, 1),
}

class Controller:
    def __init__(self):
        self.state = "DOCK"

    def step(self, human_near: int, pick_req: int):
        self.state = DELTA[(self.state, (human_near, pick_req))]
        return OUTPUT[self.state]

c = Controller()
for obs in [(0, 0), (0, 1), (1, 1), (0, 0)]:
    print(obs, "->", c.step(*obs))
```

**Output**



```
(0, 0) -> (0, 1, 0)
(0, 1) -> (1, 0, 0)
(1, 1) -> (1, 0, 1)
(0, 0) -> (0, 1, 0)
```

**Key Points**

- The controller is total over all input combinations and runs in constant time and memory per step, which suits PLC scan cycles and real-time loops.
- This table is schematic: it demonstrates structure only and is not the output of a real synthesis run. A real tool produces (possibly minimized) machines in formats such as AIGER (for circuits) or explicit state-machine files, which are then compiled to C, Structured Text, or ROS nodes.
- In this schematic controller the robot moves between abstract modes instantly. The link between an abstract mode such as *GO_SHELF* and the continuous motion that realizes it is an implementation obligation that the discrete guarantee does not cover.
- Safety of the generated code relies on the code generator preserving the semantics of the machine, and on the timing of the scan cycle matching the discrete-step assumption of the specification.

### Workflow: From Requirements to Synthesized Controller

```mermaid
flowchart TD
    A["Informal requirements and hazard analysis"] --> B["Define interface: environment inputs vs system outputs"]
    B --> C["Write assumptions and guarantees: GR(1), LTL, LTLf, or SCT"]
    C --> D{"Sanity checks: assumption satisfiable, non-blocking, non-vacuous"}
    D -->|"Fail"| C
    D -->|"Pass"| E["Run realizability check"]
    E --> F{"Realizable?"}
    F -->|"No"| G["Analyze counter-strategy and unrealizable core"]
    G --> H{"Root cause"}
    H -->|"Missing environment assumption"| C
    H -->|"Conflicting or impossible guarantee"| C
    H -->|"Abstraction too coarse"| I["Refine abstraction or interface"]
    I --> B
    F -->|"Yes"| J["Extract strategy as finite-state controller"]
    J --> K["Simulate against scenarios and adversarial environments"]
    K --> L{"Behaves as intended?"}
    L -->|"No: spec gap"| C
    L -->|"Yes"| M["Generate code: C, Structured Text, or ROS 2 node"]
    M --> N["Integrate with low-level controllers and runtime monitors"]
    N --> O["Deploy and monitor assumption violations"]
    O --> P["Feed incidents back into requirements"]
    P --> A
```

**Key Points**

- Most effort goes into *specification* work: finding the right assumptions and the right abstraction. The synthesis step itself is automatic.
- The synthesized controller should be paired with a **runtime monitor** for the environment assumptions, since the guarantee is void when an assumption is violated. The monitor can trigger a fallback when the assumptions fail.
- Specifications evolve. Incremental re-synthesis, with regression checks on previously validated scenarios, keeps the process manageable.

### Scalability and Practical Techniques

| Challenge | Mitigation |
| --- | --- |
| **State explosion** in the game arena | Symbolic (BDD or SAT-based) representations, abstraction, restricting to the GR(1) fragment |
| **Doubly-exponential full LTL** | Use GR(1), LTLf for finite tasks, bounded synthesis, or decomposition into independent sub-specifications |
| **Large, monolithic specifications** | Modular synthesis: synthesize subsystem controllers against assume-guarantee contracts, then compose |
| **Reactive planning in changing maps** | Re-synthesize locally, or precompute strategies with parameterized environment variables |
| **Controller size** | Bounded synthesis, strategy minimization, symbolic (BDD) controller representations |
| **Continuous dynamics** | Hierarchical design: discrete mission layer synthesized, continuous layer handled by verified low-level controllers |

**Modularity.** Decomposition is one of the most effective levers. A specification that is a conjunction of guarantees over disjoint sets of outputs can often be synthesized independently, with the resulting controllers composed. Composition is sound only when interactions through shared environment assumptions are accounted for, so the decomposition conditions must be checked.

### Limitations and Pitfalls

- **Specification is the bottleneck.** Synthesis guarantees what you specify, not what you intend. An incomplete specification yields a correct but unsuitable controller.
- **Vacuity through assumptions.** Contradictory or blocking environment assumptions make every guarantee trivially satisfiable. Always check assumption satisfiability.
- **Discrete abstraction gap.** The controller is correct for the abstract model. Discretization of space and time, sensor noise, latency, and actuation errors sit outside the guarantee unless the abstraction accounts for them (for example through approximate bisimulation bounds or disturbance models).
- **Synchrony assumption.** Most synthesis formulations assume lock-step rounds (environment move, system response). Real systems are asynchronous with delays, so the round structure must be justified by the architecture (for example a fixed control period).
- **Perfect observation.** Standard synthesis assumes the controller observes all inputs. **Partial observation** makes synthesis much harder (for safety objectives with imperfect information the problem is EXPTIME-complete, and for general objectives it can be undecidable in the multi-agent setting). [Inference] For robotics this means assumptions about sensing quality are part of the specification and cannot be dropped.
- **Liveness under unbounded time.** Unbounded liveness guarantees carry no timing bounds. Real requirements usually need deadlines, which require timed or quantitative formulations.
- **Non-determinism of tools.** Different tools may return different (equally correct) controllers. Behavior may vary across tool versions, and functional equivalence of controllers should not be assumed.
- **Fragility to specification change.** Small changes to a specification can change realizability or the controller's structure substantially.
- **Trusted computing base.** Synthesis tools, code generators, and the interface between the controller and the physical plant are all trusted unless separately verified. Some pipelines validate the output independently with a model checker.

### Comparison with Other Approaches

| Aspect | Reactive Synthesis | Model Checking | Deductive Verification | Hand Design plus Testing |
| --- | --- | --- | --- | --- |
| Input | Spec (assumptions and guarantees) | Model and property | Model or code and proofs | Requirements |
| Output | Controller plus realizability verdict | Yes or counterexample | Proof | Implementation |
| Effort focus | Writing the specification | Writing the model | Writing invariants and proofs | Implementing and testing |
| Guarantee | Correct by construction w.r.t. spec | Exhaustive on the model | Universal relative to TCB | Sampled |
| Main limit | Complexity, expressiveness of the fragment | State explosion | Human effort | No completeness |
| Failure feedback | Counter-strategy, unrealizable core | Counterexample trace | Stuck proof goal | Failing test |

The approaches combine well: synthesize the discrete decision logic, model-check the integrated system including physical-layer abstractions, prove critical low-level components, and deploy runtime monitors for assumption violations.

### Application Patterns in Robotics and Automation

- **High-level mission planning.** Patrol, pickup-and-delivery, and surveillance missions with reactive responses to environment events, synthesized from GR(1) specifications over a discretized workspace.
- **Human-robot collaboration.** Synthesizing task sequencing and handover logic that respects separation and speed-limit safety constraints under human behavior assumptions.
- **Manufacturing cell supervision.** Supervisory control for interlocks, resource sharing, and deadlock avoidance in flexible manufacturing systems.
- **Multi-robot coordination.** Decentralized or compositional synthesis for collision and deadlock avoidance, with assume-guarantee contracts between robots.
- **Autonomous driving decision modules.** Synthesizing mode-switching and maneuver logic (lane change, merge, yield) from traffic-rule specifications.
- **Safe learning.** Shield synthesis from a safety automaton to constrain reinforcement-learning agents, so exploration cannot violate safety.
- **Protocol and PLC logic.** Generating interlock and sequencing logic for IEC 61131-3 or IEC 61499 targets from formal specifications.

### Assurance Considerations

[Inference] Correct-by-construction evidence can support a safety case, but acceptance depends on the applicable standard, the integrity level, and the assessor. A synthesized controller used in a safety function typically still requires evidence about the synthesis toolchain (qualification or independent validation of the output), the validity of the environment assumptions (justified through hazard analysis and operational data), the abstraction between discrete model and physical plant, and the implementation platform (timing, compiler, hardware). Runtime monitoring of the assumptions is a common complementary measure, since the synthesized guarantee is conditional on them.

**Conclusion**

Reactive synthesis turns temporal specifications into controllers that are correct by construction, by casting the design problem as a game between the system and its environment and solving that game with fixpoint algorithms. Full LTL synthesis is doubly exponential, but fragments such as GR(1), finite-trace LTLf, and supervisory control theory give polynomial or otherwise tractable procedures that work for real robotic missions and automation logic. The broader correct-by-construction philosophy extends the idea through refinement, contracts, verified code generation, and architecture-level guarantees. In practice, success depends on careful specification of environment assumptions and guarantees, sanity checks against vacuity and blocking, analysis of counter-strategies when a specification is unrealizable, a justified abstraction between the discrete controller and the physical plant, and complementary runtime monitoring of the assumptions on which the guarantee depends.

**Related Topics**

- GR(1) synthesis algorithms and symbolic (BDD) implementation details
- Parity games, determinization, and Safraless LTL synthesis
- Bounded synthesis and SAT/QBF-based controller search
- Supervisory control theory: controllability, observability, nonblocking and modular synthesis
- Abstraction-based synthesis for continuous and hybrid systems (approximate bisimulation, SCOTS, TuLiP)
- Probabilistic, quantitative, and energy-game synthesis for robots
- Shield synthesis and safe reinforcement learning
- Assume-guarantee contracts and compositional synthesis for multi-robot systems
- Stepwise refinement and the Event-B method as correct-by-construction development
- Runtime verification of environment assumptions and runtime assurance architectures
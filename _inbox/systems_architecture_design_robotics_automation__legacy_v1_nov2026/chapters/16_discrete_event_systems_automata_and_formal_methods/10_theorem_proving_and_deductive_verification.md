## Theorem Proving and Deductive Verification


### Overview and Motivation

**Deductive verification** establishes that a system satisfies a specification by constructing a *mathematical proof* in a formal logic. Unlike model checking, which explores a (finite or abstracted) state space, deductive verification reasons symbolically. It therefore scales to **infinite-state** systems, unbounded data, parametric designs (any number of robots, any buffer size), and continuous dynamics.

A **theorem prover** (or proof assistant) is the tool that mechanizes this process. It represents formulas, applies inference rules, and checks that each proof step is valid. In Robotics & Automation, deductive verification is applied to:

- Safety of hybrid controllers (collision avoidance, braking envelopes, geofencing).
- Correctness of discrete supervisors, PLC programs, and protocol implementations.
- Real-time kernels, schedulers, and hypervisors that host robot software.
- Numerical code (floating-point control laws, state estimators) and its error bounds.
- Refinement from abstract models to implementation code.

**Key Points**

- A proof is a finite object that an independent, small **proof checker** can validate, which keeps the trusted computing base small.
- Deductive verification trades automation for generality. Expect human effort for invariants, lemmas, and proof structure.
- Guarantees hold relative to the **formal model, the specification, and the logic's soundness**. They do not cover unmodeled physics, sensor faults, or a wrong specification.

### Foundational Concepts (Refresher)

**First-order logic (FOL).** A logic with constants, functions, predicates, equality, connectives ($\wedge, \vee, \neg, \rightarrow$), and quantifiers ($\forall, \exists$) over a domain. **Higher-order logic (HOL)** additionally allows quantification over functions and predicates, which makes it expressive enough for most of mathematics.

**Soundness and completeness.** A proof system is *sound* if every provable formula is valid, and *complete* if every valid formula is provable. FOL has a complete proof system (Gödel), but validity is only semi-decidable. Arithmetic with induction is incomplete (Gödel's incompleteness theorems), so no prover can decide all true arithmetic statements.

**Decision procedures and SMT.** A *decision procedure* decides satisfiability within a decidable theory (linear arithmetic, bit-vectors, arrays, uninterpreted functions). **Satisfiability Modulo Theories (SMT)** solvers combine SAT solving with such theories, and they discharge many proof obligations automatically.

**Invariant.** A predicate $I$ over states that holds initially and is preserved by every transition. Invariants are the central proof device for safety properties.

### Two Families of Tools

| Aspect | Interactive proof assistants | Auto-active / automated verifiers |
| --- | --- | --- |
| Examples | Coq (Rocq), Isabelle/HOL, Lean, ACL2, PVS | Dafny, Why3, Frama-C/WP, KeY, SPARK, VeriFast |
| Logic | Expressive (dependent types or HOL) | Typically FOL + theories, backed by SMT |
| Workflow | User writes tactic or structured proofs | User writes specs and annotations, the tool generates verification conditions and calls solvers |
| Strength | Arbitrary mathematics, verified compilers, OS kernels | High productivity on program-level properties |
| Weakness | Steep learning curve, large effort | Solver timeouts, limited expressiveness, need for careful annotation |

Practical projects often combine both: an auto-active tool for code-level obligations and a proof assistant for deep mathematical lemmas.

### Logical Foundations

#### Sequent Calculus and Natural Deduction

A **sequent** $\Gamma \vdash \Delta$ states that the conjunction of assumptions $\Gamma$ entails the disjunction of conclusions $\Delta$. Representative inference rules:

$$\frac{\Gamma \vdash A \quad \Gamma \vdash B}{\Gamma \vdash A \wedge B}\ (\wedge\text{-intro}) \qquad \frac{\Gamma, A \vdash B}{\Gamma \vdash A \rightarrow B}\ (\rightarrow\text{-intro})$$



$$\frac{\Gamma \vdash \forall x.\,P(x)}{\Gamma \vdash P(t)}\ (\forall\text{-elim}) \qquad \frac{\Gamma \vdash P(a)\quad a \text{ fresh}}{\Gamma \vdash \forall x.\,P(x)}\ (\forall\text{-intro})$$

#### Induction

Induction is the principal technique for unbounded structures and executions.

$$\frac{P(0) \qquad \forall n.\,\big(P(n) \rightarrow P(n+1)\big)}{\forall n.\,P(n)}\ (\text{mathematical induction})$$

**Structural induction** generalizes this to inductively defined data (lists, trees, syntax). **Well-founded induction** uses a measure that strictly decreases, and it is also the basis for termination proofs.

#### Type-Theoretic Foundations

Coq (Rocq) and Lean rest on dependent type theory, where the **Curry–Howard correspondence** identifies propositions with types and proofs with programs. A proof of $A \rightarrow B$ is a function from proofs of $A$ to proofs of $B$. A small **kernel** type-checks all proofs, and tactics and automation are untrusted because the kernel re-checks their output.

### Program Verification with Hoare Logic

#### Hoare Triples

A **Hoare triple** $\{P\}\ C\ \{Q\}$ asserts that if precondition $P$ holds before command $C$ executes and $C$ terminates, then postcondition $Q$ holds afterward (*partial correctness*). **Total correctness** additionally requires termination, written $[P]\ C\ [Q]$.

**Core rules:**

$$\frac{}{\{Q[e/x]\}\ x := e\ \{Q\}}\ (\text{assignment}) \qquad \frac{\{P\}\,C_1\,\{R\} \quad \{R\}\,C_2\,\{Q\}}{\{P\}\ C_1; C_2\ \{Q\}}\ (\text{sequence})$$



$$\frac{\{P \wedge b\}\ C_1\ \{Q\} \quad \{P \wedge \neg b\}\ C_2\ \{Q\}}{\{P\}\ \textbf{if } b \textbf{ then } C_1 \textbf{ else } C_2\ \{Q\}}\ (\text{conditional})$$



$$\frac{\{I \wedge b\}\ C\ \{I\}}{\{I\}\ \textbf{while } b \textbf{ do } C\ \{I \wedge \neg b\}}\ (\text{loop invariant})$$



$$\frac{P \Rightarrow P' \quad \{P'\}\,C\,\{Q'\} \quad Q' \Rightarrow Q}{\{P\}\ C\ \{Q\}}\ (\text{consequence})$$

For loops, total correctness adds a **variant** (ranking function) $v$ with $I \wedge b \Rightarrow v > 0$ and $v$ strictly decreasing on each iteration over a well-founded order.

#### Weakest Preconditions and Verification Conditions

The **weakest precondition** $wp(C, Q)$ is the most general predicate from which $C$ is guaranteed to establish $Q$:

$$wp(x := e,\ Q) = Q[e/x] \qquad wp(C_1; C_2,\ Q) = wp(C_1,\ wp(C_2, Q))$$



$$wp(\textbf{if } b \textbf{ then } C_1 \textbf{ else } C_2,\ Q) = (b \rightarrow wp(C_1,Q)) \wedge (\neg b \rightarrow wp(C_2,Q))$$

A **verification condition generator (VCGen)** computes $wp$ over annotated code and emits first-order formulas, the **verification conditions (VCs)**, that an SMT solver or prover must discharge. Loop invariants and function contracts supply the annotations that make this computation finite.

**Example**

Clamping a commanded velocity to a safe limit (illustrative, Dafny-style):

```dafny
method ClampVelocity(v: real, vmax: real) returns (r: real)
  requires vmax > 0.0
  ensures -vmax <= r <= vmax
  ensures (-vmax <= v <= vmax) ==> r == v
{
  if v > vmax { r := vmax; }
  else if v < -vmax { r := -vmax; }
  else { r := v; }
}
```

**Output** (illustrative)

- The verifier generates one VC per path, for example for the first branch: $vmax > 0 \wedge v > vmax \Rightarrow -vmax \le vmax \le vmax$.
- All three VCs are linear real arithmetic, so an SMT solver discharges them automatically and the method is reported verified.
- If the `requires vmax > 0.0` clause were removed, the first postcondition would be unprovable for $vmax < 0$, and the tool would report a failing postcondition.

#### Loop Invariant Example

Computing a bounded integral of a constant-rate signal:

```dafny
method Accumulate(n: nat, step: int) returns (s: int)
  ensures s == n * step
{
  s := 0;
  var i := 0;
  while i < n
    invariant 0 <= i <= n
    invariant s == i * step
    decreases n - i
  {
    s := s + step;
    i := i + 1;
  }
}
```

The invariant $s = i \cdot step$ holds initially ($0 = 0$), is preserved by the body ($s + step = (i+1)\cdot step$), and on exit ($i = n$) implies the postcondition. The `decreases` clause supplies the variant $n - i$ for termination.

### Specification-Level Contracts

**Design by contract** attaches preconditions, postconditions, and class or module invariants to components. A component satisfies a contract $(A, G)$ (assume-guarantee) if it guarantees $G$ whenever its environment satisfies $A$. Contract-based reasoning composes:

$$\frac{C_1 \models (A_1, G_1) \quad C_2 \models (A_2, G_2) \quad G_1 \Rightarrow A_2 \quad G_2 \Rightarrow A_1}{C_1 \parallel C_2 \models (\text{compatible composition})}$$

A caveat: the circular form of assume-guarantee reasoning (each component relies on the other) is only sound under extra conditions (for example, inductive treatment of time steps or well-foundedness), so a tool's specific composition rule should be checked before use.

Contract languages include **ACSL** (C, used by Frama-C), **JML** (Java, used by KeY and OpenJML), **SPARK Ada contracts**, and Dafny's native `requires`/`ensures`/`invariant`.

### Verifying Transition Systems and Reactive Systems

For a transition system with initial predicate $Init$ and transition relation $Next$, a property $Inv$ is an **inductive invariant** when:

$$Init \Rightarrow Inv \qquad\qquad Inv \wedge Next \Rightarrow Inv'$$

where $Inv'$ is $Inv$ over the post-state. Proving safety $\mathbf{G}\,Safe$ amounts to finding an inductive $Inv$ with $Inv \Rightarrow Safe$. Often the desired safety property is **not** inductive by itself and must be *strengthened* with auxiliary invariants.

**Liveness** proofs use **ranking functions** and fairness. To prove $\mathbf{G}\,(p \rightarrow \mathbf{F}\,q)$, one exhibits a measure $r$ into a well-founded set that decreases while $q$ has not occurred, and one relies on fairness to guarantee that progress actions are eventually taken.

**Refinement** proves that a concrete model implements an abstract one through a **simulation relation** $R$:

$$\forall s_c,\, s_a.\ R(s_a, s_c) \wedge s_c \rightarrow s_c' \ \Longrightarrow\ \exists s_a'.\ s_a \rightarrow^{*} s_a' \wedge R(s_a', s_c')$$

Event-B and the B method build their methodology on this idea, while TLA+ (with TLAPS) and Isabelle or Coq frameworks support it as well.

### Deductive Verification of Hybrid and Cyber-Physical Systems

Hybrid systems mix discrete control decisions with continuous dynamics, so safety arguments need reasoning about differential equations without solving them.

#### Differential Dynamic Logic

**Differential dynamic logic ($d\mathcal{L}$)** has *hybrid programs* as modalities. The formula $[\alpha]\phi$ states that $\phi$ holds after *all* runs of hybrid program $\alpha$, and $\langle\alpha\rangle\phi$ states that it holds after *some* run. Hybrid program constructs include assignment $x := e$, nondeterministic assignment $x := *$, tests $?\,\psi$, sequential composition, nondeterministic choice $\cup$, repetition $\alpha^{*}$, and continuous evolution $\{x' = f(x) \ \&\ Q\}$ restricted to domain $Q$.

**Key proof rules:**

- **Loop invariant rule:** if $P \rightarrow J$, $J \rightarrow [\alpha]J$, and $J \rightarrow Q$ then $P \rightarrow [\alpha^{*}]Q$.
- **Differential invariants:** show that a predicate is preserved by the flow *without computing solutions*. For equational invariants, if $\dfrac{d}{dt}\,e = 0$ along $x' = f(x)$ (the Lie derivative of $e$ vanishes), then $e = c$ is invariant:

$$\frac{Q \vdash \mathcal{L}_f(e) = 0}{e = c \vdash [\,x' = f(x)\ \&\ Q\,]\ e = c}$$

- **Differential cut and differential ghost** rules let the prover add auxiliary facts and variables to make invariants provable.

**Example**

A simplified one-dimensional robot with position $x$, speed $v \ge 0$, braking deceleration $B > 0$, acceleration $A \ge 0$, control period $\varepsilon > 0$, and obstacle at distance limit $S$. Safety requires $x \le S$ always. A common template for the control loop is:

$$\text{ctrl} \ \equiv\ \big(a := -B\big) \ \cup\ \big(?\ \text{safeToAccelerate};\ a := A\big)$$



$$\text{plant} \ \equiv\ \{\,x' = v,\ v' = a,\ t' = 1\ \&\ v \ge 0 \wedge t \le \varepsilon\,\}$$



$$\text{Model}:\quad Inv \ \rightarrow\ \big[\,(t := 0;\ \text{ctrl};\ \text{plant})^{*}\,\big]\ x \le S$$

with the loop invariant

$$Inv \ \equiv\ v \ge 0 \ \wedge\ x + \frac{v^{2}}{2B} \le S$$

and the accelerate-guard chosen so that, even after accelerating for one period $\varepsilon$, the braking distance still fits before $S$. The expression $x + v^2/(2B)$ is the furthest position the robot reaches if it brakes immediately. Keeping it at most $S$ is the core safety argument. The full guard derivation, including the worst-case speed gained during $\varepsilon$, is part of the proof and is done inside the prover (for example KeYmaera X).

#### Other Approaches for Continuous and Hybrid Systems

- **Barrier certificates:** a function $B(x)$ with $B \le 0$ on the initial set, $B > 0$ on the unsafe set, and $\dot{B} \le 0$ on the boundary proves forward invariance of the safe set without computing trajectories.
- **Lyapunov functions:** a positive-definite $V$ with $\dot{V} < 0$ proves asymptotic stability. Search is commonly done via sum-of-squares programming, and the resulting certificate can then be checked formally.
- **Formalized real analysis** in Isabelle/HOL (for example Isabelle/HOL hybrid-systems libraries) and Coq (for example Coquelicot and interval arithmetic libraries) supports deeper mathematical arguments about ODEs.

[Inference] Barrier and Lyapunov certificates found numerically should be re-verified symbolically or with interval arithmetic before being trusted as proofs, since numerical optimizers can return near-feasible solutions.

### Major Tools and Ecosystem

| Tool | Logic / Approach | Typical Targets |
| --- | --- | --- |
| **Coq (Rocq)** | Calculus of Inductive Constructions | Verified compilers (CompCert), protocol and OS proofs, numerical analysis |
| **Isabelle/HOL** | Higher-order logic, structured proofs (Isar) | Kernels (seL4 proofs), hybrid systems, refinement |
| **Lean 4** | Dependent type theory | Mathematics libraries, verified software |
| **ACL2** | Computational logic on Common Lisp | Hardware and microcode verification, industrial use |
| **PVS** | Higher-order logic with predicate subtyping | Avionics and aerospace algorithms (NASA) |
| **KeYmaera X** | $d\mathcal{L}$ for hybrid programs | Collision avoidance, train and robot control safety |
| **Dafny** | Auto-active, Boogie and Z3 backend | Verified algorithms and services |
| **Why3** | Multi-prover platform with WhyML | Front end for Frama-C/WP and SPARK; proof dispatch to SMT solvers and Coq |
| **Frama-C (WP plugin)** | ACSL contracts on C | Embedded and control C code |
| **SPARK Ada** | Contracts, absence-of-runtime-error proofs | Safety-critical embedded systems |
| **VeriFast / Viper** | Separation-logic-based verification | Heap-manipulating and concurrent code |
| **TLAPS** | Proof system for TLA+ | Distributed and concurrent protocol proofs |
| **Rodin / Atelier B** | Event-B and B with proof obligations | Railway and transport control systems |

Industrial and research milestones include the **seL4** microkernel (functional correctness proven in Isabelle/HOL, with extended proofs for security properties), the **CompCert** C compiler (semantic preservation proven in Coq), and the use of the B method for automated metro control software. Tool versions, supported language subsets, and solver backends change between releases, so verify against current documentation before adoption.

### Separation Logic and Memory Reasoning

Robot software in C and C++ manipulates pointers, buffers, and shared sensor data. **Separation logic** extends Hoare logic with a *separating conjunction* $P * Q$, which asserts that $P$ and $Q$ hold for **disjoint** portions of memory. The central rule is the **frame rule**:

$$\frac{\{P\}\ C\ \{Q\}}{\{P * R\}\ C\ \{Q * R\}}\quad (\text{$C$ does not modify variables free in $R$})$$

It permits local reasoning: a proof about a code fragment's footprint remains valid in any larger context. **Concurrent separation logic** and its modern variants (for example Iris, built on Coq) extend this to shared-memory concurrency, ownership transfer, and lock-protected resources. This is relevant for multi-threaded control loops and lock-free queues between sensing and actuation threads.

### Proof Automation and Strategies

**Tactics** (in proof assistants) are procedures that transform proof goals, for example `induction`, `simp`, `auto`, `omega`/`lia`, `ring`, `field`. **Hammers** (for example Sledgehammer in Isabelle and CoqHammer in Coq) call external automated provers and reconstruct the result inside the trusted kernel.

**Practical proof strategies:**

- **Generalize before inducting.** Strengthen the induction hypothesis to a statement that is inductive.
- **Decompose into lemmas.** State small lemmas about data structures and arithmetic, and keep them reusable.
- **Choose representations that suit automation.** Use definitions that simplify well and avoid unnecessary case splits.
- **Use ghost state.** Add auxiliary (specification-only) variables that record history, so invariants can refer to it.
- **Separate modeling from proving.** Stabilize the specification before investing in long proofs, since spec changes invalidate proof work.
- **Debug failed VCs.** Look at the failing obligation, find which assumption is missing, and determine whether the code, the invariant, or the specification is wrong.

### Workflow for Deductive Verification

```mermaid
flowchart TD
    A["Informal requirements and hazards"] --> B["Formal specification: contracts, invariants, theorems"]
    B --> C["Formal model or annotated code"]
    C --> D["VC generation or proof goals"]
    D --> E{"Automatic discharge by SMT or decision procedure?"}
    E -->|"Yes"| H["Proof obligation closed"]
    E -->|"No"| F["Interactive proof: tactics, lemmas, invariant strengthening"]
    F --> G{"Proof succeeds?"}
    G -->|"Yes"| H
    G -->|"No: stuck goal reveals gap"| I["Diagnose: spec, invariant, or code defect"]
    I --> B
    H --> J{"All obligations closed?"}
    J -->|"No"| D
    J -->|"Yes"| K["Independent proof checking by kernel"]
    K --> L["Assurance evidence: proof artifacts, assumptions log"]
    L --> M["Link to runtime monitors, tests, and certification argument"]
```

**Key Points**

- A stuck proof is informative. It frequently exposes a missing precondition, a too-weak invariant, or a genuine bug.
- The **assumptions log** (environment model, axioms, unverified components, tool versions) is part of the assurance evidence, because the guarantee is conditional on it.
- Proofs at the model level do not automatically transfer to the implementation. Either generate code from the verified model, or verify the code directly against the same specification.

### Soundness Pitfalls and the Trusted Computing Base

The **trusted computing base (TCB)** is everything whose correctness the final guarantee depends on. Typical TCB elements and risks:

- **Specification correctness.** A proof of the *wrong* property is worthless. Validate specifications via sanity lemmas, test cases, and review.
- **Vacuity.** Contradictory assumptions (an unsatisfiable precondition) let anything be proved. Include a satisfiability check of assumptions.
- **Axioms.** Adding unproven axioms can introduce inconsistency. Prefer definitional extensions.
- **Tool and solver bugs.** SMT-based tools trust the solver. Proof assistants with small kernels reduce this risk, and some pipelines emit checkable proof certificates.
- **Semantic gap.** The verified model of C, floating-point, concurrency, or hardware may differ from reality (for example undefined behavior, compiler optimizations, memory models, timing).
- **Floating-point.** Real-number proofs do not automatically hold for IEEE 754 arithmetic. Use verified floating-point reasoning (for example Flocq in Coq, or Gappa) and explicit error bounds.
- **Environment assumptions.** Sensor accuracy, actuator limits, communication delays, and the behavior of humans are modeled assumptions. Their violation voids the guarantee.
- **Termination and partial correctness.** A partial-correctness proof says nothing about non-terminating control loops unless termination is proven separately.

### Comparison with Model Checking and Testing

| Aspect | Deductive Verification | Model Checking | Testing |
| --- | --- | --- | --- |
| State space | Infinite or parametric allowed | Finite or finitely abstracted | Sampled executions |
| Automation | Partial, needs invariants and lemmas | High (push-button) | High |
| Feedback on failure | Stuck proof goal | Concrete counterexample trace | Failing test case |
| Scalability limit | Human effort, proof maintenance | State explosion | Coverage and oracle quality |
| Guarantee | Universal, relative to model and TCB | Exhaustive within the model | Absence not proven |
| Best used for | Core algorithms, parametric protocols, hybrid safety | Finite protocols, control logic, early bug finding | Integration and system level |

These techniques complement each other. A common pattern is to model-check early to find bugs cheaply, prove the critical core deductively, and test the integrated system against the same specification.

### Case Study Pattern: Verified Controller in a Safety Architecture

A widely used robotics pattern is the **simplex (runtime assurance) architecture**: an unverified, high-performance *advanced controller* proposes actions, while a small, formally verified *safety controller* and a *decision module* guarantee safety.

- Deductive verification proves that the safety controller keeps the system inside a **safe invariant set** and that the decision module switches to it soon enough.
- The advanced controller (for example a learned policy) can remain unverified, because its commands are filtered or overridden when they could leave the verified safe region.
- **ModelPlex** (from the $d\mathcal{L}$ line of work) generates runtime monitors that check whether observed behavior conforms to the verified model, and it is designed to detect when the real system deviates from the model's assumptions.

The assurance argument is then: the model is proven safe (deductive proof), the monitor checks that reality matches the model (runtime verification), and a verified fallback reacts to violations.

**Conclusion**

Theorem proving and deductive verification provide the strongest form of assurance available for software and cyber-physical designs: machine-checked proofs that hold for all inputs, all parameter values, and all executions of a model. The practical skill lies in choosing the right logic and tool (auto-active verifiers for code-level contracts, proof assistants for deep mathematics, $d\mathcal{L}$ and KeYmaera X for hybrid dynamics), discovering strong inductive invariants and ranking functions, managing proof effort through lemmas and automation, and being explicit about the trusted computing base and modeling assumptions. Combined with model checking, testing, and runtime monitoring, deductive proofs form the core evidence in high-assurance robotics and automation systems.

**Related Topics**

- Hoare logic, weakest preconditions, and separation logic in depth
- Inductive invariant discovery and strengthening techniques (IC3/PDR, Houdini, template-based synthesis)
- SMT solving and decision procedures for verification conditions
- Differential dynamic logic and KeYmaera X proof techniques
- Barrier certificates, Lyapunov functions, and sum-of-squares verification
- Refinement-based development with Event-B and the B method
- Verified compilation, verified operating system kernels, and verified real-time schedulers
- Formal floating-point and numerical error analysis (Flocq, Gappa, interval arithmetic)
- Runtime assurance, simplex architectures, and monitor synthesis (ModelPlex)
- Assurance cases and certification evidence under IEC 61508, ISO 26262, and DO-178C/DO-333
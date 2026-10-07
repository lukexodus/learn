## Theorem Proving Tools (Coq, Isabelle/HOL, PVS)

### Overview

Interactive theorem proving (also called interactive proof assistance or mechanized proof) is the heavyweight formal verification technique in which an engineer constructs a fully machine-checked mathematical proof of a system's correctness properties, with a proof assistant tool mechanically verifying every logical inference step against a small, trusted proof-checking kernel. Coq, Isabelle/HOL, and PVS are three of the most established and industrially significant theorem provers, each built around a distinct underlying logic and proof methodology. Within V&V, theorem proving occupies the far end of the lightweight-to-heavyweight spectrum introduced under Lightweight versus Heavyweight Formal Methods: unlike model checking's largely automated exhaustive search, theorem proving typically requires substantial manual proof guidance, but in exchange offers verification of properties and systems — including infinite-state systems, mathematical algorithm correctness, and full program semantics — that exceed model checking's decidability and state-space-explosion boundaries entirely.

### Why Theorem Proving Exceeds Model Checking's Scope

**Key Points**

- Model checking (covered under Principles of Model Checking) is fundamentally limited to *finite* (or finitely-representable, as with UPPAAL's timed automata) state models — many real correctness properties concern *infinite* domains (arbitrary-length lists, unbounded integers, general mathematical algorithms parameterized over arbitrary input size) that cannot be directly encoded as a finite Kripke structure without either abstraction or an inherent loss of generality.
- Theorem proving instead operates directly over the full expressive power of a **higher-order logic** (or, for Coq, a dependently-typed constructive logic), allowing properties to be stated and proved for genuinely unbounded, universally quantified domains — "this sorting algorithm is correct for all possible input lists of any length" is directly provable via induction in a theorem prover, whereas model checking would require either bounding list length (losing generality) or an unavailable finite-state encoding.
- This expressive generality comes at the cost of **undecidability**: unlike model checking's algorithmic (if sometimes intractable) decision procedure, no general algorithm can automatically prove arbitrary higher-order logic theorems — proof construction inherently requires human insight and guidance for all but the most mechanically routine steps, connecting directly to the manual-proof-effort adoption barrier discussed under Formal Methods Adoption Challenges and Scalability.

```mermaid
graph TD
    A[Verification Technique Spectrum] --> B[Bounded Model Checking]
    A --> C[Full Model Checking]
    A --> D[Interactive Theorem Proving]
    B --> B1[Finite depth k, SAT/SMT-based, highly automated]
    C --> C1[Finite state space, exhaustive, largely automated]
    D --> D1[Unbounded/infinite domains, undecidable in general,<br/>substantial manual proof guidance required]
    D1 --> D2[Trusted kernel mechanically checks<br/>every human-guided proof step]
```

### The Small Trusted Kernel Principle

**Key Points**

- A defining architectural property shared by Coq, Isabelle, and (to a lesser historical extent) PVS is the **de Bruijn criterion**: the tool's core proof-checking kernel — the component responsible for mechanically verifying that each individual inference step is logically valid — is deliberately kept small and independently auditable, while higher-level proof automation, tactics, and decision procedures (which may be large, complex, and less trustworthy in isolation) are only trusted insofar as everything they produce is ultimately re-checked by this small kernel.
- This architecture means that even if a powerful automated tactic or an external SMT solver (many modern theorem provers integrate SMT solvers, as covered under SAT and SMT Solving Foundations, as proof-search assistance) makes an error or is itself buggy, the final proof is only accepted if the small trusted kernel independently verifies every resulting step — bugs in the *proof search* machinery cannot silently produce an unsound accepted proof, only failed proof attempts, which is a critical trust property distinguishing rigorous interactive theorem proving from less rigorously architected verification tools.

### Coq: Constructive Type Theory and Dependently-Typed Proofs

Coq, developed at INRIA, is built on the **Calculus of Inductive Constructions**, a dependently-typed constructive logic in which propositions and proofs are represented via the same underlying type-theoretic machinery as programs and their types — following the **Curry-Howard correspondence**, where a proof of a proposition is, formally, a program (term) of the corresponding type.

**Example — proving a simple property in Coq**:

```coq
Theorem plus_comm : forall n m : nat, n + m = m + n.
Proof.
  intros n m.
  induction n as [| n' IHn'].
  - simpl. rewrite <- plus_n_O. reflexivity.
  - simpl. rewrite IHn'. rewrite plus_n_Sm. reflexivity.
Qed.
```

**Key Points**

- Coq proofs are constructed interactively via **tactics** (`intros`, `induction`, `rewrite`, `reflexivity` above) — each tactic transforms the current proof goal into zero or more subgoals, and the proof is complete (`Qed`) only when no subgoals remain, with the kernel independently re-verifying the underlying proof term the tactics constructed.
- Because Coq's proofs are literally programs under Curry-Howard, Coq supports **program extraction**: automatically deriving executable code (in OCaml, Haskell, or Scheme) directly from a verified specification/proof, providing a direct implementation of the specification-to-implementation correctness chain discussed conceptually under Refinement and Stepwise Formal Development, but here achieved through extraction from a machine-checked proof rather than through discrete refinement steps.
- Coq is the tool underlying several landmark heavyweight formal verification achievements frequently cited as demonstrating industrial-scale theorem proving viability, most notably **CompCert**, a formally verified C compiler proven to correctly preserve program semantics through compilation — directly relevant to safety-critical software V&V, since it addresses compiler-introduced defects that no amount of source-level testing or verification (formal or otherwise) can detect.

### Isabelle/HOL: Higher-Order Logic and Structured Proof

Isabelle, particularly its dominant instantiation Isabelle/HOL (Higher-Order Logic), takes a somewhat different logical foundation — classical (non-constructive) higher-order logic — combined with a strong emphasis on proof automation and a distinctive structured proof language (**Isar**) designed for human readability.

**Example — a structured Isar proof in Isabelle/HOL**:

```isabelle
theorem plus_comm: "n + m = m + (n::nat)"
proof (induction n)
  case 0
  then show ?case by simp
next
  case (Suc n)
  then show ?case by simp
qed
```

**Key Points**

- The Isar structured proof language is deliberately designed to read closer to a natural mathematical proof narrative than Coq's more tactic-script-oriented style, an explicit design goal aimed at making proofs more maintainable and reviewable by humans, not merely machine-checkable — directly relevant to the proof-maintenance cost concern raised under Formal Methods Adoption Challenges and Scalability.
- Isabelle integrates powerful automated proof search tools, notably **Sledgehammer**, which translates a proof goal into a form dispatchable to external automated theorem provers and SMT solvers (directly connecting to SAT and SMT Solving Foundations), attempts to discharge the goal automatically, and if successful, reconstructs the result as a kernel-checked Isabelle proof — this significantly reduces manual proof burden for goals within automated solvers' reach, while preserving the trusted-kernel soundness guarantee for the final accepted proof.
- Isabelle/HOL underlies **seL4**, the formally verified microkernel (referenced under Formal Methods in Safety-Critical Standards in connection with Common Criteria EAL7), whose functional correctness — that the compiled binary code correctly implements its abstract specification — was established through one of the largest machine-checked proof efforts undertaken to date, frequently cited alongside CompCert as demonstrating that full heavyweight theorem-proving-based verification is achievable for real, deployed systems of meaningful scale and complexity.

### PVS: Specification and Verification System

PVS (Prototype Verification System), developed at SRI International, combines a higher-order logic specification language with an integrated theorem prover and a particular design emphasis on strong **decision procedures** for specific theories (arithmetic, and others) to maximize automation for common proof obligation patterns, alongside a distinctive type system supporting **predicate subtypes** (types refined by a constraining predicate, generating automatically-discharged type-correctness proof obligations as a side effect of ordinary type-checking).

**Key Points**

- PVS's predicate subtyping mechanism means that many correctness properties that would require explicit proof obligations in Coq or Isabelle (e.g., "this array index is always within bounds") can instead be encoded directly in the type system, with PVS automatically generating and often automatically discharging the corresponding **Type-Correctness Conditions (TCCs)** during ordinary type-checking — this tight integration of specification-level constraints with the type system is a distinctive PVS design philosophy relative to Coq/Isabelle's more separated specification-then-proof structure.
- PVS has notable historical adoption in aerospace and safety-critical verification contexts (NASA, and avionics-adjacent formal verification work connecting to the DO-333 formal methods supplement discussed under Formal Methods in Safety-Critical Standards), reflecting a design orientation specifically toward practical engineering verification tasks rather than pure mathematics formalization, distinguishing its typical use profile somewhat from Coq's broader adoption in programming-language-theory and compiler-verification research contexts.

### Comparative Summary

| Aspect | Coq | Isabelle/HOL | PVS |
| --- | --- | --- | --- |
| Logic foundation | Constructive (Calculus of Inductive Constructions) | Classical Higher-Order Logic | Higher-Order Logic with predicate subtyping |
| Proof style | Tactic scripts | Structured Isar proofs + tactics | Interactive proof commands + strong automation |
| Distinctive strength | Curry-Howard program extraction | Sledgehammer automation, proof readability | Automated TCC discharge via predicate subtypes |
| Landmark verification | CompCert (verified C compiler) | seL4 (verified microkernel) | Aerospace/avionics formal verification (NASA-adjacent) |
| Typical adoption domain | Programming languages, compiler verification | Systems verification, security | Aerospace, safety-critical engineering |

### Theorem Proving's Position in the V&V Toolkit

**Key Points**

- Given the substantial manual proof effort theorem proving requires, its practical V&V application — consistent with the scoped-application pattern established under Formal Methods Adoption Challenges and Scalability — is reserved for the narrowest, highest-consequence verification targets: compiler/toolchain correctness (CompCert), operating-system-kernel-level security and isolation properties (seL4), and cryptographic protocol/algorithm correctness, rather than applied broadly across typical application-level software.
- Theorem proving and model checking are complementary rather than competing techniques within a comprehensive formal V&V strategy: model checking excels at exhaustive verification of finite-state reactive/concurrent behavior (as covered under Principles of Model Checking and Model Checking Tools), while theorem proving excels at verifying properties over unbounded/infinite domains and full program semantics that model checking cannot directly encode — some modern verification efforts combine both, using model checking for finite-state subsystem verification and theorem proving for the surrounding infinite-domain correctness argument.
- [Inference] Given theorem proving's position at the extreme heavyweight end of the spectrum discussed under Lightweight versus Heavyweight Formal Methods, its relevance to typical robotics V&V is likely concentrated on the same narrow, highest-criticality targets as in other domains — verified compilers/toolchains used to build robotic control software, or formally verified cryptographic/security components within a robotic system's communication stack — rather than direct application to robot behavior or control logic itself, though this characterization reflects the general adoption pattern rather than a documented robotics-specific survey.

### Common Pitfalls

- Attempting interactive theorem proving without accounting for the substantial manual proof effort and specialized expertise required, underestimating project timeline and cost relative to the more automated model checking or SMT-based static verification techniques covered elsewhere in this chapter
- Treating automated proof-search assistance (Sledgehammer, integrated SMT solvers) as eliminating the need for proof expertise entirely — automation significantly reduces but does not eliminate manual guidance for the harder or more novel proof obligations in a nontrivial verification effort
- Conflating a theorem prover's constructive vs. classical logical foundation as a purely academic distinction — the choice affects what proof techniques are directly available (e.g., certain classical proof-by-contradiction patterns are not directly constructive) and can meaningfully affect proof engineering strategy
- Assuming a theorem-proving-verified result about an abstract specification automatically extends to the actual deployed system without a corresponding refinement or extraction argument (as covered under Refinement and Stepwise Formal Development) connecting the proved specification to the real implementation

### Related Topics

- Principles of Model Checking
- Formal Methods Adoption Challenges and Scalability
- Lightweight versus Heavyweight Formal Methods
- Refinement and Stepwise Formal Development
- SAT and SMT Solving Foundations
- Formal Methods in Safety-Critical Standards
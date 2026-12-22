## Theorem Proving Fundamentals (Coq, Isabelle, Lean)


### Overview

Interactive theorem proving (ITP) uses a **proof assistant** to construct machine-checked proofs that a program or system satisfies a specification for **all** inputs, not only the finite instances covered by testing or model checking. The human supplies the proof strategy, and a small trusted **kernel** checks every inference step. If the kernel accepts the proof, the theorem holds relative to the logic's axioms and the correctness of the kernel.

Three systems dominate the field:

| System | Logical foundation | Proof style | Notable verified artifacts |
| --- | --- | --- | --- |
| **Coq** (renamed **Rocq** in recent releases) | Calculus of (Co)Inductive Constructions, a dependent type theory | Tactic scripts operating on goals | CompCert (verified C compiler), CertiKOS, Verified Software Toolchain |
| **Isabelle/HOL** | Higher-order logic on a generic metalogic (Isabelle/Pure) | Structured proofs in the Isar language plus automation (Sledgehammer) | seL4 microkernel functional correctness proofs, Archive of Formal Proofs |
| **Lean 4** | Dependent type theory (CIC variant) with a built-in functional programming language | Tactic blocks and term-mode proofs | Mathlib (formalized mathematics), AWS Cedar authorization policy verification |

**Key Points**

- A proof is a **program**: under the Curry–Howard correspondence, propositions are types and proofs are terms inhabiting those types. The kernel only type-checks terms.
- Proof assistants differ in logic and workflow, but share the same core loop: state a goal, apply tactics to reduce it to simpler goals, and close all goals so the kernel can check the resulting proof term.
- The verified claim is only as meaningful as the **specification**. A proof that code meets a wrong or too-weak specification is a valid proof of the wrong thing.
- Proof effort is large. Published verification projects commonly report proof-to-code ratios of several to one or more, and the figure depends on the domain and tooling [Unverified].
- Mechanized proofs complement, and do not replace, testing, model checking, and runtime monitoring. They fit best for small, critical, stable components such as kernels, protocols, controllers, and compilers.

### Foundations

#### Propositions as types

The **Curry–Howard correspondence** links logic and computation:

| Logic | Type theory |
| --- | --- |
| Proposition $P$ | Type $P$ |
| Proof of $P$ | Term $p : P$ |
| $P\to Q$ (implication) | Function type $P\to Q$ |
| $P\wedge Q$ | Product (pair) type |
| $P\vee Q$ | Sum type |
| $\forall x:A.\,P(x)$ | Dependent function type $\Pi x:A.\,P(x)$ |
| $\exists x:A.\,P(x)$ | Dependent pair type $\Sigma x:A.\,P(x)$ |
| $\bot$ (falsehood) | Empty type (no constructors) |

Under this reading, checking a proof is type checking: the kernel verifies that a term has the stated type.

#### Judgments, contexts, and goals

A proof state consists of a **context** $\Gamma$ (hypotheses and local definitions) and a **goal** (the proposition still to be proved), written $\Gamma\vdash G$. A tactic transforms one goal into zero or more subgoals. Closing every subgoal completes the proof.

The inference rule for implication introduction is typical:

$$\frac{\Gamma,\ P\vdash Q}{\Gamma\vdash P\to Q}\ (\to\text{-intro})$$

and elimination (modus ponens) is:

$$\frac{\Gamma\vdash P\to Q\qquad\Gamma\vdash P}{\Gamma\vdash Q}\ (\to\text{-elim})$$

#### Inductive types and induction

Data and many relations are defined as **inductive types**, given by constructors. The natural numbers have constructors $0$ and $S$. The induction principle is generated automatically:

$$\frac{P(0)\qquad\forall n.\ P(n)\to P(S\,n)}{\forall n.\ P(n)}$$

Inductive **predicates** (for example, "this state is reachable") define properties through derivation rules, which supports case analysis (`inversion`) and induction over derivations. These are the main tools for reasoning about state machines and operational semantics.

#### Trusted computing base

| Component | Role | Trust implication |
| --- | --- | --- |
| Kernel | Type-checks final proof terms | Small and heavily scrutinized. Soundness of the whole development rests on it |
| Axioms | Extra assumptions (for example, classical logic, functional extensionality) | Every axiom a proof depends on enlarges the trusted base. Inspect with `Print Assumptions` (Coq) or `#print axioms` (Lean) |
| Tactics and automation | Search for proofs | Untrusted. Their output is re-checked by the kernel |
| Extraction or code generation | Converts verified definitions to executable code | Adds the compiler and runtime to the trust base |
| Specification | Defines what "correct" means | Not checked by the kernel. Requires human review |

This is the **de Bruijn criterion**: even a very large automated proof effort reduces to checking by a small kernel.

```mermaid
flowchart TD
    REQ["Informal requirement"] --> SPEC["Formal specification in the prover's logic"]
    REQ --> MODEL["Mathematical model of the system"]
    SPEC --> STATE["State theorem: model satisfies spec"]
    MODEL --> STATE
    STATE --> TAC["Interactive proof: tactics, lemmas, automation"]
    TAC --> TERM["Proof term or proof object"]
    TERM --> KERNEL{"Kernel check"}
    KERNEL -->|"Accepted"| THM["Theorem established relative to axioms and kernel"]
    KERNEL -->|"Rejected"| TAC
    THM --> EXTRACT["Extraction or refinement to executable code"]
    THM --> AUDIT["Audit: axioms, spec review, model-to-reality gap"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img">
<title>Proof Assistant Architecture (svg_diagram)</title>
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Proof Assistant Architecture (svg_diagram)</text>
<rect x="30" y="60" width="180" height="80" rx="8" fill="#fff4e0" stroke="#ff7f0e" stroke-width="1.5" />
<text x="120" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">User and IDE</text>
<text x="120" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">goals, tactics, lemmas</text>
<rect x="260" y="60" width="180" height="80" rx="8" fill="#fff4e0" stroke="#ff7f0e" stroke-width="1.5" />
<text x="350" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Elaborator and tactics</text>
<text x="350" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">untrusted, produces terms</text>
<rect x="490" y="60" width="180" height="80" rx="8" fill="#e6f6e6" stroke="#2ca02c" stroke-width="1.5" />
<text x="580" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Kernel</text>
<text x="580" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">small, trusted type checker</text>
<rect x="260" y="190" width="180" height="70" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="350" y="218" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Libraries</text>
<text x="350" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">definitions, lemmas, automation</text>
<line x1="210" y1="100" x2="258" y2="100" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="440" y1="100" x2="488" y2="100" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="350" y1="190" x2="350" y2="142" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<path d="M580,140 L580,170 L120,170 L120,142" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#a1)" />
<text x="350" y="166" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">accept or reject feedback</text>
</svg>

### Coq (Rocq)

Coq is based on the **Calculus of Inductive Constructions**. Its specification language, **Gallina**, defines types, functions, and propositions. Proofs are written in the **Ltac** tactic language (or newer Ltac2 and SSReflect). Recent releases have renamed the system to **Rocq**, and some command-line tool names and standard-library paths changed with that rename, so check your installed version [Unverified].

#### Essentials

| Construct | Purpose |
| --- | --- |
| `Inductive`, `Definition`, `Fixpoint` | Define data types, values, and structurally recursive functions |
| `Theorem`, `Lemma` ... `Proof.` ... `Qed.` | State and prove. `Qed` makes the theorem opaque, and `Defined` keeps it transparent |
| `intros`, `apply`, `exact` | Introduce hypotheses, apply a lemma, supply a term |
| `induction`, `destruct`, `inversion` | Induction, case analysis, and inversion on inductive hypotheses |
| `simpl`, `unfold`, `rewrite` | Computation, definition unfolding, equational rewriting |
| `reflexivity`, `assumption`, `lia`, `auto`, `congruence` | Closers and decision procedures |
| `Print Assumptions` | List the axioms a theorem depends on |
| `Extraction` | Generate OCaml, Haskell, or Scheme from definitions |

#### Example: list reversal is an involution

```coq
Require Import List.
Import ListNotations.

Fixpoint app' {A} (l1 l2 : list A) : list A :=
  match l1 with
| [] => l2
| x :: xs => x :: app' xs l2
  end.

Fixpoint rev' {A} (l : list A) : list A :=
  match l with
| [] => []
| x :: xs => app' (rev' xs) [x]
  end.

Lemma app'_nil_r : forall A (l : list A), app' l [] = l.
Proof.
  intros A l. induction l as [| x xs IH].
  - reflexivity.
  - simpl. rewrite IH. reflexivity.
Qed.

Lemma app'_assoc : forall A (a b c : list A),
  app' (app' a b) c = app' a (app' b c).
Proof.
  intros A a b c. induction a as [| x xs IH].
  - reflexivity.
  - simpl. rewrite IH. reflexivity.
Qed.

Lemma rev'_app' : forall A (a b : list A),
  rev' (app' a b) = app' (rev' b) (rev' a).
Proof.
  intros A a b. induction a as [| x xs IH].
  - simpl. rewrite app'_nil_r. reflexivity.
  - simpl. rewrite IH. rewrite app'_assoc. reflexivity.
Qed.

Theorem rev'_involutive : forall A (l : list A), rev' (rev' l) = l.
Proof.
  intros A l. induction l as [| x xs IH].
  - reflexivity.
  - simpl. rewrite rev'_app'. simpl. rewrite IH. reflexivity.
Qed.
```

**Output**

After each `Qed.`, Coq reports the lemma or theorem as defined. Interactively, the proof state before `induction l` is:



```
A : Type
l : list A
============================
rev' (rev' l) = l
```

The context sits above the double line and the goal below it. Each tactic transforms this display until no goals remain.

**Why the helper lemmas are needed.** A direct induction on `rev' (rev' l)` produces a goal `rev' (app' (rev' xs) [x]) = x :: xs`, which cannot be simplified without knowing how `rev'` interacts with `app'`. Discovering and proving such auxiliary lemmas is the central skill in interactive proving.

#### Example: verifying a safety invariant of a robot controller

A state machine models a robot with a speed limit that depends on its mode. The inductive predicate `reachable` captures all executions, and the proof shows that a speed bound holds in every reachable state.

```coq
Require Import Arith Lia.

Inductive mode := Idle | Moving | Fault.

Record state := mk { m : mode; speed : nat }.

Definition v_max := 10.

Inductive step : state -> state -> Prop :=
| start  : forall s, m s = Idle ->
      step s (mk Moving 1)
| accel  : forall s, m s = Moving -> speed s < v_max ->
      step s (mk Moving (S (speed s)))
| halt   : forall s, m s = Moving ->
      step s (mk Idle 0)
| estop  : forall s,
      step s (mk Fault 0).

Inductive reachable : state -> Prop :=
| r_init : reachable (mk Idle 0)
| r_step : forall s s', reachable s -> step s s' -> reachable s'.

(* Invariant: speed never exceeds v_max, and Fault/Idle imply speed = 0 *)
Definition inv (s : state) : Prop :=
  speed s <= v_max /\ (m s <> Moving -> speed s = 0).

Lemma inv_init : inv (mk Idle 0).
Proof. unfold inv, v_max. simpl. split; [lia | intros _; reflexivity]. Qed.

Lemma inv_step : forall s s', inv s -> step s s' -> inv s'.
Proof.
  intros s s' [Hle Hz] Hstep.
  unfold inv, v_max in *.
  inversion Hstep; subst; simpl in *.
  - split; [lia | intros H; exfalso; apply H; reflexivity].
  - split; [lia | intros H; exfalso; apply H; reflexivity].
  - split; [lia | intros _; reflexivity].
  - split; [lia | intros _; reflexivity].
Qed.

Theorem safety : forall s, reachable s -> speed s <= v_max.
Proof.
  intros s Hr.
  assert (Hinv : inv s).
  { induction Hr as [| s0 s1 Hr0 IH Hst].
    - apply inv_init.
    - eapply inv_step; eauto. }
  destruct Hinv as [Hle _]. exact Hle.
Qed.
```

The proof follows the standard **inductive-invariant** method:

1. Show the invariant holds initially (`inv_init`).
2. Show every transition preserves it (`inv_step`).
3. Conclude it holds in every reachable state by induction on the derivation of `reachable`.

The invariant is stronger than the target property, because the claim `speed s <= v_max` alone is not preserved by every step without the extra conjunct. Finding the right strengthening is the main creative step in invariant proofs. Exact tactic behavior (for example, how `inversion` names variables or how `lia` handles unfolded constants) can vary between Coq/Rocq versions, so treat the script as illustrative and adjust to your version [Unverified].

#### Extraction

`Extraction` converts verified Gallina functions to OCaml, Haskell, or Scheme:

```coq
Require Extraction.
Extraction Language OCaml.
Extraction "controller.ml" rev'.
```

The extracted program inherits the proof's guarantees only if the extraction mechanism, the compiler, and the runtime behave as assumed. They lie outside the kernel's trust boundary.

### Isabelle/HOL

Isabelle is a **generic proof assistant**: a small metalogic (Isabelle/Pure) hosts object logics, of which **HOL** (higher-order logic) is the most used. Proofs are written in **Isar**, a structured, readable proof language, with heavy use of automation. Isabelle's HOL is **classical** and based on simple type theory with polymorphism and type classes, not dependent types.

#### Essentials

| Construct | Purpose |
| --- | --- |
| `datatype`, `fun`, `primrec`, `definition` | Define types and functions (`fun` can prove termination automatically) |
| `inductive` | Define inductive predicates with generated introduction, elimination, and induction rules |
| `lemma`, `theorem` ... `by` / `proof ... qed` | State and prove |
| `apply` scripts versus **Isar** | Low-level tactic scripts versus structured proofs with `assume`, `show`, `have`, `then`, `from`, `obtain` |
| `simp`, `auto`, `blast`, `force`, `arith`, `metis` | Simplifier, classical reasoner, arithmetic, and resolution-based automation |
| **Sledgehammer** | Calls external provers (E, Vampire, Z3, and others) to find proofs and reconstructs them for the kernel |
| **Nitpick**, **Quickcheck** | Counterexample finders that detect false conjectures before time is wasted on proofs |
| `code_gen` / export | Generates SML, OCaml, Haskell, or Scala from definitions |

#### Example: list reversal is an involution

```isabelle
theory ListRev
  imports Main
begin

fun app' :: "'a list ⇒ 'a list ⇒ 'a list" where
  "app' [] ys = ys"
| "app' (x # xs) ys = x # app' xs ys"

fun rev' :: "'a list ⇒ 'a list" where
  "rev' [] = []"
| "rev' (x # xs) = app' (rev' xs) [x]"

lemma app'_nil_r [simp]: "app' xs [] = xs"
  by (induction xs) auto

lemma app'_assoc [simp]: "app' (app' xs ys) zs = app' xs (app' ys zs)"
  by (induction xs) auto

lemma rev'_app' [simp]: "rev' (app' xs ys) = app' (rev' ys) (rev' xs)"
  by (induction xs) auto

theorem rev'_rev' [simp]: "rev' (rev' xs) = xs"
  by (induction xs) auto

end
```

Marking the helper lemmas with `[simp]` registers them as rewrite rules, so later automation applies them without being told. This **lemma-then-simp** workflow is the idiomatic way to build up automation in a development.

#### Example: a structured Isar proof

```isabelle
lemma "∀x. P x ⟶ Q x ⟹ (∃x. P x) ⟶ (∃x. Q x)"
proof
  assume imp: "∀x. P x ⟶ Q x"
  assume ex: "∃x. P x"
  from ex obtain a where pa: "P a" by blast
  from imp pa have "Q a" by blast
  then show "∃x. Q x" by blast
qed
```

Isar proofs read like mathematical arguments: each `have` and `show` states an intermediate fact, so the proof remains understandable and tends to survive library changes better than `apply`-style scripts [Inference].

#### Example: invariant proof for a state machine

```isabelle
datatype mode = Idle | Moving | Fault

record state =
  mde :: mode
  spd :: nat

definition v_max :: nat where "v_max = 10"

inductive step :: "state ⇒ state ⇒ bool" where
  start: "mde s = Idle ⟹ step s ⦇mde = Moving, spd = 1⦈"
| accel: "⟦mde s = Moving; spd s < v_max⟧ ⟹ step s ⦇mde = Moving, spd = Suc (spd s)⦈"
| halt:  "mde s = Moving ⟹ step s ⦇mde = Idle, spd = 0⦈"
| estop: "step s ⦇mde = Fault, spd = 0⦈"

inductive reachable :: "state ⇒ bool" where
  init: "reachable ⦇mde = Idle, spd = 0⦈"
| next: "⟦reachable s; step s s'⟧ ⟹ reachable s'"

definition inv :: "state ⇒ bool" where
  "inv s ⟷ spd s ≤ v_max ∧ (mde s ≠ Moving ⟶ spd s = 0)"

lemma inv_step: "⟦inv s; step s s'⟧ ⟹ inv s'"
  unfolding inv_def v_max_def by (induction rule: step.induct) auto

theorem safety: "reachable s ⟹ spd s ≤ v_max"
proof -
  assume "reachable s"
  hence "inv s"
    by (induction rule: reachable.induct) (auto simp: inv_def v_max_def intro: inv_step)
  thus ?thesis unfolding inv_def by simp
qed
```

The structure mirrors the Coq version. The proof outline is identical (initial case, preservation, induction on reachability), while the automation (`auto`) handles most of the arithmetic and case analysis. The exact `auto` and `simp` invocations that succeed depend on the Isabelle version and may need adjustment [Unverified].

#### Notable strengths

- **Sledgehammer** lets many goals be discharged by one click, and the resulting proof is checked by Isabelle's kernel, so the external provers are not trusted.
- The **Archive of Formal Proofs (AFP)** is a large, peer-reviewed, version-synchronized library of developments.
- **Isabelle/jEdit** and the **Isabelle/VSCode** integration provide continuous, parallel checking of the document.
- Large systems verification, such as the seL4 microkernel proofs, used Isabelle/HOL and refinement across several abstraction levels.

### Lean 4

Lean 4 is both a **proof assistant** and a **general-purpose functional programming language**. Programs and proofs live in the same language, so a function and its correctness theorem can sit side by side and be compiled to efficient native code. Its logic is a dependent type theory similar to CIC, with a **Prop** universe of proof-irrelevant propositions, quotients, and (optionally) classical axioms.

#### Essentials

| Construct | Purpose |
| --- | --- |
| `def`, `structure`, `inductive`, `instance` | Define functions, records, inductive types, type-class instances |
| `theorem`, `lemma` (Mathlib), `example` | State and prove. `example` is anonymous |
| `by` | Enter tactic mode |
| `intro`, `apply`, `exact`, `rw`, `simp`, `cases`, `induction`, `omega`, `decide`, `simp_all`, `aesop` | Common tactics. `omega` handles linear arithmetic over `Nat`/`Int` |
| `sorry` | Placeholder admitting a goal. It makes the theorem unsound for trust purposes, so scan for it |
| `#eval`, `#check`, `#print axioms` | Evaluate, show a type, list axioms used |
| `lake` | Build tool and package manager (`lakefile.lean` or `lakefile.toml`) |
| **Mathlib** | Large community library for mathematics and general-purpose lemmas |

Lean's **term mode** (writing proof terms directly) and **tactic mode** (`by ...`) can be mixed freely.

#### Example: list reversal is an involution

```lean
namespace Demo

def app' {α : Type} : List α → List α → List α
| [],      ys => ys
| x :: xs, ys => x :: app' xs ys

def rev' {α : Type} : List α → List α
| []      => []
| x :: xs => app' (rev' xs) [x]

theorem app'_nil_r {α : Type} (l : List α) : app' l [] = l := by
  induction l with
| nil => rfl
| cons x xs ih => simp [app', ih]

theorem app'_assoc {α : Type} (a b c : List α) :
    app' (app' a b) c = app' a (app' b c) := by
  induction a with
| nil => rfl
| cons x xs ih => simp [app', ih]

theorem rev'_app' {α : Type} (a b : List α) :
    rev' (app' a b) = app' (rev' b) (rev' a) := by
  induction a with
| nil => simp [app', rev', app'_nil_r]
| cons x xs ih => simp [app', rev', ih, app'_assoc]

theorem rev'_rev' {α : Type} (l : List α) : rev' (rev' l) = l := by
  induction l with
| nil => rfl
| cons x xs ih => simp [rev', rev'_app', ih, app']

end Demo

#print axioms Demo.rev'_rev'
```

**Output**

For this development `#print axioms` typically reports that the theorem depends on no axioms, or on a small standard set such as `propext` if `simp` used it. The exact list depends on the Lean version and the lemmas `simp` selects [Unverified]. The point is to always inspect it.

#### Example: programs and proofs together

Lean's integration of computation and proof is useful for verified control logic:

```lean
def vMax : Nat := 10

/-- One control step: accelerate, but never beyond vMax. -/
def accel (v : Nat) : Nat :=
  if v < vMax then v + 1 else v

theorem accel_le (v : Nat) (h : v ≤ vMax) : accel v ≤ vMax := by
  unfold accel
  split <;> omega

#eval accel 9    -- 10
#eval accel 10   -- 10
```

The same `accel` function is executed by `#eval` and used in the theorem `accel_le`, so there is no separate model to keep in sync with an implementation, provided the function itself is what runs on the robot. This is a notable advantage over proof-then-extract workflows [Inference]. The `omega` tactic discharges the arithmetic obligations after `split` creates the two branches. If your Lean version rejects `unfold accel` followed by `split`, `simp only [accel]` or `by_cases` are common alternatives.

#### Example: inductive invariant in Lean

```lean
inductive Mode | idle | moving | fault

structure State where
  mode : Mode
  speed : Nat

inductive Step : State → State → Prop
| start (s : State) : s.mode = .idle → Step s ⟨.moving, 1⟩
| accel (s : State) : s.mode = .moving → s.speed < vMax →
      Step s ⟨.moving, s.speed + 1⟩
| halt  (s : State) : s.mode = .moving → Step s ⟨.idle, 0⟩
| estop (s : State) : Step s ⟨.fault, 0⟩

inductive Reachable : State → Prop
| init : Reachable ⟨.idle, 0⟩
| step {s s' : State} : Reachable s → Step s s' → Reachable s'

def Inv (s : State) : Prop :=
  s.speed ≤ vMax ∧ (s.mode ≠ .moving → s.speed = 0)

theorem inv_step {s s' : State} (hi : Inv s) (hs : Step s s') : Inv s' := by
  unfold Inv at *
  cases hs <;> simp_all [vMax] <;> omega

theorem safety {s : State} (h : Reachable s) : s.speed ≤ vMax := by
  have : Inv s := by
    induction h with
| init => simp [Inv, vMax]
| step _ hs ih => exact inv_step ih hs
  exact this.1
```

Tactic combinations like `simp_all` followed by `omega` frequently need adjustment when Lean or Mathlib versions change, because simplification sets evolve [Unverified]. The structure of the argument (invariant, preservation, induction on reachability) is stable across versions.

#### Project setup

```bash
# Install the toolchain manager, then create a project
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh
lake new robot_proofs          # add "math" template if Mathlib is needed
cd robot_proofs
lake build
```

`lake` pins the Lean version through a `lean-toolchain` file, which keeps proofs reproducible. Pin the Mathlib revision as well, since lemma names and simp sets change often.

### Proof Techniques Common to All Three

| Technique | Purpose | Coq | Isabelle | Lean |
| --- | --- | --- | --- | --- |
| Structural induction | Prove properties of recursive data and functions | `induction` | `induction` | `induction` |
| Rule induction | Induct over derivations of inductive predicates | `induction` on the predicate | `induction rule: P.induct` | `induction h` |
| Case analysis | Split on constructors or hypotheses | `destruct`, `inversion` | `cases`, `case_tac` | `cases`, `rcases` |
| Equational rewriting | Replace equal terms | `rewrite` | `simp`, `subst` | `rw`, `simp` |
| Arithmetic decision procedures | Discharge linear arithmetic | `lia` | `arith`, `linarith` | `omega`, `linarith` |
| Heavy automation | Search for proofs | `auto`, `eauto`, `congruence` | `auto`, `blast`, Sledgehammer | `simp_all`, `aesop`, `grind` |
| Generalization | Strengthen the induction hypothesis | `generalize dependent` | `arbitrary:` | `generalizing` |
| Strengthening an invariant | Make a property inductive | Add conjuncts | Add conjuncts | Add conjuncts |

#### The inductive invariant method

For safety properties of transition systems $(I,T)$:

$$\frac{I(s)\Rightarrow Inv(s)\qquad Inv(s)\wedge T(s,s')\Rightarrow Inv(s')\qquad Inv(s)\Rightarrow P(s)}{\text{every reachable state satisfies }P}$$

This rule underlies most system-level proofs, and it is also the form of the obligations that model checkers like IC3 discharge automatically. Theorem provers handle unbounded state and parameterized systems, where model checkers are limited to finite instances.

#### Refinement

Large developments are proved by **refinement**: a concrete implementation model is related to a simpler abstract specification by a simulation relation $R$ such that:

$$\forall c,c',a.\ R(c,a)\wedge c\to c'\ \Rightarrow\ \exists a'.\ a\to^{*}a'\wedge R(c',a')$$

Properties proved at the abstract level then transfer to the implementation. This is how seL4 (Isabelle/HOL) and CompCert (Coq) manage their size. Each layer is proved against its neighbor.

### Comparison and Selection

| Criterion | Coq / Rocq | Isabelle/HOL | Lean 4 |
| --- | --- | --- | --- |
| Logic | Dependent type theory (CIC), constructive by default | Classical HOL, simple types | Dependent type theory, classical axioms available |
| Proof style | Tactic scripts (Ltac, Ltac2, SSReflect) | Isar structured proofs plus `apply` scripts | Tactic blocks and terms |
| Automation | `auto`, `lia`, `congruence`, plugins (for example CoqHammer) | Strongest general automation: Sledgehammer, Nitpick, Quickcheck | `simp`, `omega`, `aesop`, `grind`, growing |
| Programming | Gallina plus extraction | Code generation | Native: same language for code and proofs |
| Libraries | Mathematical Components, Software Foundations, VST, Iris | Archive of Formal Proofs | Mathlib, Std/Batteries |
| Tooling | VsCoq, Proof General, CoqIDE | Isabelle/jEdit, Isabelle/VSCode | VS Code extension, `lake` |
| Typical use | Verified compilers, program logics, PL metatheory | OS kernels, protocols, large refinement chains | Mathematics, verified software, authorization and cloud policies |
| Learning curve | Steep, with excellent teaching material | Gentler for classical logic, with Isar to learn | Moderate, rapidly growing community |

#### Mapping to robotics and automation

| Verification question | Suggested approach |
| --- | --- |
| Does a motion-control law keep joint velocity within limits for all inputs? | Prove an inductive invariant over a state-machine or discrete-time model (any of the three) |
| Is a kinematics or geometry library mathematically correct? | Lean with Mathlib, or Coq with Mathematical Components |
| Is an RTOS or scheduler kernel free of memory-safety violations? | Isabelle/HOL (seL4-style) or Coq |
| Does a safety-critical C controller match its specification? | Coq with VST or Frama-C-style deductive verification, using the prover for obligations |
| Does a fleet-coordination protocol preserve safety for any number of robots? | Parameterized proof in Coq, Isabelle, or Lean, since model checking only covers fixed sizes |
| Is a policy engine's authorization logic correct? | Lean 4, where the implementation and proof share one language |

#### Common pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Specification too weak or wrong | A true theorem that does not capture the requirement | Review the spec independently, prove sanity lemmas (non-triviality, expected behaviors), and test the model against examples |
| Using `sorry` or `Admitted` | Unproved obligations pass silently | Fail CI if these appear, and run `#print axioms` or `Print Assumptions` |
| Unneeded axioms | Weaker trust guarantee, risk of inconsistency | Prefer axiom-free proofs and justify any axiom |
| Model-reality gap | Proofs about an idealized model do not cover sensors, timing, hardware faults | Document the modeling assumptions, and complement with testing and runtime monitoring |
| Brittle automation | Proofs break on version upgrades | Pin versions, prefer structured proofs, use small robust lemmas |
| Proving the wrong induction hypothesis | The induction gets stuck | Generalize variables and strengthen the invariant |
| Trusting extraction or compilation | The executable may differ from the verified model | Treat the toolchain as part of the trusted base and test the compiled artifact |
| Underestimating effort | Schedule overruns | Scope to a small critical core, and budget for specification and maintenance as well as proofs |

### Engineering Practice

1. **Scope narrowly.** Verify the smallest component whose failure is unacceptable, such as a safety monitor, an arbitration protocol, or a numeric kernel.
2. **Write the specification first**, and review it in plain language with domain experts.
3. **Prove sanity lemmas.** Show that the specification is satisfiable and that obviously wrong implementations are rejected.
4. **Build reusable lemma libraries** and register them with the simplifier or automation hints.
5. **Check the trust base in CI.** The script below is a minimal example. Adapt the commands to your project layout.

```bash
#!/usr/bin/env bash
set -euo pipefail

# Lean: build and ensure no 'sorry' remains
lake build
if grep -R --include='*.lean' -n "sorry" src/; then
  echo "FAILED: sorry found"; exit 1
fi

# Coq/Rocq: build and ensure no admitted proofs remain
make
if grep -R --include='*.v' -nE "Admitted\.|admit\." theories/; then
  echo "FAILED: admitted proof found"; exit 1
fi

# Isabelle: batch build session, then scan for 'sorry'
isabelle build -d . -v RobotProofs
if grep -R --include='*.thy' -n "sorry" .; then
  echo "FAILED: sorry found"; exit 1
fi
```

6. **Pair proofs with other techniques.** Use model checking to find bugs early in designs that are not yet stable, theorem proving to establish the final guarantees for stable cores, and runtime monitoring (for example STL monitors) to guard the assumptions the proofs rely on.
7. **Plan for maintenance.** Pin toolchain and library versions, and treat proof scripts as code that needs review, refactoring, and continuous integration.

**Conclusion**

Coq/Rocq, Isabelle/HOL, and Lean 4 share a common architecture: an expressive logic, a user-facing tactic or proof language, and a small kernel that checks every proof. Their differences are mainly in logical foundations, automation, and ecosystems. Coq excels at program verification and extraction, Isabelle at classical reasoning with strong automation and large refinement projects, and Lean at unifying programming and proving with a rapidly growing library. Across all three, the valuable engineering skills are the same: writing specifications that capture the requirement, finding inductive invariants, structuring refinement, and auditing the trusted base. Mechanized proof gives the strongest assurance available for the model it covers, and it is most effective when combined with testing, model checking, and runtime monitoring to cover the gap between model and reality.

**Related Topics**

- Dependent type theory and the Calculus of Inductive Constructions
- Separation logic and Iris for concurrent program verification
- Verified Software Toolchain (VST) and Frama-C for C code deductive verification
- CompCert and verified compilation
- seL4 and refinement-based OS verification
- Hoare logic, weakest preconditions, and verification condition generation
- SMT-backed verifiers (Dafny, Why3, F*) as lighter-weight alternatives
- Verified numerical and floating-point reasoning (Flocq, Gappa)
- Formalizing kinematics, control theory, and hybrid systems (KeYmaera X, differential dynamic logic)
- Proof engineering: maintenance, automation design, and library organization
- Certified extraction and verified code generation
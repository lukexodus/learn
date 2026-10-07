## Design by Contract and Hoare Logic


### Overview

Design by Contract (DbC) is a software construction methodology, introduced by Bertrand Meyer in the Eiffel programming language, in which each software component specifies formal, checkable obligations governing its interaction with callers: **preconditions** (what the caller must guarantee before invocation), **postconditions** (what the component guarantees after execution, provided the precondition held), and **class invariants** (properties that must hold before and after every public operation on an object). Hoare Logic, developed by C.A.R. Hoare, is the mathematical proof system that gives these contracts formal semantics and provides the deductive rules for proving that code actually satisfies them. Within V&V, DbC and Hoare Logic connect specification-level formal methods (as in Z, VDM, and B-Method) to concrete, per-function correctness reasoning embedded directly in implementation code — occupying a middle ground between lightweight runtime assertion checking and full theorem-proving of an entire system.

### Hoare Logic Foundations

A **Hoare triple** is the core notation:

$$\{P\} \; C \; \{Q\}$$

This states: if precondition $P$ holds before executing command $C$, and $C$ terminates, then postcondition $Q$ holds afterward. This is **partial correctness** — it says nothing about whether $C$ actually terminates; **total correctness**, denoted with square brackets $[P] \, C \, [Q]$, additionally requires termination to be proven.

**Core inference rules** (the deductive system Hoare Logic provides for constructing proofs):

- **Assignment axiom**: $\{Q[E/x]\} \; x := E \; \{Q\}$ — substituting expression $E$ for $x$ in postcondition $Q$ gives the required precondition.
- **Sequencing rule**: If $\{P\} \, C_1 \, \{R\}$ and $\{R\} \, C_2 \, \{Q\}$, then $\{P\} \, C_1; C_2 \, \{Q\}$.
- **Conditional rule**: Combines proofs of both branches of an `if` statement, each under the branch's respective condition, to derive a single triple for the whole conditional.
- **While rule**: Requires identifying a **loop invariant** $I$ that holds before and after each iteration; $\{I \land B\} \, C \, \{I\}$ implies $\{I\} \; \text{while } B \text{ do } C \; \{I \land \neg B\}$ — the loop invariant is the central proof artifact for reasoning about iteration.
- **Consequence rule**: Allows strengthening a precondition or weakening a postcondition using ordinary logical implication, connecting the proof system to standard predicate logic.

```mermaid
graph TD
    A["Precondition P"] --> B["Command C"]
    B --> C["Postcondition Q"]
    D[Loop Invariant I] -.holds before/after each iteration.-> B
    E[Assignment Axiom] --> F[Backward substitution]
    G[Sequencing Rule] --> H[Chain triples through statements]
    I[While Rule] --> D
    J[Consequence Rule] --> K[Strengthen P / Weaken Q via logical implication]
```

**Example — proving a simple assignment sequence**:

For the code `y := x + 1; z := y * 2`, to prove $\{x = 3\} \; y := x+1; \, z := y*2 \; \{z = 8\}$:

1. By the assignment axiom applied backward from the goal: $\{y*2 = 8\} \, z := y*2 \, \{z=8\}$, i.e., precondition $y = 4$.
2. By the assignment axiom again: $\{x+1 = 4\} \, y := x+1 \, \{y=4\}$, i.e., precondition $x = 3$.
3. By the sequencing rule, chaining these: $\{x=3\} \; y:=x+1; z:=y*2 \; \{z=8\}$ — exactly the goal.

This backward-substitution technique (working from the desired postcondition back to the required precondition) is the standard manual proof strategy and underlies automated tools that generate **verification conditions** from annotated code.

### Design by Contract: Core Constructs

**Key Points**

- **Precondition**: An obligation on the *caller* — the condition that must hold when a method is invoked. If violated, the method's behavior is formally undefined by the contract (in strict DbC, this is the caller's fault, not the implementation's).
- **Postcondition**: An obligation on the *implementation* — guaranteed to hold after the method completes, provided the precondition held on entry.
- **Class invariant**: A property that must hold for every instance of a class both before and after every public method call (though it may be temporarily violated *during* method execution).
- **Contract inheritance rule**: In DbC's object-oriented formulation, a subclass overriding a method may only *weaken* preconditions (accept a broader range of valid calls) and *strengthen* postconditions (guarantee at least as much as the parent) — known as behavioral subtyping or the Liskov Substitution Principle's contract-level formalization.

### Design by Contract in Practice: Language Support

**Eiffel** (native, historical origin of DbC):

```eiffel
class SENSOR_BUFFER
feature
    add_reading (reading: SENSOR_READING)
        require
            buffer_has_room: count < max_size
        do
            buffer.extend (reading)
        ensure
            reading_added: count = old count + 1
            reading_present: buffer.last = reading
        end
invariant
    non_negative_count: count >= 0
    within_capacity: count <= max_size
end
```

`require` and `ensure` map directly to precondition and postcondition; `invariant` declares the class invariant; `old count` in the postcondition refers to the value of `count` at method entry, directly mirroring Hoare Logic's need to reference pre-state values (analogous to VDM's `~` notation).

**Python (via `deal`, `icontract`, or plain `assert`)**:

```python
def add_reading(self, reading: SensorReading) -> None:
    assert len(self.buffer) < self.max_size, "buffer_has_room precondition violated"
    prior_count = len(self.buffer)
    self.buffer.append(reading)
    assert len(self.buffer) == prior_count + 1, "postcondition violated"
```

**C (via assertions, common in embedded/robotics contexts)**:

```c
int add_reading(SensorBuffer *buf, SensorReading reading) {
    assert(buf->count < buf->max_size);  // precondition
    buf->data[buf->count] = reading;
    buf->count++;
    assert(buf->count <= buf->max_size);  // postcondition / invariant re-check
    return 0;
}
```

[Inference] In embedded and robotics C/C++ code, contracts are commonly implemented via `assert()` macros that are compiled out (`NDEBUG`) in production builds for performance, meaning contract checking typically functions as a development/testing-phase verification aid rather than a runtime-enforced guarantee in deployed safety-critical code — though this trade-off is domain- and criticality-dependent, and some safety-critical deployments retain a subset of checks in production deliberately.

### Relationship Between DbC, Hoare Logic, and Automated Verification

**Key Points**

- DbC contracts written in code (`require`/`ensure`, or annotation-based equivalents) are, in effect, machine-readable Hoare triples embedded directly at the point of use — the precondition annotation *is* $P$, the postcondition annotation *is* $Q$, and the method body *is* $C$.
- This connection enables **Static Verification Tools** — such as Dafny, SPARK Ada, or Frama-C (with its ANSI/ISO C Specification Language, ACSL, annotations) — to mechanically generate Hoare-Logic-derived verification conditions from contract-annotated source code and discharge them via an automated theorem prover (typically an SMT solver), proving contract satisfaction *statically*, without executing any test case.
- This differs fundamentally from runtime assertion-based contract checking: runtime assertions verify the contract only for inputs actually exercised during execution (a dynamic analysis technique), while static verification tools prove the contract holds for *all* possible inputs satisfying the precondition, closing the same testing-coverage gap that motivates formal specification languages more broadly.

**Example — SPARK Ada contract with static proof (used in high-assurance/aerospace software)**:

```ada
function Add_Reading (Buf : in out Sensor_Buffer; Reading : Sensor_Reading) return Boolean
  with Pre  => Buf.Count < Buf.Max_Size,
       Post => Buf.Count = Buf.Count'Old + 1;
```

SPARK's toolchain statically proves this contract is satisfied by the function body for *all* valid inputs (not merely tested ones) using an underlying SMT solver, generating formal verification evidence directly usable in DO-178C-aligned V&V documentation.

### DbC and Hoare Logic in Robotics Contexts

- **Interface contracts between nodes/components**: Preconditions and postconditions are a natural fit for specifying the obligations of a robotics component's public API (e.g., "motor command velocity must not exceed max_velocity" as a precondition on a control interface), providing a lightweight, code-adjacent alternative to a full formal specification language for component-boundary verification.
- **Loop invariants for control algorithms**: Hoare Logic's loop invariant concept maps directly onto verifying properties of iterative control loops (e.g., proving a PID controller's internal state remains within bounded ranges across iterations), though full deductive proof of real-time control code is less common in practice than contract-based runtime checking plus testing.
- **SPARK Ada adoption in aerospace/defense robotics**: [Inference] Given SPARK's proof-based verification and its lineage in avionics, its use in robotics contexts is concentrated in safety-critical aerospace or defense-adjacent platforms rather than general-purpose or research robotics, where C++/Python with test-based verification remains more prevalent; broader adoption trends are difficult to characterize precisely without domain-specific survey data.

### Common Pitfalls

- Treating runtime assertion-based contracts as equivalent in verification strength to statically proven contracts — assertions only catch violations on paths actually executed, whereas static proof covers the full input space
- Compiling out contract checks entirely in production (`NDEBUG`) without separately verifying the contracts hold via testing or static proof, silently removing a verification layer in deployed code
- Violating the contract inheritance rule (strengthening preconditions or weakening postconditions in a subclass override), breaking behavioral substitutability and undermining callers' ability to reason about the contract at the supertype level
- Omitting the loop invariant when attempting to reason about or prove properties of iterative code, since the while rule's soundness depends entirely on correctly identifying an invariant that is both maintained by the loop body and strong enough to establish the desired postcondition

### Related Topics

- Formal Specification Languages (Z, VDM, B-Method)
- Model Checking and State Space Exploration
- SPARK Ada and High-Assurance Programming
- Static Verification Tools (Dafny, Frama-C)
- Property-Based Testing with Hypothesis/QuickCheck
- Formal Methods in Safety-Critical Standards (DO-178C/DO-333, ISO 26262)
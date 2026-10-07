## Formal Specification Languages (Z, VDM, B-Method)


### Overview

A formal specification language is a mathematically defined notation used to describe a system's required behavior with the same precision as a mathematical proof, in contrast to natural-language requirements documents, which are inherently ambiguous. Z, VDM (Vienna Development Method), and B-Method are three of the most established **model-oriented** formal specification languages, all rooted in discrete mathematics — set theory, predicate logic, and (for B-Method specifically) refinement calculus. Within V&V, formal specification languages address a fundamental limitation of test-based verification: testing can demonstrate the *presence* of defects but, except for exhaustive input spaces, cannot demonstrate their *absence*. A formal specification, when paired with proof, can establish that a specified property holds for *all* possible inputs and states, not merely the finite set a test suite happens to exercise.

### Why Formal Specification Matters for V&V

- **Ambiguity elimination**: Natural-language requirements ("the system shall respond promptly") admit multiple interpretations; a formal specification forces every requirement to be expressed as a precise mathematical predicate, surfacing hidden ambiguity or contradiction during specification itself, before any code is written.
- **Early defect detection**: Specification-level errors (inconsistent requirements, missing edge cases) are typically far cheaper to fix than the same defects discovered after implementation — formal specification shifts a class of verification activity to the earliest possible lifecycle stage.
- **Exhaustive property verification**: Where mathematical proof is applied against a formal specification, verification covers the entire input/state space by construction, rather than the sampled subset that even a comprehensive test suite represents.
- **Regulatory relevance**: Formal methods are referenced as an acceptable (and in some cases recommended or required) verification technique in the highest assurance levels of standards such as DO-178C (via the DO-333 formal methods supplement) and Common Criteria for security-critical evaluation.

```mermaid
graph TD
    A[Natural Language Requirements] --> B[Formal Specification]
    B --> C{Verification Approach}
    C --> D[Model Checking — exhaustive state exploration]
    C --> E[Theorem Proving — deductive proof of properties]
    C --> F[Refinement — stepwise transformation to implementation]
    D --> G[Verified Property Holds / Counterexample]
    E --> H[Proof Obligation Discharged / Failed]
    F --> I[Refined Model Provably Consistent with Specification]
```

### Z Notation

Z (pronounced "zed") is a model-oriented formal specification language developed at Oxford University, built on Zermelo-Fraenkel set theory and first-order predicate logic.

**Core constructs**:

- **State schema**: Describes the system's state space as a named collection of typed variables plus an invariant predicate that must always hold.
- **Operation schema**: Describes a state transition — the relationship between the state before ($\text{State}$) and after ($\text{State}'$) an operation, plus preconditions on inputs.
- **Schema calculus**: Z provides operators (schema conjunction, composition, sequential composition) allowing complex specifications to be built compositionally from smaller schemas.

**Example (conceptual Z schema for a bounded sensor buffer)**:



```
[SensorReading]

BufferState
  buffer : seq SensorReading
  maxSize : N
  
  #buffer ≤ maxSize

AddReading
  ΔBufferState
  newReading? : SensorReading
  
  #buffer < maxSize
  buffer' = buffer ⌢ ⟨newReading?⟩
```

Here, `BufferState` defines the state (a sequence of readings, bounded by `maxSize`, with the invariant that the buffer never exceeds capacity), and `AddReading` (using `Δ` to denote a state-changing operation) specifies that adding a reading is only defined when the buffer has room (`#buffer < maxSize`), and the resulting buffer is the prior buffer with the new reading appended.

**Key Points**

- Z specifications are typically *not* directly executable; they describe *what* must hold, not *how* to compute it, requiring a separate refinement or manual implementation step to produce running code.
- Z's mathematical toolkit (sets, relations, functions, sequences) closely mirrors discrete mathematics taught in standard computer science curricula, making its notation relatively approachable for engineers with a discrete math background, though tool support (type-checkers, proof assistants) is necessary for practical-scale specifications.

### VDM (Vienna Development Method)

VDM originated at IBM's Vienna Laboratory and, like Z, is model-oriented and set-theoretic, but places comparatively greater emphasis on an explicit development method — a structured process of stepwise refinement from abstract specification to executable implementation, with proof obligations generated at each refinement step to ensure the refined model remains consistent with the more abstract one.

**VDM-SL (VDM Specification Language)** is the standardized (ISO/IEC 13817-1) notation:



```
state BufferState of
  buffer : seq of SensorReading
  maxSize : nat
inv mk_BufferState(buffer, maxSize) ==
  len buffer <= maxSize
end

operations
  AddReading(newReading : SensorReading)
  ext wr buffer : seq of SensorReading
      rd maxSize : nat
  pre len buffer < maxSize
  post buffer = buffer~ ^ [newReading]
```

The `ext` clause declares which state variables the operation reads (`rd`) or writes (`wr`); `pre` and `post` conditions express, respectively, what must hold before and after execution, with `~` denoting the pre-state value of a variable — structurally analogous to Z's schema-based before/after distinction, expressed in a more programming-language-like concrete syntax.

**VDM++** extends VDM-SL with object-oriented constructs (classes, inheritance), supporting specification of systems with object-oriented architecture more directly than the purely relational style of base VDM-SL or Z.

**Key Points**

- VDM tooling (notably the Overture tool and VDMTools) supports interpreting specifications directly (executing a VDM specification against test data) in addition to proof-based verification, offering a lighter-weight validation path than full theorem proving when exhaustive proof is not required or feasible.

### B-Method

B-Method, developed by Jean-Raymond Abrial, distinguishes itself from Z and VDM by tightly integrating specification with a **refinement calculus** and automated **proof obligation generation** as a core, tool-enforced part of the method rather than an optional follow-on activity — refinement steps from abstract machine to implementation are not just conceptually related but mechanically verified by the toolchain.

**Core structure — the Abstract Machine Notation (AMN)**:

- An **abstract machine** specifies state (variables), an invariant, and operations, similar in spirit to a Z state schema plus operation schemas.
- **Refinement machines** progressively add implementation detail while the toolchain automatically generates proof obligations demonstrating that each refinement is behaviorally consistent with the machine it refines.
- The final refinement, an **implementation machine**, is restricted to a programming-language-like subset that can be mechanically translated into executable code (e.g., Ada or C), closing the gap between formal specification and deployed system with a provable chain of correctness.



```
MACHINE SensorBuffer
VARIABLES buffer, maxSize
INVARIANT
  buffer : seq(SENSOR_READING) &
  maxSize : NAT &
  size(buffer) <= maxSize
INITIALISATION
  buffer := [] || maxSize := 100
OPERATIONS
  AddReading(newReading) =
  PRE
    newReading : SENSOR_READING &
    size(buffer) < maxSize
  THEN
    buffer := buffer <- newReading
  END
END
```

**Key Points**

- B-Method's defining V&V characteristic is that refinement correctness is not merely a design discipline but a **proof obligation** — the toolchain (e.g., Atelier B, ProB) generates formal proof goals at each refinement step, and these must be mechanically discharged (proved, often with substantial automated assistance plus manual intervention for harder obligations) before the refinement is considered valid.
- **Event-B**, a later evolution, generalizes B-Method toward event-driven/reactive system modeling, replacing sequential operations with atomic events guarded by conditions — a structural shift making it comparatively well-suited to specifying concurrent and distributed systems, including robotics control architectures.
- B-Method has notable industrial adoption history in safety-critical transportation systems (e.g., segments of the Paris Métro Line 14 signaling system), commonly cited as a demonstration of formal methods' practical viability for large-scale safety-critical verification, not merely academic exercises.

### Comparison Summary

| Aspect | Z Notation | VDM(-SL) | B-Method |
| --- | --- | --- | --- |
| Mathematical basis | ZF set theory, predicate logic | Set theory, predicate logic | Set theory, predicate logic, refinement calculus |
| Executability | Not directly executable | Interpretable via tooling (Overture) | Refined to executable implementation machine |
| Refinement | Supported, less tool-enforced | Supported, method-emphasized | Core, mechanically proof-obligated |
| Primary industrial tooling | Z/EVES, CZT | Overture, VDMTools | Atelier B, ProB |
| Notable domain adoption | Security-critical systems, safety documentation | Distributed systems, embedded software | Railway signaling, safety-critical transportation |

### Formal Specification in Robotics V&V

[Inference] Formal specification languages are applied to robotics systems less commonly for entire control software stacks (given the complexity and hybrid discrete/continuous nature of robotic behavior) and more commonly for discrete, safety-critical subsystems within a larger architecture — such as mode-switching logic, collision-avoidance decision boundaries, or communication protocol state machines — where a manageable, precisely bounded state space makes formal specification tractable; the extent of adoption varies substantially by organization and domain criticality. Event-B's event-driven structure is particularly cited as a natural fit for specifying discrete-event robotic supervisory control layers, though continuous dynamics (trajectory, control loop behavior) typically require complementary techniques such as hybrid automata or model checking of timed systems rather than pure set-theoretic specification.

### Common Pitfalls

- Treating formal specification as a substitute for testing rather than a complementary technique — a formally verified specification only guarantees the *specification's* properties hold, not that the specification itself correctly captures the intended real-world requirement (a validation gap, not a verification gap)
- Attempting to formally specify an entire large-scale system rather than isolating the highest-risk, most tractable subset, leading to specification effort that never completes or scales
- Treating an unproved proof obligation as equivalent to a discharged one — an unproved refinement step represents an unverified gap in the correctness chain, not a minor formality
- Assuming formal specification language choice alone determines V&V rigor, without accounting for the actual proof/verification effort applied against that specification

### Related Topics

- Model Checking and State Space Exploration
- Theorem Proving and Proof Assistants (Coq, Isabelle/HOL)
- Event-B and Refinement-Based System Modeling
- Formal Methods in Safety-Critical Standards (DO-178C/DO-333, ISO 26262)
- Hybrid Automata for Continuous-Discrete Robotic Systems
- Requirements Traceability Matrix (RTM) Construction
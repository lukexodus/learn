## Refinement and Stepwise Formal Development


### Overview

Refinement is the formal methods discipline of transforming an abstract specification into a concrete, executable implementation through a sequence of intermediate models, where each transformation step is mathematically proven to preserve the correctness properties established at the more abstract level. Rather than proving an implementation correct against its specification in a single, monolithic step — which becomes intractable as system complexity grows — stepwise formal development decomposes this into a chain of smaller, individually tractable refinement steps, each with its own discharged proof obligations. Within V&V, refinement is what closes the gap between formal specification (as in Z, VDM, B-Method) and actual deployed code: a specification alone verifies nothing about the implementation unless a provable refinement relationship connects them, making refinement the structural backbone that gives formal specification practical verification value.

### The Refinement Relation

At its core, refinement defines a relation between two models — an **abstract model** $M_A$ and a **concrete model** $M_C$ — such that $M_C$ **refines** $M_A$ (written $M_A \sqsubseteq M_C$) if every observable behavior of $M_C$ is consistent with what $M_A$ permits. Critically, this means the concrete model may be *more deterministic* or *more detailed* than the abstract one, but must never introduce behavior the abstract model prohibited, and must not remove behavior the abstract model required.

```mermaid
graph TD
    A["Abstract Model M_A<br/>(highly nondeterministic, close to requirements)"] --> B["Refinement Step 1<br/>(proof obligations discharged)"]
    B --> C["Intermediate Model M_1<br/>(some design decisions fixed)"]
    C --> D["Refinement Step 2<br/>(proof obligations discharged)"]
    D --> E["Intermediate Model M_2<br/>(further detail added)"]
    E --> F["..."]
    F --> G["Implementation Model M_C<br/>(fully deterministic, executable)"]
    G --> H["Compiled/Translated Code"]
```

**Key Points**

- Refinement is fundamentally about **reducing nondeterminism** and **adding implementation detail** while preserving a formally defined behavioral correctness relationship to the level above — an abstract model may leave many design choices open (e.g., "some valid sensor reading is returned"); a refinement narrows this (e.g., "the specific reading from the primary sensor is returned"), which is a valid refinement precisely because it is consistent with, though more specific than, what the abstract model allowed.
- Refinement is a **transitive** relation: if $M_A \sqsubseteq M_1$ and $M_1 \sqsubseteq M_2$, then $M_A \sqsubseteq M_2$ — this transitivity is what justifies chaining many small refinement steps and trusting that the final implementation is correct with respect to the original top-level specification, without needing to re-verify the entire chain at once.

### Data Refinement and the Retrieve/Abstraction Relation

A central technical challenge in refinement is that the *state representation* itself typically changes between abstraction levels — an abstract model might represent a buffer as a mathematical sequence, while a concrete implementation represents it as an array with a separate count variable. **Data refinement** formally connects these representations via a **retrieve relation** (or abstraction function) mapping concrete states back to the abstract states they represent.

**Example**: An abstract Z/VDM-style specification models a buffer as a sequence `buffer : seq SensorReading`. A concrete implementation instead uses a fixed-size array `data : array[0..99] of SensorReading` plus a separate `count : nat`. The retrieve relation formally states:

$$\text{retrieve}(data, count) = \langle data[0], data[1], \ldots, data[count-1] \rangle = buffer$$

Every refinement proof obligation for operations on the concrete state must then demonstrate that operations on `(data, count)` correctly correspond, via this retrieve relation, to the effect the abstract operation had on `buffer` — this is what formally guarantees the array-based implementation is a valid refinement of the sequence-based specification, not merely an intuitively similar one.

### Proof Obligations in Refinement

Stepwise refinement is only meaningful when each step's correctness is actually discharged as a formal proof obligation, not merely asserted informally. Standard refinement proof obligations include:

- **Applicability obligation**: The concrete operation's precondition must be no stronger than (i.e., must be implied by) the abstract operation's precondition restricted to the corresponding states — informally, the concrete implementation must not refuse to operate in situations the abstract specification required it to handle.
- **Correctness obligation**: Where the concrete operation is applicable, its result, translated back through the retrieve relation, must be a result the abstract operation would have permitted.
- **Initialization obligation**: The concrete model's initial state, translated through the retrieve relation, must correspond to a state the abstract model's initialization permitted.

$$\forall \text{concrete states } c, c' : \; \text{retrieve}(c) = a \land \text{Concrete\_Op}(c, c') \implies \exists a' : \text{Abstract\_Op}(a, a') \land \text{retrieve}(c') = a'$$

This correctness obligation formula is the precise mathematical statement that "whatever the concrete operation actually does, there is a corresponding abstract-level behavior that justifies it" — this is the formal core of what "refinement preserves correctness" means, and it is exactly these obligations that tools like B-Method's Atelier B or Event-B's Rodin platform mechanically generate and attempt to discharge via SAT/SMT-based automated proof.

### Refinement in B-Method: A Worked Structural Example

B-Method (covered under Formal Specification Languages) makes stepwise refinement a first-class, tool-enforced part of its methodology rather than an optional discipline layered on top.



```
MACHINE SensorBuffer_Abstract
VARIABLES readings
INVARIANT readings <: SENSOR_READING  // readings is a SET, unordered, unbounded
OPERATIONS
  AddReading(r) = PRE r : SENSOR_READING THEN readings := readings \/ {r} END
END

REFINEMENT SensorBuffer_Bounded
REFINES SensorBuffer_Abstract
VARIABLES buffer, maxSize
INVARIANT
  buffer : seq(SENSOR_READING) &
  maxSize : NAT &
  size(buffer) <= maxSize &
  ran(buffer) = readings   // retrieve relation: the set of elements equals abstract 'readings'
OPERATIONS
  AddReading(r) =
  PRE r : SENSOR_READING & size(buffer) < maxSize
  THEN buffer := buffer <- r END
END
```

The `INVARIANT` clause's `ran(buffer) = readings` line *is* the retrieve relation, explicitly linking the concrete sequence-plus-bound representation back to the abstract unordered set — this single line is what the B-Method toolchain uses to automatically generate the applicability and correctness proof obligations connecting the two machines, and these obligations must be discharged (via automated SMT-based proof, with manual assistance for harder cases) before the refinement is considered valid.

### Algorithmic Refinement vs. Data Refinement

**Key Points**

- **Data refinement** (as above) changes *how state is represented*, while **algorithmic refinement** changes *how an operation is computed* while its input-output behavior remains observably equivalent — e.g., refining an abstract "find minimum" operation (specified simply as "the returned value is a minimum") into a concrete linear-scan or tournament-selection algorithm.
- Real stepwise formal development typically interleaves both kinds across a refinement chain: early steps often narrow data representation, later steps often narrow behavioral nondeterminism into a single concrete algorithm — the distinction matters primarily because the proof techniques and tool support for each differ somewhat, but both are unified under the same overall refinement relation and proof obligation structure.

### Refinement Calculus (Morgan, Back)

Independent of any specific specification language, the **refinement calculus** (notably developed by Carroll Morgan) provides a general algebraic framework of **refinement laws** — proven transformation rules that can be applied to progressively transform an abstract specification statement into executable code, with each law guaranteed correctness-preserving by construction.

**Example refinement laws** (informal):

- **Specification statement refinement**: An abstract specification `w: [pre, post]` (meaning: assuming precondition `pre`, achieve postcondition `post`, modifying only variables `w`) can be refined into a sequence of two smaller specification statements, provided an appropriate intermediate condition connects them.
- **Assignment introduction**: A specification statement can be refined directly into a concrete assignment statement when the assignment provably establishes the required postcondition.

This calculus-based style connects directly to Hoare Logic (covered under Design by Contract): each refinement law is itself justified by a Hoare-Logic-style proof, and the overall refinement chain, when complete, constitutes a full correctness proof of the final executable program relative to its original abstract specification — refinement calculus can be viewed as a systematic, law-driven way of *constructing* a Hoare Logic proof alongside the code itself, rather than proving already-written code after the fact.

### Refinement in Robotics and Safety-Critical Development

- **Layered architecture verification**: Robotic control software is often naturally layered (high-level mission planning → mid-level behavior arbitration → low-level motor control), and refinement provides a formal way to verify that a lower layer's implementation is consistent with the more abstract behavioral guarantees the layer above assumes — connecting directly to the interface-contract style of verification discussed under Design by Contract, but extended across full behavioral models rather than single-function contracts.
- **Event-B refinement for reactive/discrete-event robotic supervisors**: Event-B's refinement mechanism (extending B-Method toward event-driven modeling) is particularly suited to stepwise development of discrete supervisory control logic — starting from a highly abstract model of "the system reaches a safe state" and progressively refining toward a concrete finite-state or event-triggered implementation, with each refinement step's proof obligations formally guaranteeing the safety property established at the most abstract level is never lost.
- [Inference] Given the proof effort refinement requires, its application in robotics V&V is generally concentrated on the highest-criticality, most safety-relevant subsystems (mode arbitration, safety interlocks) rather than applied uniformly across an entire robotic software stack, mirroring the scoped-adoption pattern discussed for formal specification languages generally; the specific scope varies by program risk tolerance and available formal methods expertise.

### Common Pitfalls

- Treating refinement as an informal design-narrowing exercise without actually discharging the corresponding proof obligations — an unproved "refinement" step provides no more correctness assurance than an ordinary, unverified design decision
- Choosing a retrieve/abstraction relation that is too weak (does not fully pin down the correspondence between concrete and abstract state), producing proof obligations that cannot actually be discharged, or worse, that are vacuously satisfiable in a way that fails to catch genuine implementation errors
- Refining too large a step at once, producing proof obligations of comparable complexity to proving the whole system directly — defeating the tractability benefit that motivates stepwise refinement in the first place
- Assuming refinement automatically transfers *all* desirable properties from the abstract model to the concrete one — refinement preserves properties expressible in terms of the refinement relation used (typically safety-style properties), but certain liveness properties require additional proof obligations (or a different refinement notion) to guarantee preservation

### Related Topics

- Formal Specification Languages (Z, VDM, B-Method)
- Design by Contract and Hoare Logic
- SAT and SMT Solving Foundations
- Model Checking and State Space Exploration
- Event-B and Refinement-Based System Modeling
- Formal Methods in Safety-Critical Standards (DO-178C/DO-333, ISO 26262)
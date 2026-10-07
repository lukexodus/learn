## Property-Based and Model-Based Testing


### Overview and Shared Motivation

Property-Based Testing (PBT) and Model-Based Testing (MBT) both address a common limitation of traditional example-based testing: a hand-written test suite encodes only the specific input/output pairs a tester thought to write, leaving the vast remainder of the input or behavior space unexamined. Both techniques shift test-case authorship from enumerating specific examples toward specifying general properties or behavioral models, from which a large or exhaustive set of concrete test cases is then automatically generated. They differ substantially in scope and target: PBT focuses on validating invariant properties of a function or component across randomly generated inputs, while MBT focuses on validating conformance between an implementation and a formal behavioral model of a stateful system.

### Property-Based Testing

#### Definition and Core Concept

Property-Based Testing verifies that a **property** — a general, parameterized assertion expected to hold for *all* valid inputs, not merely specific examples — holds across a large number of automatically generated random (or structured-random) inputs. Rather than writing `assert(sort([3,1,2]) == [1,2,3])`, a property-based test states a general invariant such as "for any input list, the sorted output is non-decreasing" and "for any input list, the sorted output is a permutation of the input," which the PBT framework then checks against many generated lists.

**Refresher:** An *invariant* is a condition that must remain true across all valid states or executions of a system; here, invariants are expressed as executable properties rather than merely as documentation.

#### Common Property Patterns

- **Round-trip (inverse function) properties**: `decode(encode(x)) == x` — verifying an encoding/decoding pair are true inverses across all valid inputs, widely applicable to robotics serialization/message-encoding layers.
- **Invariant preservation properties**: a data structure's structural invariant (e.g., a binary search tree's ordering invariant) holds after any sequence of operations.
- **Metamorphic properties**: relate the outputs of multiple related inputs rather than checking a single output directly — e.g., "reversing the input list and sorting it produces the same result as sorting the original list," useful when the ground-truth expected output of any single input is itself hard to specify directly (a common situation for complex numerical or perception algorithms).
- **Idempotence properties**: `f(f(x)) == f(x)` — applying an operation twice produces the same result as once, relevant to configuration-normalization or state-clamping functions common in robotic control input handling.
- **Commutativity/associativity properties**: for operations expected to satisfy algebraic laws, verifying those laws hold across generated operand pairs.

#### Worked Example: Sensor Value Clamping Function

```c
// Function under test: clamps a raw sensor value into the sensor's valid physical range
float clamp_sensor_value(float raw, float min_val, float max_val);
```

Property-based specification (pseudocode, framework-agnostic):



```
property "clamped output is within bounds":
    for all raw, min_val, max_val where min_val <= max_val:
        result = clamp_sensor_value(raw, min_val, max_val)
        assert min_val <= result <= max_val

property "clamping is idempotent":
    for all raw, min_val, max_val where min_val <= max_val:
        once = clamp_sensor_value(raw, min_val, max_val)
        twice = clamp_sensor_value(once, min_val, max_val)
        assert once == twice

property "in-range values pass through unchanged":
    for all raw, min_val, max_val where min_val <= raw <= max_val:
        assert clamp_sensor_value(raw, min_val, max_val) == raw
```

A PBT framework generates hundreds or thousands of concrete `(raw, min_val, max_val)` triples satisfying each property's preconditions, executing the property assertion against each — dramatically exceeding the input-space sample density a manually written example-based suite would typically achieve.

#### Shrinking

When a PBT framework discovers a failing generated input, it applies **shrinking**: an automated search that iteratively simplifies the failing input toward a minimal reproducing case (e.g., reducing a failing 47-element list to the smallest sublist that still triggers the failure, or reducing a large failing floating-point value toward a simpler boundary-adjacent value). Shrinking is essential to PBT's practical usability, since a raw randomly generated failing input (arbitrary size, arbitrary values) is often difficult for a human to interpret directly, whereas a shrunk minimal counterexample typically isolates the defect's essential trigger condition.

```mermaid
flowchart TD
    A["Generate random input satisfying preconditions"] --> B["Execute property assertion"]
    B --> C{"Property holds?"}
    C -- Yes --> D["Repeat with new random input, N times"]
    C -- No --> E["Failing input found"]
    E --> F["Shrinking: iteratively simplify failing input"]
    F --> G["Minimal reproducing counterexample reported"]
```

#### Generator Design

PBT frameworks provide **generators** (also termed arbitraries) — composable specifications of how to randomly produce values of a given type, often with support for constraining generated values to satisfy preconditions, biasing generation toward boundary-adjacent or historically defect-prone values, and combining generators for compound/structured types (e.g., a generator for valid robot pose messages composed from generators for position, orientation, and covariance sub-fields).

### Model-Based Testing

#### Definition and Core Concept

Model-Based Testing derives test cases automatically from a formal behavioral model of the system under test — commonly a finite state machine, extended state machine, UML statechart, or a more general labeled transition system — rather than requiring each test case to be manually authored. An MBT tool systematically traverses the model (according to a specified coverage criterion) to generate test sequences, and separately provides an **adapter layer** translating abstract model actions/observations into concrete calls against the actual SUT interface.

**Refresher:** *State Transition Testing* is itself a manual instance of deriving tests from a state machine model; Model-Based Testing generalizes this into an automated, tool-driven pipeline capable of handling substantially larger and more complex models than are practical to traverse by hand.

#### MBT Architecture

```mermaid
flowchart TD
    A["Formal behavioral model - FSM / EFSM / statechart"] --> B["MBT test generation engine"]
    B --> C["Abstract test sequences per coverage criterion"]
    C --> D["Adapter layer: abstract actions to concrete SUT calls"]
    D --> E["System Under Test"]
    E --> F["Concrete observed results"]
    F --> G["Adapter layer: concrete results to abstract observations"]
    G --> H["Conformance check against model"]
    H --> I{"Match?"}
    I -- Yes --> J["Test passes"]
    I -- No --> K["Conformance failure - model/implementation divergence"]
```

#### Coverage Criteria for Model Traversal

- **All-states coverage**: every model state visited at least once.
- **All-transitions coverage**: every model transition traversed at least once (equivalent to 0-switch coverage in state transition testing terminology).
- **All-paths / bounded-depth path coverage**: exhaustive or depth-bounded traversal of paths through the model, since unbounded path coverage is generally infeasible for models containing loops.
- **Requirements/model-annotation coverage**: where model elements are explicitly tagged with the requirement(s) they represent, generating tests to cover every tagged requirement element — directly supporting requirements-traceability evidence.

#### Worked Example: MBT for Robotic Mode-Switching

Using the same operational-mode FSM structure introduced under State Transition Testing (`IDLE`, `ARMED`, `ACTIVE`, `FAULT`), an MBT tool ingests this model directly (e.g., expressed in a statechart or formal specification notation) and automatically generates test sequences satisfying a specified coverage criterion — for instance, automatically deriving the full set of valid- and invalid-transition test sequences without a human manually enumerating each row of a state transition table, and automatically regenerating an updated test suite if the model is revised (e.g., a new `MAINTENANCE` state is added), rather than requiring manual re-derivation.

#### Online vs. Offline MBT

- **Offline MBT**: test sequences are generated in advance from the model, then executed as a fixed batch against the SUT — analogous to traditional pre-generated test suites, but model-derived rather than manually authored.
- **Online MBT**: the MBT engine interacts with the SUT in real time, choosing each next test step dynamically based on the SUT's actual observed response at each step, enabling adaptive exploration and immediate divergence detection without requiring the full test sequence to be pre-computed — particularly valuable for large or non-deterministic state spaces where offline pre-generation would be impractical.

### Comparative Position: PBT vs. MBT

| Aspect | Property-Based Testing | Model-Based Testing |
| --- | --- | --- |
| Primary target | Stateless (or locally stateful) functions/components | Stateful systems with explicit behavioral models |
| Specification artifact | Executable properties/invariants | Formal state machine or transition-system model |
| Test generation basis | Random/structured-random input generation | Systematic model traversal per coverage criterion |
| Failure diagnosis aid | Shrinking to minimal counterexample | Conformance-failure trace showing model/SUT divergence point |
| Typical granularity | Unit/function level | Integration/system level, protocol/mode-sequencing level |

The two techniques are complementary rather than competing: PBT is well suited to validating pure or near-pure functions and data-transformation invariants (encoding/decoding, clamping, normalization), while MBT is well suited to validating conformance of stateful control or protocol logic against a formal specification of intended sequential behavior.

### Advantages and Limitations

**Key Points:**

- Both techniques dramatically increase effective input/behavior-space coverage relative to manually authored example-based tests, systematically exposing edge cases a human tester is unlikely to have anticipated.
- PBT's shrinking mechanism directly addresses the diagnosability weakness of naive random/fuzz testing, converting an unwieldy random failing input into an interpretable minimal counterexample.
- MBT's dependence on an accurate, current formal model mirrors the corresponding limitation in manual state transition testing: an incomplete or stale model produces a systematically incomplete or incorrect generated test suite, and constructing/maintaining the formal model itself represents nontrivial upfront and ongoing engineering effort.
- Writing genuinely general properties (for PBT) requires a different design skill than writing example-based assertions — under-constrained properties may pass trivially without meaningfully exercising the SUT, while over-constrained properties may reject valid SUT behavior; property design quality directly determines defect-detection value.
- Neither technique replaces black-box requirements-based test design entirely: PBT properties and MBT models are themselves derived from and must be validated against the actual specification/requirements, so an error in the tester's understanding of the specification propagates into an incorrect property or model, undermining the entire generated test suite despite its scale.

### Application to Robotics and Safety-Critical Systems

- **Message serialization/deserialization validation**: PBT round-trip properties are directly applicable to validating robotics middleware message encoding/decoding layers across the full space of valid message field values, a common and high-value PBT application in robotics software.
- **Sensor fusion numerical invariants**: PBT properties expressing expected mathematical invariants (e.g., a covariance matrix must remain positive semi-definite after a fusion update) provide systematic validation of numerical algorithm correctness across generated sensor-input scenarios.
- **Protocol and mode-sequencing conformance**: MBT is directly applicable to validating robotic operational-mode state machines and communication-protocol implementations against their formal specification, particularly valuable where the state space is too large for exhaustive manual state-transition-table derivation.
- **Regression safety net for model/property evolution**: as robotic system specifications evolve, both PBT properties and MBT models can be revised and regenerated into updated test suites more efficiently than manually revising large example-based regression suites line by line. [Inference: the specific efficiency gain depends on tooling maturity and codebase characteristics and cannot be quantified in general terms.]

**Related Topics:**

- State Transition Testing as the Manual Precursor to Model-Based Testing
- Metamorphic Testing for Algorithms Without a Direct Oracle
- Shrinking Algorithms and Minimal Counterexample Generation
- Formal Specification Languages for Model-Based Test Generation (UML Statecharts, Formal Method Notations)
- Fuzzing and Random Testing: Relationship to Property-Based Testing
- Requirements Traceability in Model-Annotated Test Generation
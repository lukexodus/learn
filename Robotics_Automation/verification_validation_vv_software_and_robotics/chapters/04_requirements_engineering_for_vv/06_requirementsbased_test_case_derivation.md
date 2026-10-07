## Requirements-Based Test Case Derivation

### Definition and Position in the V&V Chain

Requirements-based test case derivation is the disciplined process of systematically generating test cases directly from requirement statements, rather than from the implementation's internal structure (which is the domain of structural/white-box testing, covered under Integrity Levels and Rigor Allocation's coverage-criteria discussion) or from ad hoc tester intuition. This is the mechanism that operationalizes the V-Model's horizontal correspondence (The V-Model of Development and Verification) into concrete test artifacts, and it is the direct downstream consumer of everything covered earlier in this chapter: a well-specified, unambiguous, testable, and traceable requirement (per Requirements Testability and Ambiguity Analysis and Requirements Traceability Matrices) is what makes systematic test derivation possible at all — this item addresses *how* that derivation is actually performed once a requirement meets those quality bars.

### Black-Box Derivation Philosophy

Requirements-based test derivation is fundamentally a **black-box** technique: test cases are derived purely from the requirement's stated input-output behavior, without reference to how the system internally implements that behavior. This is a deliberate methodological choice distinct from structural (white-box) test design: a requirements-based test case should remain valid and meaningful even if the implementation is completely rewritten, so long as the requirement itself is unchanged — because the test's validity derives from the specification, not the code. This property is precisely why requirements-based tests form the backbone of the regression test suites discussed under Maintenance-Phase and Regression V&V: they continue to verify correct behavior across implementation changes in a way that white-box tests (which may be invalidated by internal refactoring even when external behavior is preserved) do not.

### Core Derivation Techniques

**Key Points**

**Equivalence partitioning**: Dividing a requirement's input domain into classes ("partitions") within which the system is expected to behave equivalently, then selecting one representative test value per partition rather than exhaustively testing every possible input — grounded in the assumption that if the system handles one representative value in a partition correctly, it likely handles all values in that partition correctly (an assumption that should itself be treated with appropriate skepticism for highly nonlinear or discontinuous behavior, but which substantially reduces test volume for well-behaved input domains).

**Boundary value analysis**: A refinement of equivalence partitioning specifically targeting partition boundaries, since defects disproportionately cluster at boundary conditions (off-by-one errors, incorrect comparison operators) rather than at partition interiors. For a requirement specifying valid battery capacity range [10%, 95%], boundary value analysis generates test cases at 9%, 10%, 11% (lower boundary and immediate neighbors) and 94%, 95%, 96% (upper boundary and immediate neighbors), directly targeting the exact class of defect illustrated in the IV&V worked example earlier in this curriculum (the sensor range inclusive/exclusive boundary ambiguity).

**Decision table-based derivation**: Where a requirement has been specified (or can be reformulated) as a decision table, as introduced under Formal and Semi-Formal Requirements Notations, each row of the table yields a directly derivable test case — the notation's structure does the derivation work, since each row already specifies a complete condition combination and required action, requiring the tester only to construct concrete input values satisfying that row's conditions.

**State transition-based derivation**: Where a requirement is specified as a state machine (or the underlying behavior is state-based even if specified in prose), test cases are derived to exercise each state, each transition, and — for higher rigor — each transition pair (verifying not just individual transitions but sequences of transitions), directly extending the state-machine completeness verification technique from Design-Phase Verification Activities into concrete executable test cases rather than only a design-review analysis.

**Cause-effect graphing**: A technique for systematically deriving test cases from requirements containing complex Boolean combinations of conditions (as flagged under the syntactic ambiguity discussion in Requirements Testability and Ambiguity Analysis) — the causes (input conditions) and effects (required outputs) are modeled as a graph with explicit logical relationships (AND, OR, NOT), from which a minimal but combinatorially adequate set of test cases can be systematically derived, providing a more rigorous alternative to ad hoc guessing at which condition combinations matter.

### Equivalence Partitioning and Boundary Value Analysis: Worked Example

**Requirement** (drawing on the corrected, well-specified example from Requirements Testability and Ambiguity Analysis): *"When commanded to a target position, the robotic arm shall achieve a final end-effector position within 2mm of the commanded target, measured under nominal payload conditions (≤2kg)."*

**Equivalence partitions identified**:

- Payload within nominal range: 0kg ≤ payload ≤ 2kg (requirement applies, 2mm tolerance expected)
- Payload exceeding nominal range: payload > 2kg (requirement does not specify expected behavior — a gap surfaced by the derivation process itself, illustrating that systematic test derivation frequently functions as a secondary requirements-verification check, catching completeness gaps that requirements-phase review may have missed)

**Boundary value test cases derived**:

| Test Case | Payload | Expected Behavior |
| --- | --- | --- |
| TC-1 | 0kg | Position error ≤ 2mm |
| TC-2 | 1kg (mid-partition representative) | Position error ≤ 2mm |
| TC-3 | 1.9kg | Position error ≤ 2mm |
| TC-4 | 2.0kg (exact boundary) | Position error ≤ 2mm |
| TC-5 | 2.1kg (just over boundary) | **Undefined by requirement — flagged as a specification gap** |

**Derivation process value**: TC-5's status as "undefined" is not a test-derivation failure but a valuable output in its own right — attempting to derive a boundary test case forced an explicit question ("what should happen at 2.1kg?") that the original requirement did not answer, feeding back into requirements-phase verification (a defect report against the requirement itself, not against any implementation) before the ambiguity can propagate into an implementation that makes an arbitrary, undocumented choice.

### Requirements-Based Derivation Across V-Model Levels

```mermaid
flowchart TD
    A["User Requirement"] -->|derives| B["Acceptance Test Case<br/>(operational scenario framing)"]
    C["System Requirement"] -->|derives| D["System Test Case<br/>(black-box, full system)"]
    E["Software/Component Requirement"] -->|derives| F["Unit/Integration Test Case<br/>(black-box, component boundary)"]
```

The derivation techniques themselves (equivalence partitioning, boundary value analysis, decision tables, state transition testing) apply at every V-Model level, but the framing and scale of the requirement being tested differs: acceptance-level derivation typically works from operational scenarios and stakeholder-facing requirements (larger-grained, closer to natural user workflows), while unit/integration-level derivation works from detailed component-level requirements (finer-grained, closer to specific input-output function contracts) — the same systematic techniques, applied at different levels of the same traceability chain introduced under Requirements Traceability Matrices.

### Coverage Criteria for Requirements-Based Testing

Distinct from the *structural* coverage criteria (statement, branch, MC/DC) covered under Integrity Levels and Rigor Allocation, requirements-based testing has its own coverage concept — **requirements coverage** — measuring the proportion of requirements with at least one (and, for higher rigor, an adequate set of) derived and executed test cases:

- **Requirement coverage** (basic): Every requirement has at least one associated test case — the minimal bar, directly measured by the RTM coverage analysis discussed under Requirements Traceability Matrices.
- **Equivalence class coverage**: Every identified equivalence partition for every requirement has at least one representative test case.
- **Boundary coverage**: Every identified boundary condition has explicit test cases at and immediately adjacent to the boundary.
- **Decision/condition coverage at the requirements level**: For requirements expressed as decision tables or complex Boolean conditions, every row/condition-combination has a corresponding test case — directly analogous to structural condition coverage, but applied to the requirement's specified logic rather than the code's actual implemented logic, and therefore able to catch cases where the code's structure doesn't even reflect the intended condition space.

**Key distinction from structural coverage**: 100% structural code coverage (even MC/DC) demonstrates that all code paths were *exercised*, but says nothing about whether the code does the *correct* thing per the requirements — a test suite could achieve 100% MC/DC while testing entirely wrong expected outputs, if the test oracle itself is incorrect. Requirements-based coverage and structural coverage are complementary, not substitutable: mature high-integrity V&V programs (per DO-178C's explicit combination of requirements-based testing with structural coverage analysis, introduced under Integrity Levels and Rigor Allocation) require both, specifically because each catches a defect class the other cannot.

### Handling Non-Functional Requirements in Derivation

As discussed under Functional versus Non-Functional Requirements, non-functional requirements generally cannot be derived into simple discrete-input/discrete-output test cases; derivation techniques adapt accordingly:

- **Performance/timing requirements**: Derivation yields a test *procedure* specifying load conditions, sample size, and statistical measurement method (e.g., "execute 1000 trials under specified load, compute 95th percentile latency, compare against threshold") rather than a single input-output pair.
- **Reliability requirements**: Derivation yields either a longevity/soak test procedure (extended-duration execution with failure monitoring) or, for very high reliability targets where direct testing to the required confidence level is impractical, a combination of shorter-duration testing plus analytical/statistical extrapolation methods, since directly testing a claimed MTBF of tens of thousands of hours through pure execution is often infeasible within realistic V&V schedules.
- **Robustness/environmental requirements**: Derivation yields test procedures specifying the environmental test condition matrix (temperature range points, vibration profiles) to be applied, typically via specialized test equipment rather than software-only test execution.

### Requirements-Based Derivation for Robotics: A State Transition Example

**Requirement** (state-machine-specified, drawing on the corrected example from Design-Phase Verification Activities): The robot's state machine specifies transitions among IDLE, MOVING, STOPPED, and FAULT states, including a `sensor_fault → FAULT` transition reachable from every operational state.

**State transition test derivation**:

| Test Case | Starting State | Trigger Event | Expected End State |
| --- | --- | --- | --- |
| TC-S1 | IDLE | start_command | MOVING |
| TC-S2 | MOVING | obstacle_detected | STOPPED |
| TC-S3 | MOVING | destination_reached | IDLE |
| TC-S4 | STOPPED | obstacle_cleared | MOVING |
| TC-S5 | STOPPED | manual_reset | IDLE |
| TC-S6 | IDLE | sensor_fault | FAULT |
| TC-S7 | MOVING | sensor_fault | FAULT |
| TC-S8 | STOPPED | sensor_fault | FAULT |

**Derivation rigor note**: TC-S6 through TC-S8 systematically exercise the `sensor_fault` transition from *every* reachable operational state, directly extending the design-phase state-machine completeness check into executable verification evidence — the design-phase review confirmed the transition was specified for every state; the derived test suite now confirms the implementation actually honors that specification from every state, closing the loop between design-phase verification and code-level verification via a single, systematically derived test set rather than an ad hoc subset a tester might otherwise have selected informally (which could easily have covered TC-S6 while missing TC-S7 or TC-S8, leaving an implementation defect in a less-obvious starting state undetected).

### Related Topics

- Requirements Traceability Matrices
- Requirements Testability and Ambiguity Analysis
- Formal and Semi-Formal Requirements Notations — Decision Tables and State Machines
- Integrity Levels and Rigor Allocation — Structural Coverage Criteria
- Functional versus Non-Functional Requirements
- Design-Phase Verification Activities — State Machine Verification
- Statistical and Distributional Test Analysis (Percentile-Based Verification)
## Requirements-Phase Verification Activities

### Position in the Lifecycle and Distinction from Later Verification

Requirements-phase verification is the earliest point at which formal V&V activity occurs across every lifecycle model covered in this chapter (Waterfall, V-Model, Spiral, Agile, DevOps) — it verifies the requirements artifact *itself*, before any design or code exists to verify against it. This is a categorically different activity from later verification: design and code verification confirm that a downstream artifact correctly implements its requirements, while requirements-phase verification confirms that the requirements are internally sound as a specification — correct, complete, consistent, unambiguous, and testable — independent of whether anything has yet been built to satisfy them. A defect at this phase (an ambiguous, untestable, or self-contradictory requirement) cannot be caught by any amount of downstream testing rigor, since downstream V&V activities by construction verify conformance *to* the requirement, not the requirement's own quality.

### The Requirements Quality Attributes

**Key Points**

Requirements-phase verification is organized around a standard set of quality attributes that a well-formed requirement should exhibit, drawn substantially from IEEE 29148 (Requirements Engineering) and long-standing systems engineering practice:

- **Correct**: The requirement accurately reflects an actual stakeholder need, not a misunderstood or assumed one.
- **Unambiguous**: The requirement has exactly one interpretation; natural-language requirements are especially prone to unintentional ambiguity (e.g., "the system shall respond quickly" admits no single objective interpretation).
- **Complete**: The requirement fully specifies the needed behavior, including edge cases and off-nominal conditions, without silent gaps a reader must fill by assumption.
- **Consistent**: The requirement does not contradict any other requirement in the specification, either directly or through implied constraints.
- **Verifiable/Testable**: There exists, at least in principle, an objective method (test, analysis, inspection, or demonstration) to determine whether the requirement has been satisfied — a requirement with no conceivable pass/fail criterion is a verification-phase defect regardless of how well-intentioned its content.
- **Feasible**: The requirement can actually be satisfied within the given technical, schedule, and cost constraints — infeasibility is itself a defect to be caught at this phase rather than discovered during a failed design attempt.
- **Traceable**: The requirement's origin (source stakeholder need, higher-level requirement, or regulation) is identifiable, and the requirement is uniquely identified so it can be referenced by downstream traceability artifacts.
- **Necessary**: The requirement corresponds to an actual need rather than unsubstantiated scope (sometimes called "gold-plating") introduced without stakeholder justification.

### Requirements Review Techniques

**Formal requirements inspection (Fagan-style or equivalent)**: A structured, multi-participant review process with defined roles (moderator, author, reader, recorder) and a formal defect-logging mechanism, applied specifically to the requirements document. This is a verification technique in the IEEE 1012 sense (checking the artifact against defined quality criteria) rather than a design or code inspection, and is generally the highest-rigor requirements verification technique in common use, reserved for high-criticality requirement sets given its cost in reviewer time.

**Checklist-based review**: Reviewers apply the requirements quality attributes above as an explicit checklist against each individual requirement statement, a lighter-weight alternative to full formal inspection suitable for lower-criticality requirement sets or as a first-pass filter before formal inspection.

**Requirements walkthroughs**: Less formal than inspection; the requirements author presents the specification to stakeholders and reviewers, soliciting feedback in real time — useful for validation-leaning concerns (does this match stakeholder intent) but generally weaker than formal inspection for catching internal consistency defects, since it relies on live discussion rather than systematic per-requirement checklist application.

**Automated requirements analysis (linting)**: Tool-based scanning of natural-language requirements text for known ambiguity indicators — weak terms ("adequate," "user-friendly," "as appropriate"), passive voice obscuring the responsible actor, missing units on numeric values, and non-atomic requirements (a single requirement statement containing multiple distinct, separately-testable obligations joined by "and"). This technique scales to large requirement sets where full manual inspection of every requirement is impractical, though it catches only pattern-detectable defect classes and cannot verify semantic correctness or completeness.

### Requirements Traceability as a Verification Mechanism

Establishing traceability during the requirements phase serves a dual purpose: it is the foundation for all downstream V-Model-style level correspondence (covered under The V-Model of Development and Verification), and it is itself a requirements-phase verification technique — attempting to trace each requirement to its originating stakeholder need or higher-level requirement frequently surfaces requirements that cannot be traced to any justified source (candidates for removal as unnecessary scope) or stakeholder needs with no corresponding requirement (candidates for a completeness gap).

```mermaid
flowchart TD
    A["Stakeholder Need / ConOps"] -->|traces to| B["System Requirement"]
    B -->|traces to| C["Subsystem/Software Requirement"]

    D["Orphan Requirement<br/>(no traced source)"] -.flag: unnecessary scope.-> D
    E["Untraced Stakeholder Need<br/>(no satisfying requirement)"] -.flag: completeness gap.-> E
```

A bidirectional traceability check — forward (need → requirement, verifying completeness) and backward (requirement → need, verifying necessity) — catches different defect classes and is why mature requirements verification processes require both directions rather than either alone.

### Requirements-Based Testability Analysis

A requirement's testability should be assessed concretely, not merely asserted. A useful discipline is to attempt to draft the acceptance test case for a requirement at the moment the requirement is reviewed, rather than deferring this until the test phase — if a reviewer cannot sketch a concrete pass/fail test procedure for a requirement, that inability is itself diagnostic evidence the requirement is not yet adequately specified.

**Example — testability defect and correction**:

Original requirement: *"The robot shall navigate the warehouse efficiently."*

**Testability analysis finding**: "Efficiently" has no objective, measurable definition — a reviewer cannot construct a pass/fail test procedure, since no threshold value or measurable quantity is specified. This requirement fails the Verifiable and Unambiguous quality attributes.

Corrected requirement: *"The robot shall complete a standard pick-and-deliver route of 150 meters, including at least 4 turns, within 90 seconds under nominal operating conditions (floor clear of obstacles, battery charge above 50%)."*

**Testability analysis of the correction**: This version specifies a concrete route definition, a measurable time threshold, and explicit boundary conditions defining "nominal" — a reviewer can now draft a concrete test procedure (execute the defined route under the defined conditions, measure elapsed time, compare against the 90-second threshold), satisfying the Verifiable attribute.

### Ambiguity Patterns Specifically Relevant to Robotics Requirements

**Key Points**

- **Unspecified environmental conditions**: A requirement for sensor or navigation performance stated without specifying lighting, weather, surface, or obstacle-density conditions is frequently untestable as written, since robotic system performance is often highly environment-dependent — "the robot shall detect obstacles reliably" requires the reviewer to ask "under what environmental envelope?"
- **Missing failure-mode specification**: A requirement describing nominal behavior without specifying required behavior under sensor failure, actuator fault, or communication loss is incomplete for safety-relevant functions — requirements-phase review should explicitly check whether off-nominal/failure conditions are addressed, not only the nominal case.
- **Ambiguous timing references**: Terms like "immediately," "quickly," or "in real time" are common ambiguity sources in robotics requirements specifically because control-loop timing is often safety-relevant; these should be flagged and replaced with quantified latency/frequency values during requirements verification rather than left for a designer to interpret.
- **Conflated functional and non-functional requirements**: A single requirement statement combining a functional capability ("shall detect obstacles") with an implicit non-functional constraint ("...quickly") violates the atomic/non-compound requirement principle and should be decomposed into separately verifiable statements during review.

### Requirements Verification vs. Requirements Validation

These two activities are frequently confused but address different questions, mirroring the general V-vs-V distinction introduced in this curriculum's IV&V material:

| Aspect | Requirements Verification | Requirements Validation |
| --- | --- | --- |
| Question asked | Is this requirement well-formed (correct, complete, consistent, testable)? | Does satisfying this requirement actually meet the stakeholder's real operational need? |
| Performed against | The requirements document's internal quality | The stakeholder's actual need, often external to the document itself |
| Can be automated/checklist-driven | Substantially yes (ambiguity linting, consistency checking) | Generally no — requires stakeholder engagement and domain judgment |
| Typical technique | Formal inspection, checklist review, requirements linting | Stakeholder walkthroughs, prototyping, operational scenario review |
| Example defect caught | "The system shall respond quickly" (untestable) | A fully well-formed, testable requirement that nonetheless solves the wrong problem |

A requirement can pass verification (it is clear, testable, and consistent) while still failing validation (it does not reflect what the stakeholder actually needs) — the two checks are independent and both necessary; requirements-phase verification alone does not guarantee the requirement set is correct in the validation sense.

### Example: Requirements Inspection Finding Report

**Scenario**: Formal inspection of a system requirements specification for a robot arm's collision-avoidance function.

**Finding 1 — Ambiguity**: Requirement SRS-3.1, "The arm shall stop before contacting an obstacle," does not specify a minimum clearance distance. **Disposition**: Revise to specify a quantified stopping margin (e.g., "...shall stop with a minimum clearance of 50mm from any detected obstacle boundary").

**Finding 2 — Incompleteness**: No requirement addresses arm behavior if the obstacle-detection sensor itself fails or reports invalid data. **Disposition**: Add a new requirement specifying fail-safe behavior (e.g., "...shall enter a stopped, safe state if sensor data is invalid or unavailable for more than 100ms").

**Finding 3 — Inconsistency**: SRS-3.1 specifies stopping behavior near obstacles, while SRS-5.4 states "the arm shall maintain continuous motion during pick operations" with no stated exception for obstacle-triggered stops. **Disposition**: Revise SRS-5.4 to explicitly reference SRS-3.1 as an overriding condition, resolving the contradiction before either requirement is baselined for downstream design.

**Verification process note**: All three findings were identified without reference to any design or code artifact — they are defects in the specification itself, illustrating why requirements-phase verification is treated as a distinct, load-bearing activity rather than an informal precursor to "real" testing.

### Related Topics

- The V-Model of Development and Verification
- Requirements Traceability Matrices in V&V
- IEEE 29148 Requirements Engineering Quality Attributes
- Waterfall Lifecycle V&V Activities
- Formal Inspection Techniques (Fagan Inspection) in Depth
- Validation Techniques: Stakeholder Review and Operational Scenario Analysis
- Failure Mode Specification for Safety-Relevant Requirements
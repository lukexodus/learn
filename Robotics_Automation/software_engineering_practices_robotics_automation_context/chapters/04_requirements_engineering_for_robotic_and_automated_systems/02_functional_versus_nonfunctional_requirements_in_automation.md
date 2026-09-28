## Functional Versus Non-Functional Requirements in Automation


### Overview

The functional/non-functional requirements distinction is a foundational concept in software engineering generally, but automation and robotics systems stretch and complicate the boundary in ways that pure software projects don't encounter. In automation, non-functional requirements frequently determine feasibility and safety in ways that are as binding as functional requirements—a system that performs its function perfectly but violates a timing or safety non-functional requirement is not merely "lower quality," it may be unsafe to deploy. This topic covers the distinction, common categories in the automation domain, and the ways the boundary between the two blurs in practice.

### Core Definitions

- **Functional Requirement (FR)**: describes a specific behavior or capability the system must perform—an input/output/action relationship. Example: "The system shall detect and reject parts with dimensional deviation exceeding ±0.5mm."
- **Non-Functional Requirement (NFR)**: describes a quality attribute, constraint, or characteristic of *how* the system performs its functions, rather than a discrete behavior itself. Example: "The system shall complete part inspection within 200ms per part."

**Key Points**

- A useful test: if the requirement can be satisfied by a single discrete pass/fail behavioral check independent of performance envelope, it's typically functional; if it describes a constraint that applies across many functions or the system's overall operating characteristics, it's typically non-functional.
- In automation, this test frequently breaks down (see "Blurred Boundary" section)—many "non-functional" timing or safety constraints are, in practice, as testable and binary (pass/fail) as functional requirements.

### Common Functional Requirement Categories in Automation

- **Process behaviors**: pick-and-place sequences, welding paths, assembly operations, sorting logic.
- **Sensing and detection logic**: object detection, defect classification, presence/absence sensing.
- **Communication/interface behaviors**: PLC-to-robot handshake protocols, HMI command responses, fieldbus message handling.
- **Fault handling behaviors**: what specific action occurs on a specific fault condition (e.g., "on gripper force sensor timeout, the system shall retract and signal fault code E-114").

### Common Non-Functional Requirement Categories in Automation

**1. Performance/Timing**

- Cycle time, throughput rate, latency of sensor-to-actuator response.
- Real-time determinism (worst-case execution time bounds for control loops).

**2. Reliability/Availability**

- Mean time between failures (MTBF), mean time to repair (MTTR).
- Uptime targets (e.g., "99.5% availability during production shifts").

**3. Safety**

- Safety integrity level compliance (SIL, PL, ASIL as applicable).
- Maximum force/pressure limits on human contact (ISO/TS 15066).
- Fail-safe behavior guarantees on power loss or communication failure.

**4. Environmental Robustness**

- Operating temperature/humidity range, ingress protection rating, vibration tolerance.

**5. Maintainability**

- Mean time to diagnose a fault, accessibility of field-replaceable units, diagnostic log completeness.

**6. Usability (for human-operated interfaces)**

- HMI response time, operator training time targets, error message clarity standards.

**7. Security**

- Authentication requirements for remote access, encryption standards for fleet communication, resistance to specific threat classes (network intrusion, firmware tampering).

### The Blurred Boundary in Automation

Unlike typical enterprise software, where "the app should be fast" is a soft, somewhat subjective quality goal, many automation non-functional requirements are:

- **Binary and objectively testable**, just like functional requirements (e.g., "cycle time ≤4.2 seconds" either passes or fails a timed trial—there's no partial credit).
- **Safety-determining**, not merely quality-determining. A late fail-safe response isn't a "performance issue"—it can be the difference between a safe stop and a collision.

This means the traditional heuristic ("FRs are must-have, NFRs are nice-to-have quality attributes") does not hold in automation. A more accurate framing for this domain:

```mermaid
graph TD
    A[Requirement] --> B{Describes discrete behavior/action?}
    B -- Yes --> C[Functional Requirement]
    B -- No, describes a quality/constraint --> D{Safety or hard real-time relevant?}
    D -- Yes --> E["Non-Functional but Safety-Critical<br/>(binding, not optional)"]
    D -- No --> F["Non-Functional, Quality/Optimization<br/>(tunable trade-off space)"]
```

**Key Points**

- Automation NFRs split further into: those that are **binding constraints** (safety, hard real-time, environmental survivability—non-negotiable, verified pass/fail) and those that are **optimization targets** (throughput beyond the minimum, MTBF beyond the minimum, usability polish—improvable along a spectrum without a hard pass/fail line).
- This distinction should inform verification planning: binding NFRs need the same rigor (traceability, independent verification, sign-off) as safety-relevant functional requirements; optimization-target NFRs can be tracked more loosely as continuous improvement metrics.

### Interdependency Between FRs and NFRs

In automation, functional requirements frequently cannot be assessed as satisfied independent of their associated non-functional constraints:

- A pick-and-place function (FR) is only "correct" if it also meets the cycle time (NFR) required to match upstream conveyor rate—a technically successful pick that takes 8 seconds against a 4.2-second takt time fails the system's actual purpose even though the FR "pick and place the part" was technically performed.
- A collision-avoidance function (FR) is only meaningful in combination with its response-time NFR—detecting an obstacle "eventually" doesn't satisfy the safety intent if the response isn't fast enough to stop before contact.

**Example: coupled requirement statement**



```
REQ-FN-088: The system shall detect an intrusion into the reduced-speed
            zone using the safety-rated laser scanner.
REQ-NF-089: The intrusion detection in REQ-FN-088 shall trigger a
            safety-rated stop within 150ms of detection (per PL d,
            ISO 13849-1), verified via timed trigger-to-stop
            measurement on the safety-rated control system.
```

Documenting these as explicitly linked (rather than isolated, independently-tracked requirements) helps ensure verification activities test the *combination*, not each in isolation.

### Elicitation and Documentation Practices

- **Separate but cross-referenced requirement IDs**: maintain distinct FR and NFR identifiers, but link related pairs (as in the example above) in a requirements traceability matrix so verification test cases can validate the coupled behavior.
- **Explicit "binding vs. target" tagging for NFRs**: tag each non-functional requirement as either a hard constraint (must pass, no exceptions—typically safety/regulatory-derived) or an optimization target (has a minimum acceptable value and a stretch goal), so review and test planning can apply appropriate rigor to each.
- **Quantify NFRs the same way FRs are quantified**: avoid qualitative NFR statements ("should be reliable," "should be responsive")—apply the same measurable-threshold-plus-verification-method discipline used for physical/operational constraint elicitation.

### Common Anti-Patterns

- **Treating all NFRs as lower-priority "nice to haves."** In automation, many NFRs (safety response time, environmental survivability) are as mandatory as any functional behavior and should not be deprioritized relative to FRs by default.
- **Verifying FRs in isolation from their coupled NFRs.** A pick-and-place sequence tested for correctness in a lab setting without a timing/throughput check can pass FR verification while failing to meet the actual production need.
- **Leaving safety-relevant NFRs qualitative** ("the system should stop quickly on detection") rather than quantified and standard-referenced, making objective verification impossible.
- **Failing to re-derive NFRs when FRs change.** Adding a new functional capability (e.g., a heavier payload class) without revisiting associated NFRs (cycle time, structural safety margins) that the new function may invalidate.

**Conclusion**

In automation and robotics, the functional/non-functional distinction remains a useful organizing principle, but the common assumption that NFRs are softer, more subjective, or lower-priority than FRs does not generally hold—many automation NFRs (safety response time, environmental robustness, real-time determinism) are binding, objectively testable constraints as consequential as any functional behavior. Effective requirements engineering in this domain explicitly separates binding NFRs from optimization-target NFRs, quantifies both FRs and NFRs with clear verification methods, and cross-references coupled FR/NFR pairs so that verification validates their combination rather than each in isolation.

**Related Topics**

- Eliciting Requirements from Physical and Operational Constraints
- Requirements traceability matrices linking functional, non-functional, and hazard-derived requirements
- Real-time systems requirements and worst-case execution time analysis
- ISO 13849-1 performance levels and safety function response time
- Code Review Practices for Safety-Relevant Code
- Verification and validation planning for automation systems
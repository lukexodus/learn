## Requirements Elicitation and Specification Quality


### Position Relative to Requirements-Phase Verification

This item addresses the upstream activity that produces the requirements artifact, whereas requirements-phase verification (covered previously) addresses how that artifact, once produced, is checked for quality defects. The distinction matters because elicitation quality and verification rigor are complementary rather than substitutable: a well-run verification process (formal inspection, ambiguity linting, traceability checking) can catch defects introduced during elicitation, but a systematically flawed elicitation process will generate a volume and pattern of defects that downstream verification alone struggles to fully remediate economically — some elicitation failures (eliciting from the wrong stakeholder, or never surfacing an unstated assumption) produce requirements that are internally well-formed, testable, and unambiguous, yet still wrong, and therefore invisible to verification techniques that check only the document's internal quality.

### Elicitation Techniques

**Key Points**

- **Interviews**: Structured or semi-structured one-on-one or small-group sessions with stakeholders, effective for uncovering explicit needs but prone to surfacing only what stakeholders consciously articulate — tacit knowledge (things stakeholders know but don't think to mention because they consider them obvious) is a common elicitation gap from interviews alone.
- **Workshops / Joint Application Design (JAD) sessions**: Facilitated group sessions bringing multiple stakeholder types together, useful for surfacing and resolving conflicting needs in real time and for building shared understanding across stakeholders who might otherwise hold inconsistent mental models of the system.
- **Observation / contextual inquiry**: Direct observation of stakeholders performing their actual work in its real context, specifically designed to surface the tacit-knowledge gap that interviews miss — stakeholders frequently cannot fully articulate their own workflow from memory, but will reveal it through observed behavior, including workarounds and edge cases they've stopped consciously noticing.
- **Document analysis**: Review of existing process documentation, prior system specifications, regulatory text, and standards to extract requirements from authoritative sources rather than solely from stakeholder memory — particularly important for compliance-driven requirements that stakeholders may not spontaneously mention because they treat regulatory conformance as an unstated given.
- **Prototyping-based elicitation**: Building an early, low-fidelity prototype specifically to elicit requirements through stakeholder reaction, useful when stakeholders struggle to articulate needs abstractly but can readily critique something concrete — this overlaps conceptually with the Spiral model's risk-driven prototyping, but here the prototype's purpose is eliciting requirements rather than verifying technical feasibility.
- **Use case / scenario analysis**: Systematically walking through concrete operational scenarios (including off-nominal and failure scenarios) with stakeholders to surface requirements that abstract discussion tends to miss, particularly effective for uncovering failure-mode and edge-case requirements relevant to safety-critical systems.

### The Elicitation-to-Specification Quality Chain

```mermaid
flowchart LR
    A["Stakeholder Tacit Knowledge<br/>(often incomplete, inconsistent)"] --> B["Elicitation Activity"]
    B --> C["Elicited Raw Requirements<br/>(often informal, ambiguous)"]
    C --> D["Specification / Formalization"]
    D --> E["Requirements Document"]
    E --> F["Requirements-Phase Verification"]
    F -.defects found here often trace back to.-> B
```

A key structural insight: many defects caught during requirements-phase verification (ambiguity, incompleteness, inconsistency) are downstream symptoms of an elicitation-phase root cause — an ambiguous requirement frequently reflects a stakeholder who was themselves not fully certain what they needed, and an incomplete requirement set frequently reflects an elicitation activity that engaged the wrong stakeholder population or used a technique (e.g., interviews alone) poorly suited to surfacing tacit or edge-case knowledge. This is why mature requirements engineering processes treat elicitation technique selection as itself a quality-affecting decision, not merely a scheduling or resourcing choice preceding "the real work" of specification and verification.

### Common Elicitation Failure Patterns

**Key Points**

- **Single-stakeholder bias**: Eliciting requirements from only one representative of a stakeholder group (e.g., one warehouse operator) and generalizing to the full population, missing variation in how different operators actually use the system — a frequent source of requirements that are individually well-formed but collectively incomplete relative to the true operational population.
- **Solution-framed requirements**: Stakeholders often express needs already framed as a proposed solution ("I need a button that does X") rather than the underlying need ("I need to be able to quickly override the robot's current task") — eliciting and specifying the stated solution rather than probing for the underlying need can prematurely constrain the design space and produce a requirement that is technically satisfiable but does not address the actual problem if the proposed solution turns out to be suboptimal.
- **Unstated environmental/operational assumptions**: Stakeholders describing a system's needed behavior frequently omit context they consider obvious (ambient lighting conditions, typical obstacle density, concurrent operator tasks) — this is a specific instance of the tacit-knowledge gap and is a major contributor to the environmental-condition ambiguity patterns discussed under requirements-phase verification for robotics.
- **Requirements creep from unmanaged elicitation**: Continuous informal elicitation without a defined change-control gate (a stakeholder mentioning a new need in a hallway conversation, which is then informally added to the requirements set without impact analysis) undermines both traceability and the "necessary" quality attribute, and is a common root cause of scope and schedule overruns traced back to elicitation-process weakness rather than downstream engineering failure.
- **Elicitation from a non-representative or non-authoritative source**: Eliciting safety or regulatory requirements from an engineering stakeholder's informal understanding of a regulation, rather than from the authoritative regulatory text itself (via document analysis) — a common source of a well-formed, testable requirement that nonetheless fails to actually satisfy the regulatory obligation it was intended to address.

### Specification Quality: From Elicited Input to Formal Requirement

Specification is the activity of transforming elicited (often informal, natural-language, fragmentary) stakeholder input into formal requirement statements meeting the quality attributes covered under requirements-phase verification (correct, unambiguous, complete, consistent, verifiable, feasible, traceable, necessary). This transformation is itself a skill-dependent activity with known good practices:

- **Atomic requirement decomposition**: Splitting compound stakeholder statements ("the robot should detect obstacles and stop quickly and alert the operator") into separately identified, separately traceable, separately testable atomic requirements — a compound requirement statement cannot be marked partially satisfied or partially failed without ambiguity, which undermines both verification and traceability.
- **Structured natural language templates**: Using consistent sentence templates (e.g., EARS — Easy Approach to Requirements Syntax: "While `<precondition>`, when `<trigger>`, the `<system>` shall `<response>`") to reduce ambiguity and improve consistency across a large requirement set, and to make missing preconditions or triggers visually apparent during authoring rather than only during later review.
- **Quantification of qualitative stakeholder language**: Systematically converting elicited qualitative terms ("fast," "reliable," "easy to use") into quantified, measurable requirement text during specification — this is the specification-phase activity that, if done well, prevents many of the testability defects that would otherwise be caught (more expensively, later) during formal requirements verification.
- **Explicit assumption and constraint capture**: Recording elicitation-phase assumptions (e.g., "assumes indoor, climate-controlled operating environment") as explicit, traceable constraint statements rather than leaving them as unstated context that only exists in the elicitation session's meeting notes — an assumption that is not captured in the specification is effectively invisible to every downstream V&V activity, including requirements-phase verification itself, since verification checks the specification as written, not the elicitation session that produced it.

### EARS Template: A Worked Specification Example

**Elicited stakeholder statement** (informal, from a workshop session): *"When the robot's battery gets low, if it's in the middle of a delivery, it should finish the delivery first before going to charge, unless the battery is really critically low, in which case it should just go charge right away."*

**Specification using EARS structure**, decomposed into atomic, traceable requirements:

- REQ-101: *While the robot is executing an active delivery task, when battery capacity drops below 20% (Low threshold), the system shall complete the current delivery task before initiating return-to-charging-dock navigation.*
- REQ-102: *When battery capacity drops below 8% (Critical threshold), regardless of current task state, the system shall immediately abort any active task and initiate return-to-charging-dock navigation.*
- REQ-103: *When REQ-102's critical threshold condition is triggered during an active delivery, the system shall log the interrupted delivery as incomplete and notify the fleet-management system for task reassignment.*

**Specification quality notes**: The single elicited statement contained an unstated but implied third requirement (REQ-103 — what happens to the interrupted delivery itself), surfaced only by systematically decomposing the compound statement into complete, atomic conditions; this illustrates how disciplined specification practice, applied even to informally elicited input, can catch completeness gaps before they reach formal requirements-phase verification — though formal verification remains necessary as an independent check, since specification-time diligence is not a guaranteed substitute for it.

### Requirements Elicitation for Robotics: Domain-Specific Considerations

**Key Points**

- **Multi-domain stakeholder elicitation**: Robotics systems typically require eliciting requirements from mechanical, electrical, software, and operations stakeholders simultaneously, since a single behavioral requirement (e.g., stopping distance) has implications across actuator selection, sensor placement, and control software timing — elicitation processes that engage only software stakeholders frequently miss physically-grounded constraints (e.g., actual achievable deceleration given the robot's mass and actuator torque) that later become infeasibility defects caught (expensively) at requirements-phase verification or later.
- **Operational envelope elicitation**: Robotics requirements are unusually sensitive to environmental and operational envelope assumptions (lighting, surface type, obstacle density, concurrent human activity); elicitation should explicitly probe for the full intended operational envelope rather than assuming a single "typical" scenario represents the complete deployment context — a gap directly connected to the environmental-condition ambiguity failure pattern noted under requirements-phase verification.
- **Safety stakeholder inclusion**: Given the prevalence of collaborative and shared-workspace robotics (relevant to ISO/TS 15066 and related standards), elicitation should explicitly include safety engineering and, where applicable, end-user/operator safety perspectives as a distinct stakeholder category from functional/performance stakeholders — omitting this population is a specific, documented pattern behind incomplete failure-mode requirements.

### Related Topics

- Requirements-Phase Verification Activities
- Requirements Traceability Matrices in V&V
- EARS (Easy Approach to Requirements Syntax) and Structured Requirement Templates
- Stakeholder Analysis and Requirements Validation
- Use Case and Scenario-Based Requirements Analysis
- Failure Mode Specification for Safety-Relevant Requirements
- Prototyping as an Elicitation and Risk-Reduction Technique
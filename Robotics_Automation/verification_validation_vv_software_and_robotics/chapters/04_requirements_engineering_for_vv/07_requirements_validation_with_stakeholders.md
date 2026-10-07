## Requirements Validation with Stakeholders

### Definition and the Verification/Validation Boundary Revisited

Requirements validation confirms that a requirement set, if fully satisfied, would actually meet the stakeholder's real operational need — the "are we building the right product" question, applied at the requirements phase rather than at final acceptance. This item completes a distinction introduced under Requirements-Phase Verification Activities: a requirement can pass every verification check covered throughout this chapter (unambiguous per Requirements Testability and Ambiguity Analysis, fully traceable per Requirements Traceability Matrices, cleanly derivable per Requirements-Based Test Case Derivation) while still failing validation, because none of those checks examine whether the requirement's content is actually correct relative to the stakeholder's true need — they examine only whether the requirement, whatever it says, is well-formed. Requirements validation is the activity specifically targeting that residual gap, and it is irreducibly stakeholder-dependent: no amount of internal document analysis, however rigorous, can substitute for checking the requirement against the actual person or organization whose need it purports to capture.

### Why Validation Cannot Be Fully Delegated to Verification Techniques

```mermaid
flowchart TD
    A["Stakeholder's Actual Need<br/>(exists only in stakeholder's understanding)"] -.gap.-> B["Elicited & Specified Requirement<br/>(a document)"]
    B --> C["Requirements Verification<br/>(checks document quality)"]
    C --> D{"Well-formed?"}
    D -->|Yes| E["Passes Verification"]
    D -->|Yes still| F["May still misrepresent A<br/>— requires Validation to catch"]
```

This diagram makes explicit why a requirement can be simultaneously "verified" (well-formed per every criterion in this chapter) and "invalid" (wrong relative to actual need) — verification operates entirely within the document, while validation must reach outside the document back to the stakeholder's actual, often only partially articulated, understanding. This is the same structural gap discussed under Requirements Elicitation and Specification Quality regarding tacit knowledge and solution-framed requirements: elicitation failures that survive into the specification are, definitionally, validation failures waiting to be caught, since they are frequently well-formed as written.

### Stakeholder Identification and Representation

**Key Points**

- **Direct end users**: Individuals who will operate the system — for robotics, this frequently includes both the primary operator and secondary personnel who interact with the system incidentally (e.g., warehouse staff working near, but not directly commanding, an autonomous robot) — validation that engages only primary operators risks missing needs specific to the secondary population.
- **Regulatory and compliance stakeholders**: Representatives (internal compliance staff, or external regulatory bodies where applicable) who can validate that requirements correctly and completely capture applicable regulatory obligations — as noted under Requirements Elicitation and Specification Quality, requirements engineers eliciting regulatory content from their own informal understanding rather than from an authoritative source or genuine regulatory stakeholder are a documented failure pattern this validation step specifically targets.
- **Safety stakeholders**: Distinct from functional/operational stakeholders, safety engineering representation in validation is particularly important for hazard-related and failure-mode requirements — a functionally-focused stakeholder population may validate that a requirement correctly describes desired nominal behavior while having neither the expertise nor the mandate to validate that failure-mode requirements are adequately complete.
- **Indirect/downstream stakeholders**: Parties affected by the system's operation without directly using it — for a warehouse robot, this might include facilities/maintenance staff or safety inspectors; their needs (serviceability, inspectability) are frequently validation-relevant even though they were not the primary audience during elicitation.
- **Representativeness risk**: As introduced under Requirements Elicitation and Specification Quality's single-stakeholder-bias failure pattern, a validation activity that engages only one representative of a stakeholder population, and that individual happens to be atypical, produces a "validated" requirement set that is not actually representative — mature validation processes explicitly consider stakeholder population diversity, not merely stakeholder category coverage.

### Validation Techniques

**Stakeholder review / walkthrough**: The requirements author or a facilitator walks stakeholders through the requirement set (or a representative subset for large specifications), soliciting explicit confirmation or objection per requirement or per requirement group — distinct from a requirements verification inspection (which uses a trained reviewer applying quality-attribute checklists) in that the reviewer here is the actual stakeholder whose need is being checked, not a requirements-engineering peer.

**Prototyping-based validation**: Presenting a working or partially-working prototype and observing/eliciting stakeholder reaction against actual system behavior rather than written requirement text — particularly effective for validating requirements stakeholders struggled to fully articulate during elicitation (directly connecting to the prototyping-based elicitation technique discussed under Requirements Elicitation and Specification Quality; the same artifact often serves both elicitation and validation purposes across iterative refinement cycles, especially in Spiral or Agile-influenced processes).

**Operational scenario walkthroughs**: Presenting concrete, narrative operational scenarios (a full task from start to finish, including off-nominal branches) and asking stakeholders to confirm the specified requirement set would actually produce correct, acceptable behavior throughout the scenario — this technique is specifically effective at catching validation gaps in the interaction *between* multiple individually-valid requirements, since a scenario walkthrough exercises requirement combinations rather than requirements in isolation, unlike requirement-by-requirement review.

**Acceptance criteria co-authoring**: Involving stakeholders directly in authoring the acceptance test criteria for their own requirements (conceptually related to the Behavior-Driven Development Given/When/Then format introduced under Agile and Iterative Development V&V Integration) — the act of a stakeholder attempting to specify what "success" concretely looks like for their own stated need frequently surfaces validation gaps that passive review of an already-written requirement misses, since authoring acceptance criteria forces active engagement with the requirement's actual implications rather than passive assent.

**Formal validation reviews / System Requirements Review (SRR)**: A structured, often milestone-gated review (introduced as a phase-gate concept under Waterfall Lifecycle V&V Activities) with formal stakeholder sign-off, typically required in regulated and defense/aerospace programs as documented evidence that validation, not merely verification, occurred before the requirement baseline is frozen for downstream design work.

### Validation Findings vs. Verification Findings: A Contrast

| Aspect | Verification Finding (example) | Validation Finding (example) |
| --- | --- | --- |
| Nature of defect | "Requirement uses the ambiguous term 'quickly'" | "This requirement, though clearly stated, doesn't address what operators actually need during a shift changeover" |
| Who can identify it | A trained requirements reviewer, without necessarily being a domain stakeholder | Requires a domain stakeholder's engagement; a requirements engineer alone typically cannot identify this |
| Detectable via document analysis alone? | Yes | Generally no |
| Typical technique | Formal inspection, ambiguity checklist, NLP tooling | Stakeholder walkthrough, prototyping, scenario analysis |
| Resulting change | Rewording for clarity | Potentially substantive addition, removal, or reframing of the requirement's content |

A mature requirements process runs both checks, understanding they catch structurally different defect classes — a program that performs extensive requirements-phase verification (formal inspection, automated ambiguity linting, rigorous traceability) but skips or under-resources stakeholder validation can produce a requirement set that is exceptionally well-formed and completely wrong relative to actual need, a failure mode verification metrics alone would not reveal, since verification metrics (ambiguity count, traceability coverage percentage) can look excellent even for a fundamentally misdirected requirement set.

### Validation Timing Across Lifecycle Models

Consistent with this curriculum's earlier lifecycle coverage, validation timing and cadence differ structurally by lifecycle model:

- **Waterfall/V-Model**: Validation concentrated at defined milestones — an early System Requirements Review validating the initial baseline, and final Acceptance Testing validating the delivered system against the (by then long-fixed) original requirements; a validation gap discovered only at final acceptance is maximally expensive to correct, consistent with the cost-of-defect-discovery curve discussed under Waterfall Lifecycle V&V Activities.
- **Spiral**: Validation is structurally embedded in Quadrant 4 of every spiral cycle (see Spiral and Incremental Lifecycle Models) — stakeholder review occurs at every cycle by design, substantially reducing the risk of a validation gap surviving undetected to project end, since the risk-driven repetition explicitly includes repeated validation checkpoints rather than a single late one.
- **Agile/Iterative**: Validation occurs continuously via sprint reviews and ongoing product owner engagement (see Agile and Iterative Development V&V Integration) — the product owner role is frequently the primary, continuously-available validation stakeholder proxy, which improves validation frequency but introduces a representativeness risk if the product owner does not adequately represent the full stakeholder population (the single-stakeholder-bias pattern, recurring here in an Agile-specific form).

### Validation Challenges Specific to Robotics

**Key Points**

- **Stakeholders cannot always accurately predict their reaction to autonomous behavior in the abstract**: Operators asked to validate a written requirement describing autonomous obstacle-avoidance behavior frequently cannot fully anticipate whether that behavior will feel safe, predictable, or trustworthy until they observe it directly — this is a specific, well-documented reason prototyping-based and scenario-walkthrough validation techniques are disproportionately emphasized in robotics requirements validation relative to domains with less novel or less physically embodied behavior.
- **Multi-stakeholder validation across physically distinct roles**: As introduced under Requirements Elicitation and Specification Quality, robotics validation frequently requires engaging stakeholders across mechanical, electrical, software, safety, and operational roles simultaneously, since a requirement validated as correct by a software-focused stakeholder population may still be physically infeasible or operationally problematic from a perspective that population was never asked to represent.
- **Validating requirements for emergent, non-deterministic, or learned behavior**: Where a robotic system's behavior is partly governed by machine learning components (as discussed under International and Domain-Specific V&V Standards Landscape's coverage of UL 4600's safety-case approach), stakeholders may struggle to validate a requirement whose precise realized behavior is not fully predictable from the requirement text alone — an active area where validation techniques (extensive scenario-based prototyping, staged exposure to increasingly realistic operational conditions) are still maturing relative to established practice for deterministic systems. [Inference] Specific best-practice validation techniques for ML-influenced robotic behavior requirements are an evolving area of both industry practice and standards development, and should be treated as such rather than as a settled methodology.

### Example: Validation Finding from an Operational Scenario Walkthrough

**Scenario**: A stakeholder walkthrough of requirements for a warehouse robot's shift-changeover behavior, using a concrete operational scenario rather than isolated requirement review.

**Requirement set under review**: Individually well-formed, verified requirements specifying that the robot completes its current task, returns to a designated parking location, and enters a low-power idle state at the scheduled shift-end time.

**Validation finding, surfaced only through the scenario walkthrough** (not through prior requirements-phase verification, since each individual requirement was well-formed): A warehouse operations stakeholder, walking through the full shift-changeover scenario narrative, points out that the requirement set says nothing about what happens if the robot's "current task" is not completable before shift-end (e.g., it is mid-delivery when the scheduled shift-end time arrives) — the individually well-formed requirements, when combined in the actual operational scenario, leave this common real-world case entirely unaddressed, a gap invisible to per-requirement verification review but immediately obvious to a stakeholder walking through the realistic end-to-end scenario.

**Disposition**: A new requirement is added specifying task-interruption behavior at shift-end (e.g., complete task if less than 2 minutes remaining, otherwise pause and flag for next-shift resumption), traced back to this specific validation finding — the finding is then fed back into requirements-phase verification (the new requirement must itself pass the ambiguity/testability/traceability checks covered earlier in this chapter) before being added to the baseline, illustrating that validation and verification function as complementary, mutually reinforcing activities rather than a one-time sequential handoff.

### Related Topics

- Requirements-Phase Verification Activities
- Requirements Elicitation and Specification Quality
- Requirements Traceability Matrices
- Agile and Iterative Development V&V Integration — Product Owner as Validation Proxy
- Spiral and Incremental Lifecycle Models — Risk-Driven Prototyping
- Behavior-Driven Development and Acceptance Criteria Co-Authoring
- UL 4600 Safety Case Approach for Autonomous Systems
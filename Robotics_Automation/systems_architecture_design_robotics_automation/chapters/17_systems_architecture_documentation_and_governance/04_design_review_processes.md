## Design Review Processes


### Overview

Design review processes are formal, scheduled evaluations at which a system's design artifacts are examined by qualified reviewers against defined criteria before the design proceeds to the next lifecycle phase. In robotics and automation systems engineering, design reviews serve as governance gates that catch defects, verify traceability, and confirm readiness before resource-intensive downstream activities (fabrication, integration, certification submission) begin. The practice is formalized in systems engineering standards such as **ISO/IEC/IEEE 15288** (systems life cycle processes) and is a mandatory milestone structure in aerospace (NASA/DoD systems engineering handbooks), automotive (ISO 26262 confirmation reviews), and industrial functional safety programs (IEC 61508).

### Standard Review Gate Sequence

```mermaid
flowchart LR
    A[Requirements Baseline] --> B[System Requirements Review - SRR]
    B --> C[Preliminary Design]
    C --> D[Preliminary Design Review - PDR]
    D --> E[Detailed Design]
    E --> F[Critical Design Review - CDR]
    F --> G[Implementation]
    G --> H[Test Readiness Review - TRR]
    H --> I[Verification and Validation]
    I --> J[Production/Operational Readiness Review]
```

**Key Points:**

- **System Requirements Review (SRR)** — confirms requirements are complete, unambiguous, verifiable, and traceable to stakeholder needs before design work is authorized.
- **Preliminary Design Review (PDR)** — confirms the architecture and major design decisions are sound and requirements are allocated to subsystems, before detailed design effort is committed.
- **Critical Design Review (CDR)** — confirms the detailed design is complete, traceable, and ready for implementation/fabrication; this is typically the gate at which design is baselined.
- **Test Readiness Review (TRR)** — confirms test procedures, environments, and entry criteria are in place before formal verification testing begins.

**[Inference]** The exact naming and number of gates varies by program and industry (e.g., automotive programs often use "Gate Reviews" numbered G0–G5 rather than SRR/PDR/CDR terminology), but the underlying purpose — phased, criteria-based authorization to proceed — is consistent across frameworks.

### Review Types by Scope

| Review Type | Scope | Typical Participants |
| --- | --- | --- |
| Peer review / walkthrough | Single artifact (module, drawing, document section) | Author + 2–4 peer reviewers |
| Design review (formal) | Subsystem or full-system design at a lifecycle gate | Cross-functional team, independent reviewers, safety representative |
| Safety review | Hazard analysis, safety case, safety-relevant design elements | Independent safety assessor, systems engineer, domain SMEs |
| Change review (CCB) | Delta to an already-baselined design | Change Control Board |

### Entry and Exit Criteria

A well-governed review defines explicit entry criteria (what must be ready before the review can be held) and exit criteria (what must be true for the review to close successfully):

**Entry Criteria (example: CDR)**

- All detailed design documents complete and internally consistent
- Traceability matrix links every requirement to a design element
- Interface Control Documents baselined for all external interfaces
- Preliminary safety analysis updated to reflect detailed design

**Exit Criteria (example: CDR)**

- All major review findings (Category 1) closed or have an approved disposition
- Design baseline formally approved by the review board
- Action items assigned with owners and due dates for any Category 2 findings

### Finding Categorization

Findings raised during review are typically triaged by severity to focus closure effort:

| Category | Description | Closure Requirement |
| --- | --- | --- |
| Category 1 (Critical) | Safety-relevant, blocks requirement satisfaction | Must close before exiting the review gate |
| Category 2 (Major) | Significant but not blocking | Tracked action item with committed closure date |
| Category 3 (Minor) | Editorial, clarification, or low-risk observation | Closure at author's discretion, tracked for completeness |

### Review Process Flow

```mermaid
flowchart TD
    A[Review Package Submitted] --> B{Entry Criteria Met?}
    B -->|No| C[Return to Author]
    B -->|Yes| D[Reviewer Independent Analysis]
    D --> E[Review Meeting: Findings Discussed]
    E --> F[Findings Categorized]
    F --> G{Category 1 Findings?}
    G -->|Yes| H[Rework + Re-review]
    G -->|No| I[Exit Criteria Verified]
    I --> J[Baseline Approved / Gate Passed]
```

### Example: Review Finding Record

```json
{
  "finding_id": "CDR-2026-0037",
  "review": "Critical Design Review - Mobile Base Controller",
  "category": 1,
  "description": "Watchdog timeout (200ms) exceeds worst-case safety reaction time budget (150ms) allocated in hazard HAZ-009",
  "raised_by": "Independent Safety Assessor",
  "affected_artifact": "control_loop_timing_spec.md, section 4.2",
  "disposition": "Design change required",
  "owner": "Controls Team Lead",
  "due_date": "2026-10-15",
  "status": "open"
}
```

### Independent Review and Objectivity

**Key Points:**

- Safety-relevant design reviews typically require at least one reviewer who is **organizationally independent** from the design team, to avoid confirmation bias and ensure impartial evaluation — a requirement made explicit in IEC 61508's concept of "functional safety assessment" independence.
- Peer reviews (informal walkthroughs) are useful for early defect detection but do not substitute for a formal, criteria-gated design review when certification evidence is required, since peer reviews typically lack the documented entry/exit criteria and independent sign-off that certifiers expect.
- Review records themselves become configuration-managed artifacts and evidence within the safety case, tracing each design element to the review that approved it.

### Design Review Checklists (Representative Categories)

- **Traceability**: Does every requirement map to a design element? Does every design element map back to a requirement?
- **Interface consistency**: Do all Interface Control Documents referenced by this design remain consistent with the design as presented?
- **Safety coverage**: Does the design address every hazard and mitigation identified in the current hazard analysis baseline?
- **Non-functional budgets**: Does the design meet allocated timing, power, weight, and reliability budgets?
- **Testability**: Can every design claim be verified by a defined test method?
- **Manufacturability/Buildability** (hardware): Are tolerances, materials, and assembly processes feasible at the target production volume?

### Common Pitfalls

- **Review as rubber stamp**: holding the review meeting without genuine independent pre-analysis, reducing the gate to a formality that fails to catch defects before they propagate downstream.
- **Undefined exit criteria**: closing a review gate without explicit, checked criteria, leading to ambiguity about whether the design is actually ready to proceed.
- **Missing independence on safety-relevant findings**: allowing the design team alone to adjudicate safety-relevant findings, undermining the objectivity certifiers expect.
- **Finding backlog accumulation**: allowing Category 2 findings to accumulate unresolved across multiple gates, eroding the traceability and validity of the current design baseline.
- **Review package incompleteness**: submitting for review before entry criteria are genuinely met, wasting reviewer effort and delaying the actual gate decision.

### SVG: Review Gate Decision Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.decision { fill: #fdf3d8; stroke: #8a6d1a; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.2; marker-end: url(#arrow5); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">Review Gate Decision Structure (svg_diagram)</text>
<rect x="10" y="90" width="160" height="50" class="box" />
<text x="20" y="120" class="lbl">Design Package</text>
<polygon points="230,70 340,115 230,160 120,115" class="decision" />
<text x="150" y="112" class="lbl">Entry Criteria</text>
<text x="150" y="128" class="lbl">Met?</text>
<rect x="400" y="30" width="160" height="50" class="box" />
<text x="415" y="60" class="lbl">Independent Review</text>
<rect x="400" y="150" width="160" height="50" class="box" />
<text x="415" y="180" class="lbl">Return to Author</text>
<rect x="620" y="30" width="70" height="50" class="box" />
<text x="628" y="60" class="lbl">Gate</text>
<line x1="170" y1="115" x2="225" y2="115" class="arrow" />
<line x1="340" y1="105" x2="395" y2="60" class="arrow" />
<line x1="340" y1="130" x2="395" y2="170" class="arrow" />
<line x1="560" y1="55" x2="615" y2="55" class="arrow" />
</svg>

**Next Steps:**

- Peer review vs. formal gate review process design
- Independent safety assessment and functional safety assessor qualification
- Traceability matrix construction and automated traceability verification
- Action item / finding tracking systems and closure metrics
- Integrating design review evidence into the certification safety case
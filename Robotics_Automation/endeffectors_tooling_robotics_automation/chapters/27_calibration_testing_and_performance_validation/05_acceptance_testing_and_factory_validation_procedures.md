## Acceptance Testing and Factory Validation Procedures

### Overview

Acceptance testing and factory validation procedures formalize the transition point at which a completed tool or system is demonstrated to meet its documented requirements before being accepted by the customer or released to production, providing a structured, documented checkpoint distinct from the developmental testing (endurance, environmental, functional) covered elsewhere in this chapter. Where earlier testing activities validate specific performance characteristics during development, acceptance testing is typically a comprehensive, formally witnessed demonstration against the complete requirements specification (per requirements capture and specification for custom tooling), serving as the contractual or organizational basis for formally accepting the tool as complete and compliant.

### Factory Acceptance Testing (FAT) vs Site Acceptance Testing (SAT)

#### Factory Acceptance Testing (FAT)

Conducted at the tooling supplier's or integrator's facility, typically before shipment, FAT demonstrates the tool's functional performance under controlled factory conditions, verifying the equipment meets its specification before the time and cost of shipping and on-site installation are incurred.

- **Key Points**: FAT conditions, even when designed to be representative, cannot fully replicate the actual production site's environment, integration with the final production robot/PLC/cell configuration, or the actual production part variation the tool will encounter in service; FAT therefore validates the tool's standalone performance and functional compliance, while full system-level validation under actual production conditions remains a distinct, subsequent activity.

#### Site Acceptance Testing (SAT)

Conducted after installation at the actual production site, integrated with the actual production robot, PLC, and cell infrastructure, SAT validates that the tool performs correctly in its actual deployment context—capturing any integration issues, environmental differences, or production-part-variation issues that FAT's more controlled, standalone conditions could not fully surface.

- **Key Points**: The FAT-then-SAT sequence reflects a risk-reduction strategy—identifying and resolving as many issues as possible in the controlled FAT environment (where troubleshooting and rework are generally faster and less costly) before the tool moves to the production site, while recognizing that SAT remains necessary because some issues (integration-specific coordination behavior per robot controller and PLC coordination with end-of-arm tooling, actual site environmental conditions, real production part variation) can only be fully validated in the actual deployment context.

### Acceptance Test Plan Development

#### Traceability to Requirements Specification

A well-structured acceptance test plan explicitly traces each test item back to a specific requirement documented in the original specification (per requirements capture and specification for custom tooling), ensuring the test plan comprehensively covers the agreed requirements rather than an ad hoc or incomplete subset, and providing the documentation trail needed to demonstrate formal compliance at test completion.

| Requirement ID | Requirement | Test Method | Acceptance Criteria |
| --- | --- | --- | --- |
| FUNC-01 | Grip force ≥45N per finger | Load cell measurement, 20 cycles | Mean ≥45N, ±3σ within tolerance |
| PERF-02 | Cycle contribution ≤1.8s | Timed motion cycle, 20 cycles | Mean ≤1.8s |
| ENV-03 | IP65 minimum ingress protection | IEC 60529 test method | Passes without water ingress |
| SAFE-04 | Fail-closed on air supply loss | Simulated air loss during hold | Gripper remains closed |
| INT-05 | Compatible with ISO 9409-1-50-4-M6 flange | Physical fit check | Confirmed mechanical fit |

#### Test Procedure Documentation

Each test item is typically documented with a specific, repeatable procedure (test setup, exact steps, measurement method, and pass/fail criteria) sufficiently detailed that the test can be executed consistently regardless of which specific personnel perform it, and reviewed and agreed upon by both the tooling supplier/integrator and the customer/accepting party before testing begins, avoiding disputes over test methodology or acceptance criteria interpretation during or after the test itself.

#### Witnessing and Sign-Off Protocol

Formal acceptance testing, particularly FAT, is commonly conducted with the customer's representative present (witnessed testing) or, where on-site witnessing is not practical, via a documented procedure with photographic/video evidence and a formal report reviewed remotely, with each test item's result formally recorded and signed off by both parties, creating the documented record that constitutes formal acceptance.

### Acceptance Testing Workflow

```mermaid
flowchart TD
    A[Requirements specification finalized] --> B[Develop acceptance test plan: traced to each requirement]
    B --> C[Review and agree test plan with customer/accepting party]
    C --> D[Complete development testing: endurance, environmental, functional]
    D --> E[Execute Factory Acceptance Testing at supplier facility]
    E --> F{All FAT items pass?}
    F -->|No| G[Root cause and corrective action]
    G --> E
    F -->|Yes| H[Formal FAT sign-off]
    H --> I[Ship and install at production site]
    I --> J[Execute Site Acceptance Testing: integrated with production cell]
    J --> K{All SAT items pass?}
    K -->|No| L[Root cause: tool, integration, or site-specific issue]
    L --> M{Resolvable on-site?}
    M -->|Yes| N[Corrective action on-site]
    N --> J
    M -->|No| O[Return to supplier for rework]
    O --> E
    K -->|Yes| P[Formal SAT sign-off / final acceptance]
```

### Acceptance Test Coverage Areas

#### Functional Performance Verification

Direct verification against the documented functional requirements—grip force, cycle time, repeatability (per grip force and repeatability measurement methods)—typically using the same or closely comparable measurement methods established during development validation, but now executed as a formal, witnessed demonstration against the specific agreed acceptance criteria rather than as an internal development validation exercise.

#### Safety and Interlock Verification

Direct demonstration of documented safety requirements (per the safety requirements discussed under requirements capture and specification for custom tooling)—fail-safe behavior on power/air loss, interlock behavior per the coordination architecture discussed under robot controller and PLC coordination with end-of-arm tooling, and compliance with any applicable safety standard requirements—is typically included as a mandatory, non-negotiable acceptance test category given its direct bearing on personnel safety, generally tested even where time constraints might otherwise pressure reduction of test scope in other areas.

#### Interface and Integration Verification

Physical and electrical/network interface compatibility checks (tool-changer coupling fit, I/O/fieldbus communication verification per digital and analog I/O signal control for tooling and fieldbus and industrial network integration, TCP calibration procedure execution per tool center point calibration procedures) confirm the tool integrates correctly with its intended robot and cell infrastructure, distinct from but complementary to the tool's own standalone functional performance.

#### Documentation and Deliverable Completeness

Acceptance testing commonly extends beyond pure technical performance to verify that agreed documentation deliverables (fastener schedules, service procedures, and configuration records per design for assembly and field serviceability, I/O specifications, calibration procedures) have been delivered and are complete and accurate, since incomplete documentation can undermine the accepting organization's ability to operate and maintain the tool even if the tool itself performs correctly.

### Non-Conformance Handling

When an acceptance test item fails to meet its criteria, a structured non-conformance process typically applies: documenting the specific failure and its observed conditions, conducting root cause investigation (distinguishing a genuine design or build deficiency from a test setup or procedural issue, similar to the test-artifact-versus-genuine-failure distinction discussed under endurance and cycle-life testing protocols and environmental and stress testing for industrial tooling), implementing and verifying a corrective action, and re-testing the specific failed item (and, depending on the nature of the fix, potentially related items that could have been affected by the corrective action) before proceeding.

- **Key Points**: A non-conformance affecting a single, isolated test item generally does not require re-executing the entire test plan from the beginning, but the retest scope should reasonably account for any other test items that could plausibly be affected by the corrective action taken, rather than narrowly re-testing only the originally failed item in isolation when a broader effect is plausible.

### Acceptance Criteria Documentation Structure (Illustrative)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240" font-family="sans-serif">
<title>Requirements-to-Acceptance Test Traceability Chain (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold">Requirements-to-Acceptance Traceability (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" rx="6" fill="#5b8def" fill-opacity="0.3" stroke="#5b8def" />
<text x="45" y="90" font-size="11">Specification Requirement</text>
<line x1="170" y1="85" x2="230" y2="85" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="230" y="60" width="140" height="50" rx="6" fill="#5cb85c" fill-opacity="0.3" stroke="#5cb85c" />
<text x="245" y="85" font-size="11">Acceptance Test</text>
<text x="245" y="100" font-size="11">Method + Criteria</text>
<line x1="370" y1="85" x2="430" y2="85" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="430" y="60" width="140" height="50" rx="6" fill="#f0ad4e" fill-opacity="0.3" stroke="#f0ad4e" />
<text x="445" y="85" font-size="11">Witnessed Result</text>
<text x="445" y="100" font-size="11">+ Sign-off Record</text>
<text x="30" y="150" font-size="10" fill="#555">Every requirement item traces to a specific test method and criterion,</text>

<text x="30" y="168" font-size="10" fill="#555">and every test result is formally recorded, supporting a demonstrable</text>

<text x="30" y="186" font-size="10" fill="#555">and auditable compliance record at project close-out.</text>

</svg>

### Practical Considerations

- **Distinguishing acceptance testing from ongoing production validation**: Acceptance testing validates a specific tool unit (or, for a production run, a representative sample or first-article unit) at a specific point in time against the agreed specification; it is distinct from the ongoing statistical process control and condition monitoring discussed under grip force and repeatability measurement methods and digital twin and simulation integration for tooling behavior, which track performance continuously over the tool's operational life after acceptance rather than at a single formal milestone.
- **Managing scope and schedule pressure on test rigor**: Acceptance testing, particularly when positioned at a critical program milestone with schedule pressure to complete shipment or project close-out, can face pressure to reduce test scope or accept marginal results; maintaining the agreed test plan's rigor (particularly for safety-related items, per the safety verification discussion above) rather than compromising it under schedule pressure is a generally recognized good practice, with any genuinely justified scope reduction handled through a documented, mutually agreed change to the test plan rather than an informal, undocumented departure from it.
- **First-article vs full-production-run testing**: For a production run of multiple identical tools, acceptance testing is commonly performed in full on a first-article unit, with subsequent production units potentially subject to a reduced, targeted verification test (rather than the full acceptance test suite) based on the assumption of consistent manufacturing process control; the appropriate reduced test scope for subsequent units is a risk-based decision informed by the process consistency confidence and the criticality of the application, rather than a universal default ratio. [Unverified: the specific extent of reduced testing appropriate for subsequent production units is program- and risk-specific and not stated as a fixed universal practice here.]
- **Retention of acceptance records**: Acceptance test records, once completed and signed off, are typically retained as part of the tool's permanent documentation record (alongside the fastener schedules, calibration records, and service procedures discussed under design for assembly and field serviceability), supporting future troubleshooting, warranty discussions, and, where relevant, regulatory or customer audit requirements over the tool's operational life.

### Example: FAT/SAT Sequence for a Custom Multi-Station Gripper System

A custom gripper system, developed under a formal supply contract, underwent the full FAT/SAT acceptance sequence before final project close-out.

- **FAT execution**: At the integrator's facility, the gripper system was tested against its full traced acceptance test plan using a bench-mounted representative robot flange and a controlled test environment, with the customer's engineering representative present as a witness; all functional, safety, and interface test items passed, with one minor non-conformance (a grip confirmation threshold requiring adjustment for one part variant) identified, corrected, and successfully re-tested before formal FAT sign-off.
- **Shipment and installation**: Following FAT sign-off, the system was shipped and installed at the customer's production facility, integrated with the actual production robot and PLC per the coordination architecture established during the original design (per robot controller and PLC coordination with end-of-arm tooling).
- **SAT execution**: SAT testing, conducted with the tool integrated into the actual production cell and tested against actual production parts (rather than the representative test parts used during FAT), surfaced a cycle-time item running slightly outside its target specification due to an interaction with the actual production cell's part-presentation timing not fully replicated during FAT's more isolated test conditions—illustrating the FAT/SAT distinction discussed above, where SAT captured an integration-specific issue FAT's controlled, standalone environment did not surface.
- **Resolution and final acceptance**: The cycle-time issue was resolved through a minor adjustment to the robot motion program's approach trajectory (a cell-level coordination adjustment rather than a tool hardware issue), re-tested successfully, and the full SAT test plan was completed and formally signed off, constituting final acceptance and project close-out with the complete FAT and SAT documentation retained as the formal acceptance record.

### Related Topics

- Requirements capture and specification for custom tooling (source of traced acceptance criteria)
- Grip force and repeatability measurement methods (functional test methods reused in acceptance testing)
- Robot controller and PLC coordination with end-of-arm tooling (SAT integration verification scope)
- Design for assembly and field serviceability (documentation deliverables verified at acceptance)
- Endurance and cycle-life testing protocols (development validation preceding formal acceptance testing)
- Environmental and stress testing for industrial tooling (development validation preceding formal acceptance testing)
- Change management and non-conformance corrective action processes for industrial equipment contracts
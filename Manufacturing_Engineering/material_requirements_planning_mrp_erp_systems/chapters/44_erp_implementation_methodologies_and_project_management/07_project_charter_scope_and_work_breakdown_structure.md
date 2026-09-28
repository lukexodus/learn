## Project Charter, Scope, and Work Breakdown Structure


### Overview

The project charter, scope statement, and Work Breakdown Structure (WBS) are the three foundational project management artifacts that formally establish an ERP implementation's authority, boundaries, and decomposed work plan. These artifacts are typically produced during the Initiation/Discovery or Prepare phase of the ERP project lifecycle (regardless of which vendor methodology is applied — SAP Activate's Prepare, Oracle TCM's Engage/Drive, or a generic Waterfall/hybrid Initiation phase) and serve as the reference documents against which scope creep, resource allocation, and schedule performance are subsequently measured throughout the project.

While often treated as boilerplate documentation exercises, these artifacts have direct governance consequences: a poorly defined charter creates ambiguity about decision authority; a vague scope statement invites uncontrolled scope creep; and an inadequate WBS makes cost and schedule estimation unreliable from the outset.

### Project Charter

#### Purpose and Function

The project charter is the formal document that authorizes the project's existence, grants the project manager authority to apply organizational resources, and establishes the project's foundational parameters. It functions as the constitutional document of the project — later disputes about authority, scope, or objectives are resolved by reference back to the charter.

#### Core Charter Components

| Component | Content |
| --- | --- |
| Project purpose/justification | The business problem or opportunity driving the project, linked to the approved business case |
| Measurable objectives and success criteria | Specific, quantifiable definitions of project success (e.g., "reduce invoice processing time by 60%" rather than "improve efficiency") |
| High-level requirements | Summary of key functional and non-functional requirements, at a level of detail appropriate for charter (not full requirements specification) |
| High-level scope description | Boundary statement of what is and is not included, elaborated further in the scope statement |
| High-level risks | Key risks identified at project initiation, to be elaborated in a detailed risk register |
| Summary milestone schedule | Major milestone dates without full WBS-level detail |
| Summary budget | Approved budget envelope, referencing the business case financial analysis |
| Project approval requirements | What constitutes project success and who signs off on it |
| Assigned project manager and authority level | Named PM and the explicit scope of their decision authority (e.g., change approval thresholds they can approve independently vs. those requiring escalation) |
| Sponsor and stakeholder list | Named executive sponsor and key stakeholders, referencing the sponsorship structure established during business case approval |

#### Charter Authorization

The charter is typically signed by the executive sponsor (or sponsoring body, in a formal governance structure) as the instrument that formally authorizes the project to proceed and commit resources — distinct from business case approval, which authorizes the *investment*, while the charter authorizes the *project team* to execute against that investment.

### Scope Statement

#### Purpose and Function

While the charter provides a high-level scope summary, the detailed **project scope statement** (sometimes called a Scope Definition Document or, in some ERP methodologies, folded into a Statement of Work) elaborates the specific boundaries of what the project will and will not deliver, providing the basis against which all subsequent change requests are evaluated.

#### Core Scope Statement Components

- **Product scope description** — the specific modules, functional areas, and business processes in scope (e.g., "General Ledger, Accounts Payable, Accounts Receivable, Fixed Assets for Finance; Purchase Requisition through Purchase Order for Procurement")
- **Deliverables** — the tangible outputs the project will produce (configured system, migrated data, trained users, documentation)
- **Acceptance criteria** — objective, testable conditions that must be met for deliverables to be accepted
- **Explicit exclusions** — items deliberately out of scope, stated explicitly to prevent later ambiguity (e.g., "Inventory Management is explicitly out of scope for this phase and will be considered in a future phase")
- **Constraints** — externally imposed limitations (fixed go-live date tied to a fiscal year boundary, fixed budget ceiling, mandated technology platform)
- **Assumptions** — conditions assumed true for planning purposes, which if invalidated would require scope or schedule reassessment (e.g., "assumes legacy system data is available in a specified format by a specified date")

#### Scope Boundary Precision for ERP

ERP scope statements benefit from precision beyond generic project scope documents because of the cross-functional nature of ERP systems:

- **Module-level scope** — precisely which modules are in scope (Finance, HR, Procurement, Inventory, etc.)
- **Process-level scope within modules** — even within an in-scope module, specific sub-processes may be excluded (e.g., core General Ledger in scope, but multi-currency consolidation excluded for a later phase)
- **Organizational unit scope** — which departments, business units, or (for LGU context) which specific offices or service areas are included in the initial rollout versus a later wave
- **Integration scope** — which external systems will be integrated versus manually bridged, and the direction/nature of each integration (real-time vs. batch, one-way vs. bidirectional)
- **Data scope** — which historical data periods will be migrated versus left in a legacy archive system

[Inference] The practice of stating explicit exclusions (not just inclusions) is widely recommended specifically because ambiguity about what is *not* included is a more common source of scope disputes in ERP projects than ambiguity about what is included — stakeholders tend to assume adjacent functionality is included unless explicitly told otherwise.

### Work Breakdown Structure (WBS)

#### Purpose and Function

The Work Breakdown Structure is a hierarchical decomposition of the total scope of work into smaller, more manageable components, organized around project deliverables rather than organizational departments or job titles. The WBS is the foundation for schedule development, cost estimation, resource assignment, and progress tracking — each WBS element becomes a unit against which cost, schedule, and quality can be independently measured.

#### WBS Construction Principles

- **100% Rule** — the WBS must capture 100% of the work defined by the project scope, including project management work itself, with no gaps and no work included that falls outside the approved scope
- **Deliverable-oriented decomposition** — WBS elements represent outcomes/deliverables ("Configured Chart of Accounts," "Migrated Vendor Master Data") rather than activities or verbs, distinguishing the WBS from the subsequent activity/task schedule built from it
- **Mutually exclusive elements** — no work should be represented in more than one WBS branch, to avoid double-counting cost and effort
- **Decomposition to the "work package" level** — decomposition continues until each lowest-level element (a "work package") is small enough to reliably estimate cost, duration, and required resources, and to assign clear ownership

#### Typical ERP WBS Structure (Illustrative)

```mermaid
flowchart TD
    A[ERP Implementation Project] --> B[1. Project Management]
    A --> C[2. Finance Module]
    A --> D[3. Procurement Module]
    A --> E[4. Data Migration]
    A --> F[5. Integration]
    A --> G[6. Training & Change Management]
    A --> H[7. Testing]
    A --> I[8. Deployment/Cutover]
    C --> C1[2.1 General Ledger Configuration]
    C --> C2[2.2 Accounts Payable Configuration]
    C --> C3[2.3 Financial Reporting Setup]
    E --> E1[4.1 Data Mapping]
    E --> E2[4.2 Extraction Scripts]
    E --> E3[4.3 Cleansing & Validation]
    E --> E4[4.4 Mock Conversion Cycles]
```

A typical ERP WBS Level 1 breakdown mirrors the major functional/technical workstreams: project management, each in-scope module or functional area, data migration, integration, training/change management, testing, and deployment/cutover — with each branch further decomposed to the work-package level appropriate for the project's scale.

#### WBS Dictionary

A WBS is typically accompanied by a **WBS Dictionary** — a supporting document providing detailed information for each WBS element, including:

- Detailed scope description of that specific work package
- Responsible party/owner
- Acceptance criteria for that specific deliverable
- Resource requirements
- Cost estimate
- Dependencies on other WBS elements

The WBS Dictionary is what makes the WBS actionable rather than a purely visual/organizational artifact — without it, WBS elements remain labels without the operational detail needed for estimation and assignment.

#### From WBS to Schedule

The WBS itself is a decomposition of *scope* (what work exists), not a schedule (when work happens or in what sequence). The project schedule is subsequently built by:

1. Defining activities required to complete each work package
2. Sequencing activities based on dependencies
3. Estimating activity durations and resource requirements
4. Developing the schedule (e.g., via critical path method) from the sequenced, estimated activities

This distinction is important in ERP projects specifically because a common error is conflating the WBS with the schedule, leading to a WBS that is really a disguised task list with implied sequencing — undermining the WBS's value as a stable scope-tracking reference independent of schedule changes.

### Relationship Between Charter, Scope, and WBS

```mermaid
flowchart LR
    A[Business Case - Approved] --> B[Project Charter]
    B --> C[Detailed Scope Statement]
    C --> D[Work Breakdown Structure]
    D --> E[WBS Dictionary]
    D --> F[Schedule Development]
    D --> G[Cost Estimation]
    C -.change control.-> C
```

The charter authorizes the project and states scope at a high level; the scope statement elaborates that authorization into precise, testable boundaries; and the WBS decomposes the scope statement into a hierarchical structure that becomes the basis for schedule, cost, and resource planning. Each artifact narrows in scope of detail while remaining traceable back to the one before it — a change to the scope statement that isn't reflected in the WBS (or vice versa) is a governance gap that typically surfaces later as an unplanned change order.

### Integration Point: Requirements Traceability Matrix (RTM)

In ERP implementations specifically, the scope statement and WBS are typically cross-referenced against a **Requirements Traceability Matrix (RTM)**, which links each specific business requirement (often carried over from the RFP/vendor selection phase) to the specific WBS element(s) responsible for delivering it, and ultimately to the specific test case(s) that will verify it was delivered correctly. This traceability chain — requirement → scope element → WBS work package → design specification → test case — is what allows a project team to demonstrate, at UAT or go-live readiness review, that every originally scoped requirement has actually been addressed.

### Governance Discipline: Change Control

Because the charter, scope statement, and WBS collectively define the project's baseline, any change to the underlying scope requires formal change control rather than informal adjustment:

1. **Change request submission** — documenting the proposed change, its rationale, and its origin (new requirement discovered, regulatory change, stakeholder request)
2. **Impact assessment** — analyzing the change's effect on scope, schedule, cost, and quality, typically requiring updates to the WBS and WBS Dictionary if approved
3. **Approval routing** — per the change-approval authority levels established in the project charter (small changes may be approved by the project manager directly; larger changes require steering committee or sponsor approval)
4. **Baseline update** — if approved, formally updating the scope statement, WBS, and schedule baseline to reflect the new agreed scope, with the change documented rather than silently absorbed

### Public Sector / LGU-Specific Considerations

- **Charter alignment with procurement documentation**: In government procurement, the project charter often needs to explicitly trace back to the approved budget appropriation, the specific RFP/contract award, and any enabling resolution (e.g., a Sanggunian resolution), since the charter's authorization must be consistent with the formal government approval chain rather than existing as a purely internal PM artifact
- **WBS as an audit and disbursement reference**: Public-sector projects with milestone-based payment structures typically require the WBS (or a derived deliverable schedule) to align closely with the payment milestones defined in the contract, so that disbursement requests can be clearly tied to specific, completed, WBS-referenced work packages for audit purposes
- **Scope statement exclusions and public accountability**: Explicit scope exclusions in an LGU ERP project carry heightened importance, since constituents, oversight bodies, or subsequent administrations may scrutinize why certain functionality was not delivered — a well-documented, formally approved scope exclusion (versus an undocumented gap) provides a clear accountability record

[Unverified] The specific format and level of formality required for project charters, scope statements, and WBS documentation in a given LGU's procurement and project governance framework depend on that LGU's internal project management standards and applicable government project management circulars or guidelines, and should be confirmed against the specific LGU's institutional requirements rather than assumed to follow a generic private-sector PM template.

### Common Pitfalls

- **Charter signed without genuine sponsor engagement** — treating charter sign-off as a formality rather than an opportunity to confirm the sponsor's genuine understanding and commitment to the stated objectives and authority delegation
- **Scope statement without explicit exclusions** — listing only what is included, leaving ambiguity about adjacent functionality that stakeholders may assume is included by default
- **WBS built as a disguised schedule** — organizing the WBS around sequential activities/verbs rather than deliverables, undermining its usefulness as a stable scope reference independent of schedule changes
- **WBS decomposition that violates the 100% rule** — omitting project management overhead, training, or change management work from the WBS, leading to systematic underestimation of total project cost and effort
- **No WBS Dictionary** — creating a visually organized WBS diagram without the supporting detail (ownership, acceptance criteria, cost estimates) needed to make it operationally actionable
- **Scope changes absorbed informally** — allowing scope drift through undocumented "small" additions that individually seem minor but cumulatively represent significant unbudgeted, unscheduled work
- **Charter and scope statement inconsistency** — allowing the detailed scope statement to drift from the charter's original high-level scope without formally updating the charter, creating conflicting authoritative documents

### Related Topics

- ERP Project Lifecycle Phases
- Requirements Traceability Matrix Development
- Executive Sponsorship and Business Case Approval
- Change Management and User Adoption Strategies
- Project Governance Structures and Steering Committees
- Contract Negotiation and Service Level Agreements
- Cutover Planning and Go-Live Readiness Assessment
## Design Sign Off and Baselining


### Definition and Purpose

Design Sign Off and Baselining is the formal governance checkpoint that concludes the Business Blueprint and Solution Design phase, converting all accumulated design artifacts — process documentation, Fit-Gap classifications, the Requirements Traceability Matrix, Solution Architecture, gap resolution decisions, and Functional/Technical Specifications — from working drafts into an approved, version-controlled baseline. Once baselined, this documentation set becomes the authoritative reference for the Realization phase, and any further change must pass through formal change control rather than informal revision.

Baselining serves two distinct purposes: it obtains formal business accountability for the design (sign-off), and it establishes a frozen reference point against which all future scope, schedule, and cost variance is measured (baseline).

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Business Process Workshops] --> B[Fit-Gap Analysis]
    B --> C[Requirements Traceability Matrix]
    C --> D[Solution Architecture Design]
    D --> E[Gap Resolution and RICEFW Classification]
    E --> F[Functional and Technical Specifications]
    F --> G[Design Sign Off and Baselining]
    G --> H[Realization Phase: Configuration and Build]
```

Design Sign Off and Baselining is the final gate before Realization begins. It is typically structured as a formal stage-gate review rather than a single document signature, since the artifact set being approved spans multiple workstreams and document types.

### The Two Distinct Activities: Sign-Off vs. Baselining

**Key Points**

- **Sign-Off** is a governance/accountability act: named business and IT stakeholders formally accept the documented design as correct and complete, accepting responsibility for scope decisions reflected in it.
- **Baselining** is a configuration management act: the approved document set is version-locked, timestamped, and stored as the reference version against which all subsequent changes are measured and tracked.
- Sign-off without baselining leaves no defensible reference point for later change impact assessment; baselining without sign-off lacks the accountability needed to make the baseline authoritative. Both are required together to close the phase.

### Design Sign-Off Process

```mermaid
flowchart TD
    A[Compile Complete Design Artifact Set] --> B[Distribute for Stakeholder Review]
    B --> C[Review Workshops / Walkthrough Sessions]
    C --> D{Open Issues?}
    D -->|Yes| E[Resolve or Formally Park as Known Risk]
    E --> C
    D -->|No| F[Formal Sign-Off by Named Approvers]
    F --> G[Baseline Established]
```

**Key Points**

- Review should occur in structured walkthrough sessions per functional stream, not solely via document circulation, since complex design documents (especially Solution Architecture and RTM) benefit from facilitated discussion to surface misunderstanding before formal approval.
- Any unresolved open issue at sign-off time should be explicitly and visibly logged as a known risk or assumption within the baselined documentation, rather than silently dropped — an undocumented open item becomes a source of scope dispute later in the project.

### Sign-Off Governance Structure

| Role | Sign-Off Responsibility |
| --- | --- |
| Business Process Owner | Confirms process design and requirements accurately reflect business need |
| Functional Lead/Consultant | Confirms Fit-Gap classification and configuration approach are sound |
| Solution/Technical Architect | Confirms Solution Architecture and Clean Core compliance of proposed extensions |
| Project Sponsor/Steering Committee | Confirms overall scope, cost, and schedule implications are acceptable |
| IT/Security Lead | Confirms security architecture and Segregation of Duties framework are acceptable |

A RACI (Responsible, Accountable, Consulted, Informed) matrix is commonly used to make sign-off accountability explicit across these roles, avoiding ambiguity about who holds final approval authority for each document type.

### What Gets Baselined

The baseline package typically consolidates every artifact produced during Blueprint and Solution Design into a single, version-controlled set:

| Artifact | Source Activity |
| --- | --- |
| As-Is and To-Be Process Documentation | Business Process Workshops and Design Sessions |
| Fit-Gap Register | Fit Gap Analysis Techniques |
| Requirements Traceability Matrix | Requirements Traceability Matrix |
| Solution Architecture Document | Solution Architecture Design |
| Gap Resolution Decision Log | Gap Resolution: Process Change, Configuration, Extension, and Third Party Add On |
| Clean Core Extension Register | Clean Core Principle and Extensibility Strategy |
| RICEFW Object Register | RICEFW Objects: Reports, Interfaces, Conversions, Enhancements, Forms, and Workflows |
| Functional and Technical Specifications | Functional and Technical Specifications |

### Baseline Versioning Mechanics

Baselining applies formal version control discipline to what was previously a set of independently evolving working documents.

**Key Points**

- Each baselined document receives a fixed version identifier (e.g., `v1.0-BASELINE`) and a timestamp, distinguishing it from any subsequent working revision
- The baseline is stored in a controlled repository (document management system or ALM/PPM tool) with read access broadly available but write/edit access restricted to the formal change control process
- A baseline comparison capability (diffing current working documents against the last baseline) is essential for later change impact analysis

$$\text{Scope Variance} = \left| \text{Requirements}_{\text{current}} - \text{Requirements}_{\text{baseline}} \right|$$

This variance metric, tracked over time, is a standard input to steering committee status reporting during Realization and Testing phases, distinguishing legitimate discovered requirements from uncontrolled scope creep.

### Transition to Change Control

Once baselined, any modification to a design artifact must pass through a formal change request process rather than direct document editing.

```mermaid
flowchart TD
    A[Proposed Design Change] --> B[Change Request Submitted]
    B --> C[Impact Assessment: Scope, Cost, Schedule]
    C --> D{Change Control Board Decision}
    D -->|Approved| E[Baseline Updated to New Version]
    D -->|Rejected| F[Change Request Closed, No Baseline Update]
    D -->|Deferred| G[Logged for Future Phase Consideration]
```

**Key Points**

- Every approved change should increment the baseline version (e.g., `v1.1-BASELINE`) and update the affected Requirement IDs in the Requirements Traceability Matrix, preserving full traceability of what changed, when, and why
- The Change Control Board typically includes the same core sign-off roles (business owner, functional lead, architect, sponsor) to ensure post-baseline changes receive equivalent scrutiny to the original design

### Baseline Readiness Checklist

Before formal sign-off is sought, a readiness checklist is commonly applied to confirm the artifact set is complete and internally consistent:

- Every requirement in the Requirements Traceability Matrix has a Fit-Gap classification
- Every Gap-classified requirement has a documented Gap Resolution decision
- Every Extension-resolved requirement has a RICEFW classification
- Every RICEFW object has an approved Functional Specification (Technical Specification may still be in progress at sign-off, depending on methodology)
- Every custom Enhancement has an explicit Clean Core extensibility tier classification
- No unresolved parking lot items from workshops remain undocumented
- Solution Architecture Document reflects the final organizational structure, integration, data, and security design

### Common Pitfalls

- Treating sign-off as a formality (a signature collected without genuine stakeholder review), which surfaces as disputed scope during Realization or Testing when stakeholders claim the design does not reflect their intent
- Baselining an incomplete artifact set (e.g., Fit-Gap complete but Gap Resolution decisions still pending), creating ambiguity about what was actually approved
- Allowing informal post-baseline edits to design documents without routing through change control, silently eroding the value of the baseline as a variance reference point
- Failing to version subsequent approved changes, leaving the team unable to reconstruct which baseline version was in effect at any given project date
- Insufficient stakeholder representation at sign-off (e.g., missing security/SoD sign-off), resulting in governance gaps discovered only during later audit or go-live readiness review

**Next Steps**

- Change Request and Scope Control Processes
- Requirements Traceability Matrix
- Solution Architecture Design
- Functional and Technical Specifications
- Realization Phase Planning and Configuration Management
- Steering Committee Reporting and Governance Structures
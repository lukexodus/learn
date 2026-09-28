## Scope Creep and Change Control Boards


### Overview

Scope creep is the uncontrolled expansion of project scope without corresponding adjustments to budget, schedule, or resources — a distinct phenomenon from formally approved scope changes, which follow a deliberate governance process. Change Control Boards (CCBs) are the formal governance mechanism designed specifically to prevent scope creep by ensuring every scope modification, regardless of apparent size, passes through structured evaluation and explicit approval before being incorporated into the project baseline.

This topic connects directly to several previously covered disciplines: it operationalizes the change control process referenced under Project Charter, Scope, and Work Breakdown Structure; it is a primary driver of the cost overrun patterns discussed under Budgeting, Cost Control, and Contingency; and its authority structure typically nests within the broader governance framework covered under Governance: Steering Committee, PMO, and Design Authority.

### Defining Scope Creep

#### Scope Creep vs. Legitimate Scope Change

The critical distinction is not whether scope changes, but *how* it changes:

| Dimension | Legitimate Scope Change | Scope Creep |
| --- | --- | --- |
| Process | Follows formal change request, impact assessment, and approval | Occurs informally, often through incremental accumulation |
| Documentation | Documented, baseline updated | Undocumented or retroactively rationalized |
| Impact assessment | Cost, schedule, and resource impact evaluated before approval | Impact absorbed silently, often discovered only later |
| Authority | Approved at the appropriate governance level per defined thresholds | Approved informally by whoever is asked, often below the appropriate authority level |

Scope creep is rarely a single dramatic event; it typically accumulates through many individually small, seemingly reasonable requests — "just one more report," "a small tweak to this workflow," "adding this one additional approval step" — each of which may seem trivial in isolation but which cumulatively consume budget, schedule, and design coherence.

#### Common Sources of Scope Creep in ERP Specifically

- **Gold-plating** — the implementation team or business stakeholders adding functionality beyond what was actually required, often driven by enthusiasm to fully exploit newly-discovered system capabilities during fit-to-standard workshops
- **Stakeholder-driven informal requests** — business users or process owners requesting "small" additions directly to functional consultants during workshops or testing, bypassing formal change control entirely
- **Ambiguous original scope documentation** — vague scope statements (see Project Charter, Scope, and Work Breakdown Structure) that leave room for differing interpretations of what was originally included, with each party's interpretation drifting toward their own preference over time
- **Requirements discovered late** — genuine gaps in original requirements gathering surfacing during design or build, which may be legitimate scope additions but are often absorbed informally rather than processed as an explicit, assessed change
- **Fear of raising the change control process** — project team members avoiding formal change requests for small items due to perceived administrative burden or reluctance to appear inflexible to business stakeholders, informally accommodating requests instead

[Inference] Gold-plating is commonly identified as a particular risk in ERP implementations specifically because fit-to-standard workshops expose business users to a wide range of system capabilities they were not previously aware of, creating genuine enthusiasm for expanded scope that, while well-intentioned, was not part of the original approved business case and TCO/ROI analysis.

### Consequences of Uncontrolled Scope Creep

- **Budget overrun** — additional scope consumes contingency reserve or, if exceeding it, forces management reserve draws or supplemental budget requests
- **Schedule delay** — additional work extends timelines without a corresponding formal schedule adjustment, creating pressure to compress testing or training instead
- **Design coherence erosion** — informally accumulated additions, especially when not reviewed by the Design Authority, can create inconsistent or conflicting design elements across the solution
- **Testing coverage gaps** — scope added outside formal change control may not be adequately reflected in test scripts or the Requirements Traceability Matrix, risking undetected defects
- **Long-term TCO impact** — undocumented customizations added through scope creep are the same customizations that create ongoing upgrade and maintenance cost burden discussed under Total Cost of Ownership Analysis, but without having gone through the deliberate customization-governance scrutiny the Design Authority is meant to apply

### Change Control Boards (CCBs)

#### Purpose and Function

A Change Control Board is the formal body (which may be the Design Authority, the Steering Committee, or a dedicated intermediate body depending on project scale and change magnitude) responsible for reviewing, evaluating, and approving or rejecting proposed changes to the project's scope baseline. Its core function is ensuring that scope modification — when genuinely warranted — occurs through a deliberate, assessed, and documented process rather than through informal accumulation.

#### CCB Composition

CCB composition typically mirrors or overlaps with existing governance bodies rather than constituting an entirely separate structure:

- **For smaller/lower-impact changes**: may be handled by the Design Authority (technical/functional consistency review) with Project Manager approval authority
- **For moderate-impact changes**: typically requires a dedicated CCB combining Project Manager, Solution Architect, relevant Business Process Owner(s), and PMO representation
- **For major changes**: escalates to the Steering Committee, per the escalation thresholds established in the project charter

```mermaid
flowchart TD
    A[Change Request Submitted] --> B[PMO Logs and Triages]
    B --> C{Impact Assessment}
    C -->|Minor - within PM authority| D[PM/Design Authority Approval]
    C -->|Moderate| E[Change Control Board Review]
    C -->|Major - budget/schedule/scope threshold exceeded| F[Steering Committee Approval]
    D --> G[Baseline Updated]
    E --> G
    F --> G
    G --> H[WBS, Schedule, Budget Revised]
```

#### The Formal Change Request Process

1. **Submission** — the proposed change is documented in a standardized change request form, capturing: description, originator, rationale, and the specific requirement or business need driving it
2. **Initial triage** — the PMO logs the request and performs an initial assessment of scale/complexity to determine the appropriate approval level (per the thresholds established in the project charter)
3. **Impact assessment** — a structured evaluation of the change's effect on:
   - **Scope** — precisely what would be added, modified, or removed
   - **Schedule** — effect on the critical path and overall timeline
   - **Cost** — additional effort, licensing, or infrastructure cost
   - **Quality/risk** — effect on solution design coherence, testing coverage, and any new risks introduced
   - **Resources** — whether additional or different resources are required
4. **CCB/approval body review** — the appropriate body (per triage) reviews the impact assessment and formally approves, rejects, or defers the request (e.g., requesting more information, or deferring to a future phase)
5. **Baseline update** — if approved, the scope statement, WBS, schedule, and budget baseline are formally updated to reflect the new agreed scope, and the change is documented in the change log with its approval record
6. **Communication** — the outcome (approved, rejected, or deferred) is communicated back to the originator and relevant stakeholders, maintaining transparency in the process even for rejected requests

#### Change Request Documentation Fields

| Field | Purpose |
| --- | --- |
| Change ID and title | Unique identifier and short description |
| Originator and date submitted | Traceability |
| Description of proposed change | Specific, unambiguous statement of what is being requested |
| Business justification | Why the change is needed, and consequence if not implemented |
| Impact assessment summary | Cost, schedule, scope, quality/risk impact |
| Approval authority required | Per triage against defined thresholds |
| Decision and date | Approved / Rejected / Deferred, with approving body/individual and date |
| Baseline update reference | Link to the specific WBS/schedule/budget revision made if approved |

### Approval Threshold Design

Effective change control requires pre-defined, explicit thresholds (established in the project charter, per Project Charter, Scope, and Work Breakdown Structure) determining which authority level reviews which magnitude of change — ambiguity about thresholds is itself a common cause of scope creep, since without clear thresholds, requests tend to default toward whichever approval path is most convenient rather than most appropriate.

| Change Magnitude | Example Threshold | Typical Approval Authority |
| --- | --- | --- |
| Minor | Cost impact <₱50,000, no schedule impact, no cross-module design implication | Project Manager / Design Authority |
| Moderate | Cost impact ₱50,000–₱500,000, or schedule impact <2 weeks | Change Control Board |
| Major | Cost impact >₱500,000, schedule impact >2 weeks, or affects go-live date | Steering Committee |
| Fundamental | Affects overall project scope/objectives as stated in the charter | Executive Sponsor / Governing Body |

[Inference] These specific threshold figures are illustrative rather than a universal standard — appropriate thresholds depend on overall project budget scale, organizational risk tolerance, and the specific authority levels an organization has established; what matters structurally is that explicit, pre-agreed thresholds exist at all, not the specific figures chosen.

### Preventing Scope Creep Beyond Formal CCB Process

A CCB alone is a necessary but not sufficient control — scope creep prevention also depends on:

- **Clear original scope documentation** — as covered under Project Charter, Scope, and Work Breakdown Structure, explicit inclusions *and* exclusions reduce the ambiguity that invites informal scope drift
- **Team discipline in redirecting informal requests** — training functional consultants and business analysts to redirect informal "can you just add..." requests to the formal change process rather than quietly accommodating them, even for seemingly trivial items
- **Regular scope baseline review** — periodically reviewing delivered/in-progress work against the original scope statement to catch drift that may not have been captured as a discrete, identifiable change request
- **Cultural reinforcement from governance leadership** — Steering Committee and Executive Sponsor visibly reinforcing the importance of the change control process (rather than personally circumventing it for their own requests) sets the tone for the rest of the project team

### Change Control and the Broader Governance/Cost Ecosystem

```mermaid
flowchart LR
    A[Change Control Board] --> B[Scope Statement Update]
    A --> C[WBS/Schedule Update]
    A --> D[Budget/Contingency Reserve Impact]
    A --> E[Risk Register Update if new risk introduced]
    A --> F[Requirements Traceability Matrix Update]
    D --> G[Contingency Reserve Consumption Tracking]
```

Every approved change ideally triggers updates across multiple linked artifacts — not just the scope statement itself, but the WBS, schedule, budget/contingency tracking, risk register (if the change introduces new risk), and the Requirements Traceability Matrix (to ensure the change is properly tested). A CCB process that updates only the scope document without cascading these related updates leaves the project's other governance artifacts out of sync with actual current scope.

### Governance in Different Delivery Methodologies

Change control operates somewhat differently depending on the delivery methodology in use (per Waterfall, Agile, and Hybrid Delivery Approaches):

- **Waterfall-dominant approaches** — change control is typically more formal and less frequent, since scope is intended to be locked early; each change request represents a genuine deviation from a stable baseline
- **Agile/hybrid approaches** — "change" in the sense of backlog reprioritization is expected and routine within the agreed capacity and sprint structure; formal change control in this context is reserved for changes to the overall scope boundary or budget envelope (i.e., changes to what is in the backlog at all, or the overall investment), rather than routine reprioritization of already-agreed backlog items
- This distinction matters for scope creep specifically: in Agile/hybrid contexts, uncontrolled scope creep looks less like unauthorized new work and more like backlog growth that outpaces the fixed capacity/budget envelope without a corresponding formal conversation about trade-offs (something must be de-prioritized or the envelope must expand)

### Public Sector / LGU-Specific Considerations

- **Change control and procurement compliance**: In public procurement, scope changes beyond a certain magnitude may trigger requirements for formal contract amendment processes, which can be more procedurally involved (potentially requiring re-approval through the same governance chain that approved the original contract) than a private-sector change order — this should inform how aggressively "moderate" changes are triaged, since even moderate-seeming changes may carry outsized procedural cost in a government context
- **Audit scrutiny of undocumented scope changes**: Government audit review is likely to specifically examine whether delivered scope matches originally approved/funded scope, making rigorous CCB documentation not just good practice but a direct audit-risk mitigation — undocumented scope creep discovered post-implementation can create audit findings regarding fund utilization consistency with approved purpose
- **Budget appropriation rigidity amplifying scope creep cost**: Given the annual appropriation cycle constraints discussed under Budgeting, Cost Control, and Contingency, scope creep that exhausts contingency reserve has fewer readily-available remediation paths in government budgeting than in private-sector contexts, making proactive scope creep prevention (rather than after-the-fact cost recovery) particularly valuable

[Unverified] The specific procedural requirements for contract amendments triggered by scope changes, and the audit scrutiny standards applied to scope/funding consistency, depend on the applicable procurement law and the specific oversight body's practices, and should be confirmed with the LGU's Bids and Awards Committee, legal office, and audit liaison rather than assumed from general private-sector change control practice.

### Common Pitfalls

- **No formal change request process defined** — lacking a documented, standardized process at all, leaving change handling to ad hoc judgment calls that vary by who is asked
- **Undefined or ambiguous approval thresholds** — lacking clear criteria for which authority level reviews which magnitude of change, causing requests to default to whichever approval path is most convenient
- **Functional consultants accommodating informal requests directly** — allowing delivery team members to informally absorb "small" business stakeholder requests without routing them through the CCB, the single most common practical vector for scope creep
- **Impact assessment skipped or superficial** — approving changes without genuinely assessing schedule, cost, and cross-module design impact, undermining the entire purpose of the control
- **CCB approving changes without cascading updates** — updating the scope document but failing to correspondingly update the WBS, schedule, budget, risk register, and RTM, leaving the project's governance artifacts internally inconsistent
- **Executive circumvention of the process** — senior stakeholders or sponsors personally directing "quick" scope additions outside the formal CCB process, undermining the credibility and consistency of the control for everyone else
- **Treating all Agile backlog changes as scope creep, or none of them as scope creep** — failing to distinguish routine, capacity-bounded backlog reprioritization from genuine scope-boundary or budget-envelope changes requiring the same formal governance as a Waterfall change request

### Related Topics

- Project Charter, Scope, and Work Breakdown Structure
- Governance: Steering Committee, PMO, and Design Authority
- Budgeting, Cost Control, and Contingency
- Risk, Issue, and Dependency Management
- Contract Negotiation and Service Level Agreements
- Requirements Traceability Matrix Development
- Waterfall, Agile, and Hybrid Delivery Approaches
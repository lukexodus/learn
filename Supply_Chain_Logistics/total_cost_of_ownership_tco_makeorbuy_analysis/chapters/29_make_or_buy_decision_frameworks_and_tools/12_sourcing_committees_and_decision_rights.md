## Sourcing Committees and Decision Rights

### Overview

Sourcing committees are cross-functional governance bodies established to formalize, standardize, and de-risk make-or-buy decisions above a defined materiality threshold. Decision rights frameworks specify who has authority to propose, analyze, approve, veto, or ratify a sourcing decision at each stage of the process, preventing both unilateral risk-taking and analysis paralysis from excessive consensus requirements.

### Why Formal Governance Is Required

**Key Points**

- Make-or-buy decisions often involve capital commitments, long-term contractual exposure, and cross-departmental trade-offs that exceed any single manager's authority or visibility.
- Without formal decision rights, organizations experience two failure modes: **shadow sourcing** (individual buyers or engineers committing to vendors without TCO review) and **decision gridlock** (every decision requiring unanimous sign-off from all stakeholders).
- A sourcing committee exists to balance speed against rigor by pre-defining who must be consulted, who must approve, and who is merely informed.

### Committee Composition

A typical sourcing committee for TCO/make-or-buy decisions includes:

| Role | Contribution | Typical Veto Power |
| --- | --- | --- |
| Procurement/Sourcing Lead | Runs supplier RFQ/RFP, market pricing benchmarks | Yes — on supplier viability |
| Finance/FP&A | Validates TCO model, discount rate, capital vs. opex treatment | Yes — on financial assumptions |
| Engineering/Technical Owner | Assesses build feasibility, IP criticality, technical risk | Yes — on technical feasibility |
| Operations/Supply Chain | Assesses capacity, lead time, logistics impact | Advisory |
| Legal/Risk | Reviews contract terms, liability, compliance exposure | Yes — on legal/compliance |
| Executive Sponsor | Final ratification above threshold, resolves deadlock | Tie-breaker |
| Quality Assurance | Validates supplier/process quality capability | Advisory or veto (regulated industries) |

**[Inference]** The exact veto distribution varies significantly by industry — aerospace and medical device firms typically grant Quality/Regulatory a hard veto, while consumer goods firms often make QA advisory only.

### Decision Rights Frameworks

The most widely used tool for defining decision rights is a **RACI** (or extended **RASCI/DACI**) matrix mapped against each stage of the make-or-buy process.

#### RACI Matrix Example

| Process Stage | Sourcing Lead | Finance | Engineering | Legal | Exec Sponsor |
| --- | --- | --- | --- | --- | --- |
| Initiate TCO analysis | R | C | C | I | I |
| Build TCO model | A | R | C | I | I |
| Validate technical feasibility | C | I | A/R | I | I |
| Legal/contract risk review | I | I | I | A/R | I |
| Approve decision (< threshold) | A | C | C | C | I |
| Approve decision (≥ threshold) | R | C | C | C | A |

R = Responsible, A = Accountable, C = Consulted, I = Informed.

#### DACI Alternative

Some organizations prefer **DACI** (Driver, Approver, Contributor, Informed) over RACI for sourcing decisions because it forces a single named **Driver** to own the timeline, distinct from the **Approver** who holds sign-off authority. This avoids the common RACI failure mode where "Accountable" is assigned to a committee rather than an individual.

### Delegation of Authority (DoA) Thresholds

Sourcing committees typically operate against a tiered delegation of authority table, scaling required approval level to financial exposure:

| Decision Value / Risk Tier | Approval Level | Committee Requirement |
| --- | --- | --- |
| < $50K annualized spend | Category Manager | None — informational only |
| $50K–$500K | Sourcing Committee | Quorum vote required |
| $500K–$5M | Sourcing Committee + Finance VP | Full committee + written TCO memo |
| > $5M or single-source/sole-source | Executive Committee / Board subcommittee | Full committee recommendation + exec ratification |

**[Inference]** Threshold values above are illustrative; actual DoA tables are calibrated to company revenue, risk appetite, and industry capital intensity, and should be set by Finance and Internal Audit, not assumed from a generic template.

### Governance Workflow

```mermaid
flowchart TD
    A[Sourcing need identified] --> B[Category Manager screens against DoA threshold]
    B -->|Below threshold| C[Manager approves directly]
    B -->|Above threshold| D[TCO model built - Finance + Sourcing]
    D --> E[Technical feasibility review - Engineering]
    E --> F[Legal and compliance review]
    F --> G[Sourcing Committee meeting - quorum vote]
    G -->|Approved| H[Executive ratification if above upper threshold]
    G -->|Rejected| I[Return to originator with rationale]
    H --> J[Decision documented and archived]
    C --> J
```

### Quorum and Voting Mechanics

**Key Points**

- **Quorum** defines the minimum committee membership present (often weighted by role, not headcount) required for a binding vote — commonly requiring Finance and either Engineering or Operations to be present regardless of total attendance.
- **Voting models** vary: simple majority, weighted veto (any named veto-holder can block regardless of majority), or consensus-with-escalation (disagreement escalates to the executive sponsor rather than being voted down).
- Weighted veto is the dominant model in regulated industries because it ensures a single domain expert (e.g., Quality) cannot be outvoted on a compliance-critical issue by a numerical majority with less domain expertise.

### Documentation Requirements

Every sourcing committee decision should produce an auditable record containing:

- The TCO model and underlying assumptions (discount rate, volume forecast, cost categories included)
- Named individuals who held R/A roles and their sign-off
- Dissenting opinions and how they were resolved (critical for audit trail and litigation defense)
- Conditions or contingencies attached to approval (e.g., "approved contingent on second-source qualification within 12 months")

**[Unverified]** Whether dissent must be documented verbatim or merely acknowledged varies by corporate governance policy and is not standardized across industries.

### Common Failure Modes

**Example**

A mid-size electronics manufacturer's engineering team unilaterally selected a component supplier without Finance review because the purchase fell just under the stated $50K threshold — but recurring purchases across multiple product lines aggregated to over $400K annually. This illustrates the need for **DoA thresholds to be evaluated on aggregated/annualized spend**, not per-transaction value, and for periodic spend audits to catch threshold-splitting (intentional or accidental).

Other common failure modes:

- **Committee capture**: a single dominant function (often Engineering or Procurement) informally overrides the stated decision rights, rendering the RACI matrix theoretical.
- **Approval without accountability**: a committee approves a decision but no individual is named as Accountable, so post-decision performance is never traced back to a decision-maker.
- **Threshold creep**: DoA thresholds are not revisited as the company scales, so an increasing share of decisions bypass committee review as absolute dollar amounts rise with inflation/revenue growth.

### Committee Cadence and Escalation Paths

Sourcing committees typically operate on a hybrid cadence:

- **Standing cadence** (e.g., biweekly or monthly) for routine above-threshold decisions
- **Ad hoc/expedited path** for time-critical decisions, with a compressed quorum (e.g., Sourcing Lead + Finance + Exec Sponsor only) and mandatory retrospective review at the next standing meeting
- **Escalation path** for deadlock: unresolved splits go to the Executive Sponsor or a named tie-breaker, with a defined maximum time-to-resolution (e.g., 5 business days) to prevent indefinite stalling

### Related Topics

- Delegation of Authority (DoA) matrix design and calibration
- TCO model governance and assumption audit trails
- Single-source and sole-source risk approval workflows
- Cross-functional stakeholder alignment techniques in procurement
- Post-decision performance tracking and decision-maker accountability
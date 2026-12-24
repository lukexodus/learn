## Governance Charter and RACI Development

### Purpose and Scope

A governance charter formalizes the ownership, decision rights, review cadences, and escalation authority that sustain every artifact produced across this capstone sequence — the tier map, classification registry, concentration-criticality scoring, network design, sourcing strategy blueprint, visibility investment, and engagement playbook — once the initial build phase ends. Where each prior exercise embedded its own review cadence and named-owner references (e.g., "quarterly HHI recheck," "category manager as escalation owner"), the governance charter is the single consolidating document that formally defines *who holds what decision authority*, *who must be consulted or informed*, and *how conflicts between roles are resolved*, using a RACI (Responsible, Accountable, Consulted, Informed) matrix as its core structural tool.

Without a governance charter, the analytical rigor built into the preceding exercises tends to decay: ownership diffuses, review cadences lapse, and the classification registry, heat map, and blueprint drift out of sync with each other because no single body is accountable for keeping them coherent as a system.

### RACI Framework Fundamentals

**Key Points**

- **Responsible (R):** The role(s) that actually perform the work or make the operational decision. Multiple roles can be Responsible for different sub-tasks within one activity.
- **Accountable (A):** The single role ultimately answerable for the outcome and who has final sign-off authority. Exactly one Accountable role per activity/decision — assigning more than one collapses accountability and is the most common RACI design error.
- **Consulted (C):** Roles whose input is sought before a decision is finalized (two-way communication), but who do not hold decision authority.
- **Informed (I):** Roles who are notified of the decision or outcome after the fact (one-way communication), with no input role.

### Governance Charter Core Components

- **Governing body structure** — committee(s) responsible for cross-cutting decisions (e.g., a Supply Chain Risk Committee spanning procurement, risk, finance, and operations)
- **RACI matrix** — mapped to each recurring decision/activity across all capstone artifacts
- **Decision rights and escalation authority** — who can approve exceptions, override recommendations, or authorize contingency activation
- **Review and refresh cadence consolidation** — a single master calendar reconciling the differing review frequencies set independently across prior exercises (quarterly HHI recheck, monthly financial health flags, annual blueprint refresh)
- **Conflict resolution protocol** — process for resolving disagreement between roles (e.g., category management wanting to relax a diversification target that risk management wants maintained)
- **Charter review/sunset clause** — the charter's own periodic re-validation requirement

### Consolidated RACI Matrix Across Capstone Activities

The governance charter's central artifact reconciles decision ownership across every activity established in the preceding exercises into one matrix, since each was previously defined somewhat independently (a classification workshop owner, a blueprint owner, an escalation contact) and the charter's job is to make these mutually consistent rather than leaving each artifact with its own disconnected governance language.

| Activity | Category Manager | Risk/Compliance | Category Director / Committee | Finance | Executive Sponsor |
| --- | --- | --- | --- | --- | --- |
| Tier map refresh & validation | R | C | I | – | – |
| Supplier classification/tier assignment | R | C | A | – | – |
| Concentration-criticality scoring | C | R | A | I | – |
| Priority 1 escalation response | R | C | A | I | I |
| Sourcing strategy blueprint approval | R | C | A | C | I |
| Visibility investment business case | C | C | R | A | I |
| Engagement playbook updates | R | I | A | – | – |
| Annual architecture re-evaluation (weighted criteria) | C | C | R | C | A |

**Example**

For "Priority 1 escalation response," the category manager is Responsible for executing the immediate contingency action (contacting the backup supplier, drawing down buffer stock), risk/compliance is Consulted to confirm the trigger condition is genuinely met, the Category Director/Committee is Accountable for final sign-off on any material contingency cost, and both finance and the executive sponsor are Informed given the potential financial and reputational exposure — this single row operationalizes the escalation matrix defined in the engagement playbook by attaching it to a governance-level accountability structure.

### Governing Body Structure

```mermaid
flowchart TD
    A[Executive Sponsor] --> B[Supply Chain Risk Committee]
    B --> C[Category Management Team]
    B --> D[Risk/Compliance Function]
    B --> E[Finance/Procurement Analytics]
    C --> F[Sourcing Strategy Execution]
    D --> G[Concentration-Criticality Monitoring]
    D --> H[Escalation Response Coordination]
    E --> I[Visibility Investment Budget Ownership]
```

- **Executive Sponsor:** Ultimate accountability for the overall supply chain risk architecture program; typically a C-suite or senior VP role, engaged primarily at the annual re-evaluation and Priority 1 escalation tiers rather than routine operations.
- **Supply Chain Risk Committee:** The core standing governing body, cross-functional by design (mirroring the classification workshop's composition), meeting at a cadence set by the charter (commonly monthly or quarterly) to review consolidated risk status across all mapped categories.
- **Category Management Team:** Operational execution layer, Responsible for day-to-day supplier engagement and most data maintenance activities.
- **Risk/Compliance Function:** Consulted or Responsible role for risk scoring integrity, compliance flag monitoring, and validation that classification/escalation decisions meet the conservative-default convention established in the classification workshop.

### Review Cadence Consolidation

A key charter function is reconciling the differing review frequencies independently specified across prior artifacts into a single master governance calendar, preventing the drift that occurs when each artifact's cadence is tracked separately and inconsistently:

| Governance Activity | Frequency | Consolidates Input From |
| --- | --- | --- |
| Financial health flag review | Monthly | Supplier classification registry |
| Category HHI/concentration recheck | Quarterly | Concentration-criticality assessment |
| Buffer stock/supply assurance review | Monthly (Bottleneck segment) | Sourcing strategy blueprint |
| Full classification re-review | Annual + event-triggered | Supplier classification workshop |
| Sourcing blueprint refresh | Annual | Sourcing strategy blueprint |
| Full architecture re-evaluation | Annual or triggered by major network change | Weighted criteria evaluation |
| Governance charter self-review | Annual | This document |

### Decision Rights and Escalation Authority

The charter should explicitly resolve authority questions left ambiguous in individual playbooks — most commonly, who can authorize an *exception* to an established policy (e.g., temporarily accepting single-source exposure above the blueprint's target HHI due to a time-sensitive capacity constraint).

```mermaid
flowchart TD
    A[Exception Request<br/>e.g., temporary deviation from HHI target] --> B{Materiality Threshold}
    B -->|Below threshold| C[Category Director approves<br/>Risk/Compliance informed]
    B -->|Above threshold| D[Supply Chain Risk Committee approves<br/>Executive Sponsor informed]
    B -->|Priority 1 node involved| E[Executive Sponsor approval required]
```

### Conflict Resolution Protocol

Building on the classification workshop's conservative-default convention for unresolved disagreements, the charter formalizes this into a standing protocol rather than a one-time workshop rule:

1. Disagreement is first raised for resolution at the operational level (category manager and risk/compliance counterpart).
2. If unresolved within a defined timeframe (e.g., 5 business days), it escalates to the Supply Chain Risk Committee for a binding decision.
3. Pending resolution at either stage, the more conservative (higher-risk-averse) position is provisionally applied — consistent with the earlier-established default, now made a standing governance rule rather than an ad hoc workshop convention.

### Common Pitfalls

- **Assigning more than one Accountable role per activity**, which is the single most common RACI design flaw and directly reproduces the diffusion-of-responsibility problem the engagement playbook's escalation matrix was designed to prevent.
- **Building the RACI matrix in isolation from the review cadences already established in prior artifacts**, producing a charter that conflicts with (rather than consolidates) existing commitments.
- **Charters with no self-review/sunset clause**, allowing the governance structure itself to become stale even as the organizational structure or risk landscape changes around it.
- **Over-centralizing decision rights at the executive sponsor level**, creating an approval bottleneck for routine Priority 3/4 decisions that should be resolved at the category manager level.
- **Treating the charter as a static document produced once at capstone completion**, rather than as the living operating model that must itself follow the annual review cadence it defines for every other artifact.

**Related Topics**

- Supplier Classification Workshop and Tier Assignment (conservative-default convention origin)
- Supplier Engagement Playbook Design (escalation matrix this charter formalizes)
- Visibility Investment Business Case (budget accountability referenced in the RACI matrix)
- Architecture Options Evaluation Using Weighted Criteria (annual re-evaluation governance)
- Change Management for Supply Chain Governance Model Rollout
## Model Governance and Version Control


### Overview

Model Governance and Version Control refers to the disciplines and technical practices that ensure Total Cost of Ownership (TCO) and Make-or-Buy analytical models remain accurate, auditable, and trustworthy as they evolve over time. As these models grow in organizational importance — feeding executive decisions, dashboards, and contract renewal reviews — they accumulate risk from uncontrolled changes: a formula edited without review, an assumption updated without documentation, or a stale model version used for a live decision. Model governance addresses who can change a model and how; version control addresses how those changes are tracked, compared, and reversed.

### Why TCO/Make-or-Buy Models Require Formal Governance

TCO and Make-or-Buy models differ from simple reporting tools in ways that elevate their governance risk:

- **High-stakes decisions**: Outputs directly inform capital allocation, contract commitments, and insourcing/outsourcing decisions often worth millions of currency units — errors carry proportionally large consequences.
- **Long analytical lifespans**: A single model may be referenced repeatedly across a contract's multi-year term, at renewal reviews, and in retrospective savings validation, meaning inconsistencies introduced at any point propagate forward.
- **Distributed ownership**: Inputs typically originate from multiple systems and teams (procurement, finance, operations, IT), creating more opportunities for uncoordinated changes than a single-owner spreadsheet.
- **Frequent assumption embedding**: Discount rates, risk weightings, and allocation rules are often embedded as hard-coded values within formulas rather than externalized as clearly labeled parameters, making unintentional or undocumented changes easy to introduce and hard to detect.

**Key Points**

- The absence of formal governance does not mean a model has no version history — it means the version history is undocumented, informal, and typically reconstructed only after a problem is discovered, which is a costly and unreliable failure mode.
- Governance and version control are complementary, not redundant: version control provides the technical mechanism for tracking change, while governance provides the organizational process (who approves, who reviews, on what cadence) that determines when and how that mechanism is used.

### Core Governance Components

| Component | Function | TCO/Make-or-Buy Application |
| --- | --- | --- |
| Model ownership | Designates a single accountable owner per model | Prevents ambiguity over who approves changes to a specific Make-or-Buy comparison |
| Change approval workflow | Requires review/sign-off before a model change is finalized | Ensures assumption changes (e.g., discount rate, risk weighting) receive appropriate scrutiny before affecting a live decision |
| Assumption documentation | Requires every embedded assumption to be labeled, sourced, and dated | Enables an auditor or new analyst to understand why a given number appears in the model |
| Access control | Restricts who can edit vs. view a model | Prevents unauthorized or accidental modification of a model feeding an active decision |
| Model validation/testing | Requires new or changed models to be checked against known test cases before use | Catches formula errors before they reach an executive decision |
| Retirement/archival policy | Defines when and how outdated models are retired | Prevents an obsolete model version from being mistakenly reused |

### Version Control Technical Approaches

The appropriate version control mechanism depends heavily on the tooling used to build the model:

**Spreadsheet-Based Models**

- Native version history features (e.g., cloud spreadsheet platforms' built-in revision history) provide a basic audit trail but are often insufficient alone for high-stakes models, since they typically capture *that* something changed but not *why*.
- A structured naming/versioning convention (e.g., `ModelName_v{major}.{minor}_{YYYY-MM-DD}_{owner-initials}`) combined with a change log tab embedded in the workbook itself is a common practical baseline.
- Locking formula cells while leaving clearly designated input cells editable reduces the risk of accidental formula corruption by end users.

**Code-Based Models (Python/R notebooks, dedicated modeling applications)**

- Standard software version control systems (most commonly Git-based) allow full commit history, branching for exploratory scenario testing, and pull-request-style review before merging changes into the model used for live decisions.
- Separating configuration/assumptions (e.g., a parameters file) from calculation logic (the model code itself) allows assumption changes to be tracked and reviewed independently of structural model changes.

**Dedicated TCO/Financial Modeling Platforms**

- Purpose-built platforms often include native version snapshotting, scenario comparison, and audit trail features as part of the product, reducing the need for a bespoke version control process but requiring governance to define how those native features are actually used (e.g., mandatory snapshot before every published decision).

```mermaid
flowchart TD
    A[Proposed Model Change] --> B{Change Type}
    B -->|Assumption Update| C[Document Source & Rationale]
    B -->|Formula/Structure Change| D[Peer Review of Logic]
    C --> E[Change Approval by Model Owner]
    D --> E
    E -->|Approved| F[Create New Version Snapshot]
    E -->|Rejected| G[Return to Proposer with Feedback]
    F --> H[Update Change Log/Audit Trail]
    H --> I[Publish New Version for Active Use]
    I --> J[Archive Prior Version<br/>Retain, Do Not Delete]
    J --> K[Update Downstream Dashboards<br/>with Version Reference]
```

### Assumption Documentation Standards

A well-governed TCO model documents, for every material assumption:

- **Value**: The assumption itself (e.g., discount rate = 8%)
- **Source**: Where the value originated (e.g., "corporate finance-approved WACC, FY2026")
- **Date set/last reviewed**: When the assumption was established or last validated
- **Owner**: Who is accountable for the assumption's continued accuracy
- **Sensitivity flag**: Whether the model's output is materially sensitive to this particular assumption, which determines how much scrutiny a proposed change should receive

**Example**

A Make-or-Buy model comparing insourcing versus continuing a 3PL warehousing contract embeds a labor cost escalation assumption of 4% annually. Under a governed process, this assumption is documented as sourced from the corporate HR compensation planning team's FY2026 guidance, dated, owned by the finance business partner supporting the logistics category, and flagged as high-sensitivity because the model's output materially changes between a 2% and 6% escalation assumption. Six months later, when updated compensation guidance becomes available, the documented ownership and source make it straightforward for the finance business partner to identify that this specific assumption requires an update — and the version control system preserves the prior model version and its output, allowing a direct before/after comparison rather than an undocumented silent change to the "current" answer.

### Change Approval Workflow Design

**Key Points**

- A tiered approval process is generally more practical than a single uniform review threshold: minor input refreshes (e.g., updating actual spend data from the latest ERP extract) can follow a lighter-weight process than structural changes to the model's formulas or cost taxonomy.
- The approval threshold should scale with decision materiality — a Make-or-Buy model supporting a small, low-risk category decision warrants a lighter governance process than one supporting a major capital commitment or a contract renewal above a defined value threshold.

A typical tiered structure:

| Change Tier | Example | Required Approval |
| --- | --- | --- |
| Data refresh | Updating actual spend figures from latest ERP extract | Automated/self-service, logged but not requiring sign-off |
| Assumption update | Revising discount rate, escalation rate, risk weighting | Model owner review and documented rationale |
| Structural change | Adding a new cost category, changing allocation methodology | Peer review plus model owner approval, with a documented before/after comparison |
| Methodology change | Switching from a static to a Monte Carlo risk modeling approach | Cross-functional review (finance, procurement, and relevant subject matter experts) |

### Audit Trail and Traceability Requirements

For a TCO model to withstand executive or audit scrutiny, the version control and governance system together should support:

- **Point-in-time reconstruction**: The ability to reproduce exactly what the model showed at the time a specific decision was made, even if the model has since been updated.
- **Change attribution**: Identifying who made a specific change and when, without relying on memory or informal communication.
- **Rationale retrieval**: Retrieving the documented business justification for why an assumption or structure changed, not just the fact that it changed.
- **Downstream linkage**: Tracing which dashboards, executive reports, or decisions were generated from a specific model version, so that a later-discovered model error can be traced to every decision it may have influenced.

### Common Pitfalls

- **Treating version control as a backup mechanism only**: Using "save as" with date-stamped filenames as the sole versioning practice, without a change log capturing rationale, which produces a technical history without an analytical one.
- **Undocumented hard-coded assumptions**: Embedding critical assumptions directly in formulas without labeling or sourcing them, making it difficult for anyone other than the original model builder to understand or safely modify the model later.
- **No designated model owner**: Allowing a model to be edited by anyone with file access without a single accountable owner, leading to conflicting or unreviewed changes over time.
- **Deleting rather than archiving prior versions**: Removing outdated model versions instead of archiving them, eliminating the ability to reconstruct historical decisions or perform before/after comparisons when assumptions are later questioned.
- **Governance disconnected from materiality**: Applying the same heavyweight approval process uniformly regardless of decision size, which either slows down low-risk decisions unnecessarily or, if the process is bypassed out of frustration, undermines governance entirely for high-risk decisions too.

**Related Topics**

- ERP and Cost Data Integration
- Dashboards and Executive Reporting
- Sensitivity Analysis in Make-or-Buy Decision Models
- Contract Renewal, Rebid, and Insourcing Reviews
- Vendor TCO Calculators and Their Biases
- Change Management in Financial Modeling Teams
- Audit and Compliance Standards for Financial Analytics
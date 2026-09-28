## Master Data Creation and Approval Workflows


### Overview

Creation and approval workflows are the operational control point where governance policy (roles, standards, RACI) is enforced in practice. Rather than permitting direct, unreviewed entry into master data tables, mature ERP landscapes route new records and significant changes through a structured request-review-approve-activate sequence. This is the mechanism that prevents the duplicate, incomplete, and inconsistent records that cleansing and deduplication processes must otherwise remediate after the fact.

### Why Workflow-Gated Creation Matters

**Key Points**

- Direct-entry models (any user with system access can create a material/vendor/customer record) are the primary root cause of duplicate and non-compliant master data, since no independent check occurs before the record becomes usable in transactions.
- Workflow gating shifts data quality control from *detection* (post-hoc data quality monitoring) to *prevention* (blocking bad data before it enters the system) — materially cheaper than remediation.
- Segregation of duties (the requestor cannot be the sole approver) is often a required control for financially sensitive master data (vendor banking details, GL account mapping) in SOX-relevant environments.

### General Workflow Architecture

```mermaid
flowchart TD
    A[Requestor Submits Request (svg_diagram)] --> B[Automated Field Validation]
    B -->|Fails| C[Return to Requestor]
    B -->|Passes| D[Duplicate Check]
    D -->|Potential Duplicate| E[Steward Review: Merge or Proceed]
    D -->|No Duplicate| F[Steward/Owner Approval]
    E --> F
    F -->|Rejected| C
    F -->|Approved| G[Record Activated in Production]
    G --> H[Downstream System Sync]
```



```
### Stages of a Creation Workflow

#### 1. Request Initiation

- Structured request form (not free-text email) capturing mandatory fields upfront, often via a workflow tool (SAP MDG, ServiceNow, a custom Fiori app) rather than directly in the transactional entry screen.
- Requestor identifies the business justification (e.g., "new supplier onboarded for raw material sourcing") to support later audit review.

#### 2. Automated Field Validation

- Format/type checks (tax ID checksum, required field presence) applied before the request proceeds to human review.
- Cross-field logic validation (e.g., "if country = X, tax ID format must match pattern Y").

**Key Points**
- Automating this stage reduces steward workload to genuinely ambiguous cases rather than obvious formatting errors, which is a common efficiency gain when moving from spreadsheet-based request processes to workflow tooling.

#### 3. Duplicate Check

- Fuzzy-match search against existing records (name, tax ID, address) executed automatically before the request reaches a human approver.
- Potential matches routed to the steward for a merge-or-proceed decision rather than allowing a new record to be created outright.

#### 4. Steward Review

- Business-context review: does the request make sense given known operational plans (e.g., is this vendor genuinely needed, or is it redundant with an existing approved source)?
- Steward may request additional information or correct minor formatting issues within policy-defined tolerance.

#### 5. Owner/Approver Sign-off

- Final approval by the accountable data owner or delegate, particularly for financially or operationally sensitive domains.
- For high-risk fields (vendor bank account, GL reconciliation account), a second independent approver is commonly required (four-eyes/dual control principle).

#### 6. Activation and Downstream Sync

- Record activated in the production master data table.
- Propagated to downstream/integrated systems (APS, MDM hub, subsidiary ledgers) per the system-of-record rules established in governance policy.

### Change (Not Just Create) Workflows

Approval gating is not limited to new record creation — material changes to existing records warrant the same rigor, scaled to risk.

| Change Type | Typical Control Level |
|---|---|
| Descriptive text update (long description) | Low — often self-service, logged but not approval-gated |
| MRP-relevant field (lead time, lot size) | Medium — steward review, since it affects planning outcomes |
| Vendor banking details | High — dual approval, often with independent verification callback |
| GL reconciliation account reassignment | High — Finance owner approval, audit-logged |
| Customer credit limit increase | High — tiered approval based on materiality threshold |

**Key Points**
- A tiered control model — where the rigor of approval scales with the field's business risk — is more sustainable than applying uniform maximum scrutiny to every change, which tends to produce workflow fatigue and workaround behavior (users seeking to bypass the process for routine changes).

### Workflow Design Patterns

#### A. Single-Step Approval

```mermaid
flowchart LR
    A[Request (svg_diagram)] --> B[Steward Approves] --> C[Activated]
```
```

Appropriate for low-risk domains/fields where a single steward has sufficient authority and context.

#### B. Multi-Step Sequential Approval

```mermaid
flowchart LR
    A[Request (svg_diagram)] --> B[Steward Review] --> C[Data Owner Approval] --> D[Finance Sign-off if GL-relevant] --> E[Activated]
```



```
Used for cross-functional or high-risk records (e.g., a new vendor requiring both Purchasing and Finance sign-off).

#### C. Parallel Approval

Multiple approvers review simultaneously rather than sequentially, reducing cycle time when approvals are independent (e.g., Purchasing approves commercial terms while Finance independently verifies banking details).

### Extension Workflows (Existing Record, New Organizational Scope)

A distinct but related workflow: extending an already-approved base record to a new organizational unit (e.g., a material already active in Plant A being extended to Plant B).

**Key Points**
- Extension workflows are typically lighter-weight than net-new creation, since core identity/classification data already exists and passed prior approval — the review focuses on plant/org-specific parameters (local MRP settings, local valuation) rather than re-validating the entire record.
- This distinction matters operationally: treating every extension as a full net-new creation request creates unnecessary approval burden and delays.

### Service Level Agreements and Cycle Time

| Request Type | Typical Priority | Illustrative SLA Target |
|---|---|---|
| Standard material creation | Normal | 1–2 business days |
| Urgent production-blocking material | Expedited | Same day |
| New vendor (standard) | Normal | 3–5 business days (includes verification) |
| Vendor banking detail change | High-control | 1–2 business days (dual approval required, not skippable) |

[Unverified] SLA targets vary widely by organization size, industry, and governance maturity; the figures above illustrate typical relative prioritization rather than a universal benchmark.

**Key Points**
- SLA design should balance control rigor against operational urgency — an overly slow workflow creates pressure for workarounds (e.g., using a generic/placeholder vendor record to avoid delay), which undermines the governance program's purpose.
- Expedite paths should still preserve mandatory controls (e.g., dual approval on banking data) even under time pressure, rather than allowing urgency to bypass segregation of duties.

### Auditability Requirements

- Full change history log: who requested, who approved, what changed, when, and (ideally) why.
- Immutable audit trail for financially sensitive fields, often a specific requirement under SOX-type internal control frameworks.
- Workflow tooling should support audit report generation without requiring manual reconstruction from email threads or ticket systems.

### Tooling Landscape

| Category | Examples | Function |
|---|---|---|
| Native ERP Workflow | SAP MDG, SAP Business Workflow, Oracle Approval Management | Embedded workflow tied directly to ERP master data tables |
| Generic Workflow/ITSM | ServiceNow, Jira Service Management | Used when master data requests are managed alongside broader IT service requests |
| MDM Platforms | Informatica MDM, Reltio, SAP MDG | Combine workflow, matching, and golden-record management natively |

### Common Pitfalls

**Key Points**
- Allowing direct-entry "backdoors" that bypass the formal workflow for perceived urgency, reintroducing the duplicate/quality risks the workflow was designed to prevent.
- Applying uniform heavy-approval requirements to all fields regardless of risk, causing workflow fatigue and informal workaround behavior.
- Failing to distinguish extension workflows from net-new creation, unnecessarily slowing routine multi-plant rollouts.
- Weak or missing audit trails on sensitive field changes, creating exposure during compliance audits.
- Designing the workflow around IT/system convenience rather than the actual business approval hierarchy, resulting in approvals granted by staff without genuine accountability for the decision.
- Not measuring workflow cycle time, leaving bottlenecks in the approval chain undetected until operational impact (e.g., delayed production due to a stuck vendor approval) forces attention.

### Related Topics
- Segregation of duties (SoD) design for financially sensitive master data fields
- SAP Master Data Governance (MDG) workflow configuration patterns
- Four-eyes/dual control principle implementation in ERP change management
- Audit trail and change log requirements under SOX-aligned internal controls
- Tiered risk-based approval models for master data field categories
- Workflow cycle-time measurement and bottleneck analysis in governance operations


```
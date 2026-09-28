## Sarbanes Oxley and Internal Controls


### Overview

The Sarbanes-Oxley Act of 2002 (SOX) is U.S. federal legislation establishing mandatory internal control requirements for publicly traded companies, enacted in response to major corporate accounting scandals. For organizations operating ERP/MRP systems, SOX compliance translates directly into specific, auditable requirements around system access controls, segregation of duties, change management, and data integrity — making the access and control disciplines discussed throughout this chapter not merely good practice but, for public companies, legal compliance obligations.

### Legislative Background and Scope

**Key Points**

- Enacted in 2002 following corporate accounting fraud cases that revealed inadequate internal controls over financial reporting; applies to U.S. publicly traded companies, though many privately held organizations voluntarily adopt SOX-aligned controls in anticipation of future public offering or as general best practice
- Establishes personal accountability for corporate executives (CEO and CFO certification requirements) regarding the accuracy of financial statements and the adequacy of internal controls supporting them, creating direct executive incentive for robust ERP control environments
- Section 404, the provision most directly relevant to ERP/MRP systems, requires management to assess and report on the effectiveness of internal controls over financial reporting (ICFR), with external auditor attestation for larger public companies

### SOX Requirements Relevant to ERP/MRP Systems

#### Internal Controls Over Financial Reporting (ICFR)

**Key Points**

- Requires documented, tested, and operating-effective controls over any system or process that materially affects financial statement accuracy — for manufacturing organizations, this directly encompasses inventory valuation, cost accounting, and the MRP-driven transactions feeding both
- ICFR scope typically includes application-level controls (system-enforced business rules, automated calculations, validation logic) and IT general controls (access management, change management, and computer operations) covering the systems supporting financial processes
- Materiality thresholds determine which processes and controls fall within SOX scope — not every system function requires SOX-level control rigor, but those materially affecting financial statement accuracy (which for a manufacturer commonly includes inventory valuation and cost of goods sold calculation) generally do

#### IT General Controls (ITGC)

| ITGC Domain | ERP/MRP Relevance |
| --- | --- |
| Access Management | Directly maps to Role Based Access Control and Authorization Concepts — provisioning, deprovisioning, and periodic access review as SOX-required controls |
| Segregation of Duties | Directly maps to the SoD discipline covered earlier — SOX auditors specifically test for conflicting access combinations in financially relevant roles |
| Change Management | Directly maps to Incident, Problem, and Change Management Using ITIL — SOX requires documented approval, testing, and authorization for changes to financially relevant system configuration |
| Computer Operations | Encompasses backup, disaster recovery, and batch job monitoring (including the MRP regeneration and financial close batch processes discussed in System Optimization and Performance Tuning and First Period End Close Support) |

**Key Points**

- These four ITGC domains form the backbone against which SOX auditors typically test ERP/MRP system controls, meaning the governance practices established under this chapter's earlier topics are not independent best practices but the specific, testable controls SOX compliance requires
- ITGC deficiencies (e.g., an SoD conflict in a financially relevant role, or an undocumented emergency change to cost accounting configuration) can result in a control deficiency finding that, if significant enough, escalates to a "material weakness" — a serious compliance and disclosure event

#### Automated Application Controls

**Key Points**

- System-enforced business rules directly supporting financial statement accuracy: three-way match validation (purchase order, receipt, invoice), approval workflow enforcement, automated inventory valuation calculation, and cost variance calculation logic
- MRP-specific application controls include the accuracy and integrity of inventory quantity calculations feeding valuation (directly connecting to the opening balances and inventory counts and First Period End Close Support disciplines), since inventory valuation is typically a materially significant financial statement line item for manufacturers
- Configuration changes to these automated controls (e.g., modifying a three-way match tolerance threshold) require the same change management rigor and documentation discussed under Incident, Problem, and Change Management Using ITIL, specifically because they directly affect financial reporting accuracy

### SOX Control Testing and Documentation

#### Control Documentation Requirements

**Key Points**

- Each in-scope control requires formal documentation: control objective, control owner, control description (what specifically is performed and how), frequency, and evidence of operation
- Documentation must be sufficiently detailed for an independent party (internal or external auditor) to understand and test the control without relying on undocumented institutional knowledge — directly reinforcing the documentation discipline emphasized throughout Post Go Live Review and Lessons Learned and Technical Debt and Custom Code Retirement
- Control documentation requires periodic refresh to remain accurate as the underlying process or system configuration evolves — stale control documentation describing a process that no longer matches actual system behavior is itself a compliance finding

#### Control Testing Approach

| Testing Type | Description | Typical Application |
| --- | --- | --- |
| Design effectiveness testing | Confirms the control, if operating as designed, would actually prevent or detect the risk it addresses | Performed when a control is first established or materially changed |
| Operating effectiveness testing | Confirms the control actually operated as designed over the testing period, typically via sample testing of actual transactions/evidence | Performed on a recurring (often annual) basis for all in-scope controls |
| Walkthrough | Detailed process tracing from transaction initiation through financial statement impact, used to identify all relevant controls and confirm understanding | Typically performed annually or upon significant process change |

**Key Points**

- GRC tools, as discussed under Governance, Risk, and Compliance Tools, are frequently the primary evidence source for operating effectiveness testing of access and SoD controls, since they provide the systematic, timestamped records auditors require rather than relying on manual evidence compilation
- Testing sample sizes and methodology are typically governed by audit firm methodology and materiality guidelines rather than organization-determined, though the underlying system must be capable of producing the evidence (audit trails, approval records, access logs) the testing methodology requires

### SOX Compliance Process Flow

```mermaid
flowchart TD
    A[Identify In-Scope Financial Processes] --> B[Process Walkthrough & Risk Assessment]
    B --> C[Identify Key Controls — ITGC & Application]
    C --> D[Document Control Design]
    D --> E[Test Design Effectiveness]
    E --> F{Control Adequately Designed?}
    F -->|No| G[Remediate Control Design]
    G --> D
    F -->|Yes| H[Operate Control Throughout Period]
    H --> I[Collect Operating Evidence]
    I --> J[Test Operating Effectiveness]
    J --> K{Operating as Designed?}
    K -->|No| L[Document Deficiency]
    L --> M{Severity Assessment}
    M -->|Material Weakness| N[Executive Disclosure Required]
    M -->|Significant Deficiency| O[Remediation Plan & Tracking]
    M -->|Minor Deficiency| O
    K -->|Yes| P[Control Operating Effectively]
    O --> H
    N --> O
```

### Deficiency Severity Classification

**Key Points**

- **Material Weakness**: A deficiency, or combination of deficiencies, creating a reasonable possibility that a material misstatement in financial statements would not be prevented or detected — the most severe classification, requiring public disclosure and potentially affecting external auditor opinion
- **Significant Deficiency**: Less severe than a material weakness but still important enough to merit attention from those responsible for financial reporting oversight (typically the audit committee)
- **Minor/Control Deficiency**: A deficiency in the design or operation of a control that does not rise to the level of significant deficiency, tracked and remediated through normal internal governance
- SoD conflicts in financially relevant roles (see Segregation of Duties) and inadequately controlled changes to financial-impact configuration are common sources of both significant deficiency and material weakness findings in ERP-supported organizations, underscoring why the access and change governance disciplines covered earlier in this chapter carry direct SOX compliance weight

### Intersection with ERP/MRP-Specific Disciplines

**Key Points**

- **Inventory Valuation Controls**: The opening balances and inventory counts discipline and ongoing cycle counting reconciliation directly support SOX-relevant inventory valuation assertions; inadequate count/reconciliation controls are a common manufacturing-sector SOX finding area
- **Change Management Documentation**: Every configuration change affecting financially relevant calculation logic (cost roll-ups, valuation methods, approval thresholds) requires SOX-compliant change documentation, extending beyond the general IT change management good practice into a specific compliance requirement with defined evidence standards
- **Access Certification Evidence**: Periodic access review/recertification (see Role Based Access Control) must produce retained, auditable evidence of the review having genuinely occurred and any identified issues having been remediated — a compliance-driven reason the "certification without follow-through" pitfall noted under GRC tooling is a genuine SOX risk, not merely a governance inefficiency
- **System Change and Release Testing**: Major upgrades and releases (see Release and Upgrade Management and Cloud Release Cycles and Regression Readiness) affecting financially relevant functionality require SOX-appropriate testing documentation and re-validation of affected controls, since a release can inadvertently alter control operation even when not explicitly intended to

### Governance and Ownership

| Responsibility | Typical Owner |
| --- | --- |
| Overall SOX compliance program ownership | Internal audit / corporate controller function |
| Control documentation and testing | Internal audit, often with process owner participation |
| ITGC-specific control operation | IT/Security function (access management, change management) |
| Remediation of identified deficiencies | Control owner, tracked by internal audit |
| External auditor coordination | Corporate controller / CFO office |

**Key Points**

- ERP/MRP-specific SOX responsibilities are typically distributed across the Center of Excellence (for ITGC operation and evidence), business process owners (for application control operation), and internal audit (for overall program governance and testing coordination), requiring the same cross-functional collaboration model established throughout this chapter's governance discussions
- MRP/planning-specific SOX scope determination benefits from involvement of someone with genuine domain understanding of which planning-related configurations and processes are materially significant to financial reporting, avoiding both under-scoping (missing a genuinely material planning-related control) and over-scoping (subjecting non-material planning minutiae to unnecessary compliance testing overhead)

**Example**

During annual SOX testing, an external auditor's operating effectiveness sample identifies a purchase order where the same individual both created the requisition and approved it, despite the organization's documented SoD control asserting this combination is prevented by role design. Investigation traces the exception to a temporary emergency access grant (see the Governance, Risk, and Compliance Tools discussion of firefighter access) issued during a staffing gap, used appropriately for its intended emergency purpose but not excluded from the standard SoD testing sample. The finding is classified as a minor deficiency given its isolated nature and the presence of a documented, time-bound emergency access control, and remediation focuses on ensuring emergency access usage is flagged for exclusion or separate review methodology in future testing samples, distinguishing genuine emergency access application from an undocumented SoD control failure.

**Conclusion**

Sarbanes-Oxley compliance transforms the access control, segregation of duties, and change management disciplines discussed throughout this chapter from general best practice into specific, legally mandated, and externally audited requirements for public companies. Effective compliance depends on maintaining the same governance disciplines established earlier — RBAC, SoD monitoring, disciplined change management, and GRC tooling — but with the additional rigor of formal control documentation, systematic testing evidence, and deficiency severity assessment that SOX's audit and disclosure framework specifically requires.

**Related Topics**

- Segregation of Duties
- Role Based Access Control and Authorization Concepts
- Governance, Risk, and Compliance Tools
- Incident, Problem, and Change Management Using ITIL
- Audit Trail and Transaction Logging Requirements
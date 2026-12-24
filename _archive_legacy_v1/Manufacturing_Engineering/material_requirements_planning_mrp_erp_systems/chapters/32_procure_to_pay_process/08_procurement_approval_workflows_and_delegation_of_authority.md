## Procurement Approval Workflows and Delegation of Authority


### Overview

Procurement Approval Workflows are the structured sequences of authorization required before purchasing documents (requisitions, purchase orders, invoices, payments) can proceed to the next stage. Delegation of Authority (DoA) is the governance framework that defines who holds approval rights, at what spend thresholds, and under what conditions those rights can be sub-delegated. Together, they form the control layer that enforces accountability and segregation of duties across the entire Procure-to-Pay cycle.

### Key Points

- Approval workflows are typically **rule-based**, routing a document to specific approvers based on attributes like spend amount, cost center, item category, or vendor risk classification.
- A **Delegation of Authority matrix** is the governing policy document that maps approval limits to organizational roles or positions, independent of who currently holds that role.
- Workflows can be **sequential** (one approver must approve before the next is notified), **parallel** (multiple approvers act simultaneously), or **hybrid** (a mix, e.g., parallel department heads followed by sequential finance sign-off).
- **Threshold-based escalation** routes higher-value transactions to progressively senior approvers, ensuring proportional oversight relative to financial risk.
- Segregation of duties (SoD) principles typically prevent the same individual from creating a requisition, approving it, and receiving the goods — a control against fraud and error that approval workflow design must enforce structurally, not just procedurally.

### Delegation of Authority Matrix Structure

A DoA matrix typically defines approval limits by role, transaction type, and sometimes category or vendor risk tier:

| Role | Requisition Limit | PO Approval Limit | Invoice/Payment Approval | Contract Signing Authority |
| --- | --- | --- | --- | --- |
| Requester/Buyer | Up to $1,000 | — | — | — |
| Department Manager | Up to $10,000 | Up to $10,000 | Up to $10,000 | No |
| Director | Up to $50,000 | Up to $50,000 | Up to $50,000 | Up to $25,000 |
| VP/Senior Director | Up to $250,000 | Up to $250,000 | Up to $250,000 | Up to $100,000 |
| CFO/Executive Committee | Unlimited (or Board referral above set ceiling) | Unlimited | Unlimited | Unlimited (within Board policy) |

Actual thresholds, role names, and category-specific rules vary significantly by organization size, industry, and regulatory environment. [Inference: the table above illustrates a common structural pattern rather than a universal standard — public sector and highly regulated entities frequently impose additional statutory thresholds below which competitive bidding or additional approvals are mandatory.]

### Approval Workflow Types

**Sequential (Serial) Approval**

- Document routes to Approver A; only upon their approval does it route to Approver B, and so on.
- Provides strict, auditable chain of custody but is slower, since each step is a bottleneck.

**Parallel Approval**

- Document routes to multiple approvers simultaneously (e.g., both the requesting department head and the budget owner).
- Faster overall cycle time, but requires clear rules for what happens if approvers disagree or one rejects.

**Conditional/Rule-Based Routing**

- Routing logic changes dynamically based on document attributes (e.g., IT purchases route through IT security review; capital expenditures route through finance committee regardless of dollar amount).

**Threshold Escalation**

- A single document may pass through multiple approval tiers as it exceeds successive dollar thresholds, common in the DoA matrix pattern above.

### Process Flow

```mermaid
flowchart TD
    A[Requisition Created] --> B{Within Requester's Own Limit?}
    B -->|Yes, and Budget Available| C[Auto-Approved]
    B -->|No| D[Route to Next Authority Level per DoA Matrix]
    D --> E{Category-Specific Rule Triggered?}
    E -->|Yes, e.g., IT/Legal/Capex| F[Additional Specialist Approval Required]
    E -->|No| G[Standard Hierarchical Approval]
    F --> H[Specialist Reviews and Approves/Rejects]
    G --> I{Amount Exceeds Current Approver's Limit?}
    I -->|Yes| J[Escalate to Next Tier]
    I -->|No| K[Approver Decision]
    J --> K
    H --> K
    K -->|Approved| L[Requisition Converted to PO]
    K -->|Rejected| M[Returned to Requester with Comments]
    L --> N[PO Approval Workflow - May Repeat Same Logic]
    N --> O[PO Released to Vendor]
```

### Delegation Mechanics

**Temporary Delegation (Out-of-Office)**

- When an approver is unavailable, their authority is temporarily delegated to a named substitute (often their manager or a designated peer), with system logs preserving both the original approver of record and the actual delegate who acted.
- Time-bound and typically auto-expiring to prevent indefinite unauthorized delegation.

**Standing Delegation (Sub-Delegation)**

- A senior role holder permanently delegates a portion of their authority downward (e.g., a VP delegating up to $25,000 approval to a trusted director) — this is a formal DoA matrix change, not a temporary workaround, and typically requires governance/compliance sign-off.

**System-Enforced vs. Policy-Only Delegation**

- **System-enforced**: the ERP/procurement system technically blocks any approval attempt exceeding a role's configured limit, regardless of intent.
- **Policy-only**: limits exist in a governance document but are not technically enforced in the system, relying on manual compliance and audit review — a materially weaker control. [Inference: whether an organization's controls are system-enforced or policy-only significantly affects audit risk rating, though this varies by organizational maturity rather than being a fixed rule.]

### Segregation of Duties (SoD) in Approval Design

A well-designed approval workflow structurally prevents these common SoD conflicts:

| Conflicting Duty Pair | Risk if Combined |
| --- | --- |
| Requisition creation + Requisition approval | Self-approval of unauthorized purchases |
| PO approval + Goods receipt posting | Fictitious receipt confirmation to release payment |
| Vendor master creation + Invoice approval | Fraudulent/shell vendor payment schemes |
| Invoice approval + Payment execution | Unauthorized or duplicate payment release |

Most ERP systems implement SoD via role-based access control (RBAC), technically restricting which transaction combinations a single user ID can perform, supplemented by periodic SoD conflict reports reviewed by internal audit.

### Example

A department requests a $75,000 software purchase. Per the DoA matrix: department managers approve up to $10,000, directors up to $50,000, and VPs up to $250,000. Because the request exceeds the director's limit, the workflow automatically escalates past the director tier (who may still provide a recommendation/endorsement) to the VP for final approval. Separately, because the purchase is a software/IT category, a parallel rule routes the request to IT Security for a data-risk review, which must also clear before the PO can be released — regardless of dollar amount, since the category rule operates independently of the value-based escalation path.

### Governance and Audit Considerations

- **DoA matrix versioning**: the matrix should be a formally version-controlled document with clear effective dates, since retroactively applying a changed limit to historical transactions creates audit ambiguity.
- **Periodic recertification**: organizations typically require periodic (e.g., annual) review and re-approval of who holds which delegated authority, catching stale access from role changes or departures.
- **Audit trail requirements**: every approval action should be logged with timestamp, approver identity, and the specific document version approved, supporting both internal audit and external financial statement audit requirements.
- **Exception/override logging**: any manual override of standard workflow routing (e.g., emergency purchase bypass) should be separately logged and typically requires post-hoc executive or audit review.

### System Implementation Notes

- **SAP MM/SRM**: Approval workflows are typically configured through the Business Workflow engine or Flexible Workflow (in S/4HANA), with release strategies defined by characteristic combinations (value, purchasing org, material group) mapped to release codes/approvers.
- **Oracle Fusion**: Approval Management Extensions (AMX) / BPM Worklist define hierarchical and rule-based routing, with approval rules configurable by document type, amount, and business unit.
- **Coupa/SAP Ariba (procurement-specific platforms)**: Typically offer visual workflow builders allowing procurement/finance teams to configure approval chains without core ERP development involvement, often with more flexible conditional logic than native ERP modules. [Inference: the relative flexibility comparison reflects general platform positioning and may not hold for every specific ERP version or procurement platform configuration.]

### Conclusion

Procurement Approval Workflows and Delegation of Authority together translate an organization's risk tolerance and governance policy into enforceable, auditable transaction controls. Effective design requires balancing approval rigor against processing speed, ensuring segregation of duties is structurally enforced rather than merely documented, and maintaining the DoA matrix as a living governance artifact rather than a static policy that drifts out of alignment with actual organizational structure over time.

### Related Topics

- Segregation of Duties (SoD) Risk Analysis and Reporting
- Role-Based Access Control (RBAC) in ERP Systems
- Requisition-to-PO Conversion Rules
- Emergency/Off-Cycle Purchase Exception Handling
- Vendor Master Data Governance and Approval Controls
- Contract Signing Authority vs. Purchase Order Approval Authority
- Internal Audit Testing of Procurement Controls
- Workflow Engine Configuration (SAP Business Workflow, Oracle AMX)
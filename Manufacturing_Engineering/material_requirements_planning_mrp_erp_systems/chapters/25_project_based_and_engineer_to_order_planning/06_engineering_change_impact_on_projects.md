## Engineering Change Impact on Projects

### Overview

Engineering Change Impact on Projects addresses how ERP/MRP systems propagate design and specification changes into active Engineer-to-Order (ETO) projects — updating BOMs, routings, network activities, material requirements, costs, and schedules while preserving traceability to the original baseline. Unlike standard product engineering changes (which typically apply forward to future orders of a make-to-stock item), project-context engineering changes must be evaluated against **already-committed** material, in-progress work, and customer-agreed contract terms, making impact analysis and controlled propagation the central technical challenge.

### Why Engineering Changes Are Different in Project Context

In make-to-stock manufacturing, an engineering change record typically takes effect from a validity date forward, cleanly separating "old" and "new" production. In ETO/project environments:

- The project may already have **procured, received, or consumed** materials against the pre-change design
- Network activities may already be **in progress or complete**
- The customer contract value and milestone billing plan may need renegotiation
- Cost and revenue recognition already booked against the original baseline must be reconciled, not simply overwritten

This means every engineering change in a project context requires an explicit **impact assessment** before propagation, rather than a simple effective-date cutover.

### Engineering Change Order (ECO) Structure

An ECO in project/ETO context typically carries:

| Field | Purpose |
| --- | --- |
| Change Request/Order ID | Unique identifier, often linked to a customer RFC (Request for Change) |
| Affected Objects | BOM items, routing/network operations, drawings, WBS elements |
| Reason Code | Customer request, design error, regulatory, cost reduction, supplier substitution |
| Effectivity | Date, serial number, or project-specific effective point |
| Impact Classification | Cost impact, schedule impact, scope impact |
| Approval Status | Draft → Under Review → Approved → Implemented |
| Cost/Price Impact | Delta to project budget and contract value (if customer-billable) |

### Change Impact Categories

#### 1. Bill of Material (BOM) Changes

- **Component substitution**: Replacing one part number with another (e.g., supplier discontinued a component)
- **Quantity change**: Revised quantity per assembly
- **Add/delete components**: New parts required, or previously planned parts no longer needed

**Impact on MRP**: Since project materials are typically held as project/sales order stock (see Project Stock and MTO Pegging), a BOM change triggers **BOM comparison/reconciliation** against already-pegged supply:

```mermaid
flowchart TD
    ECO[Engineering Change<br/>Approved] --> CMP[BOM Comparison:<br/>Old vs New]
    CMP --> A{Component already<br/>procured/received?}
    A -->|Yes, obsolete| SCRAP[Evaluate: Scrap,<br/>Return, or Rework]
    A -->|Yes, still valid| KEEP[Retain existing<br/>pegged stock]
    A -->|Not yet ordered| CANCEL[Cancel open<br/>requisition/PO]
    CMP --> NEW[New Component<br/>Requirement]
    NEW --> MRP[MRP Run:<br/>Project-Specific]
    MRP --> NEWPR[New Planned Order /<br/>Purchase Requisition]
    NEWPR -->|pegged to| WBS[WBS Element]
```

#### 2. Routing/Network Activity Changes

- Added, removed, or resequenced operations
- Revised durations or resource assignments
- New predecessor/successor relationships

**Impact on schedule**: Any change to network activity duration or sequence requires **rescheduling** (forward/backward pass recalculation), which may shift the critical path (see Work Breakdown Structure and Network Planning). If the change occurs on an activity already in progress or complete, the system must handle **partial confirmation reconciliation** — work already confirmed against the old routing doesn't simply disappear.

#### 3. Cost and Budget Impact

Every material and routing change has a derivable cost delta:

$$\Delta \text{Cost} = \text{New Estimated Cost} - \text{Original Planned Cost}$$

This delta must be evaluated against:

- **Remaining budget availability** (via Availability Control/AVAC, if configured) — see Project Costing and Revenue Recognition
- **Estimate at Completion (EAC)** — a material EAC increase can trigger loss recognition review if it pushes EAC above contract value
- **Contract value** — if the change is customer-driven and billable, a corresponding contract/billing plan amendment is required

#### 4. Scrap, Rework, and Obsolescence of In-Flight Material

When an ECO invalidates material already received into project stock:

| Disposition | Accounting/Planning Treatment |
| --- | --- |
| Scrap | Written off against the WBS element as a variance/loss; MRP generates new requirement for replacement |
| Return to Vendor | Reverses goods receipt; may incur restocking fees tracked as additional project cost |
| Rework | New network activity/operation added to convert existing material to new spec; labor/material cost added |
| Use As-Is (Waiver) | Engineering issues a deviation/waiver; no material impact, but must be documented against the ECO record |

[Inference] The specific disposition workflow and required approval levels vary significantly by industry (aerospace/defense environments typically require formal waiver/deviation documentation tied to the ECO, while general industrial ETO may handle disposition more informally) — exact governance depends on the organization's quality system, not the ERP alone.

### Change Propagation Through Pegged Supply Chain

Because project materials carry explicit pegging (planned order → requisition → PO → goods receipt, all linked to the WBS element), an approved ECO must propagate through every level of that chain that hasn't yet completed:

1. **Open planned orders**: Automatically adjusted/regenerated by the next MRP run reflecting the new BOM
2. **Open purchase requisitions**: May be automatically canceled/regenerated if not yet converted, or flagged for manual review if a requisition is close to conversion
3. **Released purchase orders**: Typically require **manual intervention** — the system generates an exception message (e.g., "PO quantity/date no longer matches requirement") rather than auto-canceling a legally committed order
4. **Goods receipts already posted**: Cannot be retroactively changed by MRP; require the scrap/rework/return disposition above

This is the same reschedule/exception propagation mechanism used for date changes (see Project Stock and MTO Pegging), extended here to cover *specification* changes, not just *timing* changes.

### Change Impact on Milestone Billing and Revenue Recognition

If an approved ECO changes contract scope or value:

- The **billing plan** may require a new or revised milestone line reflecting the change order's incremental value
- **Cost-to-cost POC** revenue recognition requires updating the EAC, which produces a **cumulative catch-up adjustment** to revenue recognized to date (see Project Costing and Revenue Recognition) — a design change discovered mid-project doesn't just affect future periods, it retroactively adjusts the recognition percentage applied to date
- If the ECO is **not customer-billable** (e.g., an internal design correction with no scope change), the cost impact absorbs into project margin without a corresponding contract value change — directly eroding profitability

**Example**

A project is 40% complete (cost-to-cost) with contract value $1,000,000 and EAC $750,000. An engineering change requires rework of a fabricated component already 60% complete:

| Impact | Value |
| --- | --- |
| Rework labor + material cost | $25,000 |
| Revised EAC | $775,000 |
| New % complete | $300{,}000 / 775{,}000 = 38.7\%$ (down from 40%) |
| Revenue recognized to date (unchanged contract value) | $1{,}000{,}000 \times 0.387 = 387{,}000$ |
| Catch-up adjustment this period | $387{,}000 - 400{,}000 = -13{,}000$ (revenue reversal) |

If the change is instead customer-requested and billable at $40,000 additional contract value, the contract value updates to $1,040,000 before recalculating recognized revenue, offsetting the erosion.

### Version Control and Baseline Preservation

Robust ECO handling requires the system to preserve traceability:

- **Baseline snapshot**: The original approved WBS/network/BOM/cost plan retained for variance reporting even after changes are implemented
- **Change history log**: Each ECO recorded against the affected WBS element/network activity, supporting audit trail requirements (critical in regulated industries)
- **As-planned vs. as-built reporting**: Enables comparison of original scope/cost/schedule against the change-adjusted current baseline, distinct from actual execution variance



```
Original Baseline (T0) ──► ECO-001 (T1) ──► ECO-002 (T2) ──► Current Baseline
       │                        │                  │
   Budget: $750K          Budget: $775K      Budget: $815K
   Schedule: 18wk         Schedule: 19wk     Schedule: 19wk
```

### Key Points

- Engineering changes in project context require explicit impact assessment against already-committed material, in-progress work, and booked revenue — not a simple forward effective-date cutover
- BOM/routing changes propagate automatically through open planned orders but generally require manual intervention for released purchase orders and posted goods receipts
- Material disposition (scrap/return/rework/waiver) for in-flight stock invalidated by a change must be explicitly resolved and costed against the WBS element
- Cost impact from an ECO directly affects EAC, which flows into cost-to-cost POC as a cumulative catch-up revenue adjustment — design changes have immediate financial reporting consequences, not just operational ones
- Customer-billable changes require corresponding contract value and billing plan amendments to avoid margin erosion
- Baseline preservation and change history are essential for as-planned vs. as-built variance reporting and audit traceability

**Conclusion**

Engineering Change Impact on Projects sits at the intersection of design control, material planning, cost accounting, and revenue recognition — a single approved ECO can simultaneously invalidate procured material, shift the critical path, alter the EAC, and trigger a revenue catch-up adjustment. Because project materials are pegged and costs are already partially recognized, ERP systems must treat project-context changes as a controlled, assessed propagation through the existing WBS/network/pegging structure rather than a simple substitution, preserving both operational continuity and financial traceability back to the original contract baseline.

**Related Topics**

- Work Breakdown Structure and Network Planning (rescheduling mechanics)
- Project Stock and Make-to-Order Pegging (propagation through pegged supply)
- Project Costing and Revenue Recognition (EAC and catch-up adjustments)
- Engineering Change Management and Configuration Control (ECM/PLM Integration)
- Deviation and Waiver Management in Regulated Industries
- Claim and Change Order Negotiation with Customers
- As-Planned vs. As-Built Variance Analysis
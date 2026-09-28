## Recall Management


### Overview

Recall Management is the set of processes, data structures, and system controls that let an organization identify, contain, and remove affected products from production, inventory, and the distribution chain when a quality, safety, or compliance issue is discovered. In an MRP/ERP context, recall management depends heavily on **lot/serial traceability**, **genealogy (where-used and where-from) tracking**, and **status control** across the supply chain — from raw material receipt through work-in-process (WIP), finished goods, and customer shipment.

A recall is only as fast and precise as the traceability data underpinning it. Poor lot genealogy forces a company into an overly broad recall (recalling more product than necessary, at higher cost and reputational risk) or an incomplete one (missing affected units, creating legal and safety exposure).

### Key Points

- **Traceability is the foundation**: Recall execution speed and precision are bounded by how granular and accurate the lot/serial genealogy data is.
- **Forward and backward trace**: Backward trace (where did this lot's components come from) supports root-cause analysis; forward trace (where did this lot go) supports containment.
- **Recall vs. withdrawal vs. stop-ship**: These are distinct regulatory/operational actions with different triggers and scopes.
- **Speed-accuracy tradeoff**: Systems must balance query performance against the depth of genealogy traversal needed during a live recall event.
- **Regulatory timelines**: Many industries (food, pharma, medical device, automotive) have mandated notification windows that the ERP's recall workflow must support.

### Core Traceability Data Model

Recall management sits on top of three interlocking data structures:

1. **Lot/Serial Master** — unique identifier, status (active, quarantined, recalled, disposed), quantity, location, expiration/manufacture date.
2. **Genealogy/Where-Used Records** — parent-child relationships created at each transaction: receipt, issue-to-production, production consumption, transfer, shipment.
3. **Transaction History** — the append-only ledger of every movement, consumption, and status change tied to a lot.

$$G(l) = \{c_1, c_2, \dots, c_n\} \quad \text{where } c_i \text{ are component lots consumed into lot } l$$

This genealogy function $G(l)$ must be traversable in both directions:

- **Backward trace** $G^{-1}(l)$: given a finished-goods lot, find every raw material/component lot that went into it — used for root-cause investigation (e.g., "which supplier lot of resin caused the defect?").
- **Forward trace** $G(c)$: given a contaminated raw material lot, find every downstream lot (WIP and finished goods) it touched, and every customer shipment containing those lots — used for containment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">Lot Genealogy Trace Directions (svg_diagram)</text>

<rect x="20" y="70" width="140" height="40" rx="4" fill="#fde2e2" stroke="#b23b3b" />
<text x="90" y="94" text-anchor="middle">Raw Lot R-101</text>
<rect x="20" y="130" width="140" height="40" rx="4" fill="#fde2e2" stroke="#b23b3b" />
<text x="90" y="154" text-anchor="middle">Raw Lot R-102</text>

<rect x="260" y="100" width="140" height="40" rx="4" fill="#fff3cd" stroke="#a07d1a" />
<text x="330" y="124" text-anchor="middle">WIP Lot W-50</text>

<rect x="500" y="100" width="140" height="40" rx="4" fill="#d4edda" stroke="#2e7d32" />
<text x="570" y="124" text-anchor="middle">FG Lot F-900</text>

<rect x="620" y="40" width="120" height="35" rx="4" fill="#d0e7ff" stroke="#1a5fa0" />
<text x="680" y="62" text-anchor="middle" font-size="12">Ship SO-4471</text>
<rect x="620" y="180" width="120" height="35" rx="4" fill="#d0e7ff" stroke="#1a5fa0" />
<text x="680" y="202" text-anchor="middle" font-size="12">Ship SO-4488</text>

<line x1="160" y1="90" x2="260" y2="115" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="160" y1="150" x2="260" y2="125" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="400" y1="120" x2="500" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="640" y1="115" x2="640" y2="75" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="640" y1="130" x2="640" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />

<path d="M 570 160 C 470 260, 200 260, 90 190" stroke="#b23b3b" stroke-width="1.5" fill="none" stroke-dasharray="5,4" marker-end="url(#arrowRed)" />
<text x="330" y="270" text-anchor="middle" fill="#b23b3b" font-size="12">Backward trace: root-cause investigation</text>

<path d="M 90 190 C 200 320, 550 320, 680 235" stroke="#1a5fa0" stroke-width="1.5" fill="none" stroke-dasharray="5,4" marker-end="url(#arrowBlue)" />
<text x="380" y="345" text-anchor="middle" fill="#1a5fa0" font-size="12">Forward trace: containment / recall scope</text>
</svg>

### Recall vs. Withdrawal vs. Stop-Ship

| Action | Trigger | Scope | System Behavior |
| --- | --- | --- | --- |
| **Stop-Ship** | Suspected defect, investigation pending | Blocks outbound shipment of specific lots | Status flag on lot set to "hold"; sales order fulfillment engine checks lot status before pick/pack |
| **Withdrawal** | Confirmed minor issue, non-safety | Product removed from market, not always publicly announced | Recall workflow triggered but notification tier is internal/distributor-only |
| **Recall** | Confirmed safety/compliance issue | Full removal from market, often regulator-mandated public notice | Full recall workflow: notification, disposition, regulatory reporting |

### Recall Workflow in an ERP/MRP System

1. **Trigger event** — a quality hold, customer complaint, supplier notification, or internal QA finding flags a specific lot or lot range.
2. **Lot status change** — the affected lot(s) are transitioned to a "quarantine" or "recalled" status. This status must propagate to any inventory location and block further transactions (pick, ship, consume in production).
3. **Genealogy traversal** — the system runs forward trace from the triggering lot(s) to identify every downstream WIP and FG lot, and every shipment/customer record touched.
4. **Scope determination** — quality/regulatory affairs review the trace output to define the recall boundary (e.g., "all FG lots produced between date X and Y using raw lot R-101").
5. **Notification generation** — customer, distributor, and (where mandated) regulatory notifications are generated from the shipment records identified in step 3.
6. **Disposition tracking** — returned or quarantined units are tracked through disposition (scrap, rework, return-to-vendor) with quantities reconciled against the original shipment quantities.
7. **Closure and reporting** — the recall event is closed once all identified quantities are accounted for; a closure report documents root cause, scope, and corrective action (CAPA).

```mermaid
flowchart TD
    A[Trigger Event: QA hold / complaint / supplier notice] --> B[Set Lot Status: Quarantined]
    B --> C[Forward Genealogy Trace]
    C --> D[Identify Affected WIP Lots]
    C --> E[Identify Affected FG Lots]
    E --> F[Identify Affected Shipments/Customers]
    D --> G[Scope Determination by QA/Regulatory]
    F --> G
    G --> H[Generate Customer/Distributor Notifications]
    G --> I{Regulatory Reporting Required?}
    I -->|Yes| J[File Regulatory Report within Mandated Window]
    I -->|No| K[Internal Withdrawal Only]
    H --> L[Track Returns/Disposition]
    J --> L
    K --> L
    L --> M[Reconcile Quantities: Shipped vs Returned vs Disposed]
    M --> N[Closure Report + CAPA]
```

### Data Requirements for Effective Recall

- **Lot-level granularity**: Serializing or lotting at too coarse a level (e.g., weekly production batches instead of shift-level lots) inflates the scope of every future recall.
- **Bidirectional genealogy links**: The system must persist both "consumed from" and "consumed into" relationships at every transaction, not just aggregate quantities.
- **Ship-to traceability**: Sales order/shipment records must retain the lot(s) shipped against each line, not just item and quantity.
- **Expiration/shelf-life linkage**: For perishable or shelf-life-limited goods, recall scoping often intersects with expiration date ranges.
- **Supplier lot linkage**: Incoming inspection must record the supplier's lot number against the internal receipt lot to support backward trace into the supply base.

### Example: Recall Scope Query

A simplified representation of the query logic used to determine forward-trace scope, given a contaminated raw material lot:

```sql
WITH RECURSIVE trace AS (
    SELECT lot_id, parent_lot_id, 1 AS level
    FROM genealogy
    WHERE parent_lot_id = 'R-101'  -- triggering raw material lot

    UNION ALL

    SELECT g.lot_id, g.parent_lot_id, t.level + 1
    FROM genealogy g
    INNER JOIN trace t ON g.parent_lot_id = t.lot_id
)
SELECT DISTINCT lot_id, level
FROM trace
ORDER BY level;
```

This recursive traversal walks the genealogy table outward from the triggering lot to every dependent lot, regardless of how many production stages separate them. [Inference] Performance on this kind of recursive query degrades as genealogy depth and fan-out increase, so production systems typically maintain a **materialized/denormalized trace table**, refreshed on each transaction, to keep recall-time queries fast rather than relying on live recursive joins during an active event.

### Recall Performance Metrics

Organizations typically track:

- **Time to trace** — elapsed time from trigger to complete scope identification.
- **Recall effectiveness rate** — percentage of affected quantity actually recovered/accounted for, often benchmarked against regulatory targets (e.g., FDA mock recalls commonly target high recovery percentages within a defined window). [Unverified] Specific numeric targets vary by regulatory jurisdiction and product class and should be confirmed against the applicable regulation rather than assumed.
- **Scope precision** — ratio of lots correctly identified as affected vs. over-scoped (unnecessarily included) lots, an indicator of traceability granularity quality.

### Integration Points in ERP/MRP

- **Quality Management Module**: Originates the hold/nonconformance record that triggers the recall workflow.
- **Inventory Management**: Enforces lot status blocks at pick, pack, and production-issue transactions.
- **Warehouse Management (WMS)**: Executes physical quarantine/segregation of affected stock.
- **Sales & Distribution**: Supplies shipment-to-customer lot records for notification generation.
- **Procurement/Supplier Management**: Supplies backward-trace data for supplier corrective action requests (SCARs).
- **Document Management/Compliance**: Stores and version-controls the recall notice, regulatory correspondence, and closure report.

### Common Pitfalls

- Treating recall management as a standalone module rather than a cross-functional process resting on traceability data quality.
- Allowing lot status changes to be bypassed by manual overrides in shipping or production, breaking the block on affected inventory.
- Insufficient granularity in genealogy capture (e.g., recording consumption at the work-order level instead of the individual lot-consumption-event level), which widens recall scope unnecessarily.
- Failing to reconcile shipped-vs-returned-vs-disposed quantities, leaving the recall event unable to be formally closed.

**Related Topics**

- Lot/Serial Traceability and Genealogy Modeling
- Nonconformance Management (NCM) and Corrective/Preventive Action (CAPA)
- Quality Hold and Inventory Status Control
- Supplier Corrective Action Requests (SCAR)
- Regulatory Compliance Reporting (FDA 21 CFR Part 11, FSMA, IATF 16949)
- Shelf-Life and Expiration Date Management
- Warehouse Management System (WMS) Quarantine Zones
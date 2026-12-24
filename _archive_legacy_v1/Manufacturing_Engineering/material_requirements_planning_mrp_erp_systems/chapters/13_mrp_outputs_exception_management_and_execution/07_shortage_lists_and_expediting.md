## Shortage Lists and Expediting

### Overview

A **Shortage List** is a focused report identifying items whose current or projected supply position cannot meet an immediate or near-term requirement — the highest-urgency subset of exception output, specifically curated for rapid operational response rather than general planning review. **Expediting** is the corrective action process triggered by shortage identification: actively accelerating a specific order's delivery or completion beyond its normal schedule to close the gap before it causes a missed customer commitment, a stalled production line, or a blown schedule.

### Key Points

- **Shortage List scope and purpose**: Unlike the broader exception report (which includes reschedules, cancellations, and below-safety-stock warnings across the full planning horizon), a shortage list is deliberately narrow — typically restricted to items with a **negative or critically low projected available balance in the near-term/immediate buckets** (often the current period or "past due" bucket specifically), where the consequence of inaction is imminent (today or within days), not weeks or months out.
- **Common shortage list triggers**:
  - Projected available balance goes negative in the current or next bucket
  - A firm production order is scheduled to start but a required component is not physically on hand
  - A confirmed customer shipment date falls within the lead time needed to replenish a missing item
  - A past-due open order (see earlier chapter item) has not arrived and no buffer remains before the dependent need
- **Shortage lists are frequently generated at the shop-floor/line level**, not just item level — e.g., a "shop floor shortage report" identifies specifically which production orders scheduled to start today or tomorrow have one or more missing components, directly informing which jobs can proceed and which must be held.
- **Expediting mechanisms** (the corrective actions typically available):
  - *Supplier expedite request*: Contacting the vendor to request earlier delivery than the original PO due date, sometimes with an associated premium freight or rush-production cost.
  - *Internal production expedite*: Moving a specific work order ahead of others in a work center's queue (jumping the dispatch list), potentially displacing other scheduled jobs.
  - *Alternate sourcing*: Substituting an approved alternate supplier, alternate material, or engineering-approved substitute item to close the gap faster than the primary source can.
  - *Partial shipment/split lot*: Requesting or releasing a smaller immediate quantity to cover the most urgent portion of the need, with the remainder following on the original or a later schedule.
  - *Demand deferral*: Negotiating with the internal or external customer to delay the need date itself, when supply-side acceleration isn't feasible.
- **Cost-of-expediting trade-off**: Expediting virtually always carries a cost premium (rush freight, overtime labor, premium supplier pricing, schedule disruption to other orders) — the expediting decision is therefore not merely "can we get it faster" but "is the cost of acceleration justified by the cost of the alternative" (stockout, line-down cost, missed customer commitment, contractual penalty).
- **Shortage list churn as a diagnostic signal**: A persistently long or recurring shortage list — rather than an occasional, isolated one — is typically a symptom of upstream planning parameter problems (safety stock too low, lead times understated in master data, lot sizes too small relative to demand variability) rather than a series of independent bad-luck events; chronic shortages should trigger a parameter/root-cause review (see Planning Parameter Tuning), not just repeated individual expediting cycles.
- **Prioritization within the shortage list**: When multiple items are short simultaneously (common during supply disruptions), prioritization typically weighs customer/order criticality, dollar value of downstream impact, and how many downstream orders/customers are affected by a single shared shortage (a component shortage feeding many end-item orders often outranks a shortage affecting only one).

### Shortage List vs. General Exception Report

| Attribute | Shortage List | General Exception Report |
| --- | --- | --- |
| Time horizon | Immediate / near-term (current-few buckets) | Full planning horizon |
| Urgency | Requires action today/imminently | Ranges from routine to urgent |
| Typical audience | Shop floor supervisors, expediters, buyers | Planners, broader planning team |
| Action type | Expedite, substitute, split, defer | Reschedule, cancel, release, review |
| Frequency of review | Often daily or even shift-by-shift | Typically daily to weekly planner cadence |

### Example

A shortage list generated this morning shows:

| Item | Needed For | Shortfall | Days Until Impact |
| --- | --- | --- | --- |
| Bearing Assembly X | Production Order #5501 (start today) | 40 units short | 0 (immediate) |
| Circuit Board Y | Production Order #5510 (start tomorrow) | 15 units short | 1 |
| Gasket Z | Sales Order #9021 (ship in 3 days) | 200 units short | 3 |

**Expediting response**:

- *Bearing Assembly X*: Zero buffer remains. The buyer calls the primary supplier requesting emergency air freight on the outstanding PO (premium cost accepted given the alternative is a stalled production line today) and simultaneously checks an approved alternate supplier for partial coverage.
- *Circuit Board Y*: One day of buffer exists. The planner requests standard-but-accelerated delivery (next available truck) rather than paying for air freight, since the lower-cost expedite option is sufficient given the slightly longer runway.
- *Gasket Z*: Three days remain — evaluated but not yet expedited; instead flagged for monitoring, since normal supplier lead time may still close the gap without incurring rush costs, with a defined trigger point (e.g., "escalate to expedite if not received by end of Day 2") to avoid both premature cost and missed deadline.

This differentiated response — matching the urgency and cost of the expedite action to the actual remaining buffer — illustrates that expediting is not a single uniform action but a judgment call calibrated to each shortage's specific runway.

### Diagram: Shortage Identification and Expediting Response (svg_diagram)

```mermaid
flowchart TD
    A[MRP Run / Real-Time Inventory Check] --> B{Projected Available Balance in Near-Term Bucket}
    B -->|Negative or Critical| C[Add to Shortage List]
    B -->|Adequate| D[No Shortage Action]
    C --> E[Prioritize by Downstream Impact and Buffer Remaining]
    E --> F{Buffer Time Remaining}
    F -->|Zero / Immediate| G[Emergency Expedite: Air Freight, Alternate Source, Split Lot]
    F -->|Short but Nonzero| H[Standard Expedite: Accelerated Routine Delivery]
    F -->|Moderate| I[Monitor with Defined Escalation Trigger Point]
    G --> J[Resolve or Escalate Further]
    H --> J
    I --> K{Trigger Point Reached Without Resolution?}
    K -->|Yes| H
    K -->|No| L[Resolved Without Expedite Cost]
    J --> M[Update Shortage List / Close Item]
    M --> N{Shortage List Chronically Recurring for This Item?}
    N -->|Yes| O[Trigger Root-Cause / Parameter Review]
    N -->|No| P[Treat as Isolated Event]
```

### Common Pitfalls

- **Treating all shortages as equally urgent**: Without differentiating by remaining buffer and downstream impact, organizations either over-spend on unnecessary emergency expediting or under-respond to genuinely critical shortages — both outcomes stem from failing to triage.
- **Expediting without evaluating cost-benefit**: Reflexively authorizing premium freight or rush costs without weighing them against the actual cost of the alternative (a short delay, a partial shipment, a negotiated deferral) can make expediting more expensive than the problem it's solving.
- **Ignoring recurring shortage patterns**: Repeatedly expediting the same item or item family without investigating root cause treats a systemic problem (mistuned safety stock, understated lead time, unreliable supplier) as a series of unrelated incidents, guaranteeing the pattern continues.
- **Poor cross-functional visibility during expediting**: If the buyer expediting a purchased component doesn't communicate the revised timeline to the production scheduler (and vice versa), a resolved supply shortage can still result in a missed production schedule simply due to a coordination gap rather than an actual continued material problem.
- **No defined escalation trigger points**: Monitoring a moderate-buffer shortage without a specific, pre-agreed point at which it converts to an active expedite risks discovering too late that the buffer has been consumed, converting a manageable situation into an emergency one. [Inference — the appropriate trigger point is context- and lead-time-dependent, not a fixed universal rule]
- **Alternate sourcing without engineering/quality validation**: Substituting a component or material to resolve a shortage without confirming it's an approved, validated substitute can resolve a supply problem while creating a quality or compliance one.

### Related Topics

- Secondary Reports: Exception, Performance, and Planning Reports
- Action Messages: Release, Reschedule In, Reschedule Out, and Cancel
- Handling Negative Inventory and Past Due Orders
- Safety Stock Methodologies and Buffer Sizing
- Supplier Performance Management and Lead Time Reliability
- Approved Alternate Sourcing and Substitute Material Policies
- Planner Workbench and Exception-Based Management
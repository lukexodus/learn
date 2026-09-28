## Primary Reports: Planned Orders and Order Releases

### Overview

The **Planned Order Report** and **Order Release Report** (sometimes combined into a single "Action Report" or "MRP Recommendations" output) constitute the primary actionable output of an MRP run — the direct answer to MRP's core questions of *what to make or buy, how much, and by when*. While exception messages (covered separately) flag problems requiring planner judgment, planned orders and order releases represent the system's calculated recommendations for new supply, generated automatically from the netting logic without requiring existing open orders to already cover the need.

### Key Points

- **Planned Order**: A system-generated, tentative recommendation for future supply (a "what-if" order) created when MRP netting reveals a projected shortage that no existing scheduled receipt covers. Planned orders are **not yet committed** — they carry no firm status in procurement or production execution systems until explicitly released by a planner (or, in some configurations, auto-released under defined rules).
- **Order Release**: The action (manual or automated) that converts a planned order into a firm, executable order — a purchase requisition/purchase order (for buy items) or a production/work order (for make items). Once released, the order leaves the "planned" pool and becomes a **scheduled receipt**, which is now treated by MRP as a firm supply commitment in subsequent netting runs rather than a recommendation subject to full automatic replanning.
- **Two dates per planned order**:
  - *Order Due Date*: When the material/assembly must be available to meet the net requirement.
  - *Order Start/Release Date*: Calculated by offsetting the due date backward by the item's lead time (and, for make items, by the routing/operation lead times) — this is the date on which the order should be released for execution to meet the due date.
- **Planned order quantity is governed by lot-sizing rules** — the raw net requirement quantity is adjusted according to the item's configured lot-sizing policy (lot-for-lot, fixed order quantity, period order quantity, min/max, economic order quantity) before being presented in the report; the report typically shows both the raw net requirement and the lot-sized planned order quantity so the planner can see the adjustment.
- **Firm Planned Order (FPO)**: A special status where a planner manually locks a planned order's quantity and/or date, preventing MRP's automatic regeneration logic from silently changing it on subsequent runs, while still leaving it in "planned" (unreleased) status. This is the standard mechanism for planner override without fully releasing an order prematurely.
- **Release horizon / release time fence**: Many systems only surface planned orders for "release-ready" action within a configured near-term window (e.g., orders due to start within the next N days), with all planned orders beyond that window shown for visibility/forward-planning but not flagged as immediately actionable.
- **Auto-release vs. manual release**: Some MRP configurations allow planned orders that fall within the frozen zone and meet defined criteria (e.g., below a dollar threshold, from an approved/preferred vendor, standard lead time) to auto-release without planner intervention; higher-value, non-standard, or long-lead-time items typically require manual planner review before release.
- **Order type differentiation on release**: Releasing a planned order routes it differently depending on the item's sourcing type:
  - *Buy items* → Purchase Requisition (often requiring buyer/procurement approval before becoming a PO)
  - *Make items* → Production/Work Order (routed to the shop floor, often triggering material reservation against the order's BOM components)
  - *Transfer items* (in multi-plant/multi-warehouse setups) → Transfer/Stock Transport Order between locations

### Standard Report Fields

A typical Planned Order Report presents, per line:

| Field | Description |
| --- | --- |
| Item/Part Number | Identifies the material requiring planned supply |
| Planned Order Quantity | Lot-sized recommended order quantity |
| Order Due Date | Date material must be available |
| Order Start/Release Date | Date order should be released (due date minus lead time) |
| Source (Make/Buy/Transfer) | Determines release routing |
| Lead Time Used | Lead time value applied in the offset calculation |
| Firm Status Flag | Indicates whether the order is a Firm Planned Order (locked) or fully system-recalculated |
| Suggested Vendor / Work Center | Default sourcing suggestion, where configured |
| Pegging Reference | Link back to the originating demand (sales order, higher-level planned order, forecast) — see pegging reports |

### Example

MRP nets the following for Component X (Buy item, lead time = 7 days, lot-sizing = Fixed Order Quantity of 500 units):

- Net requirement identified: 320 units needed by Day 21
- Lot-sizing applied: 500 units (rounds up to the fixed lot size)
- Order start date calculated: Day 21 − 7 = **Day 14**

**Resulting Planned Order Report line:**

| Item | Qty | Due Date | Start Date | Source | Firm? |
| --- | --- | --- | --- | --- | --- |
| Component X | 500 | Day 21 | Day 14 | Buy | No |

If the planner reviews and agrees, releasing this planned order on or before Day 14 converts it into a **Purchase Requisition for 500 units of Component X, due Day 21**, which then appears as a scheduled receipt in all future MRP netting runs rather than a recalculable planned order.

If instead the planner wants to lock this specific order (e.g., because they've already informally confirmed availability with the vendor) without releasing it yet, they can mark it as a **Firm Planned Order**, which prevents the next MRP regeneration from silently changing the 500-unit quantity or Day 21 due date even if underlying demand shifts slightly.

### Diagram: Planned Order Lifecycle to Release (svg_diagram)

```mermaid
flowchart TD
    A[MRP Netting Identifies Shortage] --> B[Apply Lot-Sizing Rule]
    B --> C[Calculate Due Date from Net Requirement]
    C --> D[Offset Backward by Lead Time to Get Start Date]
    D --> E[Generate Planned Order]
    E --> F{Planner Review}
    F -->|Lock Without Releasing| G[Firm Planned Order - FPO]
    F -->|Release| H{Source Type}
    F -->|No Action| E
    G --> I[Excluded from Auto-Recalculation, Still Unreleased]
    H -->|Buy| J[Purchase Requisition / PO]
    H -->|Make| K[Production / Work Order]
    H -->|Transfer| L[Stock Transport Order]
    J --> M[Becomes Scheduled Receipt]
    K --> M
    L --> M
    M --> N[Firm Supply in Next MRP Run]
```

### Common Pitfalls

- **Confusing a planned order with a committed order**: Planned orders carry no procurement or production commitment and can be freely altered or deleted by the next MRP run unless firmed — treating them as guaranteed supply before release risks false confidence in the plan.
- **Over-firming planned orders**: Excessive use of Firm Planned Order status across many items removes MRP's ability to automatically adjust the plan as real conditions change, effectively manually re-creating the nervousness problem the planner may have been trying to avoid, while also increasing planner workload to manually maintain those locked orders.
- **Releasing orders without checking pegging**: Releasing a planned order without reviewing what demand it's pegged to can result in producing/procuring material for a requirement that has since been cancelled or reduced, since the planned order calculation reflects the netting state *as of the last MRP run*, not necessarily the current moment.
- **Ignoring lot-sizing distortion in the release quantity**: Since lot-sizing intentionally rounds the raw net requirement up (or batches it), the released quantity commonly exceeds the actual immediate need; if capacity or cash constraints are tight, planners should sense-check reported quantities rather than blindly release the lot-sized amount. [Inference — the degree of distortion depends heavily on how lot-sizing parameters are configured for that item]
- **Not respecting the release/start date**: Releasing an order significantly earlier or later than its calculated start date defeats the lead-time offset logic, either tying up capital/capacity prematurely or risking late delivery against the due date.

### Related Topics

- Lot-Sizing Techniques (Lot-for-Lot, Fixed Order Quantity, Period Order Quantity, EOQ)
- Firm Planned Orders and Planner Override Mechanisms
- Pegging Reports and Multi-Level Demand Traceability
- Exception Messages (Reschedule-In, Reschedule-Out, Cancel)
- Purchase Requisition-to-PO Conversion Workflow
- Production Order Release and Shop Floor Dispatching
- Capacity Requirements Planning (CRP) Validation Prior to Release
## Action Messages: Release, Reschedule In, Reschedule Out, and Cancel

### Overview

Action messages are the specific, order-level recommendations MRP generates when its netting logic detects a mismatch between an existing order (planned or firm/open) and the current calculated need. Unlike broad exception categories, action messages are **prescriptive** — each one names the exact order affected and the exact corrective action MRP recommends, functioning as the operational bridge between MRP's mathematical netting output and the planner's real-world decision to execute, delay, accelerate, or cancel. The four core action message types — **Release**, **Reschedule In**, **Reschedule Out**, and **Cancel** — cover the complete set of possible order-level corrective actions.

### Key Points

- Action messages arise specifically because MRP is a **regenerative or net-change recalculation**: every time it runs, it recompares the current net requirement picture against every existing planned and open order, and any order whose date or existence no longer matches the newly calculated need generates a corresponding message.
- **The four messages map to a simple decision logic**:
  1. Order doesn't exist yet, but is needed → generate a **new planned order** (covered under Primary Reports).
  2. Order exists (planned or firm) and is still needed, but too late → **Reschedule In** (or Expedite, for firm/released orders).
  3. Order exists and is still needed, but too early → **Reschedule Out** (or De-expedite).
  4. Order exists but is no longer needed at all → **Cancel**.
  5. Order doesn't exist and doesn't need to → no message (correctly quiet).
- **Release** is the action that converts a planned order into a firm order (Purchase Requisition/PO or Production/Work Order) — see the Primary Reports item for full lifecycle detail. In the context of action messaging, "Release" appears as the recommended next step once a planned order's start date arrives or falls within the release/action window.
- **Reschedule In**: Recommends moving an existing order's due date **earlier**. Triggered when net requirements show the material is needed sooner than the order's current promised/scheduled date — commonly caused by a new or accelerated demand, a change in a higher-level assembly's schedule, or discovery of a shortage that the existing order was assumed to cover on time but now doesn't.
- **Reschedule Out**: Recommends moving an existing order's due date **later**. Triggered when the original demand justifying the order's date has been delayed, reduced, or restructured, and holding the order at its current early date would result in excess inventory sitting idle before it's actually needed — a mechanism for avoiding unnecessary carrying cost and workspace congestion.
- **Cancel**: Recommends eliminating the order entirely. Triggered when pegging analysis shows the order's originating demand no longer exists (order cancelled, forecast revised to zero, BOM change removed the component) and no other demand has stepped in to justify keeping it.
- **Firm vs. planned order distinction in message behavior**: Reschedule/Cancel messages against **planned orders** are typically auto-applied by the system on the next regeneration (since planned orders are freely recalculable), while the same messages against **firm/released orders** are surfaced as recommendations requiring explicit planner action, since firm orders represent real-world commitments (POs sent to suppliers, work orders released to the floor) that can't be silently altered by the system.
- **Threshold/tolerance suppression**: Most systems allow configuration of a minimum reschedule magnitude (e.g., suppress reschedule messages under 2 days) to avoid generating excessive noise from trivial date shifts that don't warrant real-world action.
- **Message priority/urgency indicators**: Systems commonly tag action messages with urgency levels (e.g., "critical," "past due," "within lead time") based on how close the affected order's current date is to today, helping planners triage a potentially large message queue.

### Standard Action Message Table

| Message | Applies To | Direction | Common Root Cause |
| --- | --- | --- | --- |
| Release | Planned order reaching start date | New → Firm | Order start date has arrived; ready to execute |
| Reschedule In | Existing planned/firm order | Move due date earlier | New/accelerated demand, discovered shortage |
| Reschedule Out | Existing planned/firm order | Move due date later | Demand delayed, reduced, or restructured |
| Cancel | Existing planned/firm order | Eliminate order | Originating demand no longer exists |
| Expedite | Firm/released order (synonym context) | Accelerate beyond normal reschedule | Order at risk of missing a now-urgent need |
| De-expedite | Firm/released order (synonym context) | Relax previously accelerated urgency | Urgency condition has resolved |

### Example

An open Production Order for Sub-Assembly Y (firm, released, current due date = Day 30, quantity 200) is evaluated in the latest MRP run:

- **Scenario A — Reschedule In**: A new rush sales order pulls forward the need for the parent assembly to Day 24. MRP generates: *"Reschedule In: Production Order #7734, move due date from Day 30 to Day 24."* The planner must assess shop floor capacity feasibility for the accelerated date before accepting.
- **Scenario B — Reschedule Out**: The customer order driving this requirement is delayed by two weeks. MRP generates: *"Reschedule Out: Production Order #7734, move due date from Day 30 to Day 44."* Accepting this avoids 200 units of Sub-Assembly Y sitting as unnecessary WIP/finished inventory for two extra weeks.
- **Scenario C — Cancel**: The customer order is cancelled entirely with no replacement demand. MRP generates: *"Cancel: Production Order #7734."* The planner must decide whether to actually cancel the released order (potentially incurring cancellation costs on already-consumed materials or labor) or seek alternative demand to absorb the output.

In all three firm-order scenarios, MRP does **not** automatically execute the change — it surfaces the recommendation for planner review, in contrast to how the same logic would apply to a still-planned (unreleased) order, which would simply be silently recalculated.

### Diagram: Action Message Decision Logic (svg_diagram)

```mermaid
flowchart TD
    A[MRP Netting Run] --> B{Order Exists for This Requirement?}
    B -->|No, Needed| C[Generate New Planned Order]
    B -->|No, Not Needed| D[No Action - Correctly Quiet]
    B -->|Yes| E{Still Needed per Current Net Requirement?}
    E -->|No| F[Cancel Message]
    E -->|Yes| G{Current Due Date vs Required Date}
    G -->|Too Late| H[Reschedule In / Expedite]
    G -->|Too Early| I[Reschedule Out / De-expedite]
    G -->|On Target| J[No Action - Order Aligned]
    C --> K{Order Status}
    F --> K
    H --> K
    I --> K
    K -->|Planned - Unreleased| L[Auto-Apply on Next Regeneration]
    K -->|Firm/Released| M[Surface as Recommendation for Planner Decision]
```

### Common Pitfalls

- **Auto-accepting reschedule-out messages without checking downstream effects**: Pushing a firm order's date later can free up near-term capacity, but if the order was also implicitly reserving a production slot or supplier allocation, delaying it might create a conflict when the planner later tries to bring it back in.
- **Ignoring cancel messages on firm orders due to sunk-cost thinking**: If real costs have already been incurred (deposits paid, materials consumed) on an order MRP recommends cancelling, planners sometimes let the order proceed anyway; this is a legitimate business decision but should be a deliberate one, not a default outcome of ignoring the message queue.
- **Message queue fatigue from insufficient threshold tuning**: Without minimum reschedule-magnitude thresholds, planners can receive hundreds of trivial 1-2 day reschedule messages, leading to the same "crying wolf" effect described under exception reports — genuinely important reschedules get lost in volume.
- **Treating Reschedule In as always achievable**: A reschedule-in recommendation is a demand-side calculation only — it does not verify that the supplier can actually expedite delivery or that shop floor capacity is available on the earlier date; capacity/vendor feasibility must be separately validated (via CRP or direct supplier contact) before committing to the accelerated date. [Inference — some advanced APS/finite-capacity systems do incorporate feasibility checks directly into the reschedule recommendation, but this is not universal in standard MRP logic]
- **Not distinguishing action messages by order status when prioritizing**: Treating a message against a still-planned order with the same urgency as one against an already-released firm order misallocates planner attention, since the former will self-correct automatically while the latter requires deliberate real-world action (contacting a supplier, adjusting a shop schedule).

### Related Topics

- Primary Reports: Planned Orders and Order Releases
- Firm Planned Orders and Planner Override Mechanisms
- Pegging Reports and Multi-Level Demand Traceability
- Exception Report Threshold Configuration
- Capacity Requirements Planning (CRP) Feasibility Validation
- System Nervousness and Its Relationship to Reschedule Frequency
- Supplier Communication and Purchase Order Change Management
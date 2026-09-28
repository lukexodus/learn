## Handling Negative Inventory and Past Due Orders

### Overview

MRP systems assume a baseline of physical reality — on-hand quantities should never fall below zero, and open orders should complete on or before their due date. In practice, transactional lag, cycle-count discrepancies, expedited consumption, or supply disruptions produce two exception conditions that MRP logic must explicitly handle: **negative inventory** (on-hand balance below zero) and **past due orders** (open supply orders whose due date has already elapsed relative to the current planning date). Both conditions distort the netting logic if left unaddressed, since MRP's core calculation — projected available balance = prior balance + scheduled receipts − gross requirements — assumes clean, current inputs.

### Key Points

- **Negative inventory** typically arises from: backflushing/consumption transactions posted before the corresponding receipt transaction, cycle-count adjustments lagging physical movement, unauthorized/uncontrolled withdrawal (shrinkage), or transaction sequencing errors in real-time or near-real-time inventory postings.
- **Past due orders** (also called past-due open orders or overdue supply) are open purchase orders, planned orders, or production orders whose due date is earlier than the current system date (the "planning time now" or "today" marker) but which have not yet been received/completed/closed.
- Both conditions are treated by MRP as **exceptions requiring planner attention**, not silently absorbed — most systems generate explicit exception messages (e.g., "reschedule in," "negative inventory," "overdue order") rather than allowing the netting logic to proceed unquestioned.
- **The Bucket 1/"Past Due" bucket convention**: many time-phased MRP grids place all past-due scheduled receipts and past-due requirements into a single leading bucket (commonly labeled "Past Due" or "PD") rather than spreading them across the calendar, so the planner sees the accumulated overdue exposure at a glance.
- **Netting treatment differs by system philosophy**:
  - Some systems treat past-due open orders as due "today" for netting purposes (pulling them forward into the current bucket) so projected available balance remains a mathematically continuous calculation.
  - Others flag past-due orders separately and exclude them from the automatic netting rollforward until a planner action (reschedule, cancel, expedite) is taken, to avoid silently masking a supply problem.
- **Negative inventory handling approaches**:
  - *Prevention*: Configuration constraints (e.g., hard stops on issue transactions when on-hand would go negative) — common in tightly controlled warehouse management integrations.
  - *Tolerance with exception reporting*: Allow the transaction to post (reflecting real-world timing lags between physical movement and system movement) but flag the resulting negative balance for reconciliation.
  - *Netting treatment*: When a negative on-hand balance is fed into MRP, the netting logic typically treats it as an *increased gross requirement* in the current bucket — i.e., MRP must plan supply not only for future demand but also to cover the existing shortfall.

### Negative Inventory: Root Causes and Netting Impact

**Common Root Causes**

1. Backflush consumption posted at production completion before the component receipt is posted (common in JIT/lean environments with delayed goods-receipt processing).
2. Cycle count variance not yet reconciled — physical count is lower than system record, but the adjustment transaction hasn't posted.
3. Lot/serial mismatches where a specific lot is oversold relative to what's actually been received into that lot.
4. Transfer order timing gaps between issuing and receiving locations in multi-warehouse/multi-plant structures.
5. Data entry errors (wrong quantity, wrong item, wrong unit of measure) in inventory transactions.

**Impact on MRP Netting**

When the beginning on-hand balance for an item is negative, the projected available balance formula:

$$PAB_t = PAB_{t-1} + SR_t - GR_t$$

carries the negative starting value forward through every subsequent bucket until sufficient scheduled receipts arrive to bring the cumulative balance to zero or above. This means a single negative-inventory event can trigger a cascade of "reschedule in" or "expedite" exception messages across multiple future buckets, even if the underlying demand pattern hasn't changed — the exceptions are artifacts of the data integrity issue, not real material shortages, which is why negative inventory reconciliation is typically prioritized as a data-quality/housekeeping task ahead of running or trusting a full MRP regeneration.

### Past Due Orders: Handling Logic

**Detection**

An order (purchase order line, planned order, or production order) is flagged past due when:

$$\text{Order Due Date} < \text{Current Planning Date (``Today'')}$$

**Typical System Responses**

1. **Reschedule-in message**: If the order is still needed (net requirement exists), the system generates a message instructing the planner to expedite/reschedule the receipt to the earliest feasible date (often "today" or "current period").
2. **Reschedule-out or cancel message**: If netting shows the order is no longer needed on its original schedule (e.g., demand was cancelled or reduced), the system suggests pushing the receipt out or cancelling it.
3. **Aggregation into Past Due bucket**: For reporting/dashboard purposes, all past-due receipts and past-due requirements are commonly summed into a single "Past Due" column at the start of the time-phased grid, distinct from the first live bucket, so the planner can immediately gauge overdue exposure separately from forward-looking plan integrity.
4. **Exception threshold escalation**: Many systems allow configuration of tolerance windows — e.g., orders less than N days past due generate a routine reschedule message, while orders beyond a longer threshold escalate to a supervisor exception report or trigger automatic buyer/planner notification.

### Example

A component has the following state at MRP run time (today = Day 0):

| Bucket | Past Due | Day 1–5 | Day 6–10 |
| --- | --- | --- | --- |
| Gross Requirements | 50 | 30 | 40 |
| Scheduled Receipts | 20 | 0 | 60 |
| On-Hand Start | −15 |  |  |

- Beginning on-hand is **−15** (negative inventory from an unreconciled cycle count).
- The Past Due bucket already shows a gross requirement of 50 against a scheduled receipt of only 20 — this receipt is itself past due (the PO due date has already passed).
- Net effect: Projected available balance after the Past Due bucket = −15 + 20 − 50 = **−45**.
- MRP will generate: (a) a **negative inventory exception** flagging the −15 starting balance for reconciliation, (b) a **reschedule-in message** on the past-due PO urging immediate receipt, and (c) a **planned order** (or expedite recommendation) sized to cover the −45 shortfall before it propagates into Day 1–5.

### Diagram: Past Due and Negative Inventory Exception Flow (svg_diagram)

```mermaid
flowchart TD
    A[MRP Run Triggered] --> B{On-Hand Balance Check}
    B -->|Negative| C[Flag Negative Inventory Exception]
    B -->|Non-negative| D[Proceed to Netting]
    C --> D
    D --> E{Open Order Due Date vs Today}
    E -->|Due Date < Today| F[Flag as Past Due]
    E -->|Due Date >= Today| G[Normal Scheduled Receipt]
    F --> H{Still Needed per Net Requirement?}
    H -->|Yes| I[Generate Reschedule-In / Expedite Message]
    H -->|No| J[Generate Reschedule-Out / Cancel Message]
    I --> K[Roll into Past Due Bucket on MRP Grid]
    J --> K
    G --> L[Roll into Assigned Future Bucket]
    K --> M[Planner Review and Action]
    L --> M
```

### Common Pitfalls

- **Running MRP regeneration without reconciling negative inventory first**: Propagates data-quality noise as if it were genuine demand-supply imbalance, eroding planner trust in exception messages ("crying wolf" effect).
- **Ignoring accumulated past-due backlog**: Left unaddressed, past-due open orders inflate the apparent supply position (system assumes the receipt will still occur) while the physical reality may already reflect a shortage — this is a common cause of "phantom" available-to-promise (ATP) quantities.
- **Auto-pulling past-due orders to "today" without validation**: Some configurations automatically treat overdue orders as due immediately for netting purposes; if the underlying cause (e.g., vendor delay) hasn't actually resolved, this creates a falsely optimistic supply plan. [Inference — whether this auto-pull behavior is default or configurable varies by ERP platform and version]
- **No aging/escalation policy**: Without configured thresholds for how many days past due triggers escalation, older overdue orders can sit unnoticed alongside newly-overdue ones, diluting planner attention on the most critical delays.
- **Confusing negative inventory with negative *available* (allocated) inventory**: Negative on-hand (physical stock below zero) is a data integrity issue; negative *available* inventory (on-hand minus allocations going negative) can be a legitimate planning signal of over-commitment and should not be treated identically.

### Related Topics

- Time-Phased MRP Grid and Bucket 1 ("Past Due") Conventions
- MRP Exception Message Types (Reschedule-In, Reschedule-Out, Cancel, Expedite)
- Cycle Counting and Inventory Accuracy Programs
- Available-to-Promise (ATP) and Committed vs. Uncommitted Inventory
- Safety Stock as a Buffer Against Transactional Timing Lag
- Planning Time Fence and Its Interaction with Overdue Supply
- Root Cause Analysis for Inventory Record Accuracy (IRA)
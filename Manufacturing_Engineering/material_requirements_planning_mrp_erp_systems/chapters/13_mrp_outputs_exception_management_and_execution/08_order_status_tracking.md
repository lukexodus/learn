## Order Status Tracking

### Overview

Order Status Tracking is the ongoing monitoring discipline that maintains visibility into where every planned, released, and in-process order actually stands relative to its expected lifecycle stage — from initial planned-order generation through release, execution, and final receipt/completion. Where earlier items focused on the discrete transactions (conversion, release, firming) that move an order between states, this item addresses the **continuous monitoring layer** that tells planners and other stakeholders the current state of any given order at any point in time, and flags when an order's actual progress diverges from its expected progress.

### Key Points

- **Order status is a lifecycle state, not a single flag**: A typical order progresses through a defined sequence of statuses, and status tracking means knowing precisely where in that sequence each order currently sits, not merely whether it is "open" or "closed."
- **Typical status stages for a purchase order**: Planned → Requisitioned (PR created) → Approved → PO Issued/Sent to Supplier → Acknowledged by Supplier → In Transit/Shipped → Received (partial or full) → Closed.
- **Typical status stages for a production order**: Planned → Firmed → Released → Materials Reserved/Staged → In Process (with sub-status per operation, if routing-based tracking is used) → Completed → Closed (post-costing/reporting).
- **Status vs. schedule adherence are distinct concepts**: An order can have a perfectly valid current status (e.g., "In Transit") while still being behind its expected schedule (e.g., in transit for longer than the expected transit time) — status tracking must capture both *what stage* an order is in and *whether it's on time for that stage*, not just the stage label alone.
- **Milestone/checkpoint tracking**: Many systems support intermediate milestone dates within a status stage (e.g., expected ship date, expected customs clearance date, expected arrival date within "In Transit") so that lateness can be detected at a specific checkpoint rather than only discovered when the overall due date is already missed.
- **Supplier/vendor acknowledgment tracking**: For purchase orders, tracking whether a supplier has formally acknowledged the PO (confirming quantity, price, and date) is itself a status checkpoint — an unacknowledged PO close to its expected ship date is a leading indicator of risk, independent of whether the due date has technically been missed yet.
- **Automatic status updates via integration**: Modern systems increasingly pull real-time status updates from external sources — supplier portals/EDI (advance ship notices, ASNs), carrier tracking (in-transit visibility), and shop floor data collection (barcode/RFID scans at each operation) — reducing reliance on manual status entry and improving the timeliness/accuracy of the tracked status.
- **Status-driven exception triggering**: Order status tracking feeds directly into exception and shortage-list generation — an order that fails to progress to its next expected status by its expected checkpoint date (e.g., no supplier acknowledgment within 2 days of PO issue, no ASN received by the expected ship date) can itself trigger a proactive exception, catching problems earlier than waiting for the ultimate due-date miss.
- **Order history and audit trail**: Status tracking typically maintains a timestamped history of every status transition (who changed it, when, and often why), supporting both operational troubleshooting (where did this order stall) and broader performance analysis (how long does each stage typically take, where are the bottlenecks).

### Standard Status Tracking Fields

| Field | Description |
| --- | --- |
| Current Status | The order's present lifecycle stage |
| Status Effective Date | When the order entered its current status |
| Expected Next Status Date | Checkpoint date by which the order should progress to its next stage |
| Days in Current Status | Elapsed time in the current stage, comparable against a typical/expected duration |
| Overall Due Date | The ultimate need date the order is meant to satisfy |
| Variance to Plan | Difference between expected and actual progress at the current checkpoint |
| Responsible Party | Buyer, planner, or shop floor resource accountable for the order at this stage |

### Example

A Purchase Order for a critical component (due date Day 30, standard 10-day supplier lead time from issue) is tracked through its lifecycle:

| Day | Expected Status | Actual Status | Variance |
| --- | --- | --- | --- |
| Day 20 | PO Issued | PO Issued | On track |
| Day 21 | Supplier Acknowledged | Supplier Acknowledged | On track |
| Day 27 | Shipped (ASN received) | **Not yet shipped** | **3 days behind checkpoint** |
| Day 30 | Received | — | At risk |

The status tracking system flags the Day 27 checkpoint miss immediately (no ASN received when one was expected), generating a proactive alert **three days before** the actual due date would be missed — giving the buyer time to contact the supplier, investigate the delay cause, and potentially arrange expedited shipping or find alternate coverage, rather than only discovering the problem when the Day 30 due date arrives and the material simply isn't there.

### Diagram: Order Status Lifecycle and Checkpoint Monitoring (svg_diagram)

```mermaid
flowchart TD
    A[Planned Order] --> B[Firmed / Requisitioned]
    B --> C[Approved]
    C --> D[Released / PO Issued]
    D --> E{Supplier Acknowledgment Checkpoint}
    E -->|On Time| F[Acknowledged]
    E -->|Missed Checkpoint| G[Proactive Exception: No Acknowledgment]
    F --> H{Ship/Start Checkpoint}
    H -->|On Time| I[In Transit / In Process]
    H -->|Missed Checkpoint| J[Proactive Exception: Not Yet Shipped/Started]
    I --> K{Receipt/Completion Checkpoint}
    K -->|On Time| L[Received / Completed]
    K -->|Missed Checkpoint| M[Proactive Exception: Overdue Receipt]
    G --> N[Buyer/Planner Investigation]
    J --> N
    M --> N
    L --> O[Order Closed]
    N --> H
```

### Common Pitfalls

- **Relying solely on the final due date as the only tracked checkpoint**: Without intermediate milestone tracking, problems are only discovered when it's already too late to respond proactively — the primary value of status tracking (early warning) is lost if only the terminal due date is monitored.
- **Manual status entry lag**: When status updates depend on manual data entry (e.g., a planner manually marking "shipped" after a phone call) rather than automated integration, the tracked status can lag real-world reality significantly, undermining the accuracy of any downstream exception logic built on it.
- **No defined "expected duration" per status stage**: Without a baseline for how long each stage should typically take, "days in current status" is just a number with no way to judge whether it represents normal progress or a stall requiring attention.
- **Status tracking siloed from MRP netting**: If order status information (e.g., a known supplier delay) isn't fed back into the planning system's scheduled receipt dates, MRP continues netting against the original optimistic date, propagating a false sense of supply security into dependent-demand calculations elsewhere in the BOM. [Inference — the degree of integration between status tracking and live MRP netting varies significantly across ERP platforms and implementation choices]
- **Treating every checkpoint miss as equally urgent**: Not all checkpoint variances carry the same risk — a one-day acknowledgment delay on an item with ample remaining buffer is different from the same delay on an item already within its lead time window; status exceptions benefit from the same urgency-based triage described for shortage lists and general exceptions.
- **Losing audit trail granularity over time**: Archiving or purging detailed status history too aggressively removes the data needed for later bottleneck/performance analysis (e.g., identifying that a specific supplier consistently delays at the acknowledgment stage specifically), reducing the diagnostic value status tracking is meant to provide.

### Related Topics

- Shortage Lists and Expediting
- Action Messages: Release, Reschedule In, Reschedule Out, and Cancel
- Converting Planned Orders to Purchase Requisitions and Production Orders
- Supplier Performance Management and Lead Time Reliability
- EDI and Advance Ship Notice (ASN) Integration
- Secondary Reports: Exception, Performance, and Planning Reports
- Shop Floor Data Collection and Real-Time Production Tracking
## Order Release Horizon and Timing

### Definition and Purpose

The Order Release Horizon defines the window within the planning horizon — measured forward from the current date — during which planned orders are eligible for **conversion into actual, released orders** (purchase orders sent to suppliers, or production/work orders released to the shop floor). Order timing refers to the specific date-offset calculation the MRP system uses to determine exactly when a planned order should be released, based on the item's due date and lead time. Together, these concepts govern the transition point where an MRP-generated planned order moves from a system-generated suggestion into a committed, actionable order.

### Order Release Timing — Core Calculation

**Basic Offset Logic**

Every planned order's release date is calculated by working backward from its required due date, subtracting the item's total lead time:

$$\text{Planned Order Release Date} = \text{Required Due Date} - \text{Lead Time}$$

Where lead time may itself be composed of several distinct components depending on the item type and the sophistication of the MRP system's lead time modeling:

- **Purchased items:** Supplier lead time (order placement to receipt), potentially including administrative processing time (time to prepare and transmit the purchase order) and receiving/inspection time (time after physical receipt before the item is available for use).
- **Manufactured items:** Total routing lead time across all operations (setup time, run time, queue time, move time between work centers), often referred to as manufacturing lead time.

**Example**

Suppose a purchased component has a required due date of Week 20, with the following lead time components:

- Supplier lead time: 4 weeks
- Order preparation/administrative time: 0.5 weeks
- Receiving and inspection time: 0.5 weeks

$$\text{Total Lead Time} = 4 + 0.5 + 0.5 = 5 \text{ weeks}$$



$$\text{Planned Order Release Date} = 20 - 5 = \text{Week 15}$$

The MRP system calculates that this planned order should be released (i.e., the purchase order should actually be transmitted to the supplier) in Week 15 in order for the physical item to be available and usable by Week 20.

### The Order Release Horizon

**Definition**

The order release horizon is a defined window — typically the near-term portion of the overall planning horizon — within which planned orders become candidates for actual release action, whether that release is fully automatic or requires planner review and approval. Planned orders that fall outside this window (further in the future) remain purely as system suggestions, since they are not yet close enough to their calculated release date to warrant conversion into a committed order.

**Relationship to Time Fences**

The order release horizon is conceptually related to, but distinct from, the planning time fences discussed in Planning Time Fences and Firm Planned Orders. While time fences govern how much *automatic recalculation flexibility* the MRP system permits within different zones of the horizon, the order release horizon specifically governs the point at which a planned order transitions into an **actionable release candidate** — the boundary between "the system is still just planning" and "this order is now ready to become real."

**Typical Structure**

| Zone (relative to current date) | Order Status | Typical Action |
| --- | --- | --- |
| Within order release horizon (near-term) | Planned order eligible for release | Planner reviews and releases, or system auto-releases if configured for automatic release |
| Beyond order release horizon (far-term) | Planned order remains a suggestion only | No release action taken; order continues to be recalculated by normal MRP logic as the horizon rolls forward |

### Example — Release Horizon in Practice

**Example**

Suppose a manufacturing facility configures an order release horizon of 2 weeks (i.e., only planned orders with a calculated release date falling within the next 2 weeks are surfaced as release candidates for planner action). The MRP system generates the following planned orders for a given item:

| Planned Order | Calculated Release Date | Weeks From Current Date | Within Release Horizon? |
| --- | --- | --- | --- |
| Order A | Week 1 (this week) | 0 | Yes — eligible for immediate release |
| Order B | Week 2 | 1 | Yes — eligible for release |
| Order C | Week 5 | 4 | No — remains a planning suggestion only |
| Order D | Week 9 | 8 | No — remains a planning suggestion only |

Orders A and B appear on the planner's release action list (or are automatically released, depending on configuration), while Orders C and D continue to exist purely as planned orders within the MRP system, subject to ongoing recalculation as new information arrives, until they eventually move within the release horizon window as time progresses.

### Manual vs. Automatic Release

**Key Points**

- **Manual Release:** A planner reviews each planned order that enters the release horizon and makes an explicit decision to convert it into an actual purchase order or work order — allowing human judgment to catch situations the system's calculation might not fully capture (a known supplier issue, a last-minute schedule change, a quality concern with a particular batch).
- **Automatic Release:** The system automatically converts planned orders into actual orders once they enter the release horizon, without requiring explicit planner action — typically reserved for lower-value, low-risk, or highly stable-demand items where the administrative overhead of manual review outweighs the benefit of human oversight for that item category.
- **Selective/Hybrid Approaches:** Many organizations configure automatic release for lower-value or highly predictable items (often aligned with ABC classification — see Lot Sizing Selection Criteria and Cost Trade Offs) while requiring manual release review for higher-value, higher-risk, or more strategically important items, balancing planner workload against the value of human oversight where it matters most.

### Order Release Horizon and Timing Flow

```mermaid
flowchart TD
    A[MRP Generates Planned Order With Due Date] --> B[Calculate Release Date = Due Date Minus Lead Time]
    B --> C{Is Release Date Within Order Release Horizon?}
    C -- No --> D[Retain as Planning Suggestion Only]
    D --> E[Continue Normal MRP Recalculation as Horizon Rolls Forward]
    E --> C
    C -- Yes --> F{Item Configured for Automatic Release?}
    F -- Yes --> G[System Automatically Converts to Purchase Order or Work Order]
    F -- No --> H[Surface Order on Planner Release Action List]
    H --> I[Planner Reviews and Approves or Modifies]
    I --> G
    G --> J[Order Becomes Scheduled Receipt in MRP Records]
```

### Advantages and Limitations

**Key Points**

Advantages:

- Provides a clear, defined boundary between "the system is still planning" and "this order is now actionable," giving planners a manageable, prioritized action list rather than requiring them to review the entire planning horizon at once.
- Automatic release for appropriate item categories reduces administrative burden and processing delay for low-risk, high-predictability items, freeing planner attention for higher-value or higher-risk decisions.
- Manual review within the release horizon allows human judgment to catch situations — supplier issues, quality concerns, last-minute schedule changes — that the underlying MRP calculation may not fully capture.
- Aligning release horizon width with the item's own lead time and the organization's planning cadence helps ensure planners have adequate lead time to act on release candidates without excessive advance notice that could lead to premature or unnecessary action.

Limitations:

- An order release horizon set too narrow may not provide planners with adequate time to review, adjust, or act on release candidates before the calculated release date passes, potentially causing missed or delayed order releases.
- An order release horizon set too wide can overwhelm planners with an excessive volume of release candidates, some of which may still be subject to meaningful change before their actual release date, reducing the practical value of surfacing them so far in advance [Inference — this follows from the general trade-off between visibility and actionable focus common to any horizon or threshold-based filtering mechanism].
- Automatic release configurations, if applied to items where they are not actually appropriate (e.g., items with meaningful supply risk or quality variability), can result in orders being committed without adequate oversight, potentially leading to unnecessary cost or risk exposure [Unverified — the specific risk profile that warrants manual versus automatic release is an organizational policy judgment rather than a system-determined threshold].
- Order release timing calculations depend entirely on the accuracy of the underlying lead time data; inaccurate or outdated lead times (whether supplier lead time, administrative processing time, or manufacturing routing time) will produce release dates that are either too early (unnecessary inventory carrying cost) or too late (risk of missing the required due date).

### Practical Implementation Notes

- **ERP Configuration:** Order release horizon width is typically configured at the item-master or planning-policy level, often set in relation to the item's own lead time, order review frequency, and the organization's planning cadence (e.g., a weekly planning cycle might use a release horizon of one to two weeks to align with the review cadence).
- **Alignment with Time Fences:** The order release horizon commonly aligns with or falls within the frozen or firm/slushy time fence zones discussed in Planning Time Fences and Firm Planned Orders, since orders eligible for actual release are, by definition, in the near-term zone where plan stability matters most.
- **Lead Time Data Accuracy:** Because release timing is entirely dependent on lead time accuracy, organizations should periodically validate and update lead time data (supplier lead times, administrative processing times, manufacturing routing times) to ensure release dates remain realistic and achievable.
- **Release Action Workflow Design:** Systems supporting manual release typically provide a dedicated action list or queue interface surfacing all planned orders currently within the release horizon, often prioritized or filtered by item value, urgency, or exception status, to help planners manage their review workload efficiently.

### Related Topics

- Planning Time Fences and Firm Planned Orders
- Planning Horizon and Time Bucket Selection
- Lead Time Components and Calculation Methods
- Regenerative vs Net Change MRP
- Lot Sizing Selection Criteria and Cost Trade Offs
- Scheduled Receipts and Open Order Management
- Purchase Order and Work Order Release Processes
- ABC Analysis for Release Policy Selection
## Order Release and Firming Decisions

### Overview

Order Release and Firming Decisions concern the specific planner judgment calls made at the boundary between a system-generated planned order and its commitment to real-world execution. While prior items covered the mechanics of *how* orders convert and *what* action messages are generated, this item focuses on the **decision framework** planners apply when deciding *whether and when* to release a planned order versus firm it in place, and the trade-offs each choice carries. This decision sits at the intersection of schedule stability, resource commitment risk, and responsiveness to change.

### Key Points

- **Three distinct planner options exist for any given planned order** as its start date approaches:
  1. **Release**: Convert the planned order to a firm PR/PO or production order now, committing real resources (supplier capacity, shop floor time, capital).
  2. **Firm (without releasing)**: Lock the planned order's quantity and/or date as a Firm Planned Order (FPO), preventing automatic MRP recalculation, while retaining flexibility to release later or adjust before execution actually begins.
  3. **Leave as fully planned**: Take no action, allowing MRP to continue freely recalculating the order's quantity and date on every regeneration as underlying demand/supply conditions evolve.
- **The core trade-off**: earlier commitment (release or firm) buys **schedule stability and execution lead time** (suppliers/shop floor get earlier visibility, enabling better resource planning on their end) at the cost of **reduced flexibility** to respond to subsequent demand changes without incurring rework, cancellation cost, or expedite fees.
- **Release timing relative to the planning time fence**: Orders inside the **frozen/firm zone** of the planning horizon are generally expected to be released or firmed, since MRP is not meant to freely alter orders in this near-term window regardless of the planner's action; orders in the **liquid/free zone** are typically left fully planned, since committing resources far in advance of actual need increases the risk that the order will require revision before it's ever executed.
- **Firming as an intermediate risk-management tool**: Firming (without releasing) is commonly used when the planner has partial certainty — e.g., informal supplier confirmation of availability, or a customer order that is highly likely but not yet fully confirmed — allowing the plan to hold steady for downstream dependent planning (capacity, dependent-demand components) without yet incurring the irreversible costs of full release (e.g., non-cancellable PO terms, consumed shop floor setup time).
- **Capacity-driven firming**: In finite-capacity or heavily loaded environments, planners sometimes firm orders specifically to lock in a favorable capacity/resource slot before a competing demand can claim it, even if full execution commitment isn't strictly needed yet.
- **Release cost/reversibility asymmetry drives the decision**: Items with high cancellation cost, long non-cancellable supplier lead times, or expensive setup/changeover costs warrant more conservative (later, more certain) release decisions; items with cheap, easily reversible ordering (short lead time, flexible supplier terms, low setup cost) can be released earlier with lower risk, since a subsequent change is inexpensive to absorb.
- **Batch/aggregation release decisions**: Some release decisions are influenced by whether combining multiple planned orders into a single larger release achieves better terms (volume discount, full truckload shipping, minimizing supplier changeover) — trading a slightly earlier or later release date against a more economical order size.
- **Risk of premature firming/release**: Committing resources too early against demand that later changes results in wasted capacity, excess inventory, cancellation costs, or rework — the mirror-image risk to leaving orders unreleased too long and missing the required due date.

### Decision Framework

| Factor | Favors Early Release/Firm | Favors Leaving Fully Planned |
| --- | --- | --- |
| Position in horizon | Within frozen/firm zone | Within liquid/free zone |
| Demand certainty | High (confirmed order, stable forecast) | Low (speculative, volatile forecast) |
| Lead time / reversibility | Long, non-cancellable lead time | Short, easily rebooked lead time |
| Cancellation/changeover cost | High | Low |
| Capacity contention | Scarce, contested resource/slot | Ample, uncontested capacity |
| Item value/risk | Low-value, low-risk item | High-value, high-risk item requiring more certainty first |

### Example

A planner reviews three planned orders approaching their start dates:

- **Order A**: Common fastener, buy item, 2-day supplier lead time, cheap to reorder or cancel, currently in the liquid zone (start date is 6 weeks out). **Decision**: Leave fully planned — no benefit to early commitment given trivial reversibility and remaining forecast uncertainty that far out.
- **Order B**: Custom-machined component, 8-week supplier lead time, non-cancellable after 2 weeks into the order, driven by a highly confident (but not yet contractually final) customer forecast, start date approaching the planning time fence. **Decision**: Firm (FPO) without releasing yet — locks the plan for downstream dependent-component visibility and protects against MRP silently shifting the order, while preserving the option to adjust before the non-cancellable window begins.
- **Order C**: Standard raw material, buy item, within the frozen zone, backed by a firm confirmed sales order. **Decision**: Release immediately — inside the frozen zone with confirmed demand, there is no planning rationale for further delay, and releasing now maximizes the supplier's available lead time to perform.

### Diagram: Release and Firming Decision Path (svg_diagram)

```mermaid
flowchart TD
    A[Planned Order Approaching Start Date] --> B{Position in Planning Horizon}
    B -->|Frozen/Firm Zone| C{Demand Confirmed?}
    B -->|Liquid/Free Zone| D[Leave Fully Planned]
    C -->|Yes| E[Release Now]
    C -->|Uncertain but High Confidence| F{Reversibility of Commitment}
    F -->|Low Cost to Reverse| G[Consider Early Release]
    F -->|High Cost / Non-Cancellable Soon| H[Firm as FPO, Delay Release]
    D --> I{Capacity Contention Risk?}
    I -->|Yes, Scarce Resource| J[Consider Firming to Lock Slot]
    I -->|No| D
    E --> K[Firm Supply: PR/PO or Production Order]
    G --> K
    H --> L[Firm Planned Order - Recalculation Locked, Not Yet Released]
    J --> L
    L --> M{Certainty Increases Before Non-Cancellable Window?}
    M -->|Yes| E
    M -->|No, Demand Fades| N[Un-firm / Cancel]
```

### Common Pitfalls

- **Releasing too early on low-certainty, high-reversal-cost items**: Committing to non-cancellable supplier terms or expensive setup before demand certainty justifies it risks costly cancellation or rework if the underlying forecast proves wrong.
- **Firming excessively as a default habit**: Using Firm Planned Order status broadly "just in case" rather than selectively, based on the decision framework above, recreates the nervousness-suppression problem — the plan looks stable but is actually just manually frozen, hiding rather than resolving genuine volatility.
- **Ignoring capacity contention until too late**: Waiting for full demand certainty before firming/releasing in a capacity-constrained environment can mean the favorable resource slot (supplier allocation, machine time) is claimed by a competing order first — the "wait for certainty" strategy has its own opportunity cost that must be weighed against premature-commitment risk.
- **Not revisiting firmed-but-unreleased orders**: An FPO that sits unreviewed for an extended period can drift out of alignment with current reality (the informal confirmation that justified firming it may have lapsed); firmed orders should carry a review/expiry discipline, not be firmed and forgotten.
- **Applying a single release policy uniformly across all items**: Since the decision genuinely depends on lead time, reversibility, cost, and demand certainty — all of which vary by item — a blanket "release everything N days before start" or "firm everything at the time fence" policy ignores meaningful item-level differences that the decision framework is meant to capture. [Inference — the degree of benefit from item-differentiated release policy depends on how heterogeneous the actual item portfolio is]

### Related Topics

- Firm Planned Orders and Planner Override Mechanisms
- Converting Planned Orders to Purchase Requisitions and Production Orders
- Planning Time Fence and Frozen/Slushy/Liquid Zone Concepts
- Action Messages: Release, Reschedule In, Reschedule Out, and Cancel
- Capacity Requirements Planning (CRP) and Resource Contention
- Supplier Lead Time and Cancellation Terms Management
- System Nervousness and Planning Parameter Tuning
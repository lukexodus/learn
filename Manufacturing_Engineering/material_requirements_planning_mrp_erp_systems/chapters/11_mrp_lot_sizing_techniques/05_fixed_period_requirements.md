## Fixed Period Requirements

### Definition and Purpose

Fixed Period Requirements (FPR) is a lot-sizing technique used in Material Requirements Planning (MRP) in which planned orders are generated at a predetermined, fixed time interval, with the order quantity set equal to the exact sum of net requirements falling within that interval. Unlike Lot-for-Lot, which orders separately for every period with a requirement, FPR groups multiple periods' worth of requirements into a single order, released only at the start of each fixed cycle.

FPR is conceptually similar to Period Order Quantity (POQ) in that both fix the *interval* and let the *quantity* vary. The distinguishing difference is in how the interval itself is determined:

- **POQ** derives its interval mathematically from the EOQ/EOI formula (based on annual demand, ordering cost, and holding cost).
- **FPR** uses an interval set directly by policy, planner judgment, business convention, or system default (e.g., "order every 2 weeks," "order every 4 periods," "order on the first Monday of each month") — with no EOQ-based cost calculation involved.

### Core Logic

**Step 1 — Establish the fixed interval:**

The planner or system configuration sets a fixed number of periods, $N$, that defines the order cycle (e.g., $N = 2$ weeks, $N = 4$ weeks, $N = 1$ month). This interval is typically chosen based on practical considerations: supplier delivery schedules, production batch cycles, review periods, transportation consolidation, or administrative convenience — rather than derived from a cost-minimization formula.

**Step 2 — Aggregate net requirements within each interval:**

At each trigger period (the start of every $N$-period cycle), the system sums all net requirements falling within that interval and releases a single planned order equal to that sum:

$$Q_{\text{order}} = \sum_{t=1}^{N} NR_t$$

Where $NR_t$ is the net requirement in period $t$ within the current $N$-period window.

### Worked Example

**Example**

Assume the following weekly net requirements over an 8-week horizon, with a fixed interval of $N = 4$ weeks:

| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Net Requirements | 80 | 0 | 120 | 40 | 60 | 0 | 0 | 200 |

**Order Cycle 1 (Periods 1–4):**

$$80 + 0 + 120 + 40 = 240 \text{ units} \rightarrow \text{Planned order release of 240 units in Period 1}$$

**Order Cycle 2 (Periods 5–8):**

$$60 + 0 + 0 + 200 = 260 \text{ units} \rightarrow \text{Planned order release of 260 units in Period 5}$$

No orders are generated in Periods 2, 3, 4, 6, 7, or 8 — even Period 4 (which has its own requirement of 40) does not trigger a separate order, because it falls within a cycle already covered by the Period 1 order. This is the defining behavior of FPR: consolidation of multiple periods' demand into a single batch at the fixed cycle boundary.

### FPR vs. POQ vs. Lot-for-Lot — Comparative Behavior

| Aspect | Lot-for-Lot (L4L) | Period Order Quantity (POQ) | Fixed Period Requirements (FPR) |
| --- | --- | --- | --- |
| Interval basis | None — orders every period with a requirement | Derived from EOQ/EOI cost formula | Set by policy, convention, or planner judgment |
| Order quantity | Equals that single period's net requirement | Equals summed requirements over the calculated interval | Equals summed requirements over the fixed interval |
| Number of orders per year | Highest (one per requirement period) | Moderate, cost-optimized | Moderate, policy-determined (not cost-optimized) |
| Leftover inventory at cycle end | None | None | None |
| Basis for interval length | N/A | Mathematical (cost trade-off) | Administrative/practical (e.g., supplier cycle, review calendar) |
| Best fit | Highly variable, expensive, or perishable items | Items where ordering/holding cost data is reliable | Items governed by fixed supplier schedules, contracts, or review cycles |

**Key Points**

- FPR and POQ share the same *mechanical* behavior (fixed interval, variable quantity, zero carryover at cycle boundaries) — the difference is entirely in *how the interval length is chosen*, not in how the order quantity is calculated once the interval is set.
- FPR is often the practical, easier-to-implement cousin of POQ: it skips the EOQ/EOI derivation and instead uses a business-driven or system-default cycle (common defaults include weekly, bi-weekly, or monthly).
- Because the interval is not cost-optimized, FPR does not claim to minimize total ordering-plus-holding cost the way EOQ and POQ do; it optimizes for administrative and operational alignment instead.

### Order-Triggering Logic Flow

```mermaid
flowchart TD
    A[Planner or System Sets Fixed Interval N] --> B[Identify Current Cycle Start Period]
    B --> C[Sum Net Requirements Over Next N Periods]
    C --> D{Summed Requirement Greater Than Zero?}
    D -- No --> E[No Order Released for This Cycle]
    D -- Yes --> F[Release Planned Order = Summed Requirements]
    F --> G[Advance to Next Cycle Start Period]
    E --> G
    G --> B
```

### Advantages and Limitations

**Key Points**

Advantages:

- Simple to configure and understand — requires no cost data ($S$, $H$) or EOQ calculation, making it accessible for items where accurate cost inputs are unavailable or unreliable.
- Naturally aligns MRP order releases with external business rhythms: supplier delivery windows, truck/container consolidation schedules, weekly or monthly production review cycles, or contractual replenishment terms.
- Reduces the high order-frequency and administrative burden associated with Lot-for-Lot, since multiple periods' requirements are consolidated into a single release.
- Produces predictable order timing, which supports supplier scheduling and capacity planning at fixed checkpoints.

Limitations:

- Because the interval is not derived from a cost trade-off, FPR does not guarantee — and often does not achieve — the total-cost-minimizing order pattern that EOQ or POQ aim for [Inference — this follows directly from the technique's policy-based interval selection rather than a cost-based derivation, though actual cost outcomes depend on how well the chosen interval happens to align with real demand and cost parameters].
- A poorly chosen fixed interval (too short or too long relative to actual demand variability) can result in either excessive order frequency (high ordering cost) or excessive inventory buildup (high holding cost).
- Like POQ, it does not inherently account for supplier minimum order quantities, capacity constraints, or quantity-discount price breaks unless layered on with additional planning logic.
- Fixed intervals set by convention can become stale over time if demand patterns shift and the interval is not periodically reviewed [Unverified — review cadence and governance of the fixed interval is an implementation/policy matter, not defined by the technique itself].

### Practical Implementation Notes

- **ERP Configuration:** FPR is commonly available as a selectable lot-sizing rule at the item-master level, often labeled "Fixed Period Requirements," "Periodic Order Quantity (policy-based)," or simply configured via a "days/weeks of supply" or "order cycle" parameter distinct from the EOQ-driven POQ option.
- **Typical Use Cases:** Frequently applied to items with contractual or logistics-driven replenishment cycles — for example, components sourced from an overseas supplier on a fixed monthly container schedule, or materials reviewed at a fixed weekly planning meeting cadence.
- **Interaction with Safety Stock:** FPR is often combined with a safety stock buffer to protect against demand variability within the fixed interval, since the technique itself does not adjust for demand uncertainty.
- **Distinguishing from Time-Phased Order Point:** FPR should not be confused with reorder-point-based periodic review systems used in pure order-point (non-MRP, independent-demand) inventory management, although the two share conceptual similarities in using a fixed review cycle.

### Related Topics

- Period Order Quantity (POQ) and its EOQ-derived interval
- Lot-for-Lot (L4L) lot-sizing technique
- Economic Order Quantity (EOQ) foundations
- Wagner-Whitin Algorithm for dynamic optimal lot-sizing
- Part Period Balancing (heuristic dynamic lot-sizing)
- Safety Stock and Safety Lead Time policy design
- Supplier Delivery Scheduling and Consolidated Shipments
- Reorder Point (ROP) Systems for independent demand
- MRP Time-Phased Planning Fundamentals
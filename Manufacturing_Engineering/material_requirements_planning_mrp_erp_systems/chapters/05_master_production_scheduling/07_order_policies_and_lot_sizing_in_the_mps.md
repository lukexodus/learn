## Order Policies and Lot Sizing in the MPS


### Definition and Purpose

Order policies and lot sizing rules determine how the quantity and timing of Master Production Schedule entries are calculated once a net requirement (a shortfall in Projected On Hand) has been identified. Rather than simply producing exactly what is needed in exactly the period it's needed, lot sizing policies group, smooth, or otherwise shape net requirements into discrete order quantities, balancing the trade-off between the cost of ordering/setup (favoring fewer, larger batches) and the cost of carrying inventory (favoring smaller, more frequent batches). The choice of lot sizing policy directly shapes the pattern of the Projected On Hand curve, the frequency of production setups, and the overall inventory investment carried against a given item.

### The Fundamental Trade-off

```mermaid
flowchart LR
    A[Lot Sizing Decision] --> B[Larger, Less Frequent Orders]
    A --> C[Smaller, More Frequent Orders]
    B --> D[Lower setup/ordering cost per unit<br/>Higher inventory holding cost]
    C --> E[Higher setup/ordering cost per unit<br/>Lower inventory holding cost]
```

**Key Points**

- **Ordering/setup cost**: Costs incurred each time an order or production run is initiated, largely independent of quantity (machine setup/changeover time, purchase order administrative cost) — these costs favor larger, less frequent lots to spread the fixed cost over more units.
- **Holding/carrying cost**: Costs proportional to the quantity and duration inventory is held (capital cost, storage, obsolescence risk, insurance) — these costs favor smaller, more frequent lots to minimize average inventory investment.
- The classic **Economic Order Quantity (EOQ)** model formalizes this trade-off mathematically for a constant, continuous demand assumption, though most MPS/MRP lot sizing techniques (discussed below) are discrete, period-based methods better suited to the time-phased, often lumpy demand patterns typical of dependent and forecast-driven master scheduling.

### Common Lot Sizing Policies

**1. Lot-for-Lot (L4L)**

**Key Points**

- Orders exactly the net requirement quantity in each period with a shortfall — no more, no less.
- Minimizes inventory holding cost (theoretically to zero excess) but maximizes the number of discrete setups/orders, since a new order is generated every time a net requirement appears.
- Most appropriate for expensive, low-volume, or highly variable-demand items where holding cost significantly outweighs setup cost, and for items with negligible setup cost (e.g., simple purchased items with no minimum order complexity).

**Example:**

| Week | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Net Requirement | 80 | 0 | 120 | 60 |
| **L4L Order Quantity** | 80 | 0 | 120 | 60 |

**2. Fixed Order Quantity (FOQ)**

**Key Points**

- Every order placed is a fixed, predetermined batch size (often set to a supplier minimum, a container/pallet quantity, or a calculated economic quantity), regardless of the exact net requirement in that period.
- If the fixed quantity exceeds the immediate net requirement, the excess becomes available inventory carried forward, potentially covering part or all of a future period's requirement without a new order.
- Appropriate when there are genuine external constraints on order size (minimum order quantities from suppliers, truckload/container efficiency, batch-process equipment capacity) rather than being purely cost-optimized.

**Example (FOQ = 150):**

| Week | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Net Requirement | 80 | 0 | 120 | 60 |
| **FOQ Order Quantity** | 150 | 0 | 150 | 0 |
| Resulting Excess/Carryforward | 70 | 70 | 100 | 40 |

**3. Periodic Order Quantity (POQ)**

**Key Points**

- Aggregates net requirements over a fixed number of future periods (the "order interval") into a single order quantity, effectively applying an EOQ-like logic but expressed in a fixed *time interval* rather than a fixed *quantity*.
- Smooths the number of orders compared to lot-for-lot while remaining more demand-responsive than a rigid fixed quantity, since the order size itself varies period to period based on actual aggregated need.
- Commonly calculated using an EOQ-derived order interval, then applied to actual (lumpy) requirements rather than the constant demand rate EOQ assumes.

**Example (POQ interval = 2 periods):**

| Week | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Net Requirement | 80 | 0 | 120 | 60 |
| **POQ Order Quantity** | 80 (covers wks 1-2) | 0 | 180 (covers wks 3-4) | 0 |

**4. Economic Order Quantity (EOQ)**

**Key Points**

- A calculated fixed order quantity that mathematically minimizes the sum of annual ordering cost and annual holding cost, under the classical assumptions of constant demand rate, fixed ordering cost, and fixed holding cost per unit per year.

$$EOQ = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand (units/year), $S$ is the fixed cost per order/setup, and $H$ is the annual holding cost per unit.

- EOQ's constant-demand assumption makes it a better theoretical foundation for setting a *fixed* lot size or a POQ order interval than for direct period-by-period MPS order quantities in environments with genuinely lumpy, time-phased demand — a widely noted limitation of applying pure EOQ logic directly within discrete time-phased MRP/MPS records. [Inference: the degree to which this limitation matters in practice depends on how close actual demand is to the EOQ model's constant-rate assumption for a given item]

**5. Least Total Cost / Least Unit Cost (Dynamic Lot Sizing)**

**Key Points**

- More sophisticated dynamic lot sizing techniques (Least Total Cost, Least Unit Cost, Wagner-Whitin algorithm) evaluate multiple candidate order quantities against actual period-by-period requirements to identify the quantity/timing combination minimizing total cost across the planning horizon, rather than using a single static formula.
- The **Wagner-Whitin algorithm** is generally regarded as producing the mathematically optimal lot sizing solution for a given set of discrete period requirements and cost parameters, though it is more computationally complex and less transparent/intuitive to planners than simpler heuristics like L4L, FOQ, or POQ. [Inference: adoption of Wagner-Whitin in practice is limited partly due to this complexity and reduced planner transparency, despite its theoretical optimality, though the degree of adoption varies by industry and system capability]

### Comparison Summary

| Policy | Order Quantity Basis | Setup Frequency | Inventory Pattern | Best Suited For |
| --- | --- | --- | --- | --- |
| Lot-for-Lot | Exact net requirement | Highest | Minimal excess | Expensive, low-setup-cost, variable-demand items |
| Fixed Order Quantity | Predetermined fixed batch | Depends on requirement frequency | Variable excess/carryforward | Externally constrained batch sizes (MOQ, container size) |
| Periodic Order Quantity | Aggregated requirement over fixed interval | Moderate | Smoothed relative to L4L | Balancing setup and holding cost with time-based logic |
| EOQ (static) | Cost-minimizing fixed formula | Depends on demand rate | Assumes steady depletion | Relatively stable, continuous demand items |
| Wagner-Whitin / Dynamic | Cost-optimized per horizon | Optimized, often irregular | Optimized, often irregular | High-value items where optimality justifies complexity |

### Impact on the MPS Worksheet

```mermaid
flowchart TD
    A[Net Requirement Identified in Period] --> B{Lot Sizing Policy Applied}
    B -->|L4L| C[Order = Exact Net Requirement]
    B -->|FOQ| D[Order = Fixed Predetermined Quantity]
    B -->|POQ| E[Order = Aggregated Requirement Over Interval]
    C --> F[New POH / ATP Calculated]
    D --> F
    E --> F
    F --> G[MPS Record Updated for Period]
```

**Key Points**

- As shown in the Projected On Hand Inventory Calculation topic, the chosen lot sizing policy directly determines the shape of the POH curve — L4L produces a POH pattern closely tracking zero (minimal buffer beyond safety stock), while FOQ and POQ produce a sawtooth pattern with periodic buildups and drawdowns.
- Lot sizing also directly affects **Available-to-Promise** patterns: larger, less frequent lots (FOQ, POQ) tend to concentrate ATP into fewer periods with larger amounts, while L4L tends to produce smaller, more evenly distributed ATP figures tied closely to specific net requirements.
- Changing an item's lot sizing policy is itself a planning decision with downstream effects on RCCP/CRP capacity loading patterns, since larger batch policies concentrate capacity demand into fewer, larger production runs rather than spreading it evenly.

### Common Pitfalls

- **Applying EOQ logic directly to lumpy, non-continuous demand**: Using a static EOQ formula for items with highly variable, non-uniform period-to-period demand can produce excess inventory in low-demand periods and shortages in high-demand periods, since the underlying constant-demand assumption is violated.
- **Ignoring true external constraints when selecting FOQ**: Setting a fixed order quantity without verifying it against genuine supplier minimums, container efficiencies, or process batch sizes can result in either unnecessarily large orders (excess inventory) or orders that don't actually align with real supply chain constraints.
- **Uniform lot sizing policy across dissimilar items**: Applying the same lot sizing rule (e.g., company-wide L4L) without considering each item's specific cost structure, setup complexity, and demand variability foregoes the cost-minimization benefit that policy differentiation is meant to provide.
- **Not reassessing lot sizing cost parameters over time**: Setup costs, holding costs, and supplier minimum order quantities change over time (process improvements, new sourcing agreements); failing to periodically recalculate EOQ/POQ parameters against current cost data leads to lot sizes that no longer reflect true cost-optimal decisions.

**Conclusion**

Order policies and lot sizing rules translate the raw net requirements calculated in the MPS worksheet into actual, executable order quantities, directly shaping the trade-off between setup/ordering frequency and inventory holding cost. Selecting the appropriate policy — Lot-for-Lot, Fixed Order Quantity, Periodic Order Quantity, or a dynamic optimization technique — for each item's specific cost structure and demand pattern is a foundational master scheduling decision with cascading effects on inventory investment, capacity loading, and order promising capability.

### Related Topics

- Projected On Hand Inventory Calculation
- Available to Promise Logic: Discrete and Cumulative
- Purpose and Role of the Master Production Schedule
- Material Requirements Planning (MRP) Explosion Logic
- Safety Stock and Safety Time in Master Scheduling
- Resource and Rough Capacity Requirements at the Aggregate Level
## Economic Order Quantity in MRP

### Definition and Purpose

Economic Order Quantity (EOQ) is a lot-sizing technique used within Material Requirements Planning (MRP) systems to determine the order quantity that minimizes the total cost of inventory management for an item. Total cost is defined as the sum of ordering (or setup) costs and holding (or carrying) costs. EOQ assumes that these two cost components move in opposite directions as order size changes: larger orders reduce the number of orders placed per year (lowering total ordering cost) but increase average inventory levels (raising total holding cost). The EOQ model identifies the order quantity at which these two costs are balanced, producing the theoretical minimum total cost point.

In an MRP context, EOQ is applied at the lot-sizing step of the planning logic — after net requirements have been calculated for a part, the system uses the EOQ formula (rather than lot-for-lot or another technique) to convert those net requirements into a planned order quantity.

### The Classical EOQ Formula

The standard EOQ formula is derived from the Wilson formula (also called the Wilson EOQ model), named after R.H. Wilson, who is credited with its application to inventory control in the 1930s [Unverified — the formula's origin is sometimes also attributed to Ford W. Harris in 1913, and both attributions appear in the literature].

$$EOQ = \sqrt{\dfrac{2DS}{H}}$$

Where:

- $D$ = Annual demand (units per year)
- $S$ = Ordering cost or setup cost per order (fixed cost per order placed, independent of quantity)
- $H$ = Holding (carrying) cost per unit per year

**Derivation Logic**

The total annual cost function is:

$$TC(Q) = \dfrac{D}{Q}S + \dfrac{Q}{2}H$$

Where $Q$ is the order quantity. The first term represents annual ordering cost (number of orders per year × cost per order), and the second term represents annual holding cost (average inventory × holding cost per unit).

Taking the derivative of $TC(Q)$ with respect to $Q$ and setting it to zero to find the minimum:

$$\dfrac{d(TC)}{dQ} = -\dfrac{DS}{Q^2} + \dfrac{H}{2} = 0$$

Solving for $Q$ yields:

$$Q^* = \sqrt{\dfrac{2DS}{H}}$$

This $Q^*$ is the EOQ — the order quantity at which annual ordering cost equals annual holding cost, minimizing total cost.

### Underlying Assumptions

The classical EOQ model rests on several simplifying assumptions, which are important to understand because MRP environments often violate them:

- Demand is constant and known with certainty (deterministic, uniform rate)
- Lead time is constant and known
- No stockouts are permitted (full backorder avoidance)
- The entire order quantity is received at once (instantaneous replenishment)
- Ordering cost and holding cost per unit are constant and known
- No quantity discounts are considered (in the base model)
- The item is ordered independently of other items (no joint replenishment)

**Key Points**

- EOQ assumes a smooth, continuous demand rate — a static, single-period-independent view of demand.
- MRP, by contrast, generates lumpy, discrete, time-phased demand from the Master Production Schedule (MPS) and Bill of Materials (BOM) explosion.
- This mismatch is the central tension in applying EOQ within MRP systems.

### EOQ vs. MRP's Native Demand Pattern

MRP-generated net requirements are typically **discrete and lumpy** — demand appears in specific periods (weeks or days) with zero demand in between, driven by dependent demand from parent-item schedules. EOQ was originally designed for **independent demand** items with relatively stable, continuous consumption (e.g., retail or distribution inventory).

When EOQ is applied to lumpy MRP demand:

- It can generate excess inventory in periods where actual net requirements are much smaller than Q*, since EOQ always orders the same fixed quantity regardless of the period's real requirement.
- It does not respond to the time-phased nature of MRP requirements, which can lead to inventory sitting unused for several periods, only to face a shortage later that triggers a full new EOQ-sized order.
- It works reasonably well only when demand is relatively level (e.g., for purchased components with fairly stable consumption, such as fasteners, packaging materials, or common raw materials).

This is why many MRP systems offer EOQ as one lot-sizing option among several (Lot-for-Lot, Period Order Quantity, Least Unit Cost, Least Total Cost, Part Period Balancing, Wagner-Whitin), and planners select EOQ selectively for items whose demand characteristics are closer to the continuous-demand assumption.

### Worked Example

**Example**

Assume:

- Annual demand $D = 12{,}000$ units
- Ordering cost $S = \$50$ per order
- Holding cost $H = \$2$ per unit per year

$$EOQ = \sqrt{\dfrac{2 \times 12{,}000 \times 50}{2}} = \sqrt{600{,}000} \approx 774.6 \text{ units}$$

Rounded to a practical lot size, the planner would set $Q^* = 775$ units per order.

**Verification of cost minimization:**

- Number of orders per year: $12{,}000 / 775 \approx 15.48$ orders
- Annual ordering cost: $15.48 \times \$50 \approx \$774$
- Average inventory: $775 / 2 = 387.5$ units
- Annual holding cost: $387.5 \times \$2 = \$775$

Note that ordering cost ($774) and holding cost ($775) are approximately equal at $Q^*$, confirming the balance point predicted by the model.

**Applying EOQ Within an MRP Lot-Sizing Table**

Suppose the MRP net requirements for this same item over 6 weekly periods are:

| Period | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Net Requirements | 150 | 0 | 200 | 100 | 0 | 300 |

With a fixed EOQ of 775 units, the MRP logic would:

1. In Period 1, since on-hand/scheduled receipts are insufficient to cover the 150-unit requirement, release a planned order of 775 units (not just 150).
2. This order covers periods 1–4 cumulative demand (150+0+200+100 = 450), leaving 325 units in inventory carried into Period 5.
3. In Period 6, the requirement of 300 is covered by the remaining 325 units, leaving 25 units carried forward.

This illustrates the fixed-lot behavior: regardless of the period's actual requirement, the system always orders in increments of 775, generating carrying inventory across multiple periods until the next trigger point.

### EOQ Cost Curve (Conceptual Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">EOQ Total Cost Curve (svg_diagram)</text>

<line x1="70" y1="370" x2="650" y2="370" stroke="#333" stroke-width="2" />
<line x1="70" y1="370" x2="70" y2="50" stroke="#333" stroke-width="2" />


<text x="360" y="405" font-size="13" text-anchor="middle" fill="#333">Order Quantity (Q)</text>

<text x="30" y="210" font-size="13" text-anchor="middle" fill="#333" transform="rotate(-90 30 210)">Annual Cost ($)</text>


<line x1="70" y1="340" x2="620" y2="90" stroke="#2b7de9" stroke-width="2.5" />
<text x="560" y="105" font-size="12" fill="#2b7de9">Holding Cost (Q/2 × H)</text>

<path d="M 100 90 Q 250 100, 350 180 T 620 340" fill="none" stroke="#e9622b" stroke-width="2.5" />
<text x="460" y="330" font-size="12" fill="#e9622b">Ordering Cost (D/Q × S)</text>

<path d="M 100 300 Q 250 130, 360 130 T 620 300" fill="none" stroke="#1a9e5c" stroke-width="3" />
<text x="430" y="120" font-size="12" fill="#1a9e5c" font-weight="bold">Total Cost Curve</text>

<line x1="360" y1="130" x2="360" y2="370" stroke="#999" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="360" cy="130" r="5" fill="#1a1a1a" />
<text x="360" y="390" font-size="13" text-anchor="middle" fill="#1a1a1a" font-weight="bold">EOQ (Q*)</text>
<text x="360" y="115" font-size="11" text-anchor="middle" fill="#1a1a1a">Minimum Total Cost</text>
</svg>

### Variants and Extensions

Several extensions to the base EOQ model exist to address its limiting assumptions, and some appear as configurable lot-sizing options in ERP/MRP systems:

- **EOQ with Quantity Discounts (Price-Break Model):** Adjusts the calculation to evaluate whether ordering in larger, discounted-price batches reduces total cost (material + ordering + holding) despite higher carrying cost.
- **Economic Production Quantity (EPQ):** A variant used when the item is manufactured in-house rather than purchased, accounting for a finite production rate rather than instantaneous replenishment.



  $$EPQ = \sqrt{\dfrac{2DS}{H\left(1 - \dfrac{d}{p}\right)}}$$

  Where $d$ = demand rate and $p$ = production rate.
- **EOQ with Safety Stock:** Combines the fixed lot size with a safety stock buffer to handle demand or lead-time variability, though this is typically layered on top of, not derived from, the core EOQ formula.
- **Period Order Quantity (POQ):** Derived from EOQ by converting the economic quantity into an economic *time interval* between orders, which tends to work better with lumpy MRP demand since it re-batches actual period requirements within that fixed time window rather than ordering a fixed quantity.

$$\text{POQ Interval (periods)} = \dfrac{EOQ}{\text{Average Period Demand}}$$

### Advantages and Limitations in MRP Systems

**Key Points**

Advantages:

- Simple to calculate and computationally inexpensive — well-suited to systems with many low-value, stable-demand items (e.g., MRO items, common hardware).
- Reduces total ordering + holding cost for items whose demand approximates the constant-rate assumption.
- Reduces setup/changeover frequency for manufactured items with high setup costs, which is operationally desirable on the shop floor.

Limitations:

- Poor fit for highly lumpy or seasonal demand patterns typical of dependent-demand MRP items.
- Static formula does not react to changes in demand rate within the planning horizon; it must be periodically recalculated (typically as part of a periodic MRP regeneration or system parameter review) to remain valid as $D$, $S$, or $H$ change [Unverified — recalculation frequency is a policy/configuration choice specific to each implementation].
- Can create excess inventory or increase inventory carrying cost in volatile-demand environments compared to dynamic lot-sizing techniques like Wagner-Whitin or Part Period Balancing, which explicitly account for period-by-period requirement variation.
- Ignores capacity constraints; a large EOQ order may generate a spike in required capacity at the work center or supplier that the model does not account for.

### EOQ Lot-Sizing Decision Flow in MRP

```mermaid
flowchart TD
    A[Net Requirements Calculated for Period] --> B{Lot-Sizing Rule = EOQ?}
    B -- No --> C[Apply Alternate Lot-Sizing Technique]
    B -- Yes --> D[Retrieve D, S, H Parameters for Item]
    D --> E[Calculate EOQ = sqrt(2DS/H)]
    E --> F{Cumulative Net Requirement Exceeds Available Inventory?}
    F -- No --> G[No Order Released This Period]
    F -- Yes --> H[Release Planned Order Qty = EOQ]
    H --> I[Carry Remaining Balance to Future Periods]
    I --> A
```

### Practical Implementation Notes

- **Data Requirements:** Accurate EOQ calculation depends on reliable estimates of ordering cost ($S$) and holding cost ($H$), both of which are notoriously difficult to measure precisely in practice [Inference — this is a widely cited practical criticism of EOQ, though the degree of difficulty varies significantly by organization and costing system maturity].
- **Holding Cost Composition:** $H$ typically includes capital cost (opportunity cost of tied-up capital), storage cost, insurance, taxes, obsolescence risk, and shrinkage — usually expressed as a percentage of unit cost (e.g., 20–30% annually) rather than a flat dollar figure.
- **Rounding and Minimum/Maximum Constraints:** Most ERP systems allow EOQ output to be rounded to a standard pack size, pallet quantity, or supplier minimum order quantity (MOQ), and may enforce a maximum order quantity ceiling.
- **Recalculation Triggers:** EOQ parameters are typically reviewed and recalculated periodically (e.g., quarterly or annually) or when a significant shift occurs in demand volume, cost structure, or supplier pricing.

### Related Topics

- Period Order Quantity (POQ) as a time-phased adaptation of EOQ
- Wagner-Whitin Algorithm (dynamic, optimal lot-sizing technique)
- Part Period Balancing (heuristic dynamic lot-sizing)
- Least Unit Cost and Least Total Cost lot-sizing methods
- Lot-for-Lot (L4L) lot-sizing technique
- Safety Stock and Safety Lead Time in MRP
- Inventory Holding Cost Components and Calculation
- Quantity Discount (Price-Break) Models
- Economic Production Quantity (EPQ) for in-house manufactured items
- ABC Analysis for lot-sizing policy selection by item class
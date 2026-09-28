## Economic Order Quantity and Its Extensions


### Overview

Economic Order Quantity (EOQ) is a classical inventory optimization model that determines the order quantity minimizing the total cost of ordering and holding inventory. Developed by Ford W. Harris in 1913, it remains foundational to MRP and ERP lot-sizing logic, serving as the baseline against which more sophisticated lot-sizing techniques (Wagner-Whitin, Silver-Meal, POQ, discrete lot-sizing) are compared. EOQ and its extensions—accounting for quantity discounts, planned shortages, finite production rates, and probabilistic demand—form the analytical core of static lot-sizing policy in inventory planning.

### The Basic EOQ Model

#### Assumptions

- Demand rate is constant and known (deterministic)
- Lead time is constant and known
- No stockouts are permitted (unless extended by the backorder model)
- Order quantity is received all at once (instantaneous replenishment)
- Ordering cost and holding cost per unit are constant, independent of quantity
- Unit purchase cost is constant (no quantity discounts, unless extended)
- Single item, no interaction with other items

These assumptions are idealized; real-world applicability depends on how closely actual conditions match them. [Inference]

#### Cost Components

**Total Annual Cost:**

$$TC(Q) = \frac{D}{Q}S + \frac{Q}{2}H + DC$$

Where:

- $D$ = annual demand (units/year)
- $Q$ = order quantity (units)
- $S$ = ordering/setup cost per order ($)
- $H$ = holding (carrying) cost per unit per year ($)
- $C$ = unit purchase cost ($)

The first term ($\frac{D}{Q}S$) is annual ordering cost (decreases as $Q$ increases), the second term ($\frac{Q}{2}H$) is annual holding cost (increases as $Q$ increases), and $DC$ is annual purchase cost (constant, independent of $Q$, in the basic model).

#### Deriving the EOQ Formula

Setting the derivative of $TC(Q)$ with respect to $Q$ to zero:

$$\frac{d(TC)}{dQ} = -\frac{DS}{Q^2} + \frac{H}{2} = 0$$

Solving for $Q$:

$$Q^* = \sqrt{\frac{2DS}{H}}$$

This is the Economic Order Quantity—the point where annual ordering cost equals annual holding cost.

**Holding cost** is often expressed as a percentage of unit cost:

$$H = i \times C$$

Where $i$ is the annual holding cost rate (e.g., 20-30% of unit value, covering capital cost, storage, insurance, obsolescence, and shrinkage). [Inference — the exact rate is organization-specific]

#### Key Derived Metrics

**Number of orders per year:**

$$N = \frac{D}{Q^*}$$

**Time between orders (order cycle):**

$$T = \frac{Q^*}{D} \times 365 \text{ days (or 12 months)}$$

**Total minimum annual cost (excluding purchase cost):**

$$TC(Q^*) = \sqrt{2DSH}$$

**Reorder Point (with deterministic lead time $LT$):**

$$ROP = d \times LT$$

Where $d$ is daily demand ($D/365$).

#### Worked Example

An item has: $D = 10{,}000$ units/year, $S = \$50$ per order, $H = \$2$ per unit/year.

$$Q^* = \sqrt{\frac{2 \times 10{,}000 \times 50}{2}} = \sqrt{500{,}000} = 707.1 \approx 707 \text{ units}$$

- Number of orders per year: $N = 10{,}000 / 707 \approx 14.1$ orders
- Time between orders: $T = 365/14.1 \approx 25.9$ days
- Total annual cost (ordering + holding): $TC(Q^*) = \sqrt{2 \times 10{,}000 \times 50 \times 2} = \sqrt{2{,}000{,}000} \approx \$1{,}414.21$

**Verification:** Ordering cost at $Q^*$ = $(10{,}000/707) \times 50 \approx \$707.2$; Holding cost = $(707/2) \times 2 \approx \$707$. The near-equality (within rounding) confirms the optimum, since the two cost curves intersect at $Q^*$.

#### EOQ Cost Curve Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<title>EOQ Total Cost Curve (svg_diagram)</title>
<rect width="700" height="420" fill="#ffffff" />
<line x1="70" y1="370" x2="650" y2="370" stroke="#333" stroke-width="2" />
<line x1="70" y1="370" x2="70" y2="30" stroke="#333" stroke-width="2" />
<text x="360" y="405" font-size="14" text-anchor="middle" fill="#333">Order Quantity (Q)</text>
<text x="25" y="200" font-size="14" text-anchor="middle" fill="#333" transform="rotate(-90 25 200)">Annual Cost ($)</text>
<path d="M 100 60 Q 300 280 620 350" stroke="#c0392b" stroke-width="2.5" fill="none" />
<text x="590" y="345" font-size="12" fill="#c0392b">Holding Cost (QH/2)</text>
<path d="M 100 350 Q 300 280 620 65" stroke="#2980b9" stroke-width="2.5" fill="none" />
<text x="500" y="90" font-size="12" fill="#2980b9">Ordering Cost (DS/Q)</text>
<path d="M 100 300 Q 230 130 360 130 Q 490 130 620 300" stroke="#27ae60" stroke-width="3" fill="none" />
<text x="440" y="120" font-size="12" fill="#27ae60">Total Cost TC(Q)</text>
<line x1="360" y1="30" x2="360" y2="370" stroke="#999" stroke-dasharray="4,4" stroke-width="1" />
<circle cx="360" cy="130" r="4" fill="#27ae60" />
<text x="365" y="150" font-size="12" fill="#27ae60">Minimum TC</text>
<text x="330" y="390" font-size="13" fill="#333">Q*</text>
</svg>

### Extensions to the Basic EOQ Model

#### 1. EOQ with Planned Backorders (Shortages Allowed)

When stockouts are permitted and backordered at a known shortage cost, the model introduces a backorder cost parameter $B$ ($ per unit per year of shortage).

**Optimal order quantity:**

$$Q^* = \sqrt{\frac{2DS}{H}} \times \sqrt{\frac{H+B}{B}}$$

**Maximum shortage level:**

$$S_{max} = Q^* \times \frac{H}{H+B}$$

**Interpretation**: As backorder cost $B \to \infty$ (shortages become prohibitively costly), the formula converges to the basic EOQ. As $B$ decreases, order quantities increase and planned shortages grow, reflecting a tradeoff between holding cost savings and customer service impact. [Inference]

#### 2. Economic Production Quantity (EPQ) / Finite Replenishment Rate

Used when items are produced internally (not purchased) and replenishment occurs gradually at a finite production rate $p$ rather than instantaneously, with $p > d$ (production rate exceeds demand rate).

$$Q^* = \sqrt{\frac{2DS}{H\left(1 - \frac{d}{p}\right)}}$$

Where $d$ is the demand rate and $p$ is the production rate (same time units). This model is directly relevant to MRP systems computing internally manufactured component lot sizes, as it accounts for the fact that inventory builds up only at the rate $(p - d)$ during the production run rather than arriving all at once.

**Maximum inventory level:**

$$I_{max} = Q^*\left(1 - \frac{d}{p}\right)$$

#### 3. Quantity Discount (Price-Break) Model

Addresses the case where unit cost $C$ decreases at defined quantity thresholds (price breaks), requiring evaluation of total cost (including purchase cost) across multiple price tiers rather than assuming constant $C$.

**Procedure:**

1. For each price tier, calculate EOQ using that tier's unit cost in the holding cost term: $Q_i^* = \sqrt{2DS / (i \times C_i)}$
2. If the calculated $Q_i^*$ falls within its tier's valid quantity range, it is feasible; if it falls below the tier's minimum, adjust $Q_i^*$ up to that tier's minimum order quantity.
3. Compute total annual cost $TC(Q) = \frac{D}{Q}S + \frac{Q}{2}(i \times C_i) + DC_i$ for each feasible/adjusted quantity.
4. Select the quantity yielding the lowest total cost across all tiers.

**Example:**

| Tier | Quantity Range | Unit Cost | EOQ (unadjusted) | Feasible Q | Total Annual Cost |
| --- | --- | --- | --- | --- | --- |
| 1 | 1–499 | $10.00 | 447 | 447 | $104,472 |
| 2 | 500–999 | $9.50 | 458 | 500 (adjusted up) | $99,275 |
| 3 | 1000+ | $9.00 | 471 | 1000 (adjusted up) | $94,950 |

*(Illustrative figures assuming D=10,000, S=$50, i=22.5%; actual computation requires full formula application per tier.)* [Inference — illustrative example]

In this pattern, larger discount tiers often win despite higher holding costs, because purchase cost savings dominate at scale—this must be verified numerically per case rather than assumed. [Inference]

#### 4. Probabilistic (Stochastic) Demand Extension

Basic EOQ assumes deterministic demand; when demand is uncertain, EOQ is combined with safety stock calculations to form a continuous review (Q, R) system:

$$ROP = d \times LT + SS$$



$$SS = z \times \sigma_{LT}$$

Where $z$ is the service-level factor (from the standard normal distribution) and $\sigma_{LT}$ is the standard deviation of demand during lead time. The order quantity $Q^*$ from EOQ still applies, but a reorder point $ROP$ incorporating safety stock replaces the simple deterministic trigger. This connects EOQ directly to the safety stock and service-level topics elsewhere in inventory management fundamentals.

#### 5. Multi-Item / Joint Replenishment EOQ

When multiple items are ordered from the same supplier and can share a common ordering cost, the joint replenishment problem extends EOQ to minimize combined costs across items, often using a common order cycle $T$ approach:

$$T^* = \sqrt{\frac{2S}{\sum_i D_i H_i}}$$

This is relevant in ERP purchasing modules that consolidate purchase orders across multiple SKUs from a single vendor to amortize fixed ordering/freight costs.

### Sensitivity and Robustness of EOQ

A notable property of the EOQ model is its **cost curve flatness** near the optimum: total cost is relatively insensitive to moderate deviations from $Q^*$.

$$\frac{TC(Q)}{TC(Q^*)} = \frac{1}{2}\left(\frac{Q^*}{Q} + \frac{Q}{Q^*}\right)$$

For example, ordering 25% more or less than $Q^*$ increases total cost by only about 2.5%, since $\frac{1}{2}(1.25 + 1/1.25) \approx 1.025$. This robustness is a key practical reason EOQ remains usable despite its restrictive assumptions—rounding to convenient order quantities (pallet sizes, case packs) rarely incurs significant cost penalty. [Inference]

### EOQ in MRP/ERP Lot-Sizing Rule Comparison

MRP systems implement EOQ as one of several lot-sizing techniques available for planned order calculation. Understanding EOQ's position relative to alternatives is essential for correct system configuration.

| Lot-Sizing Rule | Basis | Best Suited For | EOQ Relationship |
| --- | --- | --- | --- |
| **EOQ (Fixed Order Quantity)** | Cost minimization formula | Stable, continuous demand items | Baseline model |
| **Lot-for-Lot (L4L)** | Order exactly net requirement each period | Highly variable demand, expensive/perishable items | Ignores ordering cost tradeoff; minimizes holding cost at expense of order frequency |
| **Fixed Order Period (FOP/POQ)** | Order at fixed time intervals, variable quantity | Coordinated with review cycles | Often derived from EOQ-implied cycle time $T = Q^*/D$ |
| **Wagner-Whitin Algorithm** | Dynamic programming, period-by-period optimal | Lumpy/discrete demand patterns | Optimal generalization of EOQ logic under time-varying demand |
| **Silver-Meal Heuristic** | Minimizes average cost per period | Lumpy demand, near-optimal approximation | Heuristic alternative to Wagner-Whitin, related to EOQ cost balancing logic |
| **Part Period Balancing (PPB)** | Balances holding vs. setup cost per lot, period-by-period | Discrete/lumpy demand | Directly derived from EOQ's cost-balancing principle applied discretely |

**Key Points:**

- EOQ assumes continuous, constant demand—it is mathematically suboptimal for MRP's typically discrete, time-phased, lumpy net requirements, which is why period-based heuristics (Silver-Meal, PPB, Wagner-Whitin) were developed specifically for MRP contexts.
- Many ERP systems still offer EOQ as a lot-sizing rule for items with relatively stable, independent demand (commonly used for purchased C-class or X-class items rather than dependent-demand manufactured components).

### Diagram: EOQ Extension Decision Logic

```mermaid
flowchart TD
    A[Item requires lot-sizing decision] --> B{Demand pattern?}
    B -->|Constant, deterministic| C{Replenishment type?}
    B -->|Variable/lumpy| D[Use MRP heuristic:
    Wagner-Whitin, Silver-Meal, or PPB]
    B -->|Uncertain/probabilistic| E[Use EOQ + Safety Stock
    Q,R continuous review system]

    C -->|Instantaneous - purchased item| F{Quantity discounts offered?}
    C -->|Gradual - manufactured item| G[Use EPQ model
    finite production rate]

    F -->|No| H[Use Basic EOQ formula]
    F -->|Yes| I[Use Price-Break EOQ model]

    C -->|Shortages acceptable?| J[Use EOQ with
    Planned Backorders]
```

### Limitations of EOQ in Modern Practice

- **Static cost assumption**: Real ordering and holding costs fluctuate; EOQ assumes both are constant, which may not hold under variable freight rates, storage constraints, or seasonal capital costs. [Inference]
- **Independence assumption**: Ignores interaction effects with other items (shared transportation, warehouse capacity, supplier minimums)—addressed partially by joint replenishment models.
- **Deterministic demand**: The basic model requires extension (safety stock, (Q,R) systems) to handle real-world demand uncertainty.
- **Batch/discrete constraints**: Real-world packaging (pallet quantities, minimum order quantities, container loads) often forces rounding of $Q^*$; the flat-cost-curve property mitigates but does not eliminate this concern.

### Related Topics

- Safety stock calculation and service level determination
- Reorder Point (ROP) systems and continuous vs. periodic review policies
- MRP lot-sizing techniques: Wagner-Whitin, Silver-Meal, Part Period Balancing
- ABC Classification and XYZ Analysis (for determining which items warrant EOQ vs. heuristic lot-sizing)
- Vendor-managed inventory (VMI) and joint replenishment programs
- Carrying cost (holding cost) components and calculation methodology
- Total Cost of Ownership (TCO) in procurement decisions
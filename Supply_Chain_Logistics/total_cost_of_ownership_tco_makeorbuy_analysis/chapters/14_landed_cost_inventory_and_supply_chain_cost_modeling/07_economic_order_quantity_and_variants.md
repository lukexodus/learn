## Economic Order Quantity and Variants

### Overview

Economic Order Quantity (EOQ) is a deterministic inventory optimization model that computes the order quantity minimizing the total cost of ordering and holding inventory. It sits inside Total Cost of Ownership (TCO) and Make-or-Buy analysis as the mechanism that converts a "buy" decision into an actual replenishment policy — determining not just whether to purchase, but how much to purchase per order to minimize the annual carrying and transaction cost burden of that choice.

### Core EOQ Model

**Key Points**

- EOQ assumes constant, known annual demand, fixed ordering cost per order, constant holding cost per unit per year, instantaneous replenishment, and no stockouts or backorders.
- The model balances two opposing cost curves: ordering cost (which falls as order size increases, since fewer orders are placed) and holding cost (which rises as order size increases, since average inventory grows).

The total annual inventory cost function is:

$$TC(Q) = \frac{D}{Q}S + \frac{Q}{2}H$$

Where:

- $D$ = annual demand (units/year)
- $Q$ = order quantity (units)
- $S$ = fixed cost per order (procurement, freight setup, receiving admin)
- $H$ = annual holding cost per unit (often $H = iC$, where $i$ is the holding cost rate and $C$ is unit cost)

Minimizing $TC(Q)$ with respect to $Q$ (setting $\frac{dTC}{dQ} = 0$) yields the classic EOQ formula:

$$Q^* = \sqrt{\frac{2DS}{H}}$$

At $Q^*$, ordering cost exactly equals holding cost, and total annual cost is:

$$TC(Q^*) = \sqrt{2DSH}$$

**Example**

A local government unit's document management system project procures archival-grade storage media annually:

- $D = 12{,}000$ units/year
- $S = \$45$ per order (procurement processing, PO admin)
- $H = \$3$ per unit/year (storage, insurance, obsolescence risk)

$$Q^* = \sqrt{\frac{2 \times 12{,}000 \times 45}{3}} = \sqrt{360{,}000} \approx 600 \text{ units}$$

Annual total cost: $TC(600) = \sqrt{2 \times 12{,}000 \times 45 \times 3} = \sqrt{3{,}240{,}000} \approx \$1{,}800$

Number of orders per year: $D/Q^* = 20$ orders, reorder cycle $\approx 18.25$ days.

### Cost Curve Behavior (SVG Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<title>EOQ Cost Curves (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />
<line x1="60" y1="360" x2="660" y2="360" stroke="#333" stroke-width="2" />
<line x1="60" y1="360" x2="60" y2="30" stroke="#333" stroke-width="2" />
<text x="360" y="400" font-size="14" text-anchor="middle">Order Quantity (Q)</text>
<text x="20" y="200" font-size="14" text-anchor="middle" transform="rotate(-90 20,200)">Annual Cost ($)</text>

<line x1="60" y1="340" x2="640" y2="60" stroke="#2166ac" stroke-width="2.5" />
<text x="580" y="80" font-size="12" fill="#2166ac">Holding Cost = QH/2</text>

<path d="M 80,60 C 200,90 300,180 640,340" fill="none" stroke="#b2182b" stroke-width="2.5" />
<text x="480" y="300" font-size="12" fill="#b2182b">Ordering Cost = DS/Q</text>

<path d="M 80,90 C 200,60 300,55 360,55 C 420,55 500,90 640,180" fill="none" stroke="#238b45" stroke-width="3" />
<text x="440" y="45" font-size="12" fill="#238b45">Total Cost</text>

<line x1="360" y1="55" x2="360" y2="360" stroke="#666" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="360" cy="55" r="5" fill="#238b45" />
<text x="360" y="380" font-size="13" text-anchor="middle" font-weight="bold">Q*</text>
</svg>

The minimum of the total cost curve occurs exactly where the ordering cost and holding cost curves intersect — this intersection property is a direct algebraic consequence of the square-root formula and is a standard diagnostic check when validating an EOQ calculation.

### Sensitivity of EOQ

**Key Points**

- EOQ is relatively insensitive to estimation error because it is governed by a square root: doubling $D$ or $S$ only increases $Q^*$ by a factor of $\sqrt{2} \approx 1.41$, not 2.
- Total cost near $Q^*$ is flat (a shallow U), so ordering somewhat more or less than $Q^*$ has a small cost penalty — this is a well-documented robustness property of the model, not a claim specific to any implementation.
- This robustness is often used to justify rounding $Q^*$ to convenient lot sizes (pallet quantities, carton multiples) without materially increasing cost.

### EOQ with Quantity Discounts (Price-Break Model)

When suppliers offer lower unit prices $C_i$ at quantity breakpoints $Q_i$, the holding cost becomes price-dependent ($H = iC_i$), so each price tier has its own candidate EOQ.

**Algorithm:**

1. For each price tier $i$ (from lowest price to highest), compute $Q_i^* = \sqrt{2DS / (iC_i)}$.
2. If $Q_i^*$ falls within that tier's valid quantity range, it is feasible; if $Q_i^*$ is below the tier's minimum quantity, use the tier's minimum quantity as the candidate instead.
3. Compute total cost (including purchase cost $DC_i$) for each candidate: $TC_i = DC_i + \frac{D}{Q_i}S + \frac{Q_i}{2}iC_i$.
4. Select the quantity with the lowest total cost across all tiers.

**Example**

| Tier | Quantity Range | Unit Price ($C$) |
| --- | --- | --- |
| 1 | 1–499 | $10.00 |
| 2 | 500–999 | $9.50 |
| 3 | 1000+ | $9.00 |

With $D = 12{,}000$, $S = 45$, $i = 0.20$:

- Tier 3: $Q^* = \sqrt{2 \times 12{,}000 \times 45 / (0.20 \times 9.00)} = \sqrt{600} \approx 775$. Since 775 < 1000 (tier minimum), use $Q = 1000$.
- Tier 2: $Q^* = \sqrt{2 \times 12{,}000 \times 45 / (0.20 \times 9.50)} \approx 754$. Feasible (within 500–999).
- Tier 1: $Q^* = \sqrt{2 \times 12{,}000 \times 45 / (0.20 \times 10.00)} \approx 735$. Infeasible (exceeds 499), so use $Q = 499$.

Compute $TC$ for $Q=1000$ at $9.00, $Q=754$ at $9.50, and $Q=499$ at $10.00; the lowest total cost wins. Lower unit price tiers frequently dominate even with higher holding cost, because the purchase cost term ($DC$) usually outweighs the marginal holding cost difference.

### Economic Production Quantity (EPQ / EPQ Variant)

**Key Points**

- EPQ (also called the Production Order Quantity model) relaxes the instantaneous-replenishment assumption: inventory is produced/received at a finite rate $p$ while simultaneously being consumed at rate $d$, where $p > d$.
- This applies to Make-or-Buy analysis when the "make" option is chosen and internal production replaces external ordering.

$$Q^*_{EPQ} = \sqrt{\frac{2DS}{H}} \times \sqrt{\frac{p}{p-d}}$$

The $\sqrt{p/(p-d)}$ factor is always $\geq 1$, so EPQ order/run quantities are always greater than or equal to the standard EOQ, reflecting that inventory builds up more slowly during a production run than an instant order arrival, requiring a larger batch to amortize setup cost.

Maximum inventory level (since stock isn't instantly replenished to $Q$):

$$I_{max} = Q^*_{EPQ}\left(1 - \frac{d}{p}\right)$$

### EOQ with Backorders (Planned Shortage Model)

**Key Points**

- This variant permits deliberate stockouts when backorder cost $B$ per unit per year is lower than holding cost, trading customer wait time for reduced carrying cost.
- Introduces a shortage fraction that splits each cycle into an in-stock period and a backorder period.

$$Q^* = \sqrt{\frac{2DS}{H}} \times \sqrt{\frac{H+B}{B}}$$



$$S_{max} = Q^* \times \frac{B}{H+B}$$

Where $S_{max}$ is the maximum backorder level reached before the next replenishment arrives. As $B \to \infty$ (backorders become prohibitively costly), the model converges to the classic EOQ formula, which is a useful sanity check when validating the formula.

### EOQ with Reorder Point and Safety Stock (Stochastic Extension)

**Key Points**

- Classic EOQ determines *how much* to order; the Reorder Point (ROP) determines *when* to order, becoming necessary once lead time and demand variability are introduced.
- This bridges deterministic EOQ into (s, Q) continuous-review inventory policies used in real supply chains.

$$ROP = d_L \times L + Z \times \sigma_L$$

Where $d_L$ is average demand during lead time, $L$ is lead time, $Z$ is the service-level factor (from the standard normal distribution), and $\sigma_L$ is the standard deviation of demand during lead time. The term $Z \times \sigma_L$ is the safety stock — a buffer sized to the desired service level. [Inference] The choice of $Z$ value (e.g., 1.65 for ~95% service level) reflects a business risk tolerance decision rather than a purely mathematical optimum, since it trades stockout risk against holding cost.

### EOQ Decision Flow in Make-or-Buy Context

```mermaid
flowchart TD
    A[Make-or-Buy Decision: BUY selected] --> B{Demand and lead time known and stable?}
    B -->|Yes, deterministic| C[Apply Classic EOQ]
    B -->|No, variable demand/lead time| D[Apply EOQ + ROP + Safety Stock]
    C --> E{Supplier offers quantity discounts?}
    E -->|Yes| F[Apply Price-Break EOQ Model]
    E -->|No| G[Use Q* directly]
    A2[Make-or-Buy Decision: MAKE selected] --> H{Finite production rate vs demand rate?}
    H -->|p greater than d| I[Apply EPQ Model]
    F --> J[Compare Total Cost across tiers]
    G --> K[Set Order Policy]
    I --> K
    J --> K
    D --> K
```

### Integration with TCO

**Key Points**

- EOQ's holding cost parameter $H$ should be derived from the full TCO holding cost rate, not just physical storage — it typically bundles capital cost of tied-up cash, insurance, taxes, shrinkage/obsolescence, and warehousing overhead.
- EOQ's ordering cost parameter $S$ should reflect the fully loaded procurement transaction cost (PO processing, receiving/inspection labor, supplier communication overhead) — understating $S$ artificially biases $Q^*$ downward and inflates true order frequency and administrative burden.
- Because EOQ outputs (order frequency, average inventory, total variable cost) feed directly into the "buy" side of a Make-or-Buy comparison, errors in $H$ or $S$ propagate into the overall TCO comparison; sensitivity analysis on these parameters is standard practice before finalizing a sourcing decision.

**Conclusion**

EOQ and its variants provide the quantitative bridge between a strategic Make-or-Buy decision and its operational execution: classic EOQ optimizes discrete ordering, EPQ adapts the model for internal production, price-break EOQ incorporates supplier discount structures, the backorder variant allows planned shortages, and the ROP/safety-stock extension makes the model usable under demand and lead-time uncertainty. Each variant's holding and ordering cost inputs should trace back to the same fully loaded cost figures used in the broader TCO model to keep the sourcing decision internally consistent.

**Related Topics**

- Reorder Point (ROP) and Continuous Review (s, Q) Systems
- Periodic Review Inventory Policies (s, S)
- Safety Stock Optimization Under Service-Level Constraints
- Total Holding Cost Rate Derivation for TCO Models
- Supplier Quantity Discount Negotiation and Price-Break Structuring
- ABC/XYZ Inventory Classification for Differentiated Ordering Policies
- Landed Cost Components Feeding into Holding Cost ($H$)
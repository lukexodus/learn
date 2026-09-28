## Volume Discounts and Price Break Analysis

### Overview

Volume Discounts and Price Break Analysis is the evaluation technique used to determine the optimal purchase quantity when a supplier offers tiered pricing structures — where the unit price decreases as order quantity crosses specific thresholds. This analysis balances the per-unit savings from purchasing at a higher discount tier against the additional costs of carrying larger inventory, tying up working capital, and bearing increased obsolescence or storage risk. It extends the Total Cost Approach to Purchasing by explicitly modeling the trade-off between unit price and inventory-related total cost.

### Core Concept: The Price Break Structure

A supplier's tiered pricing schedule (also called a price break schedule) typically takes the form:

| Order Quantity Range | Unit Price |
| --- | --- |
| 1 – 499 units | $10.00 |
| 500 – 999 units | $9.20 |
| 1,000 – 2,499 units | $8.50 |
| 2,500+ units | $7.90 |

**Key Points**

- Each threshold ("price break") represents a quantity at which the unit price drops to a new, lower tier.
- Ordering just below a threshold forfeits the discount available by ordering slightly more, which is a common inefficiency price break analysis is designed to catch.
- The lowest unit price is not necessarily the lowest *total* cost once inventory carrying costs are factored in — this is the central analytical tension addressed by this technique.

### The Trade-off: Unit Price Savings vs. Inventory Carrying Cost

Purchasing at a higher-quantity discount tier reduces per-unit price but increases:

- **Inventory carrying cost**: the cost of capital tied up in unsold/unused stock, storage space, insurance, and obsolescence risk
- **Cash flow impact**: larger upfront capital outlay
- **Obsolescence/spoilage risk**: particularly relevant for perishable goods, fast-evolving technology components, or items subject to specification changes

This trade-off is most rigorously modeled using an extension of the classic **Economic Order Quantity (EOQ)** framework adapted to account for quantity discounts.

### Economic Order Quantity with Price Breaks

#### Base EOQ Formula (No Discounts)

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Where:

- $D$ = annual demand (units)
- $S$ = fixed cost per order (ordering/setup cost)
- $H$ = annual holding/carrying cost per unit

#### Total Annual Cost Formula (Incorporating Price)

To compare across price break tiers, the total annual cost function must include purchase cost, ordering cost, and holding cost:

$$TC(Q) = \frac{D}{Q} \times S + \frac{Q}{2} \times H + D \times P$$

Where:

- $Q$ = order quantity
- $P$ = unit price applicable at quantity $Q$
- $\frac{D}{Q} \times S$ = annual ordering cost
- $\frac{Q}{2} \times H$ = annual holding cost (based on average inventory level)
- $D \times P$ = annual purchase cost

Holding cost $H$ is typically expressed as a percentage of unit price (since capital tied up scales with the value of inventory held):

$$H = i \times P$$

Where $i$ is the annual holding cost rate (e.g., 20-25% of item value per year, covering capital cost, storage, insurance, and obsolescence risk).

### Price Break Analysis Procedure

```mermaid
flowchart TD
    A[Obtain Supplier Price Break Schedule] --> B[Calculate EOQ for Lowest Price Tier First]
    B --> C{Is Calculated EOQ Within That Tier's Quantity Range?}
    C -->|Yes| D[This EOQ is Feasible - Calculate Total Cost]
    C -->|No| E[EOQ Falls Outside Range - Use Tier's Minimum Quantity Instead]
    E --> D
    D --> F[Repeat for Each Price Tier]
    F --> G[Calculate Total Annual Cost for Each Tier's Feasible Quantity]
    G --> H[Compare Total Costs Across All Tiers]
    H --> I[Select Quantity/Tier with Lowest Total Annual Cost]
```

### Worked Example: Price Break Analysis

**Example**

A company has annual demand $D = 6{,}000$ units, ordering cost $S = \$75$ per order, and a holding cost rate $i = 22\%$ of unit price annually. The supplier offers the price break schedule shown above.

**Step 1: Calculate EOQ using the lowest tier's price ($7.90) first**

$$H = 0.22 \times \$7.90 = \$1.738$$



$$EOQ = \sqrt{\frac{2 \times 6{,}000 \times 75}{1.738}} = \sqrt{\frac{900{,}000}{1.738}} = \sqrt{517{,}835} \approx 720$$

Since 720 falls below the 2,500-unit threshold required for the $7.90 price, this EOQ is **not feasible** at the lowest tier — the calculated economic quantity doesn't reach the volume needed to unlock that price. The minimum feasible quantity for this tier (2,500 units) must be used instead when evaluating this tier.

**Step 2: Calculate EOQ using the next tier's price ($8.50)**

$$H = 0.22 \times \$8.50 = \$1.87$$



$$EOQ = \sqrt{\frac{2 \times 6{,}000 \times 75}{1.87}} = \sqrt{\frac{900{,}000}{1.87}} \approx \sqrt{481{,}283} \approx 694$$

694 falls below the 1,000-unit minimum for this tier — again not feasible at this tier's own price point; the tier's minimum (1,000 units) must be used instead.

**Step 3: Calculate EOQ using the $9.20 tier**

$$H = 0.22 \times \$9.20 = \$2.024$$



$$EOQ = \sqrt{\frac{900{,}000}{2.024}} \approx \sqrt{444{,}664} \approx 667$$

667 falls within the 500–999 range for this tier — this EOQ **is feasible**.

**Step 4: Calculate Total Annual Cost for each feasible candidate quantity**

| Tier | Candidate Qty | Unit Price | Annual Purchase Cost | Annual Ordering Cost | Annual Holding Cost | Total Annual Cost |
| --- | --- | --- | --- | --- | --- | --- |
| $9.20 tier | 667 | $9.20 | $55,200 | $674.66 | $674.99 | $56,549.65 |
| $8.50 tier | 1,000 | $8.50 | $51,000 | $450.00 | $935.00 | $52,385.00 |
| $7.90 tier | 2,500 | $7.90 | $47,400 | $180.00 | $2,172.50 | $49,752.50 |

Sample calculation for the $7.90 tier row:

$$C_{purchase} = 6{,}000 \times \$7.90 = \$47{,}400$$



$$C_{ordering} = \frac{6{,}000}{2{,}500} \times \$75 = 2.4 \times \$75 = \$180.00$$



$$C_{holding} = \frac{2{,}500}{2} \times \$1.738 = 1{,}250 \times \$1.738 = \$2{,}172.50$$



$$TC = \$47{,}400 + \$180.00 + \$2{,}172.50 = \$49{,}752.50$$

**Output**

Despite requiring the largest order quantity (2,500 units) and the highest resulting holding cost among the three tiers, ordering at the $7.90 price break tier produces the lowest total annual cost ($49,752.50) — approximately $2,632.50 less than ordering at the $8.50 tier and $6,796.85 less than the $9.20 tier — because the purchase cost savings from the lower unit price outweigh the increased holding cost from carrying more inventory.

### When Higher-Tier Discounts Are NOT Worth Pursuing

The above example illustrates a case where chasing the volume discount pays off, but this is not universal. Price break analysis specifically exists because the opposite conclusion is also common: when holding costs, capital costs, or obsolescence risk are high relative to the discount offered, the lowest-price tier can produce a *higher* total cost than a smaller order at a higher unit price.

**Key Points**

- High holding cost rates (e.g., for items with high obsolescence risk, such as fast-evolving electronics) make large-volume price breaks less attractive, since holding cost scales with both quantity and unit value.
- Items with long shelf life and low storage cost make large-volume discounts more attractive, since the holding cost penalty is comparatively small.
- Cash flow constraints may make a larger upfront purchase infeasible or costly in opportunity-cost terms even when the total annual cost calculation favors it — this is a practical constraint the formula alone does not capture and should be considered alongside the quantitative result.

### Integration with Total Cost of Ownership

Volume discount and price break analysis feeds directly into the acquisition-phase and ongoing-cost components of a full TCO model: the selected order quantity affects not only the immediate purchase cost, but also warehousing/storage costs, working capital requirements, and — for perishable, hazardous, or specification-sensitive goods — the risk of disposal or write-off costs from unused inventory reaching end-of-life before consumption.

### Common Pitfalls

- **Chasing the lowest unit price without total cost analysis**: Ordering at the highest-volume discount tier simply because it has the lowest quoted unit price, without calculating the total annual cost including holding costs, can result in a net loss relative to a smaller order.
- **Ignoring feasibility constraints on EOQ**: Calculating a theoretical EOQ using a tier's price without checking whether that quantity actually falls within the tier's required range produces an invalid comparison — the tier's minimum quantity must be substituted when the unconstrained EOQ falls short.
- **Using a generic holding cost rate**: Applying a single flat holding cost percentage across all product categories, when actual obsolescence and storage risk vary significantly by item type, can materially skew the tier comparison.
- **Ignoring cash flow and storage capacity constraints**: The total-cost-minimizing quantity from the formula may exceed available storage capacity or working capital availability — these practical constraints should be checked before finalizing an order quantity.
- **Static analysis in the face of changing demand**: Price break analysis based on a fixed annual demand estimate can become misleading if actual demand shifts meaningfully during the year, particularly for large-quantity orders with long consumption periods.

**Conclusion**

Volume Discounts and Price Break Analysis provides a quantitative framework for determining whether pursuing a supplier's quantity-based price discount actually minimizes total cost, once inventory carrying cost, ordering cost, and purchase cost are all considered together. By calculating and comparing total annual cost across each feasible price tier — rather than simply selecting the lowest quoted unit price — organizations can make purchase quantity decisions that are genuinely cost-optimal, extending the core Total Cost Approach to Purchasing into the specific context of tiered supplier pricing.

**Related Topics**

- Total Cost Approach to Purchasing
- Economic Order Quantity (EOQ) and Inventory Management
- Total Cost of Acquisition Components
- Working Capital and Cash Flow Impact of Procurement Decisions
- Inventory Carrying Cost and Obsolescence Risk
- Supplier Comparison Using TCO
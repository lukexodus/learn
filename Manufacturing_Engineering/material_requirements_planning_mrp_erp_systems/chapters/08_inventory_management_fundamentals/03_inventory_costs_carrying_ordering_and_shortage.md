## Inventory Costs: Carrying, Ordering, and Shortage

### Overview

Inventory Costs are the three fundamental cost categories that inventory management and MRP planning policy must balance against one another: the cost of holding inventory (carrying cost), the cost of placing replenishment orders (ordering cost), and the cost of not having enough inventory when it is needed (shortage cost). Every planning parameter discussed elsewhere in this course — lot sizing rules, safety stock levels, reorder points — is ultimately an attempt to find the quantity and timing that minimizes the combined total of these three cost categories. Understanding each cost category's components and behavior is prerequisite to understanding why formulas like EOQ and statistical safety stock are structured the way they are.

### The Three Cost Categories and Their Fundamental Trade-off

```mermaid
flowchart TD
    A[Total Inventory-Related Cost] --> B[Carrying Cost]
    A --> C[Ordering/Setup Cost]
    A --> D[Shortage/Stockout Cost]
    B -->|Increases with| E[More Inventory Held]
    C -->|Decreases with| E
    D -->|Decreases with| F[More Safety Stock/Buffer]
    B -->|Increases with| F
```

**Key Points**

- Carrying cost and ordering cost move in opposite directions as batch size changes — larger batches mean fewer orders (lower ordering cost) but more average inventory on hand (higher carrying cost); this opposing relationship is the entire basis of the EOQ trade-off.
- Carrying cost and shortage cost move in opposite directions as safety stock changes — more safety stock means higher carrying cost but lower expected shortage cost; this opposing relationship is the basis of statistical safety stock optimization.
- No single cost category should be minimized in isolation; optimal inventory policy seeks to minimize the **sum** of all relevant costs, which is why lot sizing and safety stock formulas incorporate multiple cost inputs simultaneously rather than optimizing any one dimension alone.

### 1. Carrying Cost (Holding Cost)

**Definition**: Carrying cost is the total cost incurred by holding inventory over a period of time — everything the organization spends or loses simply because inventory sits in storage rather than being converted to cash or used productively elsewhere.

**Components of Carrying Cost**

| Component | Description |
| --- | --- |
| Cost of Capital | Opportunity cost of capital tied up in inventory rather than invested elsewhere or used to reduce debt |
| Storage/Warehousing Cost | Physical space cost: rent, utilities, racking, warehouse labor for storage/retrieval |
| Insurance | Cost to insure inventory against loss, damage, or theft |
| Taxes | Property or inventory taxes assessed based on inventory value in some jurisdictions |
| Obsolescence Risk | Expected loss from inventory becoming unsellable or unusable due to design changes, spoilage, or demand shifts |
| Shrinkage | Loss from theft, damage, or administrative/counting errors |
| Handling Cost | Ongoing cost of moving, counting, and maintaining inventory in storage |

**Key Points**

- Carrying cost is typically expressed as an **annual percentage of inventory value** (a "carrying cost rate"), applied against the average inventory value held over the year, since most of its components (cost of capital, insurance, taxes) scale with the value of inventory held rather than its physical volume alone.
- Commonly cited carrying cost rates in general inventory management practice range broadly depending on industry, cost of capital, and obsolescence risk profile of the specific product category. [Inference: exact carrying cost rate benchmarks vary significantly by industry, capital cost environment, and product category; organizations should calculate their own rate from actual cost components rather than relying on a generic industry average.]

**Formula — Annual Carrying Cost**

$$\text{Annual Carrying Cost} = \bar{I} \times C \times r$$

Where $\bar{I}$ = average inventory quantity, $C$ = unit cost, and $r$ = carrying cost rate (as a decimal percentage of value per year).

**Example**

An item has an average inventory of 250 units, a unit cost of $40, and a carrying cost rate of 22% per year:

$$\text{Annual Carrying Cost} = 250 \times \$40 \times 0.22 = \$2{,}200$$

### 2. Ordering Cost (Setup Cost)

**Definition**: Ordering cost is the fixed cost incurred each time a replenishment order is placed or a production run is initiated — cost that is largely independent of the quantity ordered and instead tied to the act of ordering/setting up itself.

**Components of Ordering Cost (Purchased Items)**

| Component | Description |
| --- | --- |
| Purchase Order Processing | Labor cost of creating, approving, and transmitting a purchase order |
| Receiving and Inspection | Labor cost of receiving, counting, and inspecting incoming material |
| Freight (Fixed Portion) | Fixed shipping charges that don't scale proportionally with order size (e.g., minimum freight charge) |
| Supplier Communication | Cost of coordinating with suppliers on order confirmation, scheduling |

**Components of Setup Cost (Manufactured Items)**

| Component | Description |
| --- | --- |
| Setup Labor | Labor cost of the setup time itself (see Routings and Operations: Setup, Run, Queue, Move, and Wait Times), valued at the applicable labor rate |
| Tooling/Fixture Changeover | Cost associated with tool changes required for a production changeover |
| Lost Production Capacity | Opportunity cost of production capacity consumed by setup rather than value-added output |
| Scrap/Yield Loss at Startup | Material lost during process startup/stabilization after a changeover, common in process industries |

**Key Points**

- Ordering/setup cost is treated as a **fixed cost per order or per batch**, independent of the quantity in that order — this is the defining characteristic distinguishing it from carrying cost, which scales with quantity held over time.
- Because ordering/setup cost is fixed per order, spreading it over larger order quantities reduces the ordering cost *per unit*, which is the fundamental economic logic behind lot sizing (see Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy).

**Formula — Annual Ordering Cost**

$$\text{Annual Ordering Cost} = \frac{D}{Q} \times S$$

Where $D$ = annual demand, $Q$ = order quantity, and $S$ = cost per order.

**Example**

Annual demand is 6,000 units, order quantity is 500 units, and cost per order is $120:

$$\text{Annual Ordering Cost} = \frac{6{,}000}{500} \times \$120 = 12 \times \$120 = \$1{,}440$$

### 3. Shortage Cost (Stockout Cost)

**Definition**: Shortage cost is the cost incurred when demand cannot be met from available inventory — the consequence of insufficient buffer against demand or supply variability.

**Components of Shortage Cost**

| Component | Description |
| --- | --- |
| Lost Sales | Revenue and margin lost from a customer order that cannot be fulfilled and is not backordered |
| Backorder Cost | Administrative cost of managing a backorder, plus any expediting cost to fulfill it as quickly as possible |
| Expediting Cost | Premium freight, overtime labor, or rush production costs incurred to resolve a shortage faster than normal |
| Customer Goodwill/Relationship Cost | Difficult-to-quantify but real long-term cost of reduced customer satisfaction, potential loss of future business |
| Production Disruption Cost | For a component shortage feeding internal production, cost of idle labor/equipment, schedule disruption, and potential expediting of substitute material |
| Contractual Penalty Cost | Explicit penalty clauses in supply agreements for late or incomplete delivery |

**Key Points**

- Shortage cost is generally the **hardest of the three cost categories to quantify precisely**, since components like lost customer goodwill and long-term relationship damage are inherently difficult to measure directly, unlike the relatively concrete, accounting-derived components of carrying and ordering cost.
- Because of this measurement difficulty, many organizations approach the carrying-cost-versus-shortage-cost trade-off indirectly through a **target service level** (e.g., 95% or 98% fill rate) rather than attempting to directly monetize shortage cost — the statistical safety stock formula's $Z$ factor (see Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy) is essentially a proxy for this trade-off, where a higher chosen service level implicitly reflects a judgment that shortage cost is high relative to the carrying cost of additional safety stock.
- Shortage cost differs qualitatively for a component shortage feeding an internal production process versus a finished goods shortage facing an external customer — an internal component shortage can cascade into idle downstream capacity and expediting costs across the entire routing, while a finished goods shortage's cost is more directly tied to sales and customer relationship impact.

### The Combined Trade-off: Total Relevant Cost

**Formula — Total Relevant Annual Cost (Lot Sizing Context)**

$$TC(Q) = \frac{D}{Q}S + \frac{Q}{2}Hr$$

This is the formula minimized by the EOQ calculation (see Types of Inventory and Functions and Purposes of Inventory for related context, and Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy for the EOQ formula itself) — it combines ordering cost (which decreases as $Q$ increases) and carrying cost (which increases as $Q$ increases) into a single total cost function, with the optimal order quantity found at the point where these two opposing cost curves are minimized in combination.

**Example — Total Cost at Different Order Quantities**

| Order Qty ($Q$) | Annual Ordering Cost | Annual Carrying Cost | Total Relevant Cost |
| --- | --- | --- | --- |
| 200 | $3,600 | $880 | $4,480 |
| 500 | $1,440 | $2,200 | $3,640 |
| 949 (EOQ) | $759 | $4,176 | $4,935 |

[Note: this table is illustrative of the general shape of the trade-off relationship; exact minimization requires solving the EOQ formula for the specific cost inputs, and the table values above are constructed for illustrative comparison rather than derived from a single consistent worked scenario across rows.]

### Visualizing the Cost Trade-off (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Carrying vs. Ordering Cost Trade-off (svg_diagram)</text>
<line x1="70" y1="340" x2="650" y2="340" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="340" x2="70" y2="50" stroke="#333" stroke-width="1.5" />
<text x="360" y="375" font-size="12" text-anchor="middle" fill="#333">Order Quantity (Q)</text>
<text x="30" y="195" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 30 195)">Annual Cost ($)</text>
<path d="M 90 60 Q 250 200 630 320" stroke="#4285f4" stroke-width="2.5" fill="none" />
<text x="580" y="300" font-size="11" fill="#4285f4" font-weight="bold">Carrying Cost</text>
<path d="M 90 330 Q 250 200 630 70" stroke="#ea4335" stroke-width="2.5" fill="none" />
<text x="580" y="90" font-size="11" fill="#ea4335" font-weight="bold">Ordering Cost</text>
<path d="M 90 220 Q 250 130 400 155 Q 500 175 630 260" stroke="#34a853" stroke-width="2.5" fill="none" stroke-dasharray="6,3" />
<text x="480" y="150" font-size="11" fill="#34a853" font-weight="bold">Total Cost</text>
<circle cx="360" cy="150" r="4" fill="#1a1a1a" />
<line x1="360" y1="150" x2="360" y2="340" stroke="#888" stroke-width="1" stroke-dasharray="3,3" />
<text x="360" y="358" font-size="10" text-anchor="middle" fill="#555">EOQ (minimum total cost)</text>
</svg>

### How Shortage Cost Is Incorporated Without Direct Monetization

```mermaid
flowchart TD
    A[Difficulty Directly Quantifying Shortage Cost] --> B[Alternative: Target Service Level Approach]
    B --> C[Select Desired Fill Rate / Service Level e.g. 95%]
    C --> D[Convert to Z-Factor via Normal Distribution]
    D --> E[Apply in Statistical Safety Stock Formula]
    E --> F[Resulting Safety Stock Implicitly Balances Carrying Cost vs. Shortage Risk]
```

**Key Points**

- This service-level-based approach sidesteps the need to directly monetize shortage cost by instead asking a more tractable business question: "What percentage of demand are we willing to risk not meeting from stock, given the carrying cost of additional buffer?"
- Some organizations do attempt direct shortage cost monetization for high-value or highly critical items (particularly in MRO/spare parts contexts — see Types of Inventory: Raw Material, WIP, Finished Goods, MRO, Pipeline, and Anticipation — where a stockout of a critical spare part has a clearly quantifiable production downtime cost), applying more sophisticated cost-based safety stock optimization rather than a generic service-level target.

### Common Pitfalls

- **Using a generic industry-average carrying cost rate without validating against actual organizational cost structure**: Applying a rounded, commonly cited carrying cost percentage without calculating the organization's actual cost of capital, storage cost, and obsolescence risk, producing lot sizing recommendations optimized against inaccurate cost assumptions.
- **Treating ordering cost as purely administrative and ignoring setup cost complexity in manufacturing contexts**: Underestimating the true ordering/setup cost for manufactured items by omitting lost capacity and yield loss components, leading to lot sizes that are smaller than economically optimal.
- **Ignoring shortage cost asymmetry between components and finished goods**: Applying the same service level target uniformly across all items regardless of whether a shortage would cascade into internal production disruption (potentially very costly) versus simply delaying a low-priority customer shipment.
- **Carrying cost rate not periodically revalidated**: Using a carrying cost rate set years earlier without adjusting for changes in the cost of capital environment, insurance rates, or warehouse space cost, causing lot sizing economics to drift from actual current cost trade-offs.
- **Treating the three cost categories as independent rather than jointly optimized**: Making lot sizing decisions purely to minimize ordering cost, or safety stock decisions purely to minimize carrying cost, without considering the combined effect on total relevant cost across all three categories.
- **Obsolescence risk underweighted in carrying cost for fast-changing product lines**: Applying a carrying cost rate calibrated for slow-moving, stable items to items with high engineering change frequency or short product lifecycles, understating the true cost of holding excess inventory that may become obsolete before it can be consumed.

### Related Topics

- Types of Inventory: Raw Material, WIP, Finished Goods, MRO, Pipeline, and Anticipation
- Functions and Purposes of Inventory
- Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy
- Standard Cost Roll-Up from the BOM
- Economic Order Quantity (EOQ) and Lot Sizing Techniques
- Inventory Turnover and Days-of-Supply Metrics
- ABC Classification and Cycle Counting
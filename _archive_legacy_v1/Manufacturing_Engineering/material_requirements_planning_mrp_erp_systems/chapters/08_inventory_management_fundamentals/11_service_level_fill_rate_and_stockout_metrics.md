## Service Level, Fill Rate, and Stockout Metrics

### Overview

Service level, fill rate, and stockout metrics form the measurement framework used to define, target, and evaluate inventory availability performance in MRP and ERP systems. While often used loosely and interchangeably in casual conversation, these terms represent statistically distinct concepts with different formulas, different implications for safety stock sizing, and different suitability depending on business context. This topic formalizes these metrics, distinguishes them precisely, and connects them to the safety stock and reorder point calculations developed elsewhere in this chapter.

### Why Precise Definitions Matter

A stated "95% service level" target can mean substantially different required safety stock levels depending on which specific metric is intended. Conflating these metrics is a common source of under- or over-stocking in practice, since the underlying formulas and resulting $z$-values or buffer calculations differ. [Inference]

### Core Service Level Metrics

#### 1. Cycle Service Level (CSL) — Type 1 Service Level

**Definition**: The probability that a stockout does not occur during a single replenishment cycle (i.e., the probability that demand during the lead time does not exceed available inventory before replenishment arrives).

$$CSL = P(\text{Demand during } LT \leq \text{Inventory available at start of } LT)$$

**Measurement approach**: Counted as the percentage of replenishment cycles (order-to-receipt periods) that complete **without any stockout event**, regardless of how large or small that stockout was.

$$CSL = \frac{\text{Number of cycles without a stockout}}{\text{Total number of cycles}}$$

**Key characteristic**: CSL is a **binary, per-cycle** measure—a cycle either had a stockout or it didn't. It does not distinguish between a cycle that stocked out by 1 unit and one that stocked out by 500 units; both count as one "failed" cycle equally.

This is the metric directly connected to the standard normal $z$-value used in the safety stock formula:

$$SS = z \times \sigma_{combined}$$

#### 2. Fill Rate — Type 2 Service Level

**Definition**: The percentage of **units demanded** that are filled immediately from available stock, without backorder or lost sale.

$$\text{Fill Rate} = \frac{\text{Units shipped immediately from stock}}{\text{Total units demanded}} = 1 - \frac{\text{Units short}}{\text{Total units demanded}}$$

**Key characteristic**: Fill rate is a **magnitude-weighted** measure—it accounts for how much of the shortage occurred, not just whether a shortage occurred. A cycle with a 2-unit shortage out of 1,000 units demanded barely dents the fill rate, whereas the same cycle would count identically to a 500-unit shortage under CSL.

**Relationship to CSL**: For the same safety stock level, fill rate is virtually always **numerically higher** than CSL, because most stockout cycles involve only a partial, small shortage relative to total cycle demand rather than a complete depletion. [Inference]

#### 3. Period Service Level

**Definition**: An alternative formulation measuring the percentage of discrete **time periods** (days, weeks) during which no stockout condition existed, rather than per-replenishment-cycle. Useful for continuously reviewed systems or when cycle boundaries are ambiguous (e.g., overlapping orders in a (Q,R) system with short lead times relative to demand). [Inference — less universally standardized than CSL and fill rate]

#### 4. Ready Rate

**Definition**: A related metric, sometimes used interchangeably with fill rate in some contexts but more precisely referring to the probability that stock is available at any given random point in time (as opposed to fill rate's focus on units demanded). Terminology varies across sources and industries. [Unverified — definitions are not fully standardized across the literature]

### Comparison Table: Service Level Metric Types

| Metric | Also Called | Measures | Unit of Analysis | Sensitivity to Shortage Size |
| --- | --- | --- | --- | --- |
| Cycle Service Level (CSL) | Type 1 Service Level | Probability of zero stockout per cycle | Replenishment cycle | Insensitive (binary: stockout or not) |
| Fill Rate | Type 2 Service Level | % of demand units filled immediately | Individual unit demanded | Sensitive (proportional to shortage) |
| Period Service Level | — | % of time periods without stockout | Time period (day/week) | Insensitive (binary per period) |
| Ready Rate | — | Probability stock available at random moment | Point in time | Context-dependent |

### Quantitative Illustration: CSL vs. Fill Rate Divergence

Consider an item with 20 replenishment cycles over a year, average demand per cycle = 500 units:

- 18 cycles: no stockout (demand fully met)
- 2 cycles: stockout occurred, but shortage was only 10 units out of 500 demanded in each

**Cycle Service Level:**

$$CSL = \frac{18}{20} = 90\%$$

**Fill Rate:**

$$\text{Total demand} = 20 \times 500 = 10{,}000 \text{ units}$$



$$\text{Total shortage} = 2 \times 10 = 20 \text{ units}$$



$$\text{Fill Rate} = 1 - \frac{20}{10{,}000} = 1 - 0.002 = 99.8\%$$

**Interpretation**: Despite only a 90% CSL (2 of 20 cycles had some shortfall), the fill rate is 99.8%, because the actual unit-level shortage was tiny relative to total demand. This large numerical gap illustrates why specifying which metric a "service level target" refers to is essential to avoid dramatically over- or under-provisioning safety stock. [Inference — the specific magnitude of divergence depends on the shortage distribution in each case]

### Formula Relationship: Fill Rate from Safety Stock (Normal Distribution)

Fill rate cannot be read directly from a $z$-table like CSL; it requires the **standard normal loss function** $L(z)$, which represents the expected shortfall in standard deviation units.

$$E[\text{Shortage per cycle}] = \sigma_{combined} \times L(z)$$



$$L(z) = \phi(z) - z\left[1 - \Phi(z)\right]$$

Where $\phi(z)$ is the standard normal probability density function and $\Phi(z)$ is the cumulative distribution function.

$$\text{Fill Rate} = 1 - \frac{\sigma_{combined} \times L(z)}{Q}$$

Where $Q$ is the order quantity (since fill rate is expressed relative to units ordered/demanded per cycle, not per unit of safety stock alone).

**Key implication**: Fill rate depends on **both** safety stock (via $z$ and $\sigma_{combined}$) **and** order quantity $Q$—a larger order quantity dilutes the impact of a given absolute shortage, raising fill rate even without changing safety stock. This means fill rate targets cannot be achieved through safety stock adjustment alone; lot size also matters. [Inference]

### Partial L(z) Reference Table (Standard Normal Loss Function)

| z | L(z) |
| --- | --- |
| 0.00 | 0.3989 |
| 0.50 | 0.1978 |
| 1.00 | 0.0833 |
| 1.28 | 0.0475 |
| 1.65 | 0.0206 |
| 2.00 | 0.0085 |
| 2.33 | 0.0035 |

**Usage note**: To hit a target fill rate, the required $z$ (and hence safety stock) is typically found by iterating or interpolating this table alongside the fill rate formula, since $Q$ also enters the equation. Achieving a specified fill rate for a given $Q$ often requires numerical solving rather than a closed-form lookup, which is why ERP demand planning modules generally automate this calculation. [Inference — computational approach varies by system]

### Stockout Metrics

#### Stockout Frequency

$$\text{Stockout Frequency} = \frac{\text{Number of stockout events}}{\text{Total number of order cycles (or time periods)}}$$

Directly related to $(1 - CSL)$ when measured per cycle.

#### Stockout Rate (Units)

$$\text{Stockout Rate} = \frac{\text{Total units short}}{\text{Total units demanded}} = 1 - \text{Fill Rate}$$

#### Days of Stockout

A time-based metric counting the cumulative number of days an item was unavailable (zero on-hand with unmet demand), useful for continuous-demand retail or e-commerce contexts where daily availability matters more than discrete replenishment cycles.

#### Backorder Rate

$$\text{Backorder Rate} = \frac{\text{Orders/units backordered}}{\text{Total orders/units demanded}}$$

Distinguishes stockouts that result in **deferred fulfillment** (backorder, customer waits) from those resulting in **lost sales** (customer cancels or buys elsewhere)—an important distinction because the two have very different cost implications for the stockout cost side of the service level tradeoff.

#### Lost Sales Rate

$$\text{Lost Sales Rate} = \frac{\text{Demand lost due to stockout (not backordered)}}{\text{Total demand}}$$

Particularly relevant in retail/e-commerce contexts where customers rarely wait for backorders and instead purchase from a competitor, making lost sales rate a more direct proxy for revenue impact than fill rate alone. [Inference]

### Diagram: Service Level Metric Relationships

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<title>Service Level Metrics Hierarchy (svg_diagram)</title>
<rect width="700" height="400" fill="#ffffff" />
<rect x="250" y="30" width="200" height="50" rx="6" fill="#3498db" opacity="0.2" stroke="#2980b9" stroke-width="2" />
<text x="350" y="60" font-size="13" text-anchor="middle" fill="#2980b9" font-weight="bold">Inventory Availability</text>
<line x1="350" y1="80" x2="150" y2="140" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="80" x2="550" y2="140" stroke="#333" stroke-width="1.5" />
<rect x="50" y="140" width="200" height="70" rx="6" fill="#27ae60" opacity="0.2" stroke="#1e8449" stroke-width="2" />
<text x="150" y="165" font-size="12" text-anchor="middle" fill="#1e8449" font-weight="bold">Cycle Service Level</text>
<text x="150" y="182" font-size="10" text-anchor="middle" fill="#333">Binary: stockout / no stockout</text>
<text x="150" y="196" font-size="10" text-anchor="middle" fill="#333">per replenishment cycle</text>
<rect x="450" y="140" width="200" height="70" rx="6" fill="#e67e22" opacity="0.2" stroke="#d35400" stroke-width="2" />
<text x="550" y="165" font-size="12" text-anchor="middle" fill="#d35400" font-weight="bold">Fill Rate</text>
<text x="550" y="182" font-size="10" text-anchor="middle" fill="#333">Magnitude-weighted:</text>
<text x="550" y="196" font-size="10" text-anchor="middle" fill="#333">% units filled immediately</text>
<line x1="150" y1="210" x2="150" y2="260" stroke="#333" stroke-width="1.5" />
<line x1="550" y1="210" x2="550" y2="260" stroke="#333" stroke-width="1.5" />
<rect x="50" y="260" width="200" height="55" rx="6" fill="#95a5a6" opacity="0.2" stroke="#7f8c8d" stroke-width="1.5" />
<text x="150" y="282" font-size="11" text-anchor="middle" fill="#555">Uses z-value directly:</text>
<text x="150" y="298" font-size="11" text-anchor="middle" fill="#555">SS = z × σ</text>
<rect x="450" y="260" width="200" height="55" rx="6" fill="#95a5a6" opacity="0.2" stroke="#7f8c8d" stroke-width="1.5" />
<text x="550" y="282" font-size="11" text-anchor="middle" fill="#555">Uses loss function L(z):</text>
<text x="550" y="298" font-size="11" text-anchor="middle" fill="#555">Fill Rate = 1 − σ·L(z)/Q</text>

<text x="350" y="360" font-size="11" text-anchor="middle" fill="#777">For equal safety stock, Fill Rate is typically ≥ CSL numerically</text>

</svg>

### Selecting the Appropriate Metric by Context

| Business Context | Preferred Metric | Rationale |
| --- | --- | --- |
| Manufacturing component availability (MRP) | Cycle Service Level | Any stockout, regardless of size, can halt a production line |
| Retail/e-commerce SKU availability | Fill Rate | Customers care about whether their specific quantity was fulfilled |
| Spare parts / MRO for critical equipment | Cycle Service Level (often very high target) | Any shortage event risks equipment downtime, regardless of magnitude |
| Distribution center order fulfillment | Fill Rate (often line-item or order fill rate variants) | Reflects overall order completeness for customer satisfaction |
| High-value, low-volume A-class items | Cycle Service Level, set high | Cost of any stockout (schedule disruption) outweighs holding cost of extra buffer |

### Order Fill Rate vs. Line Fill Rate vs. Unit Fill Rate

In multi-item order contexts (e.g., a customer order containing several SKUs), fill rate itself has variants:

- **Unit Fill Rate**: Percentage of total units across all lines filled immediately (as defined above)
- **Line Fill Rate**: Percentage of order lines (each representing one SKU) filled completely, regardless of quantity per line
- **Order Fill Rate**: Percentage of entire customer orders shipped complete in a single shipment, with zero lines short (the strictest metric, since one short line fails the entire order)

**Relationship**: Order Fill Rate $\leq$ Line Fill Rate $\leq$ Unit Fill Rate, typically, since order-level completeness requires every line to be complete, which is a more demanding condition than aggregate unit availability. [Inference]

### Implementation in ERP/MRP Systems

#### System Tracking Requirements

- **Order/cycle-level stockout flagging**: Requires the system to log whether each demand event (sales order line, production order component pull) was fully satisfied from available stock at time of demand
- **Backorder vs. lost sale distinction**: Requires order management logic to differentiate a customer accepting a backorder from an outright lost/cancelled sale
- **Historical service level reporting**: Most ERP systems provide standard reports/dashboards for fill rate and stockout frequency by item, product family, or customer segment, though the specific metric definitions and calculation methods used should be verified against system documentation, as terminology is not always standardized across vendors. [Unverified]

#### Setting Targets in Practice

Service level targets are typically set through cross-functional collaboration (sales, operations, finance) balancing:

- Cost of holding additional safety stock (from the target's implied $z$-value)
- Cost of stockouts (lost sales, expediting costs, production downtime, customer relationship damage)
- Strategic importance of the item/customer segment (often tiered via ABC/XYZ classification)

The formal **critical ratio** or **newsvendor** approach can derive an economically optimal service level:

$$CSL^* = \frac{C_u}{C_u + C_o}$$

Where $C_u$ is the underage cost (cost per unit short/stockout) and $C_o$ is the overage cost (cost per unit of excess inventory, i.e., holding cost). This connects service level policy directly to cost minimization rather than an arbitrarily chosen round-number target (e.g., "95%"). [Inference — this is a standard analytical framework, though real-world adoption and precise cost estimation vary]

### Diagram: Metric Selection and Calculation Flow

```mermaid
flowchart TD
    A[Define inventory
    performance target] --> B{Business priority?}
    B -->|Any shortage event
    is costly| C[Use Cycle Service Level CSL]
    B -->|Shortage magnitude
    matters most| D[Use Fill Rate]
    B -->|Multi-line customer
    orders| E{Completeness
    granularity?}

    E -->|Per unit| F[Unit Fill Rate]
    E -->|Per order line| G[Line Fill Rate]
    E -->|Entire order| H[Order Fill Rate
    strictest metric]

    C --> I["Set target CSL,
    derive z, compute SS = z·σ"]
    D --> J["Set target Fill Rate,
    solve for z via loss function L(z)"]
    F --> J
    G --> J
    H --> J
```

### Limitations and Practical Considerations

- **Metric conflation risk**: Using CSL's z-value formula when a fill-rate target was actually intended (or the reverse) produces systematically incorrect safety stock—this is one of the most common practical errors in service level implementation. [Inference]
- **Measurement period sensitivity**: Calculated CSL and fill rate depend heavily on the historical window used; short windows may not capture rare but impactful stockout events, while long windows may obscure recent demand pattern shifts.
- **Normal distribution dependency**: The fill-rate loss-function formula assumes normally distributed lead-time demand; for erratic (Z-class) items, this assumption may not hold, requiring empirical or alternative distributional approaches. [Inference]
- **Aggregation masking**: Order-level and line-level fill rates can mask item-level performance variation—a high aggregate fill rate may still hide chronically poor availability for a specific subset of SKUs.

### Related Topics

- Safety Stock Calculation for Demand and Lead Time Variability
- Reorder Point and Order Point Systems
- ABC Classification and XYZ Analysis
- Demand forecasting and forecast error measurement
- Newsvendor model and critical ratio analysis
- Backorder management and available-to-promise (ATP) logic
- Inventory holding cost components
- Customer order fulfillment KPIs (OTIF — On-Time-In-Full)
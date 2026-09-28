## Customer and Cost to Serve Segmentation

### Overview

Customer and Cost to Serve (CTS) segmentation is a supply chain strategy discipline that classifies customers not merely by revenue or volume, but by the true economic cost of servicing them — encompassing logistics, transactions, inventory carrying, service-level demands, and channel-specific overhead. The objective is to align supply chain design (tiered service models, inventory deployment, transportation modes, and organizational resources) with the actual profitability of each customer segment, rather than applying a uniform "one-size-fits-all" service model across the customer base.

This concept sits at the intersection of managerial cost accounting and supply chain network design, and is foundational to archetype selection (e.g., Efficient, Responsive, Agile, Risk-Hedging chain models) discussed in tiered supply chain strategy frameworks.

### Key Points

- **Revenue is not profitability.** A high-revenue customer can be unprofitable once fulfillment, service, and support costs are allocated; a smaller customer with simple, predictable demand can be highly profitable.
- **Cost to Serve (CTS)** aggregates all supply-chain-attributable costs incurred in servicing a specific customer or segment: order processing, picking/packing, transportation, expediting, returns, inventory holding tied to that customer's demand variability, sales/account support, and deductions/chargebacks.
- Segmentation typically produces a **two-dimensional matrix**: Customer Value (revenue, margin, strategic importance) on one axis, and Cost to Serve on the other.
- The output directly informs **differentiated service policies** — not all customers should receive the same delivery frequency, order minimums, safety stock priority, or account support level.

### The Cost to Serve Framework

#### Cost Components

CTS models typically decompose cost into layered buckets, often built using **Activity-Based Costing (ABC)** rather than traditional volume-based overhead allocation, because standard cost accounting systematically over-costs high-volume/simple customers and under-costs low-volume/complex ones.

| Cost Category | Example Drivers |
| --- | --- |
| Order Management | Order frequency, order entry method (EDI vs. manual), order line count |
| Warehousing/Fulfillment | Pick complexity, packaging requirements, pallet vs. each-picking |
| Transportation | Delivery frequency, distance, load consolidation potential, expedited shipments |
| Inventory Carrying | Dedicated safety stock, demand variability, forecast error attributable to the customer |
| Returns/Reverse Logistics | Return rate, restocking complexity |
| Commercial/Support | Account management time, promotional/deal complexity, deductions and chargebacks |

#### Activity-Based Costing (ABC) vs. Traditional Allocation

Traditional cost systems allocate overhead as a flat percentage of sales or volume. This masks the disproportionate cost burden of "high-touch" customers (frequent small orders, custom packaging, strict delivery windows). ABC instead traces costs to the specific activities consumed by each customer, then assigns activity costs based on actual consumption.

$$CTS_i = \sum_{a=1}^{n} (Activity Rate_a \times Consumption_{a,i})$$

Where $CTS_i$ is the total cost to serve customer $i$, $Activity Rate_a$ is the unit cost of activity $a$ (e.g., cost per order line, cost per delivery stop), and $Consumption_{a,i}$ is the quantity of that activity consumed by customer $i$.

### Segmentation Matrix

The standard output is a **2x2 or 3x3 matrix** plotting Customer Value against Cost to Serve.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 460" font-family="Arial, sans-serif">
<text x="310" y="25" text-anchor="middle" font-size="16" font-weight="bold">Customer Value vs. Cost to Serve Matrix (svg_diagram)</text>

<line x1="100" y1="400" x2="100" y2="60" stroke="#333" stroke-width="2" />
<line x1="100" y1="400" x2="560" y2="400" stroke="#333" stroke-width="2" />


<text x="70" y="230" text-anchor="middle" font-size="13" transform="rotate(-90 70,230)">Customer Value (Revenue/Margin)</text>

<text x="330" y="435" text-anchor="middle" font-size="13">Cost to Serve</text>


<line x1="330" y1="60" x2="330" y2="400" stroke="#ccc" stroke-dasharray="4" />
<line x1="100" y1="230" x2="560" y2="230" stroke="#ccc" stroke-dasharray="4" />

<rect x="100" y="230" width="230" height="170" fill="#e8f5e9" />
<text x="215" y="325" text-anchor="middle" font-size="12" font-weight="bold">Efficient Serve</text>
<text x="215" y="342" text-anchor="middle" font-size="11">Low Value / Low CTS</text>
<text x="215" y="358" text-anchor="middle" font-size="10">Standardize, self-service</text>

<rect x="330" y="230" width="230" height="170" fill="#c8e6c9" />
<text x="445" y="325" text-anchor="middle" font-size="12" font-weight="bold">Star / Core</text>
<text x="445" y="342" text-anchor="middle" font-size="11">High Value / Low CTS</text>
<text x="445" y="358" text-anchor="middle" font-size="10">Protect, prioritize, grow</text>

<rect x="100" y="60" width="230" height="170" fill="#ffcdd2" />
<text x="215" y="140" text-anchor="middle" font-size="12" font-weight="bold">Liability</text>
<text x="215" y="157" text-anchor="middle" font-size="11">Low Value / High CTS</text>
<text x="215" y="173" text-anchor="middle" font-size="10">Re-price, restrict, or exit</text>

<rect x="330" y="60" width="230" height="170" fill="#fff9c4" />
<text x="445" y="140" text-anchor="middle" font-size="12" font-weight="bold">Manage Cost</text>
<text x="445" y="157" text-anchor="middle" font-size="11">High Value / High CTS</text>
<text x="445" y="173" text-anchor="middle" font-size="10">Retain, reduce cost-to-serve</text>
</svg>

#### Quadrant Strategies

- **Star/Core (High Value, Low CTS):** Protect with best service levels; candidates for growth investment; often the archetype-defining segment for an "Efficient" or lean chain design.
- **Manage Cost (High Value, High CTS):** Strategically important but expensive to serve — target for process re-engineering (e.g., order consolidation, scheduled delivery windows, EDI adoption) rather than customer exit.
- **Efficient Serve (Low Value, Low CTS):** Maintain via low-touch, standardized channels (e.g., e-commerce self-service, third-party distributor pass-through).
- **Liability (Low Value, High CTS):** Candidates for service-level reduction, minimum order quantities, price surcharges, or in extreme cases, customer exit/transition to a distributor.

### Segmentation Methodology

#### Step-by-Step Process

1. **Define the cost pool.** Identify all supply-chain-relevant cost categories (see table above) that vary by customer behavior, excluding fixed costs unrelated to service differentiation.
2. **Select activity drivers.** For each cost category, identify a measurable driver (e.g., "cost per delivery stop," "cost per order line," "cost per expedite request").
3. **Calculate activity rates.** Divide total activity cost by total activity volume across all customers to get a per-unit rate.
4. **Trace consumption per customer.** Pull transactional data (WMS, TMS, ERP) on each customer's actual consumption of each activity.
5. **Aggregate CTS per customer/segment.** Sum weighted activity costs to produce a total CTS figure, then compute **CTS as a percentage of revenue** for comparability.
6. **Plot the matrix.** Position customers/segments along Value and CTS axes; apply clustering (e.g., k-means or judgment-based banding) to form discrete segments.
7. **Define differentiated service policies** per segment (delivery frequency, order minimums, safety stock allocation, service-level agreements).
8. **Feed into archetype selection.** Segment characteristics inform whether the overall network should be optimized for Efficiency (cost-dominant segments), Responsiveness (value-dominant, service-sensitive segments), or a hybrid/tiered model.

### Worked Example

**Scenario:** A distributor has two customers with identical annual revenue of $500,000.

| Metric | Customer A | Customer B |
| --- | --- | --- |
| Annual Revenue | $500,000 | $500,000 |
| Order Frequency | 12 orders/year (bulk pallet) | 240 orders/year (small parcel) |
| Avg. Order Lines | 5 | 22 |
| Delivery Requirement | Standard, 5-day window | Next-day, scheduled dock appointment |
| Return Rate | 1% | 9% |
| Estimated Annual CTS | $18,000 (3.6% of revenue) | $142,000 (28.4% of revenue) |

**Analysis:** Despite identical revenue, Customer B consumes roughly 8x the cost to serve due to order frequency, line-item complexity, expedited delivery requirements, and higher returns. Under a flat allocation model, both customers would appear equally profitable; under CTS analysis, Customer A falls in the **Star/Core** quadrant while Customer B falls in the **Manage Cost** or **Liability** quadrant depending on strategic value.

**Action:** The firm might introduce a minimum order quantity or delivery consolidation program for Customer B, or negotiate a service fee that reflects the true cost burden, rather than losing margin silently.

### Segmentation and Tiered Service Design

CTS segmentation directly drives **tiered supply chain structures**, where different segments are served by structurally different networks rather than a single undifferentiated pipeline:

- **Tier 1 (Strategic/Core accounts):** Dedicated inventory pools, premium transportation modes, direct account management — optimized for responsiveness.
- **Tier 2 (Standard accounts):** Shared distribution center service, standard lead times, pooled safety stock — optimized for efficiency.
- **Tier 3 (Low-value/high-cost accounts):** Served via lowest-cost channel (e.g., third-party distributor, will-call, minimum order thresholds), or actively transitioned out of the direct-serve model.

```mermaid
flowchart TD
    A[All Customers] --> B[Activity-Based Costing Engine]
    B --> C[Cost to Serve per Customer]
    A --> D[Customer Value Assessment]
    D --> E[Revenue / Margin / Strategic Fit]
    C --> F[Value vs CTS Matrix]
    E --> F
    F --> G[Tier 1: Core - High Value Low CTS]
    F --> H[Tier 2: Standard - Balanced]
    F --> I[Tier 3: Reprice or Exit - Low Value High CTS]
    G --> J[Dedicated Inventory and Premium Transport]
    H --> K[Pooled DC Service and Standard Lead Times]
    I --> L[MOQ Surcharge or Channel Shift]
```

### Common Pitfalls

- **Using volume-based overhead allocation instead of ABC** — this systematically hides the true cost of complex, low-volume customers.
- **Static segmentation** — CTS profiles shift with demand patterns, product mix, and service changes; segmentation should be refreshed periodically (typically annually or semi-annually).
- **Ignoring strategic value in "Liability" quadrant customers** — some low-value/high-CTS accounts may be new customers with growth potential, or serve a defensive competitive purpose; CTS should inform, not solely dictate, exit decisions.
- **Over-segmentation** — creating too many granular tiers increases operational complexity and can erode the cost savings the segmentation was meant to capture. [Inference — this is a widely cited practical risk in CTS implementations, though the optimal number of tiers is context-dependent and not governed by a universal rule.]

**Related Topics**

- Activity-Based Costing (ABC) in Supply Chain Contexts
- Supply Chain Archetypes: Efficient vs. Responsive vs. Agile Models
- Tiered Inventory Deployment Strategy
- Service Level Agreement (SLA) Design by Customer Tier
- Demand Variability and Safety Stock Allocation
- Customer Profitability Analysis (CPA)
- Distribution Channel Strategy and Disintermediation
## Total Supply Chain Cost and Cost to Serve Metrics


### Overview

Total Supply Chain Cost (TSCC) and Cost to Serve (CTS) are complementary cost-measurement frameworks. TSCC aggregates all supply chain-related costs into a single top-down figure used for benchmarking and trend analysis. CTS disaggregates cost bottom-up by customer, channel, or order, revealing which specific relationships are profitable and which are subsidized by others. Organizations typically use both together: TSCC to track overall efficiency, CTS to guide commercial and service-tier decisions.

### Total Supply Chain Cost (TSCC)

**Definition**

Total Supply Chain Cost is the sum of all costs incurred in planning, sourcing, making, and delivering a product, typically expressed as a percentage of revenue for benchmarking purposes.

$$\text{TSCC \%} = \frac{\text{Total Supply Chain Cost}}{\text{Net Revenue}} \times 100$$

**Component Structure**

TSCC is commonly decomposed following a structure similar to the SCOR (Supply Chain Operations Reference) model's cost categories:

- **Plan costs**: demand planning, S&OP process labor, planning system/software costs
- **Source costs**: procurement labor, purchase price variance overhead, supplier quality management, inbound freight
- **Make/production costs**: direct and indirect manufacturing cost not already captured in COGS-proper (e.g., production planning, scheduling)
- **Deliver costs**: outbound transportation, warehousing, order management, customer service
- **Return costs**: reverse logistics, returns processing, warranty and repair logistics
- **Supply chain finance and IT costs**: SCM system costs, inventory carrying cost (capital, insurance, obsolescence, storage)
- **Overhead**: supply chain management and administrative overhead not directly tied to a single function above

**Inventory Carrying Cost Detail**

Inventory carrying cost, a required TSCC input, is itself a composite:

$$\text{Carrying Cost} = \text{Capital Cost} + \text{Storage Cost} + \text{Service Cost (insurance, taxes)} + \text{Risk Cost (obsolescence, shrinkage, damage)}$$

Expressed as a percentage of average inventory value, this typically ranges from 15–30% annually depending on capital cost of the business and product risk profile. [Inference: the exact percentage is highly business- and capital-structure-specific and should be derived from the company's own cost of capital and loss history rather than assumed from industry averages.]

**Key Points**

- TSCC is most useful as a trend metric over time within the same company, since cost allocation methodologies differ enough across companies that cross-company TSCC% comparisons require caution
- Benchmarking bodies (e.g., APQC, Gartner) publish TSCC% by industry, often in the range of 6–11% of revenue for many manufacturing and distribution sectors, though capital-intensive or high-service industries can be materially higher
- A declining TSCC% alongside stable or improving service levels (fill rate, on-time delivery) indicates genuine efficiency; a declining TSCC% alongside degrading service levels suggests cost-cutting is being achieved by under-investing in service capability

**Example**

A manufacturer reports the following for one fiscal year:

| Category | Cost |
| --- | --- |
| Plan | $2,000,000 |
| Source | $5,000,000 |
| Make (indirect) | $8,000,000 |
| Deliver | $12,000,000 |
| Return | $1,500,000 |
| Inventory Carrying Cost | $6,500,000 |
| **Total Supply Chain Cost** | **$35,000,000** |

With net revenue of $400,000,000:

$$\text{TSCC \%} = \frac{35{,}000{,}000}{400{,}000{,}000} \times 100 = 8.75\%$$

### Cost to Serve (CTS)

**Definition**

Cost to Serve allocates the full set of supply chain and commercial costs down to the level of an individual customer, customer segment, channel, or SKU, revealing true profitability after accounting for service-related cost drivers that a standard gross-margin view ignores.

$$\text{Net Profitability (CTS-adjusted)} = \text{Gross Margin} - \text{Cost to Serve}$$

**Why Standard Costing Understates the Problem**

Traditional costing allocates overhead (freight, warehousing, order processing, customer service) using broad averages (e.g., percentage of revenue or per-unit flat rate). This masks the fact that different customers consume radically different amounts of these resources. A customer who orders small quantities frequently, requires expedited freight, and generates high return rates can be unprofitable even at a healthy gross margin, while this is invisible under standard costing.

**Methodology: Activity-Based Costing (ABC) for CTS**

CTS is typically built using Activity-Based Costing principles:

1. Identify service-relevant activities (order entry, picking, packing, freight, expediting, returns processing, customer service calls, deductions/chargebacks)
2. Determine a cost driver for each activity (e.g., cost per order line, cost per pallet shipped, cost per customer service call)
3. Measure the actual consumption of each activity by customer/segment
4. Allocate cost based on actual consumption rather than a blanket percentage

$$\text{CTS}_{\text{customer}} = \sum_{i=1}^{n} (\text{Activity Rate}_i \times \text{Consumption Quantity}_i)$$

**Example**

Two customers each generate $1,000,000 in annual revenue at the same 30% gross margin ($300,000 gross profit).

| Cost Driver | Customer A | Customer B |
| --- | --- | --- |
| Order lines/year | 500 | 4,000 |
| Cost per order line | $8 | $8 |
| Expedited freight instances | 2 | 45 |
| Cost per expedite | $150 | $150 |
| Returns processed | 5 | 120 |
| Cost per return | $40 | $40 |

$$\text{CTS}_A = (500 \times 8) + (2 \times 150) + (5 \times 40) = 4{,}000 + 300 + 200 = \$4{,}500$$



$$\text{CTS}_B = (4{,}000 \times 8) + (45 \times 150) + (120 \times 40) = 32{,}000 + 6{,}750 + 4{,}800 = \$43{,}500$$

Net profitability:

$$\text{Net Profit}_A = 300{,}000 - 4{,}500 = \$295{,}500 \; (29.55\% \text{ of revenue})$$



$$\text{Net Profit}_B = 300{,}000 - 43{,}500 = \$256{,}500 \; (25.65\% \text{ of revenue})$$

Despite identical gross margin, Customer B is meaningfully less profitable once service-consumption cost is applied, a difference invisible in a standard gross-margin report.

**Key Points**

- CTS analysis commonly produces a "profitability waterfall" or "whale curve," where cumulative profit typically peaks around the top 20–30% of customers/SKUs by profitability and then declines, with a meaningful tail of customers or products that are marginally or actively unprofitable
- CTS is used to inform commercial decisions: minimum order quantities, tiered service levels, surcharges for expedited or small-quantity orders, and selective price increases or customer rationalization
- CTS requires reasonably granular activity-level data (WMS/TMS transaction data, order line detail) to be credible; without it, the analysis reverts to broad allocation and loses its diagnostic value

### The Profitability "Whale Curve" (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360">
<text x="320" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Cumulative Profit vs. Customers Ranked by Profitability (svg_diagram)</text>
<line x1="60" y1="300" x2="600" y2="300" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="300" stroke="#333" stroke-width="1.5" />
<text x="320" y="335" font-size="12" text-anchor="middle" fill="#333">Customers Ranked from Most to Least Profitable</text>
<text x="25" y="180" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 25 180)">Cumulative Profit ($)</text>
<line x1="60" y1="180" x2="600" y2="180" stroke="#999" stroke-width="1" stroke-dasharray="4,4" />
<text x="605" y="184" font-size="10" fill="#666">100% of Actual Profit</text>
<path d="M 60 300 C 150 120, 220 65, 300 60 C 380 65, 430 90, 480 150 C 530 210, 570 260, 600 290" fill="none" stroke="#0066cc" stroke-width="3" />
<circle cx="300" cy="60" r="4" fill="#0066cc" />
<text x="300" y="45" font-size="11" text-anchor="middle" fill="#0066cc">Peak profit (~20-30% of customers)</text>
<circle cx="600" cy="290" r="4" fill="#cc0000" />
<text x="560" y="315" font-size="11" text-anchor="middle" fill="#cc0000">Unprofitable tail</text>
</svg>

### Relationship Between TSCC and CTS

```mermaid
flowchart TD
    A["Total Supply Chain Cost
    (Aggregate, % of Revenue)"] --> B["Decomposed by Function
    Plan / Source / Make / Deliver / Return"]
    B --> C["Activity-Based Costing
    Activity Rates x Consumption"]
    C --> D["Cost to Serve
    (Per Customer / Segment / SKU)"]
    D --> E["Profitability Waterfall / Whale Curve"]
    E --> F["Commercial Actions:
    Pricing, MOQs, Service Tiers,
    Customer Rationalization"]
```

### Tiered Supply Chain Considerations

- **Cost visibility degrades with tier distance**: TSCC is straightforward to compute for a focal company's own operations but becomes progressively harder to assess across Tier 1, Tier 2, and Tier 3 suppliers, since each upstream tier's cost structure is typically opaque to the buyer. Multi-tier cost transparency programs (open-book costing, should-cost modeling) are often used to approximate this.
- **CTS interacts with channel structure in multi-tier distribution**: When products pass through distributors or agents before reaching end customers, cost-to-serve must be calculated at each tier boundary, since a distributor's CTS to its own customers is distinct from (and layered on top of) the manufacturer's CTS to that distributor.
- **Should-cost modeling as an upstream analog**: Should-cost modeling (estimating what a Tier 1 or Tier 2 supplier's part should cost based on raw material, labor, and overhead assumptions) serves a similar diagnostic function to CTS but is applied upstream in procurement negotiations rather than downstream in customer profitability analysis.
- **Risk of cost-shifting across tiers**: A focal company can improve its own TSCC by shifting activities (e.g., inventory holding, quality inspection, packaging) onto suppliers or distributors. This can appear as an efficiency gain in the focal company's TSCC while simply relocating, not eliminating, the underlying cost within the network. [Inference: whether this represents genuine network-level efficiency or pure cost-shifting depends on whether the receiving tier is actually better positioned to perform the activity at lower cost.]

### Common Pitfalls

- Allocating overhead costs using revenue-based averages in a CTS model, which reproduces the same masking effect CTS is meant to solve
- Treating TSCC% as directly comparable across companies without normalizing for differences in vertical integration (a company that outsources manufacturing will show a different cost profile than one that does not, independent of actual efficiency)
- Building a CTS model once and never refreshing activity rates, leading to stale allocations that no longer reflect current operating costs
- Using CTS results to immediately terminate "unprofitable" customer relationships without first exploring service-model or pricing changes that could restore profitability

**Related Topics**

- Activity-Based Costing (ABC) methodology in supply chain finance
- SCOR model cost categories and benchmarking
- Should-cost modeling for supplier negotiations
- Customer profitability segmentation and tiered service models
- Total Cost of Ownership (TCO) in sourcing decisions
- Open-book costing and multi-tier cost transparency programs
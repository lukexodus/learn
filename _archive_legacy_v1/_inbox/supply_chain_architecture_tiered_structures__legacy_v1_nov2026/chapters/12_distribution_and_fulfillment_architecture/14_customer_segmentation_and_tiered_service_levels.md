## Customer Segmentation and Tiered Service Levels


### Overview

A industrial distributor serves 10,000 customers from a national network. Roughly 200 of them are large accounts whose production lines stop if a part is late. Several thousand are small buyers who order a few low-margin lines at a time. The distributor can offer everyone the same service, such as 98% availability and next-day delivery, or it can offer different service to different customers. A uniform offer is either too expensive, because it over-serves small accounts, or too weak, because it under-protects the critical ones.

**Customer segmentation** groups customers by shared characteristics, such as value, ordering behavior, and service needs. **Tiered service levels** attach a defined bundle of fulfillment commitments (availability, speed, reliability, flexibility, extra services) to each segment. Together they let a distribution network decide where to hold inventory, which orders get priority, which transport modes are used, and what each level of service costs and is worth.

**Key Points**

- Segmentation decides **who** gets which service. Tiered service levels define **what** each tier receives.
- Service has a cost, and the cost of availability rises steeply as targets approach 100%, so differentiation is an economic decision.
- Tiers are only credible when they are backed by inventory positioning, allocation rules, transport lanes, systems, pricing, and measurement.
- Segmentation is not permanent. Customers migrate between tiers as their value, behavior, and needs change.

---

### Prerequisites

We need these five ideas first, because every tiering decision combines a customer value view with a service cost view.

| Prerequisite | Why we need it first | Concise refresher |
| --- | --- | --- |
| **Service level metrics** | Tiers are defined by measurable commitments. | *Fill rate* is the fraction of requested units supplied from stock. *Cycle service level* is the probability of no stockout in a replenishment cycle. *OTIF (on time, in full)* is the share of orders delivered on time with all quantities. |
| **Cost-to-serve** | Customer value depends on profit after servicing costs, not on revenue alone. | Cost-to-serve is the total cost of handling a customer's orders, including order entry, picking, packing, transport, returns, and service effort. |
| **Pareto (ABC) analysis** | It is the standard first cut for ranking customers or items. | A small share of customers usually accounts for a large share of revenue. ABC classes rank them by cumulative contribution. |
| **Safety stock** | Higher service targets require more buffer stock. | Safety stock is $SS = z\,\sigma_L$, where $z$ is the standard normal quantile for the service target and $\sigma_L$ is the standard deviation of demand during replenishment lead time. |
| **Echelon structure** | Tiers determine which stocking layer serves which customers. | An echelon is a stage in the stocking hierarchy, such as a central warehouse, regional warehouse, or local branch. |

**Checkpoint (answer before continuing)**

1. Customer X buys $2M a year and customer Y buys $1M. Why might Y still be the more valuable customer?
2. If the service target rises from 95% to 99%, will safety stock rise by 4%? Explain.

Both questions are answered in later sections.

---

### Segmentation Bases

#### Common Bases

| Basis | Example Variables | What It Reveals |
| --- | --- | --- |
| **Value** | Revenue, gross margin, net profit after cost-to-serve, customer lifetime value (CLV) | Economic contribution |
| **Ordering behavior** | Order frequency, lines per order, order size, demand variability, order channel (EDI, API, web, phone) | Operational cost drivers |
| **Service needs** | Required lead time, delivery window, labeling, kitting, vendor-managed inventory (VMI), returns policy | What the customer actually values |
| **Strategic fit** | Growth potential, brand position, contract length, willingness to share forecasts | Future importance beyond current revenue |
| **Channel position** | Distributor, dealer, key account, end consumer | Role in a multi-tier channel |
| **Geography and density** | Location, drop density, distance from stocking points | Transport cost and reachability |

A single basis rarely suffices. A high-revenue customer with erratic orders, costly special handling, and low margin may be less profitable than a modest, predictable one.

#### Segmentation Methods

- **ABC (Pareto) classification:** rank customers by revenue or margin and assign classes by cumulative share. A typical convention sets class A until about 80% of the total, class B to about 95%, and class C for the rest. Thresholds are a design choice.
- **XYZ classification:** rank by demand variability (X stable, Y moderate, Z erratic). Combined with ABC, it separates high-value predictable customers from high-value erratic ones.
- **RFM (Recency, Frequency, Monetary):** scores each customer on how recently they bought, how often, and how much.
- **Cost-to-serve analysis:** uses activity-based costing to assign handling, transport, and service costs to individual customers.
- **Weighted scorecard:** combines several criteria with weights, $S_i = \sum_k w_k s_{ik}$.
- **Cluster analysis (for example k-means):** groups customers by similarity across standardized features by minimizing $\sum_{k}\sum_{x \in C_k}\lVert x - \mu_k \rVert^2$. Results are sensitive to feature scaling and to the chosen number of clusters, so segments should be validated for operational meaning before adoption.

**Example: Weighted Scorecard**

Weights: profitability 0.4, strategic fit 0.3, growth 0.2, collaboration (such as forecast sharing) 0.1. Scores are on a 1-5 scale.

- Customer P: scores 5, 4, 3, 5, giving $0.4(5) + 0.3(4) + 0.2(3) + 0.1(5) = 4.3$.
- Customer Q: scores 2, 3, 5, 1, giving $0.4(2) + 0.3(3) + 0.2(5) + 0.1(1) = 2.8$.

With thresholds of 4.0 or above for Strategic, 3.0 to 3.99 for Preferred, 2.0 to 2.99 for Standard, and under 2.0 for Self-service, P is Strategic and Q is Standard.

---

### Cost-to-Serve and Customer Profitability

#### Cost-to-Serve Components

| Component | Cost Driver |
| --- | --- |
| Order handling | Number of orders, manual versus electronic entry |
| Picking and packing | Lines per order, special packaging |
| Transport | Distance, drop size, delivery frequency, expedite share |
| Inventory holding | Dedicated or reserved stock, safety stock for the customer's service level |
| Returns and claims | Return rate, inspection effort |
| Customer service and credit | Contact volume, collections effort, payment terms |
| Special services | Kitting, labeling, VMI replenishment, consignment |

**Example: A Small Order That Loses Money**

Cost to serve one order: order entry $4.00, picking 6 lines at $0.80 each ($4.80), packing $2.00, transport $18.00, allocated returns $1.50, customer service $3.00, for a total of $33.30.

- A $150 order at a 22\% gross margin yields $33.00 of margin, so the order loses $0.30.
- Break-even order value is $MOV^{*} = \frac{CTS}{m} = \frac{33.30}{0.22} \approx \$151.36$, so a minimum order value of about $152 (or a handling fee) removes this loss. This treats cost-to-serve per order as fixed, which is an approximation, because picking cost varies with line count.

#### The Whale Curve

A **whale curve** (or cumulative profit curve) ranks customers from most to least profitable and plots cumulative profit as a percentage of total profit. When some customers are unprofitable after cost-to-serve, the curve peaks above 100% and then falls back to 100%, showing profit given away by the least profitable customers.

```python
customers = [  # name, revenue ($K), gross margin \%, cost-to-serve ($K)
    ("A", 5000, 0.24, 350), ("B", 3200, 0.22, 280), ("C", 2000, 0.25, 220),
    ("D", 1500, 0.20, 190), ("E", 1000, 0.18, 160), ("F", 600, 0.20, 150),
    ("G", 400, 0.22, 140),  ("H", 300, 0.15, 130),
]

total_rev = sum(r for _, r, _, _ in customers)

# Net profit after cost-to-serve
rows = [(n, r, r * gm - cts) for n, r, gm, cts in customers]
total_net = sum(net for _, _, net in rows)

# ABC class by revenue (class set by cumulative revenue BEFORE adding the customer)
abc = {}
cum = 0.0
for n, r, _ in sorted(rows, key=lambda x: -x[1]):
    share_before = cum / total_rev
    abc[n] = "A" if share_before < 0.80 else ("B" if share_before < 0.95 else "C")
    cum += r

# Whale curve: cumulative net profit, customers sorted by net profit (descending)
print("cust  rev_cum%  net_$K  cumNet_%total  ABC")
cum_rev = cum_net = 0.0
for n, r, net in sorted(rows, key=lambda x: -x[2]):
    cum_rev += r
    cum_net += net
    print(f"{n:<5} {100*cum_rev/total_rev:7.1f}  {net:7.1f}  {100*cum_net/total_net:12.1f}  {abc[n]}")
```

**Output**



```
cust  rev_cum%  net_$K  cumNet_%total  ABC
A        35.7    850.0          56.0  A
B        58.6    424.0          84.0  A
C        72.9    280.0         102.4  A
D        83.6    110.0         109.7  A
E        90.7     20.0         111.0  B
F        95.0    -30.0         109.0  B
G        97.9    -52.0         105.6  C
H       100.0    -85.0         100.0  C
```

**Interpretation:** the curve peaks at 111% after customer E. Customers F, G, and H have positive gross margin but negative net profit after cost-to-serve, so serving them as currently configured removes about 11% of the profit earned by the rest. Possible responses include a lower-cost service tier, minimum order values, delivery-day consolidation, or price changes. Dropping the customers entirely is only one option, and it ignores fixed costs that do not disappear.

---

### Designing Service Tiers

#### Dimensions of Service

| Dimension | Example Levers |
| --- | --- |
| **Availability** | Target fill rate or in-stock probability, backorder policy, reserved stock |
| **Speed** | Order cut-off time, order-to-delivery lead time, delivery frequency |
| **Reliability** | OTIF target, width of delivery window, lead-time variability |
| **Flexibility** | Order-change window, minimum order quantity, rush-order options |
| **Value-added services** | Kitting, labeling, pre-ticketing, VMI, consignment, cross-docking, drop-ship |
| **Information** | EDI or API integration, advance ship notices, order tracking portal |
| **Post-sale** | Returns handling, claims turnaround, warranty support |
| **Commercial terms** | Freight terms, free-shipping thresholds, expedite fees |

#### Illustrative Tier Menu

These values are illustrative design examples and not industry benchmarks.

| Tier | Typical Customers | Availability Target | Delivery Commitment | Extras |
| --- | --- | --- | --- | --- |
| **Strategic** | Largest or most critical accounts | Highest, from protected stock | Same-day or next-morning, narrow window | Named contact, VMI or consignment, EDI/API, expedite included |
| **Preferred** | Mid-size recurring accounts | High, from shared stock with priority | Next-day, scheduled window | Order tracking, standard returns |
| **Standard** | Occasional or smaller accounts | Moderate | Scheduled route, 2-3 days | Web ordering |
| **Self-service** | Long tail, low-margin accounts | Best effort | Consolidated delivery days | Minimum order value, paid expedite |

[Inference] Three to five tiers is a common range in practice. More tiers raise operational complexity and the risk of misassigning orders, while fewer may fail to separate genuinely different needs. The right number depends on the business.

#### Service Cost Grows Steeply with the Target

The link between a service target and inventory is the safety stock formula $SS = z\,\sigma_L$. When demand and lead time both vary, the lead-time demand deviation is:

$$\sigma_L = \sqrt{L\,\sigma_d^2 + d^2\,\sigma_{LT}^2}$$

where $L$ is mean lead time, $\sigma_d$ the standard deviation of demand per period, $d$ the mean demand per period, and $\sigma_{LT}$ the standard deviation of lead time.

**Example**

Let $\sigma_L = 100$ units.

| Cycle Service Level | $z$ | Safety Stock (units) | Relative to 95% |
| --- | --- | --- | --- |
| 90% | 1.282 | 128.2 | 0.78× |
| 95% | 1.645 | 164.5 | 1.00× |
| 99% | 2.326 | 232.6 | 1.41× |
| 99.9% | 3.090 | 309.0 | 1.88× |

Raising the target from 95% to 99% adds about 41% to safety stock, not 4%. The last few points of service are the most expensive.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="100%" role="img" aria-labelledby="svgt svgd">
<title id="svgt">Safety Stock Versus Service Level (svg_diagram)</title>
<desc id="svgd">Relative safety stock rises steeply as the cycle service level approaches 100 percent, with three example tiers marked.</desc>
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Safety Stock Versus Service Level (svg_diagram)</text>
<line x1="80" y1="320" x2="720" y2="320" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="320" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="324" x2="80" y2="320" stroke="currentColor" stroke-width="1.5" />
<text x="80" y="340" text-anchor="middle" font-size="11" fill="currentColor">85%</text>
<line x1="293.3" y1="320" x2="293.3" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="293.3" y="340" text-anchor="middle" font-size="11" fill="currentColor">90%</text>
<line x1="506.7" y1="320" x2="506.7" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="506.7" y="340" text-anchor="middle" font-size="11" fill="currentColor">95%</text>
<line x1="677.3" y1="320" x2="677.3" y2="325" stroke="currentColor" stroke-width="1.5" />
<text x="677.3" y="340" text-anchor="middle" font-size="11" fill="currentColor">99%</text>
<line x1="75" y1="302.7" x2="80" y2="302.7" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="306" text-anchor="end" font-size="11" fill="currentColor">0.6×</text>
<line x1="75" y1="233.3" x2="80" y2="233.3" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="237" text-anchor="end" font-size="11" fill="currentColor">1.0×</text>
<line x1="75" y1="164" x2="80" y2="164" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="168" text-anchor="end" font-size="11" fill="currentColor">1.4×</text>
<line x1="75" y1="94.7" x2="80" y2="94.7" stroke="currentColor" stroke-width="1.5" />
<text x="70" y="98" text-anchor="end" font-size="11" fill="currentColor">1.8×</text>
<polyline points="80,297.4 186.7,285.4 293.3,271.6 400,255 506.7,233.3 592,208.5 613.3,200.1 634.7,190.2 677.3,161.5 698.7,135.2 715.7,81" fill="none" stroke="currentColor" stroke-width="2.5" />
<circle cx="293.3" cy="271.6" r="5" fill="currentColor" />
<text x="293.3" y="254" text-anchor="middle" font-size="12" fill="currentColor">Standard: 90% = 0.78×</text>
<circle cx="506.7" cy="233.3" r="5" fill="currentColor" />
<text x="506.7" y="215" text-anchor="middle" font-size="12" fill="currentColor">Preferred: 95% = 1.00×</text>
<circle cx="677.3" cy="161.5" r="5" fill="currentColor" />
<text x="690" y="143" text-anchor="end" font-size="12" fill="currentColor">Strategic: 99% = 1.41×</text>
<text x="400" y="365" text-anchor="middle" font-size="12" fill="currentColor">Cycle service level (probability of no stockout per replenishment cycle)</text>
<text x="22" y="190" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 190)">Safety stock relative to 95% target</text>
</svg>

#### Cycle Service Level Versus Fill Rate

Service commitments must name their metric precisely, because **cycle service level** and **fill rate** are different quantities. For a continuous-review $(Q,R)$ policy with normally distributed lead-time demand and order quantity $Q$, the fill rate is:

$$\beta = 1 - \frac{\sigma_L\,G(z)}{Q}, \qquad G(z) = \varphi(z) - z\,[1 - \Phi(z)]$$

where $\varphi$ and $\Phi$ are the standard normal density and cumulative distribution, and $G(z)$ is the standard normal loss function.

**Example**

With $\sigma_L = 100$ and $Q = 500$:

| Cycle Service Level | Fill Rate |
| --- | --- |
| 90% | 99.05% |
| 95% | 99.58% |
| 99% | 99.93% |

A "95% service level" can therefore mean a 95% chance of avoiding a stockout in a cycle or a 99.6% fill rate, which are very different promises. Contracts should define the metric, the measurement period, and the unit of measure (units, lines, or orders).

---

### Allocating Scarce Stock Across Tiers

#### Shared Pool With Reserved Stock

Dedicating separate stock to each tier loses the pooling benefit. Under the standard assumptions (independent, similar demand, normal approximation), total safety stock grows with the square root of the number of separate pools, so $n$ dedicated pools need about $\sqrt{n}$ times the safety stock of one combined pool. A common alternative is a **shared pool with a reservation rule**: all tiers draw from the same stock, but lower-priority demand is served only while on-hand stock exceeds a protected amount.

#### Littlewood's Rule for Two Tiers

Suppose higher-tier demand $D_1$ yields margin $m_1$ per unit, lower-tier demand yields $m_2$ with $m_2 < m_1$, and lower-tier orders arrive first. The amount $y_1$ to protect for the higher tier satisfies:

$$P(D_1 > y_1) = \frac{m_2}{m_1}$$

**Example**

Higher-tier margin is $12 per unit and lower-tier margin is $8. Higher-tier demand over the period is normal with mean 100 and standard deviation 20.

- $P(D_1 > y_1) = 8/12 = 0.667$, so $\Phi(z) = 0.333$ and $z \approx -0.431$.
- $y_1 = 100 + 20(-0.431) \approx 91.4$, so about 91 units are protected for the higher tier.

**Assumptions and limits:** a single replenishment cycle, no backordering, and sequential arrival of low-tier demand before high-tier demand. Real policies are often more complex, and results should be validated by simulation before use. Many companies also apply a customer priority that depends on contract terms and strategic weight, not margin alone.

#### Shortage Gaming

During shortages, customers may inflate orders to secure larger allocations, which distorts demand signals. A common mitigation is to **allocate in proportion to historical sales** instead of to current orders, so inflated orders gain nothing.

---

### Fulfillment Architecture by Tier

```mermaid
flowchart TD
    A["Order received"] --> B["Look up customer segment in customer master"]
    B --> C{"Service tier?"}
    C -->|"Strategic"| D["Allocate from protected stock pool"]
    C -->|"Preferred"| E["Allocate from shared stock with priority"]
    C -->|"Standard"| F["Allocate from shared stock above reserve level"]
    C -->|"Self-service"| G["Allocate from shared stock, last priority"]
    D --> H["Premium lane: same-day pick, expedite allowed"]
    E --> I["Priority lane: next-day pick, scheduled window"]
    F --> J["Standard lane: scheduled route"]
    G --> K["Consolidated lane: fixed delivery days"]
    H --> L["Ship and track against tier SLA"]
    I --> L
    J --> L
    K --> L
    L --> M["Measure OTIF, fill rate, cost-to-serve by tier"]
```

| Architecture Layer | Tier-Specific Design |
| --- | --- |
| **Inventory positioning** | Forward stock for strategic accounts, central or regional pooling for slow-moving parts of lower tiers |
| **Order promising** | Available-to-promise (ATP) logic that checks reserve levels by tier; capable-to-promise (CTP) when production or supply can be committed |
| **Warehouse operations** | Priority release waves, dedicated pick lines, cut-off times by tier |
| **Transportation** | Premium modes allowed by tier, consolidated delivery days for low-volume customers, appointment windows for strategic accounts |
| **Value-added services** | Kitting, labeling, VMI, and consignment performed in dedicated work cells |
| **Information systems** | Segment attribute on the customer master, rules engine for allocation and routing, dashboards by tier |

---

### Service-Level Commitments and Contracts

#### Defining OTIF

$$\text{OTIF} = \frac{\text{orders delivered on time and in full}}{\text{total orders}}$$

**Example**

Of 100 orders, 92 arrive on time, 95 arrive in full, and 89 arrive both on time and in full, so OTIF is 89%. Multiplying the two rates gives $0.92 \times 0.95 = 87.4\%$, which is lower than the measured value because late and short shipments are not independent. Contracts should state whether OTIF is measured by order, line, or unit, the delivery window tolerance, and how partial deliveries count.

#### Typical SLA Elements

- Metric definitions and measurement window
- Exclusions (force majeure, customer-caused delays, forecast violations)
- Reporting cadence and data source
- Credits or penalties for sustained breaches
- Forecast or collaboration obligations on the customer side
- Review and tier-migration terms

Differentiated service and pricing may be subject to competition and pricing laws that vary by jurisdiction. For example, US law (the Robinson-Patman Act) addresses certain price discrimination between competing buyers. Programs should be reviewed with legal counsel.

---

### Tiers Across a Multi-Tier Channel

In a channel such as manufacturer → distributor → dealer → end user, each stage is both a customer and a supplier. Segmentation therefore applies at more than one level: the manufacturer segments its distributors, and each distributor segments its own customers.

**Service-level cascading:** an end-to-end commitment is only achievable if each stage supports it. For stages with independent reliability $A_i$ in series:

$$A_{\text{total}} = \prod_i A_i$$

**Example**

Three stages at 98% each give $0.98^3 \approx 94.1\%$ end to end. To reach 97% end to end across three equal stages, each stage needs $0.97^{1/3} \approx 98.99\%$. Lead times, by contrast, add across stages. Manufacturers should therefore set service levels for their distributors with the distributors' own end-customer commitments in mind.

Other channel considerations include **sell-in versus sell-through** visibility (shipments to a distributor versus sales to end users), direct versus indirect customers, and conflicts when the manufacturer sells directly to the same end customers a distributor serves.

---

### Governing Segmentation Over Time

```mermaid
flowchart LR
    A["Define objectives"] --> B["Collect customer and cost-to-serve data"]
    B --> C["Segment customers"]
    C --> D["Design tiers and service menu"]
    D --> E["Cost and price each tier"]
    E --> F["Contract and implement operations"]
    F --> G["Monitor KPIs by tier"]
    G --> H["Review and migrate customers"]
    H --> B
```

**Migration rules**

- Define explicit **upgrade and downgrade criteria**, such as sustained net profit above a threshold or growth in strategic score.
- Use **hysteresis** (a gap between the upgrade and downgrade thresholds) so customers near a boundary do not flip tiers every period.
- Review on a fixed cadence, such as quarterly or annually, and allow documented exceptions for strategic reasons.

**Pricing alignment**

- Charge for premium services (expedite fees, VMI fees, narrow delivery windows) or bundle them with volume commitments.
- Use minimum order values, handling fees, or free-shipping thresholds to steer small orders toward lower-cost behavior.
- Price on a cost-to-serve basis where feasible, so service cost differences are visible to the customer.

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| **Fill rate by tier** | Units (or lines) shipped from stock as requested, per tier |
| **OTIF by tier** | Share of orders delivered on time and in full, per tier |
| **Perfect order rate** | Share of orders that are on time, in full, damage-free, and correctly documented |
| **Order cycle time** | Elapsed time from order placement to delivery |
| **Cost-to-serve per order and per revenue dollar** | Total service cost divided by orders or by revenue |
| **Service cost as a share of revenue, by tier** | Shows whether premium service is paid for |
| **Tier migration rate** | Share of customers changing tier per review period |
| **SLA breach count and credits** | Frequency and cost of missed commitments |
| **Customer satisfaction (for example NPS)** | NPS = % promoters − % detractors |

---

### Industry Patterns

These are general descriptions and practices vary by company.

| Industry | Typical Segmentation Use |
| --- | --- |
| **Industrial / MRO distribution** | Key accounts with VMI and fast response, long tail served through web ordering and consolidated delivery |
| **Consumer goods to retail** | Key accounts with retailer-specific compliance and delivery windows, smaller accounts via wholesalers |
| **Pharmaceutical wholesale** | Priority service to hospitals and critical-care customers, scheduled delivery for routine pharmacy orders |
| **E-commerce** | Membership or subscription tiers that bundle delivery speed, free shipping, and return terms |
| **Technology and electronics** | Support contracts with differing response times and spare-parts stocking commitments |

---

### Common Pitfalls

- **Segmenting on revenue alone:** hides unprofitable customers and overstates the importance of large, costly accounts.
- **Too many tiers:** raises complexity and execution errors without adding distinct value.
- **Premium service given away:** without pricing or commitments, the top tier grows until it can no longer be honored.
- **Dedicated stock for every segment:** forfeits pooling and inflates inventory.
- **Undefined metrics:** disputes arise when "service level" does not specify fill rate, cycle service level, or OTIF and its measurement rules.
- **Unreliable cost-to-serve data:** allocations based on rough averages can misclassify customers.
- **Static tiers:** needs and profitability change, so tiers need a review process with migration rules.
- **Shortage gaming ignored:** allocating on current orders encourages inflated orders.

---

### Conclusion

Customer segmentation and tiered service levels turn a single uniform service promise into a deliberate portfolio. Segmentation uses value, cost-to-serve, behavior, and strategic fit to rank customers. Tier design converts that ranking into commitments on availability, speed, reliability, flexibility, and extra services. Inventory positioning, allocation rules, transport lanes, systems, contracts, pricing, and tier-level metrics make those commitments deliverable and measurable. Because the cost of each additional point of service rises steeply, the economic case for each tier should be tested explicitly and revisited as customers and costs change.

**Checkpoint Answers**

1. Customer Y may be more valuable if its orders are larger, more predictable, and cheaper to serve, so its net profit after cost-to-serve exceeds that of X, whose revenue may come with heavy special handling, expedites, or low margin.
2. No. Safety stock scales with $z$, which rises from 1.645 to 2.326, so safety stock rises by about 41%, not 4%.

**Related Topics**

- Activity-based costing and cost-to-serve modeling
- Customer lifetime value modeling
- Order promising: available-to-promise and capable-to-promise
- Inventory rationing and critical-level policies
- Vendor-managed inventory and consignment programs
- Service level agreements and performance-based contracting
- Demand sensing and bullwhip mitigation across channel tiers
- Delivery-day scheduling and route consolidation
- Perfect order measurement and root-cause analysis
- Pricing for service differentiation
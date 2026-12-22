## Cost and Productivity Metrics


### Overview

Cost and productivity metrics quantify what it costs to source, make, move, and serve goods, and how efficiently resources (labor, equipment, inventory, capital, transport capacity) are converted into output. In a **tiered supply chain**, an OEM or brand owner sits at the top, Tier 1 suppliers deliver directly to it, Tier 2 suppliers feed Tier 1, Tier 3 suppliers feed Tier 2, and so on. Every tier adds conversion cost, margin, logistics cost, inventory, and financing burden to the product. Cost metrics therefore have two jobs: managing performance inside each node, and exposing how costs accumulate, shift, and sometimes get hidden between nodes.

**Key Points**

- Unit price alone is a poor cost measure. Total landed cost, total cost of ownership, and cost to serve capture the real economics.
- Productivity metrics are ratios of output to input. Their meaning depends on which input (labor hours, machine time, capital, floor space) and which output (units, lines, value) are used.
- Cost and service are coupled. Pushing utilization or inventory efficiency too far degrades delivery performance, so cost metrics should always be read next to service and quality metrics.
- In tiered structures, margin stacking, payment-term shifting, and cost pass-through make the cheapest-looking tier-level decision different from the lowest system-wide cost.

### Taxonomy of Metrics

| Category | Representative Metrics | Primary Question Answered |
| --- | --- | --- |
| Acquisition cost | Purchase price variance (PPV), price index change, spend under management | What do we pay compared with a standard or market? |
| Total cost | Total landed cost, total cost of ownership (TCO), supply chain management cost as % of revenue | What does the item really cost to bring in and use? |
| Logistics cost | Transportation cost per unit, warehouse cost per order line, cost per pallet-km | What does moving and storing cost? |
| Inventory cost | Inventory carrying cost rate, obsolescence and shrink rate | What does holding stock cost? |
| Quality-related cost | Cost of poor quality (COPQ), scrap and rework cost | What does failure cost? |
| Customer economics | Cost to serve, customer profitability after service cost | Which customers and channels earn their keep? |
| Working capital | Days inventory outstanding (DIO), days sales outstanding (DSO), days payable outstanding (DPO), cash-to-cash cycle | How much cash is tied up and for how long? |
| Labor productivity | Units or order lines per labor hour, cost per line | How efficiently is labor used? |
| Equipment productivity | Overall equipment effectiveness (OEE), capacity utilization | How well is equipment used? |
| Asset productivity | Inventory turns, asset turnover, GMROI, return on working capital | How well does invested capital generate output? |
| Transport productivity | Load factor, empty-running share, fleet utilization | How well is moving capacity used? |
| Procurement operations | Cost per purchase order, touchless PO rate, procurement ROI | How efficient is the buying function itself? |
| Composite | Multi-factor productivity, total factor productivity | How well are all inputs used together? |

The SCOR (Supply Chain Operations Reference) model groups performance into attributes. Costs covers metrics such as total supply chain management cost and cost of goods sold, and Asset Management Efficiency covers cash-to-cash cycle time, return on fixed assets, and return on working capital. Metric names and structure vary by SCOR version.

```mermaid
flowchart TD
    A["Total Supply Chain Cost"] --> B["Sourcing and Procurement"]
    A --> C["Inventory"]
    A --> D["Logistics"]
    A --> E["Quality and Risk"]
    A --> F["Planning and Administration"]
    B --> B1["Purchase price and PPV"]
    B --> B2["Supplier management cost"]
    C --> C1["Capital cost"]
    C --> C2["Storage and handling"]
    C --> C3["Obsolescence and shrink"]
    D --> D1["Inbound freight"]
    D --> D2["Warehousing"]
    D --> D3["Outbound freight"]
    D --> D4["Duties and brokerage"]
    E --> E1["Cost of poor quality"]
    E --> E2["Expedite and disruption cost"]
    F --> F1["Order processing"]
    F --> F2["Planning systems and IT"]
```

### Measurement Rules

Most cost-metric disputes come from definitions rather than performance. Fix each of the following in a data dictionary.

| Decision | Options | Impact |
| --- | --- | --- |
| Cost scope | Price only, landed cost, TCO including quality and risk | Narrow scope favors low-price, high-hidden-cost sources |
| Cost basis | Standard cost, actual cost, replacement cost | Variances appear or vanish depending on basis |
| Currency | Transaction, budget, or spot rate; hedged or unhedged | FX variance can overwhelm real price changes |
| Allocation basis | Volume, revenue, activity drivers (activity-based costing) | Volume-based allocation hides cost-to-serve differences |
| Period cutoff | Order date, receipt date, invoice date | Timing shifts costs between periods |
| Productivity denominator | Paid hours, productive hours, headcount, machine hours | Paid hours include idle time and lower the ratio |
| Savings baseline | Prior actual price, budget, market index, supplier quote | Baseline choice can inflate reported savings |
| Normalization | Per unit, per kg, per order line, per revenue dollar | Needed for comparison across products and sites |
| Inflation treatment | Nominal vs index-adjusted | Nominal flat prices can hide real declines |

### Core Cost Metrics

#### Total Landed Cost

Total landed cost is everything required to place a unit at the point of use:

$$TLC = P + F + I + D + B + H + C_{inv} + O$$

where $P$ is goods price, $F$ freight, $I$ insurance, $D$ duties and taxes, $B$ brokerage and port fees, $H$ inland handling and haulage, $C_{inv}$ inventory carrying cost over the lead time, and $O$ other costs (packaging, compliance, expediting). Customs valuation rules differ by jurisdiction (some use a CIF basis, others exclude international freight), so duty calculations must follow the importing country's rules.

**Example**: compare an offshore and a local supplier for 10,000 units. Assumptions are 5% duty on a CIF-basis value, 20% annual carrying rate, 30 days of in-transit and pipeline inventory offshore, and 7 days locally. Amounts in USD.

| Component | Offshore | Local |
| --- | --- | --- |
| Goods (10,000 units) | 120,000 (12.00 per unit) | 130,000 (13.00 per unit) |
| International freight | 6,000 | 0 |
| Insurance | 600 | 0 |
| Duty (5% of CIF-basis value) | 6,330 | 0 |
| Brokerage and port fees | 1,500 | 0 |
| Inland haul | 2,400 | 2,000 |
| Inventory carrying | 2,081 | 499 |
| **Total** | **138,911** | **132,499** |
| **Per unit** | **13.89** | **13.25** |

The offshore source is 7.7% cheaper by unit price (12.00 vs 13.00) but about 4.6% more expensive on a landed basis. Quality, lead-time variability, and disruption risk are excluded here and would shift the result further.

#### Total Cost of Ownership

TCO extends landed cost across the item's life and includes costs triggered by the supplier relationship:

$$TCO = TLC + C_{quality} + C_{risk} + C_{admin} + C_{support} - V_{residual}$$

Here $C_{quality}$ covers inspection, rejects, rework, and warranty. $C_{risk}$ covers expected disruption cost and safety stock for unreliable supply. $C_{admin}$ covers supplier management and compliance. $C_{support}$ covers service and end-of-life costs. $V_{residual}$ is residual or recovery value.

#### Purchase Price Variance and Related Variances

$$PPV = (P_{actual} - P_{standard}) \times Q_{actual}$$

A positive PPV is unfavorable under this convention. Sign conventions vary by organization.

**Example**: standard price $10.00, actual price $10.40, 5,000 units received gives PPV $= 0.40 \times 5{,}000 = $ $2,000 unfavorable.

Related variances:

- **Usage (quantity) variance**: $(Q_{actual} - Q_{standard}) \times P_{standard}$
- **Mix variance**: cost impact of consuming a different blend of inputs than planned
- **FX variance**: $(R_{actual} - R_{budget}) \times A_{foreign}$ for a foreign-currency amount $A_{foreign}$

Separating these prevents a favorable price from hiding excess consumption or an adverse exchange rate.

#### Savings Accounting

| Savings Type | Definition | Example |
| --- | --- | --- |
| Hard savings | Reduction versus prior actual price that reaches the P&L | Price falls from $10.00 to $9.60 on 100,000 units, giving $40,000 per year |
| Cost avoidance | Prevented increase versus a requested or expected price | Supplier asks for $10.50, negotiated to $10.00, giving $50,000 avoided but not a P&L reduction |
| Soft savings | Efficiency or time benefits that do not directly change spend | Shorter RFQ cycle, fewer purchase orders |

Reporting cost avoidance as hard savings is a common overstatement. Procurement ROI is $\frac{\text{validated savings}}{\text{procurement operating cost}}$.

#### Inventory Carrying Cost and Order Cost

The annual carrying cost rate is the sum of its components:

$$ICC = r_{capital} + r_{storage} + r_{service} + r_{risk}$$

Capital cost is the cost of money tied up in stock. Storage covers space, handling, and utilities. Service covers insurance and taxes. Risk covers obsolescence, shrink, and damage. A rate around 20% is a common illustrative figure, but real values vary widely by industry and cost of capital [Inference].

**Example**: with average inventory of $5,000,000 and ICC of 9\% + 3\% + 2\% + 6\% = 20\%, annual carrying cost is $1,000,000.

The classic order-quantity trade-off balances ordering cost against holding cost:

$$TC(Q) = \frac{D}{Q}S + \frac{Q}{2}H, \qquad Q^{*} = \sqrt{\frac{2DS}{H}}$$

**Example**: annual demand $D = 12{,}000$ units, ordering cost $S = $ $150 per order, unit cost $15 with 20% carrying rate gives $H = $ $3 per unit-year:

$$Q^{*} = \sqrt{\frac{2 \times 12000 \times 150}{3}} = \sqrt{1{,}200{,}000} \approx 1095$$

The annual ordering plus holding cost at $Q^{*}$ is $\sqrt{2DSH} \approx$ $3,286. This model assumes constant demand and fixed costs. Real constraints (minimum order quantities, quantity discounts, freight breaks) shift the optimum.

#### Logistics Cost Metrics

- **Transportation cost per unit, per kg, or per pallet-km**: normalizes freight across lanes
- **Freight cost as % of sales or of purchase value**
- **Warehouse cost per order line, per pallet stored, or per unit handled**
- **Detention and demurrage cost**: charges for equipment held beyond free time
- **Expedite cost ratio**: premium freight spend divided by total freight spend

**Example**: a truck costing $1,200 for a 600 km trip carries 18 pallets on average. Cost per pallet-km is $\frac{1200}{18 \times 600} \approx$ $0.111. Raising the load to its 24-pallet capacity gives $0.083, a 25% reduction.

#### Cost of Poor Quality

$$COPQ = C_{prevention} + C_{appraisal} + C_{internal\ failure} + C_{external\ failure}$$

Prevention covers training and process design. Appraisal covers inspection and testing. Internal failure covers scrap and rework found before shipment. External failure covers returns, warranty, recalls, and lost business. Track COPQ as a % of revenue and by tier, since defects introduced at a deep tier usually cost more the further downstream they are found.

#### Cost to Serve

Cost to serve allocates fulfillment, handling, returns, and service costs to individual customers, channels, or products using activity-based costing. Two customers with the same gross margin can differ greatly in profitability.

**Example** (USD):

| Item | Customer A | Customer B |
| --- | --- | --- |
| Revenue | 2,000,000 | 2,000,000 |
| Product cost (COGS) | 1,500,000 | 1,500,000 |
| Gross margin | 500,000 (25.0%) | 500,000 (25.0%) |
| Order handling at 60 per order | 400 orders = 24,000 | 6,000 orders = 360,000 |
| Expedites at 300 each | 5 = 1,500 | 150 = 45,000 |
| Returns processing at 150 each | 10 = 1,500 | 200 = 30,000 |
| Total cost to serve | 27,000 | 435,000 |
| Margin after cost to serve | 473,000 (23.65%) | 65,000 (3.25%) |

#### Working Capital and Cash-to-Cash Cycle

$$DIO = \frac{\bar{I}}{COGS} \times 365, \qquad DSO = \frac{\overline{AR}}{Revenue} \times 365, \qquad DPO = \frac{\overline{AP}}{COGS} \times 365$$



$$C2C = DIO + DSO - DPO$$

**Example**: COGS $146M, average inventory $14.6M, revenue $182.5M, receivables $15M, payables $12M. Then DIO $= 36.5$ days, DSO $= 30$ days, DPO $= 30$ days, and $C2C = 36.5$ days. Inventory turns equal $\frac{COGS}{\bar{I}} = 10$.

**Early-payment discount economics**: terms of "2/10 net 30" mean a 2% discount for paying within 10 days instead of 30. The annualized return of taking the discount is:

$$R = \frac{d}{1-d} \times \frac{365}{N - D}= \frac{0.02}{0.98} \times \frac{365}{20} \approx 37.2\%$$

Taking the discount is attractive to a buyer whose cost of capital is far below this return. It is expensive for a supplier who must give it up to obtain cash early.

### Core Productivity Metrics

#### Labor Productivity

| Metric | Formula | Typical Use |
| --- | --- | --- |
| Units per labor hour | $\frac{\text{units produced}}{\text{labor hours}}$ | Manufacturing lines |
| Order lines per labor hour | $\frac{\text{lines picked}}{\text{labor hours}}$ | Warehouse picking |
| Labor cost per line | $\frac{\text{loaded wage rate}}{\text{lines per hour}}$ | Warehouse costing |
| Pallets per labor hour | $\frac{\text{pallets handled}}{\text{labor hours}}$ | Receiving and putaway |
| Revenue per employee | $\frac{\text{revenue}}{\text{headcount}}$ | Corporate comparison |

**Example**: 4 pickers working 8 hours (32 hours) pick 1,920 lines, giving 60 lines per hour. At a loaded wage of $24 per hour, labor cost is $0.40 per line. Track productive hours separately from paid hours, since paid hours include breaks, idle time, and training.

#### Equipment Productivity: OEE

$$OEE = A \times P \times Q$$

Availability $A = \frac{\text{run time}}{\text{planned production time}}$, performance $P = \frac{\text{ideal cycle time} \times \text{total count}}{\text{run time}}$, and quality $Q = \frac{\text{good count}}{\text{total count}}$.

**Example**: planned time 480 min, downtime 48 min (run time 432 min), ideal cycle time 1.0 min per unit, 380 units produced, 361 good. Then $A = 0.900$, $P = \frac{380}{432} \approx 0.880$, $Q = 0.950$, so $OEE \approx 0.752$. OEE can be computed directly as $\frac{1.0 \times 361}{480} \approx 0.752$.

OEE is only comparable across sites if planned-time rules (which downtime counts as planned) and ideal cycle times are standardized.

#### Capacity Utilization

$$U = \frac{\text{actual output}}{\text{effective capacity}}$$

High utilization lowers unit cost but increases queueing delay. For a single-server queue under the M/M/1 model (random arrivals, random service times), mean waiting time is:

$$W_q = \frac{\rho}{\mu(1-\rho)}$$

where $\rho$ is utilization and $\mu$ is the service rate. With a one-hour mean service time, $W_q = 4$ hours at $\rho = 0.80$ and $W_q = 19$ hours at $\rho = 0.95$. Real operations deviate from M/M/1 assumptions, but the nonlinear rise in waiting time as utilization approaches 100% is a general effect.

#### Asset and Inventory Productivity

- **Inventory turns** $= \frac{COGS}{\text{average inventory}}$, and **days of supply** $= \frac{365}{\text{turns}}$
- **Asset turnover** $= \frac{\text{revenue}}{\text{average total assets}}$
- **GMROI** (gross margin return on inventory investment) $= \frac{\text{gross margin}}{\text{average inventory at cost}}$
- **Space utilization**: storage positions occupied divided by positions available (very high values slow putaway and picking)

#### Transportation Productivity

- **Load factor** $= \frac{\text{actual load}}{\text{vehicle capacity}}$ (by weight, volume, or pallet positions)
- **Empty-running share** $= \frac{\text{empty km}}{\text{total km}}$
- **Fleet utilization** $= \frac{\text{productive hours}}{\text{available hours}}$
- **Trailer or container turn time** and **dock-door utilization**

#### Multi-Factor Productivity

$$MFP = \frac{\text{Output value}}{\text{Labor} + \text{Materials} + \text{Energy} + \text{Capital}}$$

**Example**: output $1,000,000 on inputs of $200,000 labor, $450,000 materials, $50,000 energy, and $100,000 capital gives $MFP = 1.25$. A later period with $1,050,000 output on $820,000 inputs gives $MFP \approx 1.280$, a 2.4% improvement. Output and inputs should be price-deflated to the same base year so inflation is not mistaken for productivity.

#### Procurement Operations Productivity

- **Cost per purchase order**: total procurement operating cost divided by POs processed
- **Touchless PO rate**: POs processed without manual intervention
- **Spend under management**: spend governed by contracts or catalogs divided by total spend
- **Contract compliance and maverick spend**: off-contract purchases divided by total purchases
- **Spend per procurement FTE**

### Cost and Service Trade-offs

Cost metrics carry hidden service effects, and the reverse is also true.

**Safety stock and service level.** For normally distributed lead-time demand with standard deviation $\sigma_{DL}$, safety stock is $SS = z\,\sigma_{DL}$. On-Time In-Full (OTIF) is the share of order lines delivered both on time and in full, and cycle service level is the probability of no stockout in a replenishment cycle. With $\sigma_{DL} = 80$ units, a 90% cycle service level ($z = 1.28$) needs 102.4 units of safety stock, while 99% ($z = 2.33$) needs 186.4 units, an 82% increase for nine more points of service. Cost rises steeply near the top of the service range, so service targets should be differentiated by item criticality.

**Utilization and lead time.** Raising utilization improves cost per unit but, as the queueing relationship shows, lengthens waits and lead-time variability.

**Freight mode.** Slower, fuller transport reduces cost per unit but increases pipeline inventory and lead time. Faster modes reverse the trade.

### Metrics in Tiered Structures

#### Margin Stacking and Cost Build-Up

If each tier adds its conversion cost $c_i$ and applies margin $m_i$ to its total cost base (purchased input plus conversion), the selling price of tier $i$ is:

$$P_i = (P_{i-1} + c_i)(1 + m_i), \qquad P_0 = 0$$

**Example**: Tier 3 conversion $2.00 at 10\% margin; Tier 2 conversion $3.00 at 12% margin; Tier 1 conversion $6.00 at 10% margin.

- Tier 3 price: $2.00 \times 1.10 = $ $2.20
- Tier 2 price: $(2.20 + 3.00) \times 1.12 = $ $5.824
- Tier 1 price: $(5.824 + 6.00) \times 1.10 = $ $13.0064

Total conversion cost is $11.00 and total stacked margin is $2.0064, which is 15.4% of the Tier 1 price.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img" aria-labelledby="pbt pbd">
<title id="pbt">Price Build-Up Across Tiers (svg_diagram)</title>
<desc id="pbd">Stacked horizontal bars showing purchased input, own conversion cost, and margin at each tier, growing from 2.20 at Tier 3 to 13.01 at Tier 1.</desc>
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Price Build-Up Across Tiers (svg_diagram)</text>
<line x1="150" y1="40" x2="150" y2="195" stroke="currentColor" stroke-width="1" />

<text x="140" y="75" text-anchor="end" font-size="12" fill="currentColor">Tier 3 (m = 10%)</text>

<rect x="150" y="55" width="60" height="30" fill="`#4C78A8`" />

<text x="180" y="75" text-anchor="middle" font-size="11" fill="`#FFFFFF`">2.00</text>

<rect x="210" y="55" width="6" height="30" fill="`#E45756`" />

<text x="224" y="75" font-size="12" fill="currentColor">2.20</text>

<text x="140" y="125" text-anchor="end" font-size="12" fill="currentColor">Tier 2 (m = 12%)</text>

<rect x="150" y="105" width="66" height="30" fill="`#6B7280`" />

<text x="183" y="125" text-anchor="middle" font-size="11" fill="`#FFFFFF`">2.20</text>

<rect x="216" y="105" width="90" height="30" fill="`#4C78A8`" />

<text x="261" y="125" text-anchor="middle" font-size="11" fill="`#FFFFFF`">3.00</text>

<rect x="306" y="105" width="19" height="30" fill="`#E45756`" />

<text x="331" y="125" font-size="12" fill="currentColor">5.82</text>

<text x="140" y="175" text-anchor="end" font-size="12" fill="currentColor">Tier 1 (m = 10%)</text>

<rect x="150" y="155" width="175" height="30" fill="`#6B7280`" />

<text x="238" y="175" text-anchor="middle" font-size="11" fill="`#FFFFFF`">5.82</text>

<rect x="325" y="155" width="180" height="30" fill="`#4C78A8`" />

<text x="415" y="175" text-anchor="middle" font-size="11" fill="`#FFFFFF`">6.00</text>

<rect x="505" y="155" width="35" height="30" fill="`#E45756`" />

<text x="522" y="175" text-anchor="middle" font-size="10" fill="`#FFFFFF`">1.18</text>

<text x="546" y="175" font-size="12" fill="currentColor">13.01</text>

<rect x="150" y="208" width="12" height="12" fill="#6B7280" />
<text x="168" y="218" font-size="11" fill="currentColor">Purchased input</text>
<rect x="300" y="208" width="12" height="12" fill="#4C78A8" />
<text x="318" y="218" font-size="11" fill="currentColor">Conversion cost</text>
<rect x="450" y="208" width="12" height="12" fill="#E45756" />
<text x="468" y="218" font-size="11" fill="currentColor">Margin</text>
<text x="320" y="252" text-anchor="middle" font-size="11" fill="currentColor">USD per unit; margin applied to purchased input plus conversion cost</text>
</svg>

**Cost pass-through amplification.** A cost increase $\Delta c_3$ at Tier 3 reaches Tier 1's price multiplied by every downstream margin:

$$\Delta P_1 = \Delta c_3 \prod_{i=1}^{3}(1 + m_i)$$

In the example, a $0.20 rise in Tier 3 conversion cost becomes $0.20 \times 1.10 \times 1.12 \times 1.10 = $ $0.271 at Tier 1, a multiplier of 1.355. Under cost-plus pricing at every tier, deep-tier inflation is amplified on its way up. This is one reason OEMs push for visibility into lower-tier costs.

#### Directed Buy and Resale Structures

In a **directed buy** (also called a resale arrangement), the OEM negotiates the price of a sub-tier component directly with the Tier 2 supplier and instructs Tier 1 to purchase it, typically adding only a handling fee $f$ instead of a full margin:

$$P_1^{DB} = P_2(1 + f) + c_1(1 + m_1)$$

**Example**: with $f = 3\%$, Tier 1 price is $5.824 \times 1.03 + 6.00 \times 1.10 = 5.99872 + 6.60 \approx$ $12.60, versus $13.01 under full margin stacking, a saving of about $0.41 (3.1%). Trade-offs include more commercial management effort for the OEM and a need to define clearly who is accountable for the directed component's quality, delivery, and warranty cost.

#### Index-Based Pass-Through

Raw-material cost movements are commonly handled with indexed pricing instead of renegotiating at every tier:

$$P = P_0 + k\,(I_t - I_0)$$

where $k$ is material content per unit and $I$ is a published index. **Example** (illustrative values): a part contains 0.5 kg (0.0005 tonne) of copper. If the index moves from 9,000 to 9,600 USD per tonne, the price adjusts by $0.0005 \times 600 = $ $0.30 per unit. Indexation removes margin-on-margin distortion for the indexed share and makes cost movements transparent, but the index definition, lag, and cap or collar terms must be written into each contract.

#### Learning Curves and Productivity Give-Backs

Unit cost often falls with cumulative volume. Wright's learning curve is:

$$C_n = C_1\,n^{b}, \qquad b = \log_2(r)$$

where $r$ is the learning rate (cost ratio per doubling of cumulative volume). Typical learning rates vary widely by industry and process maturity [Inference]. **Example**: with $C_1 = 100$ and $r = 0.85$ ($b \approx -0.234$):

| Cumulative Unit $n$ | Unit Cost |
| --- | --- |
| 1 | 100.00 |
| 2 | 85.00 |
| 4 | 72.25 |
| 8 | 61.41 |
| 16 | 52.20 |

Contracts in some industries include annual price-reduction commitments of low single-digit percentages, commonly justified by productivity gains [Inference]. A 2% annual reduction applied for three years to a $13.0064 price gives $13.0064 \times 0.98^3 \approx$ $12.24. These commitments are sustainable only if the supplier's productivity actually improves. Otherwise they squeeze its margin and weaken its ability to invest.

#### Working Capital Across Tiers

When an OEM extends payment terms, the cost does not vanish. It shifts to the tier that finances the delay. Financing cost for an amount $A$ over $d$ days at annual rate $r$ is:

$$\text{Financing cost} = A \cdot r \cdot \frac{d}{365}$$

**Example**: extending terms by 30 days on $10M of annual purchases. If a small Tier 3 supplier borrows at 12\%, its added cost is $10{,}000{,}000 \times 0.12 \times \frac{30}{365} \approx$ $98,630. If the OEM's own cost of capital is 5%, its benefit is about $41,096. The system loses about $57,534, which is likely to reappear as higher prices or reduced supplier health [Inference].

Supply chain finance (SCF) programs address this by letting lower-tier suppliers draw early payment at rates tied to the OEM's credit standing.

```mermaid
flowchart LR
    T3["Tier 3 supplier"] -- "goods" --> T2["Tier 2 supplier"]
    T2 -- "goods" --> T1["Tier 1 supplier"]
    T1 -- "goods" --> OEM["OEM"]
    OEM -- "payment after OEM terms" --> T1
    T1 -- "payment after Tier 1 terms" --> T2
    T2 -- "payment after Tier 2 terms" --> T3
    FIN["Supply chain finance provider"] -. "early payment at OEM-based rate" .-> T2
    FIN -. "early payment at OEM-based rate" .-> T3
    OEM -. "approves invoices" .-> FIN
```

#### Cross-Border Duty Cascading

When parts cross borders multiple times across tiers, duties can apply at several points. **Illustrative example**: a Tier 2 component worth $5.824 enters the Tier 1 country at 10\% duty ($0.582). The finished module, valued at $13.0064, is shipped back to the OEM's country at 10\% duty ($1.301), for a total of about $1.88 per unit. Actual treatment depends on origin rules, valuation methods, preferential trade agreements, and duty relief schemes (such as drawback or inward processing), so this must be verified for each trade lane. Tariff rates and carbon-related border charges (for example, the EU Carbon Border Adjustment Mechanism for certain goods) change over time, so landed cost models should keep these as parameters rather than constants.

#### Cost Transparency Levels

| Level | What the Buyer Sees | Typical Use |
| --- | --- | --- |
| 1. Price only | Quoted unit price | Commodity items, competitive bidding |
| 2. Cost breakdown | Material, labor, overhead, margin split | Negotiation and should-cost comparison |
| 3. Open book | Underlying costs with audit rights | Long-term partnerships, target costing |
| 4. Multi-tier open book | Breakdowns for sub-tier inputs as well | High-spend, high-risk, strategic components |

**Target costing** works backward from market price:

$$C_{target} = P_{market} - M_{required}$$

The target is then cascaded to tiers as allowable cost, and gaps are closed through design changes, process improvement, or sourcing changes rather than by pressing margin alone.

#### Suggested KPI Focus by Tier Role

| Tier Role | Cost Metrics | Productivity Metrics |
| --- | --- | --- |
| Tier 3 (raw materials, basic processing) | Energy and input cost per tonne, price index exposure | Yield, capacity utilization, DIO |
| Tier 2 (components) | Cost per unit, scrap cost, PPV on inputs | OEE, labor productivity, changeover time |
| Tier 1 (modules, systems) | Cost per module, expedite cost, COPQ | Inventory turns, line productivity, delivery cost per unit |
| OEM / brand owner | Total landed cost, cost to serve, supply chain cost % of revenue | Cash-to-cash cycle, asset turnover, procurement productivity |

#### Visibility and Attribution

Direct measurement usually exists only at the contract interface. Mechanisms to extend it include metric flow-down clauses, audit rights, shared costing templates, indexed price schedules for commodities, and third-party cost benchmarking where open-book disclosure is not possible. Attribute cost variances to a tier (for example, price increase from own labor, upstream material, freight, or duty) so that corrective action targets the true source.

### Worked Example

#### Calculations in Python

The following script reproduces the tier price build-up, the landed cost comparison, OEE, and PPV from the sections above. Output depends on the stated assumptions.

```python
# --- Part 1: tier-by-tier price build-up with margin stacking ---
TIERS = [
    {"name": "Tier 3", "conversion": 2.00, "margin": 0.10},
    {"name": "Tier 2", "conversion": 3.00, "margin": 0.12},
    {"name": "Tier 1", "conversion": 6.00, "margin": 0.10},
]

def build_up(tiers, tier3_conversion_uplift=0.0):
    purchased = 0.0
    rows = []
    for i, t in enumerate(tiers):
        conversion = t["conversion"] + (tier3_conversion_uplift if i == 0 else 0.0)
        cost_base = purchased + conversion
        margin = cost_base * t["margin"]
        price = cost_base + margin
        rows.append((t["name"], purchased, conversion, margin, price))
        purchased = price
    return rows

base = build_up(TIERS)
print("Tier    purchased  conversion  margin     price")
for name, purchased, conversion, margin, price in base:
    print(f"{name}  {purchased:9.4f}  {conversion:10.4f}  {margin:6.4f}  {price:8.4f}")

final_price = base[-1][4]
total_margin = sum(r[3] for r in base)
total_conversion = sum(r[2] for r in base)
print(f"\nTotal conversion cost: {total_conversion:.4f}")
print(f"Total margin stacked:  {total_margin:.4f} ({total_margin / final_price:.1%} of price)")

uplift = 0.20
shocked = build_up(TIERS, tier3_conversion_uplift=uplift)
delta = shocked[-1][4] - final_price
print(f"\nTier 3 cost +{uplift:.2f} -> Tier 1 price +{delta:.4f} (x{delta / uplift:.3f} pass-through)")

# --- Part 2: total landed cost, offshore vs local ---
def landed_cost(qty, unit_price, intl_freight, insurance, duty_rate,
                brokerage, inland, carry_days, carry_rate):
    goods = qty * unit_price
    customs_value = goods + intl_freight + insurance      # CIF-style valuation assumed
    duty = customs_value * duty_rate
    carrying = customs_value * carry_rate * carry_days / 365
    total = customs_value + duty + brokerage + inland + carrying
    return total, total / qty

offshore_total, offshore_unit = landed_cost(
    qty=10_000, unit_price=12.00, intl_freight=6_000, insurance=600,
    duty_rate=0.05, brokerage=1_500, inland=2_400, carry_days=30, carry_rate=0.20)

local_total, local_unit = landed_cost(
    qty=10_000, unit_price=13.00, intl_freight=0, insurance=0,
    duty_rate=0.0, brokerage=0, inland=2_000, carry_days=7, carry_rate=0.20)

print(f"\nOffshore landed cost: {offshore_total:,.2f} total | {offshore_unit:.2f} per unit")
print(f"Local landed cost:    {local_total:,.2f} total | {local_unit:.2f} per unit")
gap = offshore_unit - local_unit
print(f"Local advantage:      {gap:.2f} per unit ({gap / offshore_unit:.1%})")

# Offshore unit price at which both options have equal landed cost
factor = 1 + 0.05 + 0.20 * 30 / 365
breakeven = ((local_total - 1_500 - 2_400) / factor - 6_000 - 600) / 10_000
print(f"Offshore break-even unit price: {breakeven:.2f}")

# --- Part 3: OEE and purchase price variance ---
planned_min, downtime_min, ideal_cycle_min = 480, 48, 1.0
total_count, good_count = 380, 361
run_min = planned_min - downtime_min
availability = run_min / planned_min
performance = ideal_cycle_min * total_count / run_min
quality = good_count / total_count
oee = availability * performance * quality
print(f"\nAvailability {availability:.1%} | Performance {performance:.1%} | "
      f"Quality {quality:.1%} | OEE {oee:.1%}")

std_price, actual_price, received_qty = 10.00, 10.40, 5_000
ppv = (actual_price - std_price) * received_qty
print(f"PPV: {ppv:,.2f} ({'unfavorable' if ppv > 0 else 'favorable'})")
```

**Output**

```text
Tier    purchased  conversion  margin     price
Tier 3     0.0000      2.0000  0.2000    2.2000
Tier 2     2.2000      3.0000  0.6240    5.8240
Tier 1     5.8240      6.0000  1.1824   13.0064

Total conversion cost: 11.0000
Total margin stacked:  2.0064 (15.4% of price)

Tier 3 cost +0.20 -> Tier 1 price +0.2710 (x1.355 pass-through)

Offshore landed cost: 138,911.10 total | 13.89 per unit
Local landed cost:    132,498.63 total | 13.25 per unit
Local advantage:      0.64 per unit (4.6%)
Offshore break-even unit price: 11.40

Availability 90.0% | Performance 88.0% | Quality 95.0% | OEE 75.2%
PPV: 2,000.00 (unfavorable)
```

**Interpretation**

- Margin stacking turns $11.00 of conversion cost into a $13.01 price. The extra $2.01 is not waste, since it compensates each tier for risk and capital, but it shows where open-book negotiation or directed buy has leverage.
- A $0.20 cost shock at the deepest tier reaches the OEM-facing price as $0.27.
- The offshore source would need to quote about $11.40 (roughly 5\% below its $12.00 quote) to match the local source on landed cost, before any quality or risk adjustment.
- An OEE of 75.2% shows that availability, performance, and quality losses compound. The largest single loss is the 10% availability gap.

#### Calculation in SQL

```sql
-- Behavior may vary by SQL dialect. Assumes one receipt row per PO line
-- and that standard_price is maintained per part.
-- Positive ppv_usd = unfavorable (actual price above standard).
SELECT
  s.tier,
  s.supplier_id,
  SUM((r.invoice_unit_price - p.standard_price) * r.received_qty) AS ppv_usd,
  SUM(p.standard_price * r.received_qty)                          AS standard_spend_usd,
  SUM((r.invoice_unit_price - p.standard_price) * r.received_qty)
    / NULLIF(SUM(p.standard_price * r.received_qty), 0)           AS ppv_pct
FROM receipts r
JOIN parts p      ON p.part_id = r.part_id
JOIN suppliers s  ON s.supplier_id = r.supplier_id
GROUP BY s.tier, s.supplier_id
ORDER BY ppv_usd DESC;
```

### Data Sources and Pipeline

Reliable cost and productivity metrics need event data joined to master data.

```mermaid
flowchart LR
    PO["PO and contract price"] --> CALC["Cost and productivity calculation layer"]
    INV["Supplier invoice"] --> CALC
    GR["Goods receipt"] --> CALC
    FRT["Freight and customs invoices"] --> CALC
    WMS["Warehouse and labor management data"] --> CALC
    MES["Production and machine data"] --> CALC
    FIN["Finance ledger and standard costs"] --> CALC
    CALC --> DASH["Dashboards and scorecards"]
    DASH --> ACT["Cost-down, productivity, and sourcing actions"]
    ACT --> PO
```

**Data quality controls**

- Reconcile invoice, purchase order, and goods receipt (three-way match) before computing PPV
- Version standard costs and exchange-rate tables so variances can be reproduced
- Tag every cost line with part, supplier, tier, lane, and customer for later allocation
- Audit savings claims against baselines recorded at the time of negotiation

### Governance, Targets, and Scorecards

- Pair every cost metric with a service or quality counter-metric (for example, cost per line with OTIF, or utilization with lead-time variability) so that cost cuts cannot hide service damage.
- Set targets against a baseline and an external reference (market index, benchmark) instead of using flat percentage cuts.
- Segment targets by spend category and criticality: strategic and sole-source items need relationship-focused metrics (TCO, cost-down roadmaps), while commodity items can be managed on price and compliance.
- Review cost drivers with Pareto analysis. A small number of parts, lanes, or customers usually dominate spend and variance.
- Use a control chart on unit cost or PPV by category to separate real change from noise before triggering negotiations.

**Improvement loop**

1. Measure: compute landed cost, variances, and productivity by tier, lane, and customer
2. Diagnose: decompose variances into price, usage, mix, FX, and logistics
3. Act: renegotiate, re-source, redesign, consolidate loads, or fix process losses
4. Validate: confirm that savings are real against the agreed baseline
5. Monitor: track leading indicators and re-check service and quality metrics

### Common Pitfalls

- **Price-only comparison**: ignoring freight, duty, inventory, quality, and risk misranks suppliers
- **Inflated savings**: counting cost avoidance or soft savings as hard savings
- **Local optimization**: stretching payment terms or maximizing utilization at one node while raising total system cost
- **Margin squeeze on deep tiers**: continuous price-downs without matching productivity gains reduce supplier health and resilience
- **Allocation distortion**: volume-based overhead allocation hides which customers or products consume the most resources
- **Denominator drift**: changing the productivity denominator (paid vs productive hours) creates fake improvement
- **FX and inflation noise**: failing to separate currency and index movements from real price changes
- **Deferred cost**: cutting maintenance, training, or inspection improves current-period cost but raises future failure cost
- **Ignoring complexity cost**: SKU and variant proliferation raises procurement, inventory, and handling cost beyond what unit-cost views show
- **Single-point attribution**: crediting or blaming one tier when the cause is upstream demand variability or contract terms

### Emerging Practices

- **Should-cost modeling**: bottom-up estimates of what a part should cost based on material, process, and region, used to challenge quotes (model accuracy depends on input data quality) [Unverified for any specific vendor claim]
- **Real-time landed cost engines**: models that update duty, freight, and FX continuously and re-rank sourcing options
- **Carbon-inclusive costing**: adding emissions-related charges or internal carbon prices to TCO
- **Dynamic discounting and supply chain finance**: converting payment-term economics into shared savings between buyer and supplier
- **Activity-based and time-driven costing at scale**: automated cost-to-serve analytics from transactional data
- **Digital twins and simulation**: testing the cost and service effect of network, inventory, or tier-structure changes before committing

**Conclusion**

Cost and productivity metrics are most useful when they capture the full economics (landed cost, TCO, cost to serve, working capital) and are paired with service and quality indicators. In tiered structures, cost accumulates through conversion, margin stacking, logistics, duties, and financing, so a cost change at one tier is magnified or shifted by the tiers around it. Disciplined definitions, transparent baselines, tier-level attribution, and balanced scorecards allow organizations to reduce system-wide cost without eroding reliability or supplier health.

**Related Topics**

- Supplier scorecards and tiered performance reviews
- Delivery and service level metrics (OTIF, lead time)
- Quality metrics and cost of poor quality
- Inventory policy and multi-echelon safety stock
- Supply chain finance and payment terms strategy
- Open-book costing, should-cost, and target costing
- Network design and total landed cost modeling
- Make-or-buy and tier consolidation decisions
- Supply chain risk and resilience metrics
- Sustainability and carbon cost accounting
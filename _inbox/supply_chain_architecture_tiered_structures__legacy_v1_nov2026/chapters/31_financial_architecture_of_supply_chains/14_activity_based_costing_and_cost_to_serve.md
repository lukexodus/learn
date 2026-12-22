## Activity Based Costing and Cost to Serve


### Overview

**Activity Based Costing (ABC)** is a costing method that traces resource costs to activities (such as order entry, picking, or delivery) and then assigns activity costs to cost objects (customers, channels, products, lanes) in proportion to the activities each object consumes. ABC was developed in the 1980s in manufacturing, notably by Robert Cooper and Robert Kaplan. It addresses the distortion caused by allocating overhead in proportion to volume, revenue, or direct labor.

**Cost to Serve (CTS)** is the application of activity-based thinking to the order-to-cash and logistics processes. It measures the full cost of serving a specific customer, channel, product, or lane after the product itself has been made or bought. CTS covers order management, warehousing, transportation, inventory, returns, customer service, compliance, and trade-credit financing. Subtracting CTS (and commercial discounts) from revenue yields **pocket margin**, a profitability view that is often very different from gross margin.

**Key Points**

- Supply chain costs are driven by complexity (orders, lines, stops, SKUs, service promises), not by sales value. Revenue-based allocation therefore subsidizes complex customers with the margins of simple ones.
- ABC builds cost in two stages: resources to activities (resource drivers), then activities to cost objects (activity drivers).
- **Time-Driven ABC (TDABC)** simplifies ABC by using a capacity cost rate and a time equation, and it exposes unused capacity explicitly.
- Cost to Serve is a decision-support model. Its outputs are customer and channel profitability, whale curves, minimum order thresholds, service-tier design, price floors, and network choices.
- Allocated cost is not avoidable cost. Dropping a loss-making customer eliminates only the costs that actually disappear, and stranded cost can make exit value-destroying.
- In multi-tier networks, cost-to-serve logic applies at every tier boundary. Complexity pushed by a downstream tier becomes cost (and often financial stress) for upstream tiers.

### Why Volume-Based Costing Distorts Supply Chain Economics

Traditional absorption systems apply overhead using a single volume-related base, such as a percentage of revenue, machine hours, or units. This works when overhead is proportional to that base. It fails in supply chains because:

| Cost behavior | Reality | Consequence of a single revenue-based rate |
| --- | --- | --- |
| Order handling | Driven by number of orders, not order value | Small, frequent orders are under-costed |
| Picking and packing | Driven by order lines and pick effort | High-line-count, low-value orders are under-costed |
| Transportation | Driven by deliveries, drop size, distance, and time windows | Customers requiring frequent small drops are under-costed |
| Returns and claims | Driven by return cases and dispute volume | High-return channels are under-costed |
| Customer service | Driven by contacts and exceptions | Manual, high-touch customers are under-costed |
| Payment terms | Driven by days sales outstanding and credit risk | Slow payers are under-costed |

The result is **cross-subsidization**. Large, standardized, low-touch customers appear less profitable than they are, small and complex customers appear more profitable than they are, and pricing, service, and investment decisions are made on the wrong signal.

### ABC Fundamentals

#### Terminology

| Term | Definition | Supply chain example |
| --- | --- | --- |
| Resource | A pool of cost from the general ledger that supplies capacity | Warehouse labor, forklifts, leased space, drivers, IT systems |
| Activity | A work step consuming resources | Receive, put away, pick, pack, load, deliver, process return |
| Resource driver | Measure of how activities consume a resource | Headcount, labor hours, square feet, equipment hours |
| Activity (cost) driver | Measure of how cost objects consume an activity | Orders, order lines, shipments, stops, return cases |
| Cost pool | Total cost assigned to an activity | Pick-and-pack pool of USD 900K per year |
| Cost object | The thing whose cost is wanted | Customer, channel, SKU, lane, order |
| Activity rate | Pool cost divided by driver quantity | USD 6 per order line |

#### Two-Stage Allocation

```mermaid
flowchart LR
    GL["General ledger<br/>resource costs"] -->|"Resource drivers<br/>headcount, floor area, equipment hours"| ACT["Activity cost pools<br/>order entry, picking, delivery, returns"]
    ACT -->|"Activity rates<br/>pool cost divided by driver quantity"| RATE["Cost per driver unit"]
    RATE -->|"Activity drivers consumed<br/>orders, lines, deliveries"| OBJ["Cost objects<br/>customers, channels, SKUs, lanes"]
    REV["Revenue, discounts, rebates, COGS"] --> PM["Pocket margin by cost object"]
    OBJ --> PM
    PM --> DEC["Decisions<br/>pricing, service tiers, network, exit"]
```

**Stage 1: resources to activities.** If resource $k$ costs $C_k$ and a fraction $\phi_{k,a}$ of it is consumed by activity $a$, the pool for activity $a$ is:

$$C_a=\sum_{k}C_k\,\phi_{k,a},\qquad \sum_{a}\phi_{k,a}=1$$

**Stage 2: activities to cost objects.** The activity rate is:

$$r_a=\frac{C_a}{Q_a}$$

where $Q_a$ is the total quantity of the activity driver. The cost to serve cost object $c$ is:

$$CTS_c=\sum_{a}r_a\,q_{a,c}+D_c$$

where $q_{a,c}$ is the quantity of driver $a$ consumed by $c$, and $D_c$ is cost traceable directly to $c$ (dedicated trucks, customer-specific packaging, penalties).

**Customer profitability (pocket margin):**

$$\pi_c=G_c-DISC_c-REB_c-COGS_c-CTS_c$$

where $G_c$ is gross sales at list price, $DISC_c$ are on-invoice discounts, $REB_c$ are off-invoice rebates and allowances, and $COGS_c$ is product cost.

#### Cost Hierarchy

| Level | Cost behavior | Example activities | Example drivers |
| --- | --- | --- | --- |
| Unit-level | Each case or unit | Case handling, unit labeling | Cases, units, weight, cube |
| Batch / transaction-level | Each order, line, or shipment | Order entry, picking, load build, delivery | Orders, lines, shipments, stops |
| Customer-sustaining | Existence of the account | Account management, EDI onboarding, compliance audits, credit management | Accounts, contacts, EDI partners |
| Product-sustaining | Existence of the SKU | Master data, slotting, quality inspection, safety stock policy | Active SKUs |
| Network / facility-sustaining | Existence of the site | Lease, site management, insurance | Typically not driver-allocated for decisions |

Facility-sustaining cost is usually excluded from customer-level decisions or shown separately. Allocating it on an arbitrary base reintroduces the distortion ABC is meant to remove.

#### Driver Types

| Driver type | Meaning | Example | Trade-off |
| --- | --- | --- | --- |
| Transaction | Counts occurrences | Orders, shipments | Cheap to collect, assumes each occurrence costs the same |
| Duration | Measures time consumed | Minutes per order, hours per delivery | More accurate, requires time data |
| Intensity | Direct charge for resources consumed | Special project, dedicated team | Most accurate, only for high-value or unique work |

### Time-Driven ABC

Conventional ABC interviews employees to estimate the percentage of time spent on each activity, which is costly to maintain and tends to hide idle capacity. **TDABC**, introduced by Kaplan and Anderson in the mid-2000s, replaces this with two parameters.

**Capacity cost rate:**

$$CCR=\frac{\text{Cost of capacity supplied}}{\text{Practical capacity (minutes)}}$$

Practical capacity is the productive time actually available, after breaks, training, and unavoidable downtime. It is lower than theoretical capacity.

**Time equation** (processing time as a function of drivers):

$$T=\beta_0+\sum_{i}\beta_i\,x_i$$

**Cost assigned to a transaction:**

$$Cost=CCR\times T$$

**Unused capacity cost:**

$$Cost_{unused}=CCR\times(\text{Practical capacity}-\text{Minutes used})$$

**Example: pick-and-pack team (illustrative)**

- Cost of capacity supplied is USD 54,000 per month for 10 workers.
- Practical capacity is 10 workers × 150 productive hours × 60 minutes = 90,000 minutes.
- $CCR=54{,}000/90{,}000=\$0.60$ per minute.
- Time equation: $T=2.0+0.5\times\text{lines}+4.0\times\text{labeling flag}+3.0\times\text{expedite flag}$ (minutes), where each flag is 1 if applicable and 0 otherwise.

| Order type | Time (min) | Cost |
| --- | --- | --- |
| Standard, 20 lines | 2.0 + 10.0 = 12.0 | $7.20 |
| Custom labeling, 6 lines | 2.0 + 3.0 + 4.0 = 9.0 | $5.40 |
| Expedited, 10 lines | 2.0 + 5.0 + 3.0 = 10.0 | $6.00 |

If the team uses 72,000 minutes in the month (80% utilization), the cost assigned to orders is 72,000 × 0.60 = USD 43,200 and the unused capacity cost is 18,000 × 0.60 = USD 10,800. The total reconciles to USD 54,000.

**Example (Python implementation)**

```python
ccr = 54000 / 90000   # USD per minute of practical capacity

def pick_minutes(lines, labeling=False, expedite=False):
    return 2.0 + 0.5 * lines + (4.0 if labeling else 0.0) + (3.0 if expedite else 0.0)

orders = [
    ("Standard, 20 lines", 20, False, False),
    ("Custom labeling, 6 lines", 6, True, False),
    ("Expedited, 10 lines", 10, False, True),
]
for name, lines, lab, exp in orders:
    t = pick_minutes(lines, lab, exp)
    print(f"{name:<26}{t:>5.1f} min  USD {t * ccr:>5.2f}")

used = 72000
print(f"Unused capacity cost: USD {(90000 - used) * ccr:,.0f}")
```

**Output**



```
Standard, 20 lines         12.0 min  USD  7.20
Custom labeling, 6 lines    9.0 min  USD  5.40
Expedited, 10 lines        10.0 min  USD  6.00
Unused capacity cost: USD 10,800
```

Printed values are rounded, and formatting may vary slightly across Python versions.

**Advantages of TDABC:** it scales to millions of transactions because time equations are easy to update, it handles order complexity through added terms, it avoids interview-based percentages, and it separates the cost of used from unused capacity so management sees idle capacity as a decision item, not a hidden surcharge on customers.

**Caution on capacity basis:** computing rates on practical capacity prevents the "death spiral," in which rates computed on depressed volume rise, prices rise, volume falls further, and rates rise again.

### Cost to Serve Fundamentals

#### Scope and Cost Layers

CTS sits between product cost and net profit. It answers "what does it cost to get this product to this customer in the way they require?"

| Cost layer | Description | Typical content |
| --- | --- | --- |
| Product cost | Cost to make or buy | Materials, conversion, inbound freight, duties |
| Cost to serve | Cost of order-to-delivery service | Order management, warehousing, outbound transport, returns, customer service, financing |
| Commercial cost | Price concessions and selling support | On-invoice discounts, rebates, promotions, co-op, merchandising |
| Network-sustaining cost | Cost of the footprint | Facility fixed costs not driven by customer behavior |

#### Pocket Price and Pocket Margin Waterfall

A **pocket price waterfall** traces list price to the amount the seller actually retains after discounts, rebates, and allowances. Extending it with COGS and CTS gives:

1. Gross sales at list price
2. Less on-invoice discounts, giving invoice revenue
3. Less off-invoice items (rebates, promotional allowances, cash discounts, co-op funds), giving pocket price
4. Less COGS, giving pocket gross margin
5. Less cost to serve, giving **pocket margin** (customer operating margin)

#### Typical CTS Cost Categories

| Category | Components | Common drivers |
| --- | --- | --- |
| Order management | Order entry, validation, EDI handling, order changes | Orders, manual vs EDI ratio, changes per order |
| Warehousing | Receiving, put-away, storage, picking, packing, kitting, labeling, value-added services | Lines, cases, pallets, pallet-months, VAS minutes |
| Transportation | Line haul, last mile, accessorials, expedite premiums, detention | Deliveries, stops, weight, cube, distance, time windows |
| Inventory | Carrying cost, safety stock held for service level, customer-specific or consigned stock, obsolescence | Inventory value, days of cover, service-level target |
| Returns and claims | Reverse logistics, inspection, restocking, disputes, chargebacks | Return cases, claims, compliance fines |
| Customer service | Inquiries, exception handling, account management | Contacts, exceptions, account tier |
| Financing | Receivables financing, bad-debt allowance | Revenue × days sales outstanding × cost of capital, credit loss rate |
| Compliance and packaging | Retailer routing guides, labeling, packaging specs | Cartons, labels, audits |

#### Cost Objects and Dimensions

| Dimension | Question answered | Characteristic driver mix |
| --- | --- | --- |
| Customer | Which accounts earn or destroy value? | Order frequency, lines per order, drop size, payment terms |
| Channel | Which route to market is profitable? | Parcel vs pallet, store-direct vs DC, returns rate |
| Product / SKU | Which items carry hidden complexity cost? | Pick frequency, slotting, storage cube, shelf life |
| Customer × product | Where is the loss concentrated? | Combination of the above |
| Lane / route | Which flows are uneconomical? | Distance, density, back-haul availability |
| Order | What is the minimum profitable order? | Lines, weight, special handling |

### Worked Example: Distributor Customer Profitability

**Scenario.** A distributor serves four customers: A (large retailer), B (e-commerce channel), C (regional wholesaler), and D (small independent stores). All amounts are in USD thousands per year and are illustrative. Total cost-to-serve overhead is USD 3,600K. The traditional system allocates it at a flat 20% of revenue (3,600 / 18,000).

**Activity pools and rates**

| Activity | Pool (USD K) | Activity driver | Total driver quantity | Rate |
| --- | --- | --- | --- | --- |
| Order processing | 400 | Orders | 16,000 | $25 per order |
| Pick and pack | 900 | Order lines | 150,000 | $6 per line |
| Outbound transport | 1,200 | Deliveries | 12,000 | $100 per delivery |
| Returns handling | 200 | Return cases | 4,000 | $50 per case |
| Storage | 500 | Pallet-months | 5,000 | $100 per pallet-month |
| Customer service | 400 | Service contacts | 20,000 | $20 per contact |
| **Total** | **3,600** |  |  |  |

**Driver consumption by customer**

| Driver | A | B | C | D |
| --- | --- | --- | --- | --- |
| Orders | 2,000 | 8,000 | 3,000 | 3,000 |
| Order lines | 40,000 | 60,000 | 30,000 | 20,000 |
| Deliveries | 1,000 | 8,000 | 2,000 | 1,000 |
| Return cases | 500 | 3,000 | 300 | 200 |
| Pallet-months | 2,000 | 1,500 | 1,000 | 500 |
| Service contacts | 4,000 | 12,000 | 3,000 | 1,000 |

**ABC-allocated cost to serve (USD K)**

| Activity | A | B | C | D | Total |
| --- | --- | --- | --- | --- | --- |
| Order processing | 50 | 200 | 75 | 75 | 400 |
| Pick and pack | 240 | 360 | 180 | 120 | 900 |
| Outbound transport | 100 | 800 | 200 | 100 | 1,200 |
| Returns handling | 25 | 150 | 15 | 10 | 200 |
| Storage | 200 | 150 | 100 | 50 | 500 |
| Customer service | 80 | 240 | 60 | 20 | 400 |
| **Total CTS** | **695** | **1,900** | **630** | **375** | **3,600** |

**Traditional versus ABC profitability (USD K)**

| Customer | Revenue | COGS | Gross margin | Traditional CTS (20%) | Traditional profit | Traditional % | ABC CTS | ABC profit | ABC % |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A | 10,000 | 7,500 | 2,500 | 2,000 | 500 | 5.00% | 695 | 1,805 | 18.05% |
| B | 4,000 | 2,800 | 1,200 | 800 | 400 | 10.00% | 1,900 | −700 | −17.50% |
| C | 3,000 | 2,250 | 750 | 600 | 150 | 5.00% | 630 | 120 | 4.00% |
| D | 1,000 | 650 | 350 | 200 | 150 | 15.00% | 375 | −25 | −2.50% |
| **Total** | **18,000** | **13,200** | **4,800** | **3,600** | **1,200** | **6.67%** | **3,600** | **1,200** | **6.67%** |

Total profit is identical under both methods, because ABC reallocates the same cost and does not create or remove it.

**Interpretation**

- Customer A looks like a mediocre 5% account under revenue-based allocation. Its CTS is only 6.95% of revenue, so it earns 18.05%.
- Customer B (e-commerce) looks like the healthiest growth channel at 10% but loses USD 700K. Its CTS is 47.5% of revenue, driven by 8,000 orders, 8,000 deliveries, and 3,000 return cases.
- Customer D has the highest gross margin (35%) but small accounts are served at 37.5% CTS, producing a small loss.
- Customer C is marginally profitable (CTS 21% of revenue).

**Whale curve.** Rank customers by profitability, from most to least profitable, and plot cumulative profit against cumulative revenue. The curve typically rises above 100% of total profit and then declines as loss-making customers are added.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-labelledby="whaleTitle">
<title id="whaleTitle">Customer Profitability Whale Curve (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Customer Profitability Whale Curve (svg_diagram)</text>
<line x1="70" y1="265" x2="590" y2="265" stroke="currentColor" stroke-width="0.5" opacity="0.25" />
<line x1="70" y1="200" x2="590" y2="200" stroke="currentColor" stroke-width="0.5" opacity="0.25" />
<line x1="70" y1="135" x2="590" y2="135" stroke="currentColor" stroke-width="0.5" opacity="0.25" />
<line x1="70" y1="70" x2="590" y2="70" stroke="currentColor" stroke-width="0.5" opacity="0.25" />
<line x1="70" y1="330" x2="590" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="174" x2="590" y2="174" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" opacity="0.6" />
<text x="62" y="334" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<text x="62" y="269" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">500</text>
<text x="62" y="204" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">1,000</text>
<text x="62" y="139" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">1,500</text>
<text x="62" y="74" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">2,000</text>
<line x1="70" y1="330" x2="70" y2="336" stroke="currentColor" />
<line x1="200" y1="330" x2="200" y2="336" stroke="currentColor" />
<line x1="330" y1="330" x2="330" y2="336" stroke="currentColor" />
<line x1="460" y1="330" x2="460" y2="336" stroke="currentColor" />
<line x1="590" y1="330" x2="590" y2="336" stroke="currentColor" />
<text x="70" y="351" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">0%</text>
<text x="200" y="351" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">25%</text>
<text x="330" y="351" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">50%</text>
<text x="460" y="351" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">75%</text>
<text x="590" y="351" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">100%</text>
<text x="330" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Cumulative share of revenue (customers ranked by ABC margin %)</text>
<text x="16" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(-90 16 195)">Cumulative profit (USD K)</text>
<polyline points="70,330 359,95 446,80 474,83 590,174" fill="none" stroke="#2f7fd1" stroke-width="3" />
<circle cx="359" cy="95" r="5" fill="#2f7fd1" />
<circle cx="446" cy="80" r="5" fill="#2f7fd1" />
<circle cx="474" cy="83" r="5" fill="#d1542f" />
<circle cx="590" cy="174" r="5" fill="#d1542f" />
<text x="350" y="90" text-anchor="end" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">A</text>
<text x="440" y="100" text-anchor="end" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">C</text>
<text x="484" y="76" text-anchor="start" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">D</text>
<text x="598" y="178" text-anchor="start" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">B</text>
<text x="420" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Peak: 1,925 (160% of total)</text>
<text x="76" y="166" text-anchor="start" font-family="sans-serif" font-size="12" fill="currentColor">Final total profit: 1,200</text>
</svg>

Customers A and C generate 160% of total profit (1,925). Customers D and B give back 725 of it, leaving the final total of 1,200. [Unverified] Whale curves in published case studies often peak well above 100%, but the shape depends on the business, so treat it as a pattern to test, not a rule.

**Example (Python implementation)**

```python
revenue = {"A": 10000, "B": 4000, "C": 3000, "D": 1000}   # USD thousands
cogs    = {"A": 7500,  "B": 2800, "C": 2250, "D": 650}

pools = {                       # activity: annual cost pool (USD thousands)
    "order_processing": 400,
    "pick_pack": 900,
    "transport": 1200,
    "returns": 200,
    "storage": 500,
    "service": 400,
}
drivers = {                     # activity: driver quantity consumed per customer
    "order_processing": {"A": 2000,  "B": 8000,  "C": 3000,  "D": 3000},
    "pick_pack":        {"A": 40000, "B": 60000, "C": 30000, "D": 20000},
    "transport":        {"A": 1000,  "B": 8000,  "C": 2000,  "D": 1000},
    "returns":          {"A": 500,   "B": 3000,  "C": 300,   "D": 200},
    "storage":          {"A": 2000,  "B": 1500,  "C": 1000,  "D": 500},
    "service":          {"A": 4000,  "B": 12000, "C": 3000,  "D": 1000},
}

rates = {a: pools[a] / sum(drivers[a].values()) for a in pools}      # USD K per driver unit
abc_cts = {c: sum(rates[a] * drivers[a][c] for a in pools) for c in revenue}

trad_rate = sum(pools.values()) / sum(revenue.values())              # overhead as share of revenue
trad_cts = {c: trad_rate * revenue[c] for c in revenue}

print(f"{'Cust':<5}{'Revenue':>9}{'GrossMgn':>10}{'TradCTS':>9}{'TradOP':>8}{'ABC_CTS':>9}{'ABC_OP':>8}{'ABC_OP%':>9}")
total_op = 0.0
for c in revenue:
    gm = revenue[c] - cogs[c]
    total_op += gm - abc_cts[c]
    print(f"{c:<5}{revenue[c]:>9,.0f}{gm:>10,.0f}{trad_cts[c]:>9,.0f}{gm - trad_cts[c]:>8,.0f}"
          f"{abc_cts[c]:>9,.0f}{gm - abc_cts[c]:>8,.0f}{(gm - abc_cts[c]) / revenue[c]:>9.2%}")
print(f"Total operating profit (same under both methods): {total_op:,.0f}")

# Whale curve: rank customers by ABC margin % and accumulate profit
ranked = sorted(revenue, key=lambda c: (revenue[c] - cogs[c] - abc_cts[c]) / revenue[c], reverse=True)
cum = 0.0
for c in ranked:
    cum += revenue[c] - cogs[c] - abc_cts[c]
    print(f"{c}: cumulative profit {cum:,.0f} ({cum / total_op:.0%} of total)")
```

**Output**



```
Cust   Revenue  GrossMgn  TradCTS  TradOP  ABC_CTS  ABC_OP  ABC_OP%
A       10,000     2,500    2,000     500      695   1,805   18.05%
B        4,000     1,200      800     400    1,900    -700  -17.50%
C        3,000       750      600     150      630     120    4.00%
D        1,000       350      200     150      375     -25   -2.50%
Total operating profit (same under both methods): 1,200
A: cumulative profit 1,805 (150% of total)
C: cumulative profit 1,925 (160% of total)
D: cumulative profit 1,900 (158% of total)
B: cumulative profit 1,200 (100% of total)
```

Printed values are rounded. Behavior may vary slightly with Python version and floating-point handling.

#### Minimum Profitable Order Value

A useful by-product of ABC is the order-size threshold. If the per-order cost to serve is $CTS_{order}$ and the gross margin rate is $g$, the break-even order value is:

$$V_{min}=\frac{CTS_{order}}{g}$$

For customer B, CTS per order is 1,900K / 8,000 = $237.50, the average order value is 4,000K / 8,000 = $500, and $g=30\%$. Gross margin per order is $150, giving a loss of $87.50 per order (× 8,000 = −USD 700K, matching the table). Break-even order value is 237.50 / 0.30 ≈ $792. [Inference] This treats per-order cost as constant as order size grows. In practice picking, storage, and returns costs scale partly with size, so the true threshold is lower than a constant-cost estimate suggests and must be tested with a driver-level model.

### From Insight to Action

#### Segmentation Matrix

Combine ABC profitability with the account's strategic value (growth potential, brand or category influence, reference value, capability building).

|  | High strategic value | Low strategic value |
| --- | --- | --- |
| **High pocket margin** | Protect and grow: invest in service, secure multi-year terms | Maintain at low cost: standard service, avoid over-serving |
| **Low pocket margin** | Redesign: re-price, change service model, collaborate on cost drivers | Reduce, reprice, or exit after an avoidable-cost test |

```mermaid
flowchart TD
    S1["Define scope and cost objects<br/>customer, channel, SKU, lane"] --> S2["Build activity dictionary and drivers"]
    S2 --> S3["Extract data from ERP, WMS, TMS, CRM, AR"]
    S3 --> S4["Compute activity rates<br/>TDABC or pool-based ABC"]
    S4 --> S5["Assign costs to cost objects"]
    S5 --> S6["Reconcile to general ledger<br/>and report unused capacity"]
    S6 --> S7["Pocket margin and whale curve"]
    S7 --> S8{"Segment by margin<br/>and strategic value"}
    S8 -->|"High margin, high value"| A1["Protect and grow"]
    S8 -->|"Low margin, high value"| A2["Re-price or redesign service"]
    S8 -->|"High margin, low value"| A3["Maintain at low cost"]
    S8 -->|"Low margin, low value"| A4["Reduce cost, reprice, or exit<br/>after avoidable-cost test"]
    A1 --> S9["Track results and refresh model"]
    A2 --> S9
    A3 --> S9
    A4 --> S9
```

#### Levers

| Lever | Mechanism | Example |
| --- | --- | --- |
| Pricing and fees | Charge for cost-causing behavior | Delivery surcharge, per-order fee, minimum order value, expedite fee |
| Service tiers | Differentiate service by segment value | Standard vs premium delivery windows, order cut-offs |
| Order and delivery policy | Reduce transaction count | Consolidated weekly deliveries, drop-size thresholds |
| Process and technology | Lower activity rates | EDI instead of manual orders, slotting optimization, load planning |
| Channel migration | Move accounts to cheaper channels | Wholesaler or distributor serving small independents |
| Assortment | Remove complexity-heavy items | SKU rationalization, pack-size standardization |
| Contract terms | Align terms with cost | Payment terms, returns allowances, chargeback rules |
| Network | Position inventory and flows by cost | Direct ship vs DC, fulfillment node choice |

#### Example: Repairing Customer B (illustrative)

| Lever | Assumption | Profit impact (USD K) |
| --- | --- | --- |
| Delivery consolidation | Deliveries fall from 8,000 to 5,000 at $100 each | +300 |
| Order handling fee | $30 per order on 8,000 orders, no volume loss | +240 |
| Returns reduction | Return cases fall from 3,000 to 2,000 at $50 each | +50 |
| **Total** |  | **+590** |

Customer B's profit moves from −700 to −110. The account is still unprofitable, so the next step is a price, service-model, or exit discussion. The fee and consolidation assumptions need an elasticity check, because customers may reduce volume or leave.

#### Exit Analysis: Allocated Cost Versus Avoidable Cost

ABC assigns cost, but eliminating a customer removes only costs that are truly avoidable (variable labor, freight, flexible contracts). The remainder is **stranded cost** that is re-absorbed by remaining customers unless capacity is cut. The profit change from exiting customer $c$ is:

$$\Delta\pi_{exit}=-GM_c+AvoidableCTS_c$$

For B, gross margin is USD 1,200K. If only 60% of B's allocated CTS (1,900K) is avoidable, then avoidable CTS is USD 1,140K and:

$$\Delta\pi_{exit}=-1{,}200+1{,}140=-60$$

Exiting B would reduce total profit by USD 60K (the 60% avoidable share is an assumption), even though B shows a loss of 700 under ABC. The decision depends on how fast stranded capacity can be removed or redeployed, which is why repricing and redesign usually precede exit.

### Cost to Serve Across Network Tiers

Cost-to-serve logic applies at every boundary in a multi-tier network, not only at the end customer.

| Relationship | Typical cost-to-serve drivers | Typical levers |
| --- | --- | --- |
| Manufacturer to retailer | Store-direct deliveries, routing-guide compliance, chargebacks, promotions, returns | Delivery consolidation, compliance scorecards, pricing tied to service |
| Distributor to small accounts | Order frequency, small drop sizes, manual ordering | Minimum order values, EDI or portal ordering, channel migration |
| Manufacturer to e-commerce consumer | Lines per order, parcel zones, returns | Fulfillment node choice, returns policy, packaging |
| OEM to Tier 1 (cost of the supplier serving the OEM) | Delivery frequency and narrow time windows, schedule changes, engineering changes, custom packaging, consignment stock, expedites | Frozen horizons, forecast sharing, standard packaging, open-book cost models |
| Tier 1 to Tier 2 | Variant proliferation, small-lot orders, changing specifications | Part standardization, order batching, shared planning |

**Why it matters financially.** Complexity requested by a downstream tier (frequent schedule changes, custom variants, short windows) generates cost upstream. That cost is either recovered in price, absorbed as margin erosion, or pushed further up the chain. [Inference] Lower tiers with tighter credit access are less able to absorb it, so unmanaged complexity can weaken supplier financial health and raise supply risk, although the magnitude varies by industry and contract structure.

**Use in contracts and pricing**

- **Cost-based pricing and open-book arrangements** can use activity rates as an agreed cost basis, with service-level menus (for example, standard vs time-definite delivery) priced from the underlying driver costs.
- **Price floors:** a unit price floor for a given service package is $p_{min}=c_{product}+CTS_{unit}+m_{req}$, where $m_{req}$ is the required margin.
- **Gain-share arrangements** can reward both parties for removing cost drivers (for example, shared savings when delivery frequency falls).
- **Intercompany flows:** where legal entities in one group serve each other (a regional DC serving country sales entities), CTS rates provide a defensible basis for service charges, subject to transfer-pricing review by tax advisors.

### Data Architecture and Implementation

#### Data Sources

| Source system | Data provided |
| --- | --- |
| ERP / general ledger | Resource costs, orders, invoices, revenue, discounts |
| Warehouse management system | Order lines, picks, labor time stamps, storage positions |
| Transportation management system | Shipments, stops, weights, freight invoices, accessorials |
| CRM / service desk | Contacts, cases, exceptions |
| Returns system | Return authorizations, inspection and disposition |
| Accounts receivable | Days sales outstanding, bad debt, disputes |
| Trade promotion system | Rebates, allowances, co-op |
| HR / time systems | Headcount, hours, wage rates |

#### Implementation Steps

1. **Define the decision.** Customer pricing, service-tier design, network changes, and contract negotiation need different granularity.
2. **Select cost objects and the activity dictionary.** Keep the activity list manageable. [Unverified] Practitioners often cite the low tens of activities for a first model, but the right number depends on the business.
3. **Choose drivers** by the trade-off between accuracy and data availability (transaction, duration, intensity).
4. **Compute rates** using pool-based ABC or TDABC with practical capacity.
5. **Assign costs** to cost objects by multiplying rates by consumed driver quantities and adding directly traced costs.
6. **Reconcile** total allocated cost plus unused capacity to the general ledger, so no cost is lost or double counted.
7. **Validate** by sampling driver data, time studies for key activities, and review by operations owners.
8. **Report** pocket margin, whale curves, CTS % of revenue, and cost per order, line, and delivery.
9. **Refresh** rates on a defined cadence (typically quarterly or when capacity or process changes significantly).

**Example (SQL allocation query)**

```sql
-- activity_driver_fact(period_id, customer_id, activity_id, driver_qty)
-- activity_rate(period_id, activity_id, rate)   -- rate = pool cost / total driver quantity
SELECT f.customer_id,
       SUM(r.rate * f.driver_qty) AS allocated_cts
FROM   activity_driver_fact AS f
JOIN   activity_rate        AS r
  ON   r.period_id   = f.period_id
 AND   r.activity_id = f.activity_id
WHERE  f.period_id = '2026-Q3'
GROUP  BY f.customer_id;
```

Syntax and behavior may vary by SQL dialect and warehouse platform. Run a reconciliation query as well, checking that the sum of `allocated_cts` equals the sum of activity pool costs.

### Comparison of Costing Approaches

| Approach | Basis | Strengths | Weaknesses | Best use |
| --- | --- | --- | --- | --- |
| Traditional absorption | Overhead spread by volume, revenue, or labor | Simple, fits statutory reporting | Distorts when cost is complexity-driven | Inventory valuation, simple operations |
| Direct / variable (contribution) costing | Separates variable from fixed cost | Good for short-term decisions | Ignores capacity and long-run cost structure | Short-term pricing, make-or-buy |
| Pool-based ABC | Activity pools and drivers | Reveals cost drivers, better customer and product cost | Maintenance-heavy, interview-based percentages can be subjective | Customer and product profitability |
| TDABC | Capacity cost rate and time equations | Scales, easy to update, exposes idle capacity | Needs time data and process modeling | High-volume, repeatable processes |
| Cost-to-serve model | ABC or TDABC applied to order-to-cash | Directly supports pricing and service design | Depends on data integration across systems | Customer, channel, and network decisions |

### Limitations and Pitfalls

- **Treating allocated cost as avoidable cost.** Exit and pruning decisions must use an avoidable-cost test, as in the exit analysis.
- **Too many activities or drivers.** Model complexity raises maintenance cost and lowers trust.
- **Averages hiding variance.** A single rate per delivery masks zone, density, and time-window differences. Segment rates where the spread is material.
- **Stale rates.** Capacity, wages, fuel, and process changes make old rates misleading.
- **Subjective time estimates.** Prefer system time stamps and sampling over interview percentages.
- **Arbitrary allocation of facility-sustaining cost.** It contaminates customer decisions. Show it as a separate layer.
- **Ignoring behavior and elasticity.** Fees and policy changes can reduce volume or trigger churn, so model the response.
- **Ignoring strategic value.** Low-margin accounts can anchor categories, provide reference value, or absorb fixed costs that otherwise fall on others.
- **Capacity basis errors.** Rates on budgeted rather than practical capacity can cause the death spiral and make customers appear more expensive in slack periods.
- **Mixing management and statutory views.** [Inference] ABC outputs are generally management information. Whether any ABC-based figure is acceptable for external inventory valuation depends on the applicable accounting standard and auditor view, so verify with finance and audit teams.
- **One-time analysis.** A snapshot decays. Build a repeatable refresh process with an accountable owner.

### Key Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| CTS % of revenue | CTS divided by revenue | Cross-customer comparison |
| Cost per order / line / delivery / case | Activity-level unit costs | Benchmarking and trend |
| Pocket margin % | Pocket margin divided by revenue | Profitability ranking |
| Share of loss-making customers | Count and revenue of customers with negative pocket margin | Portfolio health |
| Whale curve peak | Maximum cumulative profit as % of total | Size of cross-subsidy |
| Unused capacity % and cost | Idle practical capacity | Resource decisions |
| Minimum profitable order value | CTS per order divided by gross margin rate | Policy thresholds |
| Fee recovery rate | CTS-based fees collected versus cost caused | Pricing effectiveness |

**Conclusion**

Activity Based Costing replaces volume-based overhead allocation with a causal model of how resources flow to activities and then to customers, channels, products, and lanes. Time-Driven ABC makes the model scalable and exposes unused capacity. Cost to Serve applies the same logic to order-to-cash and logistics, producing pocket margin, whale curves, and order thresholds that show where value is created and where it leaks. The worked example shows how a customer that looks acceptable under revenue-based allocation can lose a large share of its gross margin once driver-based costs are assigned, while the largest account is much more profitable than it appeared. Because allocated cost is not avoidable cost, good decisions pair ABC with avoidable-cost tests, elasticity checks, and strategic-value assessment. Across multi-tier networks, the same logic clarifies who creates complexity, who pays for it, and how pricing, contracts, and service design can realign cost with value.

**Related Topics**

- Time-Driven ABC capacity modeling and practical capacity estimation
- Pocket price waterfall and trade-spend analytics
- Customer and channel segmentation for service-tier design
- Total cost of ownership and landed cost modeling
- Network design and fulfillment node economics
- Transportation cost modeling (accessorials, drop size, density)
- Supplier cost-to-serve, open-book costing, and should-cost analysis
- Working capital, days sales outstanding, and customer credit economics
- Pricing and contract design linked to cost drivers
- Avoidable cost, stranded cost, and customer exit decisions
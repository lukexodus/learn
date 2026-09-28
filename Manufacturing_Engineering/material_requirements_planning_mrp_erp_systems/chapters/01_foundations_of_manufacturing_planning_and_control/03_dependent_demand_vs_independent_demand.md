## Dependent Demand vs Independent Demand


### Introduction

Every inventory-planning decision begins with a classification question: **is the demand for this item determined by the market, or by the plan for something else?** The answer decides which planning technique applies.

- **Independent demand** is demand for an item that is **not derived from the demand for any other item** planned by the firm. It originates outside the planning system (customers, distributors, other plants treated as customers) and must be **forecast or taken from customer orders**.
- **Dependent demand** is demand for an item that is **directly derived from the planned production of a higher-level parent item** (or from the planned consumption of that item in a process). It is **calculated**, not forecast, using the bill of material (BOM) and the parent's schedule.

This distinction is the theoretical foundation of MRP. Joseph Orlicky's central argument was that treating component demand as if it were independent, using statistical reorder-point methods, produces systematic errors because component demand is **lumpy, predictable, and coupled to parent schedules**. MRP replaces forecasting of components with **calculation** of components.

**Key Points**

- Independent demand is **forecast**; dependent demand is **calculated**.
- Independent demand is typically **continuous and roughly stable**; dependent demand is typically **discrete, lumpy, and time-phased**.
- The classification is about the **relationship between items**, not the physical nature of the item. The same part can be both independent and dependent at once.
- MRP, BOM explosion, and lot sizing are tools for dependent demand. Reorder point, EOQ-style, and safety-stock models are tools for independent demand.

---

### Definitions and Formal Characterization

**Independent demand**

Demand whose magnitude and timing are governed by factors outside the firm's production plan:

- Finished goods sold to customers
- Spare parts and service parts sold to customers
- Items shipped to another plant or distribution center when that location is modeled as a customer
- Maintenance, repair, and operating (MRO) supplies consumed by the plant but not built into a product
- Promotional or sample quantities determined by marketing

**Dependent demand**

Demand fully determined by the schedule of one or more parents:

- Components, subassemblies, and raw materials used in a manufactured product
- Packaging materials used per finished unit
- Ingredients in a recipe or formula
- Co-products and by-products, which are determined by process yield rather than market demand

**Formal relationship**

If item $j$ is a component of parent items $i \in P(j)$, with quantity-per $q_{ij}$ (the number of units of $j$ needed per unit of $i$), then the gross requirement for $j$ in period $t$ is:

$$GR_{j,t} = \sum_{i \in P(j)} q_{ij} \cdot PO_{i,t} + ID_{j,t}$$

where $PO_{i,t}$ is the **planned order release** of parent $i$ in period $t$ (already offset by the parent's lead time), and $ID_{j,t}$ is any **independent demand** for $j$ itself, such as a service-part order.

The first term is dependent demand and is computed. The second term is independent demand and must be forecast or booked from orders.

---

### Core Differences

| Dimension | Independent Demand | Dependent Demand |
| --- | --- | --- |
| Source | Market, customers, external | Parent item's production or consumption plan |
| Determination | Forecast plus customer orders | Calculated from BOM and parent schedule |
| Uncertainty | High; forecast error is inherent | Low in principle; error inherited from parent plan and BOM accuracy |
| Pattern | Continuous, approximately smooth | Discrete, lumpy, intermittent |
| Time structure | Uniform over time (statistically) | Time-phased, with exact timing tied to parent lead-time offsets |
| Typical items | Finished goods, service parts, MRO | Components, subassemblies, raw materials |
| Planning logic | Statistical inventory control | MRP (gross-to-net, lot sizing, offsetting) |
| Safety stock role | Central, buffers forecast error | Limited and selective; used mainly for supply or yield uncertainty |
| Replenishment trigger | Inventory position falls to a reorder point | Net requirement appears in a time bucket |
| Order quantity logic | EOQ, fixed order quantity, order-up-to level | Lot-for-lot, period order quantity, part period balancing, and others |
| Data foundation | Demand history, service target, lead-time distribution | BOM, routing, lead times, inventory and open-order records |
| Visibility to suppliers | Aggregate rate | Explicit dates and quantities |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Independent vs Dependent Demand in a Product Structure (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Independent vs Dependent Demand in a Product Structure (svg_diagram)</text>
<rect x="330" y="50" width="240" height="60" rx="6" fill="#dbe8f7" stroke="#4a78b5" />
<text x="450" y="76" text-anchor="middle" font-weight="bold">Bicycle (end item)</text>
<text x="450" y="94" text-anchor="middle" font-size="11">INDEPENDENT: forecast + orders</text>
<rect x="90" y="180" width="200" height="60" rx="6" fill="#dff0df" stroke="#4f9a4f" />
<text x="190" y="206" text-anchor="middle" font-weight="bold">Wheel Assembly (x2)</text>
<text x="190" y="224" text-anchor="middle" font-size="11">DEPENDENT: calculated</text>
<rect x="350" y="180" width="200" height="60" rx="6" fill="#dff0df" stroke="#4f9a4f" />
<text x="450" y="206" text-anchor="middle" font-weight="bold">Frame (x1)</text>
<text x="450" y="224" text-anchor="middle" font-size="11">DEPENDENT: calculated</text>
<rect x="610" y="180" width="200" height="60" rx="6" fill="#fbecd9" stroke="#c98a3d" />
<text x="710" y="206" text-anchor="middle" font-weight="bold">Brake Pad (x2 + spares)</text>
<text x="710" y="224" text-anchor="middle" font-size="11">BOTH: dependent + independent</text>
<rect x="20" y="320" width="150" height="55" rx="6" fill="#dff0df" stroke="#4f9a4f" />
<text x="95" y="345" text-anchor="middle" font-weight="bold">Rim (x1)</text>
<text x="95" y="362" text-anchor="middle" font-size="11">DEPENDENT</text>
<rect x="190" y="320" width="150" height="55" rx="6" fill="#dff0df" stroke="#4f9a4f" />
<text x="265" y="345" text-anchor="middle" font-weight="bold">Spoke (x36)</text>
<text x="265" y="362" text-anchor="middle" font-size="11">DEPENDENT</text>
<rect x="580" y="320" width="150" height="55" rx="6" fill="#dbe8f7" stroke="#4a78b5" />
<text x="655" y="345" text-anchor="middle" font-weight="bold">Service Spares</text>
<text x="655" y="362" text-anchor="middle" font-size="11">INDEPENDENT (aftermarket)</text>
<line x1="450" y1="110" x2="190" y2="180" stroke="#333" marker-end="url(#a1)" />
<line x1="450" y1="110" x2="450" y2="180" stroke="#333" marker-end="url(#a1)" />
<line x1="450" y1="110" x2="710" y2="180" stroke="#333" marker-end="url(#a1)" />
<line x1="190" y1="240" x2="95" y2="320" stroke="#333" marker-end="url(#a1)" />
<line x1="190" y1="240" x2="265" y2="320" stroke="#333" marker-end="url(#a1)" />
<line x1="655" y1="320" x2="700" y2="240" stroke="#333" stroke-dasharray="4 3" marker-end="url(#a1)" />

<text x="450" y="430" text-anchor="middle" font-size="12">Solid arrows: BOM explosion (parent drives child). Dashed arrow: external demand on a component.</text>

<text x="450" y="450" text-anchor="middle" font-size="12">An item can be dependent and independent simultaneously; its gross requirement is the sum.</text>

</svg>

---

### Why Dependent Demand Is Different

#### Derived demand is deterministic given the parent plan

Once the MPS (or a parent's planned order) is fixed, the demand for every component is **known arithmetically**. There is no need to forecast the number of spokes; it equals 36 per wheel times the number of wheels planned.

$$\text{Spoke requirement} = 36 \times \text{Wheels planned}$$

Uncertainty does not vanish. It shifts upstream: it resides in the MPS (which depends on a forecast) and in the accuracy of BOM quantities, yields, and lead times.

#### Lumpiness and the batching effect

Parent production occurs in **lots**. A single parent order of 500 units creates a requirement for components in **one period** (the release date of that lot), followed by many periods with **zero** requirement.

Consider an end item with steady weekly demand of 100 units, produced in lots of 500 every fifth week, with a component quantity-per of 2.

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| End item demand (independent) | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 |
| End item lot release | 500 | 0 | 0 | 0 | 0 | 500 | 0 | 0 | 0 | 0 |
| Component gross requirement (dependent) | 1,000 | 0 | 0 | 0 | 0 | 1,000 | 0 | 0 | 0 | 0 |

The end item shows smooth demand of 100 per week; the component shows a burst of 1,000 followed by four empty weeks. Average component demand is 200 per week, but no single week looks like the average. A reorder-point rule built on the average would repeatedly be wrong: it would either hold stock through the four empty weeks (waste) or trigger too late for the burst (shortage).

**Coefficient of variation amplification**

Define the coefficient of variation as $CV = \sigma / \mu$. In the example above, the end item has $CV = 0$ and the component gross requirement, with values $\{1000, 0, 0, 0, 0\}$ repeating, has mean 200 and population standard deviation:

$$\sigma = \sqrt{\frac{(1000-200)^2 + 4(0-200)^2}{5}} = \sqrt{\frac{640{,}000 + 160{,}000}{5}} = \sqrt{160{,}000} = 400$$

so $CV = 400 / 200 = 2$. Lot sizing at a parent **converts smooth demand into highly variable component demand**.

#### Demand amplification through levels

When multiple levels each apply lot sizing, the burstiness compounds: the lot at level 1 generates requirements that are further grouped into lots at level 2, and so on. This is one mechanism behind what practitioners call **MRP nervousness** and is conceptually related to the **bullwhip effect** in supply chains, although the bullwhip effect is usually attributed to forecast updating, order batching, price fluctuation, and rationing across independent organizations.

#### Predictability of timing

Because dependent demand is tied to parent release dates, **the timing is known to the bucket**. This lets planners:

- Order exactly when needed rather than holding continuous safety stock
- Coordinate multiple components so they arrive together for the same parent order (avoiding partial kits)
- Communicate exact dates to suppliers

---

### Planning Techniques for Independent Demand

Independent demand items are planned with **statistical inventory models** because their demand is uncertain and approximately continuous.

#### Forecasting

Time-series (moving average, exponential smoothing, trend and seasonal models), causal, and judgmental methods estimate future demand. Forecast error is measured with:

$$MAD = \frac{1}{n}\sum_{t=1}^{n} |A_t - F_t|, \qquad MAPE = \frac{100\%}{n}\sum_{t=1}^{n}\left|\frac{A_t - F_t}{A_t}\right|$$



$$\text{Bias} = \frac{1}{n}\sum_{t=1}^{n}(A_t - F_t)$$

where $A_t$ is actual demand and $F_t$ is the forecast.

#### Economic Order Quantity (EOQ)

Under constant known demand rate $D$, ordering (or setup) cost $S$ per order, and holding cost $H$ per unit per year:

$$Q^{*} = \sqrt{\frac{2DS}{H}}$$

**Example**: $D = 12{,}000$ units per year, $S = \$50$ per order, $H = \$3$ per unit per year.

$$Q^{*} = \sqrt{\frac{2 \times 12{,}000 \times 50}{3}} = \sqrt{400{,}000} \approx 632 \text{ units}$$

Note the dollar sign escaped in prose above via backslash so it does not trigger math mode. EOQ assumes constant, continuous demand, which is exactly the assumption dependent demand violates.

#### Reorder Point (ROP) and Safety Stock

Continuous-review $(s, Q)$ policy: when **inventory position** (on-hand plus on-order minus backorders) falls to $s$, order $Q$.

$$ROP = \bar{d} \cdot L + SS$$



$$SS = z \cdot \sigma_{d} \sqrt{L}$$

where $\bar{d}$ is mean demand per period, $L$ is lead time in periods, $\sigma_d$ is the standard deviation of demand per period, and $z$ is the standard normal quantile for the target cycle service level. This assumes demand in each period is independent and identically distributed and lead time is constant; if lead time is variable:

$$SS = z\sqrt{L\,\sigma_d^2 + \bar{d}^{\,2}\sigma_L^2}$$

**Example**: $\bar{d} = 100$ per week, $\sigma_d = 20$, $L = 4$ weeks, target service level 95% ($z \approx 1.645$).

$$SS = 1.645 \times 20 \times \sqrt{4} = 65.8 \approx 66$$



$$ROP = 100 \times 4 + 66 = 466$$

#### Periodic Review $(R, S)$ Policy

Every $R$ periods, order enough to bring inventory position up to an order-up-to level $S$:

$$S = \bar{d}(R + L) + z\,\sigma_d\sqrt{R + L}$$

#### Newsvendor Model (single-period items)

$$Q^{*} = F^{-1}\!\left(\frac{C_u}{C_u + C_o}\right)$$

where $C_u$ is the underage cost, $C_o$ is the overage cost, and $F$ is the demand cumulative distribution function. Relevant for perishable or seasonal independent-demand items.

**Where these techniques belong**

| Technique | Suitable Item Class |
| --- | --- |
| Forecasting, ROP, EOQ, periodic review, newsvendor | Independent demand items |
| MRP with lot sizing | Dependent demand items |

---

### Planning Techniques for Dependent Demand: MRP

Dependent demand is planned by **exploding the parent schedule through the BOM** and **netting** against inventory.

**Logic per item, per period**

1. **Gross requirements** (dependent from parent releases plus any independent demand)
2. **Net requirements**
3. **Planned order receipt** (after lot sizing)
4. **Planned order release** (offset by lead time)

$$NR_t = \max\!\left(0,\; GR_t + SS - POH_{t-1} - SR_t\right)$$



$$POH_t = POH_{t-1} + SR_t + PR_t - GR_t$$

where $POH_t$ is projected on-hand at the end of period $t$, $SR_t$ is scheduled receipts, and $PR_t$ is planned order receipts. Planned order release in period $t$ equals planned order receipt in period $t + LT$.

**Worked example: bicycle wheel assembly**

Master schedule for Bicycle: 100 units required in week 6 (assembly lead time 1 week). Wheel Assembly is used 2 per bicycle, lead time 2 weeks, on-hand 40, lot-for-lot, no safety stock.

Bicycle planned order release: 100 in week 5.

Wheel Assembly:

| Week | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Gross requirements | 0 | 0 | 0 | 0 | 200 | 0 |
| Scheduled receipts | 0 | 0 | 0 | 0 | 0 | 0 |
| Projected on-hand (start 40) | 40 | 40 | 40 | 40 | 0 | 0 |
| Net requirements | 0 | 0 | 0 | 0 | 160 | 0 |
| Planned order receipt | 0 | 0 | 0 | 0 | 160 | 0 |
| Planned order release | 0 | 0 | 160 | 0 | 0 | 0 |

Week 5: gross 200 minus on-hand 40 gives net 160. Lead time of 2 weeks places the release in week 3.

Spoke (36 per wheel assembly, lead time 3 weeks, on-hand 2,000, lot-for-lot):

Gross requirement in week 3 equals $36 \times 160 = 5{,}760$. Net requirement is $5{,}760 - 2{,}000 = 3{,}760$ in week 3. The planned order receipt is 3,760 in week 3 and the planned order release is in week 0 (the present or earlier, which triggers an **action message** if the release date is in the past).

This produces exact quantities and dates without forecasting the spokes.

```mermaid
flowchart TD
    A[Bicycle: MPS 100 in week 6] --> B[Bicycle release 100 in week 5]
    B -->|x2, BOM explosion| C[Wheel Assembly gross req 200 in week 5]
    C -->|net against 40 on hand| D[Net 160, release in week 3]
    D -->|x36, BOM explosion| E[Spoke gross req 5,760 in week 3]
    E -->|net against 2,000 on hand| F[Net 3,760, release in week 0]
    F --> G{Release date in the past?}
    G -->|yes| H[Action message: expedite or reschedule]
    G -->|no| I[Firm and release order]
```

---

### Items That Are Both Independent and Dependent

Many items have two demand streams. The most common cases:

| Case | Independent Component | Dependent Component |
| --- | --- | --- |
| Service parts | Aftermarket orders for replacement brake pads | Brake pads consumed by bicycle assembly |
| Intermediate shared with sales | Subassembly sold as a standalone kit | Same subassembly used in a higher-level product |
| Inter-plant transfer | Demand from another plant modeled as customer | Parent demand at the local plant |
| Sample and promotional quantities | Marketing samples of a component | Component usage in production |

**Gross requirement for a mixed item**

$$GR_{j,t} = \underbrace{\sum_{i \in P(j)} q_{ij}\,PO_{i,t}}_{\text{dependent (calculated)}} + \underbrace{FC_{j,t}}_{\text{independent (forecast or orders)}}$$

**Example**: Brake pad usage in production is 2 per bicycle. Week 5 bicycle release is 100. Service parts forecast is 30 per week.

$$GR_{\text{pad},5} = 2 \times 100 + 30 = 230$$

**Implementation notes**

- In most ERP systems, the independent demand for a component is entered as a **planned independent requirement** or as **sales orders and forecasts against the component itself**, and is netted together with dependent demand in the MRP run.
- The two streams are usually **kept distinct for reporting** (for example, service versus production consumption), while **planned together** for supply.
- Safety stock, when used, is often sized considering only the **independent portion** (the uncertain part), with dependent portion planned exactly. [Inference: this is a common practice, but companies differ in how they set safety stock on mixed items.]

---

### Statistical Properties Compared

| Property | Independent (typical) | Dependent (typical) |
| --- | --- | --- |
| Distribution assumption | Approximately normal, Poisson, or other continuous or count distribution | Highly skewed, intermittent, with many zero-demand periods |
| Autocorrelation | Often present (trend, seasonality) | Determined by parent lot structure |
| Coefficient of variation | Moderate | Often high at lower levels because of lot batching |
| Suitability of averages | Good | Poor, averages hide timing |
| Usefulness of safety stock | High | Low, except for supply, yield, or scrap uncertainty |

**Why average-based methods fail for dependent demand**

Statistical methods such as ROP assume that consumption **drains stock smoothly**, so that the moment the reorder point is crossed represents an average drain. For dependent demand, stock is either **untouched** (between parent lots) or **consumed in a single step** (when a parent lot is released). The reorder point may be crossed by a single large requirement, and the time of the requirement is **already known** from the parent schedule, so waiting for the trigger throws away information.

**Illustration**

Component on-hand is 1,200 and the reorder point is 800. A parent lot releases and consumes 1,000 units instantly, dropping the stock to 200, far below the ROP. The reorder is placed only after the stock has been consumed, whereas MRP would have placed the order **lead-time earlier**, when the parent lot's planned release first appeared in the plan.

---

### Inventory Consequences and Safety Stock Strategy

**Independent demand items**

- Safety stock is essential because forecast error is the main source of stockouts.
- Service level targets (cycle service level, fill rate) drive stock sizing.
- Cycle stock is determined by order quantity; safety stock by demand and lead-time variability.

**Dependent demand items**

- **Default: no safety stock** on components whose demand is fully determined by the parent schedule and whose supply is reliable.
- Buffers, when needed, address **supply-side uncertainty**: supplier lead-time variance, yield loss, scrap, and inventory record error.

Common alternatives to quantity-based safety stock in MRP:

| Buffer Type | Mechanism | Suitable For |
| --- | --- | --- |
| Safety stock | Hold extra units; MRP treats it as a reserve to be maintained | Unreliable supplier quantity or yield |
| Safety lead time | Schedule receipts earlier than the need date | Uncertain lead time or timing |
| Yield or scrap allowance | Inflate planned quantity by a shrinkage factor | Process yield losses |
| Overplanning (planning BOM percentage) | Inflate option or component quantities beyond expected share | Option-mix uncertainty at the MPS |

**Yield-adjusted planned quantity**

$$Q_{\text{planned}} = \frac{Q_{\text{net}}}{y}$$

where $y$ is the expected process yield (for example, $y = 0.95$ for a 5% expected loss). This assumes the yield estimate is stable.

**Key Points**

- Holding safety stock on **every** component multiplies inventory across levels because each level buffers independently and the buffers accumulate.
- Concentrating buffers on the **end item** (or on selected decoupling points) protects service without inflating component inventory. [Inference: this is standard guidance in MRP practice, and its effectiveness depends on lead times and mix variability.]

---

### Identifying the Demand Type in Practice

**Classification questions**

1. Is the requirement created by an order or plan for a parent item that the firm itself controls? If yes, it is dependent.
2. Can the quantity and date be computed from the BOM? If yes, it is dependent.
3. Does the demand come from outside the planning system (customers, forecasts, other organizations)? If yes, it is independent.
4. Is the item consumed without becoming part of a planned product (MRO supplies, tooling, lubricants)? It is treated as independent (usually managed with min/max or reorder-point rules).

**Classification table**

| Item | Context | Classification |
| --- | --- | --- |
| Finished bicycle | Sold to customers | Independent |
| Spoke | Built into wheel | Dependent |
| Spoke | Also sold as replacement part | Both |
| Cutting oil for CNC machines | Consumed by plant, not per unit produced | Independent (MRO) |
| Corrugated shipping carton | One per finished unit | Dependent |
| Machine tooling inserts | Consumed with usage but not in the BOM | Independent (typically) |
| Chemical ingredient | Per batch in a recipe | Dependent |
| By-product from a process | Determined by main product yield | Dependent (on process) |
| Component sold to another firm | Customer order | Independent |
| Finished item shipped to a distribution center | Modeled as customer of the plant | Independent at the plant, dependent on the network plan at the enterprise level |

**Edge case: perspective**

Classification depends on the **planning scope**. A distribution center's replenishment order to a factory is **dependent** demand from the enterprise's perspective if a network plan drives it, but **independent** from the factory's perspective if the DC places orders based on its own forecasts and policies. Distribution Requirements Planning (DRP) extends MRP logic to convert a DC's independent customer demand into **dependent** demand on the upstream plant.

**Edge case: low-value or bulk items**

Cheap items such as fasteners, adhesives, and lubricants used in every product are technically dependent demand, but tracking them through the BOM may cost more than the inventory they represent. Such items are often designated **C-items**, **bulk issue**, **floor stock**, or **phantom/consumable** items and managed by reorder point or two-bin/kanban systems. [Inference: the cut-off point is a business decision that varies by company.]

---

### Interaction with the Planning Hierarchy

| Level | Role of Independent Demand | Role of Dependent Demand |
| --- | --- | --- |
| Demand management | Primary domain: forecasts, orders, order promising | Not applicable (except for service parts of components) |
| S&OP / production plan | Aggregate family-level independent demand drives the plan | Aggregate resource requirements are derived from the plan |
| MPS | End-item independent demand (forecast and orders) is netted to create the master schedule | Not planned at this level |
| MRP | Enters as independent requirements on components (service parts, samples) | Primary domain: gross-to-net calculation, lot sizing, offsetting |
| CRP / shop floor | Not applicable | Derived work-center loads from planned and open orders |
| Purchasing | Independent purchases (MRO) via reorder rules | Dependent purchases from MRP planned orders |

The **MPS is the boundary**: it is where independent demand (forecast and customer orders) is converted into a supply plan, and from that point downward, demand is dependent.

---

### Special Structures Affecting the Distinction

**Planning bills of material and options**

For make-to-order or assemble-to-order products, the MPS is often set at the **option or module** level, not at the finished-item level. The percentage of orders expected to choose each option becomes a **planning percentage**. Component demand is then dependent on the option's MPS, but the option mix itself is an independent-demand forecast.

$$MPS_{\text{option},t} = \text{Family MPS}_t \times p_{\text{option}}\,(1 + \text{overplan\%})$$

where $p_{\text{option}}$ is the historical take-rate and the overplan factor adds a buffer against mix uncertainty. This is one way the boundary between dependent and independent demand is managed for configurable products.

**Phantom items**

A phantom is a subassembly that is built and consumed immediately, never stocked. MRP **passes its requirements through** to its components at the same lead-time bucket, treating the phantom's dependent demand as directly on the lower-level parts.

**Co-products and by-products**

In process industries, a single production run yields multiple outputs in fixed or variable proportions. Demand for the co-product is not independent of the main product's schedule; supply of the co-product is derived, and its planning is dependent on the main product's plan rather than on its own forecast, unless the co-product's market demand exceeds what the joint process yields.

**Kanban and pull systems**

In repetitive environments, kanban replenishes components based on actual downstream consumption rather than MRP-computed releases. This **treats component demand as a pull signal** rather than a calculated schedule. MRP can still be used at higher levels (for planning suppliers and capacity) while kanban governs execution. [Inference: the exact division of labor differs between organizations.]

---

### Comparison of Planning Approaches on One Item

To illustrate the practical consequence of misclassification, consider a component with the following weekly requirement pattern generated by parent lots (dependent demand):

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Requirement | 0 | 400 | 0 | 0 | 0 | 400 | 0 | 0 |

Mean demand is 100 per week. Lead time is 2 weeks, current on-hand 450.

**Reorder-point approach (misapplied)**

- $ROP = 100 \times 2 + SS$. Assume $SS = 50$, so $ROP = 250$.
- Week 2: requirement of 400 depletes the stock: $450 - 400 = 50$ on hand. Below ROP, order is triggered in week 2 with a lead time of 2 weeks and delivery in week 4.
- Week 6: requirement of 400 is met by the order that arrived in week 4 only if the order quantity covers it. On-hand is $50 + Q$. If $Q = 400$, on-hand is 450, and week 6 leaves 50.
- Result: this approach works only by luck of quantity sizing, carries excess for four idle weeks, and cannot see requirements in advance.

**MRP approach (correctly applied)**

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross requirements | 0 | 400 | 0 | 0 | 0 | 400 | 0 | 0 |
| Projected on-hand | 450 | 50 | 50 | 50 | 50 | 0 | 0 | 0 |
| Net requirements | 0 | 0 | 0 | 0 | 0 | 350 | 0 | 0 |
| Planned order receipt | 0 | 0 | 0 | 0 | 0 | 350 | 0 | 0 |
| Planned order release | 0 | 0 | 0 | 0 | 350 | 0 | 0 | 0 |

MRP orders **exactly 350** units, **exactly 2 weeks before** need (week 4 release for week 6 receipt shown here in week 5; correcting: with a 2-week lead time, the week 6 receipt requires a release in week 4). The correct release row therefore places 350 in week 4, and the receipt in week 6. In either case, MRP orders the precise net quantity at the precise time and holds no reorder-point stock.

**Corrected planned order release row**

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Planned order release | 0 | 0 | 0 | 350 | 0 | 0 | 0 | 0 |

---

### Common Pitfalls and Misconceptions

| Pitfall | Explanation | Remedy |
| --- | --- | --- |
| Forecasting component demand that MRP could calculate | Introduces forecast error into an item whose requirement is known | Forecast only at MPS level; calculate components |
| Applying ROP and EOQ to dependent items | Ignores lumpiness and known timing; inflates inventory | Use MRP for dependent items; reserve statistical methods for independent items |
| Ignoring independent demand on components | Service-part orders are not in the parent schedule and cause stockouts | Enter independent requirements on the component; net together with dependent demand |
| Holding safety stock at every level | Buffer accumulation across levels inflates inventory | Buffer at end items or decoupling points; use safety lead time selectively |
| Wrong BOM quantity-per | Errors propagate multiplicatively down the structure | Maintain BOM accuracy; engineering change control |
| Treating all parts as dependent regardless of cost | Tracking low-value items through BOM is costly | Use bulk issue, floor stock, or kanban for C-items |
| Confusing "dependent" with "predictable" | Dependent demand is calculable only to the extent the MPS is stable | Use time fences and stable master schedules |
| Assuming dependent demand has no uncertainty | Uncertainty is inherited from the MPS forecast, yield, and lead times | Manage variability at the MPS, supplier, and process level |

---

### ERP Implementation Considerations

**Item master attributes tied to demand type**

| Attribute | Purpose | Typical Setting for Dependent Items | Typical Setting for Independent Items |
| --- | --- | --- | --- |
| Planning method or MRP type | Selects planning logic | MRP-driven (net requirements planning) | Reorder point or forecast-based planning |
| Lot-size procedure | Order quantity rule | Lot-for-lot, periodic, or fixed with rounding | EOQ, fixed order quantity |
| Safety stock | Buffer | Often zero or small | Set from service-level calculation |
| Reorder point | Trigger | Not used | Set from lead-time demand plus safety stock |
| Forecast model | Predicts independent demand | Not used for pure dependent items | Required |
| Planning time fence | Change control | Set based on product lead time | Usually shorter or not applicable |
| Consumption mode | How forecasts are consumed by orders | For MPS items | For independent items |

Names of parameters and their availability vary by ERP product and version; the concepts above are general.

**MRP run treatment**

- Sales orders and forecasts on end items are **independent requirements**.
- Planned and firmed production orders create **dependent requirements** on their components (reservations).
- Independent requirements on components (service orders, samples) are netted together with dependent requirements.
- Pegging (where-used tracing from a supply back to its demand source) allows users to see whether a requirement is dependent (traced to a parent order) or independent (traced to a customer order or forecast).

**Reporting**

Separate reporting of dependent versus independent consumption supports: service-part fill-rate tracking, cost allocation, and better forecast accuracy measurement (forecast error should be evaluated on independent demand only).

---

### Extended Example: Mixed Item Through a Full MRP Record

**Setup**: Item P (brake pad). Lead time 1 week, lot-for-lot, safety stock 20, on-hand 100, scheduled receipt 60 in week 2.

- Dependent demand from bicycle assembly releases: week 3 = 200, week 5 = 240.
- Independent service-part demand: 30 per week in weeks 1 through 6.

| Week | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Dependent requirements | 0 | 0 | 200 | 0 | 240 | 0 |
| Independent requirements | 30 | 30 | 30 | 30 | 30 | 30 |
| **Gross requirements** | 30 | 30 | 230 | 30 | 270 | 30 |
| Scheduled receipts | 0 | 60 | 0 | 0 | 0 | 0 |
| Projected on-hand before planned receipt | 70 | 100 | -130 | -160 |  |  |
| Net requirements (with SS = 20) | 0 | 0 | 150 | 30 | 270 | 30 |
| Planned order receipt (lot-for-lot) | 0 | 0 | 150 | 30 | 270 | 30 |
| Projected on-hand (end) | 70 | 100 | 20 | 20 | 20 | 20 |
| Planned order release (LT = 1) | 0 | 150 | 30 | 270 | 30 | 0 |

**Verification of week 3**: Projected on-hand at end of week 2 is $100 - 30 + 60 - 30 = 100$. Week 3 gross is 230; to end week 3 with 20 safety stock, we need $230 + 20 - 100 = 150$ net. After the planned receipt, projected on-hand is $100 + 150 - 230 = 20$, matching the row above.

Weeks 4 through 6 follow the same logic; each week's net equals gross because on-hand sits exactly at safety stock (20). The example demonstrates that the lot-for-lot planned orders track **the sum of both demand streams**, and the safety stock of 20 buffers the **independent** stream's uncertainty.

---

### Summary Comparison for Review

| Question | Independent Demand | Dependent Demand |
| --- | --- | --- |
| Where does the number come from? | Forecast, customer order | BOM explosion of parent plan |
| Is it uncertain? | Yes, inherently | Inherits uncertainty from parent plan |
| Best planning tool | Forecasting plus ROP, EOQ, periodic review | MRP |
| Typical items | Finished goods, spares, MRO | Components, subassemblies, raw materials |
| Demand shape | Smooth and continuous | Lumpy and time-phased |
| Role of safety stock | Central | Limited, for supply or yield risk |
| Data most critical | Demand history, lead-time variability | BOM, routing, lead-time and inventory accuracy |
| Failure mode of the wrong method | Stockouts or excess due to ignoring variability | Excess inventory and shortages due to ignoring timing |

**Conclusion**

Independent demand originates outside the planning system and must be **forecast**; dependent demand is generated **inside** the planning system by parent schedules and is **calculated**. The two have different statistical profiles: independent demand is smooth and uncertain, while dependent demand is lumpy, time-phased, and deterministic once the parent plan is fixed. Consequently, independent items are managed with statistical inventory models and safety stock, and dependent items with MRP's gross-to-net logic, lot sizing, and lead-time offsetting. Real items are frequently **both**, so gross requirements must combine calculated and forecast streams. The master production schedule is the pivot point at which forecast and order-based demand is converted into a supply plan and everything below it becomes calculable.

---

**Related Topics**

- Bill of Material structures and quantity-per relationships
- Master Production Schedule and available-to-promise
- MRP logic: gross-to-net, lot-sizing techniques, and lead-time offsetting
- Safety stock, safety lead time, and yield allowances in MRP
- Forecasting methods and forecast error measurement
- Continuous-review and periodic-review inventory policies (EOQ, ROP, order-up-to)
- Distribution Requirements Planning (DRP) and multi-echelon demand derivation
- Planning BOMs, option overplanning, and assemble-to-order strategy
- MRP nervousness, lumpiness, and the bullwhip effect
- Kanban, pull systems, and hybrid MRP/pull environments
- Service parts planning and mixed demand items
- ABC classification and management of low-value dependent items
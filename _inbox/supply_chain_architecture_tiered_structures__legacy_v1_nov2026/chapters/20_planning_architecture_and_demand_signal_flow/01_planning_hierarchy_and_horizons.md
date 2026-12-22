## Planning Hierarchy and Horizons


### Purpose and Scope

Supply chain planning decisions differ in how far ahead they look, how finely they divide time, products, and resources, how often they are revisited, and who owns them. A **planning hierarchy** organizes these decisions into levels (typically strategic, tactical, operational, and execution). Each level has its own **planning horizon**, **time granularity**, and **planning cycle**. The levels are linked by top-down targets and bottom-up feedback.

In a tiered structure (end customer, retailer or distributor, manufacturer, Tier-1, Tier-2, and Tier-3 suppliers), every firm runs its own hierarchy. The demand signal travels between the hierarchies of different firms and is delayed, aggregated, batched, and distorted along the way. Horizon design therefore decides how much of the future each tier can plan against firm information, and how much it must plan against forecast.

**Key Points**

- A hierarchy exists because a single monolithic model across all products, locations, and time buckets is computationally intractable, informationally unjustified, and organizationally unmanageable.
- Near-term decisions use detailed data and fine time buckets. Far-term decisions use aggregated data and coarse buckets.
- A planning horizon must be at least as long as the lead time of the decisions the plan governs. Horizons that are too short cause late releases, expediting, and surprise shortages.
- Time fences (frozen, slushy, liquid zones) protect near-term plans from unproductive changes and define who may change what.
- Rolling-horizon planning replans on a fixed cycle and implements only the first part of each plan. Its stability depends on freeze rules and end-of-horizon handling.
- Across tiers, deeper suppliers have longer cumulative lead times than the firm customer horizon they see, so they plan mostly on forecast. This is a structural driver of demand-signal distortion.
- Level-to-level consistency requires aggregation rules, capacity-mix checks, and feedback loops. A hierarchy without feedback produces plans that cannot be executed.

---

### Core Terminology

| Term | Definition |
| --- | --- |
| **Planning horizon** ($H$) | The span of future time that a plan covers |
| **Time bucket** | The unit of time into which the horizon is divided (day, week, four-week period, month, quarter, year) |
| **Planning cycle or review period** ($R$) | The interval between successive regenerations of the plan |
| **Lead time** ($L$) | Time between releasing an order (purchase, production, transfer) and receiving it |
| **Bill of materials (BOM)** | The structured list of components and quantities required to make one unit of an item |
| **Cumulative lead time (CLT)** | The longest chain of lead times, through the BOM and supply network, needed to make an item from scratch if nothing is in stock. Also called stacked lead time |
| **Decision (resource) lead time** ($\lambda$) | Time between deciding to adjust a resource (hire, add a shift, build tooling, reserve supplier capacity) and the adjustment taking effect |
| **Demand lead time** ($D$) | The time a customer is willing to wait between order and delivery |
| **Supply lead time** ($P$) | The total time needed to supply an item from scratch, including distribution |
| **Decoupling point** | The point in the flow where forecast-driven (push) activity ends and customer-order-driven (pull) activity begins |
| **Time fence** | A boundary in the horizon that changes the rules for modifying the plan |
| **Rolling horizon** | A scheme in which the plan is regenerated each cycle over a window that moves forward in time |
| **Aggregation level** | The degree to which products, resources, locations, or time are grouped in a plan |
| **Master production schedule (MPS)** | A time-phased plan of production quantities for finished goods or key items |
| **Material requirements planning (MRP)** | The logic that explodes the MPS through the BOM, offsets requirements by lead time, nets inventory, and generates planned orders |
| **Distribution requirements planning (DRP)** | MRP-style netting and time-phasing applied to the distribution network |
| **Sales and operations planning (S&OP)** | The recurring cross-functional process that balances demand, supply, and financial plans at an aggregate level. **Integrated business planning (IBP)** extends it with financial integration and scenario evaluation |

---

### Rationale for Hierarchical Planning

#### Complexity

A monolithic model for 20,000 SKUs at 50 locations in daily buckets over 5 years has about $20{,}000 \times 50 \times 365 \times 5 \approx 1.8$ billion SKU-location-day cells. A hierarchical alternative plans 200 product families across 10 regions in 60 monthly buckets, about 120,000 cells, which is roughly 15,000 times fewer. The detail removed is not independent information. It is precision that the forecast at that distance cannot support.

#### Information Quality

Forecast uncertainty increases with the forecast lag, and it is higher for fine-grained items than for aggregates. Under a simple exponential smoothing (local-level) model with smoothing parameter $\alpha$ and one-step error variance $\sigma^2$, the variance of the $h$-step-ahead forecast error is:

$$\mathrm{Var}(e_h)=\sigma^2\left[1+(h-1)\alpha^2\right]$$

**Example**

With $\alpha=0.2$ and $\sigma=10$ units per week:

| Lag $h$ (weeks) | Error variance | Error standard deviation |
| --- | --- | --- |
| 1 | 100 | 10.0 |
| 4 | 112 | 10.6 |
| 13 | 148 | 12.2 |

This is a lower bound on growth, because the model assumes no structural change. Real demand is exposed to promotions, launches, and market shifts, so practical error grows faster. [Inference: the growth rate under real conditions is item-specific.]

#### Organizational Fit

Different decisions have different owners, data refresh rates, and decision rights. Capital investment is a board matter, aggregate capacity is a cross-functional S&OP matter, and order release is a planner matter. A hierarchy assigns each decision to the level that has the right information and authority.

#### Design Principles

1. **Match granularity to horizon.** Detail in the near term, aggregates in the far term.
2. **Match horizon to decision lead time.** A decision must be planned at least as far ahead as it takes to implement.
3. **Commit as late as the lead time allows.** Use the longest-lead decisions at the aggregate level and defer detailed commitments.
4. **Keep levels consistent.** Lower-level plans must sum to upper-level plans and respect upper-level constraints.
5. **Close the loop.** Feasibility information and actuals must flow upward.

---

### The Planning Levels

#### Level Comparison

| Attribute | Strategic | Tactical | Operational | Execution |
| --- | --- | --- | --- | --- |
| **Typical horizon** | 3–10+ years | 12–24 months (up to 36 in long-lead industries) | 1–13 weeks (up to 26) | Hours to days (shift to 1–2 weeks) |
| **Typical bucket** | Year, quarter | Month (weeks in the near term) | Day, week | Minute, hour, shift |
| **Typical cycle** | Annual or event-driven | Monthly | Weekly (sometimes daily) | Daily or event-driven |
| **Aggregation** | Product groups, regions, sites, lanes | Product families, aggregated resources, regions | SKU-location, individual resources | Individual orders, machines, trucks |
| **Representative decisions** | Network design, make-or-buy, supplier tiering, capacity investment | Aggregate production and inventory levels, workforce, overtime, supplier capacity reservations, plant allocation, build-ahead | MPS, MRP, DRP, lot sizing, purchase orders, transfer orders, replenishment | Sequencing, dispatching, available-to-promise (ATP) and capable-to-promise (CTP) answers, expediting, exception handling |
| **Demand signal used** | Scenarios, market trends | Consensus forecast by family | SKU-location forecast plus orders | Actual orders, point-of-sale data, advance shipping notices |
| **Typical models** | Mixed-integer network design, scenario analysis, simulation, total cost of ownership | Aggregate LP or MILP master planning, rough-cut capacity planning | MRP logic, lot-sizing heuristics, inventory policies | Dispatch rules, finite scheduling, advanced planning and scheduling (APS) |
| **Typical owner** | Executive team, strategy | S&OP executive forum, demand and supply planning leads | Planners, buyers, schedulers | Supervisors, schedulers, logistics coordinators |

These ranges are conventions. Industries differ widely: semiconductor and aerospace supply chains often use multi-quarter or multi-year operational horizons, while fast fashion and fresh food use much shorter ones. [Inference: ranges are indicative, not standards.]

#### Strategic Level

Strategic planning sets the structure and the capacity envelope within which lower levels operate. Examples are plant and DC locations, number of echelons, outsourcing, supplier base and tier structure, technology, and long-term capacity. The horizon must cover the payback period of the investment and the lead time to build or contract the capability. A typical model is a **facility location and network design** MILP that chooses open sites $y_j\in\{0,1\}$ and flows $x_{ij}$ to minimize fixed plus variable cost subject to demand and capacity.

#### Tactical Level

Tactical planning allocates the capacity the strategic level provided to forecast demand, typically through an **aggregate (master) planning** model. A representative formulation for product family $f$ and period $t$ is:

$$\min \sum_{f,t}\left(c^{p}_{f}X_{f,t}+h_{f}I_{f,t}+b_{f}B_{f,t}\right)+\sum_{t}c^{o}O_{t}$$

subject to:

$$I_{f,t-1}-B_{f,t-1}+X_{f,t}-D_{f,t}=I_{f,t}-B_{f,t},\qquad \sum_{f}a_{f}X_{f,t}\le C_{t}+O_{t},\qquad O_{t}\le\bar{O}$$

Here $X_{f,t}$ is production, $I_{f,t}$ is inventory, $B_{f,t}$ is backlog, $O_t$ is overtime, $a_f$ is the average resource consumption per unit of family $f$, and $C_t$ is regular capacity in bucket $t$. With non-uniform buckets, $C_t$ must scale with bucket length. The output is a feasible aggregate plan that becomes the constraint set for operational planning.

#### Operational Level

Operational planning converts the aggregate plan into time-phased orders for specific items and locations. The MPS fixes finished-goods quantities, MRP explodes them through the BOM, and DRP does the same for distribution. The horizon must exceed the item's cumulative lead time so that every order that must be released today is visible today.

#### Execution Level

Execution turns released orders into physical work and customer promises. Typical activities are finite scheduling, dispatch, ATP or CTP responses to incoming orders, and exception handling when actuals deviate from plan. Actual results (yield, delays, breakdowns, shipment status) flow back to the operational level.

```mermaid
flowchart TD
    ST["Strategic planning: network, capacity, sourcing (3-10 years)"] -->|"capacity envelopes, service policy, targets"| TA["Tactical planning: master planning and sales and operations planning (12-24 months)"]
    TA -->|"aggregate production, inventory and supply plans"| OP["Operational planning: MPS, MRP, DRP (1-13 weeks)"]
    OP -->|"released orders and schedules"| EX["Execution: scheduling, dispatch, ATP (hours to days)"]
    EX -->|"actuals, exceptions, yield, delays"| OP
    OP -->|"feasibility gaps, expediting cost"| TA
    TA -->|"capacity and flexibility shortfalls"| ST
    DS["Demand signals: forecasts, orders, point of sale"] --> TA
    DS --> OP
    DS --> EX
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 350" width="100%" role="img" aria-label="Planning Hierarchy Levels and Horizons (svg_diagram)">
<title>Planning Hierarchy Levels and Horizons (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Planning Hierarchy Levels and Horizons (svg_diagram)</text>
<text x="140" y="75" text-anchor="end" font-size="13" font-weight="bold" fill="currentColor">Strategic</text>
<rect x="150" y="44" width="500" height="54" fill="#1565c0" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.4" />
<text x="160" y="66" font-size="12" font-weight="bold" fill="currentColor">Network design, capacity, sourcing strategy</text>
<text x="160" y="84" font-size="11" fill="currentColor">3-10 years | annual review | quarterly-yearly buckets</text>
<text x="140" y="145" text-anchor="end" font-size="13" font-weight="bold" fill="currentColor">Tactical</text>
<rect x="150" y="114" width="380" height="54" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.4" />
<text x="160" y="136" font-size="12" font-weight="bold" fill="currentColor">Master planning, sales and operations planning</text>
<text x="160" y="154" font-size="11" fill="currentColor">12-24 months | monthly cycle | weekly-monthly buckets</text>
<text x="140" y="215" text-anchor="end" font-size="13" font-weight="bold" fill="currentColor">Operational</text>
<rect x="150" y="184" width="260" height="54" fill="#f9a825" fill-opacity="0.30" stroke="currentColor" stroke-opacity="0.4" />
<text x="160" y="206" font-size="12" font-weight="bold" fill="currentColor">MPS, MRP, DRP, replenishment</text>
<text x="160" y="224" font-size="11" fill="currentColor">1-13 weeks | weekly | daily-weekly buckets</text>
<text x="140" y="285" text-anchor="end" font-size="13" font-weight="bold" fill="currentColor">Execution</text>
<rect x="150" y="254" width="130" height="54" fill="#c62828" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.4" />
<text x="160" y="276" font-size="12" font-weight="bold" fill="currentColor">Hours to days</text>
<text x="160" y="294" font-size="11" fill="currentColor">real time</text>
<text x="290" y="277" font-size="11" fill="currentColor">Scheduling, dispatch, ATP/CTP, exception handling</text>
<text x="290" y="294" font-size="11" fill="currentColor">daily or event-driven | minute-hour-shift buckets</text>
<text x="340" y="334" text-anchor="middle" font-size="11" fill="currentColor">Not to scale. Targets and constraints flow downward; actuals and feasibility feedback flow upward.</text>
</svg>

#### The Supply Chain Planning Matrix

The **Supply Chain Planning Matrix**, widely used in the advanced planning systems (APS) literature, arranges planning tasks by functional area (columns) and planning horizon (rows). Placement of individual tasks varies between sources. The version below is a representative summary.

| Horizon | Procurement | Production | Distribution | Sales |
| --- | --- | --- | --- | --- |
| **Long-term** | Material program, supplier selection and cooperation | Plant location, production system | Physical distribution structure | Product program, strategic sales planning |
| **Mid-term** | Contract and personnel planning for procurement | Master production planning, capacity planning | Distribution planning, transport capacity | Mid-term demand planning |
| **Short-term** | Purchasing, MRP, order release | Lot sizing, machine scheduling, shop-floor control | Warehouse replenishment, transport planning | Short-term demand planning, ATP and demand fulfillment |

Two network-wide modules span the functional columns: **strategic network design** in the long-term row and **master planning** in the mid-term row. Master planning is the place where procurement, production, distribution, and sales are optimized together at an aggregate level.

The **SCOR** reference model (maintained by ASCM) describes the same idea from a process viewpoint with its Plan processes (plan supply chain, plan source, plan make, plan deliver, plan return) that sit above the execution processes.

---

### Aggregation and Disaggregation

#### Dimensions of Aggregation

| Dimension | Fine level | Coarse level | Driver of the choice |
| --- | --- | --- | --- |
| **Product** | SKU, SKU-color-size | Product family, product group | Similarity of demand pattern, resource use, and lead time |
| **Resource** | Machine, line, workstation | Work center, plant, resource pool | Substitutability and routing flexibility |
| **Location** | Store, forward stocking location | Region, echelon, country | Common replenishment source and demand correlation |
| **Time** | Hour, day, week | Month, quarter, year | Distance from today and decision lead time |
| **Customer** | Individual account | Segment, channel | Service policy and contract terms |

#### Variance Reduction Through Aggregation

For $n$ items with equal coefficient of variation $CV$ (standard deviation divided by mean) and equal pairwise demand correlation $\rho$, the aggregate coefficient of variation is:

$$CV_{agg}=CV\sqrt{\frac{1+(n-1)\rho}{n}}$$

For independent items ($\rho=0$) this reduces to $CV/\sqrt{n}$. For perfectly correlated items ($\rho=1$) aggregation gives no benefit.

The same logic applies in time. For independent periods, the CV of demand aggregated over $k$ consecutive periods is approximately $CV_1/\sqrt{k}$. Trend, seasonality, and autocorrelation change this result.

**Example**

A family has $n=4$ SKUs, each with monthly mean 100 and CV 0.6.

- Independent ($\rho=0$): $CV_{agg}=0.6/\sqrt{4}=0.30$.
- Correlated ($\rho=0.2$): $CV_{agg}=0.6\sqrt{(1+3\times0.2)/4}=0.6\sqrt{0.4}\approx0.379$.

Family-level forecasts are therefore more accurate in relative terms than SKU-level forecasts, which is the statistical argument for planning far-term decisions at the family level.

#### Disaggregation

A family plan $X_{f,t}$ is split to items with shares $w_{i}$, usually from recent history, a forecast, or a planned mix:

$$x_{i,t}=w_{i}X_{f,t},\qquad \sum_{i\in f}w_{i}=1$$

**Consistency (coherence) condition:** for all families $f$ and periods $t$,

$$\sum_{i\in f}x_{i,t}=X_{f,t}$$

#### Aggregation Error in Capacity

Aggregate capacity checks use the average resource consumption per family unit, $\bar{a}_{f}=\sum_{i\in f}w_{i}a_{i}$, where $a_i$ is the resource use per unit of item $i$. If the realized mix differs from the planned mix, the aggregate plan can become infeasible.

**Example**

Family F has item A ($a=2$ hours per unit) and item B ($a=4$ hours per unit). Capacity is 3,000 hours per period.

| Mix | Average hours per unit | Feasible family quantity |
| --- | --- | --- |
| 50% A, 50% B (planned) | 3.0 | 1,000 units |
| 25% A, 75% B (realized) | 3.5 | about 857 units |

An aggregate plan of 1,000 units would need 3,500 hours under the realized mix, which exceeds capacity by 500 hours. Mitigations include rough-cut capacity checks on the bottleneck resource, mix-stable family definitions (group items by resource use as well as by market), and tolerance bands on mix.

#### Forecast Hierarchies

| Approach | Method | Strength | Weakness |
| --- | --- | --- | --- |
| **Top-down** | Forecast the aggregate, split by shares | Stable, accurate at the top | Hides item-level trends and mix shifts |
| **Bottom-up** | Forecast items, sum upward | Captures item-specific signals | Noisy, especially for intermittent items |
| **Middle-out** | Forecast at a middle level, split downward and sum upward | Balances both | Choice of the middle level is judgmental |
| **Reconciliation** | Forecast at all levels, then adjust to be coherent using optimal-combination methods (for example, regression-based and trace-minimization approaches from the hierarchical forecasting literature) | Uses information at every level | Requires covariance estimation and tooling |

---

### Choosing Planning Horizons

#### Constraint Set

A level's horizon must satisfy several independent lower bounds. The binding constraint determines the horizon.

| Constraint | Rule | Reason |
| --- | --- | --- |
| **Operational lead-time coverage** | $H_{op}\ge CLT+R$ | An order that must be released now must be visible now, and the plan stays in force until the next replan |
| **Resource adjustment** | $H_{tac}\ge\max_k\lambda_k$ | Capacity decisions must be made before the longest adjustment lead time elapses |
| **Seasonality** | $H_{tac}\ge T_{season}$ | The plan must show the next peak and trough |
| **Forecast-driven span** | $H_f=\max(0,P-D)$ | The part of the supply lead time that exceeds what the customer will wait must be planned on forecast |
| **Investment payback** | $H_{str}\ge T_{payback}$ | Strategic choices must be judged over the life of the asset |

In practice a margin is added to the binding constraint, for example 25–50%, to give the planning model room to see consequences. [Inference: the margin is a judgment call, not a standard.]

#### Cumulative Lead Time

For item $i$ with its own lead time $\ell_i$ and children $C(i)$ in the BOM:

$$CLT_i=\ell_i+\max_{c\in C(i)}CLT_c$$

with $CLT_i=\ell_i$ for purchased items.

**Example**

| Item | Own lead time (weeks) | Children |
| --- | --- | --- |
| FG (final assembly) | 1 | SA1, SA2, PK |
| SA1 (subassembly) | 2 | RM1, C1 |
| SA2 (subassembly) | 1 | C2 |
| PK (packaging) | 2 | none |
| RM1 (raw material) | 8 | none |
| C1 (component) | 5 | none |
| C2 (component) | 12 | none |

Path totals: FG→SA1→RM1 = 11, FG→SA1→C1 = 8, FG→SA2→C2 = 14, FG→PK = 3. So $CLT_{FG}=14$ weeks, and the critical path runs through SA2 and C2. If the product also needs 2 weeks of distribution to the regional DC, $P=16$ weeks. If customers expect delivery within $D=1$ week, the forecast-driven span is $H_f=16-1=15$ weeks.

The critical path matters as much as the total. Shortening or buffering the 12-week component C2 shortens the horizon the whole product requires, while shortening PK does nothing for it.

#### Operational and Tactical Horizons in the Example

For the operational level, $H_{op}\ge CLT+R=14+1=15$ weeks with a weekly cycle, so a 26-week horizon provides margin for lot-size coverage and capacity visibility.

For the tactical level, assume the following resource adjustment lead times:

| Resource adjustment | Lead time $\lambda$ (weeks) |
| --- | --- |
| Overtime | 1 |
| Temporary labor | 4 |
| Additional shift (hire and train) | 12 |
| New tooling | 26 |
| Supplier capacity reservation | 39 |

Then $H_{tac}\ge\max(39,\,T_{season}=52)=52$ weeks. A margin of about 50% gives 78 weeks (about 18 months).

#### Decoupling Point and Planning Strategy

The decoupling point determines which part of the supply lead time is forecast-driven and which is order-driven, and therefore which horizon each planning object needs.

| Strategy | Decoupling point | Planning focus | Horizon implication |
| --- | --- | --- | --- |
| **Make-to-stock (MTS)** | Finished goods | Finished-goods inventory and MPS on forecast | Forecast horizon spans the full $P-D$ |
| **Assemble-to-order (ATO)** | Components or modules | MPS at module level, a final assembly schedule (FAS) from orders | Forecast horizon spans the module lead time; FAS horizon is short |
| **Make-to-order (MTO)** | Purchased materials or raw materials | Capacity and material bookings, orders drive production | Forecast needed for material and capacity only |
| **Engineer-to-order (ETO)** | Design stage | Capacity and engineering resource planning | Long tactical horizon, little item-level forecasting |

---

### Time Buckets and Non-Uniform Granularity

#### Non-Uniform Bucket Structures

Buckets get coarser with distance from today. This reflects the decline in information quality with distance and keeps model size manageable.

| Segment | Weeks covered | Bucket length | Buckets |
| --- | --- | --- | --- |
| Near term | 1–13 | 1 week | 13 |
| Mid term | 14–65 | 4 weeks | 13 |
| Far term | 66–78 | 13 weeks | 1 |
| **Total** | **78** |  | **27** |

A uniform weekly structure over the same 78 weeks would need 78 buckets. The non-uniform structure uses 27, which is about 65% fewer decision variables per item and resource.

#### Rules of Thumb

- The near-term bucket should be no longer than the planning cycle, so that every cycle produces a new decision in each bucket it can still influence.
- The bucket length at any distance should be no longer than the smallest decision resolution that matters at that distance (for example, one week for transport and shift-level labor).
- Bucket boundaries should be consistent across levels. Calendar mismatches (a monthly plan on calendar months and a weekly plan on 4-4-5 fiscal weeks, for example) create reconciliation noise.

These are heuristics rather than rules. [Inference]

#### Bucket Rounding Distorts Lead Times

When lead times are rounded to whole buckets, short lead times can accumulate into long ones. Five stacked operations of 2 days each have a true cumulative lead time of 10 days, but with weekly buckets and lead times rounded up to a whole week, the offset becomes 5 weeks (35 days), 3.5 times too long. The remedy is a finer bucket in the near term, or an explicit short-lead-time rule (for example, offsetting within the bucket) for items whose lead time is shorter than a bucket.

---

### Time Fences and Freeze Zones

#### Definitions

Terminology and exact system behavior differ by ERP and planning system. The definitions below are the conventional ones.

- **Demand time fence (DTF):** inside it, the plan is driven by actual customer orders and forecast is ignored or consumed, because the supply system cannot respond to new demand quickly.
- **Planning time fence (PTF):** inside it, the system does not automatically reschedule orders, and changes require planner approval. Beyond it, the system can create and reschedule planned orders freely.

| Zone | Typical boundary | Demand basis | Who can change the plan | Typical changes |
| --- | --- | --- | --- | --- |
| **Frozen** | Within DTF (often about final assembly and shipping lead time) | Actual orders only | Senior management or exception process | Emergency changes only |
| **Slushy** | Between DTF and PTF (PTF often set near the CLT) | Orders plus forecast (the larger or a blended value) | Planner, within material and capacity availability | Quantity and date adjustments, expedites |
| **Liquid** | Beyond PTF | Forecast and orders | The planning system, each cycle | Free replanning |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 262" width="100%" role="img" aria-label="Time Fences and Planning Zones (svg_diagram)">
<title>Time Fences and Planning Zones (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Time Fences and Planning Zones (svg_diagram)</text>
<rect x="60" y="50" width="87" height="60" fill="#c62828" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.4" />
<rect x="147" y="50" width="319" height="60" fill="#f9a825" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.4" />
<rect x="466" y="50" width="174" height="60" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.4" />
<text x="103" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Frozen</text>
<text x="306" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Slushy</text>
<text x="553" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Liquid</text>
<line x1="60" y1="120" x2="640" y2="120" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="115" x2="60" y2="125" stroke="currentColor" stroke-width="1.5" />
<line x1="147" y1="115" x2="147" y2="125" stroke="currentColor" stroke-width="1.5" />
<line x1="466" y1="115" x2="466" y2="125" stroke="currentColor" stroke-width="1.5" />
<line x1="640" y1="115" x2="640" y2="125" stroke="currentColor" stroke-width="1.5" />
<text x="60" y="140" text-anchor="middle" font-size="11" fill="currentColor">Week 0</text>
<text x="147" y="140" text-anchor="middle" font-size="11" fill="currentColor">DTF (week 3)</text>
<text x="466" y="140" text-anchor="middle" font-size="11" fill="currentColor">PTF (week 14)</text>
<text x="640" y="140" text-anchor="middle" font-size="11" fill="currentColor">Week 20</text>
<text x="350" y="160" text-anchor="middle" font-size="11" fill="currentColor">Weeks from today (illustrative: DTF = 3 weeks, PTF = 14 weeks)</text>
<rect x="60" y="180" width="14" height="14" fill="#c62828" fill-opacity="0.35" />
<text x="82" y="192" font-size="11" fill="currentColor">Frozen: only actual customer orders drive the plan; changes need senior approval</text>
<rect x="60" y="204" width="14" height="14" fill="#f9a825" fill-opacity="0.45" />
<text x="82" y="216" font-size="11" fill="currentColor">Slushy: planner may change the plan within material and capacity limits; no auto-reschedule</text>
<rect x="60" y="228" width="14" height="14" fill="#2e7d32" fill-opacity="0.35" />
<text x="82" y="240" font-size="11" fill="currentColor">Liquid: system-generated plan driven by forecast; free to change each cycle</text>
</svg>

#### Setting Fences

- Set the DTF at or just beyond the time the firm needs to react to a new order with its fastest available response (for example, final assembly plus outbound transit).
- Set the PTF at or near the item's CLT, so that nothing needed within the lead time is changed automatically after components were committed.
- Set fences by item class or family, not globally. A long-lead item needs a longer PTF than a short-lead one.
- Review fences whenever lead times, supplier terms, or service commitments change.

---

### Rolling Horizon Planning

#### Mechanism

In rolling-horizon planning the firm regenerates the plan every cycle over horizon $H$. It commits the first $k$ periods (frozen and near-slushy zone), keeps the remainder as a provisional plan, then moves the window forward by one cycle and repeats.

```mermaid
flowchart LR
    A["Cycle t: lock executed periods"] --> B["Update demand, supply and inventory status"]
    B --> C["Re-plan over the full horizon H"]
    C --> G["Compare to prior plan: stability check"]
    G --> D["Commit first k periods (frozen zone)"]
    D --> E["Roll forward by one planning cycle"]
    E --> F["Cycle t+1"]
    F --> A
```

#### End-of-Horizon Effects

A finite-horizon model sees no demand after the last bucket, so it tends to run inventory down to zero at the end (and to under-prepare for demand just beyond the horizon). Common remedies are a terminal inventory target, a horizon longer than the decision window, and a final bucket that carries an estimate of beyond-horizon demand.

#### Plan Nervousness

**Nervousness** is the tendency of a rolling plan to change substantially between cycles even when underlying demand has changed little. It causes expediting, cancellations, supplier distrust, and workforce disruption. A simple measure of plan change between consecutive cycles is:

$$\Delta_{t}=\frac{\sum_{s\in W}\left|q^{t}_{s}-q^{t-1}_{s}\right|}{\sum_{s\in W}q^{t-1}_{s}}$$

where $q^t_s$ is the planned order quantity for period $s$ in the plan generated at cycle $t$ and $W$ is the set of periods common to both plans.

| Stabilizer | How it works | Trade-off |
| --- | --- | --- |
| Frozen horizon | No changes in the near term | Less responsive to real changes |
| Change thresholds | Suppress action messages smaller than a tolerance | Small deviations accumulate |
| Firm planned orders | Planner fixes selected orders | Needs discipline to release them |
| Forecast smoothing and consensus | Dampens signal noise | Slower reaction to true shifts |
| Safety time or stock | Absorbs variation instead of replanning | Holding cost |
| Lot-sizing rules with stable cover periods | Avoids lot-size flip-flopping | Possible excess stock |

#### Cycle Length and Risk Period

Plan updates also set the period over which the system cannot correct itself. In a periodic-review policy with lead time $L$ and review period $R$, safety stock must cover demand uncertainty over $L+R$:

$$SS=z\,\sigma_{d}\sqrt{L+R}$$

Here $z$ is the standard normal quantile for the target cycle service level and $\sigma_d$ is the standard deviation of demand per period. The formula assumes independent, normally distributed demand and a deterministic lead time. Real behavior varies.

**Example**

Weekly demand standard deviation 50 units, $L=4$ weeks, $z=1.645$:

| Review period | $\sqrt{L+R}$ | Safety stock |
| --- | --- | --- |
| $R=1$ week | 2.236 | about 184 units |
| $R=4$ weeks | 2.828 | about 233 units |

Moving from a weekly to a monthly planning cycle increases the required buffer by about 26% for the same service level.

---

### Planning Cadence and Calendar Nesting

| Level | Typical cycle | Typical outputs | Inputs from above |
| --- | --- | --- | --- |
| Strategic | Annual, plus event-driven reviews | Network and capacity decisions | Corporate strategy, market outlook |
| Tactical | Monthly | Consensus demand plan, aggregate supply plan, S&OP decisions | Capacity envelope, financial targets |
| Operational | Weekly (daily for fast-moving items) | MPS, MRP run, purchase and transfer orders | Aggregate plan, constraints |
| Execution | Daily or continuous | Schedules, dispatch lists, order promises | Released orders, priorities |

A typical monthly S&OP cycle runs through five steps: data gathering, demand review, supply review, a pre-meeting that resolves gaps and prepares options, and an executive meeting that approves the plan. [Inference: names and durations differ across organizations.]

Calendar rules that keep the hierarchy coherent:

- Outer cycles complete before inner cycles consume their output. The approved monthly plan must be available before the first weekly MPS run that uses it.
- The ratio of horizon to cycle is usually high for rolling plans: 12–24 monthly cycles in a tactical horizon, about 13 weekly cycles in a 13-week operational horizon. [Inference: a heuristic rather than a requirement.]
- All levels share one calendar (bucket boundaries, fiscal periods, holidays) and one version of demand.

---

### Hierarchical Coordination

#### Anticipation, Instruction, and Feedback

Schneeweiss's theory of hierarchical planning describes three mechanisms between a top level and a base level.

- **Instruction:** the top level passes targets and constraints down (for example, family production quantities and capacity limits).
- **Anticipation:** the top level uses an aggregated model of how the base level will react, so that its instructions are feasible downstream (for example, aggregate capacity that already reserves setup time).
- **Feedback:** the base level reports back what it could and could not do (shortfalls, overtime, schedule conflicts), which the top level uses in the next cycle.

#### Coordination Modes

| Mode | How it works | Strength | Weakness |
| --- | --- | --- | --- |
| **Top-down** | Upper plan constrains lower plans | Alignment with strategy | Infeasibility discovered late |
| **Bottom-up** | Lower plans aggregate upward | Reflects local knowledge | May not meet targets |
| **Iterative negotiation** | Levels exchange proposals until consistent | Better feasibility and fit | Slower, needs clear rules |
| **Integrated model** | One model spans levels | Optimal within the model | Large, rigid, hard to maintain |
| **Decentralized with guidelines** | Local plans within agreed rules | Flexible, scalable | Sub-optimization risk |

Practical hierarchies mix these. Targets run top-down, feasibility checks run bottom-up, and a recurring cross-functional forum such as S&OP resolves conflicts.

---

### Demand Signal Flow Across Levels and Tiers

#### Derived Demand and Lead-Time Offsetting

Within a firm, MRP converts demand for a parent into demand for a component. Let $PR_{p,t}$ be planned receipts of parent $p$ in period $t$, $PO_{p,t}$ its planned order releases, $L_p$ its lead time, and $q_{cp}$ the number of units of component $c$ per unit of $p$:

$$PO_{p,t}=PR_{p,t+L_{p}},\qquad GR_{c,t}=\sum_{p}q_{cp}\,PO_{p,t}$$

The component's gross requirement $GR_{c,t}$ is the parent's release schedule, which is earlier than the parent's need date by the parent's lead time. Each BOM level shifts the signal earlier, so deeper components must be ordered further ahead of final demand.

#### Horizon Mismatch Across Tiers

If end customers give firm orders only $F$ weeks ahead, a tier can plan against firm demand only if the cumulative lead time from that tier to the customer is within $F$. Otherwise the tier must plan against forecast for the remainder. Let $CLT_k$ be the cumulative lead time from the start of tier $k$'s production through delivery to the end customer. The **forecast-reliance window** of tier $k$ is:

$$W_{k}=\max\left(0,\;CLT_{k}-F\right)$$

**Example**

Lead times: OEM final assembly 1 week, Tier-1 module 4 weeks, Tier-2 component 8 weeks, Tier-3 material 12 weeks. End-customer firm horizon $F=4$ weeks.

| Tier | Own lead time | $CLT_k$ to customer | Forecast-reliance window $W_k$ |
| --- | --- | --- | --- |
| OEM | 1 | 1 | 0 weeks |
| Tier-1 | 4 | 5 | 1 week |
| Tier-2 | 8 | 13 | 9 weeks |
| Tier-3 | 12 | 25 | 21 weeks |

The calculation assumes no inventory buffers anywhere. Buffers reduce reliance on forecast but cost holding capital. Deep tiers plan almost entirely on forecast, so the quality of the forecast and the way it reaches them determine their cost and service. Sharing the downstream consensus forecast and the firm order schedule directly with deep tiers lets them avoid rebuilding a forecast from batched upstream orders.

#### Horizon Contracts and Release Schedules

Customer-supplier agreements often divide the horizon into zones with different commitment levels. The figures below are illustrative.

| Zone | Illustrative span | Commitment |
| --- | --- | --- |
| Firm | Weeks 1–4 | Quantities and dates fixed |
| Flexible | Weeks 5–12 | Change allowed within a percentage band, for example ±20% |
| Forecast | Weeks 13 and beyond | Non-binding visibility |

In automotive supply, release schedules commonly pair a firm shipping schedule with **fabrication authorization** and **material authorization** horizons, which commit the customer to pay for work in process and raw material within specified windows. Terms, horizons, and liabilities differ by OEM and contract. [Unverified: specific horizon lengths vary by customer agreement.] Quantity-flexibility contracts of this type are analyzed in the supply chain contracting literature as a way to share forecast risk between buyer and supplier.

#### Bullwhip and Planning Parameters

The **bullwhip effect** is the amplification of demand variability as orders move upstream in a supply chain. Planning parameters contribute directly. For a single stage using an order-up-to policy with a moving average of $p$ demand observations, lead time $L$ periods, and independent identically distributed demand, a lower bound on the variance ratio is:

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^{2}}{p^{2}}$$

**Example**

| Setting | Lower bound on variance ratio |
| --- | --- |
| $L=4$, $p=8$ | 2.500 |
| $L=4$, $p=16$ | 1.625 |

Longer lead times raise amplification, and smoothing over more observations (a longer forecasting window) reduces it, at the price of slower reaction to real changes.

For $m$ stages in series with local demand estimates (decentralized information), the stage ratios multiply. With demand information shared from the customer to every stage (centralized information), the stage lead times add inside one expression:

$$\prod_{i=1}^{m}\left(1+\frac{2L_{i}}{p}+\frac{2L_{i}^{2}}{p^{2}}\right)\quad\text{versus}\quad 1+\frac{2\sum_{i}L_{i}}{p}+\frac{2\left(\sum_{i}L_{i}\right)^{2}}{p^{2}}$$

For four stages with $L_i=2$ and $p=8$, the decentralized bound is $1.625^{4}\approx6.97$ and the centralized bound is $1+16/8+2\times64/64=5.00$. Information sharing reduces amplification but does not eliminate it. These results hold under the stated simplifying assumptions only.

```mermaid
flowchart LR
    CU["End customer demand"] --> RT["Retailer or DC planning: short horizon, weekly"]
    RT -->|"orders plus rolling forecast"| OEM["Manufacturer: tactical and operational plans"]
    OEM -->|"firm orders, flex band, forecast zone"| T1["Tier-1 supplier planning"]
    T1 -->|"derived component demand, longer horizon"| T2["Tier-2 supplier planning"]
    T2 -->|"derived material demand, longest horizon"| T3["Tier-3 raw material"]
    T3 -.->|"capacity and lead-time feedback"| T2
    T2 -.->|"capacity and lead-time feedback"| T1
    T1 -.->|"constraint and availability signals"| OEM
```

---

### Integrated Worked Example

A manufacturer sells a made-to-stock product through a regional DC. Its BOM and lead times are those in the cumulative lead time example. Capacity adjustment lead times are those in the tactical horizon example. Demand is seasonal with a 52-week cycle. Customers expect delivery within 1 week from DC stock. Plant-to-DC transit takes 2 weeks.

| Parameter | Value | Basis |
| --- | --- | --- |
| Cumulative lead time | 14 weeks | Critical path FG, SA2, C2 |
| Supply lead time $P$ | 16 weeks | CLT plus 2 weeks distribution |
| Demand lead time $D$ | 1 week | Quoted delivery from DC |
| Forecast-driven span $H_f$ | 15 weeks | $P-D$ |
| Demand time fence | 3 weeks | Final assembly (1 week) plus transit (2 weeks) |
| Planning time fence | 14 weeks | Set to the CLT |
| Operational horizon | 26 weeks | Lower bound $CLT+R=15$ weeks, plus margin |
| Tactical horizon | 78 weeks | Binding constraints: 52-week seasonality and 39-week supplier capacity reservation, with about 50% margin |
| Bucket structure | 13 weekly, 13 four-week, 1 thirteen-week (27 total) | Coarser with distance |
| Planning cycle | Monthly S&OP, weekly MPS and MRP, daily scheduling | Nested cadence |
| Item class for aggregation | Product family, with mix tolerance on bottleneck hours | Capacity-mix check |

The critical-path component C2 (12 weeks) is the lever for horizon reduction. Cutting C2's lead time to 6 weeks makes the critical path FG→SA1→RM1 (11 weeks), so the CLT falls to 11 weeks and the forecast-driven span to 12 weeks. Further reductions would then require shortening RM1 as well.

---

### Implementation

The following Python reference computes the cumulative lead time, bucket structures, aggregation effects, protection-interval safety stock, bullwhip bounds, forecast-reliance windows, and time-fence zones. It is a reference sketch. Results depend on input data and model assumptions.

```python
import math
from functools import lru_cache


def cumulative_lead_time(root, bom):
    """Longest chain of lead times (weeks) from `root` down through its BOM."""
    @lru_cache(maxsize=None)
    def clt(item):
        lead_time, children = bom[item]
        if not children:
            return lead_time, (item,)
        child_len, child_path = max((clt(c) for c in children), key=lambda t: t[0])
        return lead_time + child_len, (item,) + child_path
    return clt(root)


def build_buckets(segments):
    """segments: list of (bucket_length_weeks, bucket_count). Returns (start, end) pairs."""
    buckets, t = [], 0
    for length, count in segments:
        for _ in range(count):
            buckets.append((t, t + length))
            t += length
    return buckets


def family_cv(cv_item, n, rho):
    """CV of the sum of n items with equal CV and pairwise correlation rho."""
    return cv_item * math.sqrt((1 + (n - 1) * rho) / n)


def disaggregate(family_plan, shares):
    return {k: round(family_plan * s, 1) for k, s in shares.items()}


def safety_stock(sigma_period, lead_time, review, z=1.645):
    """Periodic review, deterministic lead time, i.i.d. normal demand."""
    return z * sigma_period * math.sqrt(lead_time + review)


def bullwhip_ma(L, p):
    """Lower bound on Var(orders)/Var(demand): order-up-to policy, moving average of p periods."""
    return 1 + 2 * L / p + 2 * L**2 / p**2


def forecast_reliance(clt_from_tier, firm_horizon):
    return max(0, clt_from_tier - firm_horizon)


def zone(week, dtf, ptf):
    if week <= dtf:
        return "frozen"
    if week <= ptf:
        return "slushy"
    return "liquid"


bom = {
    "FG":  (1,  ["SA1", "SA2", "PK"]),
    "SA1": (2,  ["RM1", "C1"]),
    "SA2": (1,  ["C2"]),
    "PK":  (2,  []),
    "RM1": (8,  []),
    "C1":  (5,  []),
    "C2":  (12, []),
}

clt, path = cumulative_lead_time("FG", bom)
print(f"CLT = {clt} weeks, critical path = {' -> '.join(path)}")

buckets = build_buckets([(1, 13), (4, 13), (13, 1)])
horizon = buckets[-1][1]
saving = 1 - len(buckets) / horizon
print(f"Buckets = {len(buckets)}, horizon = {horizon} weeks, reduction vs weekly = {saving:.1%}")

print(f"Family CV: independent = {family_cv(0.6, 4, 0.0):.3f}, rho=0.2 -> {family_cv(0.6, 4, 0.2):.3f}")

shares = {"SKU-1": 0.4, "SKU-2": 0.3, "SKU-3": 0.2, "SKU-4": 0.1}
print("Disaggregated forecast:", disaggregate(400, shares))

ss1, ss4 = safety_stock(50, 4, 1), safety_stock(50, 4, 4)
print(f"Safety stock R=1 wk: {ss1:.1f}, R=4 wk: {ss4:.1f} (+{ss4 / ss1 - 1:.1%})")

dec = bullwhip_ma(2, 8) ** 4
cen = bullwhip_ma(8, 8)
print(f"Bullwhip L=4: p=8 -> {bullwhip_ma(4, 8):.3f}, p=16 -> {bullwhip_ma(4, 16):.3f}")
print(f"4 stages, L=2, p=8: decentralized = {dec:.3f}, centralized = {cen:.3f}")

for stage, c in (("OEM", 1), ("Tier-1", 5), ("Tier-2", 13), ("Tier-3", 25)):
    print(stage, "forecast-reliance window =", forecast_reliance(c, 4), "weeks")

print({w: zone(w, 3, 14) for w in (1, 3, 4, 14, 15)})
```

**Output**

```text
CLT = 14 weeks, critical path = FG -> SA2 -> C2
Buckets = 27, horizon = 78 weeks, reduction vs weekly = 65.4%
Family CV: independent = 0.300, rho=0.2 -> 0.379
Disaggregated forecast: {'SKU-1': 160.0, 'SKU-2': 120.0, 'SKU-3': 80.0, 'SKU-4': 40.0}
Safety stock R=1 wk: 183.9, R=4 wk: 232.6 (+26.5%)
Bullwhip L=4: p=8 -> 2.500, p=16 -> 1.625
4 stages, L=2, p=8: decentralized = 6.973, centralized = 5.000
OEM forecast-reliance window = 0 weeks
Tier-1 forecast-reliance window = 1 weeks
Tier-2 forecast-reliance window = 9 weeks
Tier-3 forecast-reliance window = 21 weeks
{1: 'frozen', 3: 'frozen', 4: 'slushy', 14: 'slushy', 15: 'liquid'}
```

---

### Design Guidelines

1. **Start from lead times.** Compute the cumulative lead time and the resource adjustment lead times for each item class. These set the horizon floors.
2. **Use the decoupling point to scope the forecast horizon.** Plan against forecast only for the span $P-D$, and against orders for the rest.
3. **Define families by both market and resource.** Families whose items share routings and resource use produce stable average consumption and fewer aggregation surprises.
4. **Use non-uniform buckets.** Fine near term, coarse far term, with boundaries shared across levels.
5. **Set time fences by item class.** Use DTF near the fastest response time and PTF near the CLT.
6. **Add terminal conditions** to every rolling plan to prevent end-of-horizon artifacts.
7. **Choose the cycle for the volatility.** Fast-changing demand and short lead times justify shorter cycles. Slow-changing, long-lead items can be reviewed less often.
8. **Share forecasts, not only orders,** with deep-tier suppliers, and agree on firm, flexible, and forecast zones.
9. **Close the feedback loop.** Report infeasibilities, expediting, and capacity overruns upward each cycle.
10. **Audit master data.** Planned lead times, lot sizes, and yields drive every horizon calculation. Stale data produces wrong horizons.

---

### Failure Modes and Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Horizon shorter than CLT | Long-lead orders released late, chronic expediting | Enforce $H\ge CLT+R$; monitor horizon coverage ratio |
| Uniform fine granularity at all distances | Computational burden, false precision | Non-uniform buckets, aggregation by distance |
| Aggregation without a capacity-mix check | Aggregate plans that cannot be disaggregated | Rough-cut checks on bottleneck hours, mix tolerance bands |
| Calendars differ across levels | Reconciliation noise, disputes about "the number" | One planning calendar and one demand version |
| Time fences overridden routinely | Nervousness, supplier distrust | Fence policy with exception approval and tracking |
| No terminal conditions | Plans that deplete stock at the horizon edge | Terminal inventory targets, extended horizons |
| Cycle slower than demand volatility | Larger buffers, late reaction | Shorten the cycle for volatile items or add event triggers |
| Demand planning horizon shorter than supply lead times | Procurement lacks forecast for long-lead items | Align demand horizon with the longest supply lead time |
| Passing only batched orders upstream | Deep tiers plan on a distorted signal | Share rolling forecasts and point-of-sale-based demand |
| Top-down targets without feedback | Plans that are infeasible or unowned | Constraint-aware planning and a formal feedback step |
| One set of fence settings for all items | Rigid for short-lead items, loose for long-lead items | Set fences per item class |
| Inflated planned lead times | CLT, fences, and buffers all inflated, which feeds longer actual lead times | Periodic comparison of planned and actual lead times |

---

### Key Performance Indicators

- **Horizon coverage ratio:** planning horizon divided by cumulative lead time (should be at least 1 for operational plans)
- Forecast accuracy and bias by lag and by hierarchy level
- Plan stability: $\Delta_t$ and share of orders changed inside the frozen zone
- Share of plan changes made within the frozen zone, by approver
- Schedule adherence and plan attainment (actual versus committed in the frozen zone)
- Expedite rate and premium freight cost
- Planning cycle compliance (plans completed on schedule)
- Aggregate-to-detail consistency (share of family plans that disaggregate feasibly)
- Forecast-reliance window by tier and share of upstream demand covered by firm orders
- Inventory against policy targets, by echelon

**Conclusion**

A planning hierarchy divides supply chain decisions into levels, each with a horizon matched to the lead time of its decisions, a granularity matched to the quality of its information, and a cycle matched to the volatility of its environment. Strategic planning sets the structure, tactical planning allocates aggregate capacity against consensus demand, operational planning generates item-level orders over at least the cumulative lead time, and execution turns orders into physical work. Time fences, rolling-horizon rules, and feedback loops keep the levels consistent and stable. In tiered supply structures, the same principles show up as horizon mismatch: deeper tiers have longer cumulative lead times than the firm demand visibility they receive, so they plan mostly on forecast and are exposed to amplification. Good design therefore starts from lead-time arithmetic, scopes forecasting with the decoupling point, uses non-uniform buckets and class-specific fences, and shares forecasts and flexibility terms across tiers. Typical horizons, fence settings, and contract bands vary by industry and agreement, so every parameter above should be calibrated with local data.

**Related Topics**

- Sales and operations planning (S&OP) and integrated business planning process design
- Demand planning, consensus forecasting, and forecast value added
- Decoupling point positioning, postponement, and order penetration
- Master production scheduling, MRP logic, and lot-sizing methods
- Aggregate planning and master planning optimization models
- Bullwhip effect, information sharing, and collaborative planning (CPFR)
- Quantity-flexibility and rolling-forecast contracts with suppliers
- Hierarchical forecasting and forecast reconciliation
- Multiechelon inventory models and echelon stock accounting
- Supply chain network design and capacity planning
- Plan stability, nervousness metrics, and frozen-horizon policies
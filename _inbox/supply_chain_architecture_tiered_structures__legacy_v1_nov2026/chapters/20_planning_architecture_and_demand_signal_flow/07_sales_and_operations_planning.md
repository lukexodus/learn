## Sales and Operations Planning


### Definition and Purpose

**Sales and Operations Planning (S&OP)** is a recurring, cross-functional management process that reconciles demand plans, supply capability, inventory targets, and financial objectives into a single, agreed operating plan. It typically covers a rolling horizon of 12 to 24 months at an aggregate level (product families, regions, resource groups), and it is reviewed on a fixed monthly cadence.

S&OP exists because the functions of a business plan with different incentives and different time horizons. Sales plans to revenue targets, operations plans to utilization and cost, finance plans to margin and cash, and procurement plans to supplier commitments. Without a forum that forces reconciliation, each function builds its own plan and the resulting mismatches surface as stock-outs, excess inventory, expediting, and missed financial targets.

S&OP answers five recurring questions:

1. **What does the market want** over the planning horizon, and how confident are we?
2. **What can the network supply**, given capacity, materials, and lead times?
3. **Where do demand and supply disagree**, and what options close the gap?
4. **What are the financial consequences** of each option?
5. **What single plan** will the organization commit to, and who owns each part of it?

**Key Points**

- S&OP is a decision process, not a software module. Tools support it, but the value comes from governance, accountability, and consensus.
- It operates at aggregate (family) level. Item-level detail is the job of the Master Production Schedule (MPS), Materials Requirements Planning (MRP), and Distribution Requirements Planning (DRP).
- It converts strategy and financial targets into executable constraints on lower planning layers.
- The output is one approved plan that all functions use, often called the "one set of numbers."

### Position in the Planning Architecture

S&OP is the tactical bridge between strategy and execution. It sets the aggregate frame within which detailed planning operates.

| Layer | Horizon | Granularity | Typical Owner |
| --- | --- | --- | --- |
| Strategic planning, network design | 3 to 10 years | Network, capacity, portfolio | Executive leadership |
| Integrated Business Planning (IBP) or S&OP | 12 to 24 months (tactical focus on 3 to 18) | Product family, region, resource group | Cross-functional leadership |
| Master Production Schedule (MPS) and Distribution Requirements Planning | Weeks to months | End item, location | Master scheduler, supply planner |
| Materials Requirements Planning | Weeks to months | Component, raw material | Material planner, buyer |
| Execution (shop floor, warehouse, transport) | Hours to weeks | Order, shipment | Operations, logistics |

Information flows in both directions. Strategy and the approved S&OP plan flow downward as constraints and targets. Execution actuals (shipments, production attainment, inventory, lead times) flow upward as performance feedback.

```mermaid
flowchart TD
    STRAT["Strategy, budget, and financial targets"] --> SOP["S&OP: aggregate consensus plan"]
    SOP --> MPS["Master Production Schedule and DRP"]
    MPS --> MRP["MRP and supplier schedules"]
    MRP --> EXEC["Execution: production, procurement, logistics"]
    EXEC -->|"actuals: sales, output, inventory, lead times"| SOP
    SOP -->|"plan vs. target gap"| STRAT
    FC["Statistical forecast and market intelligence"] --> SOP
```

### Core Process: The Monthly Cycle

The classic S&OP process runs as a five-step monthly cycle, with each step feeding the next.

| Step | Purpose | Main Output |
| --- | --- | --- |
| 1. Data gathering and performance review | Refresh actuals, measure last cycle's performance | Updated actuals, KPI report, accuracy metrics |
| 2. Demand review | Build the consensus demand plan | Unconstrained demand plan with assumptions and risks |
| 3. Supply review | Test the demand plan against supply capability | Supply plan, capacity and material gaps, options |
| 4. Pre-S&OP (reconciliation) meeting | Resolve gaps, evaluate scenarios, prepare recommendations | Recommended plan, open decisions, financial view |
| 5. Executive S&OP meeting | Decide, approve, and commit | Approved plan, decisions log, actions |

```mermaid
flowchart LR
    A["1. Data gathering and performance review"] --> B["2. Demand review"]
    B --> C["3. Supply review"]
    C --> D["4. Pre-S&OP reconciliation"]
    D --> E["5. Executive S&OP meeting"]
    E -->|"approved plan and decisions"| F["Release to MPS, DRP, MRP, finance"]
    F -->|"next month actuals"| A
```

#### Step 1: Data Gathering and Performance Review

- Close the previous period and load actual sales, shipments, production output, inventory, backlog, and service results.
- Compare performance against the prior approved plan.
- Compute forecast accuracy and bias at the agreed aggregation level.
- Refresh master data affecting the plan: lead times, capacities, new product launch dates, product retirements.

#### Step 2: Demand Review

The demand review turns statistical forecasts and market knowledge into a single consensus demand plan.

1. Generate the **baseline statistical forecast** by family using historical shipments or orders.
2. Layer in **market intelligence**: promotions, price changes, competitor actions, new product launches, customer commitments, macro indicators.
3. Apply **forecast value added (FVA)** discipline: keep an override only if it improves accuracy relative to the baseline.
4. Document assumptions, risks, and opportunities (for example a probability-weighted range).
5. Agree on the **unconstrained demand plan**, which is what the market would buy if supply were unlimited.

#### Step 3: Supply Review

The supply review tests whether operations, procurement, and logistics can deliver the demand plan.

1. Convert the demand plan into **resource requirements** (machine hours, labor hours, warehouse space, transport capacity).
2. Check against available capacity, including known maintenance, shutdowns, and labor constraints.
3. Check **material and supplier availability**, including long-lead items.
4. Identify gaps and generate **options** (overtime, added shifts, subcontracting, inventory pre-build, supplier expedite, allocation, demand shaping).
5. Estimate cost and risk for each option.

#### Step 4: Pre-S&OP (Reconciliation) Meeting

This working-level meeting closes the gap between the demand and supply views.

- Compare scenarios side by side with their financial impact.
- Resolve disagreements that can be resolved at working level.
- Prepare a **recommended plan** and a short list of decisions that require executive authority.
- Reconcile the volume plan with the financial plan (revenue, cost of goods, margin, cash, working capital).

#### Step 5: Executive S&OP Meeting

- Executives review performance, the recommendation, key risks, and open decisions.
- They approve the plan, choose between scenarios, or direct changes.
- Decisions, owners, and due dates are recorded.
- The approved plan is released as the binding plan for the next cycle.

### Planning Hierarchy and Aggregation

S&OP plans at **product family** level because aggregate forecasts are more accurate than item-level forecasts and because capacity is naturally measured in aggregate units. Aggregation relies on **risk pooling**: independent errors partially cancel when demand is summed.

For $n$ items with independent demand errors, each with standard deviation $\sigma$, the standard deviation of the aggregate error is:

$$\sigma_{agg} = \sigma \sqrt{n}$$

The relative error (coefficient of variation) falls as items are pooled, because the mean grows in proportion to $n$ while the error grows only with $\sqrt{n}$:

$$CV_{agg} = \frac{\sigma\sqrt{n}}{n\mu} = \frac{CV_{item}}{\sqrt{n}}$$

**Example:** Sixteen items each have mean weekly demand of 100 units and a standard deviation of 40 units, so $CV_{item} = 0.40$. If errors are independent, $CV_{agg} = 0.40 / \sqrt{16} = 0.10$. Real items often have correlated errors, so the improvement is typically smaller than the independent case [Inference].

**Aggregation dimensions**

| Dimension | Examples |
| --- | --- |
| Product | Item to family to category to portfolio |
| Geography | Store to region to country to global |
| Customer | Account to channel to segment |
| Time | Day to week to month to quarter |
| Resource | Machine to work center to plant |

**Disaggregation.** The approved family plan must be translated back into item-level inputs for the MPS. A common approach allocates the family total by historical mix, or by a planning bill of materials that uses percentage splits:

$$D_{i,t} = D_{F,t} \cdot m_i \qquad \sum_i m_i = 1$$

where $D_{F,t}$ is family demand in period $t$ and $m_i$ is the mix share of item $i$.

### Demand Planning in S&OP

#### Unconstrained and Constrained Demand

| Concept | Definition |
| --- | --- |
| **Unconstrained demand** | Total demand the market would place if supply were unlimited |
| **Constrained demand** (supply plan) | The portion the network can actually deliver, given capacity, materials, and policy |
| **Backlog or lost sales** | The difference, which is either deferred or lost |

Recording unconstrained demand matters because historical shipments understate true demand in periods when supply was short. Forecasting from shipments alone teaches the model the constraint as if it were demand.

#### Forecast Accuracy and Bias Metrics

Let $A_t$ be actual demand and $F_t$ the forecast for period $t$.

$$MAPE = \frac{100}{n}\sum_{t=1}^{n}\frac{|A_t - F_t|}{A_t}$$



$$WMAPE = \frac{\sum_{t=1}^{n}|A_t - F_t|}{\sum_{t=1}^{n}A_t} \times 100$$



$$Bias = \frac{\sum_{t=1}^{n}(F_t - A_t)}{\sum_{t=1}^{n}A_t} \times 100$$



$$TrackingSignal = \frac{\sum_{t=1}^{n}(A_t - F_t)}{MAD}, \quad MAD = \frac{1}{n}\sum_{t=1}^{n}|A_t - F_t|$$

- WMAPE is generally preferred to MAPE at aggregate level, because MAPE is unstable when actuals are small or zero.
- Positive bias with this sign convention indicates over-forecasting. Persistent bias in one direction signals a systematic process problem, whereas accuracy measures alone can hide it.
- A tracking signal outside a threshold, commonly around $\pm 4$ (conventions vary), flags a model that has drifted.

**Forecast Value Added (FVA)**

$$FVA_{step} = Error_{previous\ step} - Error_{this\ step}$$

A positive FVA means the step (for example, a sales override) improved accuracy. A negative FVA means it made the forecast worse. FVA analysis identifies overrides and manual adjustments that add effort without adding accuracy.

**Worked example**

| Period | Actual $A_t$ | Forecast $F_t$ | $|A_t - F_t|$ | $F_t - A_t$ |

|---|---|---|---|---|

| 1 | 100 | 110 | 10 | +10 |

| 2 | 120 | 110 | 10 | -10 |

| 3 | 90 | 100 | 10 | +10 |

| 4 | 110 | 120 | 10 | +10 |

- Total actual = 420, total absolute error = 40, total signed error = +20.
- $WMAPE = 40 / 420 \times 100 = 9.5\%$
- $Bias = 20 / 420 \times 100 = 4.8\%$ (over-forecasting)
- $MAD = 40 / 4 = 10$, and cumulative $(A_t - F_t) = -20$, so $TrackingSignal = -20 / 10 = -2.0$

#### Demand Sensing Versus S&OP Demand Planning

| Aspect | S&OP demand planning | Demand sensing |
| --- | --- | --- |
| Horizon | Months to 24 months | Days to a few weeks |
| Granularity | Family, region, month | Item-location-day |
| Primary inputs | History, market intelligence, plans | Recent orders, point-of-sale, shipments, weather, events |
| Purpose | Align commitments and capacity | Improve near-term accuracy and replenishment |

The two operate at different horizons and complement each other. Sensing improves the short-term signal that feeds execution, whereas S&OP demand planning shapes medium-term commitments.

### Supply Planning in S&OP

#### Aggregate Capacity Check

Demand in family units is converted to resource load using routing or capacity factors. For resource $r$ in period $t$:

$$Load_{r,t} = \sum_{f} D_{f,t} \cdot h_{f,r}$$

where $h_{f,r}$ is the hours of resource $r$ required per unit of family $f$. The utilization is:

$$U_{r,t} = \frac{Load_{r,t}}{Cap_{r,t}}$$

where $Cap_{r,t}$ is available capacity (hours) after planned downtime. A utilization above 1 indicates a gap that must be closed by one of the options below or by changing the demand plan. In practice, sustained utilization well below 1 is often targeted for resources where queue times rise sharply near full load, though the right threshold varies by process.

**Example:** A line has 1,600 available hours in the month. Families A and B require 0.5 and 0.8 hours per unit. Demand is 2,000 units of A and 1,200 units of B.

- $Load = 2000 \times 0.5 + 1200 \times 0.8 = 1000 + 960 = 1960$ hours
- $U = 1960 / 1600 = 122.5\%$, so a 360-hour gap exists.

Options include 360 hours of overtime, moving 450 units of A (225 hours) and 270 units of B (about 216 hours) to another line, building ahead in an earlier month if capacity exists there, subcontracting, or reducing the demand plan with explicit agreement.

#### Supply Options for Closing Gaps

| Option | Effect | Typical trade-off |
| --- | --- | --- |
| Overtime or added shifts | Adds hours | Labor cost, fatigue, quality |
| Subcontracting or co-manufacturing | Adds external capacity | Cost, quality control, lead time |
| Pre-build (build ahead) | Moves production earlier | Inventory and carrying cost |
| Alternate sourcing or network rebalancing | Shifts load between sites | Transport cost, qualification |
| Supplier expedite | Shortens material lead time | Premium cost, supplier risk |
| Demand shaping (price, promotion timing) | Shifts or reduces demand | Revenue and margin impact |
| Allocation | Rations scarce supply to customers | Service and relationship impact |

### Production Planning Strategies

S&OP evaluates three classical aggregate strategies and mixtures of them.

| Strategy | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Chase** | Vary output to match demand each period | Low inventory | Variable labor, hiring, overtime cost |
| **Level** | Hold constant output, absorb demand swings with inventory or backlog | Stable workforce | Inventory build, stock-out risk |
| **Hybrid or mixed** | Combine level base load with a flexible layer (overtime, subcontracting) | Balances cost and service | Needs more coordination |

#### Aggregate Planning Cost Model

The cost of a plan over $T$ periods can be expressed as a sum of its components:

$$TC = \sum_{t=1}^{T}\left(c_r R_t + c_o O_t + c_h H_t + c_f F_t + c_i I_t + c_b B_t + c_s S_t\right)$$

where $R_t$ is regular-time production cost units, $O_t$ is overtime, $H_t$ and $F_t$ are hires and fires, $I_t$ is end-of-period inventory, $B_t$ is backlog, $S_t$ is subcontracted volume, and the $c$ terms are the corresponding unit costs.

The inventory balance links periods:

$$I_t = I_{t-1} + P_t - D_t$$

with $P_t$ production (including subcontracted volume) and $D_t$ demand, and with backlog handled as negative inventory when allowed.

**Worked comparison**

**Assumptions:** Four periods with demand of 100, 200, 300, 200 (total 800). Opening inventory is zero. Holding cost is $2 per unit per period. Shortages are not allowed. Production cost is the same for regular units, and regular capacity is 200 per period. Changing the production rate costs $5 per unit of change. Only holding and rate-change costs are compared to keep the example simple.

| Plan | Period 1 | Period 2 | Period 3 | Period 4 | Total production |
| --- | --- | --- | --- | --- | --- |
| Chase | 100 | 200 | 300 | 200 | 800 |
| Level | 200 | 200 | 200 | 200 | 800 |

Chase would require 300 units in period 3, which exceeds the regular capacity of 200. It would need overtime or subcontracting that this simplified cost set does not price, so the chase plan is only feasible with that extra capacity. The level plan is feasible within the capacity limit, but it builds inventory and then runs short in period 3:

| Period | Level production | Demand | Ending inventory |
| --- | --- | --- | --- |
| 1 | 200 | 100 | 100 |
| 2 | 200 | 200 | 100 |
| 3 | 200 | 300 | 0 |
| 4 | 200 | 200 | 0 |

The ending inventory is $100 + 200 - 300 = 0$ in period 3, so the level plan meets demand exactly with no shortage. Period 4 production of 200 matches demand of 200.

- **Level plan cost:** Holding = $2 \times (100 + 100 + 0 + 0) = \$400$. There are no rate changes, so total = **$400**.
- **Chase plan cost:** Holding = $0. Rate changes are $|200-100| + |300-200| + |200-300| = 100 + 100 + 100 = 300$ units, so the rate-change cost is $300 \times 5 = \$1{,}500$. Total = **$1,500**, before any overtime premium for the 100 units above regular capacity in period 3.

Under these assumptions the level plan is cheaper and feasible. The result depends on the stated cost values and would change if holding costs were higher or rate changes were cheaper.

#### Linear Programming Formulation

When several trade-offs interact, aggregate planning is commonly solved as a linear program:

$$\min \; TC \quad \text{subject to} \quad
\begin{cases}
I_t = I_{t-1} + P_t - D_t \\
P_t \le Cap_t + O_t \\
O_t \le O^{max}_t \\
I_t \ge SS_t \\
P_t, O_t, I_t \ge 0
\end{cases}$$

Here $SS_t$ is the inventory target in period $t$. Additional constraints can capture workforce level, material availability, and storage limits.

### Inventory and Service Policy in S&OP

S&OP sets **inventory targets** and **service targets** by family, which constrain how the lower planning layers operate.

| Policy parameter | Role |
| --- | --- |
| Target service level (fill rate or cycle service) | Defines the protection level supply must provide |
| Target inventory (days of supply, turns, or value) | Sets working capital limits |
| Safety stock policy | Cascades into item-location safety stock parameters |
| Make-to-stock, assemble-to-order, make-to-order mix | Determines where customer orders enter the supply chain |
| Postponement and decoupling positions | Sets where variability is absorbed |

**Core relationships**

$$DOS = \frac{OnHand}{\bar{d}}$$



$$Turns = \frac{AnnualCOGS}{AverageInventory}$$



$$SS = z \cdot \sigma_d \cdot \sqrt{L + R}$$

Here $\bar d$ is average daily demand, $z$ is the service factor for the target cycle service level, $\sigma_d$ is the per-period standard deviation of forecast error, $L$ is the replenishment lead time, and $R$ is the review period. This formula assumes independent, approximately normal errors, and real behavior varies.

**Example:** A family sells 400 units per day with 24,000 units on hand, so $DOS = 24000 / 400 = 60$ days. Annual COGS is $36 million and average inventory is $6 million, so $Turns = 36 / 6 = 6.0$, which equals about 61 days of inventory on a 365-day basis. The two measures are consistent in order of magnitude because both describe roughly two months of stock.

### Financial Integration

S&OP converts the volume plan into a financial view so that leadership can compare operational options in monetary terms.

| Financial view | Derived from |
| --- | --- |
| Revenue plan | Volume times price, by family and region |
| Cost of goods sold | Volume times standard or projected cost, plus option costs (overtime, expedite) |
| Gross margin | Revenue minus COGS |
| Inventory value and working capital | Projected inventory times unit cost |
| Capital and capacity investment | Capacity additions required by the demand plan |

$$Revenue_t = \sum_f D_{f,t} \cdot p_{f,t}$$



$$GrossMargin_t = Revenue_t - COGS_t$$

The reconciliation compares this projected view with the **budget or annual operating plan** and highlights a **gap to plan**. When the operational plan cannot meet the financial target, leadership chooses among closing the gap, accepting it, or changing the target.

**Scenario comparison example**

| Scenario | Revenue (M$) | COGS (M$) | Gross margin (M$) | Margin \% | Ending inventory (M$) |
| --- | --- | --- | --- | --- | --- |
| Base (approved demand, level production) | 50.0 | 34.0 | 16.0 | 32.0% | 8.0 |
| Upside (+10% demand, overtime) | 54.5 | 38.0 | 16.5 | 30.3% | 7.5 |
| Downside (-10% demand, level production) | 45.5 | 31.5 | 14.0 | 30.8% | 11.0 |

The upside scenario increases absolute margin but dilutes the percentage because of overtime premiums. The downside scenario raises ending inventory by $3.0 million relative to the base, which ties up cash. These figures are illustrative.

### Scenario and Risk Management

Scenario planning tests the plan against plausible variations instead of only a single forecast.

| Scenario type | Examples |
| --- | --- |
| Demand | Promotion uplift or failure, competitor entry, channel shift |
| Supply | Supplier failure, plant outage, capacity loss |
| Cost | Commodity or freight price changes |
| Policy | Tariffs, regulation, trade restrictions |

A common approach is a **base case plus a small number of named alternatives**, each with defined triggers and pre-agreed responses. A plan with trigger points reduces decision latency, since the response to a defined event is decided before the event occurs.

**Risk register elements**

- The risk event and its probability (qualitative or quantitative).
- Impact on volume, revenue, margin, and service.
- Early-warning indicator.
- Mitigation and contingency actions with owners.

### Governance and Roles

| Role | Responsibility |
| --- | --- |
| Executive sponsor (often CEO or COO) | Chairs executive meeting, resolves conflicts, enforces the process |
| S&OP process owner or leader | Runs the cycle, maintains the calendar, ensures data and preparation |
| Demand planning lead | Owns the consensus demand plan and forecast process |
| Supply planning lead | Owns supply feasibility, capacity analysis, and options |
| Sales and marketing leaders | Provide market intelligence and commit to demand assumptions |
| Finance partner | Reconciles volume to financial plan and validates scenarios |
| Procurement and logistics leaders | Represent supplier and transport capability |
| Product and portfolio managers | Represent launches, phase-outs, and portfolio changes |

**Governance mechanisms**

- **Fixed calendar** with the same cycle each month, so inputs are prepared on time.
- **Time fences** that define which horizon is frozen, which is firm, and which is flexible.
- **Decision rights** defining who can change the plan, how, and when.
- **Policy documents** that specify aggregation levels, forecast rules, and escalation thresholds.
- **Decisions and actions log** carried from meeting to meeting.

#### Time Fences

| Zone | Typical definition | Change policy |
| --- | --- | --- |
| Frozen (near term) | Inside manufacturing and procurement lead time | Changes require executive-level approval, since they cause real cost |
| Slushy or firm (mid term) | Beyond frozen zone, within capacity adjustment lead time | Changes allowed within defined limits and trade-offs |
| Liquid or free (long term) | Beyond capacity adjustment lead time | Changes accepted routinely as planning assumptions |

The boundaries depend on actual lead times and on how quickly capacity can be changed.

### Maturity Model

| Stage | Characteristics |
| --- | --- |
| 1. Reactive or absent | No formal process, functions plan independently, firefighting dominates |
| 2. Standard | Monthly meetings exist but focus on reporting, functional silos persist |
| 3. Enhanced | Cross-functional reconciliation, supply constraints considered, basic scenarios |
| 4. Integrated (IBP) | Financial integration, strategic and portfolio decisions, scenario-driven governance |
| 5. Advanced | Continuous planning, analytics and optimization embedded, extended to partners |

Stage labels and counts vary across frameworks. This table is a generic synthesis.

### Integrated Business Planning

**Integrated Business Planning (IBP)** is an extension of S&OP that broadens scope to include portfolio and product management, strategic planning, and full financial integration. Its aim is to connect long-range strategy with tactical planning in one governed process.

| Dimension | S&OP | IBP |
| --- | --- | --- |
| Primary focus | Matching demand and supply volumes | Aligning strategy, portfolio, supply, and finance |
| Horizon | Typically 12 to 18 months | Typically 18 to 36 months, with a strategic link |
| Financial integration | Volume to revenue and margin | Full financial planning and reconciliation to budget |
| Participants | Sales, operations, finance | Adds product management, strategy, and often risk |
| Typical agenda | Volume and capacity decisions | Adds portfolio, investment, and strategic scenario decisions |

Definitions vary across practitioners, and the terms are sometimes used interchangeably.

### Demand Signal Flow Across Tiered Structures

S&OP is the aggregate stage at which the demand signal becomes a supply commitment. In a tiered supply structure, each company runs its own S&OP, and the output of one tier's process becomes an input to the next tier's.

```mermaid
flowchart LR
    MKT["Market demand and customer commitments"] --> OEM["OEM S&OP: consensus demand and supply plan"]
    OEM -->|"aggregate capacity and volume forecast"| T1["Tier-1 S&OP"]
    T1 -->|"aggregate material and capacity forecast"| T2["Tier-2 S&OP"]
    T2 -->|"aggregate material and capacity forecast"| T3["Tier-3 and raw material suppliers"]
    T3 ==>|"materials"| T2
    T2 ==>|"components"| T1
    T1 ==>|"parts and modules"| OEM
    OEM ==>|"product"| MKT
```

**Why this matters.** Each tier reinterprets the signal it receives, adds its own buffers and policies, and passes a new signal upstream. Distortion can accumulate in four main ways:

- **Different horizons.** A tier whose lead time exceeds its customer's forecast horizon must plan against a signal that does not yet exist.
- **Different aggregation.** A family forecast shared by a customer must be disaggregated by the supplier, using assumptions the customer may not share.
- **Padding and gaming.** Forecasts may be inflated to secure supply, and buyers may shift between suppliers in shortages, which distorts true demand.
- **Misaligned calendars.** Monthly cycles at different tiers run on different dates, which delays signal propagation by up to a cycle per tier.

The distortion in order variability is commonly measured by the **bullwhip ratio**:

$$BWE = \frac{Var(O)}{Var(D)}$$

where $O$ is the order stream placed on the upstream tier and $D$ is the demand stream received from the downstream tier. A value above 1 indicates amplification.

**Practices that improve cross-tier signal quality**

- Share rolling aggregate forecasts with explicit **frozen, firm, and forecast horizons** and confidence ranges.
- Share downstream consumption or point-of-sale data, not only orders.
- Hold joint planning sessions with strategic suppliers, sometimes called **extended S&OP** or **collaborative planning**.
- Agree on **capacity reservation** or **flexibility bands**: for example, the customer commits to a base volume and the supplier commits to deliver a stated percentage above or below it.
- Align calendars so that a customer's approved plan is available to suppliers before their own supply review.
- Track **supplier forecast accuracy** and adjust the trust placed in each forecast.

**Example of a flexibility band.** A customer commits to 1,000 units per month and the supplier guarantees supply flexibility of $\pm 20\%$ with 8 weeks' notice. The supplier plans capacity for $1000 \times 1.2 = 1200$ units, and treats the 200-unit span above the commitment as a risk to be covered by capacity, inventory, or a premium cost option.

### Interfaces with Lower Planning Layers

| Downstream process | What it receives from S&OP | What it returns to S&OP |
| --- | --- | --- |
| Master Production Schedule | Approved family volumes by period, disaggregated by mix | Feasibility, attainment versus plan |
| Distribution Requirements Planning | Inventory targets and service targets by family and region | Stock position, service performance |
| Materials Requirements Planning | Long-lead material commitments and supplier forecasts | Supplier performance, material shortages |
| Demand Driven Planning | Aggregate demand ranges, positioning policy, budget limits | Buffer performance, adjustment needs |
| Capacity planning | Resource load by period | Capacity attainment, bottleneck alerts |
| Financial planning | Volume, revenue, cost, inventory plan | Budget variance, forecast revisions |

**Plan-to-MPS consistency check.** A common control compares the sum of MPS item quantities with the approved S&OP family total. The difference should be within an agreed tolerance:

$$\left|\frac{\sum_{i \in F} MPS_{i,t} - SOP_{F,t}}{SOP_{F,t}}\right| \le \tau$$

where $\tau$ is the tolerance (for example 5%) set by policy. Persistent breaches indicate the MPS is drifting from the approved plan or that the mix assumptions are out of date.

### Performance Metrics

| Category | Metric | Purpose |
| --- | --- | --- |
| Demand | Forecast accuracy (WMAPE), bias, FVA | Quality of the demand plan |
| Supply | Plan attainment, schedule adherence, capacity utilization | Delivery against the approved plan |
| Service | Fill rate, on-time-in-full (OTIF) | Customer outcome |
| Inventory | Days of supply, turns, excess and obsolete stock | Working capital efficiency |
| Financial | Revenue and margin versus plan, working capital, cost of expediting | Business outcome |
| Process | Meeting adherence, on-time data submission, decisions closed on time | Health of the process |

**Plan attainment**

$$Attainment = \frac{Actual\ Output}{Planned\ Output} \times 100$$

**On-time-in-full**

$$OTIF = \frac{Orders\ delivered\ on\ time\ and\ complete}{Total\ orders} \times 100$$

OTIF definitions vary by customer agreement (time window, tolerance on quantity), so they should be stated explicitly in each report.

### Technology Architecture

S&OP can run on spreadsheets, but larger organizations typically use planning platforms. Common architecture elements:

| Component | Function |
| --- | --- |
| Data integration layer | Pulls sales, shipments, inventory, orders, and master data from ERP, CRM, and warehouse systems |
| Statistical forecasting engine | Baseline forecasts, hierarchy reconciliation, and accuracy tracking |
| Consensus and collaboration workspace | Captures overrides, assumptions, and approvals with audit trail |
| Constraint and optimization engine | Capacity checks, aggregate optimization, scenario solving |
| Financial integration module | Converts volumes to revenue, cost, margin, and cash |
| Scenario manager | Stores and compares alternative plans |
| Dashboards and reporting | KPIs, exception views, executive packs |
| Execution interfaces | Publishes the approved plan to MPS, DRP, and MRP |

Vendor product names and module boundaries vary and change over time, so selection should be based on the process requirements and data architecture of each organization.

**Data integrity requirements**

- A single **product hierarchy** and **customer hierarchy** shared by demand, supply, and finance.
- Consistent **units of measure** and conversion rules between volume and financial values.
- Version control for plans, so each approved plan can be reproduced and compared with actuals.
- Clear separation of **unconstrained demand**, **constrained plan**, and **actuals**.

### Reference Implementation

The following Python sketch illustrates three core S&OP calculations: aggregate forecast metrics, a capacity-load check, and an aggregate planning comparison of level and chase strategies.

**Example**

```python
def forecast_metrics(actuals, forecasts):
    n = len(actuals)
    abs_err = [abs(a - f) for a, f in zip(actuals, forecasts)]
    signed = [f - a for a, f in zip(actuals, forecasts)]
    total_a = sum(actuals)
    mad = sum(abs_err) / n
    cum_a_minus_f = sum(a - f for a, f in zip(actuals, forecasts))
    return {
        "wmape_pct": 100 * sum(abs_err) / total_a,
        "bias_pct": 100 * sum(signed) / total_a,
        "mad": mad,
        "tracking_signal": cum_a_minus_f / mad,
    }


def capacity_check(demand, hours_per_unit, capacity_hours):
    load = sum(demand[f] * hours_per_unit[f] for f in demand)
    return {
        "load_hours": load,
        "utilization_pct": 100 * load / capacity_hours,
        "gap_hours": max(0.0, load - capacity_hours),
    }


def plan_cost(production, demand, hold_cost, change_cost, start_inv=0):
    inv, holding, changes = start_inv, 0.0, 0.0
    prev = production[0]
    for t, (p, d) in enumerate(zip(production, demand)):
        inv += p - d
        if inv < 0:
            return None  # infeasible: shortage not allowed in this model
        holding += hold_cost * inv
        if t > 0:
            changes += change_cost * abs(p - prev)
        prev = p
    return {"holding": holding, "rate_change": changes,
            "total": holding + changes}


if __name__ == "__main__":
    A = [100, 120, 90, 110]
    F = [110, 110, 100, 120]
    print("Forecast metrics:", {k: round(v, 2)
                                for k, v in forecast_metrics(A, F).items()})

    print("Capacity:", capacity_check(
        demand={"A": 2000, "B": 1200},
        hours_per_unit={"A": 0.5, "B": 0.8},
        capacity_hours=1600))

    demand = [100, 200, 300, 200]
    level = [200, 200, 200, 200]
    chase = [100, 200, 300, 200]
    print("Level plan:", plan_cost(level, demand, hold_cost=2, change_cost=5))
    print("Chase plan:", plan_cost(chase, demand, hold_cost=2, change_cost=5))
```

**Output**



```
Forecast metrics: {'wmape_pct': 9.52, 'bias_pct': 4.76, 'mad': 10.0, 'tracking_signal': -2.0}
Capacity: {'load_hours': 1960.0, 'utilization_pct': 122.5, 'gap_hours': 360.0}
Level plan: {'holding': 400.0, 'rate_change': 0.0, 'total': 400.0}
Chase plan: {'holding': 0.0, 'rate_change': 1500, 'total': 1500}
```

The `plan_cost` function omits the overtime premium for production above regular capacity, so the chase figure is a lower bound for that plan. This sketch is illustrative. Production S&OP tools add hierarchies, multiple resources, constraints, optimization solvers, and version management. Exact behavior varies by product and configuration.

### Common Failure Modes and Pitfalls

| Failure mode | Symptom | Corrective action |
| --- | --- | --- |
| Meetings become status reports | No decisions, no changes to plan | Require a recommendation and a decision list in every executive meeting |
| Executive absence | Decisions deferred, process loses authority | Fix sponsor accountability and the calendar |
| Forecast gaming | Sales inflate or sandbag to protect targets | Track bias and FVA by contributor, decouple forecast metrics from compensation |
| Unconstrained and constrained plans mixed | Plan promises volume supply cannot deliver | Keep the two views separate and visible |
| Spreadsheet sprawl | Multiple versions, no audit trail | Controlled data model and versioned plan |
| Finance disconnected | Volume plan and budget disagree and nobody owns the gap | Include finance in the pre-S&OP and require a financial reconciliation |
| Plan ignored by execution | MPS and MRP diverge from approved plan | Monitor the plan-to-MPS consistency check |
| Too much detail | Meetings bog down in item-level debate | Hold the process at family level and delegate detail |
| Short horizon | Capacity and supplier decisions come too late | Extend horizon to exceed the longest capacity lead time |
| Ignoring uncertainty | Single-number plan with no ranges | Present ranges, risks, and scenarios |

### Limitations

- **Aggregate accuracy hides item-level reality.** A family can hit its total while individual items are badly out of stock or overstocked, so lower layers still need item-level control.
- **Monthly cadence is slow for volatile conditions.** Events can invalidate a plan between cycles, so many organizations add event-triggered reviews and shorter-horizon sensing.
- **Linear and aggregate models simplify reality.** They typically assume linear costs and ignore setup structure, so results are directional.
- **The process depends on behavior.** Incentives, trust, and executive engagement determine outcomes more than tooling does.
- **Reported benefits vary.** Published claims about inventory and service improvement from S&OP depend heavily on baseline maturity and implementation quality, and independent evidence strength varies [Unverified].

**Key Points**

- S&OP is a monthly, cross-functional decision process that reconciles demand, supply, inventory, and finance into one approved aggregate plan.
- The five-step cycle is data gathering, demand review, supply review, pre-S&OP reconciliation, and the executive meeting.
- Planning at family level exploits risk pooling, since aggregate forecast error is relatively smaller than item-level error when errors are not strongly correlated.
- Unconstrained demand, constrained supply plan, and actuals must be tracked as separate views.
- Capacity checks convert family volumes to resource load. Gaps are closed through defined supply options or by changing the demand plan.
- Chase, level, and hybrid strategies trade labor and capacity cost against inventory cost.
- S&OP sets inventory and service policies that constrain the MPS, DRP, MRP, and demand driven buffers.
- In tiered structures, each tier's S&OP output becomes the next tier's input, and shared horizons, flexibility bands, and aligned calendars reduce distortion.

**Conclusion**

Sales and Operations Planning is the governance layer that turns forecasts, capacity, inventory policy, and financial targets into a single, committed operating plan. It works by forcing cross-functional reconciliation at an aggregate level, keeping unconstrained demand distinct from what supply can deliver, and quantifying the options and financial effects of closing gaps. Within a tiered supply structure it is the point at which demand signals are converted into capacity and material commitments, which makes the quality of shared horizons, ranges, and calendars between tiers a major factor in how much distortion travels upstream. Its results depend as much on disciplined behavior, clear decision rights, and executive engagement as on the quality of the models and tools used.

**Related Topics**

- Integrated Business Planning and strategic scenario integration
- Statistical forecasting methods and hierarchical reconciliation
- Forecast Value Added analysis and bias management
- Aggregate planning optimization and linear programming
- Master Production Schedule development and time fences
- Rough-cut and detailed capacity planning
- Materials Requirements Planning and multilevel BOM explosion
- Distribution Requirements Planning and multi-echelon replenishment
- Demand Driven Planning and buffer positioning
- Demand sensing and short-horizon signal processing
- Collaborative planning with suppliers and customers (extended S&OP, CPFR)
- Bullwhip effect measurement and mitigation
- Supply chain risk management and scenario planning
- Planning performance metrics and governance
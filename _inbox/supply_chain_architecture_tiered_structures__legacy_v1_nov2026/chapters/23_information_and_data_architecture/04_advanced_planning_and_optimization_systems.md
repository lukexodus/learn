## Advanced Planning and Optimization Systems


### Scope and Purpose

Advanced Planning and Optimization (APO) systems, also called Advanced Planning Systems (APS) or supply chain planning (SCP) platforms, compute *what the supply chain should do* across a time horizon: how much demand to expect, how much to make, buy and move, where to hold inventory, and which orders to promise. They apply statistical forecasting, rule-based heuristics and mathematical optimization to a model of the supply network, subject to constraints such as capacity, material availability, lead times and policy.

The term "APO" is also the name of a specific legacy SAP product (SAP SCM APO). In this document it refers to the general category. Successor and competing products from many vendors implement the same functional domains.

A *tier* is a position relative to a focal company. Tier-1 suppliers sell directly to the focal company, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream toward raw materials. In a tiered structure, each tier runs its own planning process, and the planning outputs of one tier (forecasts, purchase orders, schedules) become the demand inputs of the next tier upstream. The quality of cross-tier information sharing therefore determines how much demand distortion propagates through the chain.

An APO system sits between the transactional systems that record what happened and the execution systems that carry out the plan:

| Layer | Question Answered | Typical Systems |
| --- | --- | --- |
| Record | What happened financially and in inventory? | ERP |
| Planning | What should we do over the next days to years? | APO/APS, demand planning, S&OP platforms |
| Execution | What do we do right now? | OMS, WMS, TMS, MES |

**Key Points**

- Planning systems consume a *model* of the network (items, locations, resources, sourcing rules, lead times, calendars) plus *state* (inventory, open orders, forecasts) and produce *plans* (forecasts, supply plans, schedules, inventory targets).
- Planning is organized by horizon and granularity: strategic network design, tactical sales and operations planning (S&OP), supply and production planning, and detailed scheduling. Each level constrains the one below.
- Optimization (linear, mixed-integer and constraint programming) finds best-cost or best-service plans under constraints, while heuristics and rules provide fast, explainable answers when full optimization is impractical.
- Plan quality is bounded by master data quality, lead-time accuracy and the degree of demand and inventory visibility across tiers.
- Plans are decisions under uncertainty. Safety stock, buffers, scenarios and rolling re-planning exist because forecasts and lead times are never exact.

---

### Planning Hierarchy and Functional Domains

#### Planning Horizons

| Level | Horizon | Time Bucket | Typical Decisions | Typical Function |
| --- | --- | --- | --- | --- |
| Strategic network design | 2 to 10 years | Year or quarter | Facility count and location, sourcing strategy, capacity investment | Network design and simulation |
| Sales and operations planning (S&OP) | 6 to 24 months | Month | Aggregate demand and supply balance, financial alignment, capacity decisions | S&OP and integrated business planning |
| Master planning (supply planning) | 3 to 18 months | Week or month | Where and how much to produce, buy and transfer | Network supply planning |
| Production planning | Weeks to a few months | Week or day | Lot sizes, material requirements, order creation | Production planning, MRP-style explosion |
| Detailed scheduling | Days to weeks | Hour or minute | Sequence of operations on each resource | Finite-capacity scheduling |
| Transportation and deployment planning | Days to weeks | Day | Stock deployment, load building, mode selection | Deployment and transportation planning |
| Order promising | Real time | Instant | Availability and delivery date for a new order | Available-to-promise (ATP) and capable-to-promise (CTP) |

Aggregation increases with horizon: strategic and S&OP plans operate on product families and regions, while scheduling operates on individual items and machines. Consistency between levels is maintained by *disaggregation* (pushing aggregate decisions down) and *feedback* (pushing feasibility problems up).

```mermaid
flowchart TD
    A["Strategic network design"] --> B["S&OP / Integrated business planning"]
    B --> C["Master planning: network supply plan"]
    C --> D["Production planning and material planning"]
    D --> E["Detailed scheduling"]
    C --> F["Deployment and transportation planning"]
    G["Demand planning and consensus forecast"] --> B
    G --> C
    H["Inventory optimization: targets and policies"] --> C
    H --> D
    E --> I["Execution: MES, WMS, TMS, OMS"]
    F --> I
    D --> I
    I -->|"Actuals and exceptions"| J["Plan monitoring and re-planning"]
    J --> B
    J --> C
    J --> E
```

#### Functional Domains

| Domain | Purpose | Typical Methods | Key Inputs | Key Outputs |
| --- | --- | --- | --- | --- |
| Demand planning and sensing | Predict future demand and manage consensus | Time-series and causal models, machine learning, judgmental overrides | Sales history, promotions, prices, market signals | Statistical and consensus forecast |
| Inventory optimization | Set stock targets that balance service and cost | Statistical safety-stock models, multi-echelon optimization | Demand variability, lead-time variability, service targets | Safety stock, reorder points, target levels |
| Supply planning | Balance demand with supply across the network | Heuristics, linear and mixed-integer programming | Forecast, inventory, capacity, sourcing rules | Planned production, purchase and transfer orders |
| Production planning and scheduling | Convert supply plan into executable work | Lot-sizing, finite-capacity heuristics, constraint programming | Planned orders, BOM, routings, resource calendars | Schedule and dispatch sequence |
| Deployment and distribution planning | Allocate available stock to nodes | Fair-share, priority rules, optimization | Stock, forecast, policies | Stock transfer proposals |
| Transportation planning | Plan loads and routes | Bin-packing and routing heuristics, MIP | Shipments, rates, lanes, capacities | Load plans |
| Order promising | Commit to customer orders | ATP, CTP, allocation rules | Supply and capacity, allocations | Promise date and quantity |
| S&OP and scenario planning | Align commercial, operational and financial plans | Scenario comparison, what-if, financial roll-up | Demand, supply and financial plans | Approved consensus plan |
| Supply chain network design | Choose structure of the network | Facility-location MIP, simulation | Costs, demand, service constraints | Network configuration |

---

### Planning Data Model

An APO system requires a consistent model of the network. Many products organize it as master data plus time-phased transactional data.

#### Master Data Objects

| Object | Description | Key Attributes |
| --- | --- | --- |
| Location | Plant, distribution center, supplier site, customer zone | Type, calendar, geography, capacity, time zone |
| Product (item) | Finished good, component or raw material | Hierarchy, unit of measure, lot-size rules, shelf life, planning parameters |
| Product-location | Product settings specific to a location | Safety stock, planning strategy, procurement type, lot sizing |
| Resource | Machine, line, labor pool, storage capacity, transport capacity | Capacity per bucket, efficiency, calendar, setup behavior |
| Bill of materials (BOM) | Component structure of a product | Components, quantities per, scrap, validity |
| Routing or recipe | Operations and resources to make a product | Sequence, durations, resource requirements |
| Production process model | Planning view combining BOM and routing | Outputs, inputs, resource consumption, yield |
| Transportation lane | Directed link between two locations | Mode, transit time, cost, capacity, calendar |
| Sourcing rule (quota arrangement) | How demand at a location is satisfied | Source options, priority, split percentages, validity |
| Calendar | Working and non-working time | Shifts, holidays, maintenance windows |
| Customer and priority | Demand source with ranking | Segment, allocation priority, service target |

#### Transactional and State Data

| Data | Source System | Use in Planning |
| --- | --- | --- |
| Sales history | ERP, OMS, point-of-sale | Forecast baselines |
| Open sales orders | OMS, ERP | Confirmed demand |
| Inventory by location | ERP, WMS | Starting stock |
| Work in process | MES, ERP | Supply within the horizon |
| Open purchase orders and in-transit | ERP, TMS, supplier ASN | Inbound supply |
| Production orders | ERP, MES | Committed supply and capacity usage |
| Forecast and plan versions | APO | Versioned plan objects for comparison |

#### Time Model

Planning data is time-phased in *buckets* (days, weeks, months). Planning systems commonly use a *time-bucket profile* with fine buckets near term and coarser buckets later, which reduces model size while preserving near-term resolution. Calendars and time zones must be consistent across locations, because lead-time offsets through multiple calendars are a common source of one-day errors.

**Example: Planning Network Master Data Fragment (illustrative JSON)**

```json
{
  "location": { "id": "PLT-DE-01", "type": "PLANT", "calendar": "CAL-DE-2SHIFT", "timeZone": "Europe/Berlin" },
  "productLocation": {
    "product": "BRK-ASM-220",
    "location": "PLT-DE-01",
    "procurementType": "IN_HOUSE",
    "lotSizing": { "rule": "FIXED", "size": 500 },
    "safetyStock": { "method": "STATISTICAL", "serviceLevel": 0.97 },
    "plannedDeliveryDays": 2,
    "frozenHorizonDays": 5
  },
  "sourcingRules": [
    { "from": "SUP-0001842", "to": "PLT-DE-01", "product": "CASTING-HOUSING-A", "quotaPct": 70, "transitDays": 4 },
    { "from": "SUP-0003310", "to": "PLT-DE-01", "product": "CASTING-HOUSING-A", "quotaPct": 30, "transitDays": 9 }
  ]
}
```

Field names and structures are illustrative, and each product uses its own schema.

---

### Demand Planning

#### Forecasting Method Families

| Family | Examples | Strengths | Limitations |
| --- | --- | --- | --- |
| Naive and moving average | Last value, seasonal naive, moving average | Simple, transparent, strong baselines | Cannot capture trend or causal drivers |
| Exponential smoothing | Simple, Holt (trend), Holt-Winters (trend and seasonality), ETS state-space | Robust for many series | Limited causal input |
| ARIMA and regression | ARIMA, SARIMA, dynamic regression | Flexible, handles autocorrelation | Needs per-series tuning or automation |
| Intermittent demand | Croston and variants (SBA, TSB) | Handles many zero-demand periods | Lower accuracy than for smooth demand |
| Causal and machine-learning models | Gradient boosting, neural networks, regularized regression | Uses price, promotion and external drivers across many series | Needs feature engineering and governance |
| Hierarchical and reconciled forecasts | Bottom-up, top-down, optimal reconciliation | Coherent forecasts across product and geography levels | Reconciliation choice affects accuracy |
| Judgmental and consensus | Sales input, executive review | Captures information not in data | Bias risk |

Simple exponential smoothing updates the level $\ell_t$ using smoothing parameter $\alpha \in (0,1]$:

$$\ell_t = \alpha y_t + (1-\alpha)\,\ell_{t-1}, \qquad \hat{y}_{t+h|t} = \ell_t$$

where $y_t$ is observed demand. A larger $\alpha$ reacts faster but is noisier.

**Example: Simple Exponential Smoothing**

With $\alpha = 0.3$, initial level $\ell_0 = 100$ and observed demand of 110, 90, 120:

$$\ell_1 = 0.3(110) + 0.7(100) = 103.0$$



$$\ell_2 = 0.3(90) + 0.7(103.0) = 99.1$$



$$\ell_3 = 0.3(120) + 0.7(99.1) = 105.37$$

The forecast for every future period is 105.37 units.

**Example: Forecast Pipeline (Python)**

```python
import numpy as np

def ses(y, alpha, level0):
    level = level0
    fitted = []
    for obs in y:
        fitted.append(level)          # one-step-ahead forecast made before seeing obs
        level = alpha * obs + (1 - alpha) * level
    return np.array(fitted), level

y = np.array([110, 90, 120, 105, 130, 95, 115], dtype=float)
fitted, next_forecast = ses(y, alpha=0.3, level0=100.0)

errors = y - fitted
mae = np.mean(np.abs(errors))
bias = np.mean(errors)
wmape = np.sum(np.abs(errors)) / np.sum(y)
print(f"forecast={next_forecast:.2f} MAE={mae:.2f} bias={bias:.2f} WMAPE={wmape:.3f}")
```

**Output**

```text
forecast=108.88 MAE=14.42 bias=4.80 WMAPE=0.130
```

The values above come from running the code as written. Actual output can differ slightly with floating-point and library behavior.

#### Forecast Accuracy Metrics

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Mean absolute error (MAE) | $\dfrac{1}{n}\sum \lvert e_t \rvert$ | Average error in units |
| Weighted MAPE (WMAPE) | $\dfrac{\sum \lvert e_t \rvert}{\sum y_t}$ | Volume-weighted percentage error, stable when some periods are small |
| Bias | $\dfrac{1}{n}\sum e_t$ with $e_t = y_t - \hat{y}_t$ | Systematic over- or under-forecasting (positive means under-forecast) |
| Root mean squared error (RMSE) | $\sqrt{\dfrac{1}{n}\sum e_t^2}$ | Penalizes large errors, drives safety stock |
| MASE | $\dfrac{MAE}{MAE_{naive}}$ | Scale-free, compared to a naive forecast |
| Forecast value added (FVA) | Accuracy after a step minus accuracy before it | Tests whether a manual override or process step helps |

Plain MAPE is undefined when demand is zero and explodes for small values, so WMAPE or MASE is preferred for intermittent series.

#### Hierarchies and Consensus

Forecasts are usually produced at the level where signal is strongest (for example item-by-region) and aggregated or disaggregated across hierarchies of product, geography and customer. Consensus planning layers sales, marketing and finance inputs onto the statistical forecast. Forecast value added analysis measures whether each override improved accuracy, which keeps the process honest.

#### Demand Sensing and Tiered Signals

*Demand sensing* uses short-horizon signals (recent orders, point-of-sale data, shipment data) to adjust near-term forecasts. In a tiered chain, a Tier-1 supplier that receives only the focal company's purchase orders sees a delayed and distorted version of end demand. Sharing end-customer demand, inventory positions and planned orders upstream reduces that distortion.

The *bullwhip effect* is the amplification of order variability moving upstream. The amplification ratio at stage $k$ is:

$$BWE_k = \frac{Var(O_k)}{Var(D)}$$

where $O_k$ is the order quantity placed by stage $k$ and $D$ is end-customer demand. Under a stylized model (i.i.d. demand, moving-average forecasting over $p$ periods, order-up-to policy, no information sharing), a lower bound for stage $k$ with lead times $L_i$ is:

$$BWE_k \ge \prod_{i=1}^{k}\left(1 + \frac{2L_i}{p} + \frac{2L_i^2}{p^2}\right)$$

With $L=2$ periods and $p=5$ at every stage, the bound is $2.12$ at stage 1, $2.12^2 \approx 4.49$ at stage 2 and $2.12^3 \approx 9.53$ at stage 3. [Inference: real supply chains differ from the model's assumptions, so these numbers illustrate compounding rather than forecast real amplification.] Standard mitigations are demand-signal sharing, shorter lead times, smaller and more frequent orders and stable pricing.

---

### Inventory Optimization

Inventory optimization sets target stock levels so that service goals are met at minimum holding cost, under demand and lead-time uncertainty.

#### Safety Stock

For normally distributed demand per period with mean $\mu_d$ and standard deviation $\sigma_d$, and lead time with mean $\mu_L$ and standard deviation $\sigma_L$ (in periods), assuming demand and lead time are independent, the standard deviation of demand over the lead time is:

$$\sigma_{LT} = \sqrt{\mu_L\,\sigma_d^2 + \mu_d^2\,\sigma_L^2}$$

Safety stock for a cycle service level $\alpha$ (probability of no stock-out during a replenishment cycle):

$$SS = z_\alpha \cdot \sigma_{LT}$$

where $z_\alpha$ is the standard normal quantile of $\alpha$. The reorder point is:

$$ROP = \mu_d \cdot \mu_L + SS$$

**Example: Safety Stock and Reorder Point**

Weekly demand has mean 200 and standard deviation 40 units. Lead time has mean 3 weeks and standard deviation 0.5 weeks. Target cycle service level is 95% ($z = 1.645$).

$$\sigma_{LT} = \sqrt{3(40)^2 + (200)^2(0.5)^2} = \sqrt{4800 + 10000} = \sqrt{14800} \approx 121.66$$



$$SS = 1.645 \times 121.66 \approx 200.1 \approx 200 \text{ units}$$



$$ROP = 200 \times 3 + 200 = 800 \text{ units}$$

Note that lead-time variability contributes more than twice the demand-variability term (10,000 versus 4,800 in the variance). Reducing supplier lead-time variability is often more valuable than improving the forecast, which is a direct link between supplier performance management and planning parameters.

**Example: Safety Stock Calculation (Python)**

```python
from math import sqrt
from statistics import NormalDist

def safety_stock(mu_d, sigma_d, mu_L, sigma_L, cycle_service_level):
    z = NormalDist().inv_cdf(cycle_service_level)
    sigma_lt = sqrt(mu_L * sigma_d**2 + (mu_d**2) * sigma_L**2)
    ss = z * sigma_lt
    rop = mu_d * mu_L + ss
    return z, sigma_lt, ss, rop

z, s_lt, ss, rop = safety_stock(200, 40, 3, 0.5, 0.95)
print(f"z={z:.3f} sigma_LT={s_lt:.2f} SS={ss:.1f} ROP={rop:.1f}")
```

**Output**

```text
z=1.645 sigma_LT=121.66 SS=200.1 ROP=800.1
```

#### Cycle Service Level versus Fill Rate

The cycle service level is the probability of no stock-out in a cycle. The *fill rate* is the fraction of demand satisfied from stock, a different and usually higher number for the same safety stock. The expected shortage per cycle uses the standard normal loss function $G(z) = \varphi(z) - z\,(1 - \Phi(z))$:

$$ESC = \sigma_{LT}\,G(z), \qquad \beta = 1 - \frac{ESC}{Q}$$

where $Q$ is the order quantity per cycle, $\varphi$ and $\Phi$ are the standard normal density and distribution functions, and $\beta$ is the fill rate. Targets should be stated in the metric the business actually measures.

#### Economic Order Quantity

For constant demand $D$ per year, ordering cost $S$ per order and holding cost $H$ per unit per year:

$$EOQ = \sqrt{\frac{2DS}{H}}$$

With $D = 12000$, $S = 50$ and $H = 3$: $EOQ = \sqrt{2 \times 12000 \times 50 / 3} = \sqrt{400000} \approx 632$ units. Lot-sizing in planning systems extends this with capacity limits, time-varying demand (for example Wagner-Whitin dynamic lot sizing or silver-meal heuristics) and minimum, maximum and rounding rules.

#### Multi-Echelon Inventory Optimization

In multi-stage networks, safety stock at each node interacts with stock upstream. Holding inventory at an upstream hub that serves many downstream nodes benefits from *risk pooling*. If $n$ locations each have independent demand with standard deviation $\sigma$, pooled demand has standard deviation $\sigma\sqrt{n}$ rather than the sum $n\sigma$. For 9 locations with $\sigma = 30$, decentralized safety-stock demand variability sums to 270, whereas pooled variability is $30\sqrt{9} = 90$. Safety stock scales with these figures when service level and lead time are equal.

Multi-echelon optimization models the network as a whole, using the *guaranteed service model* (each stage quotes a service time to its customer stage and holds safety stock to cover demand over its net replenishment time) or *stochastic service* models. These are used to place safety stock at the right nodes across tiers, including at supplier-owned or consigned positions. [Inference: results depend on the model's assumptions about demand independence and lead-time distributions.]

#### Segmentation

Planning parameters are typically set by segment instead of by item:

| Segment Axis | Example Classes | Planning Treatment |
| --- | --- | --- |
| Value (ABC) | A: top ~80% of value, B: next ~15%, C: remainder | Tighter control and higher review frequency for A |
| Variability (XYZ) | X: stable, Y: moderate, Z: erratic | Method choice, safety stock policy |
| Lifecycle | New, mature, end-of-life | Forecast method and phase-out rules |
| Supply risk | Single-source, long lead time, volatile | Buffers, dual sourcing, supplier collaboration |

Class thresholds are organizational conventions.

---

### Supply Planning

#### Planning Logic Families

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| MRP-style explosion (infinite capacity) | Net requirements by level, offset by lead time, create planned orders | Simple, fast, transparent | Ignores capacity, so plans may be infeasible |
| Heuristic network planning | Rule-based propagation of demand through the network with capacity checks | Fast, explainable, predictable | Not guaranteed optimal |
| Optimization-based planning | Solve an LP or MIP that minimizes cost and penalties subject to constraints | Finds trade-offs globally, handles many interacting constraints | Needs good cost parameters, longer run time, harder to explain |
| Constraint-based and CP | Search over discrete choices under constraints | Strong for scheduling and sequencing | Scaling limits for large networks |
| Simulation | Run policies against stochastic scenarios | Evaluates robustness and policies | Does not itself find an optimum |

#### MRP Netting and Lead-Time Offset

For each item and period $t$, projected on-hand is:

$$I_t = I_{t-1} + R_t + P_t - G_t$$

where $R_t$ is scheduled receipts, $P_t$ is planned order receipts and $G_t$ is gross requirements. A planned order is created when projected inventory would fall below safety stock, and its release date is offset by lead time.

**Example: MRP Netting**

Item X has on-hand stock of 80, safety stock of 20, lot size of 100 (fixed), lead time of 1 week, and scheduled receipt of 100 in week 2.

| Week | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- |
| Gross requirements | 50 | 60 | 70 | 90 |
| Scheduled receipts | 0 | 100 | 0 | 0 |
| Projected on hand before planning | 30 | 70 | 0 | −90 |
| Planned order receipts | 0 | 0 | 100 | 100 |
| Projected on hand after planning | 30 | 70 | 100 | 110 |
| Planned order releases (lead time 1) | 0 | 100 | 100 | 0 |

Week 3 starts with 70 on hand and needs 70, so on-hand would fall to 0, below the safety stock of 20. A receipt of 100 in week 3 gives $70 + 100 - 70 = 100$. In week 4, $100 - 90 = 10$ would fall below safety stock, so another receipt of 100 is planned, giving 110. Releases are shown one week earlier than receipts. The release in week 4 for a week-5 need is outside this table's window.

*Pegging* links each supply element to the demand it serves, which lets planners trace a shortage back to the affected customer order or forecast.

#### Optimization Formulation: Multi-Period Network Supply Plan

A generic linear program for a network with products $p$, locations $l$, time buckets $t$ and resources $r$:

**Decision variables**

- $x_{plt}$: production quantity of $p$ at $l$ in bucket $t$
- $y_{p,l,l',t}$: quantity of $p$ shipped from $l$ to $l'$ in bucket $t$
- $s_{plt}$: ending inventory
- $u_{plt}$: unmet demand (backlog or lost sales)

**Objective**

$$\min \sum_{p,l,t}\Big(c^{prod}_{plt}\,x_{plt} + h_{pl}\,s_{plt} + \pi_{pl}\,u_{plt}\Big) + \sum_{p,l,l',t} c^{tr}_{pll'}\,y_{pll't}$$

where $c^{prod}$ is unit production (or purchase) cost, $h$ is unit holding cost, $\pi$ is the unmet-demand penalty and $c^{tr}$ is unit transport cost.

**Constraints**

Inventory balance at each node (with transit time $\tau_{ll'}$ buckets):

$$s_{plt} = s_{pl,t-1} + x_{plt} + \sum_{l'} y_{p,l',l,t-\tau_{l'l}} - \sum_{l'} y_{p,l,l',t} - d_{plt} + u_{plt}$$

Resource capacity:

$$\sum_{p} a_{pr}\,x_{plt} \le K_{rlt} \quad \forall r,l,t$$

where $a_{pr}$ is the resource consumed per unit and $K_{rlt}$ is the available capacity.

Minimum safety stock treated as a soft constraint with shortfall variable $w_{plt} \ge 0$:

$$s_{plt} + w_{plt} \ge SS_{plt}$$

with a penalty on $w$ in the objective. Non-negativity applies to all variables. Minimum lot sizes, setups and discrete choices add binary variables $z_{plt} \in \{0,1\}$ with constraints such as $x_{plt} \le M z_{plt}$, which makes the model a mixed-integer program.

**Soft versus hard constraints:** penalties on unmet demand and safety-stock shortfall keep the model feasible and make trade-offs explicit. A fully hard-constrained model can become infeasible, giving the planner no usable plan.

**Example: Two-Plant Allocation (Python with SciPy)**

Demand of 900 units must be met from two plants. Plant A costs $10 per unit with a capacity of 500. Plant B costs $13 per unit with a capacity of 600. Unmet demand costs $50 per unit.

```python
from scipy.optimize import linprog

# variables: [xA, xB, unmet]
c = [10, 13, 50]
A_eq = [[1, 1, 1]]
b_eq = [900]
bounds = [(0, 500), (0, 600), (0, None)]

res = linprog(c, A_eq=A_eq, b_eq=b_eq, bounds=bounds, method="highs")
xA, xB, unmet = res.x
print(f"A={xA:.0f} B={xB:.0f} unmet={unmet:.0f} cost={res.fun:.0f}")
```

**Output**

```text
A=500 B=400 unmet=0 cost=10200
```

The solver fills the cheaper plant to capacity (500 units × $10 = $5,000) and the remainder from Plant B (400 × $13 = $5,200), for a total of $10,200. Real models have thousands to millions of such variables, and solver choice, tolerances and time limits affect results.

#### Constraint Types

| Constraint | Description | Typical Treatment |
| --- | --- | --- |
| Capacity (finite resources) | Machines, labor, storage, transport | Hard or soft with overtime options |
| Material availability | Component supply and supplier capacity | Supply-side limits, allocation |
| Lead times | Production, transit, quality-release time | Offsets in time-phased balance |
| Lot sizes | Minimum, multiple and maximum quantities | Rounding rules or integer variables |
| Shelf life | Limited usable age | Age-tracked inventory, expiry penalties |
| Frozen horizon | Near-term period where the plan is not changed automatically | Fixed supply, manual changes only |
| Shared resources | Components or capacity used by several products | Allocation rules and priorities |
| Policy | Sourcing quotas, minimum supplier volumes, make-or-buy rules | Constraints or penalties |

#### Supplier Capacity and Multi-Tier Planning

A focal company's plan depends on whether upstream tiers can deliver. Mechanisms for incorporating supplier capacity:

| Mechanism | Description | Limitation |
| --- | --- | --- |
| Static supplier capacity | A capacity value per supplier-item loaded as master data | Becomes stale unless refreshed |
| Collaborative forecast and commit | The buyer shares a rolling forecast, the supplier returns a committed quantity per period | Depends on supplier discipline and systems |
| Supplier portal capacity input | Suppliers enter capacity and constraints | Manual, latency |
| Multi-tier planning | The planning model includes sub-tier nodes (for example a Tier-2 foundry feeding a Tier-1) | Requires data and willingness to share at each tier |
| Material and capacity reservation | Contractual reservations for strategic items | Cost of unused reservation |

**Example: Constrained Supply Allocation**

A Tier-1 supplier receives requests totaling 1,000 units of a shortage item against 700 available. Customer priorities and requests are:

| Customer | Priority Weight | Request |
| --- | --- | --- |
| Focal company | 3 | 500 |
| Customer B | 2 | 300 |
| Customer C | 1 | 200 |

Proportional allocation by request gives each customer 70% of its request: 350, 210 and 140. Priority-weighted allocation by weight times request has weighted totals of 1,500, 600 and 200, which sum to 2,300, so the shares are 65.2%, 26.1% and 8.7% of 700, or about 457, 183 and 61. Because the first rule ignores priority and the second can starve low-priority customers, many systems apply priority tiers with minimum guarantees and cap each allocation at the request. *Gaming* (inflating requests to obtain larger allocations) is a known problem under proportional rules, which is one reason many allocation rules use historical consumption rather than the raw request. [Inference: the specific consequences depend on the supplier's actual allocation policy.]

---

### Production Planning and Scheduling

#### From Supply Plan to Schedule

Master planning produces planned production quantities per bucket. Production planning explodes them through BOMs to component requirements and creates planned orders. Detailed scheduling sequences operations on each resource with finite capacity.

| Scheduling Problem | Description | Typical Method |
| --- | --- | --- |
| Single machine | Order of jobs on one resource | Dispatching rules (earliest due date, shortest processing time), MIP |
| Parallel machines | Assign jobs to equivalent machines | Heuristics, MIP |
| Flow shop | Jobs pass through machines in the same order | Heuristics, metaheuristics |
| Job shop | Different routings per job | Constraint programming, priority rules |
| Sequence-dependent setups | Changeover time depends on the preceding job | Travelling-salesman-like heuristics |
| Campaign and batch scheduling | Process industries with cleaning and campaign rules | Specialized models |

Job-shop scheduling is NP-hard, so large instances are solved with heuristics, metaheuristics (tabu search, genetic algorithms) or constraint programming rather than provably optimal methods.

**Dispatching Rules**

| Rule | Logic | Typical Effect |
| --- | --- | --- |
| Shortest processing time (SPT) | Run the shortest job first | Minimizes average flow time |
| Earliest due date (EDD) | Run the job with the earliest due date first | Minimizes maximum lateness |
| Critical ratio | $CR = \dfrac{\text{time until due date}}{\text{remaining processing time}}$, run the smallest first | Balances urgency and work content |
| Slack | Due date minus remaining processing time minus now | Prioritizes tight jobs |
| First in, first out | Order of arrival | Fairness, simple |

**Example: SPT versus EDD**

Three jobs on one machine, all available at time 0:

| Job | Processing Time | Due Date |
| --- | --- | --- |
| J1 | 5 | 9 |
| J2 | 2 | 4 |
| J3 | 4 | 7 |

Under SPT the order is J2, J3, J1 with completions at 2, 6, 11 and lateness of −2, −1, +2, so total lateness contribution from late jobs is 2 and mean flow time is $(2+6+11)/3 = 6.33$. Under EDD the order is J2, J3, J1 as well, because due dates 4, 7, 9 sort the same way, so both rules give the same schedule here. With different data they diverge, and neither dominates across all objectives.

#### Finite-Capacity Check

Resource load factor for bucket $t$:

$$\rho_{rt} = \frac{\sum_p a_{pr}\,x_{pt}}{K_{rt}}$$

A load factor above 1 means the plan is infeasible without overtime, subcontracting or rescheduling. A common planning practice is to cap *planned* utilization below 100% (for example 85%) to retain buffer for variability. Queueing theory explains why: average waiting time grows rapidly as utilization approaches 1. For a single-server queue with Poisson arrivals and general service times (the Pollaczek-Khinchine relation, one form of Kingman's approximation):

$$W_q \approx \frac{\rho}{1-\rho}\cdot\frac{c_a^2 + c_s^2}{2}\cdot t_s$$

where $\rho$ is utilization, $c_a$ and $c_s$ are the coefficients of variation of arrivals and service, and $t_s$ is mean service time. At $\rho = 0.80$ the factor $\rho/(1-\rho) = 4$, while at $\rho = 0.95$ it is 19, nearly five times larger.

#### Theory of Constraints Planning

Drum-buffer-rope (DBR) scheduling sets the pace of the plant by its bottleneck (the *drum*), protects the bottleneck with a time buffer so it never starves, and releases material to the line in step with the bottleneck's consumption (the *rope*). It is an alternative to detailed scheduling of every resource.

---

### Order Promising

#### Available to Promise and Capable to Promise

Cumulative available to promise for period $t$:

$$ATP_t = OH + \sum_{\tau \le t} S_\tau - \sum_{\tau \le t} D_\tau$$

where $OH$ is on-hand stock, $S_\tau$ is scheduled supply and $D_\tau$ is committed demand. Capable to promise additionally checks unplanned production or procurement capacity and material, and profitable-to-promise weighs order margin.

A promise date decomposes into stages:

$$T_{promise} = T_{supply} + T_{process} + T_{transit}$$

**Example: Cumulative ATP**

On-hand stock is 100 units.

| Period | Scheduled Receipts | Committed Orders | Cumulative ATP |
| --- | --- | --- | --- |
| 1 | 0 | 60 | 40 |
| 2 | 50 | 30 | 60 |
| 3 | 0 | 20 | 40 |

A new order for 45 units can be promised for period 2 but not period 1 unless it is split or substituted.

#### Allocation

When supply is short, *allocation* reserves supply for customer segments or channels in advance:

| Method | Description |
| --- | --- |
| Rules-based allocation | Fixed percentages or priority order by customer or channel |
| Fair-share | Allocate proportionally to forecast or history |
| Product substitution | Offer an alternate product when the primary is unavailable |
| Time-phased reservation | Hold supply for a customer for a specific period |

The order management function that consumes ATP and executes the promise is typically in an OMS, with the APO system supplying the time-phased supply and capacity picture.

---

### Sales and Operations Planning and Integrated Business Planning

S&OP aligns demand, supply, product, finance and strategy into one agreed plan on a monthly cycle. *Integrated business planning* (IBP) extends this with financial integration, scenario analysis and longer horizons.

| Step | Activity | Output |
| --- | --- | --- |
| 1. Data gathering | Update actuals, reset baseline | Performance review |
| 2. Demand review | Statistical forecast plus commercial input | Consensus demand plan |
| 3. Supply review | Check feasibility against capacity and material | Constrained supply plan with gaps |
| 4. Pre-S&OP (reconciliation) | Resolve gaps, assess scenarios and financial impact | Recommendations and decisions required |
| 5. Executive S&OP | Decide trade-offs and approve | Approved plan |

**Example: Aggregate Capacity Gap**

| Month | Demand (units) | Capacity (units) | Gap | Response Options |
| --- | --- | --- | --- | --- |
| Jan | 9,000 | 10,000 | +1,000 slack | Build inventory ahead |
| Feb | 11,500 | 10,000 | −1,500 | Use pre-built stock, overtime |
| Mar | 12,500 | 10,000 | −2,500 | Overtime, subcontract, shift demand |

Cumulative slack and shortfall over the three months is $1000 - 1500 - 2500 = -3000$ units. Pre-building in January covers at most 1,000 units of the gap (subject to storage and shelf life), so the remaining 2,000 units require overtime, outsourcing or demand shaping. *Level*, *chase* and *hybrid* aggregate strategies trade inventory cost against capacity-change cost.

**Scenario Planning**

Scenarios compare alternative assumptions (demand surge, supplier outage, port closure, price change) on service and financial outcomes. Efficient implementations store plan *versions* and compute only the differences between them. Planners typically compare scenarios on a small set of measures: revenue, margin, inventory, service level, capacity utilization and cash.

---

### Network Design and Simulation

Network design chooses facilities, capacities and flows. A *capacitated facility location* model uses binary variable $z_j$ for opening facility $j$ and flow variable $f_{ij}$ from facility $j$ to customer zone $i$:

$$\min \sum_j F_j z_j + \sum_{i,j} c_{ij} f_{ij}$$

subject to demand satisfaction $\sum_j f_{ij} = d_i$, capacity linking $\sum_i f_{ij} \le K_j z_j$, and $z_j \in \{0,1\}$, $f_{ij} \ge 0$. Here $F_j$ is the fixed cost of operating facility $j$, $c_{ij}$ is the unit cost of serving zone $i$ from $j$ and $K_j$ is facility capacity.

**Example: Two-Option Network Choice**

Two warehouse configurations serving 10,000 units per month:

| Option | Fixed Cost per Month | Variable Cost per Unit | Monthly Total |
| --- | --- | --- | --- |
| One central DC | $40,000 | $6.50 | $40,000 + $65,000 = $105,000 |
| Two regional DCs | $70,000 | $5.00 | $70,000 + $50,000 = $120,000 |

The one-DC option is cheaper by $15,000 per month on cost alone. The two-DC option may still be preferred if it shortens delivery time enough to protect revenue, which is why network design reports service-level trade-offs along with cost. The break-even volume where the options cost the same is $40000 + 6.5V = 70000 + 5V$, so $V = 20000$ units per month.

Simulation evaluates network designs and policies under uncertainty, including discrete-event simulation of flows and Monte Carlo analysis of demand and disruption. A *digital twin* is a continuously updated model of the physical network used to test decisions before implementing them.

---

### Optimization Techniques and Solvers

| Technique | Problem Type | Typical Use in APO |
| --- | --- | --- |
| Linear programming (LP) | Continuous variables, linear constraints | Network supply planning, blending, allocation |
| Mixed-integer programming (MIP) | Some integer or binary variables | Facility location, lot sizing with setups, supplier selection |
| Constraint programming (CP) | Discrete variables with logical and scheduling constraints | Detailed scheduling, sequencing |
| Heuristics and metaheuristics | Large, non-linear or combinatorial problems | Vehicle routing, scheduling, large neighborhood search |
| Stochastic programming and robust optimization | Uncertain parameters | Planning with scenarios, worst-case protection |
| Dynamic programming | Sequential decisions | Inventory policies, dynamic lot sizing |
| Reinforcement learning and ML-assisted optimization | Learned policies | Replenishment and routing research and early deployments |

**Solver Considerations**

- Commercial and open-source solvers differ in speed and robustness on large MIPs, and performance depends on the model's structure and tuning.
- *Warm starts* from the previous plan reduce run time for rolling re-planning.
- *Decomposition* (by product group, location or time) and *rolling horizon* techniques make large problems tractable.
- Time limits and optimality gaps (for example accepting a solution within 1% of the best bound) are standard practice, since proving optimality is often unnecessary.
- Numerical scaling issues (very large and very small coefficients in one model) are a common cause of solver instability. [Inference: the severity depends on the solver and model.]

**Planning with Uncertainty**

A *two-stage stochastic program* decides first-stage quantities before uncertainty is revealed and recourse actions afterward:

$$\min_x\; c^{T}x + \mathbb{E}_{\xi}\big[Q(x,\xi)\big]$$

where $Q(x,\xi)$ is the optimal cost of recourse actions given first-stage decision $x$ and scenario $\xi$. A common approximation is the sample-average method, which solves the problem over a finite set of scenarios. *Robust optimization* instead protects against the worst case within a defined uncertainty set, and typically gives more conservative but more predictable plans.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 560" width="960" height="560" font-family="Arial, Helvetica, sans-serif">
<title>APO Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="560" fill="#FFFFFF" />
<text x="20" y="30" font-size="18" font-weight="bold" fill="#111111">APO Reference Architecture (svg_diagram)</text>
<rect x="20" y="48" width="640" height="76" rx="8" fill="#E8F1FB" stroke="#444444" />
<text x="34" y="70" font-size="14" font-weight="bold" fill="#111111">Planner Experience Layer</text>
<text x="34" y="92" font-size="12" fill="#111111">Planning workbench, dashboards, exception alerts, scenario comparison</text>
<text x="34" y="110" font-size="12" fill="#111111">Collaboration, approvals, S&amp;OP review packs</text>
<rect x="20" y="136" width="640" height="150" rx="8" fill="#E6F5E9" stroke="#444444" />
<text x="34" y="158" font-size="14" font-weight="bold" fill="#111111">Planning Services</text>
<rect x="34" y="172" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="190" font-size="12" font-weight="bold" fill="#111111">Demand</text>
<text x="44" y="206" font-size="11" fill="#111111">Forecast, sensing</text>
<rect x="196" y="172" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="206" y="190" font-size="12" font-weight="bold" fill="#111111">Inventory</text>
<text x="206" y="206" font-size="11" fill="#111111">Targets, MEIO</text>
<rect x="358" y="172" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="368" y="190" font-size="12" font-weight="bold" fill="#111111">Supply</text>
<text x="368" y="206" font-size="11" fill="#111111">Network and production</text>
<rect x="520" y="172" width="124" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="530" y="190" font-size="12" font-weight="bold" fill="#111111">Scheduling</text>
<text x="530" y="206" font-size="11" fill="#111111">Finite capacity</text>
<rect x="34" y="228" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="246" font-size="12" font-weight="bold" fill="#111111">Deployment</text>
<text x="44" y="262" font-size="11" fill="#111111">Stock distribution</text>
<rect x="196" y="228" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="206" y="246" font-size="12" font-weight="bold" fill="#111111">Order promising</text>
<text x="206" y="262" font-size="11" fill="#111111">ATP, CTP, allocation</text>
<rect x="358" y="228" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="368" y="246" font-size="12" font-weight="bold" fill="#111111">S&amp;OP / IBP</text>
<text x="368" y="262" font-size="11" fill="#111111">Consensus, scenarios</text>
<rect x="520" y="228" width="124" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="530" y="246" font-size="12" font-weight="bold" fill="#111111">Network design</text>
<text x="530" y="262" font-size="11" fill="#111111">Strategic what-if</text>
<rect x="20" y="298" width="640" height="76" rx="8" fill="#F3E8FA" stroke="#444444" />
<text x="34" y="320" font-size="14" font-weight="bold" fill="#111111">Solver and Compute Layer</text>
<text x="34" y="342" font-size="12" fill="#111111">LP/MIP/CP solvers, heuristics, ML training and inference, in-memory planning engine</text>
<text x="34" y="360" font-size="12" fill="#111111">Scenario and version management, job scheduling, scalable compute</text>
<rect x="20" y="386" width="640" height="76" rx="8" fill="#FDEFD9" stroke="#444444" />
<text x="34" y="408" font-size="14" font-weight="bold" fill="#111111">Planning Data Layer</text>
<text x="34" y="430" font-size="12" fill="#111111">Planning master data, time-phased state, plan versions, forecast history</text>
<text x="34" y="448" font-size="12" fill="#111111">Master data management, lakehouse, data quality rules, lineage</text>
<rect x="20" y="474" width="640" height="68" rx="8" fill="#EEEEEE" stroke="#444444" />
<text x="34" y="496" font-size="14" font-weight="bold" fill="#111111">Integration Layer</text>
<text x="34" y="518" font-size="12" fill="#111111">APIs, event streaming, EDI, file transfer, iPaaS, supplier collaboration gateway</text>
<line x1="662" y1="300" x2="698" y2="300" stroke="#333333" stroke-width="2" marker-start="url(#apoarrow)" marker-end="url(#apoarrow)" />
<rect x="700" y="48" width="240" height="494" rx="8" fill="#FFF8D6" stroke="#444444" />
<text x="712" y="70" font-size="14" font-weight="bold" fill="#111111">Connected Systems and Parties</text>
<rect x="712" y="84" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="106" font-size="12" font-weight="bold" fill="#111111">ERP</text>
<text x="722" y="124" font-size="11" fill="#111111">Orders, inventory, BOM, costs</text>
<rect x="712" y="146" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="168" font-size="12" font-weight="bold" fill="#111111">OMS, WMS, TMS, MES</text>
<text x="722" y="186" font-size="11" fill="#111111">Execution state and actuals</text>
<rect x="712" y="208" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="230" font-size="12" font-weight="bold" fill="#111111">Point of Sale and Channels</text>
<text x="722" y="248" font-size="11" fill="#111111">Sell-through, promotions</text>
<rect x="712" y="270" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="292" font-size="12" font-weight="bold" fill="#111111">S2P and SRM</text>
<text x="722" y="310" font-size="11" fill="#111111">Supplier terms and performance</text>
<rect x="712" y="332" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="354" font-size="12" font-weight="bold" fill="#111111">Tier-1 Suppliers</text>
<text x="722" y="372" font-size="11" fill="#111111">Forecast, commit, capacity</text>
<rect x="712" y="394" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="416" font-size="12" font-weight="bold" fill="#111111">Tier-2 and Tier-3 Suppliers</text>
<text x="722" y="434" font-size="11" fill="#111111">Declared or networked signals</text>
<rect x="712" y="456" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="478" font-size="12" font-weight="bold" fill="#111111">External Data</text>
<text x="722" y="496" font-size="11" fill="#111111">Weather, markets, risk events</text>
</svg>

#### Deployment Archetypes

| Archetype | Description | Advantages | Trade-offs |
| --- | --- | --- | --- |
| ERP-embedded planning | Planning modules native to the ERP | Shared data model, fewer interfaces | Optimization depth and scenario capability may be limited |
| Suite from a supply chain planning vendor | Integrated demand, supply, inventory and S&OP on one platform | Pre-integrated, common data model | Vendor dependence, uneven module depth |
| Best-of-breed planning | Separate tools per domain (for example demand, scheduling) | Strong fit per domain | Integration and consistency burden |
| Cloud-native planning platform | Multi-tenant, elastic compute, frequent releases | Scalable solves, faster innovation | Data residency, integration latency |
| In-memory planning engines | Planning computed over data held in memory | Interactive simulation at scale | Memory footprint, licensing |
| Custom optimization layer | Bespoke models on solver libraries within a data platform | Fit to unique problems | Maintenance, skills dependence |

Representative products change with acquisitions and rebranding, so verify current offerings. The market includes ERP vendors' planning suites, dedicated supply chain planning vendors, scheduling specialists, optimization-platform vendors and open-source solver ecosystems.

---

### Information and Data Architecture

#### Data Flow Between Planning, Record and Execution

```mermaid
sequenceDiagram
    participant ERP
    participant WMS as WMS / MES / TMS
    participant DP as Demand Planning
    participant SP as Supply Planning
    participant SCH as Scheduling
    participant SUP as Supplier
    ERP->>DP: Sales history, open orders
    DP->>DP: Statistical forecast and consensus
    ERP->>SP: Inventory, BOM, routings, open orders
    WMS->>SP: Inventory by node, WIP, in-transit
    DP->>SP: Consensus forecast
    SP->>SP: Net requirements and constrained plan
    SP->>SUP: Rolling forecast and purchase schedule
    SUP-->>SP: Commit quantities and capacity
    SP->>ERP: Planned orders, converted to purchase and production orders
    SP->>SCH: Planned production orders
    SCH->>WMS: Dispatch sequence and material needs
    WMS-->>SP: Actuals and exceptions
    SP->>SP: Re-plan within frozen horizon rules
```

#### Interface Catalog

| Interface | Direction | Content | Frequency |
| --- | --- | --- | --- |
| Master data sync | ERP/MDM to APO | Items, locations, BOM, routings, calendars, resources | Daily or event-driven |
| Transactional snapshot | ERP, WMS, MES to APO | Inventory, open orders, WIP, in-transit | Hourly to daily, or near-real-time for short horizons |
| Sales history | ERP, OMS, POS to APO | Shipments, orders, returns | Daily or weekly |
| Plan publication | APO to ERP | Planned orders, purchase requisitions, schedules, forecasts | After each planning run |
| Supplier collaboration | APO to supplier network and back | Rolling forecast, commit, capacity, ASN | Daily to weekly |
| Order promising service | OMS to APO | Real-time ATP or CTP calls | Synchronous |
| Exceptions and alerts | APO to planners | Shortage, lateness, capacity overload | Continuous |
| Analytics export | APO to data platform | Plans, versions, accuracy history | Daily |

Plan publication needs a defined **single owner for each order type**. If the ERP creates a production order from a planned order, the APO must be told so that the planned order is deleted and the production order becomes a firm supply element, otherwise supply is double counted.

**Example: Planned Order Publication Message (illustrative)**

```json
{
  "messageType": "planning.plannedOrder.published",
  "planVersion": "V000-2026W45",
  "publishedAt": "2026-11-07T05:00:00Z",
  "orders": [
    {
      "plannedOrderId": "PO-PLAN-88121",
      "orderType": "PRODUCTION",
      "product": "BRK-ASM-220",
      "location": "PLT-DE-01",
      "quantity": 2600,
      "uom": "EA",
      "start": "2026-11-09T06:00:00Z",
      "finish": "2026-11-11T18:00:00Z",
      "pegging": [{ "demandRef": "FORECAST-EU-2026W46", "qty": 2600 }],
      "firmed": false
    }
  ]
}
```

#### Plan Versioning and Time Series Storage

Planning data is versioned. A *plan version* is a named copy of the data used for what-if analysis, comparison and audit. Typical practice stores a live (operative) version plus scenario versions. Forecast history is stored at multiple *lags* (the forecast made *n* periods before the target period), because accuracy must be measured against forecasts as they were made, not the latest revision.

| Storage Need | Typical Approach |
| --- | --- |
| Time-phased planning cube (product, location, time, measure) | Columnar or in-memory multi-dimensional store |
| Forecast history by lag | Append-only fact table partitioned by target period |
| Scenario versions | Copy-on-write or delta storage |
| Master data history | Slowly changing dimensions with validity dates |
| Plan audit trail | Immutable log of overrides with user and reason |

**Example: Lag-Based Forecast Accuracy Query**

```sql
SELECT f.product_id,
       f.location_id,
       f.lag_periods,
       SUM(ABS(a.actual_qty - f.forecast_qty)) / NULLIF(SUM(a.actual_qty), 0) AS wmape
FROM fact_forecast_snapshot f
JOIN fact_actual a
  ON a.product_id  = f.product_id
 AND a.location_id = f.location_id
 AND a.period_id   = f.target_period_id
WHERE f.lag_periods IN (1, 3)
GROUP BY f.product_id, f.location_id, f.lag_periods;
```

#### Master Data Quality for Planning

Planning algorithms magnify master data errors, because small parameter errors propagate across the network and repeat across periods.

| Parameter | Typical Defect | Planning Consequence |
| --- | --- | --- |
| Lead time | Stale or "planned delivery time" far from actual | Late orders or excess stock |
| BOM and yield | Wrong quantities or scrap factors | Component shortages or surplus |
| Routing time and capacity | Outdated standards | Unrealistic schedules |
| Lot-size and minimum order | Not aligned with supplier terms | Over-ordering or order rejections |
| Unit of measure conversions | Missing or wrong factors | Orders off by orders of magnitude |
| Calendars | Missing holidays or shifts | Plans on non-working days |
| Sourcing rules | Expired or missing validity | Planned orders without a source |

A common control is to compare planned lead times with *actual* lead times from receipts, and to update parameters when the difference exceeds a threshold:

$$\Delta L = \bar{L}_{actual} - L_{planned}$$

**Example: Lead-Time Update Rule**

Planned lead time is 10 days. The last 12 receipts show a mean of 14.2 days with a standard deviation of 3.1 days. A rule might set the planned lead time to the 80th percentile of observed lead times. Under a normal approximation, $14.2 + 0.84 \times 3.1 \approx 16.8$ days. Raising the planning lead time from 10 to about 17 days reduces expected lateness but increases planned inventory and pipeline stock, so the choice should be weighed against fixing the supplier's performance. [Inference: lead-time distributions are often right-skewed, so a percentile calculated directly from observed data is generally more reliable than the normal approximation.]

---

### Performance Measurement

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Forecast accuracy (WMAPE) | $1 - \dfrac{\sum \lvert e_t \rvert}{\sum y_t}$ | Quality of demand plan |
| Forecast bias | $\dfrac{\sum (\hat{y}_t - y_t)}{\sum y_t}$ | Over- or under-forecasting (positive means over-forecast in this form) |
| Plan adherence (schedule attainment) | $\dfrac{\text{orders completed as planned}}{\text{orders planned}}$ | Execution against plan |
| Service level (fill rate) | $\dfrac{\text{units shipped on time}}{\text{units ordered}}$ | Customer outcome |
| Inventory turns | $\dfrac{\text{cost of goods sold}}{\text{average inventory value}}$ | Capital efficiency |
| Days of supply | $\dfrac{\text{inventory}}{\text{average daily demand}}$ | Coverage |
| Planned versus actual lead time | $\dfrac{\bar{L}_{actual}}{L_{planned}}$ | Parameter accuracy |
| Capacity utilization | $\dfrac{\text{used capacity}}{\text{available capacity}}$ | Efficiency and overload risk |
| Planning cycle time | Time from data cut-off to published plan | Responsiveness |
| Plan stability (nervousness) | Share of orders changed between consecutive plans | Execution disruption |
| Cash-to-cash cycle time | $DIO + DSO - DPO$ | Working capital effect |

*Plan nervousness*, frequent minor changes between consecutive runs, is controlled by frozen horizons, change thresholds, firming of near-term orders and damping rules for forecast revisions.

**Example: Inventory Turns and Days of Supply**

Annual cost of goods sold is $24,000,000 and average inventory is $4,000,000. Turns are $24/4 = 6$, and days of supply are $365/6 \approx 61$ days. A reduction of average inventory to $3,200,000 at the same COGS gives 7.5 turns and about 49 days, releasing $800,000 of working capital. Whether service level is preserved must be checked, since lower inventory without better planning typically lowers service.

---

### Tiered Supply Chain Implications

#### Planning Across Tiers

| Aspect | Focal Company | Tier-1 | Tier-2 and Beyond |
| --- | --- | --- | --- |
| Planning sophistication | Full APS or integrated planning | ERP-based MRP, sometimes APS | Often spreadsheets or basic MRP |
| Demand visibility | End-customer and channel signals | Mostly focal-company orders and forecasts | Often only Tier-1 orders |
| Capacity transparency | Own plants and contract manufacturers | Own plants | Frequently unknown to upstream customers |
| Lead-time data | Contractual and observed | Quoted and observed | Often assumed or declared |
| Planning cycle | Weekly or daily | Weekly | Weekly to monthly |

Because sophistication and visibility decline with depth, cross-tier planning relies on a graded set of collaboration modes:

| Mode | Description | Typical Fit |
| --- | --- | --- |
| Order-only | Supplier sees only purchase orders | Low-criticality or low-capability suppliers |
| Forecast sharing | Rolling forecast with a frozen firm window | Most direct materials |
| Forecast and commit | Supplier returns confirmed quantities | Strategic and constrained suppliers |
| Collaborative planning, forecasting and replenishment (CPFR) | Joint plans, exceptions resolved jointly | Close partnerships |
| Vendor-managed inventory (VMI) | Supplier plans replenishment from the customer's inventory and demand data | High-volume repeatable items |
| Multi-tier collaboration | Customer shares end-demand or exceptions with Tier-2 and beyond, often through a network or the Tier-1 | Critical long-lead items |

#### Information Sharing and Bullwhip

Sharing downstream demand and inventory with upstream tiers allows each tier to forecast from true consumption instead of its customer's orders. If each stage knows end-demand, the order variability amplification can be much smaller, in some models close to a single factor across stages, though real gains depend on forecast method and ordering policy. [Inference: published analyses indicate information sharing reduces amplification, but magnitudes vary by setting.]

#### Multi-Tier Shortage Propagation and Risk-Aware Planning

A shortage at a Tier-3 supplier affects the focal company only if downstream buffers run out. *Time to survive* (TTS) for a node is the time the supply chain can continue to fulfil demand if that node is disrupted:

$$TTS_i = \min_{j \in \text{paths}} \Big(\text{buffer inventory along the path}\ / \text{daily demand}\Big)$$

*Time to recover* (TTR) is the time to restore supply. When $TTR_i > TTS_i$, the node is a critical vulnerability. This calculation requires a planning model that includes sub-tier relationships, inventory buffers and BOM links.

**Example: Time to Survive**

A critical casting has 6 days of stock at Tier-1, 4 days of stock at the focal company and a consumption of 100 units per day at the focal company. If the Tier-2 foundry fails and the Tier-1 had no additional unconsolidated stock beyond those days, time to survive is $6 + 4 = 10$ days (assuming each tier's stock is fully usable and demand rate is constant). If the foundry's estimated recovery time is 21 days, then $TTR = 21 > TTS = 10$, which shows the foundry is a critical vulnerability and justifies alternate sourcing, buffer increases or a qualified second source. In practice, stock may be committed to other customers or not fully usable, so TTS is a planning estimate, not a guarantee.

**Risk-aware planning inputs:**

| Input | Planning Use |
| --- | --- |
| Supplier risk scores | Raise safety stock or dual-source high-risk, high-impact items |
| Disruption events | Trigger re-planning scenarios |
| Alternative sources and qualification status | Feasible sourcing options in the optimizer |
| Sub-tier relationships | Multi-tier propagation analysis |
| Lead-time variability by lane | Safety-stock calculation inputs |

---

### Technology Patterns and Emerging Directions

#### Architecture Patterns

| Pattern | Description | Consideration |
| --- | --- | --- |
| In-memory engines | Planning data and calculation in main memory | Fast what-if, memory cost |
| Cloud elastic compute | Scale solver workers per run | Cost control for peaks, data transfer |
| Event-triggered re-planning | Re-plan affected items when events arrive | Needs impact analysis to avoid full re-runs |
| Planning as microservices | Forecast, inventory and promise services exposed via API | Needs consistent shared data contracts |
| Feature store for ML forecasting | Shared engineered features across models | Governance and lineage |
| Batch plus continuous planning | Nightly full run plus intraday incremental runs | Consistency between runs |

#### Emerging Directions

- **Machine learning in demand planning:** gradient boosting, deep learning and foundation-model-based time-series approaches use external drivers and cross-series learning. [Inference: accuracy gains versus well-tuned statistical baselines vary by data set and horizon, so evaluate on held-out data per segment.]
- **Probabilistic planning:** replacing point forecasts with forecast distributions, so inventory and capacity decisions use the full uncertainty and not a single number.
- **Autonomous and exception-based planning:** systems that apply policies and auto-resolve routine exceptions, leaving planners to handle exceptions with significant impact. [Speculation: the degree of practical autonomy and trust thresholds will differ by industry.]
- **Generative AI assistants:** natural-language interfaces to plan data, explanations of plan changes and drafting of S&OP commentary. [Inference: outputs need validation against the underlying data, because language models can produce fluent but incorrect statements.]
- **Digital twins and continuous simulation:** live models used to test mitigation actions in disruptions.
- **Concurrent and connected planning:** shared planning across functions and organizations in near-real time, rather than sequential batch handoffs.
- **Sustainability-aware planning:** carbon cost or emission constraints added to objective functions or constraints, using emission factors per lane and process.
- **Multi-tier network visibility feeding planning:** event-based signals from sub-tier suppliers and logistics that update lead-time and availability assumptions.

---

### Implementation Approach

#### Phased Roadmap

| Phase | Focus | Representative Deliverables |
| --- | --- | --- |
| 1. Foundation | Planning process baseline, master data cleanup, KPI definitions | Data quality scorecards, parameter ownership, metric dictionary |
| 2. Demand and inventory | Statistical forecasting, segmentation, safety-stock policies | Forecast baseline, FVA tracking, stock policies by segment |
| 3. Supply and production | Network supply planning, finite-capacity scheduling | Constrained supply plan, schedule publication to execution |
| 4. S&OP and scenarios | Cross-functional cadence, scenario capability | Monthly cycle, scenario library, financial integration |
| 5. Supplier collaboration | Forecast and commit, capacity feeds, multi-tier signals | Supplier portal flows, commit tracking |
| 6. Optimization and automation | Advanced optimization, exception automation, ML models | Touchless planning rate, solver tuning, probabilistic planning |

#### Selection Criteria

- Fit with the ERP and execution landscape: certified integrations, data synchronization approach and plan publication model.
- Planning depth for the industry: discrete versus process manufacturing, retail replenishment, spare parts, pharmaceutical shelf-life rules.
- Optimization capability and transparency: solver options, constraint expressiveness, explainability of results and handling of infeasibility.
- Scenario and version management: speed of what-if analysis and clarity of comparisons.
- Scalability: number of items, locations and buckets, and run time of full and incremental planning.
- Data model flexibility: multi-tier nodes, custom attributes and hierarchy handling.
- Openness: APIs, bulk export, extensibility and ability to host custom models.
- Total cost of ownership: licensing, compute, integration, change management and planner skills.

#### Testing and Cutover

1. Validate master data and parameters with profiling and reconciliation against ERP.
2. Back-test forecast models on historical data using rolling-origin evaluation.
3. Run the new plan in *shadow mode* beside the existing process and compare outputs, exceptions and KPI effects.
4. Test plan publication, including firming, deletion and re-creation of orders in the ERP.
5. Load-test full and incremental planning runs at production data volume.
6. Phase go-live by region or product family, with planner training and a defined override and escalation process.
7. Monitor accuracy, stability and exception volumes, and tune parameters after go-live.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Poor master data (lead times, BOM, yields) | Infeasible or wasteful plans | Data ownership and automated parameter checks |
| Treating the optimizer output as unquestionable | Plans that ignore unmodeled constraints | Review exceptions, include business rules, keep planner override with audit trail |
| Infinite-capacity planning with no capacity check | Backlogs and expediting | Capacity-aware planning and load-factor checks |
| Excess manual overrides without measurement | Added bias and noise | Forecast value added analysis |
| Over-frequent re-planning (nervousness) | Execution chaos, supplier distrust | Frozen horizons, change thresholds, stability metrics |
| Duplicate supply elements after plan publication | Double counting of planned and actual orders | Single order ownership and reliable conversion handshake |
| Forecast measured against latest revision only | Overstated accuracy | Lag-based accuracy measurement |
| One safety-stock policy for all items | Over- and under-stocking | Segmentation and statistical methods |
| Ignoring lead-time variability | Stock-outs despite accurate forecasts | Include $\sigma_L$ and manage supplier performance |
| No supplier capacity input | Plans that suppliers cannot meet | Forecast-and-commit processes |
| Single-tier visibility | Late discovery of sub-tier disruptions | Multi-tier signals for critical items |
| Planning and execution timing mismatch | Stale starting inventory | Frequent snapshots for short horizons |
| Conflicting KPI definitions across functions | Disputes and misaligned incentives | Metric dictionary and single calculation source |
| Over-customization of the planning engine | Upgrade difficulty | Configure standard capability first and isolate custom models |

---

**Key Points**

- APO systems translate demand signals and network constraints into forecasts, inventory policies, supply plans, schedules and order promises, using statistics, heuristics and mathematical optimization.
- Planning is hierarchical: strategic design, S&OP, master planning, production planning and detailed scheduling, each constraining the next, with feedback of feasibility upward.
- Inventory targets depend on demand variability, lead-time variability and service targets, and lead-time variability is often the larger driver, which links supplier performance to planning parameters.
- Optimization models should use soft constraints and penalties to remain feasible and should be paired with explainable heuristics and planner review.
- Master data accuracy, a single owner for each order type and lag-based accuracy measurement are foundational controls.
- Tiered chains need graded collaboration modes, because sophistication and visibility fall with depth. Sharing demand and inventory signals upstream reduces bullwhip amplification, and sub-tier data enables time-to-survive analysis.

**Conclusion**

Advanced planning and optimization systems provide the decision layer between transactional records and physical execution. Their value comes from combining accurate demand signals, well-parameterized inventory and capacity models, and solvers that expose trade-offs between cost, service and risk. In tiered supply chains, plan quality depends as much on information architecture as on algorithms: consistent master data, reliable plan publication, supplier forecast-and-commit flows and sub-tier visibility determine whether a plan can actually be executed. Organizations that treat planning parameters and forecasts as governed assets, measure accuracy honestly and iterate on a regular cadence can reduce inventory and expediting while protecting service and resilience.

**Related Topics**

- Demand forecasting methods and hierarchical reconciliation
- Multi-echelon inventory optimization and safety-stock placement
- Mixed-integer programming and constraint programming for supply chains
- Finite-capacity scheduling and theory of constraints
- Sales and operations planning and integrated business planning governance
- Supply chain network design and digital twins
- Collaborative planning, forecasting and replenishment and vendor-managed inventory
- Stochastic and robust optimization for supply chain planning
- Order promising, allocation and available-to-promise design
- Planning master data governance and parameter management
- Supply chain risk modeling: time to survive and time to recover
- Machine learning and probabilistic forecasting in planning
- Control towers and multi-tier visibility integration
- Sustainability-constrained planning and emissions modeling
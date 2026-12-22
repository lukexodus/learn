## Descriptive, Predictive and Prescriptive Analytics


### Overview and Scope

**Analytics maturity** is commonly described as a progression through three complementary layers, each answering a different question about the supply chain:

| Layer | Core question | Orientation | Typical output |
| --- | --- | --- | --- |
| **Descriptive** | What happened, and what is happening now? | Hindsight and current state | KPIs, dashboards, reports, control charts |
| **Predictive** | What is likely to happen? | Foresight | Forecasts, probabilities, risk scores |
| **Prescriptive** | What should we do about it? | Action | Optimal plans, policies, recommended decisions |

Some frameworks add a **diagnostic** layer (why did it happen?) between descriptive and predictive, and a **cognitive or autonomous** layer after prescriptive (decisions executed automatically with learning feedback). This reference treats diagnostic analysis as the bridge from descriptive to predictive.

In a **tiered supply chain**, where Tier-3 raw material suppliers feed Tier-2 component makers, who feed Tier-1 module suppliers, who feed OEMs, distribution networks, and customers, each layer plays a distinct role:

- **Descriptive** analytics builds a shared, multi-tier view of orders, inventory, lead times, and quality.
- **Predictive** analytics anticipates demand, supplier delays, and disruptions at and across tiers.
- **Prescriptive** analytics converts those forecasts into decisions on sourcing, inventory, capacity, routing, and mitigation.

```mermaid
flowchart LR
    D[Data sources<br/>ERP, WMS, TMS, IoT, supplier portals, external feeds] --> E[Integration and cleansing<br/>data model, master data, tier mapping]
    E --> DESC[Descriptive<br/>KPIs, dashboards, root-cause views]
    DESC --> PRED[Predictive<br/>forecasts, risk scores, ETAs]
    PRED --> PRES[Prescriptive<br/>optimization, simulation, policies]
    PRES --> ACT[Decisions and execution<br/>orders, allocations, routes, buffers]
    ACT --> FB[Outcomes and feedback]
    FB --> D
```

### Data Foundation for Multi-Tier Analytics

All three layers depend on data quality. Typical sources and tier-specific challenges:

| Source | Content | Typical tier-related challenge |
| --- | --- | --- |
| ERP / MRP | Orders, BOMs, inventory, costs | Different systems and part numbering per supplier |
| WMS / TMS | Warehouse and transport events | Inconsistent event timestamps and status codes |
| Supplier portals, EDI, ASN | Shipments, confirmations, capacity | Coverage mostly limited to Tier-1 |
| IoT / telematics / RFID | Location, condition, utilization | Sensor gaps, integration cost |
| External data | Weather, port congestion, news, commodity prices, macro indicators | Matching external events to specific facilities |
| Quality and compliance systems | Defects, audits, certifications | Sparse at deeper tiers |

Foundational practices:

1. **Master data harmonization:** unify supplier IDs, part numbers, units of measure, and location codes.
2. **Tier mapping:** record the supplier-of-supplier relationship so the BOM and the network graph can be traversed across tiers.
3. **Data quality metrics:** completeness, timeliness, accuracy, and consistency, tracked as first-class KPIs.
4. **Granularity alignment:** reconcile SKU/day, part/week, and facility/month data into a common time and product hierarchy.
5. **Event versus snapshot modeling:** keep immutable event logs (receipt, shipment, status change) alongside periodic snapshots (inventory positions).

### Descriptive Analytics

#### Purpose and Techniques

Descriptive analytics summarizes historical and current data. It does not by itself explain causes or recommend action, but it defines the baseline against which predictive and prescriptive work is evaluated.

Common techniques:

- Aggregation and slicing (by tier, supplier, lane, SKU, region, period)
- Summary statistics (mean, median, percentiles, variance)
- Distribution analysis and outlier detection
- Time series decomposition (trend, seasonality, residual)
- Statistical process control charts
- Pareto (ABC / 80-20) analysis
- Dashboards and drill-down reporting

#### Core Supply Chain KPIs

| KPI | Definition | Formula |
| --- | --- | --- |
| Fill rate | Share of demand served from stock | $\dfrac{\text{units shipped from stock}}{\text{units demanded}}$ |
| Perfect order rate | Orders on time, in full, undamaged, with correct documents | product of component rates |
| On-time in-full (OTIF) | Share of orders delivered on time and complete | $\dfrac{\text{OTIF orders}}{\text{total orders}}$ |
| Inventory turns | How often inventory is sold and replaced | $\dfrac{\text{COGS}}{\text{average inventory}}$ |
| Days of supply (DOS) | Time inventory covers demand | $\dfrac{\text{inventory on hand}}{\text{average daily demand}}$ |
| Cash-to-cash cycle | Cash tied up in operations | $\text{DIO}+\text{DSO}-\text{DPO}$ |
| Supplier lead time | Mean and variability of order-to-receipt time | $\bar{L},\ \sigma_L$ |
| Forecast error | Deviation of forecast from actual | see Predictive section |
| Capacity utilization | Output over available capacity | $\dfrac{\text{actual output}}{\text{capacity}}$ |

**Example: Computing multi-tier KPIs**

A Tier-1 supplier receives 1,000 orders in a month. Of these, 910 are on time, 940 are complete, and 880 are both on time and complete.

- On-time rate $=910/1000=0.91$
- In-full rate $=940/1000=0.94$
- OTIF $=880/1000=0.88$

Note that OTIF (0.88) is not the product of the two rates ($0.91\times0.94=0.855$), because the on-time and in-full events are not independent. The product formula applies only under independence, so OTIF should be computed directly from order-level records.

#### Statistical Process Control

For a stable process, an individuals control chart sets limits around the mean:

$$\text{UCL}=\bar{x}+3\sigma,\qquad \text{LCL}=\bar{x}-3\sigma$$

Points outside the limits, or non-random runs, signal special-cause variation. Applied to supplier lead time or defect rate, SPC separates normal variability from a real process shift, which prevents overreaction to noise.

#### Pareto and Segmentation

ABC analysis ranks items by annual value: A items (a small share of SKUs, a large share of value), B items (middle), C items (many SKUs, small value). Cross-classifying with demand variability (XYZ) yields a segmentation matrix that guides forecasting method and inventory policy.

|  | X (stable demand) | Y (moderate variability) | Z (erratic demand) |
| --- | --- | --- | --- |
| **A (high value)** | Automated replenishment, tight control | Statistical forecast plus review | Collaborative planning, safety stock |
| **B** | Automated | Statistical | Make-to-order candidates |
| **C** | Periodic review, simple rules | Min/max | Stock-out tolerance or MTO |

#### Python Example: Descriptive Summary

```python
import pandas as pd

orders = pd.DataFrame({
    "supplier": ["S1", "S1", "S2", "S2", "S3", "S3", "S3"],
    "tier":     [1, 1, 2, 2, 3, 3, 3],
    "promised": pd.to_datetime(["2026-01-05"] * 7),
    "received": pd.to_datetime(["2026-01-05", "2026-01-07", "2026-01-05",
                                "2026-01-09", "2026-01-12", "2026-01-06", "2026-01-05"]),
    "qty_ordered":  [100, 100, 200, 200, 300, 300, 300],
    "qty_received": [100, 90, 200, 200, 250, 300, 300],
})
orders["late_days"] = (orders["received"] - orders["promised"]).dt.days.clip(lower=0)
orders["on_time"] = orders["late_days"] == 0
orders["in_full"] = orders["qty_received"] >= orders["qty_ordered"]
orders["otif"] = orders["on_time"] & orders["in_full"]

summary = orders.groupby("tier").agg(
    orders=("otif", "size"),
    otif_rate=("otif", "mean"),
    mean_late_days=("late_days", "mean"),
    p90_late_days=("late_days", lambda s: s.quantile(0.9)),
)
print(summary.round(3))
```

**Output**

The script prints, per tier, the order count, OTIF rate, mean lateness, and 90th-percentile lateness. Exact figures depend on the input data, and the sample above is illustrative only.

### Diagnostic Analytics (Bridge Layer)

Diagnostic analytics explains *why* a result occurred. Typical methods:

- **Drill-down and root-cause analysis:** Ishikawa (fishbone) diagrams, 5-Whys, fault trees
- **Correlation and regression analysis:** association between lead time and, for example, distance, carrier, or season
- **Variance decomposition:** splitting total lateness into supplier, transport, and customs components
- **Process mining:** reconstructing actual process flows from event logs and finding bottlenecks and rework loops
- **Bullwhip diagnosis:** comparing the variance of orders to the variance of demand at each tier

The bullwhip ratio at a tier is a standard diagnostic:

$$\text{BWR}=\frac{\operatorname{Var}(\text{orders placed})}{\operatorname{Var}(\text{demand received})}$$

A ratio above 1 indicates variability amplification. Correlation does not establish causation, so diagnostic findings are hypotheses to be tested by experiment or domain review [Inference: where no controlled test is possible].

### Predictive Analytics

#### Purpose and Problem Types

Predictive analytics estimates unknown or future quantities from historical patterns.

| Problem type | Target | Supply chain examples |
| --- | --- | --- |
| Time-series forecasting | Future numeric value over time | Demand, price, freight rates |
| Regression | Continuous value | Supplier lead time, ETA, cost |
| Classification | Category or probability | Late-delivery risk, supplier default, quality failure |
| Survival or time-to-event | Time until event | Equipment failure, time to recover |
| Anomaly detection | Unusual behavior | Fraud, sensor faults, abnormal demand |
| Clustering / segmentation | Group structure | Supplier or SKU segments |
| Probabilistic forecasting | Full predictive distribution | Safety stock, service-level planning |

#### Forecasting Methods

**Naive and moving-average baselines**

- Naive: $\hat{y}_{t+1}=y_t$; seasonal naive: $\hat{y}_{t+1}=y_{t+1-m}$ for season length $m$.
- Moving average of window $w$: $\hat{y}_{t+1}=\frac{1}{w}\sum_{i=0}^{w-1}y_{t-i}$.

Any complex model should be benchmarked against these baselines.

**Simple exponential smoothing (SES)**

$$\ell_t=\alpha y_t+(1-\alpha)\ell_{t-1},\qquad \hat{y}_{t+1}=\ell_t,\quad 0<\alpha\le1$$

**Holt–Winters (additive trend, additive seasonality)**

$$\ell_t=\alpha(y_t-s_{t-m})+(1-\alpha)(\ell_{t-1}+b_{t-1})$$



$$b_t=\beta(\ell_t-\ell_{t-1})+(1-\beta)b_{t-1}$$



$$s_t=\gamma(y_t-\ell_{t-1}-b_{t-1})+(1-\gamma)s_{t-m}$$



$$\hat{y}_{t+h}=\ell_t+hb_t+s_{t+h-m(k+1)}$$

**ARIMA(p,d,q)**

$$\phi(B)(1-B)^d y_t=c+\theta(B)\varepsilon_t$$

where $B$ is the backshift operator, $\phi$ the autoregressive polynomial, and $\theta$ the moving-average polynomial.

**Intermittent demand (Croston's method)**

For slow-moving spare parts with many zero-demand periods, forecast the demand size $z$ and the inter-demand interval $p$ separately using smoothing:

$$\hat{z}_t=\alpha z_t+(1-\alpha)\hat{z}_{t-1},\qquad \hat{p}_t=\alpha p_t+(1-\alpha)\hat{p}_{t-1},\qquad \hat{y}=\frac{\hat{z}}{\hat{p}}$$

Updates occur only in periods with nonzero demand. Variants (such as the Syntetos–Boylan approximation) correct a known bias in the original method.

**Machine learning and hierarchical methods**

- Gradient-boosted trees and random forests using lagged demand, calendar, price, promotion, and weather features.
- Neural sequence models (recurrent, temporal convolutional, transformer-based) for large panels of related series; these often need substantial data and tuning [Inference: relative benefit over statistical baselines varies by dataset].
- **Hierarchical forecasting:** forecasts across product, location, and tier hierarchies must be coherent (lower-level forecasts sum to upper-level forecasts). Reconciliation methods include bottom-up, top-down, and optimal (MinT) reconciliation.
- **Demand sensing:** short-horizon models that update with the latest orders, point-of-sale, or shipment signals.

#### Accuracy Metrics

With actuals $y_t$, forecasts $\hat{y}_t$, errors $e_t=y_t-\hat{y}_t$, and $n$ observations:

$$\text{MAE}=\frac{1}{n}\sum|e_t|,\qquad \text{RMSE}=\sqrt{\frac{1}{n}\sum e_t^2}$$



$$\text{MAPE}=\frac{100}{n}\sum\left|\frac{e_t}{y_t}\right|,\qquad \text{WAPE}=\frac{\sum|e_t|}{\sum|y_t|}$$



$$\text{Bias}=\frac{1}{n}\sum e_t,\qquad \text{MASE}=\frac{\text{MAE}}{\text{MAE of naive in-sample forecast}}$$

Guidance on metric choice:

- MAPE is undefined or unstable when actuals are zero or near zero, so WAPE or MASE is preferred for intermittent or low-volume series.
- RMSE penalizes large errors and aligns with safety stock calculations that depend on the error standard deviation.
- Track **bias** separately from accuracy; a persistent bias drives systematic over- or under-stocking.
- For probabilistic forecasts, evaluate quantile (pinball) loss and calibration (the share of actuals falling below the predicted $q$-quantile should be near $q$).

**Example: Forecast evaluation**

| Period | Actual | Forecast | Error | Abs. error |
| --- | --- | --- | --- | --- |
| 1 | 100 | 90 | 10 | 10 |
| 2 | 120 | 130 | -10 | 10 |
| 3 | 80 | 100 | -20 | 20 |
| 4 | 110 | 105 | 5 | 5 |

- MAE $=45/4=11.25$
- RMSE $=\sqrt{(100+100+400+25)/4}=\sqrt{156.25}=12.5$
- WAPE $=45/410\approx0.1098$ (10.98%)
- Bias $=(10-10-20+5)/4=-3.75$ (the forecast is slightly high on average)

#### Validation Practice for Time Series

Random shuffling of observations leaks future information, so use **rolling-origin (walk-forward) cross-validation**:

1. Train on data up to time $T$; forecast $T+1,\dots,T+h$.
2. Advance the origin and repeat.
3. Aggregate the error across origins and forecast horizons.

Also guard against **target leakage** (features not available at prediction time) and **concept drift** (changing demand patterns), which requires periodic retraining and monitoring.

#### Risk and Lead-Time Prediction

A supplier late-delivery classifier outputs $P(\text{late}\mid x)$, where features $x$ may include historical on-time rate, order size, distance, season, carrier, and port congestion indicators. Evaluation uses:

- **ROC-AUC** and **precision-recall** curves (the latter is preferred when late events are rare)
- **Calibration** (predicted 0.3 should mean about 30% observed)
- **Cost-weighted thresholds** chosen from the cost of a missed alert versus a false alarm

Because multi-tier events are sparse, models are often supplemented with network features, such as a supplier's exposure to a disrupted region, built from the tier-mapped graph.

#### Python Example: Forecast with Holt-Winters and Error Metrics

```python
import numpy as np
from statsmodels.tsa.holtwinters import ExponentialSmoothing

rng = np.random.default_rng(7)
t = np.arange(72)
y = 200 + 1.5 * t + 30 * np.sin(2 * np.pi * t / 12) + rng.normal(0, 8, size=72)

train, test = y[:60], y[60:]
model = ExponentialSmoothing(
    train, trend="add", seasonal="add", seasonal_periods=12
).fit()
fc = model.forecast(12)

err = test - fc
mae = np.mean(np.abs(err))
rmse = np.sqrt(np.mean(err ** 2))
wape = np.sum(np.abs(err)) / np.sum(np.abs(test))
bias = np.mean(err)
print(f"MAE={mae:.2f} RMSE={rmse:.2f} WAPE={wape:.3%} Bias={bias:.2f}")
```

**Output**

The script prints MAE, RMSE, WAPE, and bias for the 12-period holdout. Values depend on the random seed and library version. For this synthetic series, WAPE should be low because the signal follows a clean trend plus seasonality.

#### From Forecast to Safety Stock (Bridge to Prescriptive)

Under a normal approximation, with lead time $L$ (periods), per-period forecast error standard deviation $\sigma_e$, and service factor $z$:

$$SS=z\sqrt{L\,\sigma_e^2+\bar{d}^{\,2}\sigma_L^2}$$

where $\bar{d}$ is mean demand per period and $\sigma_L$ is the lead-time standard deviation. The first term is demand-forecast uncertainty and the second is lead-time uncertainty. The normal assumption can be poor for intermittent or skewed demand, where empirical or distribution-specific quantiles are preferable.

**Example:** $\bar{d}=50$ units/day, $\sigma_e=12$, $L=9$ days, $\sigma_L=2$ days, and $z=1.65$ (about 95% cycle service level):

$$SS=1.65\sqrt{9(144)+2500(4)}=1.65\sqrt{1296+10000}=1.65\times106.3\approx175\text{ units}$$

Lead-time variability contributes about 88% of the variance under the square root, so reducing supplier lead-time variability is more valuable here than improving the forecast.

### Prescriptive Analytics

#### Purpose and Methods

Prescriptive analytics recommends actions that optimize an objective under constraints, using predictive outputs as inputs.

| Method family | Typical use |
| --- | --- |
| Linear programming (LP) | Production planning, network flow, blending, transport allocation |
| Mixed-integer programming (MIP) | Facility location, supplier selection, lot sizing, scheduling |
| Network flow models | Multi-tier allocation, routing, min-cost flow |
| Stochastic programming | Decisions under scenario uncertainty (two-stage recourse) |
| Robust optimization | Worst-case protection against uncertain parameters |
| Dynamic programming and MDPs | Sequential inventory and pricing policies |
| Reinforcement learning | Adaptive policies where models are complex or unknown |
| Simulation-optimization | Optimizing policies evaluated by discrete-event or agent-based simulation |
| Heuristics and metaheuristics | Large combinatorial problems (vehicle routing, scheduling) |
| Rule-based and decision-table systems | Operational exception handling |

#### General Optimization Form

$$\min_{x}\ f(x)\quad\text{s.t.}\quad g_i(x)\le0,\ \ h_j(x)=0,\ \ x\in\mathcal{X}$$

where $x$ are decision variables (order quantities, flows, open/close choices), $f$ is the objective (cost, negative profit, or a weighted service-cost blend), and the constraints encode capacity, demand, budget, and policy rules.

#### Multi-Tier Sourcing and Allocation Model

Sets: suppliers $i\in I$ (across tiers), plants $j\in J$, parts $p\in P$. Parameters: unit cost $c_{ijp}$, supplier capacity $K_{ip}$, plant demand $d_{jp}$, fixed cost $F_i$ of activating supplier $i$. Variables: flow $x_{ijp}\ge0$, activation $y_i\in\{0,1\}$.

$$\min\ \sum_{i,j,p}c_{ijp}\,x_{ijp}+\sum_i F_i\,y_i$$

subject to

$$\sum_{i}x_{ijp}\ge d_{jp}\quad\forall j,p\qquad\text{(demand)}$$



$$\sum_{j}x_{ijp}\le K_{ip}\,y_i\quad\forall i,p\qquad\text{(capacity and activation)}$$



$$x_{ijp}\le \bar{s}\,d_{jp}\quad\forall i,j,p\qquad\text{(max share per supplier, for risk diversification)}$$

The last constraint, with a cap such as $\bar{s}=0.6$, enforces dual sourcing and limits single-supplier dependence.

**Example: Sourcing decision for one part**

Plant demand: 1,000 units. Two suppliers:

| Supplier | Unit cost | Capacity |
| --- | --- | --- |
| A | $10.00 | 800 |
| B | $10.80 | 700 |

- **Cost-only solution:** buy 800 from A and 200 from B, total $=8000+2160=\$10{,}160$.
- **With a 60% share cap** ($x_{A}\le600$): buy 600 from A and 400 from B, total $=6000+4320=\$10{,}320$.

The 60% cap costs $160 (1.6%) as the explicit price of supplier diversification. Whether that price is justified depends on the disruption probability and impact, which is where predictive risk scores feed the prescriptive model.

#### Stochastic Programming (Two-Stage)

First-stage decisions $x$ (for example, order quantities or reserved capacity) are taken before uncertainty is revealed. Second-stage recourse $y_s$ (expedite, reroute, spot buy) is taken in each scenario $s$ with probability $\pi_s$:

$$\min_{x}\ c^{\top}x+\sum_{s}\pi_s\,Q(x,\xi_s),\qquad Q(x,\xi_s)=\min_{y_s\ge0}\{q_s^{\top}y_s:\ Wy_s=h_s-T_sx\}$$

This quantifies the value of **reserve capacity** and **safety buffers** against disruption scenarios. Common risk-averse extensions minimize Conditional Value at Risk (CVaR) instead of the expectation.

#### Inventory Policy Optimization

**Newsvendor (single period).** With unit underage cost $c_u$ and overage cost $c_o$, the optimal order quantity satisfies the critical ratio:

$$F(Q^*)=\frac{c_u}{c_u+c_o}$$

**Example:** Selling price $50, unit cost $30, salvage $10 gives $c_u=20$, $c_o=20$, and critical ratio $=0.5$. With demand $\sim\mathcal{N}(500,80^2)$, $Q^*=\text{median}=500$ units. If salvage were $20 instead, $c_o=10$, the critical ratio is $20/30=0.667$ and $z\approx0.43$, so $Q^*=500+0.43\times80\approx534$ units.

**Continuous review $(s,Q)$ policy.** Economic order quantity as a starting point:

$$Q^*=\sqrt{\frac{2DK}{h}}$$

with annual demand $D$, order cost $K$, and holding cost per unit-year $h$. The reorder point is $s=\bar{d}L+SS$.

**Example:** $D=12{,}000$, $K=\$100$, $h=\$4$: $Q^*=\sqrt{2\times12000\times100/4}=\sqrt{600000}\approx775$ units.

**Multi-echelon optimization.** Policies such as base-stock levels per echelon (stochastic service model, guaranteed-service model) set buffer positions across tiers jointly. The guaranteed-service model places safety stock where it hedges the most variability at the lowest holding cost, often at nodes with long upstream lead times and low added value.

#### Simulation-Optimization and Digital Twins

When system dynamics are too complex for closed-form optimization (queueing, blocking, multi-tier interactions, nonstationary demand), policies are evaluated by simulation and tuned by search:

1. Parameterize a policy $\theta$ (for example, reorder points per node).
2. Estimate expected performance $J(\theta)$ by replicated simulation.
3. Search $\theta$ using grid, random, Bayesian, or evolutionary methods.
4. Validate the chosen policy on held-out scenarios.

A **digital twin** couples a live data feed with such a simulator to support "what-if" evaluation of disruptions and candidate responses.

#### Reinforcement Learning and MDPs

An MDP is the tuple $(\mathcal{S},\mathcal{A},P,r,\gamma)$. The optimal value function satisfies the Bellman equation:

$$V^*(s)=\max_{a\in\mathcal{A}}\Bigl[r(s,a)+\gamma\sum_{s'}P(s'\mid s,a)V^*(s')\Bigr]$$

In multi-tier inventory control, the state is the vector of inventory and pipeline orders at each node, the action is the order quantity per node, and the reward is negative holding, backorder, and ordering cost. The state space grows exponentially with the number of nodes, so approximate dynamic programming or deep reinforcement learning is typically used. Safe deployment generally requires simulation-based training, guardrails, and comparison against a base-stock baseline [Inference: relative performance depends on the problem].

#### Python Example: Sourcing Optimization with Share Cap

```python
from scipy.optimize import linprog

# Variables: x_A, x_B (units bought from each supplier)
c = [10.0, 10.8]
A_ub = [[1, 0],    # x_A <= 800 (capacity)
        [0, 1],    # x_B <= 700 (capacity)
        [1, 0]]    # x_A <= 600 (60% share cap)
b_ub = [800, 700, 600]
A_eq = [[1, 1]]
b_eq = [1000]      # meet demand exactly

res = linprog(c, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq,
              bounds=[(0, None), (0, None)], method="highs")
print("Status:", res.message)
print("Plan  : A =", round(res.x[0], 1), " B =", round(res.x[1], 1))
print("Cost  : $", round(res.fun, 2))
```

**Output**



```
Plan  : A = 600.0  B = 400.0
Cost  : $ 10320.0
```

The solver message text may differ by library version, but the plan and cost match the hand calculation above.

### Integrating the Three Layers: A Worked Pipeline

A planning cycle that chains descriptive, predictive, and prescriptive steps:

```mermaid
flowchart TD
    A[Descriptive: measure OTIF, lead-time mean and variance, inventory by tier] --> B[Diagnostic: find drivers of lateness and bullwhip]
    B --> C[Predictive: forecast demand and its error distribution]
    B --> D[Predictive: model supplier lead-time and disruption risk]
    C --> E[Prescriptive: optimize safety stock, sourcing and capacity reservations]
    D --> E
    E --> F[Simulate policy under disruption scenarios]
    F --> G{Meets service and cost targets?}
    G -->|No| E
    G -->|Yes| H[Execute plan]
    H --> I[Monitor KPIs and forecast error]
    I --> A
```

**Example: End-to-end illustration for one part**

1. **Descriptive:** historical data shows mean supplier lead time of 9 days and an OTIF of 82% for a Tier-2 part.
2. **Diagnostic:** lateness correlates with port congestion; lead-time standard deviation is 2 days.
3. **Predictive:** a model forecasts demand of 50 units/day with error standard deviation of 12, and estimates a 15% probability of a multi-week disruption next quarter.
4. **Prescriptive:** safety stock is set to about 175 units (from the formula above); a second supplier is qualified for 40% of volume; a stochastic model evaluates whether holding an extra buffer is justified by the disruption probability.
5. **Feedback:** realized service level and forecast bias are tracked, and models are retrained.

### Comparison of the Three Layers

| Dimension | Descriptive | Predictive | Prescriptive |
| --- | --- | --- | --- |
| Question | What happened? | What will happen? | What should we do? |
| Time orientation | Past and present | Future | Future action |
| Output | Reports, KPIs | Forecasts, probabilities | Decisions, plans, policies |
| Methods | Aggregation, SPC, visualization | Time series, regression, ML | Optimization, simulation, RL |
| Data needs | Clean historical records | Sufficient history, features | Predictions plus costs, constraints |
| Complexity | Low | Medium | High |
| Main risk | Misleading aggregation | Overfitting, drift, leakage | Model misspecification, infeasibility |
| Evaluation | Data accuracy, consistency | Forecast error, calibration | Cost, service, robustness vs baseline |
| Human role | Interpret | Validate | Approve or override |

### Implementation and Governance Considerations

- **Maturity path:** most organizations progress from reporting to forecasting to optimization; skipping to prescriptive methods without trustworthy descriptive data typically produces unreliable recommendations.
- **Decision rights and human-in-the-loop:** define which recommendations are automated and which need approval, with override logging.
- **Model lifecycle (MLOps):** version data and models, monitor drift, schedule retraining, and keep a champion-challenger setup.
- **Explainability:** planners adopt recommendations they can interrogate; provide drivers, sensitivities, and constraint-binding reports (shadow prices).
- **Uncertainty communication:** present forecast intervals and scenario ranges rather than single numbers.
- **Data sharing across tiers:** deeper-tier data requires contractual, confidentiality, and incentive arrangements; collaborative approaches (shared forecasts, vendor-managed inventory) can raise visibility.
- **Value measurement:** compare against a baseline using holdout periods or A/B tests where feasible; report forecast value added (FVA) against naive forecasts.

### Common Pitfalls

- **Reporting without action:** dashboards that do not connect to decisions have limited value.
- **Metric gaming and aggregation bias:** averages across tiers or SKUs can hide critical failures; examine distributions and segments.
- **Leakage and over-fitted validation:** random cross-validation on time series overstates accuracy.
- **Optimizing on point forecasts:** ignoring forecast uncertainty yields fragile plans; propagate error distributions into safety stock and scenario models.
- **Static optimization of dynamic systems:** a plan that is optimal for the planning snapshot may degrade as conditions change, so use rolling-horizon re-optimization.
- **Ignoring constraints in practice:** minimum order quantities, shelf life, labor rules, and contractual terms are often missed, producing infeasible recommendations.
- **Independence assumptions in risk:** treating supplier failures as independent understates correlated disruption (shared region, shared sub-supplier).
- **Over-reliance on black-box models:** without explanation and validation, low trust leads to overrides and abandonment.
- **Behavior may vary:** numerical outputs of statistical and optimization libraries depend on version, solver, seed, and data.

### Key Points

- Descriptive analytics establishes the facts, predictive analytics estimates what is likely, and prescriptive analytics selects actions; each layer depends on the quality of the one before it.
- Multi-tier supply chains require harmonized master data and tier mapping so that analytics can see beyond Tier-1.
- Descriptive KPIs (OTIF, fill rate, inventory turns, lead-time variability) provide baselines and should be computed from order-level data.
- Forecast quality is measured with WAPE, RMSE, bias, and MASE using rolling-origin validation; error distributions, not only point forecasts, drive safety stock.
- Lead-time variability is often a larger driver of safety stock than demand-forecast error.
- Prescriptive models (LP, MIP, stochastic programming, MDPs, simulation-optimization) convert forecasts and risk scores into sourcing, inventory, and capacity decisions under constraints.
- Diversification constraints such as a maximum supplier share make the cost of resilience explicit.
- Governance (human oversight, explainability, MLOps, value measurement) determines whether analytics results become decisions.

### Conclusion

Descriptive, predictive, and prescriptive analytics form a layered capability that moves a tiered supply chain from understanding its past, to anticipating its future, to choosing the best response. Descriptive KPIs and diagnostics provide a trusted baseline; predictive models quantify demand, lead-time, and risk uncertainty; prescriptive optimization and simulation convert those uncertainties into concrete sourcing, inventory, and capacity decisions. The layers are most effective when connected in a closed loop with feedback, governed by clear decision rights, and validated against baselines.

### Related Topics

- Time series forecasting and hierarchical reconciliation
- Demand sensing and collaborative planning (CPFR, S&OP)
- Safety stock optimization and multi-echelon inventory theory
- Linear and mixed-integer programming for network design
- Stochastic and robust optimization under uncertainty
- Discrete-event and agent-based simulation
- Digital twins for supply chain control towers
- Reinforcement learning for inventory and routing control
- Supplier risk scoring and early-warning systems
- Process mining and root-cause analytics
- MLOps and model governance for planning systems
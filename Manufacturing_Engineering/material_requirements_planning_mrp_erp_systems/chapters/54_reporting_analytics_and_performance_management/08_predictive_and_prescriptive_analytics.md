## Predictive and Prescriptive Analytics


### Overview

Analytics is commonly described as a maturity ladder in which each rung answers a harder question and delivers more decision value:

| Level | Question | Typical Techniques | ERP/MRP Example |
| --- | --- | --- | --- |
| Descriptive | What happened? | Aggregation, reporting, dashboards | Monthly inventory value by plant |
| Diagnostic | Why did it happen? | Drill-down, variance analysis, root-cause, process mining | Root causes of last quarter's stockouts |
| **Predictive** | **What is likely to happen?** | Statistical forecasting, machine learning, probabilistic models | Demand forecast, supplier delay probability, machine failure risk |
| **Prescriptive** | **What should we do about it?** | Optimization, simulation, decision rules, reinforcement learning | Optimal safety stock, lot sizes, sourcing allocation, production sequence |

**Predictive analytics** uses historical and current data to estimate unknown or future quantities: a demand value, a delivery date, a failure probability, a price, a lead time. **Prescriptive analytics** goes further by recommending (or automatically taking) actions that achieve the best outcome subject to business constraints, using the predictions as inputs. Prediction says *"demand for this component will probably be 1,200 units next month, with substantial uncertainty."* Prescription says *"given that uncertainty, capacity limits, supplier lead times, and service targets, order 1,350 units from Supplier B on this date."*

In ERP and MRP environments, the fit is natural. MRP is already a **deterministic prescriptive engine**: it takes demand, bills of materials, inventory, and lead times and prescribes planned orders. Its weakness is that its inputs (forecasts, lead times, yields, safety stock, lot sizes) are usually static point estimates that go stale. Predictive analytics improves those inputs, and prescriptive analytics improves the decision logic that consumes them, so the ERP moves from planning against averages to planning against distributions.

**Key Points**

- Predictive models estimate *what* will happen; prescriptive models decide *what to do*. Prescriptive quality depends on predictive quality, but a perfect forecast does not automatically produce a good decision, and a decent forecast with a good optimization model often beats the reverse.
- The value of analytics is realized only when predictions and recommendations are **embedded in decisions** (planner worklists, MRP parameters, purchasing workflows) and **measured by business outcomes**, not by model accuracy alone.
- ERP data has specific pitfalls for modeling: **demand censoring** (sales are not demand when stock is out), **overwritten history** (parameters and dates change in place), promotions and one-offs, intermittent demand, hierarchical structures, and inconsistent master data.
- Good practice requires **uncertainty quantification** (prediction intervals, scenarios), **honest validation** (time-based splits, backtesting), **monitoring for drift**, **explainability**, and **human oversight**, especially where recommendations change purchasing commitments or production schedules.
- Model families, thresholds, accuracy figures, and benefit estimates in this material are illustrative. Real performance depends on data quality, business context, and rigorous validation, and claims about improvement should be verified empirically before scaling.

---

### The Analytics Value Chain

```mermaid
flowchart LR
    D[Data<br/>ERP, MES, WMS, CRM,<br/>supplier, external] --> F[Features<br/>Cleaned, engineered,<br/>point-in-time correct]
    F --> P[Predictive Models<br/>Forecast, classify,<br/>estimate uncertainty]
    P --> U[Uncertainty and Scenarios<br/>Distributions, intervals,<br/>what-if inputs]
    U --> O[Prescriptive Engine<br/>Optimization, simulation,<br/>rules, policies]
    C[Constraints and Objectives<br/>Capacity, budgets, service,<br/>policies] --> O
    O --> R[Recommendations<br/>Order, schedule, price,<br/>allocate, maintain]
    R --> H{Human Review<br/>and Approval}
    H -- Approve --> X[Execute in ERP<br/>Governed change or transaction]
    H -- Adjust or reject --> L[Feedback Captured]
    X --> M[Outcome Measurement<br/>Service, cost, cash, quality]
    M --> L
    L --> P
    L --> O
```

Each link matters: weak features limit models, unquantified uncertainty makes optimization brittle, unmodeled constraints make recommendations infeasible, ungoverned execution creates risk, and missing feedback prevents learning.

---

### Part 1: Predictive Analytics

#### Problem Types

| Problem Type | Output | ERP/MRP Examples |
| --- | --- | --- |
| Regression / point forecasting | A numeric value | Demand quantity, lead time in days, price, yield percentage, energy consumption |
| Time-series forecasting | A sequence of future values (often with intervals) | Weekly demand by SKU and location, inventory projection, cash inflows |
| Probabilistic forecasting | A full distribution or quantiles | Demand distribution for safety stock, delivery-date distribution |
| Classification | A category or probability | Will this PO arrive late? Will this invoice be disputed? Will this customer churn? Is this transaction anomalous? |
| Survival / time-to-event | Time until an event | Time to machine failure, remaining useful life, time to payment |
| Clustering and segmentation | Groups of similar entities | Demand pattern classes, supplier segments, customer segments |
| Anomaly detection | Unusual observations | Outlier consumption, price spikes, fraud indicators |
| Ranking and recommendation | Ordered candidates | Best alternate supplier, next-best action |
| Causal / uplift estimation | Effect of an intervention | Effect of a price change or expedite on outcomes |
| Text and document analytics | Extracted or classified information | Contract clause extraction, supplier email triage, quality-report classification |
| Computer vision | Detection from images | Visual defect inspection, pallet damage, counting |

#### Data Foundations for Prediction in ERP Environments

| Data Element | Source | Modeling Considerations |
| --- | --- | --- |
| Demand history | Sales orders, deliveries, POS, consumption postings | Use **demand**, not shipments: reconstruct lost sales and backorders where stockouts censored observations; separate customer orders from internal transfers |
| Promotions, pricing, events | CRM, pricing conditions, marketing calendars | Encode as features with known future values |
| Inventory and supply | Stock snapshots, open POs, planned orders | Snapshot history is essential; ERP overwrites balances |
| Lead-time history | PO creation, confirmation, and goods receipt dates | Model as a distribution per supplier, material, and lane |
| Production and quality | Confirmations, scrap, yields, OEE, machine signals | Align time stamps across MES and ERP; handle unit changes |
| Master data | Material, vendor, BOM, routing, calendars | Version with validity dates; use as static or slowly changing features |
| External data | Weather, macroeconomics, commodity indices, holidays, competitor signals | Check licensing, latency, and whether future values are known at prediction time |
| Planning results | MRP outputs, exception messages, overrides | Capturing planner overrides is valuable feedback about model shortcomings |

**Data pitfalls specific to ERP and supply chain**

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Demand censoring (stockouts) | Forecast biased low; a vicious circle of understocking | Model latent demand; flag out-of-stock periods; use censored-data methods |
| Overwritten history | Cannot reproduce what was known at a past time | Snapshot data; use point-in-time correct feature stores |
| Intermittent or lumpy demand | Standard methods perform poorly | Use methods designed for intermittency (see below) |
| Product lifecycle and new items | No history for new SKUs | Cold-start techniques: attribute-based models, analog items, hierarchical borrowing |
| Hierarchies and aggregation | Forecast inconsistency across levels | Hierarchical reconciliation |
| Unit-of-measure and currency changes | Corrupt series | Normalize to standard units and constant currency |
| Data leakage | Overoptimistic accuracy in testing | Time-based splits; features restricted to information available at prediction time |
| Master data errors | Wrong lead times, BOMs feeding models | Data quality rules and monitoring |
| Structural breaks | Pandemics, supplier changes, plant closures | Changepoint detection; downweight old data; scenario overlays |

#### Time-Series Forecasting Methods

Demand forecasting is the most common predictive use case in MRP. Methods range from simple to sophisticated, and no method dominates across all series.

| Method Family | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Naive and seasonal naive | Forecast equals last value or last season's value | Strong baseline; hard to beat for some series | No learning |
| Moving average | Mean of last $n$ periods | Simple, robust | Lags trends and seasonality |
| Exponential smoothing (ETS, Holt-Winters) | Weighted averages with level, trend, seasonal components | Interpretable, works well for many series | Univariate; limited external drivers |
| ARIMA / SARIMA / ARIMAX | Autoregressive integrated moving average with seasonality and regressors | Flexible, statistical rigor | Needs stationarity handling; per-series tuning |
| Regression with features | Linear or generalized models using price, promotions, calendar | Uses drivers, interpretable | Requires feature engineering |
| Gradient-boosted trees and random forests | Tree ensembles on lag and calendar features | Strong accuracy, handles nonlinearity and many series | Needs careful feature and validation design |
| Global deep-learning models (for example, recurrent, convolutional, transformer-based, and specialized forecasting architectures) | Learn patterns across many series jointly | Scale, cold-start borrowing, rich covariates | Data hungry, harder to explain, tuning cost |
| Intermittent-demand methods (Croston, SBA, TSB) | Separate demand size from inter-demand interval | Suited to sporadic demand | Point forecasts of the mean; need quantile methods for safety stock |
| Hierarchical and grouped forecasting | Forecast at multiple levels and reconcile (bottom-up, top-down, optimal reconciliation) | Coherent forecasts across product, region, and time | Added complexity |
| Ensembles / model combination | Combine multiple models | Often more robust than any single model | Complexity, monitoring |
| Causal and structural models | Explicit drivers (price elasticity, distribution effects) | Supports what-if analysis | Requires domain data and assumptions |
| Judgmental and consensus overlays | Human adjustments in S&OP | Captures knowledge models miss | Bias; measure forecast value added |

**Exponential smoothing (simple and Holt-Winters additive form)**

$$\hat{y}_{t+1} = \ell_t, \qquad \ell_t = \alpha y_t + (1 - \alpha)\,\ell_{t-1}$$

with trend $b_t$ and additive seasonality $s_t$ (period $m$):

$$\ell_t = \alpha (y_t - s_{t-m}) + (1-\alpha)(\ell_{t-1} + b_{t-1}), \quad b_t = \beta(\ell_t - \ell_{t-1}) + (1-\beta) b_{t-1}, \quad s_t = \gamma (y_t - \ell_{t-1} - b_{t-1}) + (1-\gamma) s_{t-m}$$



$$\hat{y}_{t+h} = \ell_t + h\, b_t + s_{t+h-m(k+1)}$$

where $\alpha,\beta,\gamma \in (0,1)$ are smoothing parameters, $\ell$ level, $b$ trend, $s$ seasonal component, and $k = \lfloor (h-1)/m \rfloor$.

**Croston's method for intermittent demand.** Let $z_t$ be the nonzero demand size and $p_t$ the interval between nonzero demands, each smoothed separately:

$$\hat{z}_t = \alpha z_t + (1-\alpha)\hat{z}_{t-1}, \qquad \hat{p}_t = \alpha p_t + (1-\alpha)\hat{p}_{t-1}, \qquad \hat{y}_{t+1} = \frac{\hat{z}_t}{\hat{p}_t}$$

updated only when demand occurs. The Syntetos-Boylan Approximation (SBA) applies a bias correction factor, commonly $(1 - \alpha/2)$, to reduce Croston's known positive bias.

**Demand pattern classification** (Syntetos-Boylan-Croston scheme) uses the average demand interval (ADI) and squared coefficient of variation of demand sizes ($CV^2$):

| Class | ADI | $CV^2$ | Suggested Approach |
| --- | --- | --- | --- |
| Smooth | < 1.32 | < 0.49 | Standard smoothing or regression |
| Erratic | < 1.32 | >= 0.49 | Robust methods, variability-aware safety stock |
| Intermittent | >= 1.32 | < 0.49 | Croston/SBA/TSB |
| Lumpy | >= 1.32 | >= 0.49 | Intermittent methods plus probabilistic or bootstrap approaches, make-to-order where possible |

The cutoffs shown are commonly cited conventions and should be validated on the organization's data.

**Example: gradient-boosted global demand model (Python-style, illustrative)**

```python
import pandas as pd
import lightgbm as lgb

# df: one row per (sku, location, week) with target 'demand' (latent demand where reconstructed)
def build_features(df):
    df = df.sort_values(["sku", "location", "week"])
    g = df.groupby(["sku", "location"])["demand"]
    for lag in (1, 2, 4, 8, 13, 52):
        df[f"lag_{lag}"] = g.shift(lag)                  # only past information (no leakage)
    for win in (4, 13):
        df[f"roll_mean_{win}"] = g.shift(1).rolling(win).mean()
        df[f"roll_std_{win}"]  = g.shift(1).rolling(win).std()
    df["week_of_year"] = df["week"].dt.isocalendar().week.astype(int)
    df["is_promo"] = df["promo_flag"].astype(int)          # promo calendar known in advance
    return df

train = build_features(train_raw)
features = [c for c in train.columns if c.startswith(("lag_", "roll_")) or c in
            ("week_of_year", "is_promo", "price_index", "abc_class", "unit_cost")]

# Quantile models give a distribution for downstream safety-stock / optimization
models = {}
for q in (0.1, 0.5, 0.9):
    models[q] = lgb.LGBMRegressor(objective="quantile", alpha=q, n_estimators=400,
                                  learning_rate=0.05, num_leaves=63)
    models[q].fit(train[features], train["demand"])
```

#### Probabilistic Forecasting and Uncertainty

Point forecasts are insufficient for inventory and capacity decisions because costs are asymmetric (a stockout usually costs more than a unit of excess) and depend on the *tail* of the demand distribution.

| Technique | Description |
| --- | --- |
| Prediction intervals from model variance | Parametric intervals assuming an error distribution |
| Quantile regression | Directly estimate chosen quantiles (for example, 10th, 50th, 90th) |
| Conformal prediction | Distribution-free intervals with coverage guarantees under exchangeability assumptions |
| Bootstrap / simulation | Resample residuals or paths to construct distributions |
| Bayesian methods | Posterior distributions incorporating prior knowledge, useful for sparse data |
| Scenario ensembles | Multiple plausible futures for stress testing |

The **pinball (quantile) loss** for quantile $\tau$ with forecast $\hat{q}_\tau$ and actual $y$:

$$L_\tau(y, \hat{q}_\tau) = \begin{cases} \tau\,(y - \hat{q}_\tau) & y \ge \hat{q}_\tau \\ (1 - \tau)\,(\hat{q}_\tau - y) & y < \hat{q}_\tau \end{cases}$$

Calibration means that a nominal 90% interval contains the actual value about 90% of the time. Empirical coverage should be checked:

$$\text{Coverage} = \frac{1}{n}\sum_{t=1}^{n} \mathbf{1}\!\left[\,\hat{q}^{lo}_t \le y_t \le \hat{q}^{hi}_t\,\right]$$

#### Classification and Risk Prediction Examples

| Use Case | Target | Typical Features | Action Enabled |
| --- | --- | --- | --- |
| Late supplier delivery risk | Probability that a PO line arrives after promised date | Supplier history, lead-time variability, order size, season, commodity, open orders, confirmation behavior | Expedite early, adjust safety stock, dual-source, reschedule production |
| Predictive maintenance | Failure within horizon or remaining useful life | Vibration, temperature, current, cycle counts, maintenance history | Schedule maintenance during planned stops; reduce unplanned downtime (raising OEE) |
| Quality prediction | Probability of defect or out-of-spec batch | Process parameters, material lot attributes, machine settings | Adjust process; increase inspection selectively |
| Payment behavior | Days-to-pay or probability of late payment | Customer history, terms, invoice attributes | Collections prioritization, cash forecasting |
| Lead-time prediction | Expected and distribution of supplier lead time | Supplier, lane, material, seasonality, past performance | Replace static planned delivery times in MRP |
| Order cancellation or change | Probability of customer change | Customer behavior, order attributes, lead time | Reserve capacity smartly; promise-date buffers |
| Anomaly and fraud | Transaction anomaly score | Patterns across vendors, prices, users | Route to controls monitoring (see the fraud detection topic) |
| Churn / demand loss | Probability a customer reduces volume | Order frequency, service failures, pricing | Retention actions |

**Logistic regression (baseline classifier)**:

$$P(y=1 \mid \mathbf{x}) = \frac{1}{1 + e^{-(\beta_0 + \boldsymbol{\beta}^\top \mathbf{x})}}$$

**Survival analysis** for time to failure uses the hazard and survival functions:

$$S(t) = P(T > t), \qquad h(t) = \lim_{\Delta t \to 0}\frac{P(t \le T < t + \Delta t \mid T \ge t)}{\Delta t}, \qquad S(t) = \exp\!\left(-\int_0^t h(u)\,du\right)$$

The Cox proportional hazards model expresses $h(t \mid \mathbf{x}) = h_0(t)\exp(\boldsymbol{\beta}^\top \mathbf{x})$ and is a common tool for maintenance and time-to-event problems.

#### Model Evaluation

**Regression and forecasting metrics**

| Metric | Formula | Notes |
| --- | --- | --- |
| MAE | $\frac{1}{n}\sum \lvert A_t - F_t \rvert$ | Scale-dependent; robust and interpretable |
| RMSE | $\sqrt{\frac{1}{n}\sum (A_t - F_t)^2}$ | Penalizes large errors; scale-dependent |
| MAPE | $\frac{100}{n}\sum \left\lvert\frac{A_t - F_t}{A_t}\right\rvert$ | Undefined at zero actuals; asymmetric; poor for intermittent demand |
| WAPE (or WMAPE) | $\dfrac{\sum \lvert A_t - F_t \rvert}{\sum A_t}$ | Volume-weighted; common in supply chain |
| sMAPE | $\frac{100}{n}\sum \frac{\lvert A_t - F_t \rvert}{(\lvert A_t \rvert + \lvert F_t \rvert)/2}$ | Symmetric variant with its own quirks |
| MASE | $\dfrac{\text{MAE}}{\text{MAE of naive in-sample forecast}}$ | Scale-free; below 1 beats naive |
| Bias | $\frac{1}{n}\sum (F_t - A_t)$ (or as percentage) | Systematic over- or under-forecasting |
| Tracking signal | $\dfrac{\sum (A_t - F_t)}{\text{MAD}}$ | Detects persistent bias; common control limit around $\pm 4$ (convention) |
| Pinball loss / CRPS | See probabilistic section | Evaluates distributions and quantiles |
| Forecast Value Added (FVA) | Accuracy of a process step minus accuracy of the naive baseline | Tests whether models and human overrides add value |

For intermittent demand, scale-free and distribution-aware metrics (MASE, RMSSE, pinball loss) are preferred over MAPE, and service-level outcomes matter more than point accuracy.

**Classification metrics**

$$\text{Precision} = \frac{TP}{TP + FP},\quad \text{Recall} = \frac{TP}{TP + FN},\quad F_1 = \frac{2PR}{P+R}$$

along with ROC-AUC, precision-recall AUC (better under class imbalance), calibration curves, and cost-sensitive metrics reflecting the asymmetric costs of false positives and false negatives. Accuracy alone is misleading for rare events.

**Validation design**

- **Time-based splits and rolling-origin backtesting**: train on the past, test on the future, repeating over multiple origins; never shuffle time series randomly.
- **Match the decision horizon and lag**: evaluate at the forecast lead time actually used (for example, forecast made 8 weeks ahead), not at one-step-ahead.
- **Segment-level evaluation**: report accuracy by ABC/XYZ class, demand pattern, product family, and location, since aggregate metrics hide poor performance on important items.
- **Avoid leakage**: ensure features use only information available at prediction time (for example, do not use final shipped quantities to predict orders).
- **Business metrics**: assess downstream effect (service level, inventory, cost) via simulation or controlled pilots, not only statistical error.

```mermaid
flowchart LR
    subgraph ORIG1[Origin 1]
        A1[Train: t0 to t1] --> B1[Test: t1 to t1+h]
    end
    subgraph ORIG2[Origin 2]
        A2[Train: t0 to t2] --> B2[Test: t2 to t2+h]
    end
    subgraph ORIG3[Origin 3]
        A3[Train: t0 to t3] --> B3[Test: t3 to t3+h]
    end
    B1 --> AGG[Aggregate errors across origins<br/>by segment and horizon]
    B2 --> AGG
    B3 --> AGG
```

---

### Part 2: Prescriptive Analytics

#### Building Blocks

A prescriptive model has three ingredients: **decision variables** (what can be chosen), an **objective** (what to optimize), and **constraints** (what must be respected). Predictions supply parameters (demand, lead time, failure risk) and often distributions over them.

| Technique | Description | ERP/MRP Applications |
| --- | --- | --- |
| Linear programming (LP) | Linear objective and constraints, continuous variables | Product mix, blending, aggregate production planning, transportation flows |
| Mixed-integer programming (MIP/MILP) | Adds integer or binary decisions | Lot sizing, setup decisions, facility and sourcing selection, scheduling, network design |
| Nonlinear and convex optimization | Nonlinear objective or constraints | Pricing, inventory policy tuning, pooled safety stock |
| Stochastic programming and robust optimization | Decisions under uncertainty using scenarios or uncertainty sets | Capacity and inventory planning under demand and supply uncertainty |
| Dynamic programming and Markov decision processes | Sequential decisions with state transitions | Inventory replenishment policies, maintenance policies |
| Constraint programming | Rich combinatorial constraints | Detailed scheduling, sequencing, rostering |
| Heuristics and metaheuristics | Genetic algorithms, simulated annealing, local search | Large scheduling and routing problems where exact solvers are impractical |
| Simulation (discrete-event, Monte Carlo, agent-based) | Evaluate policies under uncertainty | Supply chain stress tests, policy comparison, digital twins |
| Rules and decision tables | Codified business logic | Approval routing, allocation priority, exception handling |
| Reinforcement learning | Learn policies through interaction with a simulator or environment | Dynamic pricing, complex inventory control, dispatching (requires a trustworthy simulator and guardrails) |
| Multi-criteria decision methods | Weighted scoring, AHP, Pareto analysis | Supplier selection, project prioritization |
| Causal inference and uplift | Estimate treatment effects to choose actions | Which customers or suppliers respond to an intervention |

#### Generic Optimization Formulation

$$\min_{\mathbf{x}}\ f(\mathbf{x}, \boldsymbol{\theta}) \quad \text{subject to} \quad g_i(\mathbf{x}, \boldsymbol{\theta}) \le 0,\ \ h_j(\mathbf{x}, \boldsymbol{\theta}) = 0,\ \ \mathbf{x} \in \mathcal{X}$$

where $\mathbf{x}$ are decision variables, $\boldsymbol{\theta}$ are predicted or uncertain parameters, $f$ the objective (cost, negative profit, weighted risk), and $g_i, h_j$ constraints. Under uncertainty, expected-value or chance-constrained forms are used:

$$\min_{\mathbf{x}}\ \mathbb{E}_{\boldsymbol{\theta}}\big[f(\mathbf{x}, \boldsymbol{\theta})\big] \quad \text{s.t.} \quad P\big(g_i(\mathbf{x}, \boldsymbol{\theta}) \le 0\big) \ge 1 - \varepsilon_i$$

#### Prescriptive Use Cases in MRP and Supply Chain

##### 1. Inventory and Safety Stock Optimization

Classical safety stock formulas assume normal, independent demand and lead-time errors. Prescriptive analytics uses predicted distributions and cost trade-offs.

**Newsvendor (single-period) solution**: choose order quantity $Q^*$ to balance underage cost $C_u$ (lost margin per unit short) and overage cost $C_o$ (cost per unit left over):

$$F(Q^*) = \frac{C_u}{C_u + C_o}$$

where $F$ is the demand cumulative distribution function. The right-hand side is the *critical ratio*, and $Q^*$ is the corresponding quantile of the predicted demand distribution, which is exactly why quantile forecasts are valuable.

**Reorder-point policy $(s, Q)$ or $(s, S)$** with lead-time demand $D_L$:

$$s = \mu_{D_L} + z\,\sigma_{D_L}, \qquad \sigma_{D_L} = \sqrt{L\,\sigma_d^2 + d^2\,\sigma_L^2}$$

for a target cycle service level via $z = \Phi^{-1}(\text{CSL})$ (normal approximation). For non-normal or intermittent demand, use empirical or simulated lead-time-demand distributions.

**Economic Order Quantity (EOQ)** as a baseline for lot sizing:

$$Q^{*} = \sqrt{\frac{2\,D\,S}{H}}$$

where $D$ is annual demand, $S$ ordering or setup cost per order, and $H$ annual holding cost per unit. Prescriptive lot-sizing models extend this with capacity limits, time-varying demand (for example, Wagner-Whitin or MIP formulations), quantity discounts, and shared setups.

**Multi-echelon inventory optimization (MEIO)** positions safety stock across stages (supplier, plant, distribution center) to meet service targets at minimum total inventory cost, exploiting risk pooling. The pooled variability across $n$ independent locations follows a square-root effect:

$$\sigma_{pooled} = \sqrt{\sum_{i=1}^{n} \sigma_i^2}\ \ \text{(independent)}, \qquad \text{so } \sigma_{pooled} < \sum_i \sigma_i$$

##### 2. Optimized MRP Parameters and Planning Policies

| Parameter | Predictive Input | Prescriptive Output |
| --- | --- | --- |
| Planned delivery time | Supplier lead-time distribution | Time-phased lead time (for example, a chosen percentile) by supplier and material |
| Safety stock / safety time | Demand and lead-time distributions, cost of stockout vs. holding | Recommended safety stock by SKU-location under a service constraint |
| Lot-sizing procedure and quantity | Demand pattern, setup and holding costs, capacity | Selected lot rule (fixed, period, dynamic) and rounding value |
| Reorder point | Lead-time demand distribution | Reorder points minimizing cost at target service |
| Planning time fences | Schedule stability and change frequency | Fence lengths that balance flexibility and stability |
| MRP type and planning strategy | Demand pattern class, criticality | Recommended replenishment method per segment (for example, forecast-based vs. consumption-based vs. make-to-order) |

These recommendations should flow back into the ERP through **governed master data change processes** (approval workflows, audit trails, effective dating), not direct table edits.

##### 3. Production Planning and Scheduling

- **Master production scheduling and capacity-constrained planning**: MIP or LP models that respect finite capacity, material availability, and changeover structure, maximizing margin or minimizing cost and lateness.
- **Detailed scheduling and sequencing**: minimize setup time and tardiness on the constraint resource; constraint programming and metaheuristics are common.
- **Campaign and lot-size decisions** with sequence-dependent setups (a traveling-salesman-like structure).
- **Robust scheduling**: buffers placed where variability is highest, guided by predictive yield and downtime distributions, improving schedule adherence.

A simplified capacitated lot-sizing formulation over periods $t = 1..T$ for items $i$:

$$\min \sum_{i,t} \left( s_i\, y_{it} + h_i\, I_{it} + c_i\, x_{it} \right)$$



$$\text{s.t.}\quad I_{i,t-1} + x_{it} - I_{it} = d_{it}, \qquad \sum_i (a_i\, x_{it} + b_i\, y_{it}) \le C_t, \qquad x_{it} \le M\, y_{it}, \qquad y_{it} \in \{0,1\},\ x_{it}, I_{it} \ge 0$$

where $x_{it}$ is production quantity, $y_{it}$ a setup indicator, $I_{it}$ inventory, $d_{it}$ demand, $s_i$ setup cost, $h_i$ holding cost, $c_i$ unit production cost, $a_i$ per-unit capacity use, $b_i$ setup capacity use, $C_t$ capacity, and $M$ a large constant.

**Example: simplified sourcing and order allocation model (Python-style using an optimization library, illustrative)**

```python
# Illustrative only: choose how much to order from each supplier to meet demand at minimum expected cost.
# Real models add lead times, capacities by period, minimum order quantities, risk penalties, and scenarios.
import pulp

suppliers = {
    "S1": {"price": 10.20, "capacity": 900, "late_prob": 0.05},
    "S2": {"price": 9.60,  "capacity": 700, "late_prob": 0.20},
    "S3": {"price": 10.80, "capacity": 600, "late_prob": 0.02},
}
demand = 1200
expedite_penalty_per_unit = 3.50          # expected cost when a delivery is late (illustrative)
max_share = 0.60                          # policy: no supplier above 60% of volume (risk diversification)

m = pulp.LpProblem("sourcing", pulp.LpMinimize)
x = {s: pulp.LpVariable(f"x_{s}", lowBound=0, upBound=v["capacity"]) for s, v in suppliers.items()}

# Objective: purchase cost + expected late-delivery cost (prediction feeds late_prob)
m += pulp.lpSum(x[s] * (v["price"] + v["late_prob"] * expedite_penalty_per_unit)
                for s, v in suppliers.items())

m += pulp.lpSum(x.values()) >= demand                       # meet demand
for s in suppliers:
    m += x[s] <= max_share * demand                         # diversification constraint

m.solve(pulp.PULP_CBC_CMD(msg=False))
plan = {s: x[s].value() for s in suppliers}
```

##### 4. Procurement and Sourcing

- Supplier allocation and dual-sourcing decisions balancing price, reliability (predicted late probability), capacity, and concentration risk.
- Optimal order timing given predicted price movements and lead times.
- Contract and volume-commitment optimization using demand scenarios.
- Should-cost and negotiation support from price and commodity forecasts.

##### 5. Maintenance Optimization

Predictive failure models feed **maintenance scheduling** that minimizes total cost of downtime, repair, and preventive work while respecting production plans. A classic age-replacement policy chooses replacement age $T$ to minimize expected cost per unit time:

$$C(T) = \frac{c_p\, R(T) + c_f\,\big(1 - R(T)\big)}{\int_0^T R(t)\,dt}$$

where $R(T)$ is the reliability (survival probability) at age $T$, $c_p$ the planned replacement cost, and $c_f$ the failure (unplanned) cost. The prescriptive step selects $T$ (or, with condition-based data, a dynamic threshold on predicted risk) and coordinates work orders with the production schedule to protect OEE.

##### 6. Pricing, Promotion, and Revenue Optimization

Predictive elasticity or response models estimate demand as a function of price and promotion; prescriptive optimization selects prices or promotion plans maximizing margin subject to inventory, capacity, and policy constraints. For a constant-elasticity demand model $d(p) = a\,p^{-\varepsilon}$ with unit cost $c$, the profit-maximizing price is:

$$p^{*} = \frac{\varepsilon}{\varepsilon - 1}\, c, \qquad \varepsilon > 1$$

Real problems add cross-elasticities, inventory limits, competitor reactions, and fairness or regulatory constraints, and require care because observational price data confound causes and effects (see causal inference below).

##### 7. Logistics, Warehousing, and Distribution

- Vehicle routing and load consolidation, dock and slot scheduling, pick-path and slotting optimization, network and lane selection using predicted transit times and disruptions.
- Dynamic ETA prediction feeding replanning and customer communication.

##### 8. Finance and Working Capital

- Cash flow forecasting and liquidity optimization; payment-timing optimization balancing early-pay discounts, DPO targets, and supplier health.
- Credit-limit and collections prioritization from payment-behavior predictions.
- Capital allocation across projects using expected returns and risk constraints.

#### Decision Under Uncertainty: Scenario-Based Approaches

```mermaid
flowchart TD
    FC[Probabilistic Forecasts and<br/>Lead-time Distributions] --> SC[Scenario Generator<br/>Sampled futures, stress cases]
    SC --> S1[Scenario 1: baseline]
    SC --> S2[Scenario 2: demand surge]
    SC --> S3[Scenario 3: supplier delay]
    SC --> S4[Scenario 4: capacity loss]
    S1 --> OPT[Stochastic / Robust Optimization<br/>Choose decisions that perform well across scenarios]
    S2 --> OPT
    S3 --> OPT
    S4 --> OPT
    CON[Constraints: capacity, budget,<br/>service targets, policies] --> OPT
    OPT --> DEC[Recommended Plan<br/>with cost, service, and risk profile]
    DEC --> SIM[Simulation Check<br/>Evaluate plan against fresh samples]
    SIM --> HR[Human Review and Approval]
```

Common approaches:

| Approach | Idea | Trade-off |
| --- | --- | --- |
| Expected-value optimization | Optimize against average forecast | Simple; ignores risk and can be fragile |
| Scenario-based stochastic programming | Optimize expected cost across sampled scenarios, with first-stage and recourse decisions | Rich but computationally heavier |
| Chance constraints | Require constraints hold with high probability | Directly models service targets |
| Robust optimization | Optimize for the worst case within an uncertainty set | Conservative; controls tail risk |
| Simulation-optimization | Use simulation to evaluate candidate policies | Flexible; needs many runs |
| Model predictive control / rolling horizon | Re-solve regularly as new data arrives | Adapts; needs stable, fast solves |

#### Simulation and Digital Twins

A **digital twin** of a supply chain or plant combines data, process logic, and simulation to test decisions before applying them.

| Simulation Type | Use |
| --- | --- |
| Monte Carlo | Sample uncertainties (demand, yields, lead times) to estimate distributions of cost, service, and inventory |
| Discrete-event | Model queues, machines, and material flows to test scheduling and capacity changes |
| Agent-based | Model interacting actors (suppliers, customers, planners) and emergent behavior |
| System dynamics | Model feedback loops and delays (for example, the bullwhip effect) |

**Example: Monte Carlo evaluation of a safety stock policy (illustrative pseudocode)**

```plaintext
FOR run = 1 to N_RUNS:
    sample demand path from predicted demand distribution (with autocorrelation)
    sample lead times from supplier lead-time distribution
    simulate (s, Q) policy over horizon: receive orders, satisfy demand, record backorders
RECORD per run: fill rate, cycle service level, average inventory, ordering cost, stockout cost
REPORT: mean and percentile ranges of service and cost; compare candidate safety stock levels
CHOOSE: lowest-cost policy meeting service target with acceptable tail risk
```

#### Causal Inference: Predicting Versus Deciding

Prescription requires knowing the **effect of actions**, not just correlations. A model that predicts higher sales when prices are high (because promotions and seasonality coincide) may wrongly recommend raising prices. Techniques to address this:

| Technique | Purpose |
| --- | --- |
| Randomized experiments / A/B tests | Gold standard for measuring intervention effects |
| Difference-in-differences, synthetic control | Quasi-experimental estimation from observational data |
| Propensity scoring, matching, weighting | Adjust for confounding |
| Instrumental variables | Address unmeasured confounding when valid instruments exist |
| Uplift modeling | Predict the incremental effect of a treatment per entity |
| Structural or causal graph models | Encode assumptions about causal relationships |

The average treatment effect is:

$$\text{ATE} = \mathbb{E}\big[Y(1) - Y(0)\big]$$

where $Y(1)$ and $Y(0)$ are potential outcomes with and without the action. Because only one outcome is observed per unit, estimation relies on assumptions (for example, no unmeasured confounding) that should be stated and tested where possible.

---

### Architecture and MLOps for Predictive and Prescriptive Analytics

```mermaid
flowchart LR
    subgraph DATA[Data Layer]
        ERP[(ERP)]
        MES[(MES / IoT)]
        EXT[(External Data)]
        LKH[(Lakehouse / Warehouse<br/>Snapshots, History)]
    end
    subgraph FEAT[Feature Layer]
        FS[Feature Store<br/>Point-in-time correct,<br/>offline + online]
    end
    subgraph MODEL[Model Layer]
        TRN[Training Pipelines<br/>Backtesting, Tuning]
        REG[Model Registry<br/>Versions, Metadata, Approvals]
        SRV[Serving<br/>Batch and Real-time APIs]
        OPTS[Optimization and Simulation Services<br/>Solvers, Scenario Engines]
    end
    subgraph OPS[Operations Layer]
        MON[Monitoring<br/>Data drift, Model drift,<br/>Accuracy, Business KPIs]
        GOV[Governance<br/>Approvals, Explainability,<br/>Audit, Access]
    end
    subgraph USE[Consumption]
        PLW[Planner Worklists and Recommendations]
        ERPW[Governed Write-back to ERP<br/>Parameters, Orders, Schedules]
        BI[Dashboards and Alerts]
    end
    ERP --> LKH
    MES --> LKH
    EXT --> LKH
    LKH --> FS --> TRN --> REG --> SRV
    FS --> SRV
    SRV --> OPTS
    OPTS --> PLW
    OPTS --> ERPW
    SRV --> BI
    MON -.-> TRN
    MON -.-> SRV
    GOV -.-> REG
    GOV -.-> ERPW
    PLW -->|Accept / Override + reason| LKH
```

#### MLOps and DecisionOps Practices

| Practice | Description |
| --- | --- |
| Point-in-time feature engineering | Feature store reproduces what was known at each historical prediction time, preventing leakage |
| Reproducibility | Versioned code, data snapshots, configurations, and model artifacts |
| Automated retraining and backtesting | Scheduled or trigger-based retraining with gated promotion based on backtest and business metrics |
| Champion-challenger and shadow mode | Run new models alongside the incumbent without acting on them; compare before switching |
| Monitoring | Track data drift (input distributions), concept drift (relationship changes), prediction quality, calibration, latency, and downstream business outcomes |
| Model registry and approvals | Documented model cards, owners, intended use, limitations, and sign-off |
| Solver and optimization management | Versioned models, constraint sets, solver settings, and infeasibility handling; fallback to prior plan or rule-based logic |
| Human-in-the-loop | Recommendations presented with rationale, confidence, alternatives, and easy override capture |
| Feedback capture | Record accepts, overrides, and reasons; use them to improve models and rules |
| Cost and performance management | Right-size compute; batch where real-time is unnecessary |

**Drift monitoring example**: the Population Stability Index (PSI) compares a feature's current distribution to its training-time distribution across bins $i$:

$$\text{PSI} = \sum_{i} \left(p_i^{current} - p_i^{ref}\right)\ln\!\frac{p_i^{current}}{p_i^{ref}}$$

Conventional rules of thumb treat PSI below about 0.1 as stable and above about 0.25 as a significant shift, though such cutoffs are conventions to be tuned. Monitor forecast bias and tracking signal alongside input drift, since accuracy can degrade even when inputs look stable.

#### Integration with ERP and MRP

| Integration Pattern | Description | Considerations |
| --- | --- | --- |
| Advisory (decision support) | Recommendations displayed in planner worklists or dashboards; humans act in the ERP | Lowest risk; requires adoption effort and clear rationale |
| Semi-automated with approval | System proposes changes (parameters, orders, schedules); approver confirms; ERP posts through standard interfaces | Balances speed and control; supports audit trail |
| Automated within guardrails | System executes low-risk, high-volume decisions (for example, routine replenishment within limits) with exception routing | Requires strong testing, monitoring, and limits |
| Forecast injection | Predictive forecasts loaded into ERP planning as forecast values or consumption inputs | Version and label forecast sources; reconcile with S&OP consensus |
| Parameter feed | Predicted lead times, safety stocks, and lot sizes written to master data through governed mass-change | Effective dating, approvals, and rollback; segregation of duties |
| External planning engine | Advanced planning and optimization tool computes plans and returns them to ERP | Interface reliability, master data alignment, plan-to-execution consistency |
| Embedded ML services | ERP-native or extension-based machine learning services | Vendor capabilities and limits vary |

Write-back into transactional systems should follow change-control principles: authorization, approval, audit trail, effective dates, ability to roll back, and segregation of duties between model owners and those who approve master data changes. These controls link to the ERP security and continuous controls monitoring topics.

---

### Human Factors, Explainability, and Adoption

| Concern | Practice |
| --- | --- |
| Trust | Show why a recommendation was made (key drivers, comparison to current parameters), historical accuracy, and expected impact |
| Explainability | Use interpretable models where stakes and regulations demand; otherwise apply explanation methods such as feature attribution (with awareness of their limits) |
| Override design | Make overriding easy, require a brief reason, and analyze overrides to improve models; measure whether overrides add or destroy value (FVA) |
| Change management | Involve planners early; train on interpretation and uncertainty; align incentives so users are not penalized for following or overriding recommendations judiciously |
| Workload | Prioritize recommendations by value and urgency to avoid overwhelming users; suppress low-value alerts |
| Communication of uncertainty | Present ranges and scenarios, not false precision |
| Accountability | Define who owns decisions (humans remain accountable), who owns models, and who owns data |
| Skills | Build hybrid roles combining supply chain expertise and data science; maintain documentation and knowledge transfer |

**Forecast Value Added (FVA)** compares each step's accuracy to a naive baseline, exposing steps that add noise:

$$\text{FVA}_{step} = \text{Accuracy}_{step} - \text{Accuracy}_{previous\ step}$$

(for example, statistical forecast vs. naive, and consensus forecast vs. statistical). Positive FVA justifies the effort of a step; negative FVA suggests removing or redesigning it.

---

### Governance, Ethics, Risk, and Compliance

| Area | Considerations |
| --- | --- |
| Model risk management | Inventory of models, validation independent of developers, documented assumptions and limitations, periodic revalidation, and defined tolerance for error |
| Data governance | Data lineage, quality controls, access rights, retention; documented use of external and personal data |
| Privacy | Personal data in customer, employee, and driver data; minimization, purpose limitation, lawful basis, and applicable regulation (for example, GDPR-type rules) |
| Fairness and bias | Avoid unintended discrimination in credit, pricing, or workforce-related models; test across segments |
| Security | Protect models, features, and endpoints; guard against data poisoning, adversarial inputs, and leakage; secure secrets and access to write-back interfaces |
| Transparency and regulation | Emerging AI regulations and sector rules may require documentation, risk classification, human oversight, and logging; obligations vary by jurisdiction and use case |
| Auditability | Preserve inputs, model versions, and recommendations for each decision; support after-the-fact review |
| Safety and resilience | Fallback logic if models fail or data feeds break; kill switches; sanity limits (for example, caps on parameter changes per cycle) |
| Environmental cost | Consider the compute and energy footprint of large models |
| Intellectual property and vendor risk | Licensing of models and data; dependency on third-party services and solver vendors |

**Guardrail example (illustrative)**

```plaintext
Automated safety-stock update rule set:
  - Only items with >= 24 months of history and demand-pattern class Smooth/Erratic
  - Maximum change per cycle: +/- 25% of current safety stock
  - Require human approval if projected inventory value change exceeds 50,000 or item is Class A
  - Reject recommendation if forecast bias tracking signal is outside +/- 4
  - Log model version, inputs summary, expected service/cost impact, and approver
  - Auto-rollback if realized fill rate drops below target minus 2 points for 2 consecutive weeks
```

---

### Measuring Business Value

Model accuracy is a means, not the goal. Value should be measured through **business outcomes**, using controlled comparisons where possible.

| Use Case | Primary Business Metrics | Notes |
| --- | --- | --- |
| Demand forecasting | Forecast accuracy and bias, service level, inventory, expediting cost, obsolescence | Compare against baseline over the same period and segments |
| Safety stock / MRP parameters | Inventory value at constant service, fill rate at constant inventory, stockout events | Analyze trade-off curve (inventory vs. service) |
| Lead-time prediction | Schedule adherence, expedite frequency, supplier OTIF alignment | Effects show in planning stability |
| Predictive maintenance | Unplanned downtime, OEE availability, maintenance cost, spare parts inventory | Beware of false positives causing unnecessary maintenance |
| Optimized scheduling | Schedule adherence, changeover time, throughput, overtime | Measure at the constraint |
| Sourcing optimization | Total landed cost, supplier OTIF realized, concentration risk | Include risk-adjusted cost |
| Pricing optimization | Margin, volume, price realization | Need careful experimental design |

**Measurement designs**

| Design | Description |
| --- | --- |
| Pilot with control group | Apply recommendations to a subset (plants, SKUs, regions) and compare with matched controls |
| Phased rollout (stepped wedge) | Sequential introduction across units, enabling before/after and between-unit comparison |
| Backtesting and simulation | Replay history with the model's decisions using a validated simulator (useful before live use, with caution) |
| Shadow mode | Record what the model would have done and compare with actual outcomes |
| Cost-benefit tracking | Attribute benefits net of cost (data, compute, people, change effort) |

The **inventory-service trade-off curve** is a useful view: for each level of inventory investment, the achievable service level. A better forecast and better policy shifts the curve toward higher service at the same inventory, or lower inventory at the same service.

$$\text{Benefit}_{inventory} \approx \Delta I \times r_{carry}, \qquad \Delta I = I_{baseline} - I_{new}\ \text{(at equal service)}$$

where $r_{carry}$ is the annual inventory carrying cost rate; add one-time working capital release ($\Delta I$) and avoided stockout, expedite, and obsolescence costs. [Inference] Realized benefits usually fall below theoretical estimates because of data issues, adoption gaps, and interactions, so validate with pilots.

---

### Implementation Roadmap

```plaintext
Phase 1 - Frame the Opportunity (weeks 1-4)
  - Identify high-value decisions (where variability is costly and decisions are frequent)
  - Quantify baseline performance (forecast accuracy, service, inventory, downtime) and decision process
  - Define success metrics, owners, and constraints; assess data readiness

Phase 2 - Data and Foundations (weeks 3-12)
  - Establish snapshots and history (inventory, planning results, parameters, lead times)
  - Reconstruct demand where stockouts censored sales; clean master data
  - Stand up feature engineering, experiment tracking, and a model registry

Phase 3 - Predictive Baselines (weeks 8-16)
  - Build simple baselines (naive, smoothing) and stronger candidates; run rolling-origin backtests
  - Add probabilistic outputs; segment by demand pattern and ABC/XYZ
  - Evaluate business impact by simulation

Phase 4 - Prescriptive Layer (weeks 12-24)
  - Formulate decision models (safety stock, lot sizing, sourcing, scheduling) with constraints and costs
  - Validate with simulation; compare against current MRP logic and planner decisions
  - Design recommendation UX, approval workflow, and write-back with guardrails

Phase 5 - Pilot (weeks 20-36)
  - Run in shadow mode, then controlled pilot with matched control group
  - Capture accepts, overrides, and reasons; monitor drift and outcomes
  - Refine models, constraints, and explanations

Phase 6 - Scale and Sustain (ongoing)
  - Expand across plants and categories in waves; harden integration and monitoring
  - Establish model governance, retraining cadence, and periodic revalidation
  - Track benefits realization and retire underperforming models
```

**Program health indicators**

| Metric | Purpose |
| --- | --- |
| Forecast accuracy, bias, and FVA by segment | Predictive quality |
| Recommendation acceptance and override rates with reasons | Adoption and trust |
| Realized vs. expected benefit | Value realization |
| Model and data drift alerts, time to resolve | Operational health |
| Percentage of decisions covered by governed analytics | Scale |
| Solver solve time and infeasibility rate | Prescriptive reliability |
| Time from data availability to recommendation | Timeliness |
| Number of models with current validation and documented owner | Governance |

---

### Worked Example: Optimizing Safety Stock with Probabilistic Lead Times

**Situation (hypothetical)**: A manufacturer uses static planned delivery times and uniform safety stock rules. Shortages and excess inventory coexist: fast, reliable suppliers carry unnecessary buffers, while a few erratic suppliers cause repeated line stoppages.

**Predictive step**

1. Build a **lead-time model** per supplier-material-lane: use historical PO creation, confirmation, and receipt dates to estimate the distribution of actual lead time (quantiles, mean, standard deviation), including seasonality and order size effects. Ignore records with data errors (for example, receipts posted late).
2. Build a **probabilistic demand forecast** for each SKU-location with quantile outputs, using a global gradient-boosted model with intermittent-demand handling for slow movers.
3. Evaluate with rolling-origin backtests: weighted MAPE improved modestly, and (more importantly) quantile coverage and pinball loss show well-calibrated intervals for most classes.

**Prescriptive step**

1. For each item, simulate lead-time demand by sampling from the demand and lead-time distributions, producing an empirical distribution of demand during replenishment.
2. Choose the reorder point $s$ as the quantile that achieves the target cycle service level for the item's segment (for example, higher for Class A critical items), subject to a **budget constraint** on total inventory value. Solve the allocation of the budget across items to maximize expected fill rate (a knapsack-like problem with diminishing returns), giving more buffer where variability and criticality are high.
3. Generate recommended values for planned delivery time (a chosen lead-time percentile), safety stock, and reorder point, with expected service and inventory impacts per item.

**Governance and rollout**

1. Present recommendations to planners with drivers ("lead-time standard deviation is 3x the plant average for this supplier"), current vs. proposed values, and expected impact.
2. Route changes through the master-data change workflow with approvals, effective dates, caps on single-cycle change, and rollback capability.
3. Pilot in one plant with a matched control plant; monitor fill rate, inventory, expedites, and planner overrides for two quarters.

**Illustrative pilot results (hypothetical, to be validated)**

| Metric | Control Plant | Pilot Plant |
| --- | --- | --- |
| Inventory value change (12-week window) | +1.0% | -6.5% |
| Fill rate | 93.1% | 95.4% |
| Expedite events per month | 41 | 27 |
| Planner override rate | Not applicable | 18% (mostly for new suppliers with limited history) |

The example illustrates several typical lessons: the gain comes from **redistributing** buffers according to variability rather than uniformly increasing or decreasing them; override analysis reveals where models need more data (new suppliers, cold start); and benefits depend on clean history and disciplined governance of the parameter updates.

---

### Common Pitfalls

**Key Points**

- **Optimizing accuracy instead of decisions**: chasing marginal forecast accuracy improvements without linking to inventory, service, or cost outcomes, or ignoring that costs are asymmetric.
- **Point forecasts only**: ignoring uncertainty leads to fragile plans; use quantiles, scenarios, and calibrated intervals.
- **Training on censored demand**: treating sales history as demand when stockouts, allocations, or backorders distorted it, which biases forecasts low and perpetuates shortages.
- **Data leakage and improper validation**: random splits on time series, using features unavailable at prediction time, or evaluating only at one-step horizons, producing overly optimistic results.
- **No point-in-time history**: overwritten ERP data prevents faithful backtesting and drift analysis.
- **Ignoring constraints and feasibility**: recommendations that violate capacity, minimum order quantities, supplier contracts, or shelf life, eroding planner trust.
- **Confusing correlation with causation** in pricing, promotion, and intervention decisions.
- **Black-box deployment without explanation or override paths**, causing rejection or silent workarounds by users.
- **Unmanaged write-back**: pushing model outputs directly into master data or orders without approval, audit trail, limits, or rollback.
- **Neglecting model monitoring and retraining**: performance decays as suppliers, products, and demand patterns change.
- **Over-automation of high-stakes decisions** before models and controls are proven.
- **Solver fragility**: infeasible or unstable optimization models with no fallback, or overly sensitive to noisy inputs, causing "nervous" plans that change every run.
- **Ignoring plan stability**: frequent recommendation changes create MRP nervousness and execution chaos; add stability penalties and freeze rules.
- **Underestimating change management**: technically sound tools that planners do not trust or use; no incentives aligned to adoption.
- **Small-data overfitting**: complex models on sparse series without appropriate regularization, hierarchy borrowing, or simpler baselines.
- **Benefit claims without measurement**: no control group, no baselines, and attribution of unrelated improvements to analytics.
- **Poor data quality and master data errors** feeding both predictions and optimization (wrong BOMs, lead times, units of measure).
- **Governance gaps**: undocumented models, no owner, no validation, and unclear accountability for automated decisions.

---

### Conclusion

Predictive and prescriptive analytics extend ERP and MRP from planning against static averages to planning against uncertainty. Predictive models (demand, lead time, quality, failure, payment behavior) quantify what is likely to happen and how uncertain it is; prescriptive models (optimization, simulation, policy rules) convert those predictions into recommended decisions under real constraints and costs. Success depends on the whole chain: trustworthy, historized data (with demand properly reconstructed), honest validation through time-based backtesting, calibrated probabilistic outputs, prescriptive models that reflect true constraints and asymmetric costs, and governed integration back into ERP workflows with human oversight, guardrails, and feedback loops. Value must be demonstrated by business outcomes such as service, inventory, cost, and downtime through pilots and controlled comparisons, not by model accuracy alone. Model families, thresholds, and benefit figures in this material are illustrative; organizations should validate methods on their own data, start with strong baselines, scale incrementally, and maintain governance covering model risk, privacy, security, and accountability.

**Next Steps**

- Demand forecasting deep dive: exponential smoothing, ARIMA, gradient boosting, and global deep-learning models
- Intermittent demand methods and probabilistic forecasting (quantile regression, conformal prediction)
- Forecast evaluation, backtesting design, and Forecast Value Added analysis
- Safety stock, reorder point, and multi-echelon inventory optimization
- Optimization modeling: LP, MIP, and constraint programming for lot sizing and scheduling
- Stochastic and robust optimization; simulation and digital twins
- Predictive maintenance: survival analysis and condition-based policies
- Causal inference and uplift modeling for pricing and interventions
- MLOps and DecisionOps: feature stores, monitoring, and model governance
- Human-in-the-loop design and explainability for planner-facing recommendations

**Related Topics**

- Supply Chain and Manufacturing KPIs: OTIF, Inventory Turns, OEE, and Schedule Adherence
- Financial KPIs and Management Reporting
- Balanced Scorecard
- Data Warehousing and Data Lake Concepts
- Business Intelligence Tools and Embedded Analytics
- Fraud Detection and Continuous Controls Monitoring
- Business Continuity and Cyber Resilience
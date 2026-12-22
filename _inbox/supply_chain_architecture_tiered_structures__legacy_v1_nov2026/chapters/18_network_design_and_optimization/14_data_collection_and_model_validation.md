## Data Collection and Model Validation


Network design models are only as credible as the data that feed them and the evidence that they reproduce reality. A facility location or multi-echelon flow model can be mathematically elegant and still recommend a poor network if demand is mis-stated, freight rates are wrong, or the baseline never matched the company's actual costs. This reference covers the full path from raw data to a defensible model: data requirements, collection across supply tiers, aggregation, cleansing, parameter estimation, verification and validation methods, sensitivity and scenario testing, solution-level checks, metrics, and a worked, executed example.

---

### Role in Network Design

**Context refresher.** A tiered supply chain network consists of echelons (Tier-3 and Tier-2 suppliers, Tier-1 suppliers, plants, distribution centers, customers). Network design models decide which nodes to open or use, how large they should be, and how material should flow between them, typically by minimizing total landed cost subject to capacity and service constraints.

Two activities determine whether such a model can be trusted:

- **Data collection:** assembling, cleansing and structuring the inputs (demand, costs, capacities, lead times, geography, tier relationships).
- **Model validation:** gathering evidence that the model, its parameters and its outputs are accurate enough for the decision it supports.

**Key Points**

- Data preparation is commonly the most time-consuming phase of a network design project, and its errors propagate directly into the recommended design.
- Validation is an evidence-gathering process with an explicit purpose and tolerance, not a single test performed at the end.
- A model should reproduce the *as-is* network (the baseline) within agreed tolerances before it is allowed to propose changes.

---

### Data Requirements Taxonomy

| Category | Typical elements | Typical sources | Granularity considerations |
| --- | --- | --- | --- |
| Network master data | Nodes (suppliers by tier, plants, DCs, customers), lanes, modes, node type, status | ERP, supplier master, TMS, WMS | Unique IDs, consistent hierarchies |
| Demand | Orders, shipments, forecasts, seasonality, new-market assumptions | ERP, order management, demand planning, CRM | Customer or zone by product family by period |
| Supply and capacity | Plant and supplier capacity, minimum order quantities, yields, shift patterns | MES, supplier surveys, procurement | Per node, per period, per product group |
| Bill of materials (BOM) | Item structure, quantities per parent, scrap and yield factors | ERP/PLM | Multi-level, effective-dated |
| Transportation | Rate tables, tariffs, fuel surcharges, accessorials, transit times, mode options | TMS, carrier contracts, freight invoices | Lane by mode by weight break |
| Facility costs | Fixed (lease, management), variable (labor, handling, utilities), opening or closing costs | Finance, facility managers, real-estate quotes | Per facility, per throughput tier |
| Inventory | Stock levels, safety stock, turns, holding cost, obsolescence | WMS, ERP, finance | Node by SKU family |
| Service | Lead-time targets, delivery windows, fill-rate targets | Customer contracts, SLAs | Customer segment |
| Geography | Coordinates, road distances, transit times, border and customs data | Geocoding, routing engines, customs records | Address or postal level |
| Risk and sustainability | Disruption history, supplier financial health, emission factors | Risk platforms, audits, public datasets | Node and lane |

#### Multi-tier visibility

Sub-tier data are usually the weakest link: contracts and systems typically stop at Tier-1. Common approaches to build visibility include:

- **BOM explosion**, which propagates requirements upstream. If $\mathbf{r}^{(t)}$ is the vector of requirements at tier $t$ and $\mathbf{B}_t$ is the matrix whose entry $B_t[i,j]$ gives the quantity of upstream item $i$ needed per unit of downstream item $j$ (adjusted for yield and scrap), then:

$$\mathbf{r}^{(t+1)} = \mathbf{B}_t\,\mathbf{r}^{(t)}$$

- **Spend and purchase-order analysis** to infer which suppliers provide which inputs.
- **Supplier surveys and questionnaires** for locations, capacities and sub-supplier names.
- **Customs and bill-of-lading records** for cross-border flows.
- **Third-party mapping and risk platforms** for sub-tier relationships.
- **Confidence scoring:** tag each upstream data point as *reported*, *verified* or *estimated*, so that later sensitivity analysis can concentrate on low-confidence inputs.

---

### Data Collection Process

1. **Define scope and decisions.** Which decisions (location, capacity, sourcing, mode) will the model support? This determines the required granularity and the data to prioritize.
2. **Choose the baseline period.** Typically 12 months of history to capture seasonality; adjust for one-off events (strikes, pandemic effects, promotions) and document each adjustment.
3. **Issue structured data requests.** Provide templates with field definitions, units, currency and period conventions.
4. **Extract and reconcile.** Pull data from source systems and reconcile to control totals (for example, total shipped volume versus ERP sales volume).
5. **Map tiers and relationships.** Link suppliers to parts and plants through BOMs and purchase data.
6. **Cleanse, aggregate and estimate parameters.** Described in the following sections.
7. **Freeze and version.** Store a dated, versioned dataset with a data dictionary and an assumptions log.

#### Example data template (illustrative schema)

| Table | Key fields |
| --- | --- |
| Nodes | node_id, name, type, tier, latitude, longitude, capacity, capacity_unit, fixed_cost, variable_cost, status |
| Lanes | origin_id, dest_id, mode, distance_km, transit_days, rate_basis, rate_value, min_charge |
| Demand | customer_id, product_family, period, quantity, unit, source (actual or forecast) |
| BOM | parent_item, child_item, qty_per, yield_factor, effective_from, effective_to |
| Parameters | parameter_name, value, unit, source, confidence, date_collected |

---

### Aggregation and Granularity

Raw data are far more detailed than a tractable model needs. Aggregation reduces model size but introduces error.

- **Customer aggregation:** group customers into zones (for example, by postal-code prefix), locating each zone at a demand-weighted centroid. Zone-centroid distances generally under-represent true distances, which is one source of aggregation bias.
- **Product aggregation:** group SKUs into families with similar weight, cube, handling and temperature requirements.
- **Time aggregation:** use annual or monthly buckets for strategic design, with peak-period checks.

A direct way to quantify the loss from aggregation is to take the design $x^{agg}$ that is optimal for the aggregated model, evaluate it on the full-detail data, and compare with the design $x^{full}$ optimal for the full-detail model:

$$\text{AE}=\frac{z^{full}(x^{agg})-z^{full}(x^{full})}{z^{full}(x^{full})}\ge 0$$

Where the full-detail model cannot be solved, a high-detail evaluation of the aggregated solution (a re-costing, not a re-optimization) gives a practical estimate. [Inference: the acceptable AE depends on how close the competing designs are in cost; designs separated by small margins demand finer aggregation.]

#### Estimating distances and transport costs

Great-circle distance between two coordinates (haversine):

$$d_{gc}=2R\arcsin\sqrt{\sin^2\!\frac{\Delta\varphi}{2}+\cos\varphi_1\cos\varphi_2\,\sin^2\!\frac{\Delta\lambda}{2}},\qquad R\approx 6371\ \text{km}$$

Road distance is then often approximated as $d_{road}\approx\phi\,d_{gc}$, where the circuity factor $\phi$ is commonly cited in the range of about 1.2 to 1.4. The value depends on region and road network, so a routing engine should be used for the final model where practical.

When contracted rates are unavailable for every lane, fit a cost function to historical freight invoices, for example:

$$\text{cost}=a+b\,(d\cdot w)$$

with fixed charge $a$, rate $b$, distance $d$ and weight $w$. The least-squares estimate is:

$$\hat{\boldsymbol\beta}=(\mathbf X^\top\mathbf X)^{-1}\mathbf X^\top\mathbf y$$

Real freight rates are often piecewise (weight breaks, minimum charges, distance bands, less-than-truckload versus truckload), so piecewise or multi-segment regressions are frequently needed.

---

### Data Quality Dimensions and Cleansing

| Dimension | Question | Example check |
| --- | --- | --- |
| Completeness | Are required values present? | Share of shipments with missing weight |
| Accuracy | Do values reflect reality? | Compare sample against invoices |
| Consistency | Do sources agree? | ERP volume versus TMS volume |
| Validity | Do values satisfy rules? | Cost greater than zero; coordinates within valid ranges |
| Uniqueness | Are there duplicates? | Duplicate shipment IDs |
| Timeliness | Are data current for the baseline period? | Effective dates of rate tables |
| Integrity | Do relationships hold? | Every lane references an existing node |

#### Control-total reconciliation

$$\left|\frac{\sum_i q_i^{\text{TMS}}-\sum_i q_i^{\text{ERP}}}{\sum_i q_i^{\text{ERP}}}\right|\le\tau$$

where $\tau$ is a tolerance agreed at project start.

#### Outlier detection

- **IQR rule:** flag values outside $[Q_1-1.5\,\text{IQR},\;Q_3+1.5\,\text{IQR}]$.
- **Modified z-score** based on the median absolute deviation (MAD), which is robust to the outliers it seeks to detect:

$$M_i=\frac{0.6745\,(x_i-\tilde{x})}{\text{MAD}},\qquad \text{MAD}=\text{median}\,|x_i-\tilde{x}|$$

Values with $|M_i|>3.5$ are commonly flagged as potential outliers. For right-skewed quantities such as shipment weights, apply the test on a log scale; otherwise legitimate large shipments are over-flagged.

**Flagging is not deleting.** A flagged value may be an error (unit mix-up) or a legitimate extreme (a real bulk order). Review before exclusion, and record every exclusion in the assumptions log.

#### Missing-value handling

- Imputation by lane, product-family or period medians for low-impact fields.
- Regression or seasonal imputation for demand series.
- Exclusion when missing data are systematically related to the outcome (for example, missing costs for the most expensive lanes).
- Never impute silently: record the share of imputed values per field.

#### Demand-specific cautions

- **Shipments are not demand.** Historical shipments are censored by stockouts and allocation decisions. Where possible, reconstruct unconstrained demand from orders.
- **Variability matters.** Capture the coefficient of variation $CV=\sigma/\mu$ per customer or zone, since variability drives safety stock and pooling benefits.
- **Distribution fitting.** If stochastic models are used, fit candidate distributions and check fit with a goodness-of-fit statistic such as the Kolmogorov-Smirnov distance $D=\sup_x|F_n(x)-F(x)|$ or the Anderson-Darling test.
- **Future demand.** Separate baseline demand from growth, new-market and cannibalization assumptions, and document each scenario's origin.

#### Sample size for estimating a mean

To estimate average demand (or any mean) within margin $E$ at a given confidence, with standard deviation $\sigma$ (known or estimated):

$$n\ge\left(\frac{z_{1-\alpha/2}\,\sigma}{E}\right)^2$$

#### Governance

- **Data dictionary:** field names, units, currency, definitions.
- **Lineage:** record where every value came from and what transformations were applied.
- **Versioning:** snapshot datasets so that results are reproducible.
- **Confidentiality:** customer and supplier data frequently require anonymization, data-sharing agreements and access controls.

```mermaid
flowchart TD
    A["Define scope, baseline period, and KPIs"] --> B["Data request and source mapping"]
    B --> C["Extract from ERP, TMS, WMS, procurement, external sources"]
    C --> D["Tier mapping and supplier visibility"]
    D --> E["Cleanse and reconcile to control totals"]
    E --> F["Aggregate customers, products, and time"]
    F --> G["Estimate parameters: demand, cost, lead time"]
    G --> H["Build as-is baseline model"]
    H --> I{"Baseline within tolerance?"}
    I -- "No" --> J["Diagnose data, assumptions, model logic"]
    J --> E
    I -- "Yes" --> K["Sensitivity, scenario, and stress tests"]
    K --> L["Solution validation and simulation check"]
    L --> M["Stakeholder sign-off and documentation"]
```

---

### Verification, Validation and Calibration

These three terms are often conflated:

- **Verification:** "Is the model built right?" It checks that the implementation matches the intended formulation (no coding or data-mapping errors).
- **Validation:** "Is it the right model?" It checks that the model is an adequate representation of the real system for its intended purpose.
- **Calibration:** adjusting parameters so that model outputs match observed behavior within tolerance. Calibration must use different data from final validation, otherwise validation is circular.

A widely used framework from the simulation literature (Sargent) separates *conceptual model validity*, *data validity*, *computerized-model verification* and *operational validity*. The same structure maps well to optimization-based network design.

| Level | Question | Typical evidence |
| --- | --- | --- |
| Conceptual validity | Are the model's structure and assumptions appropriate for the decision? | Expert review, assumption log, process walkthrough |
| Data validity | Are inputs adequate and correctly processed? | Quality profile, reconciliation, source sampling |
| Verification | Does the code or formulation do what is intended? | Unit tests, flow-balance checks, independent recalculation |
| Operational validity | Do outputs match reality and behave sensibly? | Baseline replication, hold-out tests, extreme-condition tests |
| Solution validity | Is the reported solution optimal, feasible and stable? | Solver gap, feasibility re-check, stability under perturbation |

---

### Validation Techniques

#### 1. Face validity and expert review

Present the model structure, assumptions and early outputs to people who know the operation (logistics, procurement, planning). Ask whether flows, costs and sourcing patterns look plausible and whether any known constraint is missing (for example, a contractual restriction, a regulatory limit, a union agreement).

#### 2. Baseline replication (backtesting)

Fix the as-is configuration (current facilities, current sourcing shares or rules) and run the model with historical demand. Compare with actuals on:

- Total cost and each cost component (transportation, warehousing, production, inventory).
- Flow by lane and by facility throughput.
- Service metrics (lead times, fill rates).

Only after the baseline matches within tolerance should the model be permitted to optimize. If an unconstrained optimization is run first, differences from reality conflate model error with genuine improvement opportunity.

#### 3. Hold-out and temporal validation

Estimate parameters on one period and test on a later one. For time-ordered data, use **rolling-origin (time-series) cross-validation** rather than random k-fold splits, which leak future information into training.

#### 4. Extreme-condition and logic tests

Check that behavior is sensible under controlled extremes:

- Demand to zero: costs and flows should drop appropriately.
- Demand doubled: capacity constraints bind, and shortage or expansion behavior is as expected.
- Transport cost to zero: facilities should consolidate, since there is no distance penalty.
- Fixed costs to zero: more facilities should open, driven by service and transport savings.
- A node's capacity set very low: flows should reroute.

#### 5. Verification tests (internal consistency)

- **Flow conservation:** inflow equals outflow plus inventory change at every node.
- **Capacity:** no node exceeds its capacity.
- **Demand satisfaction:** demand met or shortage explicitly reported.
- **Independent recomputation:** recompute total cost from the flow output in a separate script or spreadsheet; the result should match the model's objective value to numerical precision.
- **Unit tests:** small hand-solvable instances with known optimal answers.

#### 6. Sensitivity analysis

*One-at-a-time (OAT):* vary a parameter $p$ by a set percentage and observe the objective $z$. The elasticity is approximately:

$$E_p\approx\frac{\Delta z/z}{\Delta p/p}$$

Results are commonly shown as a *tornado chart*, ranking parameters by impact. Also examine **design sensitivity**: does the *set of open facilities* change, not just the cost?

*Global methods* (Morris screening, Sobol indices) vary parameters jointly and capture interactions. The first-order Sobol index of input $X_i$ on output $Y$ is:

$$S_i=\frac{\text{Var}\big(\mathbb{E}[Y\mid X_i]\big)}{\text{Var}(Y)}$$

*Break-even analysis:* find the parameter value at which the preferred design changes (for example, the fuel price at which a different DC configuration becomes cheaper).

#### 7. Scenario and stress testing

Evaluate the candidate design under disruptions and extremes: demand surge or collapse, port closure, supplier failure, fuel-price spike, tariff change. For a design $x$ under scenario $s$, the **regret** is:

$$\text{Regret}_s(x)=z_s(x)-z_s(x_s^{*})$$

where $x_s^{*}$ is the scenario-optimal design. Minimizing maximum regret across scenarios is one criterion for robust choice.

#### 8. Simulation validation of the optimized design

Optimization models typically use static, steady-state, expected-value inputs. A discrete-event or Monte Carlo simulation of the chosen network tests dynamic behavior (inventory dynamics, queueing, lead-time variability, service levels). With $n$ independent replications, the confidence interval on a KPI mean is:

$$\bar{x}\pm t_{n-1,\,1-\alpha/2}\,\frac{s}{\sqrt{n}}$$

The replications needed to reach half-width $\varepsilon$ are approximately $n\ge\left(\dfrac{t\,s}{\varepsilon}\right)^2$ (solved iteratively since $t$ depends on $n$). Using **common random numbers** across competing designs reduces the variance of the differences.

#### 9. Solution-level validation

- **Solver status and gap:** report optimality gap, bounds and solver status. For heuristic solutions, report the gap to the best available lower bound.
- **Feasibility re-check:** verify every constraint independently of the solver.
- **Alternative optima:** check whether materially different designs have nearly identical cost; the choice among them may be driven by non-modeled criteria.
- **Stability:** perturb parameters slightly and verify the design does not flip erratically.

---

### Validation Metrics

Let $A_i$ be actual values and $F_i$ model values over $n$ observations.

$$\text{Bias}\,(\%)=\frac{\sum_i (F_i-A_i)}{\sum_i A_i}\times 100$$



$$\text{WAPE}\,(\%)=\frac{\sum_i |A_i-F_i|}{\sum_i |A_i|}\times 100$$



$$\text{RMSE}=\sqrt{\frac{1}{n}\sum_i (A_i-F_i)^2}$$



$$\text{MAPE}\,(\%)=\frac{100}{n}\sum_i\left|\frac{A_i-F_i}{A_i}\right|$$



$$R^2=1-\frac{\sum_i (A_i-F_i)^2}{\sum_i (A_i-\bar{A})^2}$$

| Metric | Strength | Caution |
| --- | --- | --- |
| Bias | Reveals systematic over- or under-estimation | Errors of opposite sign cancel |
| WAPE | Robust when some actuals are small or zero | Dominated by high-volume items |
| MAPE | Intuitive | Undefined or unstable when $A_i$ is near zero |
| RMSE | Penalizes large errors; same units as data | Scale-dependent |
| $R^2$ | Shows explained variance | High $R^2$ does not imply low bias or good decisions |

#### Acceptance criteria

Agree on tolerances with stakeholders *before* testing. Typical practice sets tolerances by importance: tighter for total cost and major lanes, looser for small lanes. [Inference: total-cost tolerances in the low single-digit percent range are commonly targeted in practice, but appropriate thresholds depend on data quality, the size of the improvement being sought and the decision's risk.] A model that is 3% off in total cost cannot reliably detect a 1% improvement opportunity.

**Granularity matters.** Accuracy at an aggregated level can mask larger errors at the level where decisions are made. Validate at (or close to) the lane and facility level.

---

### Baseline Validation Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 850 310" width="850" height="310" role="img" aria-label="Baseline validation loop for network design models (svg_diagram)">
<title>Baseline Validation Loop for Network Design Models (svg_diagram)</title>
<rect x="0" y="0" width="850" height="310" fill="#ffffff" stroke="#9ca3af" />
<text x="425" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Baseline Validation Loop for Network Design Models (svg_diagram)</text>
<rect x="20" y="85" width="140" height="60" rx="8" fill="#e5e7eb" stroke="#374151" />
<text x="90" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Data Collection</text>
<text x="90" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">ERP, TMS, WMS, surveys</text>
<rect x="195" y="85" width="140" height="60" rx="8" fill="#dbeafe" stroke="#374151" />
<text x="265" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Cleanse and Reconcile</text>
<text x="265" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Quality checks, totals</text>
<rect x="370" y="85" width="140" height="60" rx="8" fill="#dcfce7" stroke="#374151" />
<text x="440" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Baseline Model</text>
<text x="440" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Replicate as-is network</text>
<rect x="545" y="85" width="140" height="60" rx="8" fill="#fef3c7" stroke="#374151" />
<text x="615" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Compare to Actuals</text>
<text x="615" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">WAPE, bias, cost error</text>
<polygon points="765,75 830,115 765,155 700,115" fill="#fce7f3" stroke="#374151" />
<text x="765" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Within</text>
<text x="765" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">tolerance?</text>
<rect x="700" y="225" width="130" height="55" rx="8" fill="#dcfce7" stroke="#374151" />
<text x="765" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Approve Baseline</text>
<text x="765" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Allow optimization</text>
<rect x="500" y="225" width="150" height="55" rx="8" fill="#dbeafe" stroke="#374151" />
<text x="575" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Scenario Analysis</text>
<text x="575" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Sensitivity, stress tests</text>
<line x1="160" y1="115" x2="193" y2="115" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="335" y1="115" x2="368" y2="115" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="510" y1="115" x2="543" y2="115" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="685" y1="115" x2="698" y2="115" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="765" y1="155" x2="765" y2="223" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="700" y1="252" x2="652" y2="252" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<polyline points="765,75 765,58 265,58 265,83" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="515" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">No: diagnose data, assumptions, model logic</text>
<text x="776" y="195" font-family="Arial, sans-serif" font-size="11" fill="#111827">Yes</text>
</svg>

---

### Worked Example: Data Validation and Baseline Replication in Python

The script below generates a synthetic shipment history for a 3-DC, 8-zone as-is network, deliberately injects common defects (duplicates, missing weights, a unit error, invalid costs), profiles and cleanses the data, calibrates a freight cost model on months 1 to 9, validates it on a hold-out period (months 10 to 12), replicates the baseline at lane level, and runs a one-at-a-time sensitivity test.

**Example**

```python
import numpy as np
import pandas as pd

rng = np.random.default_rng(42)

# ---------- 1. Synthetic shipment history for an as-is network ----------
dcs = ["DC_A", "DC_B", "DC_C"]
zones = [f"Z{i}" for i in range(1, 9)]
dist = {(d, z): rng.uniform(50, 900) for d in dcs for z in zones}  # km

rows = []
for i in range(600):
    d = rng.choice(dcs, p=[0.5, 0.3, 0.2])
    z = rng.choice(zones)
    w = rng.gamma(shape=4, scale=250)                 # kg
    km = dist[(d, z)]
    cost = 40 + 0.0006 * km * w + rng.normal(0, 15)   # "true" freight cost
    month = int(rng.integers(1, 13))
    rows.append((i, d, z, month, km, w, cost))
df = pd.DataFrame(rows, columns=["ship_id", "dc", "zone", "month", "km", "kg", "cost"])

# ---------- 2. Inject typical data-quality defects ----------
dups = df.sample(15, random_state=1)
df = pd.concat([df, dups], ignore_index=True)                       # duplicates
df.loc[df.sample(20, random_state=2).index, "kg"] = np.nan          # missing weights
df.loc[df.sample(5, random_state=3).index, "kg"] *= 1000            # unit error (g vs kg)
df.loc[df.sample(3, random_state=4).index, "cost"] = -abs(df["cost"])  # invalid costs

# ---------- 3. Data-quality profile ----------
print("=== DATA QUALITY PROFILE (raw) ===")
print(f"Records                : {len(df)}")
print(f"Duplicate shipment IDs : {df.duplicated('ship_id').sum()}")
print(f"Missing kg             : {df['kg'].isna().sum()} ({100*df['kg'].isna().mean():.1f}%)")
print(f"Non-positive cost      : {(df['cost'] <= 0).sum()}")

# ---------- 4. Cleansing ----------
clean = df.drop_duplicates("ship_id").copy()
clean = clean[clean["cost"] > 0].copy()
lane_median = clean.groupby(["dc", "zone"])["kg"].transform("median")
n_imputed = clean["kg"].isna().sum()
clean["kg"] = clean["kg"].fillna(lane_median)

# Outlier screen: modified z-score on log(kg) (robust to skew)
lw = np.log(clean["kg"])
med = lw.median()
mad = (lw - med).abs().median()
clean["mz"] = 0.6745 * (lw - med) / mad
outliers = clean[clean["mz"].abs() > 3.5]
clean = clean[clean["mz"].abs() <= 3.5].copy()
print("\n=== CLEANSING ACTIONS ===")
print(f"Duplicates removed     : {len(df) - len(df.drop_duplicates('ship_id'))}")
print(f"Weights imputed        : {n_imputed} (lane median)")
print(f"Outliers excluded      : {len(outliers)} (|modified z| > 3.5 on log kg)")
print(f"Records retained       : {len(clean)}")

# ---------- 5. Calibrate freight cost model with temporal hold-out ----------
train = clean[clean["month"] <= 9]
test = clean[clean["month"] > 9]

def design(frame):
    return np.column_stack([np.ones(len(frame)), (frame["km"] * frame["kg"]).to_numpy()])

beta, *_ = np.linalg.lstsq(design(train), train["cost"].to_numpy(), rcond=None)
print("\n=== COST MODEL: cost = a + b * (km * kg) ===")
print(f"Estimated a = {beta[0]:.2f}, b = {beta[1]:.6f}  (true a = 40, b = 0.000600)")

def metrics(actual, pred):
    actual, pred = np.asarray(actual), np.asarray(pred)
    wape = np.abs(actual - pred).sum() / np.abs(actual).sum() * 100
    bias = (pred - actual).sum() / actual.sum() * 100
    rmse = np.sqrt(np.mean((actual - pred) ** 2))
    ss_res = ((actual - pred) ** 2).sum()
    ss_tot = ((actual - actual.mean()) ** 2).sum()
    return wape, bias, rmse, 1 - ss_res / ss_tot

pred_test = design(test) @ beta
w_, b_, r_, r2 = metrics(test["cost"], pred_test)
print("\n=== HOLD-OUT VALIDATION (months 10-12, shipment level) ===")
print(f"n = {len(test)} | WAPE = {w_:.2f}% | Bias = {b_:+.2f}% | RMSE = {r_:.2f} | R2 = {r2:.3f}")

# ---------- 6. Baseline replication at lane level ----------
lane = test.assign(pred=pred_test).groupby(["dc", "zone"]).agg(actual=("cost", "sum"), model=("pred", "sum"))
lw_, lb_, _, _ = metrics(lane["actual"], lane["model"])
tot_err = (lane["model"].sum() - lane["actual"].sum()) / lane["actual"].sum() * 100
print("\n=== BASELINE REPLICATION (lane level, hold-out period) ===")
print(f"Lanes = {len(lane)} | Lane WAPE = {lw_:.2f}% | Lane bias = {lb_:+.2f}%")
print(f"Total cost: actual = {lane['actual'].sum():,.0f} | model = {lane['model'].sum():,.0f} | error = {tot_err:+.2f}%")

# ---------- 7. One-at-a-time sensitivity (+/-10%) on total predicted cost ----------
base_total = lane["model"].sum()
X = design(test)
def total(a, b, demand_mult=1.0):
    x = X.copy()
    x[:, 1] *= demand_mult
    return float((a + b * x[:, 1]).sum())

print("\n=== SENSITIVITY OF TOTAL COST (+/-10%) ===")
for name, f in [("fixed charge a", lambda m: total(beta[0] * m, beta[1])),
                ("rate b", lambda m: total(beta[0], beta[1] * m)),
                ("demand (kg)", lambda m: total(beta[0], beta[1], m))]:
    lo, hi = f(0.9), f(1.1)
    elast = ((hi - lo) / base_total) / 0.2
    print(f"{name:15s}: -10% -> {100*(lo-base_total)/base_total:+6.2f}% | +10% -> {100*(hi-base_total)/base_total:+6.2f}% | elasticity ~ {elast:.2f}")
```

**Output**

```text
=== DATA QUALITY PROFILE (raw) ===
Records                : 615
Duplicate shipment IDs : 15
Missing kg             : 20 (3.3%)
Non-positive cost      : 3

=== CLEANSING ACTIONS ===
Duplicates removed     : 15
Weights imputed        : 19 (lane median)
Outliers excluded      : 8 (|modified z| > 3.5 on log kg)
Records retained       : 589

=== COST MODEL: cost = a + b * (km * kg) ===
Estimated a = 37.80, b = 0.000601  (true a = 40, b = 0.000600)

=== HOLD-OUT VALIDATION (months 10-12, shipment level) ===
n = 165 | WAPE = 3.87% | Bias = -0.30% | RMSE = 29.43 | R2 = 0.985

=== BASELINE REPLICATION (lane level, hold-out period) ===
Lanes = 24 | Lane WAPE = 2.03% | Lane bias = -0.30%
Total cost: actual = 66,447 | model = 66,249 | error = -0.30%

=== SENSITIVITY OF TOTAL COST (+/-10%) ===
fixed charge a : -10% ->  -0.94% | +10% ->  +0.94% | elasticity ~ 0.09
rate b         : -10% ->  -9.06% | +10% ->  +9.06% | elasticity ~ 0.91
demand (kg)    : -10% ->  -9.06% | +10% ->  +9.06% | elasticity ~ 0.91
```

**Interpretation**

- **Defect handling.** All 15 duplicates and 3 invalid costs were removed. Only 19 of the 20 missing weights were imputed because one missing-weight record had already been removed as a duplicate or invalid-cost row.
- **Outlier screen needs review.** Eight records were excluded although only five unit errors were injected, meaning the screen also flagged a few legitimate extreme weights. In practice, flagged records should be reviewed (or winsorized) rather than deleted automatically.
- **Hold-out versus lane-level accuracy.** Shipment-level WAPE is 3.87%, while lane-level WAPE is 2.03%. Errors partially cancel when aggregated, so the aggregated figure is more flattering. Validate at the granularity at which decisions are made.
- **Sensitivity.** Total cost is nearly proportional to the rate $b$ and to shipped weight (elasticity about 0.91), and nearly insensitive to the fixed charge $a$ (about 0.09). This tells the project team to prioritize accuracy of rate and volume data over per-shipment fixed charges.
- **Caveats.** The synthetic data were generated from the same functional form as the fitted model, so the fit is optimistic compared with real data, where model misspecification, regional rate differences and contract changes also contribute. Exact numbers vary with the random seed, the injected defects and the thresholds chosen, and acceptance tolerances are project-specific.

---

### Documentation and Sign-Off

A model validation report typically includes:

- **Purpose and scope:** the decisions the model supports and its limits of applicability.
- **Data sources and lineage:** systems, extraction dates, transformations.
- **Data quality profile and cleansing log:** counts of removed, imputed and flagged records, with rationale.
- **Assumptions register:** each assumption, its owner, source and sensitivity.
- **Verification evidence:** unit-test results, independent recalculation.
- **Baseline replication results:** against the agreed tolerances.
- **Sensitivity, scenario and stress-test results:** including design stability.
- **Known limitations and residual risks.**
- **Approvals:** sign-off by data owners and business stakeholders.

---

### Common Pitfalls

- **Validating on calibration data:** results look excellent but say nothing about predictive ability. Hold out a distinct period or subset.
- **Optimizing before the baseline matches:** model error is mistaken for savings potential.
- **Over-aggregating customers or products:** hides lane-level behavior and distorts distances.
- **Treating shipments as demand:** ignores stockouts, allocation and backorders.
- **Silent imputation and exclusion:** destroys auditability; always log.
- **Single-point parameter values:** treating uncertain inputs as exact; carry ranges into sensitivity analysis.
- **Ignoring sub-tier data gaps:** upstream tiers are often estimated, so flag their confidence and test sensitivity to them.
- **Reporting only $R^2$:** a high $R^2$ can coexist with systematic bias or poor performance on the lanes that matter.
- **Static validation of a dynamic system:** a design that is optimal in expected-value terms may fail on service when variability is present; check with simulation.
- **No stakeholder involvement:** credibility depends on the people who run the network recognizing the baseline.

**Conclusion**

Reliable network design rests on two linked disciplines. Data collection turns scattered, inconsistent operational records into a documented, reconciled, tier-aware dataset with quantified uncertainty. Model validation then demonstrates, through baseline replication, hold-out testing, extreme-condition checks, sensitivity and scenario analysis, and solution-level verification, that the model reproduces the current network and responds sensibly to change. Setting tolerances in advance, validating at decision-level granularity, documenting every assumption and testing design stability turn an optimization output into a recommendation that stakeholders can trust.

**Related Topics**

- Heuristics and metaheuristics for large-scale network design
- Scenario planning and stochastic or robust network optimization
- Demand forecasting and forecast-error measurement
- Total landed cost modeling and cost-to-serve analysis
- Discrete-event simulation of supply chain networks
- Multi-tier supply chain mapping and sub-tier visibility
- Data governance, master data management and supplier data sharing
- Global sensitivity analysis (Morris, Sobol) for network models
- Digital twins and continuous model recalibration
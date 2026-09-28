## Demand Planning Modules

### Overview

Demand Planning modules generate forecasts of future customer demand that drive downstream supply planning, production scheduling, and procurement decisions. They sit at the top of the planning cascade within an APS/SCP suite, converting historical and market signals into a statistically and collaboratively validated forecast.

**Key Points**

- Demand planning output is a *forecast*, not a commitment — it feeds supply planning, which then determines feasibility
- Forecast accuracy is measured continuously and feeds back into model selection and process improvement
- Modern demand planning blends statistical forecasting, collaborative override, and increasingly, ML-based demand sensing

### Core Architecture Components

#### 1. Historical Data Repository

Stores cleansed time-series demand history at the lowest planning level (typically SKU-location-day or SKU-location-week).

- **Data Cleansing**: removing one-time events, promotions, and outliers before they distort baseline history
- **Demand vs. Shipment History**: true demand (orders placed, including lost sales) differs from shipment history (constrained by supply); using shipment history as a proxy understates true demand during shortages

#### 2. Statistical Forecasting Engine

Applies quantitative models to historical data to generate a baseline forecast.

| Model | Best Suited For |
| --- | --- |
| Moving Average | Stable, low-variability demand |
| Exponential Smoothing (Simple/Holt/Holt-Winters) | Trend and seasonality patterns |
| ARIMA | Complex autocorrelated time series |
| Croston's Method | Intermittent/lumpy demand (spare parts) |
| Causal/Regression Models | Demand driven by external factors (price, promotions, weather) |
| ML-based (Gradient Boosting, Neural Nets) | Large datasets with many demand drivers |

**Example**

Holt-Winters triple exponential smoothing (additive seasonality) is defined by three recursive components:

$$L_t = \alpha (D_t - S_{t-p}) + (1-\alpha)(L_{t-1} + T_{t-1})$$



$$T_t = \beta (L_t - L_{t-1}) + (1-\beta) T_{t-1}$$



$$S_t = \gamma (D_t - L_t) + (1-\gamma) S_{t-p}$$

Where $L_t$ is the level, $T_t$ is the trend, $S_t$ is the seasonal component, $D_t$ is actual demand, $p$ is the seasonal period, and $\alpha, \beta, \gamma$ are smoothing constants between 0 and 1.

**Best Fit Model Selection**: most demand planning modules run multiple candidate models against holdout history and automatically select the model minimizing a chosen error metric (MAPE, MAD, or RMSE) per SKU-location combination — often called "univariate best-fit" or "pick-best" forecasting.

#### 3. Forecast Hierarchy and Aggregation

Demand planning modules structure data across multiple hierarchical dimensions simultaneously.

```mermaid
flowchart TD
    A[Total Company] --> B[Product Family]
    A --> C[Region]
    B --> D[Product Group]
    C --> E[Country/Market]
    D --> F[SKU]
    E --> G[Location/DC]
    F --> H[SKU-Location Cell]
    G --> H
```

- **Top-Down**: forecast at aggregate level, disaggregate to SKU-location using historical proportions
- **Bottom-Up**: forecast at SKU-location, aggregate upward for financial/executive review
- **Middle-Out**: forecast at an intermediate level (product group), disaggregate down and aggregate up simultaneously
- Reconciliation logic ensures disaggregated/aggregated values remain internally consistent across the hierarchy (no "orphan" totals)

#### 4. Causal Factors and Demand Drivers

Incorporates external variables affecting demand beyond pure historical pattern:

- Price and promotional events (promotion lift modeling)
- New product introduction (NPI) — "like-item" modeling borrows history from analogous existing products
- Product phase-out / cannibalization modeling
- Macroeconomic indicators, weather, competitor actions (in advanced/ML-driven modules)

#### 5. Collaborative Forecasting Workflow

Statistical forecasts rarely go straight to execution — they pass through a review and consensus cycle involving Sales, Marketing, and Finance.

```mermaid
flowchart LR
    A[Statistical Baseline Forecast] --> B[Sales Override / Market Intelligence]
    B --> C[Marketing Input: Promotions, NPI]
    C --> D[Demand Planner Review]
    D --> E[Consensus Demand Plan]
    E --> F[S&OP Demand Review]
    F --> G[Published Forecast to Supply Planning]
```

**Key Points**

- Sales overrides typically require documented rationale/assumptions to preserve forecast auditability
- Override "bias" tracking is important — if a specific region or sales rep consistently over-forecasts, this needs to be identified and corrected systematically

### Forecast Consumption and Order-Based Demand Signals

Once published, the forecast must reconcile with actual incoming customer orders over time — this is **forecast consumption logic**, and it determines what's shown to supply planning as "net demand" in any given bucket.

- **Backward/Forward Consumption**: an order can consume forecast in the current bucket, or "borrow" from adjacent buckets if the current bucket's forecast is exhausted
- **Consumption without netting** eventually causes double-counting of demand (forecast + actual order both flowing to supply planning)

$$\text{Net Demand}_t = \max(0, \text{Forecast}_t - \text{Actual Orders}_t) + \text{Unconsumed Order Excess}_t$$

### Demand Sensing and ML-Based Approaches

**Demand sensing** refines the near-term forecast (typically the current week to a few weeks out) using very recent signals — POS data, order patterns, weather, even social sentiment — that traditional statistical models incorporate too slowly.

**Key Points**

- Demand sensing typically improves short-horizon accuracy meaningfully but has diminishing or negligible benefit at longer horizons [Inference — this is a widely cited vendor and industry claim, but the exact accuracy uplift is implementation- and data-quality-dependent]
- ML-based demand planning (gradient boosting, LSTM/neural network models) can incorporate many more simultaneous demand drivers than classical statistical models, at the cost of interpretability and higher data/compute requirements
- Explainability tooling (feature importance, SHAP-style attribution) is increasingly bundled into ML-based demand modules to preserve planner trust in "black box" forecasts

### Forecast Accuracy Measurement

| Metric | Formula | Notes |
| --- | --- | --- |
| MAPE | $\frac{1}{n}\sum \left\lvert \frac{D_t - F_t}{D_t} \right\rvert \times 100$ | Undefined/unstable when $D_t \to 0$ |
| MAD | $\frac{1}{n}\sum \lvert D_t - F_t \rvert$ | Same units as demand; easy to interpret |
| Bias | $\frac{1}{n}\sum (F_t - D_t)$ | Detects systematic over/under-forecasting |
| RMSE | $\sqrt{\frac{1}{n}\sum (D_t - F_t)^2}$ | Penalizes large errors more heavily |
| Forecast Value Add (FVA) | Compares each process step's accuracy to naive/prior-step forecast | Identifies whether human overrides *improve* or *degrade* the statistical baseline |

**Example**

Forecast Value Add is calculated by comparing the error of a given forecast version against the error of the version before it in the process:

$$FVA = \text{Error}(\text{Statistical Forecast}) - \text{Error}(\text{Consensus Forecast})$$

A positive FVA means the added process step (sales override, consensus review) improved accuracy; a negative FVA indicates the override step is adding noise rather than value — a diagnostic increasingly used to challenge low-value manual override steps.

### New Product Introduction (NPI) Forecasting

Since NPI items have no history, modules typically support:

- **Like-Item Profiling**: borrowing the demand curve shape of an analogous mature product, scaled to expected volume
- **Attribute-Based Modeling**: predicting demand from product attributes (price point, category, channel) using a trained model across the broader catalog
- **Launch Curve Templates**: pre-built ramp-up/ramp-down curve shapes applied to a planner's total volume estimate

### Integration Points

```mermaid
flowchart LR
    POS[POS / Order History] --> DP[Demand Planning Module]
    CRM[CRM Pipeline Data] --> DP
    Promo[Promotion Calendar] --> DP
    DP --> SOP[S&OP Consensus Process]
    DP --> SP[Supply Planning: Net Requirements]
    DP --> Fin[Finance: Revenue Plan]
```

**Key Points**

- Demand planning modules consume from POS/order systems, CRM (for pipeline-based B2B forecasting), and promotion calendars
- They publish to supply planning (as the demand input to MRP/DRP netting) and to finance (as the basis for the revenue plan in S&OP/IBP)

### Common Implementation Pitfalls

- **Forecasting at the wrong granularity**: forecasting every SKU-location cell independently when many have sparse/intermittent history, producing noisy, low-confidence forecasts better handled by aggregate-then-disaggregate methods
- **Ignoring outlier cleansing**: one-time demand spikes (large one-off orders, stockout-driven order patterns) left uncleansed distort seasonal and trend estimation
- **Un-tracked override bias**: allowing consensus overrides without measuring their net effect on accuracy (no FVA discipline)
- **Treating forecast as a commitment**: downstream teams sometimes plan capacity or procurement as if the forecast were guaranteed demand, rather than a probabilistic estimate with an associated error distribution

### Best Practices

- Always maintain true, cleansed demand history (not just shipment history) for baseline model accuracy
- Use FVA analysis to continuously validate whether each process layer (statistical, sales override, consensus) is adding value
- Match model complexity to data quality and volume — sparse SKU history rarely benefits from complex ML models over simpler methods like Croston's
- Track bias, not just error magnitude — systematic bias is more correctable than random noise
- Reconcile hierarchy levels automatically to avoid planners manually adjusting numbers that don't reconcile with rolled-up totals

**Next Steps**

- Sales & Operations Planning (S&OP) and Consensus Demand Review
- Multi-Echelon Inventory Optimization (MEIO)
- Forecast Value Add (FVA) Methodology in Depth
- Promotion Lift Modeling and Causal Forecasting
- New Product Introduction (NPI) Forecasting Techniques
- Demand Sensing Architecture and Data Requirements
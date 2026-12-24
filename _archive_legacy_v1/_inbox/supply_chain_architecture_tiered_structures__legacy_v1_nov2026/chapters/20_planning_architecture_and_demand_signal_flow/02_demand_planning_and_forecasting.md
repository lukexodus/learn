## Demand Planning and Forecasting


### Purpose and Scope

**Demand planning** is the recurring process of sensing, estimating, reviewing, and agreeing on expected future demand. The result is expressed at the granularity and horizon that the rest of the planning architecture needs. **Forecasting** is the quantitative (statistical or machine-learning) and judgmental estimation step inside that process. Demand planning adds data governance, causal-driver management, collaboration, bias control, and hand-off to supply planning, inventory planning, and finance.

In a tiered supply structure (consumer, retailer, distributor, manufacturer, Tier-1, Tier-2, and deeper suppliers), every firm runs its own demand planning. The customer-facing tier forecasts *independent* demand. Upstream tiers receive *dependent (derived)* demand through orders, delivery schedules, and shared forecasts. How faithfully the end-consumer signal reaches the deeper tiers largely determines their forecast accuracy, inventory, and cost.

**Key Points**

- A forecast is an input to decisions. It should be judged by decision outcomes (inventory, service, expediting) as well as by accuracy statistics.
- Demand, sales, shipments, and orders are four different, partial, delayed, and sometimes censored observations of the same underlying need.
- Forecast error grows with the forecast lag and shrinks with aggregation. Accuracy must be measured at the lag and level at which the decision is made.
- Bias is more harmful than random noise. Noise can be buffered statistically, whereas bias creates systematic excess or shortage.
- Forecasts at different hierarchy levels must be coherent (parts sum to the whole). Reconciliation methods enforce this.
- Judgmental overrides add value when they carry information the data lacks (a known event) and destroy value when they carry optimism. Forecast value added (FVA) analysis tells them apart.
- Upstream tiers see amplified, batched, and delayed signals. Sharing downstream demand data and forecasts reduces distortion but does not eliminate it.
- Probabilistic forecasts (quantiles or distributions) connect forecasts directly to service-level and newsvendor-style decisions.

---

### Core Terminology

| Term | Definition |
| --- | --- |
| **Independent demand** | Demand arising from customers or consumers outside the firm's own production decisions. It must be forecast. |
| **Dependent (derived) demand** | Demand for a component, computed from the plan for the parent items that use it through the bill of materials (BOM, the list of components and quantities per unit of parent). |
| **Sell-in** | Shipments from a firm into the channel (retailers, distributors). |
| **Sell-through (sell-out)** | Sales from the channel to end consumers, often observed as point-of-sale (POS) data. |
| **Baseline forecast** | The statistical forecast of demand under normal conditions, excluding discrete events such as promotions. |
| **Unconstrained demand** | Demand that would have been realized with unlimited supply and no stockouts. |
| **Constrained demand plan** | The demand plan after limiting it to feasible supply, capacity, or allocation. |
| **Consensus forecast** | The single agreed forecast ("one number") after cross-functional review. |
| **Forecast horizon** | How far into the future a forecast extends. |
| **Forecast lag** | The interval between the date a forecast was generated and the start of the period it predicts. |
| **Forecast bias** | A systematic tendency to over-forecast or under-forecast. |
| **Forecastability** | The degree to which future demand can be predicted from available information. |
| **Forecast value added (FVA)** | The change in forecast accuracy attributable to a process step, relative to a simpler benchmark. |
| **Demand sensing** | Short-horizon forecast adjustment using recent, high-frequency signals (orders, POS, inventory, weather). |
| **Demand shaping** | Deliberate actions (pricing, promotion, allocation, substitution) to influence demand. |
| **Cannibalization, pull-forward, halo** | Sales taken from sibling products, demand borrowed from later periods, and sales gained by related products, respectively. |
| **Safety stock** | Buffer inventory sized to cover forecast error and lead-time variability for a target service level. |
| **Sales and operations planning (S&OP)** | The recurring cross-functional process that reconciles demand, supply, and financial plans at an aggregate level. |
| **Collaborative planning, forecasting, and replenishment (CPFR)** | A trading-partner process in which buyer and seller jointly agree on forecasts and exceptions. |
| **Bullwhip effect** | The amplification of demand variability as orders move upstream through a supply chain. |

---

### Position in the Planning Architecture

Demand planning converts raw signals into a published demand plan that feeds every downstream planning process. Accuracy measurement feeds back into model selection, bias correction, and override governance.

```mermaid
flowchart TD
    D1["Signals: POS, orders, shipments, customer forecasts, external drivers"] --> D2["Data preparation: cleansing, unconstraining, event flags, master data"]
    D2 --> D3["Statistical baseline: per-series and global models, intermittent methods"]
    D3 --> D4["Causal overlay: promotions, price, launches, events"]
    D4 --> D5["Hierarchical reconciliation: coherent forecasts across product, location, customer, time"]
    D5 --> D6["Collaborative review: sales, marketing, customers, finance"]
    D6 --> D7["Consensus unconstrained demand plan"]
    D7 --> D8["Supply feasibility check and constrained plan"]
    D8 --> D9["Published demand plan"]
    D9 --> S1["Supply planning and S&OP"]
    D9 --> S2["Inventory targets and replenishment"]
    D9 --> S3["Finance and supplier forecasts"]
    S1 --> M["Accuracy and bias measurement, FVA"]
    S2 --> M
    M -->|"model selection, bias correction, process fixes"| D3
    M -->|"override governance"| D6
```

#### Consumers of the Demand Plan

| Consumer | What it needs | Typical granularity and horizon |
| --- | --- | --- |
| Strategic network and capacity planning | Volume scenarios by region and product group | Year or quarter, 3–10 years |
| S&OP and aggregate supply planning | Consensus forecast by product family, in units and value | Month, 12–24 months |
| Master scheduling, MRP, DRP | SKU-location forecast combined with firm orders | Week, at least the cumulative lead time |
| Inventory optimization | Forecast mean and error spread at SKU-location, at the replenishment lag | Day or week |
| Replenishment execution | Short-term demand and order visibility | Day |
| Finance | Revenue and margin forecast | Month or quarter |
| Supplier collaboration | Rolling forecast shared with suppliers | Week, typically 13–26 weeks |

Here MRP (material requirements planning) explodes finished-goods plans through the BOM and offsets by lead time, and DRP (distribution requirements planning) applies the same time-phased logic to the distribution network.

#### Planning Cadence

| Activity | Typical cycle | Output |
| --- | --- | --- |
| Statistical forecast refresh | Weekly (monthly for slow-moving items) | Baseline forecasts |
| Consensus demand review | Monthly, as part of S&OP | Approved demand plan |
| Demand sensing | Daily | Short-term adjusted forecast |
| Accuracy and bias review | Monthly, with weekly exception alerts | KPIs, FVA, action list |

These cycles are conventions. Volatile, short-lead-time businesses run faster cycles. [Inference]

---

### Demand Signals and Their Properties

| Signal | Where observed | Latency | Typical distortions | Best use |
| --- | --- | --- | --- | --- |
| **POS or consumption data** | Checkout, usage meters, telemetry | Hours to days | Censored by shelf availability, limited partner coverage | Closest view of true consumer demand, sensing |
| **Channel inventory and withdrawals** | Retailer and distributor systems | Days | Inventory changes can be misread as demand | Distinguishing sell-in from sell-through |
| **Customer orders** | ERP, EDI | Days to weeks | Batched, inflated during shortages, pulled forward by promotions | Near-term firm demand |
| **Shipments and invoices** | Fulfillment records | After fulfillment | Constrained by supply, so they understate demand under stockouts | History, after unconstraining |
| **Customer forecasts and planning schedules** | Customer planning systems, EDI 830 (planning schedule), EDI 862 (shipping schedule) | Weekly | Optimistic bias, instability | Forward visibility |
| **Usage and installed-base data** | Equipment telemetry, service records | Real time | Needs mapping to part demand | Spare parts, consumables |
| **External drivers** | Weather, macro indicators, events, search trends | Varies | Noisy, spurious correlations | Causal overlay |

Standard electronic-data-interchange transaction set numbers and names vary by implementation. Check partner specifications.

#### Unconstraining Demand

Shipments record what the firm *could* sell, not what customers wanted. During stockouts, history understates demand, and a model trained on it will under-forecast and keep stockouts self-reinforcing.

**Example**

An item is in stock on 5 of 7 days and sells 350 units on those 5 days.

- In-stock daily rate: $350/5=70$ units per day.
- Estimated unconstrained weekly demand: $70\times7=490$ units.
- Recorded demand understates the estimate by $(490-350)/490\approx28.6\%$.

This estimate assumes the demand rate on stockout days equals that on in-stock days, with no substitution to other products and no shifting of purchases to other days. Both assumptions are often false, so treat the result as a first estimate. Other approaches include backorder data, lost-sales records, conversion-rate models, and statistical models for censored observations.

---

### Demand Signal Flow Across Tiers

#### Derived Demand

Within a firm, MRP converts the release schedule of a parent item into gross requirements for each component. Let $PO_{p,t}$ be the planned order release of parent $p$ in period $t$, $PR_{p,t}$ its planned receipts, $L_p$ its lead time, and $q_{cp}$ the units of component $c$ per unit of $p$:

$$PO_{p,t}=PR_{p,t+L_{p}},\qquad GR_{c,t}=\sum_{p}q_{cp}\,PO_{p,t}$$

Across firms the same relationship appears as the customer's order and schedule stream. A supplier's "demand" is its customer's replenishment behavior, not consumer demand.

A tier whose replenishment lead time plus downstream transit to the end customer totals $T$ weeks, and which sees firm orders only $F$ weeks ahead, must plan on forecast for $\max(0,\,T-F)$ weeks. With $T=13$ and $F=4$, the tier works on forecast for 9 weeks. That forecast concerns its customer's *orders*, which are a transformed version of consumer demand.

#### Mechanisms of Signal Distortion

The **bullwhip effect** is the amplification of order variability relative to demand variability as one moves upstream. Four causes are widely cited (Lee, Padmanabhan, and Whang, 1997).

| Cause | Mechanism | Countermeasure |
| --- | --- | --- |
| **Demand signal processing** | Each stage forecasts from the orders it receives and sets an order-up-to level, which amplifies changes | Share end-demand data, reduce lead times |
| **Rationing and shortage gaming** | Buyers inflate orders when supply is short, then cancel when it recovers | Allocate on historical sales, share capacity information |
| **Order batching** | Periodic or lot-sized ordering concentrates demand into spikes | More frequent ordering, consolidation services |
| **Price fluctuations** | Promotions and trade deals cause forward buying | Everyday-low-price policies, pay-for-sell-through |

A well-known lower bound (Chen, Drezner, Ryan, and Simchi-Levi, 2000) applies to one stage using an order-up-to policy with a moving average over $p$ demand observations, lead time $L$ periods, and independent, identically distributed demand:

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^{2}}{p^{2}}$$

For $m$ stages in series, the bounds multiply when each stage forecasts from its own customer's orders (decentralized information). When every stage uses the end-customer demand (centralized information), the stage lead times add inside a single expression:

$$\prod_{i=1}^{m}\left(1+\frac{2L_{i}}{p}+\frac{2L_{i}^{2}}{p^{2}}\right)\quad\text{versus}\quad 1+\frac{2\sum_{i}L_{i}}{p}+\frac{2\left(\sum_{i}L_{i}\right)^{2}}{p^{2}}$$

**Example**

Each stage has $L=2$ periods and $p=4$:

| Stages | Decentralized bound | Shared-demand bound |
| --- | --- | --- |
| 1 | 2.500 | 2.500 |
| 2 | 6.250 | 5.000 |
| 3 | 15.625 | 8.500 |

Information sharing cuts the third-stage bound by about 46% ($1-8.5/15.625$) but does not eliminate amplification, because lead times still compound. The bounds hold only under the stated simplifying assumptions. Real behavior varies with demand autocorrelation, policy parameters, and pricing.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 365" width="100%" role="img" aria-label="Signal Amplification Across Tiers (svg_diagram)">
<title>Signal Amplification Across Tiers (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Signal Amplification Across Tiers (svg_diagram)</text>
<line x1="70" y1="230" x2="600" y2="230" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35" />
<line x1="70" y1="170" x2="600" y2="170" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35" />
<line x1="70" y1="110" x2="600" y2="110" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35" />
<line x1="70" y1="50" x2="600" y2="50" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35" />
<line x1="70" y1="290" x2="600" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="290" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="294" font-size="11" text-anchor="end" fill="currentColor">0</text>
<text x="62" y="234" font-size="11" text-anchor="end" fill="currentColor">4</text>
<text x="62" y="174" font-size="11" text-anchor="end" fill="currentColor">8</text>
<text x="62" y="114" font-size="11" text-anchor="end" fill="currentColor">12</text>
<text x="62" y="54" font-size="11" text-anchor="end" fill="currentColor">16</text>
<rect x="115" y="252.5" width="50" height="37.5" fill="#c62828" fill-opacity="0.55" />
<rect x="175" y="252.5" width="50" height="37.5" fill="#1565c0" fill-opacity="0.55" />
<rect x="280" y="196.25" width="50" height="93.75" fill="#c62828" fill-opacity="0.55" />
<rect x="340" y="215" width="50" height="75" fill="#1565c0" fill-opacity="0.55" />
<rect x="445" y="55.6" width="50" height="234.4" fill="#c62828" fill-opacity="0.55" />
<rect x="505" y="162.5" width="50" height="127.5" fill="#1565c0" fill-opacity="0.55" />
<text x="140" y="246" font-size="11" text-anchor="middle" fill="currentColor">2.50</text>
<text x="200" y="246" font-size="11" text-anchor="middle" fill="currentColor">2.50</text>
<text x="305" y="190" font-size="11" text-anchor="middle" fill="currentColor">6.25</text>
<text x="365" y="209" font-size="11" text-anchor="middle" fill="currentColor">5.00</text>
<text x="470" y="49" font-size="11" text-anchor="middle" fill="currentColor">15.63</text>
<text x="530" y="156" font-size="11" text-anchor="middle" fill="currentColor">8.50</text>
<text x="170" y="310" font-size="12" text-anchor="middle" fill="currentColor">1 stage</text>
<text x="335" y="310" font-size="12" text-anchor="middle" fill="currentColor">2 stages</text>
<text x="500" y="310" font-size="12" text-anchor="middle" fill="currentColor">3 stages</text>
<text x="335" y="332" font-size="12" text-anchor="middle" fill="currentColor">Number of stages in series</text>
<text transform="translate(20,170) rotate(-90)" font-size="12" text-anchor="middle" fill="currentColor">Lower bound on variance ratio</text>
<rect x="95" y="62" width="14" height="14" fill="#c62828" fill-opacity="0.55" />
<text x="115" y="74" font-size="11" fill="currentColor">Decentralized: each stage forecasts from its customer's orders</text>
<rect x="95" y="84" width="14" height="14" fill="#1565c0" fill-opacity="0.55" />
<text x="115" y="96" font-size="11" fill="currentColor">Shared: every stage sees end-customer demand</text>
<text x="320" y="355" font-size="11" text-anchor="middle" fill="currentColor">Illustrative: lead time L = 2 periods per stage, moving-average window p = 4</text>
</svg>

#### Information-Sharing Mechanisms

| Mechanism | What is shared | Effect on the upstream forecast |
| --- | --- | --- |
| **POS and inventory sharing** | Sell-through and channel stock | Upstream sees consumer demand, not batched orders |
| **Vendor-managed inventory (VMI)** | Customer inventory and consumption, with the supplier deciding replenishment | Supplier removes the customer's ordering policy as a distorting layer |
| **CPFR** | Jointly agreed forecast and exception management | Reduces forecast disagreement, but requires effort and trust |
| **Rolling forecasts and planning schedules** | Customer's expected needs by week, with firm, flexible, and forecast zones | Visibility beyond the firm order horizon |
| **Capacity and lead-time feedback** | Supplier-side constraints sent downstream | Keeps customer forecasts feasible |

```mermaid
flowchart LR
    C["Consumers"] -->|"purchases"| R["Retailer"]
    R -->|"orders"| W["Distributor"]
    W -->|"orders"| M["Manufacturer"]
    M -->|"orders and schedules"| T1["Tier-1 supplier"]
    T1 -->|"orders and schedules"| T2["Tier-2 supplier"]
    R -.->|"POS and inventory data"| M
    R -.->|"POS and inventory data"| T1
    M -.->|"rolling forecast"| T1
    T1 -.->|"rolling forecast"| T2
    T2 -.->|"capacity and lead-time feedback"| T1
    T1 -.->|"availability and capacity feedback"| M
```

#### Choosing the Forecast Source at an Upstream Tier

| Source | Strengths | Weaknesses |
| --- | --- | --- |
| **Own order history from the customer** | Always available, reflects actual ordering behavior | Amplified, batched, and lagged relative to consumer demand |
| **Customer forecast or planning schedule** | Forward-looking, may contain planned events | Often optimistic and unstable, may be a copy of the customer's own plan |
| **Shared downstream POS data** | Low latency, closest to true demand | Partial coverage, mapping to upstream parts, data-sharing agreements needed |
| **Usage and installed-base data** | Direct driver for spares and consumables | Requires mapping to part numbers and failure or consumption models |
| **Blend of the above** | Uses complementary information | Needs weights estimated from measured accuracy |

**Example**

Customer forecasts at an 8-week lag summed to 12,000 units over the last 12 weeks, while actual orders summed to 9,600. The realization ratio is $9{,}600/12{,}000=0.80$. If the new customer forecast for a future week is 1,000 units, a bias-corrected value is $1{,}000\times0.80=800$ units. This ratio adjustment is a heuristic. Cap it and re-estimate it by customer and lag. [Inference]

---

### Data Preparation

| Issue | Effect on forecasts | Treatment |
| --- | --- | --- |
| Stockouts and allocation | Understated demand | Unconstrain using in-stock rates, backorders, or lost-sales records |
| Promotions and events | Baseline contaminated by uplift | Flag events and estimate baseline separately, or model events as regressors |
| Outliers and data errors | Distorted level, trend, and variance | Detect with robust rules and correct or cap with documentation |
| Missing periods | Biased smoothing and seasonality | Distinguish true zeros from missing data |
| Returns and cancellations | Net versus gross demand confusion | Decide and document the demand definition |
| Product supersession and renaming | Broken history | Link predecessor and successor histories |
| Unit-of-measure and pack changes | Scale breaks | Normalize to a base unit |
| Calendar effects | Spurious seasonality | Use trading-day, holiday, and fiscal-calendar adjustments |
| Short or no history | Unstable estimates | Use analogs, hierarchy pooling, or attribute-based models |

A common robust outlier rule is the **modified z-score**, built on the median $\tilde{y}$ and the median absolute deviation (MAD):

$$M_t=\frac{0.6745\,(y_t-\tilde{y})}{\mathrm{MAD}},\qquad \mathrm{MAD}=\mathrm{median}\left(\lvert y_t-\tilde{y}\rvert\right)$$

Values with $\lvert M_t\rvert>3.5$ are commonly flagged for review (Iglewicz and Hoaglin).

**Example**

For the series 100, 102, 98, 101, 99, 300, the median is 100.5 and the absolute deviations are 0.5, 1.5, 2.5, 0.5, 1.5, 199.5, so $\mathrm{MAD}=1.5$. The value 300 scores $M=0.6745\times199.5/1.5\approx89.7$ and is flagged. A flag requests review and is not an automatic deletion, since the spike may be a real promotion or a one-off project order.

---

### Forecastability

#### Components of Demand

Demand series typically combine **level**, **trend**, **seasonality**, **cyclical movement**, **event effects**, and **noise**. Forecasting methods differ in which components they model explicitly.

#### Coefficient of Variation and Aggregation

The **coefficient of variation** is $CV=\sigma/\mu$. For $n$ items with equal $CV$ and equal pairwise demand correlation $\rho$, the aggregate coefficient of variation is:

$$CV_{agg}=CV\sqrt{\frac{1+(n-1)\rho}{n}}$$

**Example**

Nine SKUs with $CV=0.5$ and $\rho=0.1$ give $CV_{agg}=0.5\sqrt{(1+8\times0.1)/9}=0.5\sqrt{0.2}\approx0.224$. The group is about 2.2 times more predictable in relative terms than any one SKU.

Aggregating over time has a similar effect. For independent periods, demand summed over $k$ periods has $CV\approx CV_1/\sqrt{k}$, so a monthly $CV$ of 0.5 becomes about 0.289 on a quarterly basis. Trend, seasonality, and autocorrelation change the exact result.

#### Demand Pattern Classification

The Syntetos–Boylan scheme uses the **average demand interval** $ADI$ (number of periods divided by number of periods with non-zero demand) and $CV^2$ of the non-zero demand sizes.

|  | $CV^2<0.49$ | $CV^2\ge0.49$ |
| --- | --- | --- |
| $ADI<1.32$ | Smooth | Erratic |
| $ADI\ge1.32$ | Intermittent | Lumpy |

The cut-offs 1.32 and 0.49 are widely cited and were derived for choosing between Croston-type estimators and simple smoothing. Treat them as defaults to validate on local data.

---

### Statistical Forecasting Methods

#### Method Selection by Demand Profile

| Profile | Candidate methods | Notes |
| --- | --- | --- |
| Stable level | Moving average, simple exponential smoothing (SES) | Low complexity, strong benchmark |
| Trend | Holt's linear trend, damped trend, ARIMA with differencing | Damped trend is often safer over long horizons |
| Seasonal | Holt–Winters, seasonal ETS or ARIMA, regression with seasonal terms | Estimating seasonal indices commonly needs at least two full cycles of history |
| Promotion or price driven | Baseline-plus-uplift, regression, gradient boosting | Needs planned future values of drivers |
| Intermittent or lumpy | Croston, SBA, TSB, bootstrapped demand | MAPE is unusable with zeros |
| New product | Analogs, attribute-based models, Bass diffusion | Heavily judgmental |
| Large catalog, short histories | Global machine-learning models, hierarchical pooling | Needs careful backtesting |

#### Naive Benchmarks

The **naive** forecast sets $\hat{y}_{t+1}=y_t$. The **seasonal naive** forecast sets $\hat{y}_{t+h}=y_{t+h-m}$ for season length $m$. Any proposed method should beat these on a rolling-origin backtest, otherwise it adds complexity without value.

#### Simple Exponential Smoothing

With smoothing parameter $0<\alpha\le1$, the level is updated as follows, and it is also the forecast for all future periods:

$$\ell_t=\alpha y_t+(1-\alpha)\ell_{t-1},\qquad \hat{y}_{t+h\mid t}=\ell_t$$

Larger $\alpha$ reacts faster and carries more noise, while smaller $\alpha$ smooths more and reacts more slowly.

**Example**

Weekly demand is 100, 110, 90, 120, 105, 115 with $\alpha=0.2$, and the forecast for week 1 is initialized at 100. Week $t+1$'s forecast is $F_{t+1}=0.2\,D_t+0.8\,F_t$.

| Week | Actual $D_t$ | Forecast $F_t$ | Error $e_t=D_t-F_t$ |
| --- | --- | --- | --- |
| 1 | 100 | 100.000 | initialization |
| 2 | 110 | 100.000 | 10.000 |
| 3 | 90 | 102.000 | −12.000 |
| 4 | 120 | 99.600 | 20.400 |
| 5 | 105 | 103.680 | 1.320 |
| 6 | 115 | 103.944 | 11.056 |
| 7 (next) | n/a | 106.155 | n/a |

#### Holt's Linear Trend and Holt–Winters

Holt's method adds a trend component $b_t$:

$$\ell_t=\alpha y_t+(1-\alpha)(\ell_{t-1}+b_{t-1}),\qquad b_t=\beta^{*}(\ell_t-\ell_{t-1})+(1-\beta^{*})b_{t-1}$$



$$\hat{y}_{t+h\mid t}=\ell_t+h\,b_t$$

A damped version replaces $h\,b_t$ with $(\phi+\phi^2+\dots+\phi^h)\,b_t$ for $0<\phi<1$, which flattens the projected trend.

The **additive Holt–Winters** method with season length $m$ adds a seasonal component $s_t$:

$$\ell_t=\alpha(y_t-s_{t-m})+(1-\alpha)(\ell_{t-1}+b_{t-1})$$



$$b_t=\beta^{*}(\ell_t-\ell_{t-1})+(1-\beta^{*})b_{t-1}$$



$$s_t=\gamma(y_t-\ell_{t-1}-b_{t-1})+(1-\gamma)s_{t-m}$$



$$\hat{y}_{t+h\mid t}=\ell_t+h\,b_t+s_{t+h-m(k+1)},\qquad k=\left\lfloor\frac{h-1}{m}\right\rfloor$$

The **multiplicative** variant replaces the seasonal subtraction with division and the seasonal addition with multiplication. It suits series whose seasonal swing grows with the level. The **ETS** (error, trend, seasonal) state-space family generalizes these methods and provides likelihood-based parameter estimation and prediction intervals.

#### ARIMA and Regression Models

An ARIMA$(p,d,q)$ model is written with the backshift operator $B$ as:

$$\phi(B)(1-B)^d y_t=c+\theta(B)\varepsilon_t$$

where $\phi$ and $\theta$ are autoregressive and moving-average polynomials and $d$ is the differencing order. Seasonal extensions add seasonal polynomials. ARIMA and ETS cover overlapping but not identical model classes, and neither dominates the other consistently.

**Regression and causal models** relate demand to drivers such as price, promotion, weather, and calendar events. A log-log price model takes the form $\ln y_t=a-\varepsilon\ln p_t+\dots$, where $\varepsilon$ is the price elasticity magnitude.

**Example**

With $\varepsilon=2$ and a 10% price cut, demand scales by $0.9^{-2}=1.2346$, a lift of about 23.5%. The linear approximation (+20%) understates it because the elasticity applies multiplicatively.

#### Machine-Learning Models

Gradient-boosted trees and neural networks are commonly trained as **global models** across many series, using features such as lagged demand, rolling statistics, calendar variables, price, promotion flags, and hierarchy identifiers.

| Aspect | Consideration |
| --- | --- |
| Strengths | Share information across series, handle many drivers, work for short histories |
| Risks | Data leakage (using information unavailable at forecast time), overfitting, harder explanation |
| Validation | Rolling-origin backtests that respect time order, never random splits |
| Evidence | Reports from the M4 and M5 forecasting competitions indicate that combinations and global models performed strongly, while simple benchmarks stayed competitive on many individual series. Results depend on the dataset. [Inference] |

**Forecast combination.** Averaging forecasts from several diverse methods frequently outperforms the average individual method and reduces the risk of a bad model choice.

#### Intermittent Demand

For series dominated by zeros, **Croston's method** smooths non-zero demand sizes $z_t$ and inter-demand intervals $p_t$ separately, updating only in periods with demand ($q$ is the number of periods since the previous demand):

$$z_t=z_{t-1}+\alpha(y_t-z_{t-1}),\qquad p_t=p_{t-1}+\alpha(q-p_{t-1}),\qquad \hat{y}=\frac{z_t}{p_t}$$

The **Syntetos–Boylan approximation (SBA)** applies the correction $(1-\alpha/2)\,z_t/p_t$ to reduce Croston's upward bias. The **Teunter–Syntetos–Babai (TSB)** method updates a demand-occurrence probability $\pi_t=\pi_{t-1}+\beta(I_t-\pi_{t-1})$ every period, where $I_t$ is 1 if demand occurred and 0 otherwise. It then forecasts $\pi_t z_t$, so the forecast decays during long gaps, which makes TSB better suited to obsolescence.

**Example**

Twelve periods: 0, 0, 6, 0, 0, 0, 4, 0, 5, 0, 0, 0 with $\alpha=0.1$, initialized at the first demand.

| Event | $z$ | $p$ | $z/p$ |
| --- | --- | --- | --- |
| Period 3: demand 6, interval 3 | 6.00 | 3.00 | 2.000 |
| Period 7: demand 4, interval 4 | 5.80 | 3.10 | 1.871 |
| Period 9: demand 5, interval 2 | 5.72 | 2.99 | 1.913 |

Croston gives 1.913 per period and SBA gives $1.913\times0.95=1.817$, against a simple average of $15/12=1.25$. With only three demand events, results depend heavily on initialization. Intermittent-demand estimators need long histories, and the lead-time demand distribution should be modeled directly (for example with bootstrapping), not through a normal approximation.

#### New Products and Lifecycle

| Approach | Description | Caveat |
| --- | --- | --- |
| **Analog (like-item) forecasting** | Use the launch curve of similar past products, scaled to the new item | Analog choice is judgmental |
| **Attribute-based models** | Predict launch volume from product attributes, price, channel, and marketing | Needs a history of launches |
| **Diffusion models** | Model adoption through innovation and imitation | Parameters are hard to estimate before launch |
| **Phase-in and phase-out rules** | Blend predecessor and successor forecasts at transition | Needs supersession data |

The **Bass diffusion model** describes adoption rate as $n(t)=\left(p+q\,\frac{N(t)}{m}\right)(m-N(t))$, where $p$ is the innovation coefficient, $q$ is the imitation coefficient, $m$ is the market potential, and $N(t)$ is cumulative adopters. The adoption rate peaks at $t^{*}=\ln(q/p)/(p+q)$, when cumulative adoption equals the share $(q-p)/(2q)$ of $m$.

**Example**

With $p=0.03$ and $q=0.38$ per year, $t^{*}=\ln(12.67)/0.41\approx6.19$ years, and cumulative adoption at the peak is $0.35/0.76\approx46\%$ of the market potential.

---

### Hierarchical Forecasting and Reconciliation

Demand is organized along hierarchies: product (SKU, family, category), location (store, DC, region), customer (account, channel), and time (week, month, quarter). Forecasts produced independently at each level rarely add up. Coherence means parent forecasts equal the sum of their children.

#### Summing Matrix

Let $\mathbf{b}_t$ be the bottom-level series and $\mathbf{y}_t$ all series. The **summing matrix** $S$ encodes the hierarchy, so that $\mathbf{y}_t=S\mathbf{b}_t$.

#### Approaches

| Approach | Method | Strength | Weakness |
| --- | --- | --- | --- |
| **Bottom-up** | Forecast bottom series, sum upward | Keeps item-level signals | Noisy for sparse or intermittent items |
| **Top-down** | Forecast the total, split by proportions | Stable at the top | Hides item-level trends and mix change |
| **Middle-out** | Forecast at an intermediate level, sum up and split down | Balances both | Middle level is a judgment call |
| **Optimal reconciliation** | Forecast every level, then project onto the coherent space | Uses information at all levels | Needs error-covariance estimates |

Reconciled forecasts are produced by $\tilde{\mathbf{y}}=SG\hat{\mathbf{y}}$, where $\hat{\mathbf{y}}$ are the base forecasts and, in the **minimum trace (MinT)** approach of Wickramasuriya, Athanasopoulos, and Hyndman:

$$G=(S^{\top}W^{-1}S)^{-1}S^{\top}W^{-1}$$

Here $W$ is the covariance matrix of the base forecast errors. Setting $W=I$ gives ordinary least squares (OLS) reconciliation, and a diagonal $W$ gives weighted least squares.

**Example**

Total = A + B. Base forecasts are 100 for the total, 60 for A, and 35 for B, which are incoherent because $60+35=95$.

- **Bottom-up:** Total = 95, A = 60, B = 35.
- **Top-down** with forecast proportions $60/95$ and $35/95$: A = 63.16, B = 36.84, Total = 100.
- **OLS reconciliation:** $S^{\top}S=\begin{pmatrix}2&1\quad 1&2\end{pmatrix}$ and $S^{\top}\hat{\mathbf{y}}=(160,\,135)^{\top}$, so $\tilde{\mathbf{b}}=\tfrac13(2\times160-135,\,-160+2\times135)=(61.667,\,36.667)$ and the total is 98.333.

OLS spreads the gap of 5 equally over the three series (each moves by $5/3=1.667$), and the result is coherent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 310" width="100%" role="img" aria-label="Forecast Reconciliation Example (svg_diagram)">
<title>Forecast Reconciliation Example (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Forecast Reconciliation Example (svg_diagram)</text>
<text x="170" y="56" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Base forecasts (incoherent)</text>
<line x1="170" y1="114" x2="95" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="170" y1="114" x2="245" y2="170" stroke="currentColor" stroke-width="1.5" />
<rect x="110" y="70" width="120" height="44" fill="#1565c0" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.5" />
<rect x="40" y="170" width="110" height="44" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.5" />
<rect x="190" y="170" width="110" height="44" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.5" />
<text x="170" y="97" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Total: 100</text>
<text x="95" y="197" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">A: 60</text>
<text x="245" y="197" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">B: 35</text>
<text x="170" y="240" text-anchor="middle" font-size="11" fill="currentColor">A + B = 95, Total = 100</text>
<text x="170" y="258" text-anchor="middle" font-size="11" fill="currentColor">Gap of 5 units: levels disagree</text>
<line x1="315" y1="142" x2="365" y2="142" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="340" y="130" text-anchor="middle" font-size="11" fill="currentColor">OLS</text>
<text x="340" y="164" text-anchor="middle" font-size="11" fill="currentColor">reconcile</text>
<text x="510" y="56" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Reconciled forecasts (coherent)</text>
<line x1="510" y1="114" x2="435" y2="170" stroke="currentColor" stroke-width="1.5" />
<line x1="510" y1="114" x2="585" y2="170" stroke="currentColor" stroke-width="1.5" />
<rect x="450" y="70" width="120" height="44" fill="#1565c0" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.5" />
<rect x="380" y="170" width="110" height="44" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.5" />
<rect x="530" y="170" width="110" height="44" fill="#2e7d32" fill-opacity="0.25" stroke="currentColor" stroke-opacity="0.5" />
<text x="510" y="97" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Total: 98.33</text>
<text x="435" y="197" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">A: 61.67</text>
<text x="585" y="197" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">B: 36.67</text>
<text x="510" y="240" text-anchor="middle" font-size="11" fill="currentColor">A + B = 98.33 = Total</text>
<text x="510" y="258" text-anchor="middle" font-size="11" fill="currentColor">Each series moves by 5/3 = 1.67 units</text>
<text x="340" y="292" text-anchor="middle" font-size="11" fill="currentColor">Summing structure: Total = A + B. Reconciliation by ordinary least squares (identity weights).</text>
</svg>

**Temporal hierarchies** apply the same idea across time buckets (week, month, quarter), so that weekly forecasts sum to the monthly forecast. They help when different decisions use different buckets.

---

### Causal Drivers, Promotions, and Events

#### Baseline-Plus-Uplift Decomposition

A common structure separates demand into a baseline and event effects:

$$\hat{y}_t=b_t\times\left(1+u_t^{promo}\right)\times\left(1+u_t^{event}\right)+\text{adjustments}$$

The promotional uplift $u_t^{promo}$ is estimated from past promotions of comparable depth, mechanic, and timing. The **net** effect on the business also depends on three interaction effects.

| Effect | Description | Forecasting consequence |
| --- | --- | --- |
| **Pull-forward (post-promotion dip)** | Customers buy ahead and purchase less afterwards | Subtract the dip from later periods |
| **Cannibalization** | Sibling products lose volume | Net the loss against the promoted item's gain |
| **Halo** | Related products gain | Add the gain to related items |
| **Forward buying by the channel** | Retailers stock up at deal prices | Sell-in rises while sell-through may not |

**Example**

Baseline is 1,000 units per week. A promotion lifts demand by 60% in week 1 (1,600 units), then demand dips by 15% in week 2 (850 units).

- Gross lift: $+600$ units.
- Post-promotion dip: $-150$ units.
- Net incremental volume: $450$ units, which is 75% of the gross lift.
- If a sibling product loses 120 units, the net category gain is $450-120=330$ units.

#### External Drivers and Leakage

External variables (weather, events, macro indicators) help only if their *future* values are available at forecast time or can be forecast reliably. Using realized values in a backtest that would not have been known at the time (information leakage) overstates accuracy. Separate drivers into known-future (calendar, planned prices, scheduled promotions) and unknown-future (weather, competitor actions) and treat them differently.

---

### Short-Term Demand Sensing

**Demand sensing** adjusts the statistical forecast over a short horizon (typically days to a few weeks) using high-frequency signals such as recent orders, POS data, channel inventory, weather, and events. It aims to correct near-term errors faster than the monthly consensus cycle can.

A common design models the *residual* of the baseline forecast with recent information, and blends the two with a weight that falls with horizon $h$:

$$\hat{y}^{final}_{t+h}=w(h)\,\hat{y}^{sense}_{t+h}+\bigl(1-w(h)\bigr)\,\hat{y}^{stat}_{t+h}$$

**Example**

Illustrative weights: $w=0.8$ for days 1–2, $0.5$ for days 3–7, $0.2$ for days 8–14, and $0$ beyond. For day 5 with a statistical forecast of 500 and a sensing forecast of 560, the final forecast is $0.5\times560+0.5\times500=530$.

Sensing improves only the horizon within which supply can still react. If replenishment lead time is 3 weeks, a 2-day improvement cannot change inbound supply, although it may improve allocation and store-level distribution. Vendor-reported accuracy gains vary widely by industry and data availability. [Unverified: treat claimed percentages as hypotheses to test on local backtests.]

---

### Judgmental Forecasting and the Consensus Process

#### Consensus Cycle

The following steps are typical of a monthly cycle: statistical forecast generation, sales and marketing input (known events, customer intelligence), demand review meeting to resolve differences, executive approval, and publication of a single number. Step names and durations vary across organizations.

| Participant | Contributes | Risk |
| --- | --- | --- |
| Statistical forecaster | Baseline, accuracy analysis | Missing known upcoming events |
| Sales | Customer intelligence, deal pipeline | Optimism, "hockey-stick" late-period uplift, sandbagging against quotas |
| Marketing | Promotion and launch plans | Overstated uplift |
| Finance | Budget alignment | Anchoring the forecast to the budget |
| Supply chain | Feasibility, constraints | Forecasting to what supply can deliver instead of demand |

#### Judgment Biases

Typical biases include optimism, anchoring on the previous number, overconfidence in narrow intervals, recency effects, and gaming driven by incentives. The most reliable remedy is measurement: record each step's forecast, then compute its effect on accuracy and bias.

#### Forecast Value Added

**Forecast value added (FVA)** compares the error after each process step with the error of a simpler benchmark. A positive FVA means the step improved the forecast.

**Example**

| Process step | WAPE |
| --- | --- |
| Naive forecast | 25% |
| Statistical forecast | 20% |
| Statistical plus sales override | 22% |
| Final consensus | 21% |

FVA of the statistical model relative to naive is $25-20=+5$ points. FVA of the sales override is $20-22=-2$ points, so overrides in aggregate made the forecast worse. Consensus recovers some of that loss ($+1$ point relative to the override step) but still sits behind the pure statistical forecast. Segment this analysis by product class and by contributor, since a few well-informed overrides can be valuable inside an overall negative average. Sample sizes should be large enough before conclusions are drawn.

---

### Forecast Accuracy Measurement

#### Conventions

Define the error as $e_t=y_t-\hat{y}_t$ (actual minus forecast), so a positive error means under-forecast. Always state the convention, since sign conventions differ between organizations.

#### Lag, Level, and Snapshots

Accuracy depends on the **forecast lag**. Store frozen snapshots of every forecast version so that accuracy can be computed at the lag that matches the decision. For replenishment, that is usually the replenishment lead time plus review period.

**Example**

The forecast for week 20 exists as a snapshot made in week 16 (lag 4) and another made in week 19 (lag 1). If the order was placed in week 16 with a 4-week lead time, judging accuracy with the lag-1 snapshot would flatter the forecast, because that version was unavailable when the commitment was made.

Accuracy should also be measured at the level of the decision: SKU-location for replenishment and family-month for S&OP.

#### Metrics

| Metric | Formula | Properties |
| --- | --- | --- |
| **Bias (mean error)** | $\frac{1}{n}\sum e_t$ | Signed, shows systematic direction |
| **MAE** | $\frac{1}{n}\sum\lvert e_t\rvert$ | Same units as demand, robust to outliers |
| **RMSE** | $\sqrt{\frac{1}{n}\sum e_t^2}$ | Penalizes large errors, links to safety-stock sizing |
| **MAPE** | $\frac{100}{n}\sum\frac{\lvert e_t\rvert}{y_t}$ | Undefined at zero, dominated by low-volume periods, penalizes over-forecasts more than under-forecasts |
| **sMAPE** | $\frac{100}{n}\sum\frac{2\lvert e_t\rvert}{\lvert y_t\rvert+\lvert\hat{y}_t\rvert}$ | Bounded, but has several competing definitions |
| **WAPE** | $100\,\frac{\sum\lvert e_t\rvert}{\sum y_t}$ | Volume-weighted, aggregates sensibly across items |
| **Bias %** | $100\,\frac{\sum e_t}{\sum y_t}$ | Volume-weighted systematic error |
| **MASE** | $\frac{\mathrm{MAE}}{\frac{1}{n-1}\sum\lvert y_t-y_{t-1}\rvert}$ | Scaled by naive in-sample error, usable with zeros and across series |
| **Tracking signal** | $\frac{\sum e_t}{\mathrm{MAE}}$ | Flags persistent bias, with thresholds near $\pm4$ as a common convention |

**Example**

Using the SES table (weeks 2–6): the absolute errors sum to 54.776 and the signed errors sum to 30.776. Actual demand sums to 540.

| Metric | Result |
| --- | --- |
| MAE | 10.955 |
| RMSE | 12.523 |
| Bias | +6.155 (under-forecast) |
| MAPE | 10.06% |
| WAPE | 10.14% |
| Bias % | +5.70% |
| MASE | 0.644 (naive in-sample MAE = 17) |
| Tracking signal | 2.81 |

**Why MAPE misleads.** Take two items. Item 1 has actual 1,000 and forecast 900. Item 2 has actual 10 and forecast 20. The MAPE is $(10\%+100\%)/2=55\%$, which is dominated by a tiny item. The WAPE is $110/1010\approx10.9\%$. Also, an under-forecast can never exceed 100% error, while an over-forecast is unbounded. A forecast of 300 against an actual of 100 scores 200%, so MAPE-driven optimization favors low forecasts.

#### Backtesting

Use **rolling-origin evaluation**: fit on data up to time $T$, forecast the next horizon, record errors by lag, advance the origin, and repeat. Compare candidates and benchmarks on identical folds. Random cross-validation splits leak the future and should not be used for time series.

---

### From Forecast Error to Inventory

#### Safety Stock from Forecast Error

Safety stock for a reorder-point or periodic-review policy should be sized on the error of the forecast over the protection interval, not on raw demand variability. With forecast error standard deviation $\sigma_e$ per period, lead time $L$, review period $R$, and standard normal quantile $z$ for the target cycle service level:

$$SS=z\,\sigma_e\sqrt{L+R}$$

The formula assumes independent, normally distributed errors across periods and deterministic lead time. Errors are often autocorrelated and lead times variable, so measuring the error of the cumulative forecast directly over $L+R$ is more reliable.

For normally distributed errors, $\sigma_e\approx1.2533\times\mathrm{MAD}$, so a MAE (mean absolute deviation) can be converted to a standard deviation.

**Example**

Weekly forecast MAE is 32 units at the replenishment lag, so $\sigma_e\approx1.2533\times32\approx40.1$. With $L=3$ weeks, $R=1$ week, and 95% service ($z=1.645$), $SS=1.645\times40\times\sqrt{4}\approx131.6$ units. Halving $\sigma_e$ would halve safety stock, and the cost per unit saved is $h$ per unit-year, so forecast improvement translates directly into working capital.

Safety stock does not fix **bias**. A persistent 6% under-forecast adds a systematic shortfall on top of any buffer, and a persistent over-forecast builds excess stock that safety stock logic will not correct.

---

### Probabilistic Forecasting

A **point forecast** gives one number, typically the mean or median. A **probabilistic forecast** gives a distribution or a set of quantiles, which is what stocking decisions actually need.

#### Prediction Intervals

For normal errors with standard deviation $\sigma_h$ at horizon $h$, the $(1-\alpha)$ interval is $\hat{y}\pm z_{1-\alpha/2}\,\sigma_h$.

**Example**

With a forecast of 500 and $\sigma_h=80$, the 80% interval uses $z=1.2816$: $500\pm102.5$, or $[397.5,\,602.5]$. If the realized values fall inside such intervals markedly less than 80% of the time, the intervals are too narrow (**calibration** is poor).

#### Quantile Loss and Newsvendor Link

Quantile forecasts are trained or evaluated with the **pinball loss** for quantile level $\tau$:

$$L_{\tau}(y,q)=\max\bigl(\tau(y-q),\,(\tau-1)(y-q)\bigr)$$

**Example**

For $\tau=0.9$ and a predicted quantile of 120, an actual of 130 gives a loss of $0.9\times10=9$, and an actual of 100 gives $0.1\times20=2$. Under-prediction is penalized more heavily at high quantiles.

The **newsvendor model** covers a single-period decision with unit underage cost $C_u$ (lost margin per unit short) and overage cost $C_o$ (loss per unit left over). The optimal stock is the quantile of demand at the critical ratio:

$$CR=\frac{C_u}{C_u+C_o}$$

**Example**

A product costs $4, sells for $10, and salvages for $2. Then $C_u=\$6$ and $C_o=\$2$, so $CR=6/8=0.75$. If demand is normal with mean 500 and standard deviation 80, the optimal stock is $500+0.6745\times80\approx554$ units. This is the 75th percentile of the forecast distribution, not the mean.

**Conformal prediction** wraps any point forecaster with distribution-free intervals calibrated on held-out errors. Time-series applications require care because exchangeability assumptions do not strictly hold. [Inference: validate coverage in rolling backtests.]

---

### Implementation

The following Python reference computes the worked examples in this reference. It is a teaching sketch. Behavior depends on data, library versions, and initialization choices.

```python
import math
from statistics import NormalDist

import numpy as np


def ses(y, alpha, init=None):
    """Simple exponential smoothing. f[i] is the forecast for period i (0-based);
    the last element is the forecast for the next, unobserved period."""
    f = [y[0] if init is None else init]
    for obs in y:
        f.append(alpha * obs + (1 - alpha) * f[-1])
    return np.array(f)


def accuracy(y, f, scale):
    y, f = np.asarray(y, float), np.asarray(f, float)
    e = y - f                                   # actual minus forecast
    mae = float(np.mean(np.abs(e)))
    return {
        "MAE": mae,
        "RMSE": math.sqrt(float(np.mean(e ** 2))),
        "Bias": float(np.mean(e)),
        "MAPE%": 100 * float(np.mean(np.abs(e) / y)),
        "WAPE%": 100 * float(np.sum(np.abs(e)) / np.sum(y)),
        "Bias%": 100 * float(np.sum(e) / np.sum(y)),
        "MASE": mae / scale,
        "TS": float(np.sum(e)) / mae,
    }


def croston(y, alpha=0.1, sba=False):
    """Croston's method (SBA correction optional), initialized at the first demand."""
    z = p = None
    q = 1                                       # periods since last demand
    for d in y:
        if d > 0:
            if z is None:
                z, p = float(d), float(q)
            else:
                z += alpha * (d - z)
                p += alpha * (q - p)
            q = 1
        else:
            q += 1
    if z is None:
        return 0.0
    rate = z / p
    return rate * (1 - alpha / 2) if sba else rate


def reconcile_ols(S, y_hat):
    """OLS reconciliation: y_tilde = S (S'S)^-1 S' y_hat."""
    S = np.asarray(S, float)
    G = np.linalg.inv(S.T @ S) @ S.T
    return S @ (G @ np.asarray(y_hat, float))


def safety_stock(sigma_e, lead, review, z=1.645):
    return z * sigma_e * math.sqrt(lead + review)


def bullwhip_lb(L, p):
    return 1 + 2 * L / p + 2 * L ** 2 / p ** 2


def pinball(y, q, tau):
    d = y - q
    return max(tau * d, (tau - 1) * d)


def bass_peak(p, q):
    return math.log(q / p) / (p + q), (q - p) / (2 * q)


# Smoothing and accuracy (errors evaluated on weeks 2-6)
y = [100, 110, 90, 120, 105, 115]
f = ses(y, alpha=0.2)
acc = accuracy(y[1:], f[1:6], scale=float(np.mean(np.abs(np.diff(y)))))
print(f"SES forecast for next period: {f[-1]:.3f}")
print(", ".join(f"{k}={v:.3f}" for k, v in acc.items()))

# Intermittent demand
demand = [0, 0, 6, 0, 0, 0, 4, 0, 5, 0, 0, 0]
print(f"Croston={croston(demand):.3f}, SBA={croston(demand, sba=True):.3f}, "
      f"simple mean={np.mean(demand):.3f}")

# Hierarchy: Total = A + B
S = [[1, 1], [1, 0], [0, 1]]
print("Reconciled (Total, A, B):", np.round(reconcile_ols(S, [100, 60, 35]), 3))

# Safety stock from forecast error
print(f"MAD 32 -> sigma {math.sqrt(math.pi / 2) * 32:.1f}; "
      f"safety stock {safety_stock(40, 3, 1):.1f}")

# Bullwhip lower bounds (L=2, p=4 per stage)
for k in (1, 2, 3):
    print(f"{k} stage(s): decentralized={bullwhip_lb(2, 4) ** k:.3f}, "
          f"shared={bullwhip_lb(2 * k, 4):.3f}")

# Probabilistic forecasting
cr = 6 / (6 + 2)
dist = NormalDist(500, 80)
z80 = NormalDist().inv_cdf(0.9)
print(f"Pinball loss: {pinball(130, 120, 0.9):.1f} and {pinball(100, 120, 0.9):.1f}")
print(f"Critical ratio={cr:.2f}, stock quantity={dist.inv_cdf(cr):.1f}, "
      f"80% interval=[{500 - z80 * 80:.1f}, {500 + z80 * 80:.1f}]")

# Lifecycle and price response
t_star, share = bass_peak(0.03, 0.38)
print(f"Bass peak at t={t_star:.2f}, cumulative adoption at peak={share:.3f}")
print(f"Lift for 10% price cut at elasticity 2: {(0.9 ** -2 - 1) * 100:.1f}%")
```

**Output**

```text
SES forecast for next period: 106.155
MAE=10.955, RMSE=12.523, Bias=6.155, MAPE%=10.059, WAPE%=10.144, Bias%=5.699, MASE=0.644, TS=2.809
Croston=1.913, SBA=1.817, simple mean=1.250
Reconciled (Total, A, B): [98.333 61.667 36.667]
MAD 32 -> sigma 40.1; safety stock 131.6
1 stage(s): decentralized=2.500, shared=2.500
2 stage(s): decentralized=6.250, shared=5.000
3 stage(s): decentralized=15.625, shared=8.500
Pinball loss: 9.0 and 2.0
Critical ratio=0.75, stock quantity=554.0, 80% interval=[397.5, 602.5]
Bass peak at t=6.19, cumulative adoption at peak=0.461
Lift for 10% price cut at elasticity 2: 23.5%
```

---

### Governance and Operating Model

| Topic | Recommended practice |
| --- | --- |
| **Single number** | One approved demand plan feeds all downstream functions, with versions archived |
| **Forecast ownership** | Name an owner per product family and per customer segment |
| **Override discipline** | Require rationale, owner, and expiry for every adjustment, and track FVA |
| **Model governance** | Version models, log parameters, monitor drift, and keep a simple benchmark in place |
| **Exception management** | Review by exception using tracking signals and error thresholds, not by reviewing every series |
| **Segmentation** | Apply effort by value and predictability, with automation for stable low-value items and expert review for high-value, volatile ones |
| **Data-sharing agreements** | Specify signal content, frequency, confidentiality, and use limits with trade partners |
| **Calendar discipline** | Complete demand review before supply review and publish before the supply planning cut-off |
| **Measurement independence** | Compute accuracy from frozen snapshots by a function that does not own the forecast |

---

### Failure Modes and Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Forecasting from shipments instead of demand | Stockouts embed into the baseline | Unconstrain history |
| Measuring accuracy at the wrong lag or level | Misleading confidence | Use snapshots at the decision lag and level |
| Using MAPE with low-volume or zero series | Distorted rankings, bias toward under-forecasting | Use WAPE, MASE, or scaled errors, plus bias |
| Ignoring bias | Persistent excess stock or shortages | Track bias and tracking signals, correct systematically |
| Unmanaged overrides | Optimism and gaming enter the plan | FVA tracking, accountability, and incentive alignment |
| Forecasting upstream from batched orders only | Amplified and lagged signal | Add shared POS, rolling forecasts, and VMI |
| Independent forecasts at each hierarchy level | Plans that do not add up | Reconciliation and agreed top-level control totals |
| Treating promotion uplift as fully incremental | Over-forecast, post-promotion overstock | Model dips, cannibalization, and halo |
| Data leakage in backtests | Overstated accuracy that disappears in production | Time-ordered splits, use only information available at forecast time |
| Normal-distribution safety stock for intermittent items | Mis-sized buffers | Use distributions suited to lumpy demand, bootstrapping, or direct quantile forecasts |
| Over-reliance on complex models | Low transparency, maintenance burden | Benchmark against naive and simple smoothing, keep what adds value |
| Single-method strategy | Poor fit across demand profiles | Method selection by demand pattern, with combination |
| No feedback to model selection | Stale parameters, uncorrected drift | Scheduled retraining and monitoring |

---

### Key Performance Indicators

- Forecast accuracy (WAPE or MASE) by lag, hierarchy level, and segment
- Forecast bias and tracking-signal exceptions
- FVA by process step and by contributor
- Calibration (share of actuals inside stated prediction intervals)
- Customer-forecast realization ratio by lag (actual orders divided by customer forecast)
- Share of volume forecast with an intermittent-demand method versus a smooth-demand method
- Forecast-driven inventory: safety stock and days of supply against policy
- Service level (fill rate, cycle service level) against target
- Expedite frequency and premium freight attributable to forecast error
- Demand-plan cycle compliance and snapshot completeness
- Order-to-demand variance ratio at each tier (a bullwhip measure)

**Conclusion**

Demand planning turns an incomplete, delayed, and sometimes censored set of signals into a coherent forecast that every downstream plan can use. The technical foundation is careful data preparation (unconstraining, event flagging), method selection by demand profile, hierarchical reconciliation, and honest measurement at the right lag and level. The organizational foundation is a consensus process that tracks forecast value added, controls bias, and gives one number to supply planning, inventory, and finance. In tiered structures, the deeper a supplier sits, the more its forecast depends on a transformed signal (orders, schedules, and shared forecasts). Sharing downstream demand, agreeing on firm and flexible horizons, and feeding capacity constraints back upstream reduce distortion without eliminating it. Probabilistic forecasts then connect accuracy directly to stocking decisions through quantiles and critical ratios. All parameters, thresholds, and rules of thumb above are starting points to calibrate against local data and backtests.

**Related Topics**

- Planning hierarchy, horizons, and time fences
- Sales and operations planning and integrated business planning
- Safety stock optimization under non-normal and intermittent demand
- Hierarchical and temporal forecast reconciliation methods
- Intermittent demand forecasting and spare-parts planning
- Collaborative planning, forecasting, and replenishment (CPFR) and vendor-managed inventory
- Bullwhip effect measurement and mitigation
- Promotion planning, price elasticity, and demand shaping
- Demand sensing architectures and data pipelines
- Probabilistic forecasting, quantile regression, and conformal prediction
- New product forecasting and lifecycle management
- Forecast value added analysis and planning process governance
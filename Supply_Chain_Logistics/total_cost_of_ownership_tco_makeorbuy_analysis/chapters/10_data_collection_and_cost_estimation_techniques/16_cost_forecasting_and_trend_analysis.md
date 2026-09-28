## Cost Forecasting and Trend Analysis


### Overview

Cost forecasting and trend analysis project historical and current cost data forward across the evaluation horizon of a Total Cost of Ownership (TCO) or Make-or-Buy analysis, converting a static cost snapshot into a multi-year projection that accounts for inflation, learning curves, technology change, and market dynamics. Because TCO comparisons typically span 3–10 years, even small forecasting errors compound substantially, making the choice of forecasting method and the handling of uncertainty as important to the analysis as the underlying cost data itself.

**Key Points**

- A TCO model that uses only current-year cost figures without forward projection systematically misrepresents the comparison whenever the "make" and "buy" options have different cost trajectories over time.
- Forecasting methods range from simple trend extrapolation to statistical time-series models to structured expert judgment, and the appropriate method depends on data availability and cost volatility.
- All cost forecasts should be expressed with explicit uncertainty (ranges or confidence intervals), not single-point estimates, given the compounding effect of forecast error over a multi-year horizon.
- Time value of money (discounting) must be applied when comparing cost streams across years, since a dollar of cost in year 5 is not economically equivalent to a dollar of cost in year 1.

### Why Forecasting Matters in TCO/Make-or-Buy

A build ("make") option often has a front-loaded cost profile (high development cost, lower ongoing cost), while a buy option often has a flatter, subscription-based profile (lower upfront cost, recurring fees that may escalate). Comparing only Year 1 costs, or applying a flat annual cost with no trend adjustment, can materially distort which option is actually less expensive over the full evaluation horizon.

```mermaid
flowchart LR
    A[Year 1 snapshot cost comparison] --> B[Systematically misleading if cost trajectories differ]
    C[Multi-year forecasted cost comparison] --> D[Captures true lifecycle cost difference]
```

### Forecasting Methods

#### 1. Trend Extrapolation (Linear and Compound Growth)

**Linear trend**: Assumes a constant absolute change per period, suitable for costs with a stable, non-compounding driver.

$$C_t = C_0 + (b \times t)$$

Where $C_0$ is the base-year cost, $b$ is the estimated absolute annual change, and $t$ is the number of periods forward.

**Compound growth trend**: Assumes a constant percentage change per period, more appropriate for costs driven by inflation, wage growth, or market pricing power (e.g., vendor subscription fee escalation).

$$C_t = C_0 \times (1 + g)^t$$

Where $g$ is the estimated annual growth rate.

**Example**

A vendor SaaS subscription costs $50,000 in Year 1 with a contractually stated 5% annual escalation clause:

| Year | Cost |
| --- | --- |
| 1 | $50,000 |
| 2 | $52,500 |
| 3 | $55,125 |
| 4 | $57,881 |
| 5 | $60,775 |

$$C_5 = 50{,}000 \times (1.05)^4 = \$60{,}775$$

#### 2. Regression-Based Forecasting

When cost is driven by a measurable underlying variable (usage volume, headcount, transaction count) rather than time alone, regression models the cost as a function of that driver rather than extrapolating a time trend directly.

$$C = \beta_0 + \beta_1 X_1 + \beta_2 X_2 + \dots + \varepsilon$$

Where $X_i$ are driver variables (e.g., number of users, transaction volume) and $\beta_i$ are coefficients estimated from historical data via ordinary least squares. This is particularly relevant for usage-based "buy" pricing models (e.g., per-API-call or per-seat vendor pricing), where projected cost depends on forecasted business growth rather than a fixed time trend.

**Example**: A per-seat licensing cost of $120/user/year with a forecasted user base growing from 200 to 350 over 3 years produces a cost forecast driven by the headcount growth curve rather than a flat percentage escalation, requiring the headcount forecast itself as an input.

#### 3. Time-Series Statistical Methods

For costs with sufficient historical data points (typically 20+ periods) and evidence of seasonality, autocorrelation, or non-stationarity, more formal time-series methods may be warranted:

- **Moving average / exponential smoothing**: Weights recent observations more heavily than distant ones, suited to costs with local trend shifts.
- **ARIMA (AutoRegressive Integrated Moving Average)**: Models the cost series' own autocorrelation structure; appropriate when enough historical periods exist to reliably fit the model's parameters.
- [Inference] For most organizational TCO exercises, the available historical cost data series is too short (often under 10 annual observations) to reliably fit a full ARIMA model; simpler trend or regression methods are typically more defensible in practice unless a genuinely long, clean cost history exists.

#### 4. Structured Expert Judgment (Delphi / Three-Point Estimation)

Where historical data is sparse, unavailable, or a structural break is anticipated (e.g., forecasting the cost of an emerging technology with no cost history), forecasts rely on expert elicitation rather than statistical extrapolation.

**Three-point (PERT) estimation**:

$$C_{expected} = \frac{C_{optimistic} + 4C_{most\ likely} + C_{pessimistic}}{6}$$

This produces a single expected-value estimate from a low/likely/high range — the same range-based elicitation format commonly gathered through structured interviews with subject-matter experts, refreshed here: a concise technique for eliciting bounded numeric estimates from SMEs when historical or system-of-record data does not exist.

### Handling Inflation and Escalation

#### General Price Inflation vs. Category-Specific Escalation

Cost forecasts should distinguish between broad economy-wide inflation (e.g., a consumer or producer price index) and cost-category-specific escalation, which can diverge substantially — software licensing costs, cloud infrastructure costs, and specialized labor costs frequently do not track general inflation indices closely.

$$C_t = C_0 \times (1 + i_{general})^t \times (1 + e_{category})^t$$

Where $i_{general}$ is general inflation and $e_{category}$ is an additional category-specific escalation factor (which may be positive, e.g., specialized cybersecurity labor, or negative, e.g., commodity hardware cost deflation from Moore's-Law-driven price declines).

[Unverified] Specific escalation rates for a given cost category (e.g., "cloud compute costs decline X% per year") vary by market segment, vendor, and time period, and should be sourced from current market data or vendor pricing history rather than assumed as a fixed universal rate.

### Discounting: Present Value of Multi-Year Cost Streams

Because TCO compares cost streams spanning multiple years, costs must be converted to a common time basis using a discount rate before summing or comparing across options.

$$PV = \sum_{t=0}^{n} \frac{C_t}{(1 + r)^t}$$

Where $r$ is the organization's discount rate (often its weighted average cost of capital, or a standard rate specified by internal finance policy for capital budgeting purposes), and $C_t$ is the forecasted (nominal) cost in year $t$.

**Example**

Comparing two forecasted 3-year cost streams at a 6% discount rate:

| Year | Make: Nominal Cost | Make: PV | Buy: Nominal Cost | Buy: PV |
| --- | --- | --- | --- | --- |
| 1 | $120,000 | $113,208 | $70,000 | $66,038 |
| 2 | $40,000 | $35,600 | $73,500 | $65,412 |
| 3 | $42,000 | $35,270 | $77,175 | $64,808 |
| **Total** | $202,000 | **$184,078** | $220,675 | **$196,258** |

Despite the "buy" option having a higher nominal total, comparing on a present-value basis is necessary for a like-for-like comparison; in this illustrative example the ranking happens to hold under both nominal and discounted totals, but that will not always be the case, which is precisely why discounting matters.

### Uncertainty and Scenario Analysis

Because point-estimate forecasts compound in error over multi-year horizons, forecasted TCO figures should be presented with explicit uncertainty bounds rather than as single numbers.

#### Scenario Bands

Constructing low/base/high forecast scenarios (often using the three-point estimation approach at each forecast driver) produces a forecast range rather than a false-precision point figure.

```mermaid
flowchart TD
    A[Base-case cost drivers: growth rate, escalation, usage forecast] --> B[Base scenario forecast]
    C[Optimistic assumptions: lower growth, favorable market pricing] --> D[Low scenario forecast]
    E[Pessimistic assumptions: higher growth, adverse escalation] --> F[High scenario forecast]
    B --> G[Present as forecast range, not single point]
    D --> G
    F --> G
```

#### Sensitivity Analysis

Identifies which forecast input variables have the greatest effect on total forecasted TCO, allowing analysts to prioritize refinement effort on the highest-leverage assumptions rather than treating all inputs as equally uncertain. A tornado diagram is a common way to visualize sensitivity, ranking input variables by the magnitude of their effect on the total forecast when varied across their plausible range.

### Consolidated Forecasting Workflow

```mermaid
flowchart TD
    A[Gather historical cost data and cost drivers] --> B{Sufficient historical data and stable pattern?}
    B -- Yes --> C[Trend extrapolation or regression-based forecast]
    B -- No / structural change expected --> D[Structured expert judgment: three-point estimation]
    C --> E[Apply category-specific escalation and general inflation]
    D --> E
    E --> F[Discount nominal forecasts to present value]
    F --> G[Construct low/base/high scenario bands]
    G --> H[Sensitivity analysis on key drivers]
    H --> I[Forecasted, discounted, range-bound TCO comparison]
```

### Common Pitfalls

- Comparing "make" vs. "buy" using only current-year (Year 1) costs, ignoring divergent cost trajectories over the evaluation horizon.
- Applying general inflation indices uniformly across all cost categories rather than using category-specific escalation rates where they diverge materially from general inflation.
- Omitting discounting entirely and summing nominal costs across years, which biases the comparison toward whichever option has costs weighted further in the future.
- Presenting a single-point forecast without a low/high range, creating false confidence in a projection that inherently compounds uncertainty over multiple years.
- Using a statistical time-series method (e.g., ARIMA) on a historical data series too short to reliably estimate its parameters, producing an overfit and unreliable forecast.
- Failing to revisit and update forecasts as actual costs are realized during the evaluation period, treating the initial forecast as static rather than iteratively refined.

**Next Steps / Related Topics**

- Interviews, Surveys, and Workshops
- Estimating Labor, Overhead, and Facility Costs
- Discounted Cash Flow and Net Present Value in TCO
- Contingency and Risk Loading in TCO Models
- Sensitivity Analysis and Tornado Diagrams
- Building the Baseline (Status-Quo) Cost Model
- Scenario Planning for Make-or-Buy Decisions
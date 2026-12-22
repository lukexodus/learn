## Loss Estimation Methods and Forward Looking Scenarios


### Overview and Purpose

Both IFRS 9 and ASC 326 (CECL) require credit loss allowances to be forward-looking estimates. Neither standard prescribes a single estimation technique. They set measurement objectives, and the entity chooses methods that meet them for each portfolio. Two linked questions therefore dominate practice:

1. **Which loss estimation method fits the portfolio and the available data?** Options include probability of default / loss given default / exposure at default (PD/LGD/EAD) models, loss-rate and cohort methods, roll-rate and vintage analysis, provision matrices, discounted cash flow (DCF) models and expert-judgement approaches.
2. **How are reasonable and supportable forecasts of future economic conditions converted into loss estimates?** This covers macroeconomic scenario design, scenario weighting, satellite models linking macro variables to credit risk parameters, and reversion to long-run averages.

Refresher: **Expected credit loss (ECL)** is the probability-weighted, time-value-adjusted estimate of the shortfall between contractual cash flows due and cash flows expected to be received. A **forward-looking scenario** is an internally consistent path of macroeconomic and market variables used to condition credit risk parameters.

**Key Points**

- Loss estimation decomposes into **PD, LGD and EAD** (or equivalent loss-rate constructs), each of which must be **point-in-time (PIT)** and **forward-looking** for accounting purposes.
- Methods differ in **data demands, granularity and responsiveness** to macro conditions. No method is universally superior, and method choice must be documented and justified by portfolio characteristics.
- Because loss outcomes are generally **non-linear** in macro variables, a single base-case forecast typically **understates** expected loss. Multiple weighted scenarios, or an equivalent non-linear model, address this.
- Forecast conditions are only reliable for a limited horizon, so a **reversion** approach is needed for later periods.
- **Post-model adjustments (overlays)** capture risks the models cannot, but they require governance, evidence and periodic release rules.
- Back-testing, validation and sensitivity analysis are essential controls, because the estimates are judgemental and open to bias.
- The same discretion that makes ECL responsive also makes it a recurring target for **earnings management**, so forensic review concentrates on scenario selection, weights, model changes and overlays.

### Standards Requirements on Methods and Forward-looking Information

| Dimension | IFRS 9 | ASC 326-20 (CECL) |
| --- | --- | --- |
| Measurement objective | Unbiased, probability-weighted amount, discounted at the effective interest rate, using reasonable and supportable information | Lifetime expected credit losses reflecting the risk of loss, even if remote |
| Prescribed method | None; models may be simple where adequate | None; the codification illustrates loss-rate, PD, DCF, ageing and vintage methods |
| Multiple scenarios | Required in substance: an evaluation of a range of possible outcomes, though not every scenario must be modelled | Not required; many entities use them |
| Forward-looking information | Past events, current conditions and forecasts of future economic conditions | Past events, current conditions and reasonable and supportable forecasts |
| Beyond the forecast horizon | Entity judgement; no mandated reversion approach | Revert to historical loss information, immediately or on a rational and systematic basis |
| Discounting | Required (effective interest rate) | Not required; permitted within DCF methods |
| Qualitative / post-model adjustments | Permitted and expected where model limitations exist | Permitted; commonly called Q-factors |
| Information search | Reasonable and supportable information available without undue cost or effort | Reasonable and supportable information; no exhaustive search required |

Paragraph-level references (IFRS 9 5.5.17 and B5.5.42 onwards; ASC 326-20-30-9 and the ASC 326-20-55 illustrations) should be confirmed against the current standards text when cited.

### Credit Risk Parameter Building Blocks

#### Probability of Default (PD)

PD is the probability that an obligor defaults within a stated horizon. Accounting ECL needs a **term structure** of PDs over the expected life.

$$CPD_t = 1 - S_t, \qquad mPD_t = CPD_t - CPD_{t-1}, \qquad h_t = \frac{mPD_t}{S_{t-1}}$$

where $CPD_t$ is cumulative PD to period $t$, $S_t$ is the survival probability, $mPD_t$ is the marginal (unconditional) PD and $h_t$ is the conditional (hazard) default rate.

Conversion between horizons, assuming a constant hazard within the year:

$$PD_{m} = 1 - (1 - PD_{a})^{1/12}$$

**Through-the-cycle (TTC) versus point-in-time (PIT).** Regulatory capital models typically use TTC PDs that are smoothed across the economic cycle. Accounting ECL requires PIT PDs that reflect current and forecast conditions. TTC PDs therefore need a PIT conversion, along with removal of regulatory conservatism or floors.

#### Loss Given Default (LGD)

LGD is the share of exposure lost if default occurs, net of recoveries, discounted, and net of recovery costs.

$$LGD = 1 - \frac{\sum_{t}\frac{R_t - C_t}{(1+r)^{t}}}{EAD}$$

where $R_t$ are recoveries, $C_t$ are workout costs and $r$ is the discount rate (the effective interest rate for IFRS 9). For secured exposures, a collateral-based approximation is:

$$LGD \approx \max\left(0,\ \frac{EAD - V\,(1-h)}{EAD}\right)$$

where $V$ is collateral value and $h$ is the haircut (including time to realise and selling costs). Collateral values, and therefore LGD, are themselves macro-sensitive and should be conditioned on scenarios, particularly for real estate lending.

Cure rates (the proportion of defaulted accounts that return to performing) and the **downturn versus PIT** distinction matter here, since regulatory downturn LGDs are generally more conservative than accounting LGDs.

#### Exposure at Default (EAD)

$$EAD = Drawn + CCF \times Undrawn$$

where $CCF$ is the credit conversion factor. For amortising loans, EAD at each future period follows the contractual schedule adjusted for **prepayments**:

$$CPR = 1 - (1 - SMM)^{12}$$

where $SMM$ is the single monthly mortality (prepayment) rate. Lifetime EAD must reflect the expected life, including behavioural life for revolving products where the standards permit it.

#### Lifetime ECL Assembly

$$ECL = \sum_{t=1}^{T} mPD_t \times LGD_t \times EAD_t \times DF_t, \qquad DF_t = \frac{1}{(1+EIR)^{t}}$$

For IFRS 9 Stage 1 assets the sum is truncated at 12 months. CECL does not require discounting, so $DF_t = 1$ unless a DCF method is chosen.

### Loss Estimation Methods

#### Method Overview

| Method | Core idea | Data needs | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| PD/LGD/EAD (parametric) | Model each component separately and combine | Obligor-level default, recovery and exposure history | Granular, links directly to macro drivers, supports stage and SICR assessment | Model risk, data-intensive, weak for low-default portfolios |
| Loss-rate (cohort / cumulative) | Apply historical loss rates to balances | Charge-off and balance history | Simple, transparent | Backward-looking; needs explicit forward-looking adjustment |
| Weighted-average remaining maturity (WARM) | Annual loss rate × remaining life | Annual charge-off rates and amortisation | Simple, popular for community lenders | Crude treatment of timing and macro sensitivity |
| Roll-rate / flow-rate | Track migration across delinquency buckets to charge-off | Monthly delinquency status | Good for revolving and consumer portfolios | Short-horizon in nature, sensitive to collection strategy |
| Vintage analysis | Cumulative loss curves by origination cohort | Origination date, loss history | Captures seasoning and underwriting changes | Needs long history; extrapolation to unseen conditions |
| Provision matrix (ageing schedule) | Loss rates by days-past-due bucket | Invoice-level ageing and write-offs | Practical for receivables and contract assets | Segmentation and forecast adjustment can be weak |
| Transition (Markov) matrix | Probabilistic migration between rating states | Rating histories | Produces full PD term structure | Markov assumption (no memory), rating-system dependence |
| Survival / hazard models | Time-to-default modelling with covariates | Panel data with time-varying covariates | Natural lifetime PD, handles censoring | Complex; requires specialist skills |
| Discounted cash flow (DCF) | Allowance = amortised cost − PV of expected cash flows | Cash flow forecasts | Explicit time value, suits individually assessed assets | Cash flow forecasts are judgemental |
| Structural / market-implied | Infer PD from equity or spreads | Market data | Forward-looking by construction | Risk-neutral measures overstate real-world PD; needs adjustment |
| Expert judgement / scorecards | Structured judgemental assessment | Credit files, benchmarks | Usable where data is sparse | Subjective, bias-prone |

```mermaid
flowchart TD
    A["Portfolio to be assessed"] --> B{"Sufficient default and loss history?"}
    B -- "No" --> C{"Externally rated or market-priced?"}
    C -- "Yes" --> D["External rating transitions, spread-implied or structural PD with adjustments"]
    C -- "No" --> E["Proxy data, expert judgement, low-default techniques, conservative documentation"]
    B -- "Yes" --> F{"Obligor-level data and macro sensitivity needed?"}
    F -- "Yes" --> G["PD/LGD/EAD models with macro satellite models"]
    F -- "No" --> H{"Receivables or short-dated homogeneous assets?"}
    H -- "Yes" --> I["Provision matrix or ageing schedule with forward-looking adjustment"]
    H -- "No" --> J{"Revolving or delinquency-driven?"}
    J -- "Yes" --> K["Roll-rate or flow-rate model"]
    J -- "No" --> L["Vintage or cumulative loss-rate method"]
```

#### Transition (Markov) Matrices

If obligors are classified into rating states with a one-period transition matrix $M$ (default as an absorbing state), the state distribution after $t$ periods starting from distribution $\pi_0$ is:

$$\pi_t = \pi_0 \, M^{t}$$

Cumulative PD at $t$ is the default-state probability in $\pi_t$. Forward-looking conditioning is done by using **scenario-specific transition matrices** (or by shifting the matrix using a credit cycle index). The Markov property (future migration depends only on the current state) is an approximation. Rating momentum and duration effects are well documented, so this simplification should be tested.

#### Roll-rate (Flow-rate) Method

$$LossRate_{b} = \left(\prod_{i=b}^{n-1} r_{i \to i+1}\right) \times Severity$$

where $r_{i \to i+1}$ is the observed roll rate from delinquency bucket $i$ to $i+1$ and $n$ is the charge-off bucket. Forward-looking adjustment is done by conditioning each roll rate on macro variables (for example unemployment). Because the loss rate is a product of rates, a proportional shift in each roll rate **compounds** across buckets, so early buckets are amplified most.

#### Vintage (Cohort) Analysis

Cumulative loss rates are plotted by months since origination for each origination cohort. Projected losses on an unseasoned vintage use a seasoning curve scaled by cohort-specific factors (underwriting quality, macro conditions at origination, forecast conditions).

$$ECL_{vintage} = OriginalBalance \times \left[CL(T) - CL(a)\right] \times (1 + ForecastAdj)$$

where $CL(a)$ is the cumulative loss rate at age $a$ and $CL(T)$ is the ultimate cumulative loss rate.

#### Structural and Market-implied PDs

For large corporates and traded debt, two approaches are common.

Merton-type structural model (distance to default):

$$DD = \frac{\ln(V/D) + (\mu - \tfrac{1}{2}\sigma^{2})T}{\sigma\sqrt{T}}, \qquad PD = \Phi(-DD)$$

where $V$ is asset value, $D$ is the default point, $\mu$ is asset drift, $\sigma$ is asset volatility, $T$ is horizon and $\Phi$ is the standard normal distribution function. Asset value and volatility are not directly observable and are inferred from equity data.

Spread-implied (reduced-form) approximation:

$$\lambda \approx \frac{s}{1 - R}$$

where $s$ is the credit spread, $R$ is the recovery rate and $\lambda$ is the default intensity. Spreads embed a **risk premium** and liquidity components, so the resulting risk-neutral PD generally exceeds the real-world PD relevant to accounting ECL. Use requires calibration to historical default experience. [Inference] Many institutions therefore use market-implied PDs as a directional forward-looking indicator rather than as a direct ECL input.

#### Low-default Portfolios

Where defaults are rare or absent (sovereigns, banks, project finance, highly rated corporates), historical rates give zero or unstable PDs, but both standards require the risk of loss to be reflected even when remote. Approaches include:

- External rating agency default and transition studies mapped to internal grades
- Pooling across similar portfolios to increase the observation count
- Confidence-bound techniques, for example the upper bound for zero observed defaults among $n$ obligors at confidence $\gamma$:

$$PD_{upper} = 1 - (1-\gamma)^{1/n}$$

Because accounting ECL requires an unbiased estimate, a conservative upper bound is not itself a best estimate and must be scaled or calibrated. The choice of confidence level is a judgement that must be documented.

### Forward-looking Scenario Framework

#### Process Overview

```mermaid
flowchart LR
    A["Select macro variables and sources"] --> B["Define scenarios and horizons"]
    B --> C["Assign probability weights"]
    C --> D["Satellite models link macro variables to PD, LGD, EAD or loss rates"]
    D --> E["Scenario-specific lifetime ECL by exposure or segment"]
    E --> F["Probability-weighted ECL"]
    F --> G["Post-model adjustments and overlays"]
    G --> H["Governance approval, sensitivity analysis, disclosure"]
    H --> I["Back-testing and recalibration"]
    I --> A
```

#### Step 1: Macro Variable Selection

| Category | Examples |
| --- | --- |
| Real activity | GDP growth, unemployment rate, industrial production, retail sales |
| Prices and rates | Inflation, policy rates, yield curve, mortgage rates |
| Asset prices | House price index, commercial real estate price index, equity indices |
| Credit conditions | Credit spreads, bank lending standards, household debt service ratio |
| Commodities and FX | Oil price, commodity indices, exchange rates (for export-dependent or foreign-currency borrowers) |
| Sector indicators | Sector output, occupancy rates, freight indices, tourism arrivals |
| Idiosyncratic or emerging | Climate transition and physical risk, regulatory change, geopolitical shocks, pandemics |

Selection criteria include economic intuition, statistical significance, data availability and stability, and availability of reliable external forecasts. Variables should be chosen **by portfolio**, since unemployment explains retail losses better than it explains project finance losses.

#### Step 2: Scenario Design

| Approach | Description | Considerations |
| --- | --- | --- |
| Narrative-based | Defined economic stories (for example recession, stagflation, strong recovery) converted into variable paths | Intuitive for governance; weights are harder to justify statistically |
| Statistical / Monte Carlo | Large simulated set of paths with weights from the simulated distribution | More rigorous probability weighting; more model risk and opacity |
| Percentile-based | Scenarios pinned to percentiles of a forecast distribution (for example 10th, 50th, 90th) | Transparent link between severity and weight |
| Externally sourced | Central bank, regulator, consensus or vendor scenarios | Independent; may not fit the entity's portfolio or geography |

Practice varies, but three to five scenarios are common for base, upside and one or more downside cases. [Inference] Using two downside scenarios of different severity can better capture the right tail than one. Scenario design should be consistent across all portfolios and with the entity's budgeting, stress testing and public statements, and any divergence must be explained.

Key consistency checks:

- Internal coherence of variables (a deep recession should not accompany rising house prices without explanation)
- Alignment of the **base case** with the most likely outcome, not with the entity's targets
- A **downside** that is credible but not an extreme tail, and an **upside** of symmetric plausibility, unless the distribution is genuinely skewed
- Documented forecast sources and dates, and reasons for deviating from the sources

#### Step 3: Scenario Weighting

$$ECL_{weighted} = \sum_{s=1}^{S} w_s \, ECL_s, \qquad \sum_{s=1}^{S} w_s = 1$$

Weights represent the likelihood of each scenario and must be consistent with the severity assigned. Weights should change when the economic outlook changes, and not otherwise. Common derivation methods:

| Method | Description |
| --- | --- |
| Judgemental committee | Weights set by an approved forum using economic evidence |
| Distribution-based | Weights derived from areas under a forecast distribution |
| Historical frequency | Weights based on the historical frequency of comparable states of the economy |
| Vendor / external probabilities | Weights supplied by an external forecaster |

**Non-linearity.** If loss is a convex function $f$ of a macro variable $X$, then by Jensen's inequality:

$$E[f(X)] \ge f(E[X])$$

so the probability-weighted ECL exceeds the ECL computed on the expected (base) scenario. The gap grows with scenario dispersion and convexity of the loss function. [Inference] A single base scenario is most likely to be inadequate for portfolios with high leverage, collateral cliffs or covenant-driven defaults.

#### Step 4: Satellite Models

Satellite models translate macro paths into credit risk parameters.

| Model type | Typical form | Typical use |
| --- | --- | --- |
| Logit / probit regression | $\ln\frac{DR_t}{1-DR_t}=\beta_0+\sum_k \beta_k x_{k,t}$ | Default rates for retail and corporate segments |
| Linear regression on loss rates | $LR_t=\alpha+\sum_k\beta_k x_{k,t}+\varepsilon_t$ | Net charge-off rates |
| Distributed lag / ARDL | Includes lagged macro variables | When credit risk reacts with a delay |
| Vector autoregression (VAR / VECM) | Joint dynamics of macro and credit variables | Larger institutions, scenario generation |
| Credit-cycle index (Z-factor) | Single systematic factor linking PD to the cycle | PIT conversion of TTC PDs |
| Hybrid with expert overlay | Statistical fit plus judgemental adjustment | Sparse data, structural breaks |

For the logit form, the default rate is recovered as:

$$DR_t = \frac{1}{1 + e^{-\left(\beta_0 + \sum_k \beta_k x_{k,t}\right)}}$$

**Single-factor (Vasicek) PIT conversion.** For TTC PD, asset correlation $\rho$ and standardised systematic factor $Z$ (positive in favourable conditions):

$$PD_{PIT}(Z) = \Phi\left(\frac{\Phi^{-1}(PD_{TTC}) - \sqrt{\rho}\,Z}{\sqrt{1-\rho}}\right)$$

The factor $Z$ is linked to macro variables by regression, so macro scenarios produce scenario-specific $Z$ values.

Model-development issues that affect reliability: spurious correlation, non-stationary series, structural breaks (for example pandemic-era government support that decoupled unemployment from defaults), short data windows that omit a downturn, over-fitting, multicollinearity among macro variables, and model performance outside the observed range. [Inference] After structural breaks, entities commonly rely more heavily on expert judgement and overlays until relationships re-establish.

#### Step 5: Horizon and Reversion

Forecasts are reliable only for a limited period (commonly a few years). Beyond the forecast horizon:

- **IFRS 9:** the entity applies judgement and typically converges toward long-run (through-the-cycle) averages.
- **CECL:** the entity reverts to historical loss information, immediately or on a rational and systematic basis (for example straight-line).

The forecast horizon, reversion period and reversion method are judgements that drive lifetime ECL for longer-dated assets and should be disclosed (CECL) or explained (IFRS 7).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img" aria-label="Illustrative scenario paths and reversion">
<title>Illustrative Scenario Paths and Reversion (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Illustrative Scenario Paths and Reversion (svg_diagram)</text>
<rect x="80" y="45" width="320" height="205" fill="#e8f0fe" stroke="none" />
<rect x="400" y="45" width="160" height="205" fill="#fff4e0" stroke="none" />
<rect x="560" y="45" width="160" height="205" fill="#e6f4ea" stroke="none" />
<line x1="80" y1="250" x2="720" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="45" x2="80" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="150" x2="720" y2="150" stroke="#777777" stroke-width="1" stroke-dasharray="5,4" />
<polyline points="80,150 160,90 240,68 320,100 400,125 480,140 560,150 720,150" fill="none" stroke="#c62828" stroke-width="2.5" />
<polyline points="80,150 160,140 240,135 320,140 400,145 480,148 560,150 720,150" fill="none" stroke="#1a56b0" stroke-width="2.5" />
<polyline points="80,150 160,190 240,208 320,190 400,170 480,158 560,150 720,150" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="240" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Downside</text>
<text x="240" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Base</text>
<text x="240" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Upside</text>
<text x="240" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Forecast period</text>
<text x="480" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Reversion period</text>
<text x="640" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Long-run average</text>
<text x="30" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" transform="rotate(-90 30 150)">Unemployment rate (illustrative)</text>
<text x="390" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scenarios diverge during the forecast period, converge during reversion, then follow the historical average</text>
</svg>

#### Step 6: Post-model Adjustments (Overlays)

Overlays address risks the models cannot capture, for example emerging sector stress, new product or geography, data limitations, model deficiencies, concentration effects, climate-related risks, or government support measures that distort observed behaviour.

Good-practice features:

- A documented **trigger and methodology** for each overlay, with quantification linked to evidence
- **Approval** by an appropriate committee, with explicit **expiry or review dates**
- **Release criteria** tied to observable improvements, or to model recalibration absorbing the effect
- No double counting with model forecasts or scenario severity
- Disclosure of the nature and size of significant overlays

#### Step 7: Stage and SICR Interaction (IFRS 9)

Scenario-conditioned lifetime PDs feed the significant increase in credit risk (SICR) test. A deteriorating macro outlook can therefore both raise ECL within a stage and move exposures from Stage 1 to Stage 2. For collective staging, entities may transfer a portion of a portfolio when individual information lags the deterioration. CECL has no staging, so scenarios affect only the measurement of the lifetime allowance.

### Worked Examples

#### Example 1: PD Term Structure from a Transition Matrix

**Example**

A portfolio has three states: Performing (P), Watch (W) and Default (D, absorbing). The annual transition matrix $M$ is:

| From \ To | P | W | D |
| --- | --- | --- | --- |
| P | 0.93 | 0.05 | 0.02 |
| W | 0.20 | 0.65 | 0.15 |
| D | 0 | 0 | 1.00 |

An obligor starts in P, so $\pi_0 = (1, 0, 0)$.

| Year | P | W | D (cumulative PD) | Marginal PD |
| --- | --- | --- | --- | --- |
| 1 | 0.9300 | 0.0500 | 0.0200 | 2.00% |
| 2 | 0.8749 | 0.0790 | 0.0461 | 2.61% |
| 3 | 0.829457 | 0.095095 | 0.075448 | 2.9348% |

Year-2 values: $P = 0.93\times0.93 + 0.05\times0.20 = 0.8749$; $W = 0.93\times0.05 + 0.05\times0.65 = 0.0790$; $D = 0.02 + 0.93\times0.02 + 0.05\times0.15 = 0.0461$.

Hazard rates:

$$h_2 = \frac{0.0261}{1 - 0.02} \approx 2.66\%, \qquad h_3 = \frac{0.029348}{1 - 0.0461} \approx 3.08\%$$

**Output**

The cumulative PD rises from 2.00% to 7.54% over three years. The marginal PD increases each year, which reflects migration through the Watch state. A flat annual PD of 2% would understate the three-year cumulative PD (about 5.88%).

#### Example 2: 12-month versus Lifetime ECL

**Example**

Using the marginal PDs from Example 1, a three-year bullet loan has EAD of $1,000,000, LGD of 45%, EIR of 5%, and defaults assumed at year end.

| Year | $mPD_t$ | Loss before discounting | $DF_t$ | Discounted ECL |
| --- | --- | --- | --- | --- |
| 1 | 2.00% | $9,000.00 | 0.952381 | $8,571.43 |
| 2 | 2.61% | $11,745.00 | 0.907029 | $10,653.06 |
| 3 | 2.9348% | $13,206.60 | 0.863838 | $11,408.35 |
| **Total lifetime** |  |  |  | **$30,632.84** |

**Output**

Under IFRS 9, a Stage 1 allowance is the 12-month ECL of $8,571.43, and a Stage 2 allowance is the lifetime ECL of $30,632.84. Under CECL, the allowance is lifetime from day one (and undiscounted if a non-DCF method is chosen, giving $33,951.60 on these inputs).

#### Example 3: Point-in-time Conversion with a Single Systematic Factor

**Example**

TTC PD is 2.00%, asset correlation $\rho = 0.12$. Three standardised credit-cycle states are used, where positive $Z$ is favourable.

$$\Phi^{-1}(0.02) \approx -2.0537, \quad \sqrt{\rho} \approx 0.3464, \quad \sqrt{1-\rho} \approx 0.9381$$

| Scenario | $Z$ | Argument of $\Phi$ | PIT PD |
| --- | --- | --- | --- |
| Downside | -1.0 | $(-2.0537 + 0.3464)/0.9381 = -1.820$ | 3.44% |
| Base | 0.0 | $-2.0537/0.9381 = -2.189$ | 1.43% |
| Upside | +1.0 | $(-2.0537 - 0.3464)/0.9381 = -2.559$ | 0.53% |

**Output**

A one-standard-deviation adverse shock raises PD by 2.01 percentage points versus the base, while a one-standard-deviation favourable shock lowers it by only 0.90 percentage points. This **asymmetry** is the reason symmetric treatment of scenarios understates expected loss. The 1.43% base-case PD is below the 2.00% TTC PD because the TTC figure is an average across the whole distribution of cycle states.

#### Example 4: Probability-weighted ECL with Scenario-dependent PD and LGD

**Example**

A 12-month exposure of $10,000,000 is assessed under three scenarios, using the PIT PDs from Example 3 and LGDs that vary with collateral values.

| Scenario | Weight | PD | LGD | ECL |
| --- | --- | --- | --- | --- |
| Upside | 25% | 0.53% | 35% | $18,550 |
| Base | 50% | 1.43% | 40% | $57,200 |
| Downside | 25% | 3.44% | 50% | $172,000 |

$$ECL_{weighted} = 0.25(18{,}550) + 0.50(57{,}200) + 0.25(172{,}000) = 4{,}637.50 + 28{,}600 + 43{,}000 = 76{,}237.50$$

**Output**

The weighted ECL of $76,237.50 is 33\% above the base-case ECL of $57,200. Both PD and LGD move adversely together in the downside, which compounds the effect. Discounting is ignored for simplicity.

#### Example 5: Satellite Model with Macro Scenarios

**Example**

A calibrated logit model for a retail portfolio's annual default rate is:

$$\ln\frac{DR}{1-DR} = -4.20 + 0.18\,\Delta UR - 0.04\,HPIg$$

where $\Delta UR$ is the change in unemployment (percentage points) and $HPIg$ is house price growth (%).

| Scenario | Weight | $\Delta UR$ | $HPIg$ | Logit | Default rate |
| --- | --- | --- | --- | --- | --- |
| Base | 50% | 0 | +3% | -4.32 | 1.31% |
| Downside | 30% | +3 | -10% | -3.26 | 3.70% |
| Upside | 20% | -1 | +6% | -4.62 | 0.98% |

$$DR_{weighted} = 0.50(1.3126\%) + 0.30(3.697\%) + 0.20(0.9756\%) \approx 1.96\%$$

**Output**

The weighted default rate of about 1.96% is roughly 49% above the base-case rate. The model assumes the estimated coefficients hold in the downside range, which may lie outside the data used for estimation, so the downside result should be treated as an extrapolation.

#### Example 6: Roll-rate Method with Forward-looking Amplification

**Example**

Observed monthly roll rates are: Current to 30 days 6%, 30 to 60 days 30%, 60 to 90 days 55%, and 90 days to charge-off 80%. Loss severity on charge-off is 85%. A forecast of rising unemployment is judged to raise every roll rate by 15% (multiplicatively).

| Bucket | Baseline loss rate | Multiplier | Adjusted loss rate |
| --- | --- | --- | --- |
| 90 days | $0.80 \times 0.85 = 68.0\%$ | $1.15$ | 78.2% |
| 60 days | $0.55 \times 0.80 \times 0.85 = 37.4\%$ | $1.15^{2}=1.3225$ | 49.5% |
| 30 days | $0.30 \times 0.55 \times 0.80 \times 0.85 = 11.22\%$ | $1.15^{3}=1.5209$ | 17.1% |
| Current | $0.06 \times 0.30 \times 0.55 \times 0.80 \times 0.85 = 0.673\%$ | $1.15^{4}=1.7490$ | 1.18% |

**Output**

A 15% uniform increase in roll rates raises the loss rate on current balances by about 75%, because the effect compounds across four transitions. Adjusted rates must be capped so that roll rates never exceed 100%. The same logic means small forecast errors in early-stage roll rates can produce large allowance swings.

#### Example 7: Sensitivity to Reversion Method

**Example**

A five-year bullet exposure of $20,000,000 has annual loss rates of 3.0% in year 1 and 2.5% in year 2 under the reasonable and supportable forecast. The historical average annual rate is 1.5%. For simplicity, rates are applied to the full balance and survival and discounting are ignored.

| Year | Immediate reversion | Straight-line reversion over two years |
| --- | --- | --- |
| 1 | 3.0% | 3.0% |
| 2 | 2.5% | 2.5% |
| 3 | 1.5% | 2.0% |
| 4 | 1.5% | 1.5% |
| 5 | 1.5% | 1.5% |
| **Cumulative** | **10.0%** | **10.5%** |

**Output**

Immediate reversion gives a lifetime loss of $2,000,000, and straight-line reversion gives $2,100,000. The $100,000 difference arises purely from a policy judgement about the reversion method, so the choice must be consistent, documented and not changed opportunistically.

#### Example 8: Post-model Overlay

**Example**

The modelled ECL for a loan book is $40,000,000. Management identifies a $300,000,000 hospitality exposure where model loss rates (1.2%) do not reflect a documented sector-specific stress. A supportable expert estimate is 2.0%.

$$Overlay = 300{,}000{,}000 \times (2.0\% - 1.2\%) = 2{,}400{,}000$$

**Output**

The total allowance is $42,400,000, and the overlay is about 5.7% of it. The overlay requires documented evidence of the sector stress, an owner, a review date and a release trigger (for example, recalibrated models capturing the effect, or improvement in sector indicators).

#### Example 9: Back-testing a PD Estimate

**Example**

A segment of 2,000 obligors has a predicted one-year PD of 1.5%, and 45 defaults are observed.

$$E[D] = 2{,}000 \times 0.015 = 30, \qquad \sigma = \sqrt{2{,}000 \times 0.015 \times 0.985} \approx 5.44$$



$$z = \frac{45 - 30}{5.44} \approx 2.76$$

**Output**

The one-sided p-value is about 0.003, so under the independence assumption the PD is likely understated. Default correlation widens the true distribution of defaults, so the binomial test is **conservative about rejecting** the model. A formal validation would use methods that allow for correlation and would review multiple periods.

#### Example 10: Low-default Portfolio Bound

**Example**

A portfolio of 200 highly rated obligors has no observed defaults. At 90% confidence:

$$PD_{upper} = 1 - (1 - 0.90)^{1/200} = 1 - e^{\ln(0.10)/200} \approx 1.145\%$$

**Output**

The bound of about 1.15% is a conservative ceiling, not a best estimate. For IFRS 9 or CECL, the entity must derive an unbiased estimate (for example by combining the bound with external data and a documented calibration), and must not simply book zero.

### Model Governance, Validation and Back-testing

| Component | Expected content |
| --- | --- |
| Model inventory and ownership | Each model, its purpose, owner, version and limitations |
| Development standards | Documented data, assumptions, variable selection, estimation, and performance in sample |
| Independent validation | Conceptual soundness, data checks, outcome analysis, benchmarking, annual review |
| Back-testing | Compare predicted and realised PD, LGD, EAD and loss by segment and horizon |
| Sensitivity analysis | Effect on ECL of changes in scenarios, weights, reversion and thresholds |
| Scenario governance | Approval of scenarios and weights by a defined committee, with rationale and sign-off |
| Change control | Changes to models, parameters or methods evaluated for IAS 8 or ASC 250 treatment and disclosed |
| Data lineage and controls | Reconciliation of model inputs to the ledger, controls over manual overrides |
| Overlay register | Inventory of overlays with owner, amount, rationale, review date and release criteria |

**Performance metrics.**

Discrimination (ability to rank risk): area under the ROC curve (AUC), Gini coefficient and Kolmogorov-Smirnov statistic.

$$Gini = 2 \times AUC - 1$$

Calibration (accuracy of levels): binomial or normal tests of PD, comparison of predicted and observed default rates by grade, and the Brier score:

$$Brier = \frac{1}{N}\sum_{i=1}^{N}(PD_i - y_i)^2$$

where $y_i$ is 1 if obligor $i$ defaulted and 0 otherwise.

Stability: the population stability index compares the distribution of scores or inputs between a reference and a current population:

$$PSI = \sum_{j}\left(a_j - e_j\right)\ln\frac{a_j}{e_j}$$

where $a_j$ and $e_j$ are the actual and expected proportions in bin $j$. Common rule-of-thumb thresholds (below 0.10 stable, 0.10 to 0.25 moderate shift, above 0.25 significant shift) are industry conventions and not standard-setter requirements. [Inference]

**Scenario back-testing.** Compare the forecast paths used in prior periods with realised outcomes, and compare ECL that would have been recorded under realised macro paths with ECL actually recorded. Persistent bias in one direction indicates either model weakness or biased scenario selection.

### Presentation and Disclosure

| Framework | Disclosure points on methods and scenarios |
| --- | --- |
| IFRS 7 (credit risk) | Inputs, assumptions and estimation techniques; how forward-looking information, including macroeconomic scenarios, was incorporated; changes in techniques or significant assumptions and reasons |
| IFRS 7 (practice) | Many entities disclose the scenarios used, weights, key macro variables and the sensitivity of ECL to alternative scenarios or weights, although the extent of quantification varies |
| ASC 326-20-50 | Factors influencing management's estimate; reasonable and supportable forecast period; reversion approach; changes in methodology and reasons; significant judgements |

Paragraph references should be confirmed against the current standards text.

### Forensic Accounting Considerations

Scenario selection, weights, reversion, satellite model calibration and overlays are all areas of discretion. Because the allowance is large relative to earnings at many lenders, small changes in these inputs can shift reported profit materially. [Inference] The combination of materiality, estimation uncertainty and limited external verifiability makes the allowance susceptible to bias.

#### Typical Manipulation Schemes

| Scheme | Mechanism | Red flags |
| --- | --- | --- |
| Optimistic scenario weights | Shifting weight toward upside or base cases without a change in outlook | Weights change between periods while published macro forecasts stay the same or worsen |
| Narrow downside | Defining a mild downside so the weighted result stays close to the base | Downside materially less severe than regulator, central bank or peer scenarios |
| Cherry-picked macro sources | Using the most favourable forecast among available sources | Source changes between periods; forecasts diverge from consensus without explanation |
| Variable selection manipulation | Dropping macro variables that signal stress from satellite models | Model redevelopment timed near period end, with no documented statistical rationale |
| Calibration window selection | Using a benign history window that excludes downturns | Window changes without justification; PD or loss rates below realised results |
| PIT/TTC misuse | Using TTC PDs in an upswing, or applying inconsistent cycle adjustments | PDs unresponsive to deteriorating conditions |
| Reversion tuning | Switching to immediate reversion, or shortening the forecast horizon, to lower lifetime loss | Methodology change with a favourable earnings effect |
| Overlay plugs | Large or recurring overlays to reach a target allowance | Overlays lack methodology, are unsupported by data, or are released near earnings targets |
| Cookie-jar overlays | Building overlays in good periods and releasing in weaker ones | Overlay balance moves inversely with pre-provision earnings |
| Parameter floors removal | Removing PD or LGD floors without evidence | Parameters fall with no corresponding improvement in credit data |
| Stale collateral values | Using outdated valuations in LGD models | Valuation dates predate market declines; unqualified or related-party valuers |
| Low-default zero PD | Assuming no loss on exposures with no recent defaults | Zero allowance on large exposures without documented basis |
| Manual override abuse | Overriding model output at the account or segment level | Overrides concentrated near period end, favouring lower allowances |

#### Forensic Analytical Procedures

1. **Scenario benchmarking.** Compare the entity's scenarios (variable paths and severity) against independent sources: central bank, regulator, consensus forecasts and peer disclosures, and test differences for reasonableness.
2. **Weight stability analysis.** Tabulate scenario weights over time against the published outlook, and test whether changes in weights correspond to documented changes in economic conditions.
3. **Monotonicity and elasticity testing.** Re-run the model with controlled changes in key variables. Confirm that ECL moves in the expected direction, and compute an elasticity measure:

$$Elasticity = \frac{\Delta ECL / ECL}{\Delta X / X}$$

where $X$ is a macro driver such as the unemployment forecast. An unusually low elasticity in a stressed environment is a signal for further review.

4. **Back-testing re-performance.** Independently recompute predicted versus realised defaults, losses and recoveries by segment and vintage, and test for directional bias across multiple periods.
5. **Model change log review.** List every change to models, parameters, scenarios, weights and overlays, and compare effective dates and effects with period-end timing and earnings targets.
6. **Overlay analysis.** Compute the overlay share of the total allowance, trace each overlay to its methodology and approval, and test release timing against earnings.

$$OverlayShare = \frac{PostModelAdjustments}{TotalAllowance}$$

7. **Reserve build versus indicators.** Compare the reserve build (provision less net charge-offs) with changes in past-due balances, watchlist exposures, nonaccrual loans, collateral values and macro forecasts.
8. **Sensitivity re-run.** Recompute the allowance under alternative reversion methods, forecast horizons, loss-history windows and weights, and assess the range relative to materiality.
9. **Data integrity testing.** Reconcile model input data to the ledger and subledger, test delinquency and origination fields, and run first-digit analysis on balances, collateral values and write-offs.

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1, 2, \ldots, 9\}$$

10. **Independence review.** Assess whether scenario providers, model developers and validators are independent of the business lines that benefit from lower allowances.
11. **Manual override testing.** Sample overrides for authorisation, rationale, documentation and timing.
12. **Disclosure consistency.** Compare disclosed scenarios and sensitivities with internal reports, stress tests and regulatory submissions.

Indicator behaviour varies by institution, portfolio and economic cycle. These procedures produce screening signals requiring corroboration and do not by themselves prove misstatement.

### Common Pitfalls

- Using a single base-case forecast for portfolios with non-linear loss sensitivity, which understates expected loss.
- Applying regulatory TTC PDs, LGDs with downturn conservatism, or capital floors without converting to unbiased PIT estimates.
- Fitting satellite models on windows that exclude a downturn, or extrapolating far outside the estimation range.
- Letting the base scenario reflect management targets rather than the most likely outcome.
- Changing scenario weights without a change in outlook, or leaving weights fixed when outlook changes materially.
- Double counting adjustments in both scenarios and overlays.
- Treating overlays as permanent, with no review or release criteria.
- Forgetting that roll-rate and other multiplicative methods amplify proportional shocks across stages.
- Failing to condition LGD (collateral values) and EAD (drawdown behaviour) on scenarios, and conditioning only PD.
- Using risk-neutral market-implied PDs directly as real-world PDs.
- Booking zero ECL on low-default portfolios, or using a conservative upper bound as if it were a best estimate.
- Ignoring correlation in back-testing statistics, which makes simple binomial tests overconfident.
- Changing reversion method, forecast horizon or history window opportunistically.
- Omitting disclosures on scenarios, weights, reversion and sensitivity.

**Conclusion**

Loss estimation under IFRS 9 and CECL is a structured exercise in combining historical credit experience, current conditions and forward-looking information into an unbiased estimate of lifetime expected loss. Method choice (PD/LGD/EAD, loss-rate, roll-rate, vintage, provision matrix, DCF or market-implied) should fit the portfolio's data and risk profile, while the forward-looking layer (scenario design, weights, satellite models, reversion and overlays) provides the link to economic conditions. The non-linearity of credit losses explains why multiple weighted scenarios or non-linear models are generally needed. The same flexibility that allows responsive estimates also creates room for bias, so strong governance, independent validation, back-testing, transparent disclosure and forensic scrutiny of scenario weights, model changes and overlays are essential.

**Related Topics**

- IFRS 9 expected credit loss model and three stage approach
- Current expected credit loss model under ASC 326
- Significant increase in credit risk assessment
- PD, LGD and EAD model development and validation
- Macroeconomic satellite models and credit-cycle indices
- Management overlays and post-model adjustments
- Provision matrices, roll-rate and vintage analysis for receivables
- Low-default portfolio estimation techniques
- Climate-related risk in expected credit loss estimation
- Model risk management and back-testing of credit loss models
- Earnings management through loan loss provisioning
- Audit of accounting estimates applied to credit loss allowances
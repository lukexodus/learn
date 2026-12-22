## Discount Rate and Cash Flow Projection Judgments


### Scope and Authority Framework

Impairment tests for goodwill, intangible assets, and long-lived assets depend on two groups of estimates: the cash flows an asset or unit is expected to generate, and the rate at which those cash flows are discounted. This reference covers:

- The assumptions required by IAS 36 *Impairment of Assets* (value in use and fair value less costs of disposal)
- The U.S. GAAP models (ASC 360-10 recoverability, ASC 350-20 and ASC 350-30 fair value tests, ASC 820 fair value measurement)
- Cash flow forecasting, terminal value, timing conventions, and normalization
- Building and testing discount rates, including pre-tax and post-tax issues, asset-specific risk, currency, and inflation
- Internal consistency between cash flows and discount rates
- Reasonableness checks (back-testing, market reconciliation, weighted average return on assets)
- Forensic indicators and procedures
- Standard-setting status as of November 2026

All monetary amounts in examples are in currency units (CU) in millions unless stated. Paragraph references are to IAS 36 unless stated. Standards, enforcement priorities, and market conditions change, so verify specifics against the authoritative source.

### Why These Judgments Dominate Impairment Outcomes

For a single-stage perpetuity, value is highly sensitive to the spread between the discount rate and the long-term growth rate:

$$V = \frac{CF_1}{r - g}$$

A one-percentage-point change in $r$ when the spread $r - g$ is 6% changes value by roughly 15 to 17 percent. Most discounted cash flow impairment models derive 60 to 80 percent of total value from the terminal value, so the long-term growth rate, the normalized terminal cash flow, and the discount rate together control the conclusion. Small, individually defensible assumption choices can move a reporting unit or cash-generating unit across the break-even line, and impairment headroom is therefore a function of judgment rather than observation.

### Framework Comparison: Which Measure Requires Which Assumptions

| Feature | IAS 36 value in use (VIU) | IAS 36 / IFRS 13 fair value less costs of disposal (FVLCOD) | U.S. GAAP fair value (ASC 820, goodwill and indefinite-lived intangibles) | U.S. GAAP recoverability (ASC 360-10, Step 1) |
| --- | --- | --- | --- | --- |
| Perspective | Entity-specific expectations | Market participants | Market participants | Entity's own assumptions |
| Discounting | Yes, pre-tax rate in the current text | Yes, if an income approach is used | Yes, if an income approach is used | None (undiscounted) |
| Synergies | Entity's own expected benefits of use (subject to rules on restructuring and enhancements) | Only those available to market participants | Only those available to market participants | Entity's own cash flows from existing service potential |
| Future restructuring not yet committed | Excluded under the current text | Included if market participants would do it | Included if market participants would do it | Excluded (existing service potential) |
| Capital expenditure to enhance performance | Excluded under the current text | Included if market participants would do it | Included if market participants would do it | Excluded |
| Tax | Pre-tax cash flows and pre-tax discount rate (current text) | Typically post-tax with market participant tax assumptions | Typically post-tax | Pre-tax cash flows, no tax-effecting in the recoverability sum (practice varies) [Inference] |
| Financing flows and interest | Excluded | Excluded in an enterprise value model | Excluded in an enterprise value model | Interest charges excluded |
| Typical horizon | Budgets for up to five years unless longer is justified, then a steady or declining growth rate | Market participant forecast plus terminal value | Market participant forecast plus terminal value | Remaining useful life of the primary asset |

```mermaid
flowchart TD
    A["Define the unit of account and the measurement basis"] --> B{"Which measure?"}
    B -->|"IAS 36 value in use"| C["Entity-specific cash flows. Exclude uncommitted restructuring and enhancements under the current text."]
    B -->|"Fair value under IFRS 13 or ASC 820"| D["Market participant cash flows, including only synergies available to market participants"]
    B -->|"ASC 360 recoverability"| E["Entity-specific undiscounted cash flows from existing service potential over the primary asset life"]
    C --> F["Select a discount rate consistent with the cash flow basis"]
    D --> F
    E --> G["No discount rate required"]
    F --> H["Compute value, terminal value, and sensitivities"]
    G --> I["Compare with carrying amount"]
    H --> I
    I --> J["Run reasonableness reviews: back-test, market capitalization, return on assets, implied multiples"]
```

### Cash Flow Projection Judgments

#### Sources and Basis of Projections

Under IAS 36 (para 33), projections are based on:

- Reasonable and supportable assumptions that represent management's best estimate of the range of economic conditions over the asset's remaining life, giving greater weight to external evidence
- The most recent financial budgets or forecasts approved by management, excluding estimated cash flows from future restructurings or from improving or enhancing performance (under the current text)
- A forecast period of up to five years unless a longer period can be justified
- Extrapolation beyond the explicit period using a steady or declining growth rate unless an increasing rate can be justified, with a rate that does not exceed the long-term average growth rate for the products, industries, or countries in which the entity operates, or for the market in which the asset is used, unless a higher rate can be justified

Management also assesses the reasonableness of its assumptions by examining the causes of differences between past cash flow projections and actual cash flows (para 34).

Under U.S. GAAP, fair value measurements of reporting units use market participant assumptions. Management's internal forecast is a starting point, and adjustments are required where the forecast contains entity-specific elements that market participants would not assume (for example, acquirer-specific synergies or plans that are not market-participant-feasible). The ASC 360 recoverability test uses the entity's own assumptions about its use of the asset group.

#### Expected Cash Flows Versus the Most Likely Outcome

Two approaches to reflecting uncertainty exist:

| Approach | Cash flows | Discount rate | Typical use |
| --- | --- | --- | --- |
| Traditional (discount rate adjustment) | A single set of most likely cash flows | A rate that includes the risk premium for uncertainty | Simpler cases with symmetric risk |
| Expected cash flow (probability-weighted) | Probability-weighted average of scenarios | A rate that reflects systematic risk only, with unsystematic risk handled in the scenarios | Skewed outcomes, contractual or binary events |

$$E[CF_t] = \sum_{s} p_s \cdot CF_{t,s}$$

**Example: Probability-Weighted Cash Flow**

| Scenario | Probability | Year 1 cash flow (CU m) | Weighted |
| --- | --- | --- | --- |
| Downside | 25% | 60 | 15.0 |
| Base | 50% | 100 | 50.0 |
| Upside | 25% | 130 | 32.5 |
| **Expected** | 100% |  | **97.5** |

The expected cash flow of CU97.5 million is below the most likely cash flow of CU100 million because the downside is larger than the upside. Using the most likely outcome in a skewed distribution overstates value.

**Double-counting risk.** Uncertainty may be reflected in the cash flows or in the discount rate, but not in both. A conservative downside-weighted cash flow discounted at a rate that also includes a large company-specific premium counts the same risk twice. Conversely, optimistic cash flows combined with a low rate understate the combined risk.

#### Components and Normalization

| Component | Key judgments | Common pitfalls |
| --- | --- | --- |
| Revenue | Volume, price, mix, market share, contract renewals, cyclical position | Extrapolating peak-cycle growth, ignoring customer concentration |
| Margins | Operating leverage, cost inflation, pricing power, efficiency programs | Assuming margin expansion without the supporting investment |
| Working capital | Days sales, inventory and payables levels, growth-driven investment | Omitting the working capital needed to support growth |
| Capital expenditure | Maintenance versus growth, replacement cycle, capacity | Terminal capital expenditure below depreciation while growth continues |
| Taxes | Statutory and cash tax rates, loss carryforwards, tax basis step-ups | Using inconsistent tax rates between cash flows and discount rate |
| Stock-based compensation | Treat as an economic cost | Adding it back with no dilution adjustment |
| Leases | Consistent treatment with the carrying amount of the unit | Mixing lease payments in cash flows with lease liabilities in the capital structure |
| Corporate overhead | Costs necessary to generate the unit's cash flows | Excluding costs a market participant would incur, or allocating costs inconsistently |
| Cyclicality | Through-the-cycle normalization for the terminal year | Capitalizing a peak or trough year into perpetuity |

#### Terminal Value

Terminal value is commonly estimated with a perpetuity growth (Gordon growth) formula or an exit multiple.

**Perpetuity growth:**

$$TV_n = \frac{CF_{n}(1+g)}{r - g}$$

**Value-driver formula (links growth to reinvestment):**

$$TV_n = \frac{NOPAT_{n+1}\left(1 - \dfrac{g}{ROIC}\right)}{r - g}$$

Where $NOPAT_{n+1}$ is normalized net operating profit after tax, $ROIC$ is the return on new invested capital in the terminal period, and $g/ROIC$ is the reinvestment rate. This formula exposes the most common terminal value error: assuming growth without the reinvestment needed to fund it.

**Exit multiple:**

$$TV_n = M \times Metric_n$$

The multiple should reflect a mature, steady-state business and should be cross-checked to the implied perpetuity growth rate:

$$g_{implied} = \frac{TV_n \cdot r - CF_n}{TV_n + CF_n}$$

**Terminal value tests of reasonableness:**

- Implied growth rate compared with long-term nominal economic growth and industry growth
- Terminal share of total value
- Implied ROIC compared with the cost of capital (a perpetual ROIC well above WACC implies permanent competitive advantage)
- Terminal capital expenditure relative to depreciation
- Normalized margin compared with history and peers

#### Timing Conventions

Cash flows arriving evenly through the year are discounted under a mid-year convention using $(1+r)^{-(t-0.5)}$ rather than $(1+r)^{-t}$. The mid-year convention increases value by approximately a factor of $(1+r)^{0.5}$. Using it is consistent with cash flows that occur throughout the year, but it should be applied consistently to the terminal value and disclosed in the model assumptions. A convention chosen only to move the result is a red flag.

#### Inflation and Currency

- **Real versus nominal consistency.** Nominal cash flows are discounted at a nominal rate and real cash flows at a real rate:

$$(1 + r_{nominal}) = (1 + r_{real})(1 + \pi)$$

- **Foreign currency.** Cash flows are estimated in the currency in which they are generated and discounted at a rate appropriate for that currency, and the present value is translated at the spot rate at the date of the value in use calculation (IAS 36, para 54). Applying a home-currency rate to foreign-currency flows, or vice versa, is a recurring error.
- **Inflation differentials.** A rate in a second currency can be approximated from the first currency's rate and expected inflation:

$$r_{local} \approx (1 + r_{base})\,\frac{1 + \pi_{local}}{1 + \pi_{base}} - 1$$

**Example: Currency Rate Conversion**

A base-currency WACC is 8.9%, base-currency inflation is 2.5%, and local-currency inflation is 8.0%.

$$r_{local} \approx 1.089 \times \frac{1.08}{1.025} - 1 = 14.7\%$$

The local-currency cash flows must embed the 8.0% inflation. Discounting them at 8.9% would materially overstate value.

#### Inclusions and Exclusions

| Item | IAS 36 value in use (current text) | Fair value (IFRS 13, ASC 820) | ASC 360 recoverability |
| --- | --- | --- | --- |
| Cash inflows from continuing use and net disposal proceeds | Included | Included | Included |
| Cash outflows necessarily incurred, including directly attributable and reasonably allocated overheads (para 39) | Included | Market participant costs | Included |
| Maintenance capital expenditure | Included | Included | Included |
| Future uncommitted restructuring (para 44) | Excluded | Included where market participants would do it | Excluded |
| Capital expenditure that improves or enhances performance (para 44) | Excluded | Included where market participants would do it | Excluded |
| Financing cash flows and interest (para 50) | Excluded | Excluded in an enterprise model | Interest excluded |
| Income tax cash flows (para 50) | Excluded (pre-tax basis) | Included (post-tax) | Practice varies |
| Acquirer-specific synergies | Entity's own benefits of use, subject to the rules above | Excluded unless available to market participants | Entity's own cash flows from existing service potential |

#### Back-Testing and Forecast Bias

Back-testing compares prior forecasts with actual results. Useful metrics:

$$\text{Mean percentage error} = \frac{1}{N}\sum_{i=1}^{N}\frac{A_i - F_i}{F_i}$$

A persistently negative mean percentage error (actual results consistently below forecast) indicates optimism bias. Tracking hit rates across multiple years, segments, and metrics (revenue, EBITDA, free cash flow) highlights bias that single-year variances obscure. Where past forecasts were missed, the projections in the current test need a documented rationale for why the new forecast is more reliable.

### Discount Rate Judgments

#### Principles

**IAS 36 (paras 55 to 57).** The discount rate is a pre-tax rate that reflects current market assessments of the time value of money and the risks specific to the asset for which the future cash flow estimates have not been adjusted. It is independent of the entity's capital structure and of how the entity financed the asset. Starting points include the weighted average cost of capital (WACC), the entity's incremental borrowing rate, and other market borrowing rates, adjusted to reflect the risks specific to the cash flows (country, currency, price, and cash flow risks) and to exclude risks already reflected in the cash flows.

**U.S. GAAP (ASC 820).** For income approach measurements, the discount rate reflects market participant assumptions about risk, derived either by the discount rate adjustment technique or the expected present value techniques described in ASC 820-10-55. The entity's own cost of capital is relevant only to the extent it represents that of market participants.

#### Building the WACC

$$WACC = \frac{E}{D+E}\,r_e + \frac{D}{D+E}\,r_d\,(1 - t)$$

**Cost of equity (capital asset pricing model with premiums):**

$$r_e = r_f + \beta_L \times ERP + SP + CSRP$$

**Relevering beta (Hamada form):**

$$\beta_L = \beta_U\left[1 + (1 - t)\frac{D}{E}\right]$$

**Adjusted beta (Blume adjustment, commonly applied to raw regression betas):**

$$\beta_{adj} = 0.67\,\beta_{raw} + 0.33$$

| Component | Judgment | Typical sources and pitfalls |
| --- | --- | --- |
| Risk-free rate $r_f$ | Maturity, currency, spot versus normalized | Government yield matching the horizon and the currency of the cash flows. Using a short-term or non-matching yield mismatches duration. |
| Equity risk premium $ERP$ | Historical, implied, or survey-based | Provider recommendations and implied premiums. Ranges are often cited in the mid single digits [Inference: confirm current published values]. Using a stale premium after market changes is a red flag. |
| Unlevered beta $\beta_U$ | Peer group selection and period | Comparable companies by business risk. Cherry-picked or small peer sets bias the result. |
| Target capital structure | Market participant, not the entity's actual structure (fair value) | Peer median or industry average. Using the entity's temporary leverage distorts the rate. |
| Size premium $SP$ | Applicability and source | Contested. Applied for small-cap risk, and the evidence for its magnitude is debated [Inference]. |
| Company-specific risk premium $CSRP$ | Risks not captured in cash flows or beta | The most manipulable component. It must be supported by identified risks, for example forecast risk, and not used as a plug. |
| Cost of debt $r_d$ | Market yield, not coupon | Yield on debt with comparable rating and tenor. Pre-tax and then tax-effected in the WACC. |
| Tax rate $t$ | Marginal rate | Consistent with the tax assumptions in the cash flows. |

**Cash flow and discount rate pairing:**

| Cash flow measure | Matching discount rate |
| --- | --- |
| Free cash flow to the firm (before financing flows) | WACC |
| Free cash flow to equity (after debt service) | Cost of equity |
| Pre-tax cash flows | Pre-tax rate |
| Post-tax cash flows | Post-tax rate |
| Nominal | Nominal |
| Real | Real |

#### Pre-Tax and Post-Tax Rates

Under the current IAS 36 text, the discount rate is pre-tax and is applied to pre-tax cash flows. Because pre-tax rates are not directly observable, entities derive them iteratively as the rate that gives the same value in use as post-tax cash flows discounted at a post-tax rate. For a perpetuity with no tax-basis timing differences, a simple gross-up is a reasonable approximation:

$$r_{pre} \approx \frac{r_{post}}{1 - t}$$

For finite-life cash flows the approximation can be materially wrong, and iteration is required.

**Example: Gross-Up Versus Iteration for Finite Cash Flows**

An asset generates pre-tax cash flows of CU100 per year for five years. The tax rate is 25%, so post-tax cash flows are CU75 per year, and the post-tax rate is 8%.

$$PV_{post} = 75 \times \frac{1 - 1.08^{-5}}{0.08} = 75 \times 3.9927 = 299.45$$

The pre-tax rate must discount CU100 per year for five years to CU299.45, which requires an annuity factor of 2.9945.

**Output**

| Method | Pre-tax rate | Present value of CU100 for 5 years (CU) |
| --- | --- | --- |
| Simple gross-up ($8\% / 0.75$) | 10.7% | 379.1 |
| Iterated (value-equivalent) | approximately 19.9% | 299.45 |

Using the simple gross-up for this finite-life asset would overstate value in use by about 27 percent. The example assumes tax is paid on the full pre-tax cash flow with no tax depreciation. Actual tax bases change the result, so the derivation must follow the entity's actual tax profile.

#### Asset-Specific Risk, Calibration, and Weighted Average Return on Assets

**Calibration.** When an acquisition has recently occurred at arm's length, the discount rate (and other assumptions) can be calibrated so that the model reproduces the transaction price at the acquisition date. The implied internal rate of return then serves as a reference for later impairment tests, adjusted for market changes since the acquisition. A rate that drifts materially from the calibrated rate without a market explanation is a red flag.

**Weighted average return on assets (WARA).** The WACC should equal the weighted average of the required returns on all assets of the business, including identifiable intangibles and goodwill. A mismatch indicates that either the WACC or the asset values need review.

$$WARA = \sum_i w_i\, r_i = WACC$$

**Example: WARA Reasonableness Test**

A business has an enterprise value of CU1,000. The assets and the returns assigned to them are:

| Asset | Value (CU) | Weight | Return |
| --- | --- | --- | --- |
| Net working capital | 100 | 10% | 4% |
| Property, plant and equipment | 300 | 30% | 7% |
| Identified intangibles | 350 | 35% | 11% |
| Goodwill | 250 | 25% | residual |

The returns on the first three assets contribute $0.10 \times 4 + 0.30 \times 7 + 0.35 \times 11 = 6.35$ percentage points.

| Assumed WACC | Implied return on goodwill | Assessment |
| --- | --- | --- |
| 9.0% | $(9.0 - 6.35)/0.25 = 10.6\%$ | Inconsistent: goodwill return is below the 11% assigned to identified intangibles |
| 10.0% | $(10.0 - 6.35)/0.25 = 14.6\%$ | Consistent: goodwill carries the highest return |

Goodwill is the riskiest and least liquid component, so it should bear the highest required return. A 9.0% WACC is therefore inconsistent with the asset-level returns, which suggests the WACC is too low or the identified intangible values or returns are mis-set.

#### Interest Rate Environment and Updating

- Rate changes are a recognized impairment indicator under IAS 36 (para 12(c)), and under U.S. GAAP macroeconomic and capital market conditions are among the qualitative factors for goodwill. Increases in market rates raise risk-free rates, cost of debt, and, through CAPM, cost of equity.
- IAS 36 (para 16) notes that an increase in market interest rates does not automatically require a recalculation of the discount rate if the rate used for value in use is not materially affected, for example if it reflects long-term rates that did not change materially. This must be evidenced, not assumed.
- A discount rate that is unchanged while the risk-free rate and credit spreads have moved significantly requires an explanation.

**Example: WACC Bridge Test**

Prior-year WACC is 8.9% with $\beta_L = 1.12$, 70% equity and 30% debt, and a 25% tax rate. Over the year the risk-free rate rises by 1.2 percentage points and the pre-tax cost of debt rises by 1.0 percentage point.

| Change | Effect on WACC (percentage points) |
| --- | --- |
| Cost of equity: $+1.2$ (risk-free rate), weighted by 70% | $+0.84$ |
| After-tax cost of debt: $+1.0 \times 0.75$, weighted by 30% | $+0.23$ |
| **Expected WACC increase** | **approximately $+1.07$** |

The expected WACC is roughly 9.97%. If management reports 9.0%, about 0.97 percentage points are unexplained and require support (for example, a documented change in beta, capital structure, or ERP).

### Worked Example: End-to-End Reporting Unit Valuation

**Inputs for the WACC:**

| Input | Value |
| --- | --- |
| Risk-free rate | 4.2% |
| Equity risk premium | 5.0% |
| Peer unlevered beta | 0.85 |
| Target capital structure | 70% equity, 30% debt ($D/E = 0.4286$) |
| Tax rate | 25% |
| Size premium | 1.0% |
| Pre-tax cost of debt | 6.0% |

**WACC build:**

$$\beta_L = 0.85\,[1 + 0.75 \times 0.4286] = 1.123$$



$$r_e = 4.2\% + 1.123 \times 5.0\% + 1.0\% = 10.82\%$$



$$r_d(1-t) = 6.0\% \times 0.75 = 4.5\%$$



$$WACC = 0.70 \times 10.82\% + 0.30 \times 4.5\% = 8.92\% \approx 8.9\%$$

**Cash flows.** Post-tax free cash flows to the firm for years 1 to 5 are 90, 96, 102, 108, and 113. Terminal growth is 2.5%, and the normalized year-6 cash flow is $113 \times 1.025 = 115.8$.

| Year | Cash flow (CU) | Discount factor at 8.9% | Present value (CU) |
| --- | --- | --- | --- |
| 1 | 90 | 0.9183 | 82.6 |
| 2 | 96 | 0.8432 | 81.0 |
| 3 | 102 | 0.7743 | 79.0 |
| 4 | 108 | 0.7110 | 76.8 |
| 5 | 113 | 0.6529 | 73.8 |
| **Explicit period** |  |  | **393.1** |

$$TV_5 = \frac{115.8}{0.089 - 0.025} = 1{,}809.8
\qquad
PV(TV_5) = 1{,}809.8 \times 0.6529 = 1{,}181.6$$



$$EV = 393.1 + 1{,}181.6 = 1{,}574.8$$

**Output**

| Measure | Value |
| --- | --- |
| Enterprise value (base) | CU1,574.8 |
| Terminal value share | 75.0% |
| Implied terminal multiple of year-5 cash flow | 16.0x |
| Carrying amount of the unit | CU1,650 |
| Shortfall (base) | CU75.2 |

**Sensitivity analysis (enterprise value in CU m; carrying amount 1,650):**

| Variable | Value | Enterprise value | Headroom / (shortfall) |
| --- | --- | --- | --- |
| WACC (g = 2.5%) | 8.4% | 1,710.1 | 60.1 |
| WACC (g = 2.5%) | 8.9% | 1,574.8 | (75.2) |
| WACC (g = 2.5%) | 9.4% | 1,459.1 | (190.9) |
| Terminal growth (WACC = 8.9%) | 2.0% | 1,483.8 | (166.2) |
| Terminal growth (WACC = 8.9%) | 2.5% | 1,574.8 | (75.2) |
| Terminal growth (WACC = 8.9%) | 3.0% | 1,681.1 | 31.1 |

**Effect of the mid-year convention.** Applying mid-year discounting multiplies value by approximately $1.089^{0.5} = 1.0436$, giving an enterprise value of about CU1,643.4. The shortfall shrinks from CU75.2 to about CU6.6. A methodological convention alone changes the size of the loss by more than 90 percent, so the choice must be applied consistently and supported.

**Effect of terminal reinvestment.** With a terminal ROIC of 12% and growth of 2.5%, the reinvestment rate is $0.025 / 0.12 = 20.8\%$. The normalized free cash flow of 115.8 therefore corresponds to terminal NOPAT of about 146.3 with reinvestment of about 30.5. If the model assumed no net reinvestment (free cash flow equal to NOPAT of 146.3):

$$TV_5 = \frac{146.3}{0.064} = 2{,}285.9
\qquad
PV = 2{,}285.9 \times 0.6529 = 1{,}492.5
\qquad
EV = 393.1 + 1{,}492.5 = 1{,}885.6$$

Assuming growth without reinvestment would overstate enterprise value by about CU311 (roughly 20 percent) and would convert a CU75 shortfall into CU236 of apparent headroom.

```mermaid
flowchart TD
    A["Draft cash flows, discount rate, and terminal assumptions"] --> B["Back-test forecasts against actual results"]
    B --> C["Compare growth, margins, and discount rate with peers and market evidence"]
    C --> D["Reconcile to market capitalization, calibrated transaction rate, and return on assets"]
    D --> E{"Are the assumptions reasonable and internally consistent?"}
    E -->|"No"| F["Revise the assumptions and document the rationale"]
    F --> A
    E -->|"Yes"| G["Run sensitivity and break-even analysis"]
    G --> H["Approve through governance, document, and prepare disclosures"]
```

### Internal Consistency Matrix

| Cash flow element | Must match in the discount rate or other element |
| --- | --- |
| Nominal or real | The same basis in the rate and in terminal growth |
| Currency | Rate of the same currency, inflation embedded consistently |
| Pre-tax or post-tax | Rate on the same tax basis, with tax cash flows modeled consistently |
| Enterprise or equity flows | WACC or cost of equity, respectively |
| Lease payments in or out of cash flows | Lease liabilities in or out of the capital structure and carrying amount |
| Stock-based compensation expensed or added back | Dilution reflected in the equity value or share count |
| Synergies included | Risk of achieving them reflected, and only those available to market participants under fair value |
| Carrying amount composition (assets, liabilities, working capital) | The same assets and liabilities generate the cash flows |
| Terminal growth | Terminal reinvestment, margin, and ROIC consistent with that growth |
| Cash flows reflect climate, regulatory, or other risks | The same risks are not also added to the discount rate (avoid double counting) |

### Forensic Accounting Perspective

Discount rates and cash flow assumptions are among the most effective levers for managing the timing and size of impairment charges. Because they are unobservable and the result is sensitive, manipulation can be hard to detect from the financial statements alone.

#### Red Flags and Procedures

| Red flag | Mechanism | Forensic procedure |
| --- | --- | --- |
| Hockey-stick forecasts | Management budgets assume a sharp recovery after repeated misses | Back-test prior forecasts, compute forecast bias, and compare the new forecast to the actual trend |
| Discount rate not tracking the market | WACC unchanged as rates and spreads moved | Rebuild the WACC, produce a bridge, and compare to peers and broker reports |
| Rate shopping | Methodology or peer set changes between periods in a direction that supports headroom | Compare the build-up year over year and identify each change and its documented support |
| Company-specific premium used as a plug | CSRP changes to hit a target value | Require the identified risks and evidence for the premium, and test for double counting |
| Terminal value dominance | A terminal share above 80 percent with growth near or above long-term economic growth | Test the implied growth, ROIC, and reinvestment rate |
| Growth without reinvestment | Terminal capital expenditure below depreciation or no working capital growth | Apply the value-driver formula and rebuild terminal cash flows |
| Mid-year or other convention switching | Convention changes after an adverse result | Compare conventions across periods and test the effect |
| Mixed bases | Pre-tax cash flows with post-tax rates, nominal flows with real rates, or currency mismatches | Check each element against the consistency matrix |
| Synergy overstatement | Synergies counted in more than one unit or included in a fair value without market participant support | Reconcile synergy cash flows to the deal model and across units |
| Inconsistent forecasts | Impairment forecasts exceed those used for budgets, covenants, guidance, or incentive plans | Compare forecast sets across uses and dates |
| Fair value above market | Aggregate recoverable amounts far exceed market capitalization plus net debt | Perform the implied control premium and market reconciliation |
| Headroom targeting | Results cluster just above zero headroom with round-number or precisely tuned inputs | Examine model versions, goal-seek traces, hard-coded overrides, and metadata |
| Reverse engineering after audit adjustments | Inputs changed late to remove a proposed loss | Review the timeline of changes against audit communications |
| Weak sensitivity disclosure | Omitted key assumptions or headroom when a reasonably possible change would cause a loss | Compare to disclosure requirements and recompute break-even values |

**Analytic metrics:**

$$\text{Terminal share} = \frac{PV(TV)}{EV}
\qquad
\text{Implied terminal multiple} = \frac{TV_n}{CF_n}
\qquad
\text{Break-even } r^* \text{ solves } V(r^*) = CA$$

For a perpetuity, the break-even discount rate has the closed form $r^* = g + CF_1/CA$.

**Model integrity review.** Forensic examiners review the valuation workbook for hard-coded cell overrides, broken links, circular references, hidden sheets, manual adjustments to outputs, and inconsistent formulas. They also review version history, file metadata, and the timing of assumption changes relative to results and audit milestones.

**Controls.** Reviewers evaluate management review controls over the valuation, including the precision of the review (what thresholds trigger investigation), the evidence of challenge, the completeness and accuracy of the data used in the review, and the independence and competence of any valuation specialists. For U.S. issuer audits, the standards on auditing accounting estimates and fair value measurements (PCAOB AS 2501) frame the auditor's evaluation of methods, significant assumptions, and data.

**Context from enforcement and supervision.** Securities regulators and enforcers have repeatedly highlighted, in thematic reviews and enforcement priorities, the consistency of cash flows and discount rates, the reasonableness of growth rates, and the quality of sensitivity disclosures for impairment tests. Consult current publications from the relevant regulator for specifics.

### Disclosure Considerations

| Framework | Relevant disclosures |
| --- | --- |
| IAS 36 (para 134) | For each unit or group with significant goodwill or indefinite-life intangibles: key assumptions and how determined; the period of cash flow projections; the growth rate used to extrapolate; the discount rate(s); for fair value less costs of disposal, the valuation technique and hierarchy level; and sensitivity where a reasonably possible change in a key assumption would cause impairment, including the headroom and the change required to eliminate it |
| U.S. GAAP (ASC 350-20 and 360-10) | The facts and circumstances of impairments, the amounts, and the methods used to determine fair value, plus fair value hierarchy disclosures for non-recurring measurements |
| SEC registrants | Critical accounting estimates discussion addressing reporting units at risk, key assumptions, and sensitivity |

### Current Standard-Setting Developments (as of November 2026)

**IASB.** The IASB's project on goodwill and impairment includes proposals to change how value in use is estimated. The requirements described in this reference are those of the current IAS 36 text, and the proposals below are not yet in effect.

- In earlier deliberations the IASB tentatively decided to stop prohibiting entities, when estimating value in use, from including cash flows from a future restructuring to which the entity is not yet committed, and from asset enhancement, without adding further constraints beyond those already in IAS 36. [forvismazars](https://www.forvismazars.com/th/en/insights/doing-business-in-thailand/ifrs/goodwill-and-impairment-project3)
- It also tentatively decided to remove the requirement to use pre-tax cash flows and pre-tax discount rates, to require internally consistent assumptions for cash flows and discount rates whether value in use is estimated on a pre-tax or post-tax basis, to retain the requirement to disclose discount rates used, and to require disclosure of whether a pre-tax or post-tax rate was used. [forvismazars](https://www.forvismazars.com/th/en/insights/doing-business-in-thailand/ifrs/goodwill-and-impairment-project3)
- Staff project updates record decisions in July 2025 to remove the pre-tax requirement and to require disclosure of whether the rate is pre-tax or post-tax, and show that the proposal to remove the restriction on restructuring and asset enhancement cash flows remained among the matters for redeliberation into 2026. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/april/iasb/ap18a-project-update.pdf)
- At its meeting on 23 September 2026, the IASB discussed what information to require about the subsequent performance of a business combination, and was not asked to make decisions. Earlier staff plans had expected final amendments in the fourth quarter of 2026. [Unverified: no final amendment had been located at the time of writing, and the final content, timing, and transition provisions remain subject to IASB decisions.] [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/goodwill-and-impairment.html)[ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/november/ac/ap4-update-iasb-activities.pdf)

**FASB.** There is no active FASB project on discount rate or cash flow requirements for impairment testing. The Board's 2025 agenda consultation on goodwill drew mixed feedback, and the Board directed its staff to research simplifying goodwill accounting by requiring testing only upon a triggering event and by allowing testing at the operating segment level. Fair value measurement of reporting units continues to follow ASC 820 market participant principles. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/june/fasb-iasb-education-meeting/ap34-goodwill.pdf)

If the IASB amendments are finalized as tentatively decided, entities that currently derive pre-tax discount rates iteratively could use post-tax rates directly, and the exclusion of uncommitted restructuring and enhancement cash flows could be lifted, which would narrow differences between value in use and fair value [Inference]. The effect on recorded impairments will depend on how entities apply the new flexibility and on the disclosure and audit scrutiny that follows.

### Documentation Checklist

- Assumptions register: each key assumption, its source, its owner, and its date of approval
- Reconciliation of impairment forecasts to approved budgets and to other internal forecasts (covenants, guidance, incentive plans)
- Back-testing analysis of prior forecasts and a bias assessment
- WACC build-up with source data, peer group rationale, capital structure basis, and a bridge from the prior period
- Calibration to a recent transaction where available, and WARA reasonableness analysis
- Terminal value support: growth, reinvestment, ROIC, normalized margin, and implied multiple
- Consistency matrix sign-off (real or nominal, currency, tax basis, enterprise or equity, leases, stock compensation)
- Treatment of synergies, restructuring, and enhancement cash flows under the applicable measurement basis
- Sensitivity and break-even analysis for each unit, with specific attention to units near zero headroom
- Reconciliation of aggregate unit values to market capitalization
- Valuation specialist engagement terms, independence, and review notes
- Disclosure draft mapped to the requirements

### Common Pitfalls

- Mixing pre-tax and post-tax bases, nominal and real bases, or currencies between cash flows and the discount rate
- Using a simple tax gross-up for the pre-tax rate on finite-life cash flows
- Counting risk in both the cash flows and the discount rate
- Using the entity's actual leverage instead of a market participant capital structure where fair value is required
- Treating a company-specific premium as a plug to reach a target value
- Using most likely cash flows when outcomes are skewed
- Capitalizing a peak or trough year into the terminal value
- Assuming terminal growth without the reinvestment needed to fund it
- Letting the discount rate lag changes in market rates
- Applying the mid-year convention to the explicit period but not the terminal value, or the reverse
- Including enhancement or uncommitted restructuring cash flows under the current IAS 36 value in use text
- Including acquirer-specific synergies in a fair value measurement
- Omitting the sensitivity disclosure when a reasonably possible change would produce impairment

**Key Points**

- Impairment conclusions are driven by cash flow forecasts, terminal value, and the discount rate, and small assumption changes can flip the result.
- The measurement basis determines whose assumptions apply: entity-specific for value in use and ASC 360 recoverability, market participant for fair value under IFRS 13 and ASC 820.
- Under the current IAS 36 text, value in use uses pre-tax cash flows and a pre-tax rate, excludes uncommitted restructuring and enhancements, and relies on budgets of up to five years followed by steady or declining growth.
- Risk should be reflected once, either in the cash flows or in the discount rate, and the cash flows and rate must be internally consistent in tax, currency, inflation, and cash flow measure.
- A WACC build-up with a documented beta, capital structure, risk premiums, and cost of debt, tested through calibration and weighted average return on assets, provides the most defensible support.
- Terminal value must be tested for implied growth, reinvestment, ROIC, and share of total value.
- Back-testing prior forecasts and tracking bias are the primary defenses against management optimism.
- Forensic reviewers look for rate lag, premium plugging, headroom targeting, inconsistent forecasts, and weak sensitivity disclosures.
- The IASB has tentatively decided to remove the pre-tax requirement and the exclusion of uncommitted restructuring and enhancement cash flows, but final amendments had not been located as of this reference.

**Conclusion**

Discount rate and cash flow projection judgments are where valuation theory, management incentives, and financial reporting meet. A defensible impairment test is not the product of a single correct number but of a coherent set of assumptions that are internally consistent, evidenced by market data and history, tested for sensitivity, and documented through a governed process. Examiners should assume that every major assumption is a lever and verify each against independent evidence.

**Related Topics**

- Fair value measurement under ASC 820 and IFRS 13: income approach and market participant assumptions
- Impairment testing under IAS 36: value in use, recoverable amount, and cash-generating units
- Goodwill and reporting unit impairment under U.S. GAAP
- Long-lived asset recoverability testing under ASC 360-10
- Purchase price allocation and the weighted average return on assets
- Cost of capital estimation: CAPM, beta, size premium, and company-specific risk
- Terminal value methods: perpetuity growth, exit multiples, and value-driver analysis
- Scenario analysis, Monte Carlo simulation, and probability-weighted cash flows
- Climate-related and macroeconomic uncertainty in impairment testing
- Audit of accounting estimates and valuation specialists (PCAOB AS 2501)
- Spreadsheet model forensics and management bias detection
- IASB project on Business Combinations—Disclosures, Goodwill and Impairment
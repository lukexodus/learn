## Cost of Capital including CAPM, Build Up Method, and WACC


The cost of capital is the return investors require to commit capital to an investment of a given risk. In valuation it is the rate that converts expected economic benefits into present value (the discount rate) or into a single-period multiple (the capitalization rate). The **income approach**, which includes discounted cash flow and capitalization of earnings, estimates value as the present value of expected benefits, so every conclusion it produces depends on the rate. In disputes the rate is a leading target of cross-examination, because small changes move value materially and many components rest on judgment. This reference covers the rate-building models (the capital asset pricing model, the build-up method), the cost of debt, capital structure weighting, the weighted average cost of capital (WACC), and the checks that make a rate defensible.

### Foundational Concepts

**Required return vs. historical return.** The cost of capital is forward-looking. It is the return a market participant would demand as of the valuation date, not what the business or the market earned in the past. Historical data are inputs for estimating it, not substitutes for it.

**Systematic and unsystematic risk.** Systematic (market) risk cannot be diversified away. Unsystematic (company-specific) risk can be. The capital asset pricing model prices only systematic risk, on the assumption that the marginal investor is diversified. Practitioners who add a company-specific premium are departing from that assumption, and the departure has to be justified.

**Level of value and standard of value.** The *standard of value* is the legal or contractual definition of value being measured (for example, fair market value or statutory fair value). The *level of value* describes the ownership characteristics reflected in the result (controlling or minority, marketable or nonmarketable). A rate built from public market data generally indicates a **marketable minority** level of value, so any adjustment for control or marketability is made separately and consistently with the forum's standard of value.

**The matching principle.** The rate must describe the same claimants and conditions as the cash flow it discounts.

| Cash Flow Measure | Matching Rate | Result Before Adjustments |
| --- | --- | --- |
| Free cash flow to equity (FCFE) | Cost of equity | Equity value |
| Free cash flow to the firm (FCFF) | WACC | Enterprise (invested capital) value |
| Nominal cash flows | Nominal rate | Nominal value |
| Real cash flows | Real rate | Real value |
| Cash flows in a given currency | Rate in that currency | Value in that currency |
| After-tax cash flows | After-tax rate | After-tax value |
| Mid-year cash flows | Mid-year timing convention | Consistent timing |

**Key Points**

- Most disputes about discount rates are really disputes about mismatch (equity vs invested capital, nominal vs real, spot vs normalized inputs) or about unsupported premiums.
- The rate is an estimate of a market participant's required return. It should be defensible with observable data wherever data exist.

### Rate Development Workflow

```mermaid
flowchart TD
    A["Define cash flow measure, level of value, currency, valuation date"] --> B{"Cash flow to equity or to invested capital?"}
    B -- "Equity" --> C["Estimate cost of equity"]
    B -- "Invested capital" --> D["Estimate cost of equity, cost of debt, capital structure"]
    C --> E{"Reliable peer betas available?"}
    D --> E
    E -- "Yes" --> F["Modified CAPM: rf + beta x ERP + size premium + CSRP"]
    E -- "No" --> G["Build-up: rf + ERP + size premium + industry premium + CSRP"]
    F --> H["Relever beta to target capital structure"]
    D --> I["Estimate pre-tax cost of debt and apply marginal tax rate"]
    H --> J["Weight components at market-value target structure"]
    G --> J
    I --> J
    J --> K["WACC; iterate if weights depend on concluded value"]
    K --> L["Cross-check: implied multiples, IRR, WARA, sensitivity"]
```

### Core Inputs

#### Risk-Free Rate

The risk-free rate $r_f$ is the return on an investment with no default risk and, ideally, no reinvestment risk over the valuation horizon. U.S. Treasury securities are the standard proxy for USD-denominated rates.

Key choices:

- **Maturity.** A 20-year Treasury yield is widely used for going-concern valuations. A 10-year or 30-year yield is sometimes used. The maturity must be consistent with the equity risk premium it is paired with.
- **Spot vs normalized.** The spot yield is observed on the valuation date. A normalized rate substitutes a longer-run estimate when spot yields are judged abnormally depressed by monetary policy or flight-to-quality flows.
- **Matching.** An equity risk premium is measured relative to a specific risk-free proxy. Pairing it with a different proxy produces an internally inconsistent result. If a spot yield is used when the published premium assumed a normalized rate, the premium must be adjusted by the difference.
- **Currency.** A non-USD cash flow needs a risk-free rate in that currency (for example, a German government bond yield for a euro cash flow).

As an example of current published guidance, Kroll reaffirmed on September 2, 2026 its recommended 5.0% U.S. equity risk premium, to be matched with the spot 20-year U.S. Treasury yield when building USD-denominated discount rates. Kroll also kept its guidance to pair that premium with the 20-year Treasury spot yield on the valuation date. Earlier in 2026 its materials described the proxy as the higher of a 3.5% normalized rate or the spot yield. Published guidance is revised periodically, so the version in force at each valuation date must be confirmed. [Kroll Assesses Effect of U.S. Monetary and Fiscal Policies on Treasury Yields +2](https://www.kroll.com/en/publications/valuation/kroll-assesses-effect-us-monetary-fiscal-policies)

**Data sources:** the Federal Reserve H.15 release and the U.S. Treasury's daily yield curve publish constant-maturity Treasury yields.

#### Equity Risk Premium

The equity risk premium (ERP) is the expected excess return of the market over the risk-free rate:

$$ERP = E(R_m) - r_f$$

| Estimation Approach | Description | Considerations |
| --- | --- | --- |
| Historical (realized) | Average excess returns over a long period | Arithmetic vs geometric averaging; sample period dependence; look-back bias |
| Supply-side | Builds expected return from fundamentals (earnings, dividends, growth) | Requires judgments on growth and valuation changes |
| Implied | Solves for the discount rate that equates current index price to expected cash flows | Sensitive to growth assumptions; varies with market level |
| Survey | Reports what practitioners or investors state | Subjective; may lag |
| Recommended or published | Consolidates several of the above into a point recommendation | Must be paired with the stated risk-free proxy |

Valuation-date specificity matters. For instance, Kroll raised its recommended U.S. ERP to 5.5% in April 2025 and then lowered it to 5.0% in September 2025. A report for one date can therefore properly use a different premium from a report for another date. Kroll's current eurozone guidance differs from its U.S. guidance: a 5.0% to 5.5% eurozone ERP range with a 2.5% normalized German risk-free rate, effective January 30, 2026. Other providers (for example, academic or independent estimators who publish implied premiums) reach different figures, and an expert should explain the choice of source. [Kroll increases recommended ERP to 5.5% +2](https://www.bvresources.com/articles/bvwire/kroll-increases-recommended-erp-to-55)

#### Beta

Beta measures the sensitivity of a stock's returns to market returns:

$$\beta = \frac{Cov(R_i, R_m)}{Var(R_m)}$$

**Estimation choices:**

| Choice | Typical Practice | Issues |
| --- | --- | --- |
| Return interval and window | Five years of monthly returns, or two years of weekly returns | Shorter intervals can suffer from thin-trading bias; longer windows may span structural change |
| Market index | Broad index (for example, S&P 500) | Index choice changes the estimate |
| Raw vs adjusted | Adjust toward 1.0 | Raw betas mean-revert |
| Peer set | Guideline public companies similar in risk and business | Comparability, size, and diversification differences |
| Central tendency | Median is common | Mean is distorted by outliers |

**Adjustments:**

- **Blume adjustment:** $\beta_{adj} = 0.67\,\beta_{raw} + 0.33$.
- **Vasicek adjustment:** shrinks the raw beta toward a prior using relative variances, giving $\beta_{adj} = w\,\beta_{raw} + (1-w)\,\beta_{prior}$.
- **Sum (Dimson) beta:** regresses stock returns on current and lagged market returns and sums the slope coefficients, to address infrequent trading.

**Unlevering and relevering.** Observed betas embed each peer's capital structure. To compare and apply them, remove the peers' financial leverage and relever to the subject's target structure.

Hamada (debt beta of zero, tax shield assumed to be at the cost of debt):

$$\beta_U = \frac{\beta_L}{1 + (1-t)\dfrac{D}{E}}, \qquad \beta_L = \beta_U\left[1 + (1-t)\frac{D}{E}\right]$$

Harris-Pringle style formulation with a nonzero debt beta (tax shields are as risky as operations):

$$\beta_L = \beta_U + (\beta_U - \beta_D)\frac{D}{E}$$

Where $t$ is the marginal tax rate, $D/E$ is the market-value debt-to-equity ratio, and $\beta_D$ is the debt beta. Different formulas give different results, so the method used for unlevering must be the one used for relevering.

**Total beta.** Some practitioners divide beta by the correlation of the stock with the market, giving $\beta_{total} = \beta/\rho_{i,m}$ (equivalently, $\sigma_i/\sigma_m$), to reflect an undiversified owner. This is a debated approach. A diversified hypothetical buyer, as contemplated by fair market value, would not require compensation for diversifiable risk, while investment value for a specific undiversified owner might. [Inference] Its use is more defensible when the standard of value is investor-specific than when it is market-participant-based.

#### Size Premium

Empirical studies of U.S. equity returns have found that smaller-capitalization stocks have earned returns beyond those predicted by CAPM. Published decile-based studies report these premiums by market capitalization range.

Points to address when applying a size premium:

- Estimate the **equivalent public market capitalization** of the subject, not its book value or the price of a controlling interest.
- Use a premium measured consistently with the beta method (for example, a premium that is a residual after the beta adjustment is not interchangeable with a raw return differential).
- Consider the debate on persistence: some research questions whether the size effect persists after accounting for other factors, so the expert should show awareness of the literature and why the premium remains appropriate for the valuation date.
- Avoid double counting size with a company-specific premium that restates the same small-scale risk.

#### Industry Risk Premium

The industry risk premium (IRP) is the premium or discount to the market return attributable to the subject's industry. It is used in the build-up method as a substitute for beta. It can be derived from published industry studies or from the difference between an industry beta and 1.0 multiplied by the ERP:

$$IRP \approx (\beta_{industry} - 1)\times ERP$$

#### Company-Specific Risk Premium

The company-specific risk premium (CSRP) captures risks of the subject that are not reflected in the other components. It is the least objective input and the one most frequently challenged.

| Risk Factor | Consideration |
| --- | --- |
| Customer or supplier concentration | Quantify exposure (percentage of revenue, contract terms) |
| Management depth and key-person dependence | Succession, non-compete protection, employment contracts |
| Forecast uncertainty | Track record of past forecasts versus actuals |
| Scale and diversification beyond what size premium captures | Product, geography, customer base |
| Financial reporting and controls quality | History of restatements, audit quality |
| Regulatory, litigation, or technology exposure | Specific identified items |

**Supportability tests:**

1. Each factor should be tied to documented facts about the subject.
2. The premium should not duplicate adjustments already made in the cash flow forecast (for example, a haircut to projections for the same risk).
3. It should not duplicate other components, such as size premium or a separate marketability discount.
4. The total should be reasonable compared with the rate implied by market transactions.
5. [Inference] Courts and opposing experts tend to give little weight to a CSRP stated as a round number with no explanation, but weight varies by forum.

### The Capital Asset Pricing Model

The basic form:

$$k_e = r_f + \beta \times ERP$$

The form most commonly used for closely held companies adds size and company-specific premiums:

$$k_e = r_f + \beta \times ERP + SP + CSRP$$

where $SP$ is the size premium.

**Assumptions underlying CAPM (all approximate in practice):** investors are diversified, they share expectations, a single-period horizon applies, no frictions exist, and only market risk is priced.

**Strengths:** it is widely understood, uses observable inputs, and ties required return to systematic risk.

**Limitations:** beta estimates are noisy (standard errors can be large), results are sensitive to the peer set, size and company-specific premiums are add-ons outside the model's theory, and observed returns often differ from CAPM predictions.

### The Build-Up Method

The build-up method constructs the cost of equity by summing a risk-free rate and a series of risk premiums:

$$k_e = r_f + ERP + SP + IRP + CSRP$$

It implicitly assumes a beta of 1.0 for the market component and uses the industry premium to reflect industry risk.

| Aspect | Modified CAPM | Build-Up |
| --- | --- | --- |
| Industry or systematic risk | Beta from peer regression | IRP from industry data |
| Requires peer betas | Yes | No |
| Capital structure adjustment | Explicit via unlever and relever | Implicit; leverage effect is not explicitly modeled |
| Transparency of risk drivers | Moderate | High (each component visible) |
| Typical use | When reliable peers exist | When peers are scarce or betas unreliable |
| Principal weakness | Beta noise and peer comparability | Industry premium data quality; assumes average industry leverage |

**Applying the build-up method with a levered capital structure.** An industry premium reflects the average leverage of the industry. If the subject's target capital structure differs materially, the analyst should address the difference (for example, by adjusting the premium) rather than ignore it.

### Other Cost of Equity Approaches

| Approach | Formula or Concept | Typical Use |
| --- | --- | --- |
| Dividend growth | $k_e = \dfrac{D_1}{P_0} + g$ | Stable dividend payers, cross-check |
| Multi-factor models (for example, Fama-French) | Adds size, value (and other) factors to market beta | Academic and some valuation contexts |
| Arbitrage pricing theory | Sensitivities to several macroeconomic factors | Uncommon in practice |
| Implied cost of equity | Solves for the rate implied by observed prices and forecast cash flows | Cross-check against peers or transactions |
| Venture capital target returns | Stage-based required returns | Start-ups with high uncertainty |
| Country-risk-adjusted | Adds a country risk premium to the base rate | Cross-border subjects |

For venture-stage companies, target returns are much higher than WACC for mature firms. They compensate for the typical optimism of projections and the high failure rate. [Inference] Using them with already probability-weighted or conservative forecasts risks double counting risk.

### Cost of Debt and Preferred Equity

**Pre-tax cost of debt** $k_d$ should reflect the rate at which the subject (or a similar borrower) could borrow at the valuation date on a long-term basis, not its historical coupon rates.

Estimation approaches:

- Yield to maturity on the subject's publicly traded debt, if it has any.
- Yield on bonds of comparable credit quality.
- A **synthetic rating**, derived from interest coverage and other ratios, mapped to a credit spread added to the risk-free rate.
- Quotes from lenders for private companies, adjusted for fees.

**After-tax cost of debt:**

$$k_{d,AT} = k_d(1 - t)$$

The marginal tax rate should be used. If the company cannot use the interest deduction (for example, because it has persistent losses), the tax shield may be reduced or deferred, and the rate should reflect that.

**Promised vs expected yield.** For speculative-grade borrowers, the promised yield exceeds the expected return after default losses. Using the promised yield overstates the cost of debt component. [Inference] This is a refinement used in specialized contexts and is not always applied.

**Preferred equity:**

$$k_p = \frac{D_p}{P_p}$$

where $D_p$ is the annual preferred dividend and $P_p$ is the market price. Preferred dividends are not tax-deductible.

### Capital Structure Weights

The WACC weights should be based on **market values** of debt and equity, not book values, and should reflect the capital structure a market participant would assume.

| Basis | When Appropriate |
| --- | --- |
| Actual capital structure | Subject's structure is stable and consistent with the industry; investment value for a specific owner |
| Industry average structure | Subject's current structure is unrepresentative |
| Peer median or target structure | Hypothetical buyer under fair market value; subject management has stated a target |
| Optimal structure | Rare; requires analysis of the tax and distress costs of debt |

**Items to include in debt:** interest-bearing debt, capital (finance) lease obligations, and other debt-like claims that the market treats as financing. Operating lease treatment must be consistent with the cash flows (if lease expense is already deducted in operating cash flows, the lease liability is generally not included in debt).

**Circularity.** If the weights are based on the subject's concluded value, equity value is both an input to the WACC and an output of the valuation, so the calculation must be iterated until the result converges. This is illustrated in the worked example below.

### Weighted Average Cost of Capital

$$WACC = k_e\frac{E}{V} + k_d(1-t)\frac{D}{V} + k_p\frac{P}{V}$$

where $V = E + D + P$ is the market value of invested capital.

**Relationship to the unlevered cost of capital.** With taxes and a perpetual constant debt ratio, the Modigliani-Miller framework implies:

$$WACC = k_u\left(1 - t\frac{D}{V}\right)$$

where $k_u$ is the unlevered cost of capital (the return required on the operating assets with no debt). This shows that debt reduces WACC only through the interest tax shield. Different assumptions about how debt is managed (constant ratio vs constant dollar amount) change this relationship.

**When WACC is the wrong tool.** Where capital structure changes materially during the forecast (for example, a leveraged buyout with scheduled paydown), a single constant WACC does not reflect that change. The adjusted present value (APV) method values the operations at the unlevered cost and adds the present value of financing effects, such as tax shields, separately.

**Consistency requirements for WACC:**

- Apply WACC to after-tax free cash flow to the firm, not to cash flow after interest.
- Do not deduct interest in the cash flow and also include debt in the weights.
- Convert the resulting enterprise value to equity by subtracting debt and debt-like items and adding non-operating assets.

### From Discount Rate to Capitalization Rate

For a benefit stream growing at a constant rate $g$, the capitalization rate is:

$$c = k - g$$

and the value is:

$$V_0 = \frac{CF_1}{k - g}$$

If cash flows arrive evenly through the year, a mid-year convention increases value by a factor of $(1+k)^{0.5}$, which is equivalent to a lower capitalization rate:

$$c_{mid} = \frac{k - g}{(1+k)^{0.5}}$$

The growth rate $g$ must be sustainable. It cannot exceed the long-run growth of the economy indefinitely. It must also be consistent with the reinvestment embedded in the cash flow. In steady state, $g = RR \times RONIC$, where $RR$ is the reinvestment rate and $RONIC$ is the return on new invested capital.

### Level of Value, Marketability, and Tax Considerations

- **Marketability.** A rate built from public market data reflects liquid securities. A discount for lack of marketability is generally applied to the resulting value, not by embedding an illiquidity premium in the rate. Doing both double counts, and doing neither may be required in a forum whose standard of value disallows such discounts. The analyst must make the choice explicit.
- **Control.** A discount rate based on minority market returns, used with cash flows normalized for a controlling owner's decisions, produces a marketable controlling value. The two sides of that calculation should be reconciled and explained.
- **Taxes.** The treatment of taxes in the cash flows must match the rate. For pass-through entities, there is professional disagreement on whether and how to tax-affect earnings, and the discount rate should be consistent with whichever approach is chosen. Current tax law at the valuation date governs the rate used.
- **Valuation date.** All market inputs (risk-free rate, premiums, betas, credit spreads) are as of the valuation date. Information not known or knowable on that date is generally excluded, though standards vary by jurisdiction.
- **Inflation and currency.** Nominal cash flows use a nominal rate. International subjects may need a country risk premium and an inflation differential adjustment.

### Rate Selection by Dispute Context

| Context | Rate Considerations |
| --- | --- |
| Fair market value (tax, buy-sell, divorce in many states) | Market-participant required return; typically WACC or cost of equity from market data |
| Statutory fair value (appraisal, oppression) | Rate consistent with the forum's treatment of discounts; some courts scrutinize size and company-specific premiums closely |
| Financial reporting (business combinations, impairment) | Market participant assumptions; weighted average return on assets (WARA) reconciled to WACC |
| Solvency and fraudulent transfer | Rate on projections available at the transfer date; sensitivity to management's projections |
| Lost profits and lost business value | Rate reflects the risk of the but-for cash flows; risk adjustments should not be applied twice (in the scenarios and in the rate) |
| Investment value for a specific owner | Owner-specific required return, which may include total-beta-type adjustments |

**Weighted average return on assets (WARA).** In purchase price allocations, the required returns on individual assets (working capital, fixed assets, intangibles, goodwill) are weighted by their fair values:

$$WARA = \sum_i w_i\, r_i$$

The WARA should approximate the WACC and the transaction's internal rate of return. A large gap is a signal that one of the individual asset rates, or the projections, is mis-specified.

### Worked Example

**Example**

Facts (illustrative inputs, not market data): Harbor Logistics, Inc. is a privately held regional freight company. The valuation date is December 31, 2025. The task is to estimate WACC and a capitalization rate for expected free cash flow to the firm of 4,000 (USD thousands) in the next year, with long-term growth of 3.0%. The marginal tax rate is 25%.

**Step 1: Unlever peer betas** (Hamada)

| Peer | Levered Beta | D/E | Unlevered Beta |
| --- | --- | --- | --- |
| 1 | 1.20 | 0.30 | 0.980 |
| 2 | 1.05 | 0.20 | 0.913 |
| 3 | 1.35 | 0.50 | 0.982 |
| 4 | 0.95 | 0.10 | 0.884 |
| 5 | 1.25 | 0.40 | 0.962 |

For peer 1: $\beta_U = \dfrac{1.20}{1 + 0.75 \times 0.30} = \dfrac{1.20}{1.225} = 0.980$. The median unlevered beta is 0.96 (peer 5 is the middle value, 0.962; the mean is 0.944).

**Step 2: Relever to a target structure** of 25% debt and 75% equity, so $D/E = 0.3333$:

$$\beta_L = 0.96\left[1 + 0.75 \times 0.3333\right] = 0.96 \times 1.25 = 1.20$$

**Step 3: Cost of equity (modified CAPM)** with illustrative inputs: risk-free rate 4.5% (spot 20-year Treasury on the valuation date), ERP 5.0%, size premium 3.0%, CSRP 1.5%:

$$k_e = 4.5\% + 1.20 \times 5.0\% + 3.0\% + 1.5\% = 15.0\%$$

**Step 4: Cross-check with build-up.** An industry premium of about 1.0%, consistent with an industry beta near 1.2 ($(1.2 - 1.0) \times 5.0\% = 1.0\%$):

$$k_e = 4.5\% + 5.0\% + 3.0\% + 1.0\% + 1.5\% = 15.0\%$$

The two methods agree by construction in this example. In practice they usually diverge, and the divergence should be explained.

**Step 5: After-tax cost of debt.** Pre-tax borrowing rate 7.0%:

$$k_{d,AT} = 7.0\% \times (1 - 0.25) = 5.25\%$$

**Step 6: WACC**

$$WACC = 0.75 \times 15.0\% + 0.25 \times 5.25\% = 11.25\% + 1.3125\% = 12.56\%$$

**Step 7: Capitalization rate and enterprise value**

$$c = 12.56\% - 3.0\% = 9.56\%$$



$$EV = \frac{4{,}000}{0.0956} = 41{,}841$$

**Output**

| Component | Value |
| --- | --- |
| Cost of equity | 15.0% |
| After-tax cost of debt | 5.25% |
| WACC | 12.56% |
| Capitalization rate | 9.56% |
| Enterprise value (end-year timing) | 41,841 |
| Enterprise value (mid-year timing, factor $1.1256^{0.5} = 1.0610$) | about 44,390 |

#### Build-Up Composition of the Cost of Equity

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-labelledby="ketitle">
<title id="ketitle">Cost of Equity Composition (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Cost of Equity Composition (svg_diagram)</text>
<text x="380" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Illustrative modified CAPM, total 15.0%</text>
<rect x="60" y="80" width="180" height="60" fill="#8FB8DE" stroke="#1F3F5F" stroke-width="2" />
<rect x="240" y="80" width="240" height="60" fill="#5B8FC4" stroke="#1F3F5F" stroke-width="2" />
<rect x="480" y="80" width="120" height="60" fill="#E8B86D" stroke="#7A4A10" stroke-width="2" />
<rect x="600" y="80" width="60" height="60" fill="#D98A6A" stroke="#7A3A1A" stroke-width="2" />
<text x="150" y="115" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">4.5%</text>
<text x="360" y="115" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">6.0%</text>
<text x="540" y="115" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">3.0%</text>
<text x="630" y="115" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">1.5%</text>
<text x="150" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Risk-free rate</text>
<text x="360" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Beta 1.20 x ERP 5.0%</text>
<text x="540" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Size premium</text>
<text x="640" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CSRP</text>
<line x1="60" y1="215" x2="660" y2="215" stroke="#333333" stroke-width="2" />
<line x1="60" y1="208" x2="60" y2="222" stroke="#333333" stroke-width="2" />
<line x1="660" y1="208" x2="660" y2="222" stroke="#333333" stroke-width="2" />
<text x="360" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cost of equity = 15.0%</text>
</svg>

#### Sensitivity

Holding free cash flow of 4,000 and $g = 3.0\%$ constant:

| WACC | Capitalization Rate | Enterprise Value | Change from Base |
| --- | --- | --- | --- |
| 11.56% | 8.56% | 46,729 | +11.7% |
| 12.56% | 9.56% | 41,841 | Base |
| 13.56% | 10.56% | 37,879 | -9.5% |

Each 1.0% of company-specific premium raises WACC by 0.75% (the equity weight). That reduces enterprise value by about 7.3%, from 41,841 to about 38,797 ($c = 10.31\%$). This shows why an unsupported CSRP is consequential.

#### Iterating the Weights to Convergence

Suppose the subject has actual debt of 12,000 that a buyer would assume, and the same inputs apply. The equity value is the concluded enterprise value less 12,000, so $D/V$, the relevered beta, the cost of equity, and WACC all depend on the answer.

| Iteration | Starting EV | $D/V$ | Relevered Beta | $k_e$ | WACC | Resulting EV |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 41,841 | 28.7% | 1.250 | 15.25% | 12.38% | 42,642 |
| 1 | 42,642 | 28.1% | 1.242 | 15.21% | 12.41% | 42,522 |
| 2 | 42,522 | 28.2% | 1.243 | 15.22% | 12.40% | 42,539 |

The result converges at about 42,540 (WACC about 12.40%), and the difference between the last two iterations is under 0.05%.

**Conclusion of the example:** the rate is the product of several separate judgments (peer set, premiums, capital structure), and each is traceable to documented inputs. Sensitivity analysis shows how much of the conclusion depends on each one.

### Forensic Review of an Opposing Expert's Rate

| Review Test | What to Examine |
| --- | --- |
| Matching | Does the rate fit the cash flow (equity vs invested capital, nominal vs real, currency)? |
| Input consistency | Are the risk-free rate and ERP paired from the same source and maturity? Are spot and normalized inputs mixed? |
| Valuation-date data | Are all inputs as of the valuation date, or do they include hindsight? |
| Peer set | Are betas from comparable companies? Are outliers and thinly traded stocks addressed? |
| Levering | Are betas unlevered and relevered with the same formula and a target, not a convenient, capital structure? |
| Size premium | Is the market-cap measure appropriate? Is the premium source cited and consistent with the beta method? |
| CSRP | Is each factor documented and not duplicated elsewhere? |
| Double counting | Are risks reflected in the forecast, the rate, and a discount for marketability all at once? |
| Reasonableness | What IRR does the conclusion imply? How does it compare with transaction or market evidence? |
| Sensitivity | Does the report disclose how the value changes with the rate? |

[Inference] Courts in several jurisdictions have given limited weight to rate components that lack documented support. The extent of that scrutiny varies by forum and decision-maker.

### Common Errors and Red Flags

- Using the cost of equity to discount FCFF, or WACC to discount FCFE.
- Pairing an ERP measured against one risk-free proxy with a different proxy.
- Using book values for capital structure weights, or a historical coupon for the cost of debt.
- Unlevering betas with one formula and relevering with another.
- Applying a size premium based on the wrong measure of size, or in addition to a CSRP that restates it.
- A CSRP stated without documented factors, or one that duplicates forecast haircuts.
- Embedding an illiquidity premium in the rate and then applying a discount for lack of marketability.
- Ignoring the circularity between concluded value and capital structure weights.
- Mixing nominal cash flows with real rates, or a USD cash flow with a foreign-currency rate.
- Using market data from a date other than the valuation date.
- Failing to reconcile WACC with implied multiples, transaction returns, or WARA.
- Omitting sensitivity analysis.

### Documentation Checklist

- State the cash flow measure, level of value, standard of value, currency, and valuation date the rate is built for.
- Cite the source and date for each market input (risk-free rate, ERP, betas, size premium, credit spreads).
- Show the peer set, selection criteria, and the unlevering and relevering calculations.
- Explain each premium and its supporting facts, and state how double counting was avoided.
- Show the capital structure basis and the iteration if weights depend on value.
- Present the cost of equity under at least one alternative method as a cross-check.
- Reconcile the rate to implied multiples, transaction IRR, or WARA where applicable.
- Provide a sensitivity table for the key inputs.
- Retain the workfile so another qualified analyst can reproduce the rate.

**Conclusion**

The cost of capital translates risk into a rate. The modified CAPM and the build-up method estimate the cost of equity, the cost of debt is built from current borrowing conditions, and WACC combines them at market-value weights for discounting cash flow to invested capital. A defensible rate is one whose inputs are as of the valuation date, whose components are documented and not duplicated, whose structure matches the cash flow it discounts, and whose effect on value is disclosed through sensitivity analysis. Published guidance, market data, and legal treatment of rate components change over time and vary by jurisdiction, so every input and authority should be verified at the time of the engagement.

**Related Topics**

- Income Approach: Discounted Cash Flow and Capitalization of Earnings
- Terminal Value and Reinvestment Consistency
- Discounts for Lack of Marketability and Control Premiums
- Guideline Public Company Selection and Beta Peer Groups
- Size Premium Evidence and Its Critics
- Company-Specific Risk Premium Support and Rebuttal
- Adjusted Present Value and Variable Capital Structure
- Weighted Average Return on Assets and Purchase Price Allocation
- Discount Rates for Lost Profits and Damages Streams
- Tax-Affecting Pass-Through Entities
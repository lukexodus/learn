## Income Approach including Discounted Cash Flow and Capitalization of Earnings


The income approach estimates the value of a business, or an interest in it, from the economic benefits it is expected to generate, converted to a present value with a rate that reflects the risk of receiving those benefits. Two families of methods implement it. **Capitalization of earnings** converts a single representative benefit stream into value with a capitalization rate. **Discounted cash flow (DCF)** discounts an explicit multi-period forecast plus a terminal value. In disputes, income approach conclusions are often the most scrutinized, because small input changes move value materially and many inputs are judgment-based.

### Conceptual Foundation

The approach rests on the **principle of anticipation**: value today equals the present value of expected future economic benefits. Every income approach method has three parts:

1. A measure of **economic benefit** (net cash flow, earnings, dividends).
2. A **forecast or assumption** about how that benefit grows or declines.
3. A **rate** that converts benefits to present value and reflects risk.

Refresher on two concepts that determine the inputs:

- **Standard of value** is the legal or contractual definition of value being measured (fair market value, statutory fair value, investment value). It dictates whose perspective the cash flows and rates reflect and which discounts may apply.
- **Premise of value** is the assumption about how the business is used, usually going concern.

**Key Points**

- The income approach produces a value on the basis implied by its inputs. The cash flows, discount rate, and tax treatment determine whether the result is a controlling or minority value, a marketable or nonmarketable value, and an equity or invested-capital value.
- Professional standards (AICPA VS Section 100, ASA BVS, USPAP, IVS) require the analyst to consider the income approach and to document why it was used or rejected.

### When the Income Approach Is Appropriate

| Situation | Suitability | Typical Method |
| --- | --- | --- |
| Mature, stable operating company with predictable cash flow | Strong | Capitalization of earnings or short-horizon DCF |
| Company with changing growth, margins, or capital intensity | Strong | DCF |
| Start-up or early stage with negative current cash flow | Possible but high uncertainty | DCF with scenarios, venture-style rates |
| Cyclical business | Requires normalization over a full cycle | Capitalization of cycle-average earnings or DCF |
| Asset holding or real estate entity | Limited; asset approach often primary | Asset approach, income as cross-check |
| Company in distress, liquidation likely | Limited | Liquidation analysis, DCF under restructuring scenario |
| No reliable forecasts and unreliable history | Weak | Market approach primary; income as cross-check |

### Economic Benefit Streams and the Matching Principle

The measure of benefit, the discount rate, the tax treatment, and the balance sheet adjustments must all describe the same claimants.

$$FCFF = EBIT(1-t) + Dep - CapEx - \Delta NWC$$



$$FCFE = NI + Dep - CapEx - \Delta NWC + NetBorrowing$$

Here $FCFF$ is free cash flow to the firm (all capital providers), $FCFE$ is free cash flow to equity, $Dep$ is depreciation and amortization, $CapEx$ is capital expenditures, and $\Delta NWC$ is the change in net working capital.

| Benefit Stream | Discount Rate | Result Before Bridge | Required Adjustments |
| --- | --- | --- | --- |
| FCFF (net cash flow to invested capital) | WACC | Enterprise value | Subtract debt and debt-like items; add non-operating assets |
| FCFE (net cash flow to equity) | Cost of equity | Equity value | Add non-operating assets (if excluded from cash flow) |
| Dividends | Cost of equity | Equity value (minority, marketable orientation) | Consider payout policy and retention |
| Net income | Equity capitalization rate | Equity value | Use only if capex and working capital needs are minimal or accounted for |
| EBITDA or EBIT | Capitalization rate for invested capital | Enterprise value | Market-derived rates mix income and market approach concepts |

The most common technical failure is a mismatch, for example discounting FCFF at the cost of equity, or discounting FCFE at WACC.

### Normalizing Historical Results

Historical results are the starting point for capitalization and a reference for forecasts. Normalization restates them as the benefit stream a hypothetical owner would expect, consistent with the standard of value.

| Category | Examples |
| --- | --- |
| Owner and related-party items | Compensation above or below market, personal expenses run through the business, below- or above-market related-party rent |
| Non-recurring items | Legal settlements, insurance proceeds, one-time restructuring, disaster losses |
| Non-operating items | Gains or losses on asset sales, investment income, income from excess assets |
| Accounting differences | Cash vs accrual, inventory method (LIFO vs FIFO), capitalization vs expensing, revenue recognition timing |
| Capital structure | Interest income and expense removed for invested-capital methods |
| Pro forma items | Full-year effect of acquisitions or closed lines |

**Forensic accounting overlay.** In disputes the financial records may be unreliable or contested, so the analyst performs earnings quality tests before normalizing:

- Cash conversion: $\frac{\text{Cash flow from operations}}{EBITDA}$ persistently below 1 may indicate aggressive accruals.
- Trend analysis of days sales outstanding, inventory days, and accrual ratios.
- Revenue cutoff testing and review of period-end entries.
- Identification of owner expenses embedded in operating costs and unrecorded liabilities.
- Reconciliation of tax returns, financial statements, and bank records.

Adjustments should be supported by documents, not just interviews, and each should be classified as recurring or non-recurring.

### Forecasting

A DCF forecast has these elements:

- **Revenue drivers**: volume, price, market share, customer concentration, backlog, contracts.
- **Margin structure**: variable vs fixed costs, operating leverage, wage and input inflation.
- **Capital needs**: capex needed to support growth, replacement vs growth capex, working capital intensity.
- **Taxes**: cash taxes at an appropriate rate, treatment of net operating losses and entity form.
- **Explicit period length**: long enough for the business to reach a steady state, often five to ten years, longer for high-growth or cyclical firms.

**Managing forecast risk in disputes.**

- Distinguish projections prepared in the ordinary course of business from those prepared in anticipation of the dispute. Courts and tribunals tend to give more weight to contemporaneous projections. [Inference] Weight varies by forum and by the quality of the foundation.
- Test management's track record. A simple measure of forecast bias is:

$$\text{Bias} = \frac{\sum (F_t - A_t)}{\sum A_t}$$

where $F_t$ is forecast and $A_t$ is actual for period $t$. Persistent positive bias supports a haircut or higher discount rate.

- Compare growth and margins against industry data and the company's history. Hockey-stick patterns need explicit support.
- Apply the **known or knowable** principle: use information available at the valuation date. Hindsight use is jurisdiction-specific.
- Use scenario analysis or probability weighting where outcomes are binary or highly uncertain:

$$E[V] = \sum_i p_i V_i$$

### Discount Rate Development

#### Cost of Equity

**CAPM and its extension:**

$$k_e = r_f + \beta \times ERP + SP + CSRP$$

where $r_f$ is the risk-free rate, $\beta$ is systematic risk, $ERP$ is the equity risk premium, $SP$ is the size premium, and $CSRP$ is the company-specific risk premium.

**Build-up method** (common for closely held businesses with no observable beta):

$$k_e = r_f + ERP + SP + IRP + CSRP$$

where $IRP$ is the industry risk premium.

| Component | Common Practice | Issues to Address |
| --- | --- | --- |
| Risk-free rate | Yield on long-term U.S. Treasury as of the valuation date (20-year is common) | Maturity matching; spot vs normalized rates |
| Equity risk premium | Published recommendations or long-horizon historical data (supply-side vs historical) | Must be consistent with the risk-free rate definition used |
| Beta | Regression of guideline public company returns, adjusted, then unlevered and relevered | Peer comparability; thin trading; leverage differences |
| Size premium | Empirical premium for smaller capitalization firms | Consistency with the beta estimation; debate on persistence |
| CSRP | Analyst judgment tied to identifiable factors | Double counting with forecast haircuts or a marketability discount; documentation |

**Beta adjustments.** A common adjustment (Blume) is $\beta_{adj} = 0.67\,\beta_{raw} + 0.33$. Unlevering and relevering use the capital structure and tax rate:

$$\beta_L = \beta_U\left[1 + (1-t)\frac{D}{E}\right]$$

Variants exist that assume different debt beta or tax shield treatments.

**Company-specific risk premium.** A defensible CSRP is tied to identifiable risk drivers such as customer concentration, key-person dependence, supplier reliance, small scale, forecast uncertainty, litigation exposure, or weak financial controls. A CSRP that has no documented basis is a frequent target of cross-examination.

#### Cost of Debt and WACC

$$WACC = k_e\frac{E}{V} + k_d(1-t)\frac{D}{V}$$

where $k_d$ is the pre-tax cost of debt and $V = D + E$. Points to address:

- Use market-based capital structure weights (target or industry-based), not book values.
- Cost of debt should reflect current market yields for the company's risk, not historical coupons.
- If the capital structure is derived from the result (value-dependent weights), iteration is required to avoid circularity.

#### Rate Reasonableness Cross-Checks

- Implied internal rate of return on the concluded value.
- Comparison against observed returns on comparable investments, transaction-implied rates, and, in purchase price allocation settings, the weighted average return on assets.
- **Venture and early-stage rates**: target returns for early-stage investors are far higher than WACC for mature firms, because they absorb typical optimism in founder projections. [Inference] Using them with already-conservative probability-weighted forecasts risks double counting.

### Capitalization Rate and Growth

Capitalization converts a single-period benefit to value. The capitalization rate is the discount rate less the long-term growth rate:

$$c = k - g$$

and the capitalization factor is $\frac{1}{c}$.

**Choosing $g$:**

- Long-term growth is typically bounded by expected long-run inflation and real growth of the economy or industry, because a business cannot grow faster than the economy indefinitely.
- Growth requires reinvestment. In steady state:

$$g = RR \times RONIC$$

where $RR$ is the reinvestment rate (net investment divided by after-tax operating profit) and $RONIC$ is the return on new invested capital.

Zero-reinvestment growth is only consistent with an unrealistically high $RONIC$.

### Capitalization of Earnings Method

For a stable or steadily growing business, value is:

$$V_0 = \frac{CF_1}{k - g}$$

where $CF_1$ is the expected benefit in the next period. If the available benefit is the current-period figure $CF_0$, then $CF_1 = CF_0(1+g)$:

$$V_0 = \frac{CF_0(1+g)}{k - g}$$

A common error is dividing $CF_0$ by $(k-g)$ without growing it, which understates value.

**Mid-year adjustment.** If cash flows arrive evenly through the year, multiply by $(1+k)^{0.5}$:

$$V_0 = \frac{CF_1}{k-g}(1+k)^{0.5}$$

**Conditions for use:**

- The normalized benefit is representative of future years.
- Growth is stable and risk is stable.
- Capex roughly supports the assumed growth. Capitalizing earnings with depreciation exceeding capex, or the reverse, distorts value.

**Example**

Facts (illustrative): A debt-free professional services firm has reported pre-tax income of $1,150 thousand. The owner is paid $420 thousand, but market compensation for the role is $240 thousand. The firm paid a non-recurring legal settlement of $60 thousand and recorded a $40 thousand gain on an equipment sale. It rents from a related party at $90 thousand, versus $130 thousand at market. Tax rate is 26\%. Depreciation is $150 thousand, capex $160 thousand, and working capital increased $20 thousand. Cost of equity is 15.0% and long-term growth is 3.0%. Excess cash not needed for operations is $250 thousand.

| Item ($ thousands) | Amount |
| --- | --- |
| Reported pre-tax income | 1,150 |
| Add back owner compensation above market (420 less 240) | +180 |
| Add back non-recurring legal settlement | +60 |
| Remove gain on equipment sale | -40 |
| Adjust related-party rent to market (130 less 90) | -40 |
| Normalized pre-tax income | 1,310 |
| Income taxes at 26% | -341 |
| Normalized after-tax income | 969 |
| Add depreciation | +150 |
| Less capital expenditures | -160 |
| Less increase in working capital | -20 |
| Normalized net cash flow, current year | 939 |

Capitalization rate:

$$c = 0.15 - 0.03 = 0.12$$

Next-year net cash flow:

$$CF_1 = 939 \times 1.03 = 967.2$$

Operating value:

$$V_0 = \frac{967.2}{0.12} = 8{,}060$$

Equity value, adding excess cash of 250 (no debt):

$$8{,}060 + 250 = 8{,}310$$

**Output**

- Implied capitalization factor: $\frac{1}{0.12} = 8.33$ times next-year cash flow, or $\frac{8{,}060}{939} = 8.58$ times current-year cash flow.
- Incorrectly capitalizing the current-year figure without growth gives $\frac{939}{0.12} = 7{,}825$, understating operating value by about 3%.

#### Excess Earnings Method

The excess earnings (formula) method, associated with Revenue Ruling 68-609, separates returns on net tangible assets from returns attributable to intangibles:

$$V = TA + \frac{E - r_{TA} \times TA}{c_{EE}}$$

where $TA$ is the fair value of net tangible assets, $E$ is normalized after-tax earnings, $r_{TA}$ is the required return on tangible assets, and $c_{EE}$ is the capitalization rate applied to excess earnings.

**Example:** with $E = 969$, $TA = 3{,}000$, $r_{TA} = 10\%$, and $c_{EE} = 20\%$:

$$V = 3{,}000 + \frac{969 - 300}{0.20} = 3{,}000 + 3{,}345 = 6{,}345$$

The implied overall rate on after-tax earnings is $\frac{969}{6{,}345} = 15.3\%$.

**Cautions:** the result is sensitive to the two rates, and the method does not explicitly model growth or reinvestment, so it can diverge from a cash-flow capitalization of the same business. The IRS guidance treats it as a method of last resort when better approaches are unavailable. In some marital dissolution contexts it is also used to separate goodwill, with jurisdiction-specific rules.

### Discounted Cash Flow Method

For an explicit forecast of $N$ periods with terminal value $TV_N$:

$$V_0 = \sum_{t=1}^{N}\frac{CF_t}{(1+k)^t} + \frac{TV_N}{(1+k)^N}$$

#### Mid-Year Convention

When cash flows arrive evenly through each year, the exponent for period $t$ becomes $t - 0.5$:

$$V_0 = \sum_{t=1}^{N}\frac{CF_t}{(1+k)^{t-0.5}} + \frac{TV_N}{(1+k)^{N}}$$

- A terminal value from the Gordon growth formula embeds the same mid-year timing, so it is typically discounted with the explicit flows' convention. Equivalently, multiply the end-year result by $(1+k)^{0.5}$.
- A terminal value from an exit multiple is a year-end price, so it is discounted $N$ full periods.

#### Stub Period

If the valuation date falls part way through a fiscal year with fraction $s$ of the year remaining:

- Stub cash flow equals $s \times CF_1$ and is discounted $\frac{s}{2}$ years under mid-period timing.
- Subsequent year $t \geq 2$ is discounted $s + (t-2) + 0.5$ years.
- The terminal value is discounted $s + (N-1)$ years.

#### Terminal Value Methods

| Method | Formula | Strengths | Risks |
| --- | --- | --- | --- |
| Gordon growth | $TV_N = \frac{CF_N(1+g)}{k - g}$ | Internally consistent with the income approach | Highly sensitive to $g$ and $k$; terminal-year normalization required |
| Exit multiple | $TV_N = M \times EBITDA_N$ | Anchors to market evidence | Mixes market approach into income approach; embeds current market conditions |
| Value driver | $TV_N = \frac{NOPAT_{N+1}(1 - g/RONIC)}{WACC - g}$ | Makes reinvestment explicit | Needs a defensible $RONIC$ |
| H-model (fade) | $TV = \frac{CF_0[(1+g_L) + H(g_S - g_L)]}{k - g_L}$ | Handles a linear decline from high to long-term growth | Needs fade assumptions; $H$ is half the fade period |

**Terminal-year normalization:** the final forecast year must represent a sustainable steady state. Check that capex exceeds depreciation by an amount consistent with growth, working capital growth matches revenue growth, margins are sustainable, and any one-time items are removed.

**Example**

Facts (illustrative): Cascade Components, Inc. has 2025 revenue of $20,000 thousand. Valuation date is December 31, 2025. Revenue growth is 8\%, 7\%, 6\%, 5\%, and 4\% for 2026 to 2030, and long-term growth is 3.0\%. EBIT margin is 15.0\%, 15.5\%, 16.0\%, 16.0\%, and 16.0\%. Tax rate on EBIT is 25\%. Depreciation is 3.0\% of revenue, capex 3.5\% of revenue, and working capital investment is 10\% of the revenue change. Interest-bearing debt is $4,000 thousand and excess cash is $600 thousand.

**Step 1: WACC**

Cost of equity (risk-free 4.5%, relevered beta 1.10, ERP 5.0%, size premium 2.0%, CSRP 1.0%):

$$k_e = 4.5\% + 1.10 \times 5.0\% + 2.0\% + 1.0\% = 13.0\%$$

Pre-tax cost of debt 7.0%, after-tax $7.0\% \times 0.75 = 5.25\%$. Target capital structure 80% equity and 20% debt:

$$WACC = 0.80 \times 13.0\% + 0.20 \times 5.25\% = 11.45\%$$

rounded to 11.5%.

**Step 2: Forecast and present values** ($ thousands, figures rounded)

| Line | 2026 | 2027 | 2028 | 2029 | 2030 |
| --- | --- | --- | --- | --- | --- |
| Revenue | 21,600 | 23,112 | 24,499 | 25,724 | 26,753 |
| EBIT | 3,240 | 3,582 | 3,920 | 4,116 | 4,280 |
| Taxes at 25% | (810) | (895) | (980) | (1,029) | (1,070) |
| NOPAT | 2,430 | 2,687 | 2,940 | 3,087 | 3,210 |
| Add depreciation | 648 | 693 | 735 | 772 | 803 |
| Less capex | (756) | (809) | (857) | (900) | (936) |
| Less increase in working capital | (160) | (151) | (139) | (123) | (103) |
| FCFF | 2,162 | 2,420 | 2,679 | 2,836 | 2,974 |
| Discount factor at 11.5% (year-end) | 0.8969 | 0.8044 | 0.7214 | 0.6470 | 0.5803 |
| Present value of FCFF | 1,939 | 1,947 | 1,933 | 1,835 | 1,726 |

Sum of explicit-period present values: about 9,379.

**Step 3: Terminal value (Gordon growth)**

$$TV_{2030} = \frac{2{,}974 \times 1.03}{0.115 - 0.03} = \frac{3{,}063}{0.085} = 36{,}038$$



$$PV(TV) = 36{,}038 \times 0.5803 = 20{,}911$$

**Step 4: Enterprise value and equity bridge**

$$EV = 9{,}379 + 20{,}911 = 30{,}290$$



$$\text{Equity} = 30{,}290 + 600 - 4{,}000 = 26{,}890$$

**Output**

- Terminal value is 69% of enterprise value ($\frac{20{,}911}{30{,}290}$).
- Implied terminal multiple: $\frac{36{,}038}{5{,}083} = 7.1$ times 2030 EBITDA (EBIT 4,280 plus depreciation 803).
- Mid-year convention raises enterprise value by $(1.115)^{0.5} = 1.0559$, to about 31,985 and equity to about 28,585.

**Terminal reinvestment check.** The terminal-year net reinvestment is capex less depreciation plus the working capital increase: $936 - 803 + 103 = 236$. This implies:

$$RR = \frac{236}{3{,}210} = 7.35\%, \qquad RONIC = \frac{g}{RR} = \frac{3.0\%}{7.35\%} = 40.8\%$$

[Inference] A perpetual return of about 41% on new capital is aggressive relative to an 11.5% WACC. If a more conservative $RONIC$ of 15% is assumed, $RR = \frac{3\%}{15\%} = 20\%$:

$$NOPAT_{2031} = 3{,}210 \times 1.03 = 3{,}306$$



$$TV = \frac{3{,}306(1 - 0.20)}{0.085} = 31{,}118, \qquad PV(TV) = 18{,}057$$



$$EV = 9{,}379 + 18{,}057 = 27{,}436$$

This is about 9.4% lower than the unadjusted result, which shows why the terminal reinvestment assumption matters.

**Sensitivity of enterprise value** ($ thousands, end-year convention, explicit FCFF held constant)

| WACC \ Terminal growth | 2.0% | 3.0% | 4.0% |
| --- | --- | --- | --- |
| 10.5% | 31,293 | 34,422 | 38,514 |
| 11.5% | 27,907 | 30,290 | 33,309 |
| 12.5% | 25,168 | 27,030 | 29,329 |

The range from the lowest to the highest cell is about 53% of the lowest value. A defensible report discloses this sensitivity and explains why the selected inputs fall where they do.

#### Present Value Composition (Illustration)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="pvtitle">
<title id="pvtitle">Present Value Composition of Enterprise Value (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Present Value Composition of Enterprise Value (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Illustrative example in USD thousands, WACC 11.5%, terminal growth 3.0%</text>
<line x1="30" y1="270" x2="730" y2="270" stroke="#333333" stroke-width="2" />
<rect x="40" y="251.5" width="80" height="18.5" fill="#4A7FB5" stroke="#1F3F5F" />
<rect x="150" y="251.4" width="80" height="18.6" fill="#4A7FB5" stroke="#1F3F5F" />
<rect x="260" y="251.5" width="80" height="18.5" fill="#4A7FB5" stroke="#1F3F5F" />
<rect x="370" y="252.4" width="80" height="17.6" fill="#4A7FB5" stroke="#1F3F5F" />
<rect x="480" y="253.5" width="80" height="16.5" fill="#4A7FB5" stroke="#1F3F5F" />
<rect x="590" y="70" width="80" height="200" fill="#E08A2E" stroke="#7A4A10" />
<text x="80" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1,939</text>
<text x="190" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1,947</text>
<text x="300" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1,933</text>
<text x="410" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1,835</text>
<text x="520" y="246" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1,726</text>
<text x="630" y="63" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">20,911</text>
<text x="80" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2026</text>
<text x="190" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2027</text>
<text x="300" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2028</text>
<text x="410" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2029</text>
<text x="520" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2030</text>
<text x="630" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Terminal</text>
<text x="300" y="315" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Explicit period PV: 9,379 (31%)</text>
<text x="630" y="315" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Terminal value PV: 20,911 (69%)</text>
</svg>

#### Method Selection and Workflow

```mermaid
flowchart TD
    A["Define standard of value, premise, valuation date, subject interest"] --> B["Normalize historical financials and forecast economic benefits"]
    B --> C{"Is the expected benefit stream stable or growing at a steady rate?"}
    C -- "Yes" --> D["Capitalization of earnings: V = CF1 / (k - g)"]
    C -- "No: changing growth, margins, or capital intensity" --> E["DCF: explicit forecast plus terminal value"]
    D --> F["Select capitalization rate: discount rate minus growth"]
    E --> G["Select discount rate: cost of equity or WACC matched to cash flow"]
    G --> H{"Terminal value method"}
    H -- "Gordon growth" --> I["Check growth rate, reinvestment, implied multiple"]
    H -- "Exit multiple" --> J["Check consistency with market approach and implied growth"]
    F --> K["Add non-operating assets; subtract debt if invested-capital basis"]
    I --> K
    J --> K
    K --> L["Apply discounts or premiums per standard of value"]
    L --> M["Cross-check, run sensitivities, reconcile with other approaches"]
```

### From Enterprise Value to the Value of the Subject Interest

**Equity bridge for invested-capital methods:**

$$\text{Equity value} = EV - \text{Debt} - \text{Debt-like items} + \text{Non-operating assets}$$

- Debt-like items include unfunded pension obligations, capital or finance leases, deferred compensation owed, and accrued but unpaid litigation exposures.
- Operating lease treatment must be consistent: if lease payments are already deducted in operating cash flows, the lease liability is generally not subtracted again.
- Non-operating assets (excess cash, investments, idle property) are added at fair value, and the income they generate must be excluded from the operating benefit stream.

**Levels of value.** The cash flows and rate used determine the level of value indicated:

- Cash flows normalized for a controlling owner's decisions (compensation, discretionary expenses) with a market-derived rate tend to indicate a controlling, marketable value.
- Cash flows as currently produced and a minority-oriented rate tend to indicate a marketable minority value.
- Applying control and marketability discounts or premiums depends on the standard of value and the forum. Some statutory fair value jurisdictions disallow some or all of these discounts, while fair market value generally contemplates them.

**Tax-affecting pass-through earnings.** For S corporations, LLCs, and partnerships, analysts disagree on whether and how to tax-affect earnings. Positions include no adjustment, tax-affecting at the corporate rate, and models that account for the shareholder-level benefit of pass-through status (for example, the S corporation economic adjustment models in the valuation literature). Courts have reached different results, so the choice should be explained and tested for sensitivity. Federal corporate tax rates and rules change, so the rate applied should reflect current law at the valuation date.

### Method Selection and Alternative Income Methods

- **Capitalization vs DCF:** capitalization suits stable businesses, while DCF is more transparent when growth, margins, or capital intensity are changing. If both are applied to a stable firm with consistent assumptions they should reconcile.
- **Residual income or economic profit:** value equals invested capital plus the present value of returns above the cost of capital. It reconciles to DCF if assumptions are consistent and is useful for showing sources of value.
- **Adjusted present value (APV):** values operations at an unlevered rate and adds the present value of financing effects (such as interest tax shields) separately. It is helpful when capital structure changes materially over the forecast.
- **Scenario and probability-weighted analysis:** for binary or highly uncertain outcomes, avoids a single point forecast.
- **Monte Carlo simulation:** produces a distribution of values from probability distributions on key inputs. It requires documented distributions and correlations.
- **Real options:** relevant for flexibility value (expansion, abandonment) where DCF understates optionality. Use is specialized and often contested in disputes.

### Legal and Forensic Considerations in Disputes

| Context | Income Approach Issues |
| --- | --- |
| Shareholder oppression and dissenters' rights | Statutory fair value definitions; whether discounts apply; exclusion of value arising from the transaction in some statutes (for example, Delaware's appraisal statute); deal-price vs DCF weight |
| Marital dissolution | Standard of value varies by state; personal vs enterprise goodwill; avoiding double counting when the income stream is both capitalized for business value and used for support |
| Estate and gift tax | Revenue Ruling 59-60 factors; credibility of the discount rate and growth assumptions before the Tax Court |
| Bankruptcy, solvency, fraudulent transfer | Management projections prepared during distress; the balance sheet, cash flow, and adequate capital tests; known or knowable at the transfer date |
| Damages (lost business value) | Distinguishing lost profits from lost enterprise value; avoiding double recovery; but-for forecast support |
| Buy-sell agreement enforcement | Contract-defined valuation formula may override standard methods |

Cases frequently cited on income approach reliability in Delaware include *Weinberger v. UOP* (1983), which accepted techniques generally used in the financial community, and *DFC Global Corp. v. Muirfield Value Partners* (2017) and *Dell Inc. v. Magnetar* (2017), which addressed the weight given to deal price relative to DCF. Case law is jurisdiction-specific and evolving, so verify citations and current status before relying on them.

**Forensic issues to address:**

- **Projection provenance:** who prepared the projections, when, for what purpose, and whether prior projections were accurate.
- **Hindsight:** whether the analysis uses information not known or knowable at the valuation date.
- **Data integrity:** reconciliation of financials to source records, detection of manipulated or unreliable earnings.
- **Admissibility:** a discount rate with an unsupported company-specific premium, terminal growth exceeding the economy, or mismatched cash flows and rates can support a reliability challenge under FRE 702 or the state equivalent.

### Cross-Checks, Sensitivity, and Reconciliation

1. **Terminal value share:** a high share of value in the terminal value (often 60% to 80% for growing businesses) is not an error but warrants scrutiny of the terminal assumptions.
2. **Implied multiples:** compare implied EV/EBITDA, EV/revenue, and P/E to market evidence for comparable firms.
3. **Implied growth and return:** test terminal growth against the economy and $RONIC$ against the cost of capital.
4. **Implied rate of return:** compute the IRR on a market transaction or deal price and compare to the selected discount rate.
5. **Sensitivity tables** on discount rate and terminal growth, plus operating drivers (revenue growth, margins).
6. **Reconciliation:** compare income approach conclusions with market and asset-based indications and explain differences.

### Common Errors and Red Flags

- Discounting FCFF at the cost of equity, or FCFE at WACC.
- Capitalizing a current-period figure without growing it to the next period.
- Mixing nominal cash flows with a real discount rate, or the reverse.
- Terminal growth above long-run economic growth, or terminal capex below depreciation without explanation.
- Ignoring working capital needs of growth.
- Including non-operating income or assets in both cash flows and the bridge.
- Failing to subtract debt and debt-like items under an invested-capital method.
- Using book capital structure weights or historical coupons for the cost of debt.
- A company-specific risk premium with no documented basis, or one that double counts a forecast haircut or a marketability discount.
- Using a risk-free rate and an equity risk premium drawn from inconsistent methodologies.
- Applying exit multiples that embed temporary market conditions without comment.
- Inconsistent tax treatment between cash flows and discount rate.
- Failure to disclose and test the sensitivity of the conclusion.
- Reliance on litigation-driven projections without testing.

### Documentation and Reporting Checklist

- State the standard and premise of value, valuation date, subject interest, and the level of value indicated.
- Identify the benefit stream used and why it matches the discount rate.
- Document every normalization adjustment with its source.
- Disclose forecast sources, key assumptions, and the track record of prior forecasts.
- Present the build-up of the discount rate with sources and dates for each component.
- Explain the terminal value method and the reinvestment assumption.
- Show the equity bridge and treatment of leases and non-operating assets.
- Include sensitivity analysis and cross-checks.
- Explain the weighting or reconciliation of indications from different approaches.
- Retain the workfile so another qualified analyst can reproduce the calculation.

**Conclusion**

The income approach is a framework rather than a single formula. Capitalization of earnings is appropriate when a representative benefit stream is stable, and DCF when growth, margins, or capital needs change over time. In either case, defensibility rests on consistency: the benefit stream, rate, tax treatment, and balance sheet bridge must describe the same claimants and the same standard of value. Input choices such as the discount rate, terminal growth, and reinvestment assumptions can swing results by large percentages, so they require documentation and sensitivity testing. Market data, legal standards, and case law change over time and vary by jurisdiction, so inputs and authorities should be verified as of the valuation date.

**Related Topics**

- Market Approach: Guideline Public Companies and Transactions
- Asset-Based Approach and Adjusted Net Asset Value
- Discounts and Premiums: Control, Minority, and Marketability
- Cost of Capital Estimation: CAPM, Build-Up, and Size Premium Evidence
- Normalization Adjustments and Quality of Earnings Analysis
- Terminal Value Estimation and Reinvestment Consistency
- Tax-Affecting Pass-Through Entities
- Valuation Reconciliation and Conclusion of Value
- Expert Report Writing and Rebutting an Opposing Income Approach
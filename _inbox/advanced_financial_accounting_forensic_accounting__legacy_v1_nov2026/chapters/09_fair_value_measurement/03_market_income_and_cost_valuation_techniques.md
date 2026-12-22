## Market, Income, and Cost Valuation Techniques


### Scope and Foundations

IFRS 13 *Fair Value Measurement* (paragraphs 61–66 and B5–B30) and ASC 820 *Fair Value Measurement* (ASC 820-10-35-24 to 35-37 and 820-10-55) require an entity to use valuation techniques that are appropriate in the circumstances and for which sufficient data are available. The objective of every technique is the same: estimate the price at which an orderly transaction to sell an asset or transfer a liability would take place between market participants at the measurement date. Three approaches are recognised: the **market approach**, the **income approach**, and the **cost approach**.

**Key concepts refresher**

- **Fair value:** an exit price in an orderly transaction between market participants at the measurement date. It is market-based, not entity-specific.
- **Market participant assumptions:** the assumptions independent, knowledgeable, able, and willing parties would use in pricing, including assumptions about risk.
- **Fair value hierarchy:** a three-level ranking of inputs. Level 1 is unadjusted quoted prices for identical items in active markets, Level 2 is other observable inputs, and Level 3 is unobservable inputs. The hierarchy ranks *inputs*, not techniques.
- **Observable and unobservable inputs:** observable inputs come from market data. Unobservable inputs reflect the entity's best estimate of market participant assumptions where market data are not available.
- **Calibration:** adjusting a technique so that, at initial recognition, it produces the transaction price when the transaction price is fair value.

**Authoritative sources mapped to this topic**

| Source | Relevance |
| --- | --- |
| IFRS 13, 61–66 | Selection and application of valuation techniques |
| IFRS 13, 67–71 | Inputs to valuation techniques, premiums and discounts |
| IFRS 13, B5–B11 | Approaches: market, cost, income |
| IFRS 13, B12–B30 | Present value techniques |
| IFRS 13, B37–B47 | Decrease in volume or level of activity |
| IFRS 13, 93(d) | Disclosure of techniques and inputs; changes in technique |
| ASC 820-10-35-24 to 35-28 | Valuation techniques, consistency, calibration |
| ASC 820-10-35-24A to 35-24C | Selection of approach and weighting [Unverified exact paragraph] |
| ASC 820-10-55-4 to 55-20 | Application of approaches and present value techniques |
| ASC 820-10-50-2(bbb) | Disclosure of techniques and changes |
| IAS 8 / ASC 250 | Change in technique is a change in accounting estimate |

[Unverified] Paragraph numbers are given from the general structure of the standards and codification and should be confirmed against current text before use in work papers. Requirements and interpretations vary by jurisdiction and version.

### Selecting and Applying Techniques

#### Principles

1. **Appropriate in the circumstances:** the technique reflects the nature of the asset or liability, the availability of data, and what market participants would use.
2. **Maximise observable inputs, minimise unobservable inputs:** the technique should use relevant observable inputs wherever available.
3. **One or multiple techniques:** a single technique may suffice (for example, a quoted price in an active market). Where several are appropriate, results are evaluated considering the reasonableness of the range of values and weighted according to the relevance of each indication.
4. **Consistency:** techniques are applied consistently from period to period. A change in technique or its application is permitted if it results in an equally or more representative measurement (for example, a new market develops, new information becomes available, or a technique improves). The change is accounted for as a **change in accounting estimate** and disclosed.
5. **Calibration:** if the transaction price is fair value at initial recognition and a technique using unobservable inputs will be used later, the technique is calibrated so that it equals the transaction price at initial recognition. Calibration ensures that model-implied values at later dates reflect market conditions rather than a model bias.
6. **Avoid double counting:** an adjustment already captured in one input (for example, a liquidity premium in a discount rate) must not be applied again elsewhere.
7. **Bid-ask spread:** use the price within the bid-ask spread most representative of fair value. Mid-market pricing is permitted as a practical expedient but is not required.

```mermaid
flowchart TD
    A["Identify asset or liability, unit of account, market, and premise"] --> B{"Identical item quoted in active market?"}
    B -->|"Yes"| C["Use quoted price, Level 1"]
    B -->|"No"| D["Consider market approach: comparables, multiples, matrix pricing"]
    D --> E["Consider income approach: DCF, expected present value, option models"]
    E --> F["Consider cost approach: current replacement cost less obsolescence"]
    F --> G["Assess relevance and reliability of each indication"]
    G --> H["Weight indications and test reasonableness of range"]
    H --> I["Calibrate to transaction price if applicable"]
    I --> J["Classify in hierarchy by lowest-level significant input"]
```

#### Which Approach Typically Fits

| Asset or liability | Common primary approach | Common corroborating approach |
| --- | --- | --- |
| Listed equity | Market (quoted price) | None needed at Level 1 |
| Unlisted equity | Income (DCF) | Market (multiples) |
| Corporate bonds | Market (matrix pricing) or income (yield-based) | Income |
| Derivatives | Income (option models, discounted forward cash flows) | Market (broker quotes) |
| Income-producing real estate | Income (direct capitalisation or DCF) | Market (comparable sales) |
| Land | Market (comparable sales) | Income (residual) |
| Specialised plant and equipment | Cost (replacement cost) | Income (if the asset generates separable cash flows) |
| Acquired intangibles (customer relationships, technology) | Income (MPEEM, relief from royalty) | Market (royalty rates), cost (where relevant) |
| Contingent consideration | Income (probability-weighted, option-based) | None typically |
| Decommissioning liability | Income (expected present value) | None typically |

### Market Approach

#### Concept

The market approach uses prices and other relevant information generated by market transactions involving **identical or comparable (similar)** assets, liabilities, or groups of assets and liabilities, such as a business.

#### Common Methods

1. **Quoted prices:** direct use of prices for identical items (Level 1 where active).
2. **Matrix pricing:** estimating the price of a security from the quoted prices of similar securities, based on relationships such as yield, maturity, and credit rating. It is typically used for debt securities.
3. **Valuation multiples:** applying a multiple (for example, enterprise value to EBITDA, price to earnings, or price per square metre) derived from comparable companies or transactions.
4. **Guideline public company method and guideline transaction method:** the former uses trading multiples of listed peers. The latter uses multiples implied by acquisitions of comparable businesses, which typically include control premiums.
5. **Broker and dealer quotes:** executable quotes carry more weight than indicative quotes.

#### Multiples: Mechanics

Enterprise value from an EBITDA multiple:

$$EV = M_{EV/EBITDA} \times EBITDA_{target}$$

Equity value from enterprise value:

$$Equity = EV - NetDebt - NonControllingInterests - OtherClaims + NonOperatingAssets$$

Adjustments the valuer considers:

- differences in growth, margins, size, and risk between the target and the peers,
- normalisation of the target's earnings (removing non-recurring items),
- consistency between the multiple's numerator and denominator (an enterprise value multiple is applied to an earnings measure before interest, never to net income),
- whether the peer multiples include or exclude a control premium, and
- marketability and liquidity differences, where consistent with the unit of account.

**Example A: Guideline public company multiples**

An entity values a private manufacturer with normalised EBITDA of CU 20.0 million. Four listed peers have EV/EBITDA multiples of 7.2x, 8.0x, 8.4x, and 9.0x.

| Step | Calculation | CU million |
| --- | --- | --- |
| Peer median multiple | (8.0 + 8.4) / 2 | 8.2x |
| Enterprise value | 8.2 × 20.0 | 164.0 |
| Less net debt |  | (40.0) |
| Equity value, marketable minority basis |  | 124.0 |
| Less discount for lack of marketability, 15% | 124.0 × 0.15 | (18.6) |
| Equity value, private minority basis |  | 105.4 |

**Output:** fair value of a minority interest is CU 105.4 million (all of the equity at 100% on a minority basis). [Inference] The 15% discount is illustrative. Applying it requires evidence that market participants would require it and consistency with the unit of account. For a controlling interest, a control premium might apply instead.

**Example B: Matrix pricing of a debt security**

An entity holds a 5-year, 6% annual coupon bond, face CU 1,000, rated BBB. No quote exists for the identical bond. The observable yield on comparable BBB 5-year bonds is 7.0%.

$$P = \sum_{t=1}^{5} \frac{60}{1.07^t} + \frac{1{,}000}{1.07^5}$$

| Component | Calculation | CU |
| --- | --- | --- |
| Present value of coupons | $60 \times \frac{1 - 1.07^{-5}}{0.07}$ = 60 × 4.1002 | 246.01 |
| Present value of principal | 1,000 / 1.402552 | 712.99 |
| **Price** |  | **959.00** |

**Output:** fair value is about CU 959.00 per bond. The inputs are observable yields for comparable bonds, so the measurement is typically Level 2 unless a significant unobservable adjustment (for example, for illiquidity) is applied.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Reflects actual market pricing and sentiment | Few truly comparable companies or transactions |
| Transparent and easy to explain | Multiples embed peer-specific growth and risk differences |
| Uses observable data | Transaction multiples may include acquirer-specific synergies not available to market participants |
| Useful as a cross-check on income-based values | Prices in inactive markets may not reflect orderly transactions |

### Income Approach

#### Concept

The income approach converts future amounts (cash flows or income and expenses) to a single current (discounted) amount. Fair value reflects current market expectations about those future amounts.

#### Present Value Techniques

IFRS 13 B12–B30 and ASC 820-10-55-4 to 55-20 describe the general principles of present value techniques:

1. Cash flows and discount rates should reflect assumptions that market participants would use.
2. Cash flows and discount rates should take into account only factors attributable to the asset or liability being measured.
3. Discount rates should reflect assumptions consistent with those inherent in the cash flows (nominal with nominal, pre-tax with pre-tax, post-tax with post-tax, and so on).
4. Assumptions about cash flows and discount rates should be internally consistent, so risk is not double counted or omitted.

| Technique | Cash flows | Discount rate |
| --- | --- | --- |
| Discount rate adjustment technique | Single set: contractual, promised, or most likely cash flows | A rate derived from comparable assets that includes a risk premium |
| Expected present value, Method 1 | Probability-weighted expected cash flows, adjusted for systematic (market) risk | Risk-free rate |
| Expected present value, Method 2 | Probability-weighted expected cash flows, not adjusted for systematic risk | Risk-free rate plus a risk premium |

$$FV = \sum_{t=1}^{n} \frac{CF_t}{(1+r)^t}$$

#### Discounted Cash Flow for a Business

Free cash flow to the firm (FCFF) and weighted average cost of capital (WACC):

$$FCFF_t = EBIT_t(1 - \tau) + D\&A_t - CapEx_t - \Delta NWC_t$$



$$WACC = \frac{E}{E+D} r_e + \frac{D}{E+D} r_d (1 - \tau)$$



$$r_e = r_f + \beta \times ERP + SizePremium + CompanySpecificRisk$$

Terminal value by the Gordon growth method:

$$TV_n = \frac{FCFF_{n+1}}{WACC - g} = \frac{FCFF_n (1+g)}{WACC - g}$$

Enterprise value:

$$EV = \sum_{t=1}^{n} \frac{FCFF_t}{(1+WACC)^t} + \frac{TV_n}{(1+WACC)^n}$$

Valuer's cautions:

- the terminal growth rate must not exceed long-run nominal growth of the economy,
- capital expenditure in the terminal year should be sustainable relative to depreciation,
- mid-year discounting may be appropriate where cash flows arise evenly across the year, and
- company-specific risk premiums must be supportable as market participant assumptions, not management's own pessimism or optimism.

**Example C: DCF of a business**

Forecast FCFF (CU million): Year 1 = 12.0, Year 2 = 13.5, Year 3 = 15.0. Terminal growth g = 3.0%. WACC = 10.0%.

| Item | Calculation | CU million |
| --- | --- | --- |
| Terminal value at Year 3 | 15.0 × 1.03 / (0.10 − 0.03) = 15.45 / 0.07 | 220.71 |
| PV of Year 1 | 12.0 / 1.10 | 10.91 |
| PV of Year 2 | 13.5 / 1.21 | 11.16 |
| PV of Year 3 | 15.0 / 1.331 | 11.27 |
| PV of terminal value | 220.71 / 1.331 | 165.82 |
| **Enterprise value** |  | **199.16** |

$$EV = 10.91 + 11.16 + 11.27 + 165.82 = 199.16$$

**Output:** enterprise value is about CU 199.2 million, of which about 83% (165.82 / 199.16) comes from the terminal value. This concentration is common and is a reason to test sensitivity to WACC and g.

**Example D: Sensitivity of the DCF**

| WACC / g | 2.0% | 3.0% | 4.0% |
| --- | --- | --- | --- |
| 9.0% | 215.9 | 239.6 | 273.8 |
| 10.0% | 174.9 | 199.2 | 227.0 |
| 11.0% | 144.8 | 163.3 | 187.1 |

[Inference] The table is approximate and shows how a 1 percentage point change in WACC or growth materially changes value. Such a range supports the disclosure of sensitivity and the assessment of Level 3 measurement uncertainty.

**Example E: Expected present value of contingent consideration**

An acquirer must pay CU 10 million in 2 years if revenue targets are met. Scenario probabilities: 50% full payment (10.0), 30% partial payment (5.0), 20% no payment (0). The risk-adjusted discount rate (reflecting the acquirer's credit risk and a market participant's risk) is 8%.

$$E[CF] = 0.50 \times 10.0 + 0.30 \times 5.0 + 0.20 \times 0 = 6.5$$



$$FV = \frac{6.5}{1.08^2} = \frac{6.5}{1.1664} \approx 5.57$$

**Output:** fair value of the contingent consideration liability is about CU 5.57 million. Because the probabilities are unobservable, the measurement is Level 3. It is remeasured each reporting date with changes recognised in profit or loss (where classified as a liability under IFRS 3 or ASC 805).

#### Option Pricing Models

For instruments with option-like features, such as warrants, convertible instruments, contingent consideration with payoffs on a threshold, and equity allocation in complex capital structures:

$$C = S\,N(d_1) - K e^{-rT} N(d_2)$$



$$P = K e^{-rT} N(-d_2) - S\,N(-d_1)$$



$$d_1 = \frac{\ln(S/K) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

| Model | Typical use |
| --- | --- |
| Black–Scholes–Merton | European options on non-dividend-paying (or yield-adjusted) underlyings |
| Binomial or trinomial lattice | American options, early exercise, convertible instruments |
| Monte Carlo simulation | Path-dependent payoffs, barrier features, multiple stochastic variables |

Option pricing inputs (volatility, dividend yield, time to expiry, risk-free rate) are observable or unobservable, depending on whether market data exist for the term and strike.

**Example F: Black–Scholes value of a call**

Spot S = 50, strike K = 55, risk-free rate r = 4%, volatility σ = 30%, time T = 1 year, no dividends.

$$d_1 = \frac{\ln(50/55) + (0.04 + 0.045)\times 1}{0.30} = \frac{-0.09531 + 0.085}{0.30} = -0.0344$$



$$d_2 = -0.0344 - 0.30 = -0.3344$$

With $N(d_1) \approx 0.4863$ and $N(d_2) \approx 0.3690$:

$$C = 50 \times 0.4863 - 55 \times e^{-0.04} \times 0.3690 = 24.315 - 55 \times 0.96079 \times 0.3690 = 24.315 - 19.499 \approx 4.82$$

**Output:** the call is worth about 4.82 per share. [Inference] Rounding of normal distribution values affects the last digit. The result is a Level 2 measurement if volatility is derived from observable market data and a Level 3 measurement if volatility is a significant unobservable input.

#### Multi-Period Excess Earnings Method and Relief from Royalty

For acquired intangibles in a business combination:

- **Relief from royalty:** value equals the present value of royalty payments avoided by owning the asset, after tax.
- **Multi-period excess earnings method (MPEEM):** value equals the present value of the earnings attributable to the intangible, after deducting contributory asset charges (returns on working capital, fixed assets, workforce, and other intangibles).

$$V_{royalty} = \sum_{t=1}^{n} \frac{Revenue_t \times RoyaltyRate \times (1-\tau)}{(1+r)^t} + TAB$$

where $TAB$ is the present value of the tax amortisation benefit where applicable under local tax law.

**Example G: Relief-from-royalty valuation of a trademark**

Forecast revenue (CU million): Year 1 = 100, Year 2 = 110, Year 3 = 120, then the trademark is assumed to have a finite life of three years for illustration. Royalty rate 4%, tax rate 25%, discount rate 12%. The tax amortisation benefit is ignored.

| Year | Revenue | Royalty at 4% | After tax at 25% | Discount factor at 12% | PV |
| --- | --- | --- | --- | --- | --- |
| 1 | 100 | 4.00 | 3.00 | 0.8929 | 2.68 |
| 2 | 110 | 4.40 | 3.30 | 0.7972 | 2.63 |
| 3 | 120 | 4.80 | 3.60 | 0.7118 | 2.56 |
| **Total** |  |  |  |  | **7.87** |

**Output:** fair value is about CU 7.87 million. In practice, trademarks typically have longer or indefinite lives, and the royalty rate is supported by market data on comparable licences.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Captures asset-specific cash flows and risk | Highly sensitive to discount rate and growth assumptions |
| Applicable when no market comparables exist | Forecasts can be biased by management optimism or caution |
| Flexible for complex instruments and contingent features | Level 3 inputs create measurement uncertainty |
| Allows market participant synergies to be modelled explicitly | Risk can be double counted between cash flows and discount rate |

### Cost Approach

#### Concept

The cost approach reflects the amount that would be required currently to **replace the service capacity** of an asset, often called **current replacement cost**. From the perspective of a market participant seller, the price received is determined by the cost to a market participant buyer to acquire or construct a substitute asset of comparable utility, adjusted for obsolescence.

$$FV = RCN - Dep_{physical} - Obs_{functional} - Obs_{economic}$$

where $RCN$ is replacement cost new (or reproduction cost new where a replica is relevant).

| Obsolescence type | Meaning | Example |
| --- | --- | --- |
| Physical deterioration | Wear and tear through use and age | A machine with 40% of its service life consumed |
| Functional (technological) obsolescence | Inferior design, excess operating cost, or over-capacity compared with a modern substitute | An older press consuming more energy than a modern one |
| Economic (external) obsolescence | Loss in value from external factors such as lower demand, regulation, or industry conditions | A plant operating at 55% capacity because of weak market demand |

#### Mechanics

1. Estimate the **current cost** to construct or acquire a substitute asset of equivalent utility, including installation and normal profit or entrepreneurial incentive where market participants would expect it.
2. Deduct **physical deterioration** (age-life, observed condition, or engineering estimates).
3. Deduct **functional obsolescence** (capitalised excess operating costs or excess capital costs).
4. Deduct **economic obsolescence** (typically identified through an income test showing the asset cannot earn a market return).
5. Add the value of land separately for real estate, as land does not depreciate.

**Example H: Cost approach for specialised equipment**

A packaging line has a replacement cost new of CU 5,000 thousand for a modern equivalent. The line has a total expected life of 15 years and has been in service for 6 years. Its energy consumption is higher than the modern equivalent, costing CU 80 thousand more per year in operating costs for the remaining 9 years. Discount rate 10%, tax effects ignored.

| Step | Calculation | CU thousand |
| --- | --- | --- |
| Replacement cost new |  | 5,000 |
| Physical deterioration | 5,000 × 6 / 15 = 2,000 | (2,000) |
| Functional obsolescence | 80 × annuity factor (10%, 9 years) = 80 × 5.7590 | (461) |
| Economic obsolescence | None identified | 0 |
| **Fair value** |  | **2,539** |

$$FV = 5{,}000 - 2{,}000 - 461 - 0 = 2{,}539$$

**Output:** fair value is about CU 2,539 thousand. [Inference] Applying straight-line physical deterioration is a simplification. Valuers often use observed condition and remaining useful life rather than purely age-based ratios.

**Example I: Economic obsolescence indicated by an income test**

The same line is part of a plant earning only 4% on its total invested capital while market participants require 10%. An income-based cross-check shows the plant's total value is CU 1,900 thousand below the sum of the cost-approach values. Economic obsolescence of CU 1,900 thousand is allocated across the plant's assets in proportion to their values. [Inference] Allocation methods differ in practice, and the allocation basis should be documented.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Appropriate where assets are specialised and rarely sold | Ignores income earning ability unless economic obsolescence is tested |
| Based on observable costs for a modern equivalent | Obsolescence estimates are judgemental |
| Useful for inventory, plant, and newly built assets | Replacement cost data may not capture the true utility of the asset |
| Cross-checks income values for assets that support a business | Can overstate value for assets with excess capacity |

### Reconciling Multiple Indications

When more than one technique is used, the valuer evaluates the indications and weights them. The standards require judgement about relevance and reliability, not an arithmetic average.

$$FV = \sum_{k} w_k V_k, \qquad \sum_k w_k = 1$$

**Example J: Weighting indications for an unlisted business**

| Technique | Indication (CU million) | Weight | Rationale |
| --- | --- | --- | --- |
| DCF | 199.2 | 50% | Detailed, reliable forecasts, mature business |
| Guideline public company | 164.0 | 30% | Several comparable listed peers, size differences remain |
| Guideline transaction | 185.0 | 20% | Few transactions, synergy risk |

$$FV = 0.50 \times 199.2 + 0.30 \times 164.0 + 0.20 \times 185.0 = 99.6 + 49.2 + 37.0 = 185.8$$

**Output:** weighted enterprise value is CU 185.8 million. [Inference] Weights should be supported by documented reasoning. Large unexplained differences between techniques are a signal to revisit inputs, not merely to average.

### Present Value and Valuation Technique Illustration

(svg_diagram) The following figure contrasts the three approaches and the evidence each relies on.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="t d">
<title id="t">Three Valuation Approaches (svg_diagram)</title>
<desc id="d">Three columns showing the market, income, and cost approaches with their evidence, typical methods, and common uses.</desc>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Three Valuation Approaches (svg_diagram)</text>
<rect x="20" y="46" width="220" height="40" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<text x="130" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Market approach</text>
<rect x="270" y="46" width="220" height="40" rx="6" fill="#dcfce7" stroke="#16a34a" stroke-width="2" />
<text x="380" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Income approach</text>
<rect x="520" y="46" width="220" height="40" rx="6" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="630" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Cost approach</text>
<rect x="20" y="86" width="220" height="200" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<rect x="270" y="86" width="220" height="200" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<rect x="520" y="86" width="220" height="200" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="30" y="112" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Evidence</text>
<text x="30" y="130" font-family="sans-serif" font-size="12" fill="#111111">Prices of identical or</text>
<text x="30" y="146" font-family="sans-serif" font-size="12" fill="#111111">comparable items</text>
<text x="30" y="176" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Methods</text>
<text x="30" y="194" font-family="sans-serif" font-size="12" fill="#111111">Quoted price, matrix</text>
<text x="30" y="210" font-family="sans-serif" font-size="12" fill="#111111">pricing, multiples</text>
<text x="30" y="240" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Typical uses</text>
<text x="30" y="258" font-family="sans-serif" font-size="12" fill="#111111">Listed shares, bonds,</text>
<text x="30" y="274" font-family="sans-serif" font-size="12" fill="#111111">land, businesses</text>
<text x="280" y="112" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Evidence</text>
<text x="280" y="130" font-family="sans-serif" font-size="12" fill="#111111">Future cash flows or</text>
<text x="280" y="146" font-family="sans-serif" font-size="12" fill="#111111">earnings and required return</text>
<text x="280" y="176" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Methods</text>
<text x="280" y="194" font-family="sans-serif" font-size="12" fill="#111111">DCF, expected PV, option</text>
<text x="280" y="210" font-family="sans-serif" font-size="12" fill="#111111">models, MPEEM, royalty relief</text>
<text x="280" y="240" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Typical uses</text>
<text x="280" y="258" font-family="sans-serif" font-size="12" fill="#111111">Unlisted equity, derivatives,</text>
<text x="280" y="274" font-family="sans-serif" font-size="12" fill="#111111">intangibles, liabilities</text>
<text x="530" y="112" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Evidence</text>
<text x="530" y="130" font-family="sans-serif" font-size="12" fill="#111111">Cost to replace service</text>
<text x="530" y="146" font-family="sans-serif" font-size="12" fill="#111111">capacity, adjusted for wear</text>
<text x="530" y="176" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Methods</text>
<text x="530" y="194" font-family="sans-serif" font-size="12" fill="#111111">Replacement cost new less</text>
<text x="530" y="210" font-family="sans-serif" font-size="12" fill="#111111">physical, functional, economic</text>
<text x="530" y="240" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Typical uses</text>
<text x="530" y="258" font-family="sans-serif" font-size="12" fill="#111111">Specialised plant, equipment,</text>
<text x="530" y="274" font-family="sans-serif" font-size="12" fill="#111111">new or unique assets</text>
<text x="380" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Techniques are chosen to maximise observable inputs. Hierarchy level follows the lowest-level significant input.</text>
</svg>

### Inputs, Hierarchy, and Significance

- Choosing an approach does not determine the hierarchy level. A DCF using only observable inputs (for example, discounting contractual cash flows at an observable swap curve) can be Level 2, whereas a DCF with a significant unobservable growth rate or discount premium is Level 3.
- A technique with a mixture of inputs is classified in its entirety at the level of the **lowest-level input that is significant** to the whole measurement.
- Calibration to a transaction price, and back-testing of model values against subsequent trades, support the reasonableness of Level 3 techniques.
- Where market activity has decreased significantly, quoted prices may be less relevant. Evaluate whether transactions are orderly, give little weight to disorderly ones, and consider multiple techniques.

**Example K: Classification of a DCF-based bond valuation**

An entity values an illiquid bond by discounting contractual cash flows at a curve-based discount rate plus a credit spread.

| Input | Source | Observable? |
| --- | --- | --- |
| Risk-free yield curve | Published government curve | Yes |
| Credit spread | Comparable traded bonds, adjusted for tenor | Yes |
| Illiquidity premium | Management estimate of 90 bp | No |

If the 90 bp premium alters the value by about 3.6% (duration 4) and management judges this significant, the bond is Level 3. If management judged an adjustment of 20 bp (about 0.8%) not significant, the bond would remain Level 2. [Inference] Neither standard provides a numeric significance threshold, so policies and documentation matter.

### Disclosures

| Requirement | IFRS 13 | ASC 820 |
| --- | --- | --- |
| Valuation technique and inputs (Level 2 and Level 3) | Required for each class, including a description of the technique and inputs (93(d)) | Required (820-10-50-2(bbb)) |
| Change in technique | Disclose the change and reasons (93(d)) | Disclose the change and reasons |
| Quantitative information about significant unobservable inputs (Level 3) | Required (93(d)) | Required, with range and weighted average for public entities |
| Valuation processes (Level 3) | Required (93(g)) | Removed by ASU 2018-13 |
| Narrative sensitivity (Level 3, recurring) | Required (93(h)) | Narrative on measurement uncertainty |
| Quantitative sensitivity for financial instruments | Required if changes in inputs to reasonably possible alternatives change fair value significantly | Not required |
| Level 3 reconciliation | Required (93(e)) | Required (820-10-50-2(c)) |

### Forensic Accounting Perspective

Valuation technique selection and parameter choice give management wide latitude. Small changes in a discount rate, terminal growth rate, multiple, or obsolescence estimate can change reported value, impairment, or purchase price allocation by large amounts.

| Red flag | Possible scheme or error | Forensic test |
| --- | --- | --- |
| Forecasts that depart sharply from historical performance and budgets | Inflated income-approach values to avoid impairment or support acquisition accounting | Compare projections to history, budgets, and subsequent actuals. Back-test prior forecasts |
| Discount rate or WACC at the low end of a defensible range without support | Overstated DCF values | Recompute WACC with independent market data. Test beta, size and company-specific premiums |
| Terminal growth rate at or above long-run economic growth | Terminal value overstated | Compare to long-term inflation and GDP projections |
| Cherry-picked peer set | Multiples biased in management's favour | Rebuild peer sets using objective screening criteria and test sensitivity |
| Transaction multiples that include acquirer-specific synergies | Overstated market-approach values | Identify and remove synergies not available to market participants |
| Technique changed in the year a result became unfavourable | Estimate manipulation | Compare techniques year over year. Examine rationale and disclosure |
| Weights shifted toward the highest indication | Biased reconciliation | Review the weighting rationale and test alternative weights |
| Contributory asset charges too low in MPEEM | Excess value assigned to intangibles rather than goodwill, or vice versa | Recompute charges using market return on contributory assets |
| Cost approach without an income cross-check | Economic obsolescence ignored | Perform an income test on the asset group |
| Valuation specialist's report revised after management feedback | Pressure on independence | Review draft and final reports, engagement letters, and communications |
| Contingent consideration probabilities that change favourably near period ends | Earnings management through remeasurement gains | Compare probabilities to operating data and to budgets |

**Forensic procedures (summary)**

1. Obtain the valuation policy, model inventory, specialist reports, and management's assumptions for each class of fair value measurement.
2. Reperform a sample of valuations with independently sourced inputs (risk-free rate, equity risk premium, beta, credit spreads, multiples).
3. Run sensitivity and scenario analyses and compare the range to the disclosed range of unobservable inputs.
4. Back-test prior valuations and forecasts against subsequent transactions, impairment outcomes, and operating results.
5. Compare valuations of similar assets across group entities and across periods for consistency of technique and inputs.
6. Test mathematical integrity of models (formulas, links, hard-coded overrides, circular references).
7. Verify consistency between cash flows and discount rates (nominal and real, pre-tax and post-tax, risk treatment).
8. Check hierarchy classification, significance assessments, and disclosures for completeness.
9. Interview valuation staff and external specialists and review communications about pricing or earnings pressure.

**Illustrative hypothetical:** an entity acquires a business and assigns CU 60 million to customer relationships using MPEEM. A review shows attrition of 3% per year while historical attrition was 12%. Contributory asset charges are below market return rates. Recomputing with 12% attrition and market-based charges reduces the intangible value to CU 31 million, with the difference shifting to goodwill, which is not amortised under US GAAP and IFRS but is tested for impairment. The earnings effect depends on the amortisation policy and impairment testing results.

[Unverified] Enforcement actions and academic studies on aggressive valuation assumptions in purchase price allocations, goodwill impairment testing, and Level 3 instruments exist. Confirm specific cases and magnitudes from primary sources before citing them.

### Common Pitfalls

- Treating one approach as inherently superior rather than selecting by relevance and reliability.
- Averaging indications arithmetically without documenting the reasons for the weights.
- Applying an enterprise value multiple to net income, or an equity multiple to EBITDA.
- Mixing nominal cash flows with real discount rates, or pre-tax cash flows with post-tax rates.
- Double counting risk in both cash flows and the discount rate.
- Using entity-specific synergies or intentions rather than market participant assumptions.
- Using a terminal growth rate that is unsustainable relative to the economy.
- Applying the cost approach without testing for economic obsolescence.
- Omitting calibration when the transaction price is fair value at initial recognition.
- Classifying the measurement by technique (for example, "DCF is always Level 3") rather than by the lowest-level significant input.
- Changing technique without documenting why the new technique is equally or more representative, and without disclosure.

**Key Points**

- The three approaches are market (prices for identical or comparable items), income (discounted future amounts), and cost (current replacement cost less obsolescence).
- Techniques must be appropriate in the circumstances, maximise observable inputs, minimise unobservable inputs, and be applied consistently.
- Present value techniques require consistent assumptions between cash flows and discount rates, and market participant perspective.
- Several techniques may be used, and the indications are weighted using judgement about relevance and reliability.
- A change in technique is a change in accounting estimate and is disclosed.
- Calibration and back-testing support Level 3 measurements.
- Hierarchy level follows the lowest-level significant input, not the technique.
- Forensic risk concentrates on discount rates, terminal values, forecasts, peer selection, obsolescence, and weighting.

**Conclusion**

Market, income, and cost techniques give the valuer three lenses on the same exit price. The standards do not rank the approaches. They require that the technique fit the asset or liability, use market participant assumptions, and rely as far as possible on observable evidence. Preparers should document why each technique was chosen, how inputs were derived, and how indications were reconciled. Forensic accountants should test the same chain, beginning with forecasts, discount rates, comparable sets, and obsolescence assumptions, because these inputs move reported value without changing any observable market price.

**Next Steps**

- Level 3 measurement: unobservable inputs, calibration, and sensitivity analysis
- Weighted average cost of capital and cost of equity estimation
- Purchase price allocation: MPEEM, relief from royalty, and contributory asset charges
- Option pricing and Monte Carlo methods for complex instruments
- Fair value hierarchy classification and transfers between levels
- Impairment testing and the relationship between fair value less costs of disposal and value in use
- Valuation of investment property and revalued property, plant, and equipment
- Forensic analytics for valuation model review and back-testing

**Related Topics**

- IFRS 13 and ASC 820 principles
- Unit of account, principal market, and highest and best use
- Day-one gains and losses on financial instruments
- Earnings management through fair value estimates
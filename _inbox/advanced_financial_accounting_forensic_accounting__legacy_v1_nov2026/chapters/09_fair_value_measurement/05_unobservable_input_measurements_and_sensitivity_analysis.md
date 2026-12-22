## Unobservable Input Measurements and Sensitivity Analysis


### Scope and Foundations

Level 3 fair value measurements rely on **unobservable inputs**: assumptions for which market data are not available and that are developed using the best information available about what market participants would assume. IFRS 13 *Fair Value Measurement* (paragraphs 86–90 for development of inputs, 93(d), 93(g)–93(h) and 99 for disclosure) and ASC 820 *Fair Value Measurement* (ASC 820-10-35-52 to 35-54 for inputs, ASC 820-10-50-2 and 50-2G for disclosure) require an entity to develop these inputs rigorously, to disclose quantitative information about significant unobservable inputs, and to explain the measurement uncertainty that results. IFRS 13 additionally requires a sensitivity analysis for recurring Level 3 financial instruments; ASC 820 requires a narrative about measurement uncertainty instead.

**Key concepts refresher**

- **Fair value:** the price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date (an exit price).
- **Fair value hierarchy:** a three-level ranking of inputs. Level 1 is unadjusted quoted prices in active markets for identical items, Level 2 is other observable inputs, and Level 3 is unobservable inputs. A measurement is categorised in its entirety at the level of the lowest-level input that is significant to it.
- **Unobservable input:** an input for which market data are unavailable, developed from the best information available, which may include the entity's own data adjusted for market participant assumptions.
- **Calibration:** adjusting a Level 3 technique so that, at initial recognition, it reproduces the transaction price when that price is fair value.
- **Sensitivity analysis:** quantification of how fair value changes when an unobservable input moves to a reasonably possible alternative value.

**Authoritative sources mapped to this topic**

| Source | Relevance |
| --- | --- |
| IFRS 13, 87–90 | Development of unobservable inputs, market participant perspective |
| IFRS 13, 93(d) | Quantitative information about significant unobservable inputs |
| IFRS 13, 93(e)–93(f) | Level 3 reconciliation and unrealised gains and losses |
| IFRS 13, 93(g) | Valuation processes for Level 3 |
| IFRS 13, 93(h) | Narrative and quantitative sensitivity of recurring Level 3 measurements |
| IFRS 13, 99 | Tabular format of disclosures |
| ASC 820-10-35-54 | Unobservable inputs, entity data |
| ASC 820-10-50-2(bbb) | Quantitative information about significant unobservable inputs |
| ASC 820-10-50-2(g) | Narrative description of measurement uncertainty |
| ASC 820-10-50-2(c) | Level 3 reconciliation |
| ASU 2018-13 | Removal of valuation process disclosure; added range and weighted average; narrative uncertainty |
| IFRS 7, 40 | Market risk sensitivity analysis (separate from IFRS 13 sensitivity) |
| IAS 1, 125 | Sources of estimation uncertainty |
| IAS 8 / ASC 250 | Change in technique or inputs as a change in estimate |

[Unverified] Paragraph numbers are given from the general structure of the standards and codification and should be confirmed against current text before use in work papers. Requirements and interpretations vary by jurisdiction and version.

### Developing Unobservable Inputs

#### Principles

1. **Market participant perspective:** inputs reflect the assumptions market participants would use, including assumptions about risk (risk inherent in the technique and in the inputs).
2. **Best information available:** the entity may start with its own data (for example, internal forecasts or historical default rates), then adjust it if reasonably available information shows market participants would use different data or that the entity has something unique (such as a synergy not available to others).
3. **No exhaustive search:** the entity need not undertake exhaustive efforts to obtain market participant information, but it must not ignore information that is reasonably available.
4. **Maximise observable data:** observable inputs are used wherever available. Unobservable inputs are used only to the extent observable inputs are unavailable.
5. **Internal consistency:** cash flows, discount rates, and probabilities must be mutually consistent so that risk is neither double counted nor omitted.
6. **Calibration:** where the transaction price is fair value at initial recognition, the unobservable inputs are calibrated so the model reproduces it, and the calibrated inputs are updated for market changes afterward.

#### Common Unobservable Inputs

| Input category | Examples | Typical sources and corroboration |
| --- | --- | --- |
| Cash flow forecasts | Revenue growth, margins, capital expenditure, working capital | Budgets, business plans, back-tests, industry data |
| Discount rates | Company-specific risk premium, size premium, illiquidity premium | Build-up method, comparable returns, observed transaction yields |
| Terminal value | Terminal growth rate, exit multiple | Long-run growth, comparable transactions |
| Volatility | Long-dated or deep out-of-the-money volatility | Historical volatility, peer implied volatility, extrapolation |
| Credit | Probability of default (PD), loss given default (LGD), recovery rates, own credit spread | Internal ratings, CDS of peers, rating agency studies |
| Probabilities | Likelihood of milestone, earn-out, or litigation outcomes | Management assessment, scenario analysis |
| Correlation | Asset or default correlation in structured products | Historical data, proxy indices |
| Prepayment and default | Constant prepayment rate (CPR), constant default rate (CDR) | Historical pool performance |
| Marketability discount | Discount for lack of marketability (DLOM) | Restricted stock studies, put-option models |

#### Sources and Evidence Hierarchy for Inputs

| Evidence | Strength | Notes |
| --- | --- | --- |
| Recent arm's-length transactions in the item or close comparables | Strong | Verify orderly nature and adjust for differences |
| Observable proxy data (indices, peers, curves) with documented adjustments | Moderate to strong | Adjustment size and basis must be justified |
| Internal historical data | Moderate | Adjust to market participant view and current conditions |
| Management judgement without corroboration | Weak | Requires explicit rationale and sensitivity analysis |
| Single indicative broker quote | Weak | Obtain corroboration and test whether executable |

```mermaid
flowchart TD
    A["Identify inputs needed by the valuation technique"] --> B{"Observable market data available?"}
    B -->|"Yes"| C["Use observable input"]
    B -->|"No"| D["Start with best available information, including entity data"]
    D --> E{"Would market participants use different data?"}
    E -->|"Yes"| F["Adjust entity data to market participant view"]
    E -->|"No"| G["Use entity data as market participant proxy"]
    F --> H["Corroborate with proxies, transactions, and back-tests"]
    G --> H
    H --> I["Calibrate to transaction price at initial recognition"]
    I --> J["Assess significance and quantify sensitivity"]
    J --> K["Classify in hierarchy and prepare disclosures"]
```

### Measurement Techniques Using Unobservable Inputs

#### Discounted Cash Flow with Build-Up Discount Rate

$$r = r_f + \beta \times ERP + SizePremium + CompanySpecificRisk$$

**Example A: Build-up cost of equity**

| Component | Value |
| --- | --- |
| Risk-free rate | 4.0% |
| Beta (relevered, peer-based) | 1.15 |
| Equity risk premium | 5.5% |
| Size premium | 1.5% |
| Company-specific risk premium | 2.0% |

$$r_e = 4.0\% + 1.15 \times 5.5\% + 1.5\% + 2.0\% = 4.0 + 6.325 + 1.5 + 2.0 = 13.825\%$$

**Output:** cost of equity is about 13.8%. Beta, size premium, and company-specific premium are judgemental. The company-specific premium in particular must reflect risk market participants would price, not management's pessimism about its own forecasts, otherwise forecast risk is double counted.

#### Scenario-Based and Probability-Weighted Methods

When outcomes are discrete, expected present value uses probabilities that are unobservable inputs.

$$FV = \sum_{s} \frac{p_s \times CF_s}{(1 + r)^{t_s}}$$

**Example B: Contingent consideration with scenario probabilities**

An acquirer owes an earn-out in 2 years. Discount rate 8%.

| Scenario | Probability | Payment (CU million) | Probability-weighted |
| --- | --- | --- | --- |
| Target exceeded | 25% | 12.0 | 3.00 |
| Target met | 45% | 8.0 | 3.60 |
| Target missed | 30% | 0 | 0 |
| **Expected payment** | **100%** |  | **6.60** |

$$FV = \frac{6.60}{1.08^2} = \frac{6.60}{1.1664} \approx 5.66$$

**Output:** fair value is about CU 5.66 million. Probabilities are unobservable and significant, so this is Level 3. Sensitivity to the probabilities is the main uncertainty (see below).

#### Option-Based Measurement with Unobservable Volatility

Black–Scholes–Merton for a European call:

$$C = S\,N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S/K) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

**Example C: Warrant on an unlisted share with estimated volatility**

Equity value per share S = 20, strike K = 22, risk-free r = 4%, T = 3 years. No listed options exist, so volatility is estimated from peers at 35% (unobservable for this entity).

$$d_1 = \frac{\ln(20/22) + (0.04 + 0.06125)\times 3}{0.35\sqrt{3}} = \frac{-0.09531 + 0.30375}{0.60622} = 0.3438$$



$$d_2 = 0.3438 - 0.6062 = -0.2624$$

With $N(d_1) \approx 0.6345$ and $N(d_2) \approx 0.3965$:

$$C = 20 \times 0.6345 - 22 \times e^{-0.12} \times 0.3965 = 12.690 - 22 \times 0.88692 \times 0.3965 = 12.690 - 7.737 \approx 4.95$$

**Output:** the warrant is worth about CU 4.95 per share. [Inference] Rounding of normal distribution values affects the last digit. Volatility is a significant unobservable input, so the measurement is likely Level 3.

#### Discount for Lack of Marketability

DLOM is frequently estimated with put-option models or restricted-stock evidence.

**Example D: DLOM via a protective put proxy**

A minority shareholder cannot sell for 2 years. The marketable value is CU 100 per share. An at-the-money European put with 2 years to expiry and volatility 40% is priced by a model at CU 18.50 (Black–Scholes inputs: S = K = 100, r = 3%, σ = 40%, T = 2).

$$DLOM \approx \frac{Put}{S} = \frac{18.50}{100} = 18.5\%$$



$$FV = 100 \times (1 - 0.185) = 81.50$$

**Output:** fair value is about CU 81.50 per share. [Inference] The protective-put approach is one of several accepted methods and is often viewed as an upper bound by practitioners. A discount is applied only where market participants would require it and it is consistent with the unit of account. Under US GAAP, ASU 2022-03 prohibits a discount for a contractual sale restriction on a listed equity security, but a marketability discount for an unlisted security remains appropriate when market participants would apply it.

#### Credit Valuation Adjustment with Unobservable Default Probabilities

$$CVA \approx LGD \times PD \times EE \times DF$$

**Example E: CVA with internal PD**

Expected exposure CU 4,000,000, LGD 60%, internal one-year PD 2.5%, discount factor 0.96.

$$CVA \approx 0.60 \times 0.025 \times 4{,}000{,}000 \times 0.96 = 57{,}600$$

**Output:** CVA is about CU 57,600. If the PD is not market-corroborated, it is an unobservable input. Whether it makes the entire swap measurement Level 3 depends on the significance of the CVA relative to the instrument's value and its sensitivity.

### Significance and Hierarchy Classification

A measurement is categorised at the level of the lowest-level input that is significant to the **measurement in its entirety**. Neither standard specifies a numeric threshold. Typical factors:

1. **Sensitivity:** the change in fair value from a reasonably possible change in the input.
2. **Proportion:** the share of fair value attributable to the unobservable component.
3. **Nature:** whether the input is a main value driver.
4. **Aggregate effect:** whether individually insignificant unobservable inputs are collectively significant.
5. **Consistency:** the same policy across instruments and periods.

**Example F: Significance testing under a documented policy**

An entity's policy deems an unobservable input significant if a reasonably possible change moves fair value by more than 5% of total fair value, or if the unobservable component exceeds 10% of fair value.

| Instrument | Fair value (CU thousand) | Unobservable input | FV impact of change | Impact (%) | Significant? |
| --- | --- | --- | --- | --- | --- |
| OTC swap, CVA on internal PD | 5,000 | PD | 90 | 1.8% | No (Level 2) |
| Long-dated option, extrapolated volatility | 1,200 | Volatility | 72 | 6.0% | Yes (Level 3) |
| Unlisted equity, DCF | 7,500 | Discount rate, growth | 1,350 | 18.0% | Yes (Level 3) |

[Inference] The thresholds are illustrative entity policy, not requirements of IFRS 13 or ASC 820.

### Sensitivity Analysis

#### Purpose and Requirements

| Aspect | IFRS 13 | ASC 820 |
| --- | --- | --- |
| Narrative | Describe sensitivity of the Level 3 measurement to changes in unobservable inputs and interrelationships between inputs (93(h)(i)) | Describe the uncertainty in the measurement from the use of significant unobservable inputs, and interrelationships (820-10-50-2(g)) |
| Quantitative | For recurring Level 3 **financial instruments**, if changing one or more inputs to reasonably possible alternatives would change fair value significantly, state that fact, the effect, and how the effect was calculated (93(h)(ii)) | Not required |
| Favourable and unfavourable effects | Required to be separately disclosed where quantitative sensitivity applies | Not applicable |
| Reasonably possible alternatives | Judgement, consistent with the range of inputs | Narrative only |
| Interrelationships | Include if inputs are correlated or offset (for example, growth and margin) | Narrative on interrelationships required |

#### Methods

1. **One-at-a-time (univariate) shocks:** change one input by a fixed amount or percentage and revalue.
2. **Scenario analysis:** change several inputs together in a coherent scenario (for example, recession).
3. **Range-based analysis:** use the low and high ends of the disclosed input range.
4. **Monte Carlo simulation:** sample input distributions to derive a distribution of fair values, from which a percentile range is reported.
5. **Tornado ranking:** rank inputs by the width of their effect on value to identify which are significant.

#### Univariate Sensitivity Formula

$$\Delta FV_i = FV(x_i + \Delta x_i) - FV(x_i)$$

For approximately linear responses, the sensitivity (a "delta") is:

$$\delta_i = \frac{\partial FV}{\partial x_i} \approx \frac{FV(x_i + h) - FV(x_i - h)}{2h}$$

For significantly nonlinear valuations (for example, DCF with a Gordon terminal value, or options), a second-order effect matters:

$$\Delta FV \approx \delta \,\Delta x + \tfrac{1}{2}\gamma \,\Delta x^2$$

#### DCF Sensitivity

**Example G: Two-way sensitivity of a DCF to WACC and terminal growth**

Forecast FCFF (CU million): Year 1 = 20, Year 2 = 22, Year 3 = 24. Base WACC = 10%, g = 3%.

Terminal value at Year 3:

$$TV_3 = \frac{24 \times 1.03}{0.10 - 0.03} = \frac{24.72}{0.07} = 353.14$$

| Item | Calculation | CU million |
| --- | --- | --- |
| PV Year 1 | 20 / 1.10 | 18.18 |
| PV Year 2 | 22 / 1.21 | 18.18 |
| PV Year 3 | 24 / 1.331 | 18.03 |
| PV of terminal value | 353.14 / 1.331 | 265.32 |
| **Enterprise value (base)** |  | **319.71** |

Revaluing at WACC 11% and 9% with g = 3%:

| WACC | TV at Year 3 | PV of FCFF | PV of TV | EV |
| --- | --- | --- | --- | --- |
| 9% | 24.72 / 0.06 = 412.00 | 18.35 + 18.52 + 18.53 = 55.40 | 412.00 / 1.295 = 318.15 | 373.55 |
| 10% | 353.14 | 54.39 | 265.32 | 319.71 |
| 11% | 24.72 / 0.08 = 309.00 | 18.02 + 17.86 + 17.55 = 53.43 | 309.00 / 1.3676 = 225.94 | 279.37 |

$$\Delta EV_{-1\%} = 373.55 - 319.71 = +53.84 \ (+16.8\%), \qquad \Delta EV_{+1\%} = 279.37 - 319.71 = -40.34 \ (-12.6\%)$$

**Output:** a one percentage point move in WACC changes value by roughly +16.8% and −12.6%. The response is **asymmetric** (convex), which a single symmetric ±% disclosure would obscure. Terminal value is about 83% of base EV (265.32 / 319.71), so the terminal assumptions dominate.

**Example H: Terminal growth sensitivity at base WACC**

| g | TV at Year 3 | PV of TV | EV | Change vs base |
| --- | --- | --- | --- | --- |
| 2.0% | 24 × 1.02 / 0.08 = 306.00 | 229.90 | 284.29 | −11.1% |
| 3.0% | 353.14 | 265.32 | 319.71 | 0% |
| 4.0% | 24 × 1.04 / 0.06 = 416.00 | 312.55 | 366.94 | +14.8% |

**Output:** growth moves value from 284.3 to 366.9. Terminal growth is highly leveraged because it enters the denominator of the terminal value formula.

#### Sensitivity of Probability-Weighted Liabilities

**Example I: Contingent consideration probability shock**

Using the earn-out in Example B (discount 8%, payments 12.0 / 8.0 / 0). Shift 10 percentage points of probability from "target met" to "target missed".

| Scenario | Probabilities (exceeded / met / missed) | Expected payment | FV (CU million) |
| --- | --- | --- | --- |
| Base | 25% / 45% / 30% | 6.60 | 5.66 |
| Adverse (for the acquirer, less payable) | 25% / 35% / 40% | 3.00 + 2.80 = 5.80 | 4.97 |
| Favourable for the seller (more payable) | 25% / 55% / 20% | 3.00 + 4.40 = 7.40 | 6.34 |

$$FV_{adverse} = \frac{5.80}{1.1664} = 4.97, \qquad FV_{high} = \frac{7.40}{1.1664} = 6.34$$

**Output:** a ±10 percentage point shift moves the liability by about −0.69 and +0.68 (CU million). For the acquirer, an increase in the liability is an unfavourable effect on profit or loss, so the disclosure labels favourable and unfavourable effects from the entity's perspective.

#### Sensitivity of Options to Volatility

**Example J: Volatility "vega" sensitivity of Example C**

Recompute the warrant using σ = 30% and σ = 40% (all else constant).

| Volatility | d1 | d2 | N(d1) | N(d2) | Call value |
| --- | --- | --- | --- | --- | --- |
| 30% | 0.3917 | −0.1279 | 0.6525 | 0.4491 | 3.88 |
| 35% | 0.3438 | −0.2624 | 0.6345 | 0.3965 | 4.95 |
| 40% | 0.3174 | −0.3754 | 0.6245 | 0.3537 | 5.14 |

[Inference] The table's first and third rows are shown for illustration with rounded normal values, so the figures are approximate and the third row should be recomputed in work papers. The key point is that value rises with volatility, so a lower volatility is unfavourable for a holder and favourable for a writer.

**Output:** within the range of 30% to 40% volatility, the warrant value moves roughly from 3.9 to 5.1. The disclosure should state the range and the effect, with the direction relevant to the entity's position (asset or liability).

#### Interrelationships

Unobservable inputs are often correlated, and the combined effect can differ from the sum of individual effects.

| Pair | Typical relationship | Effect on a combined shock |
| --- | --- | --- |
| Revenue growth and margin | Positive (operating leverage) | Combined effect larger than the sum |
| Discount rate and terminal growth | Positive in practice (inflation drives both) | Partial offset, so combined effect smaller |
| PD and LGD | Positive in downturns | Combined effect larger, wrong-way risk |
| Prepayment and default | Inverse in some pools | Offsets in value |
| Volatility and correlation (structured products) | Context dependent | Nonlinear, requires scenario analysis |

$$\Delta FV_{joint} \neq \Delta FV_1 + \Delta FV_2 \quad \text{unless inputs are independent and the valuation is linear}$$

(svg_diagram) The following figure illustrates the asymmetric response of fair value to a change in an unobservable discount rate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-labelledby="t d">
<title id="t">Asymmetric Sensitivity of Fair Value to Discount Rate (svg_diagram)</title>
<desc id="d">A convex curve of enterprise value against WACC with markers at 9, 10, and 11 percent showing larger gains for rate decreases than losses for rate increases.</desc>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Asymmetric Sensitivity of Fair Value to Discount Rate (svg_diagram)</text>
<line x1="80" y1="320" x2="700" y2="320" stroke="#333333" stroke-width="2" />
<line x1="80" y1="50" x2="80" y2="320" stroke="#333333" stroke-width="2" />
<text x="390" y="356" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">WACC (unobservable discount rate)</text>
<text x="24" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333" transform="rotate(-90 24 185)">Enterprise value (CU million)</text>
<path d="M 140 70 Q 300 215 400 245 Q 520 275 640 290" fill="none" stroke="#2563eb" stroke-width="3" />
<line x1="140" y1="320" x2="140" y2="70" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="400" y1="320" x2="400" y2="245" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="640" y1="320" x2="640" y2="290" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<circle cx="140" cy="70" r="6" fill="#16a34a" />
<circle cx="400" cy="245" r="6" fill="#111111" />
<circle cx="640" cy="290" r="6" fill="#dc2626" />
<text x="140" y="338" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">9%</text>
<text x="400" y="338" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">10%</text>
<text x="640" y="338" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">11%</text>
<text x="156" y="66" font-family="sans-serif" font-size="12" fill="#16a34a">373.6 (+16.8%)</text>
<text x="410" y="238" font-family="sans-serif" font-size="12" fill="#111111">319.7 (base)</text>
<text x="520" y="284" font-family="sans-serif" font-size="12" fill="#dc2626">279.4 (-12.6%)</text>
<text x="380" y="378" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Schematic only. Curve shape is illustrative of convexity, not to scale.</text>
</svg>

#### Monte Carlo Approach

For many correlated unobservable inputs, simulation derives a distribution:

$$FV^{(m)} = f\left(x_1^{(m)}, x_2^{(m)}, \dots, x_k^{(m)}\right), \quad m = 1, \dots, M$$

with inputs drawn from specified distributions and a correlation matrix. The reported range might be the 5th to 95th percentile, and the mean or median is compared with the point estimate.

**Example K: Simulated distribution summary**

| Statistic | Fair value (CU million) |
| --- | --- |
| Mean | 322.4 |
| Median | 318.0 |
| 5th percentile | 241.0 |
| 95th percentile | 421.0 |
| Point estimate booked | 319.7 |

**Output:** the booked estimate sits near the median, and the 5th to 95th percentile range is about −25% to +32% around it. [Inference] The distributions and correlations are themselves judgemental inputs and must be documented and supported.

#### Reverse Stress Testing

Rather than shocking inputs by a fixed amount, find the input value that would eliminate headroom or reverse a conclusion (such as an impairment threshold or covenant).

$$x^{*} : FV(x^{*}) = Threshold$$

**Example L: Break-even discount rate**

An investment is carried at EV 319.7 against a threshold of 280.0 (for example, carrying amount supporting a covenant). Using Example G, EV = 279.4 at WACC 11%, so the break-even WACC is approximately 11.0%.

**Output:** a rise of about one percentage point in the discount rate eliminates headroom. This is meaningful information for reviewers because it expresses the sensitivity in terms of a decision.

### Disclosure Format

#### Quantitative Information About Significant Unobservable Inputs

| Class | Fair value (CU thousand) | Technique | Unobservable input | Range | Weighted average |
| --- | --- | --- | --- | --- | --- |
| Unlisted equity | 7,500 | DCF | Discount rate | 12% to 16% | 14% |
| Unlisted equity | 7,500 | DCF | Terminal growth | 2.0% to 3.5% | 2.8% |
| Structured credit | 4,200 | DCF | Default rate | 3% to 9% | 5.5% |
| Warrants | 1,300 | Option model | Volatility | 30% to 40% | 35% |
| Contingent consideration | 5,660 | Scenario-based | Probability of payment | 40% to 70% | 55% |

Weighted averages are weighted by fair value, in line with US GAAP practice for public entities. [Inference] Under IFRS 13 no weighted average is mandated, though providing one is common.

#### Quantitative Sensitivity Table (IFRS 13 Style)

| Class | Input and change | Favourable effect (CU thousand) | Unfavourable effect (CU thousand) |
| --- | --- | --- | --- |
| Unlisted equity | Discount rate ±1 percentage point | +1,260 | (945) |
| Unlisted equity | Terminal growth ±1 percentage point | +1,110 | (830) |
| Structured credit | Default rate ±2 percentage points | +310 | (370) |
| Contingent consideration (liability) | Probability ±10 percentage points | +680 | (690) |

[Unverified] Amounts are illustrative, and the favourable and unfavourable labels reflect the effect on profit or loss or equity from the entity's perspective, so liabilities invert the direction relative to assets.

#### Narrative Elements

A narrative disclosure typically covers:

1. Which unobservable inputs are significant and why.
2. The direction of the effect of an increase or decrease in each input.
3. Interrelationships between inputs, and how they amplify or mitigate each other.
4. Assumptions behind ranges and weighted averages.
5. Any change in technique or inputs and the reason.

**Example M: Narrative sensitivity statement**

"The fair value of unlisted equity investments is sensitive to the discount rate and terminal growth rate. An increase in the discount rate would decrease fair value, and an increase in terminal growth would increase it. The inputs are positively correlated through inflation, so a simultaneous increase in both partly offsets the effect on fair value."

### Level 3 Reconciliation and Related Disclosures

$$Closing = Opening + Gains_{P\&L} + Gains_{OCI} + Purchases + Issues - Sales - Settlements + Transfers_{in} - Transfers_{out}$$

**Example N: Reconciliation**

| Item | CU thousand |
| --- | --- |
| Opening balance | 15,000 |
| Total gains in profit or loss | 1,100 |
| Total gains in OCI | 300 |
| Purchases | 2,500 |
| Sales | (1,400) |
| Settlements | (700) |
| Transfers into Level 3 | 600 |
| Transfers out of Level 3 | (400) |
| **Closing balance** | **17,000** |

$$15{,}000 + 1{,}100 + 300 + 2{,}500 - 1{,}400 - 700 + 600 - 400 = 17{,}000$$

**Output:** the roll-forward foots. A separate line discloses how much of the P&L gain relates to Level 3 items held at the end of the period. Transfers in often indicate a loss of observability (for example, a market becoming inactive), and the policy on timing of transfers is disclosed under IFRS 13.

### Valuation Governance and Back-Testing

| Control | Purpose |
| --- | --- |
| Independent price verification (IPV) | Compare model values with independent sources by a function independent of the front office |
| Model validation | Test the mathematical soundness and fitness of the model by qualified independent staff |
| Valuation committee | Approve inputs, methodologies, and significant changes, document rationale |
| Back-testing | Compare model values with subsequent sale prices, settlements, and impairment results |
| Calibration monitoring | Track the difference between model and transaction prices at inception and over time |
| Input change log | Record changes to inputs with approvals and explanations |
| Specialist independence | Assess the objectivity, competence, and incentives of external valuers |

**Example O: Back-test of Level 3 valuations**

| Instrument | Carrying value before sale (CU thousand) | Sale price (CU thousand) | Difference (%) |
| --- | --- | --- | --- |
| Private equity A | 4,000 | 3,600 | −10.0% |
| Private equity B | 2,500 | 2,200 | −12.0% |
| Structured note C | 1,800 | 1,720 | −4.4% |
| Private equity D | 3,300 | 3,050 | −7.6% |

$$\text{Average bias} = \frac{-10.0 - 12.0 - 4.4 - 7.6}{4} = -8.5\%$$

**Output:** all four disposals were below carrying value, an average overstatement of about 8.5%. [Inference] A persistent one-directional bias suggests inputs (for example, discount rates or forecasts) are optimistic, and the sample should be extended before concluding.

### Changes in Inputs and Techniques

- A change in technique or in the way inputs are developed is a **change in accounting estimate** (IAS 8, ASC 250) accounted for prospectively.
- A change is appropriate if it results in a measurement that is equally or more representative of fair value, for example when new information becomes available or a market develops.
- The change and its reasons are disclosed. IFRS 13 requires disclosure of any change in valuation technique and reasons (93(d)).
- A change that coincides with a result becoming unfavourable should be tested closely.

### Forensic Accounting Perspective

Unobservable inputs are where management judgement converts directly into reported earnings, equity, impairment outcomes, covenants, and performance fees. Small input changes produce large, hard-to-detect effects, so this area is a priority for forensic review.

| Red flag | Possible scheme or error | Forensic test |
| --- | --- | --- |
| Discount rate set at the low end of its range year after year | Overstated asset values | Rebuild the rate with independent market data. Compare to peers and to rates implied by transactions |
| Terminal growth at or above long-run nominal GDP growth | Inflated terminal value | Compare to long-term inflation and growth forecasts. Test the share of value from the terminal year |
| Forecasts that depart from history and budgets | Hockey-stick projections | Back-test past forecasts against actuals. Compare to budgets and industry data |
| Disclosed ranges narrower than the range used in the model | Concealing uncertainty | Tie disclosed ranges and weighted averages to model input files |
| Sensitivity shocks too small to be meaningful | Understated measurement uncertainty | Compare shock sizes to historical input volatility and the disclosed ranges |
| Symmetric sensitivity disclosed for a convex valuation | Hiding the downside | Recompute upside and downside effects separately |
| Probabilities in earn-out measurements shift favourably near reporting dates | Earnings management through remeasurement | Compare probabilities to operating data, budgets, and board materials |
| Company-specific risk premium used to offset aggressive forecasts | Double counting or compensating errors | Examine the logic of the premium and consistency with cash flow risk |
| Single input or quote driving value without corroboration | Reliance on an interested party | Seek multiple sources and test executability |
| Models with hard-coded overrides or broken links | Error or manipulation | Perform spreadsheet integrity testing and formula review |
| Valuation specialist's assumptions changed after management feedback | Pressure on independence | Compare draft and final reports, engagement letters, and communications |
| Level 3 gains consistently positive, with disposals below carrying value | Optimistic marks | Back-test valuations against sale prices |
| Correlated inputs shocked independently | Understated combined effect | Re-run with scenario-based joint shocks |
| Inputs inconsistent across similar assets within the group | Selective assumptions | Compare input sets across entities and periods |
| Calibration gap at inception explained as a "model reserve" without analysis | Hidden day-one gain or loss | Reconcile model value to transaction price and review treatment under IFRS 9 or ASC 820 |

**Forensic procedures (summary)**

1. Obtain the valuation policy, input development methodology, significance thresholds, and governance documentation.
2. Extract the population of Level 3 items, with inputs, ranges, and values, and reconcile to the general ledger and disclosures.
3. Re-perform a sample of valuations using independently sourced inputs (risk-free rate, equity risk premium, beta, credit spreads, multiples).
4. Recompute sensitivity analyses using wider and asymmetric shocks and joint scenarios, and compare to the disclosures.
5. Run reverse stress tests to determine how far inputs must move to change a conclusion.
6. Back-test prior valuations and forecasts against subsequent transactions and results, and quantify any bias.
7. Test mathematical integrity of models, including formulas, links, and hard-coded inputs.
8. Check consistency of disclosed ranges, weighted averages, and narratives with the model files.
9. Review changes of technique and inputs for timing, rationale, and effect on earnings.
10. Interview valuation staff and specialists, and assess incentives linked to compensation, covenants, or fees.

**Illustrative hypothetical:** a fund values a private company stake using a DCF with a WACC of 11.0% and discloses a range of 10.5% to 11.5%. An independent rebuild yields 13.0% using peer betas and a size premium. The fund's own sensitivity discloses only ±0.5 percentage points. Re-performing the valuation at 13.0% reduces the value by about 30%, a range far outside the disclosed sensitivity. The narrow range and the low discount rate together understated both value risk and the disclosed uncertainty.

[Unverified] Valuation of illiquid and Level 3 instruments featured prominently in regulatory commentary and enforcement activity after the 2007–2009 period. Specific cases and magnitudes should be confirmed from primary sources before being cited.

### Common Pitfalls

- Treating company-specific risk premiums as plug figures to reach a desired value.
- Double counting risk in both cash flows and discount rates.
- Disclosing narrow ranges that do not reflect the range used in the model.
- Reporting symmetric sensitivities for valuations that respond convexly.
- Shocking correlated inputs independently and ignoring interrelationships.
- Choosing "reasonably possible" alternatives so small that no significant change results.
- Omitting the direction of effect for liabilities, so favourable and unfavourable labels are inverted.
- Failing to calibrate to the transaction price at initial recognition.
- Allowing an unsupported single quote or internal estimate to drive a measurement.
- Applying inconsistent significance thresholds across similar instruments or periods.
- Changing technique or inputs without documenting why the change is more representative.
- Failing to back-test, and so not detecting systematic bias.
- Presenting a Level 3 roll-forward that does not foot or omits unrealised gains and losses on items still held.

**Key Points**

- Unobservable inputs must reflect market participant assumptions, built from the best information available and corroborated where possible.
- A measurement is Level 3 if a significant input is unobservable. Significance is judged for the measurement as a whole under a documented, consistently applied policy.
- IFRS 13 requires quantitative sensitivity for recurring Level 3 financial instruments if reasonably possible alternatives change fair value significantly. ASC 820 requires narrative measurement uncertainty, plus range and weighted average for public entities.
- Sensitivity techniques include univariate shocks, scenarios, range analysis, Monte Carlo simulation, tornado ranking, and reverse stress testing.
- Valuations are often nonlinear, so sensitivities may be asymmetric, and correlated inputs must be shocked jointly where relevant.
- Calibration, back-testing, independent price verification, and model validation support reliability.
- Forensic risk concentrates on discount rates, terminal values, forecasts, probabilities, volatility extrapolation, narrow disclosed ranges, and consistency between models and disclosures.

**Conclusion**

Unobservable inputs convert judgement into reported fair value, and sensitivity analysis is how that judgement is made visible. A defensible Level 3 measurement documents where each input came from, shows how it was corroborated and calibrated, tests how the value responds to reasonably possible alternatives, and presents the results in a way that is consistent with the underlying model. Preparers should build the sensitivity analysis from the model itself, with asymmetric and joint effects where relevant. Forensic accountants should test the same chain, starting with discount rates, terminal assumptions, probability inputs, and the match between disclosed ranges and the model, because those are the points where a small and defensible-looking change moves reported value most.

**Next Steps**

- Weighted average cost of capital and cost of equity estimation in detail
- Option pricing, Monte Carlo simulation, and model risk for Level 3 derivatives
- Day-one gains and losses and calibration under IFRS 9 and ASC 820
- Purchase price allocation inputs: contributory asset charges, royalty rates, and attrition
- Impairment testing: reverse stress tests and headroom analysis
- Valuation governance, independent price verification, and model validation
- Net asset value practical expedient and investment fund valuation
- Forensic analytics for Level 3 back-testing and spreadsheet model review

**Related Topics**

- Fair value hierarchy and input classification
- Market, income, and cost valuation techniques
- Unit of account, principal market, and highest and best use
- Earnings management through fair value estimates
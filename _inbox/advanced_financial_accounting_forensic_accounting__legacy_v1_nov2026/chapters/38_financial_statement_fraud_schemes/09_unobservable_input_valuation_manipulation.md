## Unobservable Input Valuation Manipulation


### Overview

**Unobservable input valuation manipulation** is a category of financial reporting fraud in which management, portfolio managers, or other preparers bias the assumptions that drive fair value measurements for which no market price exists. The biased assumptions are discount rates, growth rates, volatilities, credit spreads, prepayment and default rates, illiquidity discounts, probability weights, and forecast cash flows. Because these inputs are management's own estimates, the resulting values (called **Level 3** under the fair value hierarchy) can be moved within a wide band of apparently defensible outcomes. The manipulation can overstate assets, understate liabilities, or smooth reported returns, and it often leaves no fictitious document behind. The vendor, counterparty, contract, and cash are usually real. Only the judgment is corrupted.

The scheme appears in several settings:

- **Investment funds and asset managers**: private equity, venture capital, credit, structured products, and illiquid securities valued by the manager, who is also paid fees on the resulting net asset value (NAV).
- **Banks and insurers**: trading and available-for-sale positions, mortgage servicing rights, structured notes, and derivatives with unobservable inputs.
- **Operating companies**: acquired intangibles, contingent consideration, goodwill impairment testing, investment property, warrants and embedded derivatives, equity-method and cost-method investments, and share-based compensation inputs.
- **Special situations**: private placement warrants, crypto assets without active markets, biological assets, and pension plan assets held in illiquid vehicles.

**Key Points**

- Level 3 values are model outputs, so small changes in inputs can produce large changes in value. The effect is amplified by terminal value, leverage, and optionality.
- Bias is usually directional and persistent. Assets are marked toward the high end, liabilities toward the low end, and returns are smoothed. Directional consistency across many estimates is a core forensic indicator.
- The motives are measurable: fees based on NAV, performance fees, bonuses, covenants, regulatory capital, redemption pressure, and earnings targets.
- Manipulation targets four things: the **inputs**, the **model or technique**, the **evidence source** (such as friendly broker quotes or captive valuation agents), and the **classification and disclosure** (hiding Level 3 exposure or its sensitivity).
- Detection combines back-testing marks against realized exit prices, independent re-performance of models with market-supported inputs, price verification against third-party sources, statistical tests on reported return series, and evidence of intent in communications and approvals.
- Standards, thresholds, and regulations change. Verify the current text of any paragraph reference before citing it in a report or testimony.

---

### Conceptual Foundations

#### Fair Value Measurement

**Fair value** under ASC 820 (US GAAP) and IFRS 13 is the price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date (an **exit price**). It is market-based, not entity-specific. Where observable prices do not exist, the entity must use assumptions that market participants would use, including assumptions about risk. The entity's own data may be used as a starting point but must be adjusted if reasonably available information indicates that market participants would assume otherwise.

#### The Fair Value Hierarchy

The **fair value hierarchy** classifies inputs by observability. The classification of the entire measurement is determined by the lowest-level input that is significant to the measurement.

| Level | Inputs | Typical examples | Manipulation exposure |
| --- | --- | --- | --- |
| Level 1 | Quoted prices in active markets for identical items | Listed equities, exchange-traded funds | Low (price manipulation is possible but is a different scheme) |
| Level 2 | Observable inputs other than Level 1 prices: quoted prices for similar items, observable yield curves, observable volatility, corroborated market data | Many corporate bonds, plain interest rate swaps | Moderate (stale prices, inappropriate comparables, "insignificance" arguments to avoid Level 3) |
| Level 3 | Unobservable inputs reflecting the entity's own assumptions about what market participants would use | Private company equity, illiquid structured credit, long-dated derivatives, contingent consideration, mortgage servicing rights | Highest (no market price constrains the amount) |

Under US GAAP, certain investments measured using the NAV per share practical expedient are not categorized within the hierarchy. The valuation of the underlying fund NAV is then the exposure. Verify current requirements.

#### Valuation Techniques and Their Unobservable Inputs

| Approach | Technique | Core formula or logic | Key unobservable inputs |
| --- | --- | --- | --- |
| Income | Discounted cash flow (DCF) | Present value of expected cash flows | Forecast cash flows, discount rate, terminal growth or exit multiple |
| Income | Option pricing, lattice, Monte Carlo | Risk-neutral expected payoff | Volatility, expected term, correlation, dividend yield, credit spread |
| Market | Guideline public companies and transactions | Multiples applied to metrics | Peer selection, multiple adjustments, control premium, size and liquidity adjustments |
| Market | Recent transaction or "last round" pricing | Calibration to a prior price | Relevance of the transaction, adjustments since the date, terms of the securities |
| Cost | Replacement cost | Cost to replace utility, less obsolescence | Obsolescence factors, cost trends |

The core income approach relationship and Gordon growth terminal value are:

$$FV=\sum_{t=1}^{n}\frac{CF_t}{(1+r)^t}+\frac{TV}{(1+r)^n},\qquad TV=\frac{CF_n(1+g)}{r-g}$$

The terminal value is hypersensitive to the spread $r-g$, because $TV\propto 1/(r-g)$. Reducing the spread from 8 points to 7 points raises $TV$ by about 14.3%. A discount rate that is too low, a growth rate that is too high, or both, produce a large and hard-to-challenge increase in value.

**Calibration** requires that when a transaction price equals fair value at initial recognition and unobservable inputs will be used later, the technique is calibrated so that it reproduces the transaction price on day one. Calibration anchors the model to market evidence. Manipulation includes skipping calibration, calibrating once and never recalibrating when conditions change, or recalibrating selectively when it raises the value.

#### Where Unobservable Inputs Appear

| Area | Unobservable input examples | Direction that inflates reported results |
| --- | --- | --- |
| Private equity and venture capital holdings | Discount rate, forecast growth and margins, terminal growth, peer multiples, illiquidity discount, control premium | Lower discount rate, higher growth, higher multiples, smaller illiquidity discount |
| Illiquid debt, MBS, ABS, CLOs | Credit spread, prepayment speed, default rate, loss severity, recovery | Tighter spread, slower defaults, lower severity, higher recovery |
| Derivatives and structured notes | Volatility, correlation, skew, long-dated curves | Depends on the position: higher volatility raises a long option asset and also raises a short option liability, so bias direction follows the position |
| Warrants and options on private equity | Volatility, expected term, discount for lack of marketability (DLOM), underlying equity value | For warrant liabilities, lower volatility and lower underlying value understate the liability |
| Real estate and investment property | Capitalization rate, net operating income, vacancy, rent growth, discount rate | Lower cap rate, higher income, lower vacancy |
| Mortgage servicing rights | Prepayment speed, discount rate, cost to service, delinquency | Slower prepayments, lower discount rate, lower cost |
| Contingent consideration (earnouts) | Probability of achieving milestones, forecast results, discount rate | Lower probability and higher discount rate understate the liability, or the reverse to build a reserve for later release |
| Goodwill and acquired intangibles | Reporting unit cash flows, discount rate, terminal growth, royalty rates, attrition rates | Optimistic cash flows and low rates avoid impairment, and allocation choices shift amounts between amortizable and non-amortizable assets |
| Share-based compensation and "cheap stock" | Underlying common value, volatility, expected term | Lower common equity value or volatility reduces expense |
| Pension and insurance assets | Real estate, private equity, and hedge fund holdings | Stale or smoothed appraisals |
| Crypto assets without active markets and unlisted tokens | Model-based price, discounts, restrictions | Higher assumed liquidity and value [verify measurement basis under current standards] |

#### Why Level 3 Is Vulnerable

1. **No external constraint**: nothing forces a Level 3 value to match a market clearing price until a sale, financing, or default.
2. **Wide acceptable ranges**: a range of reasonable values is normal, so a number at the favorable end is hard to call wrong.
3. **Opacity of models**: complex models in spreadsheets or vendor systems are hard for reviewers to challenge.
4. **Conflicted valuers**: the party that benefits from the value often selects the inputs, chooses the valuation specialist, and supplies the data.
5. **Delayed truth**: errors surface only on realization, which may be years later.
6. **Reliance on third parties**: auditors, administrators, and boards often rely on management-supplied inputs, vendor prices, or specialists.

#### Fraud Triangle Refresher

The **fraud triangle** (Cressey) holds that fraud requires pressure, opportunity, and rationalization.

- **Pressure**: management and performance fees based on NAV, targets for returns or earnings, bonus thresholds, **debt covenants** (contractual ratio limits), regulatory capital, margin calls and collateral, redemption queues, fundraising for a successor fund, and avoidance of impairment charges.
- **Opportunity**: manager-controlled valuation, weak pricing committees, administrators who accept manager marks, one-sided broker quotes, thin independent challenge, complexity, and override of controls.
- **Rationalization**: "the market is temporarily dislocated," "this is a long-term hold," "we are being conservative relative to our model," or "everyone marks this way."

#### Error, Aggressive Judgment, and Fraud

| Characteristic | Unintentional error | Biased or aggressive judgment | Fraud |
| --- | --- | --- | --- |
| Intent | None | Favorable direction without explicit deception | Deliberate misstatement |
| Evidence | Model mistake, misread input | Weakly supported assumptions, unexplained inconsistency with peers | Fabricated support, solicited quotes, backdating, instructions to reach a target value, override of valuation committee |
| Pattern | Random direction | Consistently favorable, near the edge of the range | Systematic, tied to fees, targets, or events, and escalating |
| Typical response | Correction | Challenge, restatement, or regulatory inquiry | Enforcement, litigation, criminal referral |

---

### Taxonomy of Manipulation

| # | Scheme | Mechanism | Principal effect |
| --- | --- | --- | --- |
| 1 | Input bias | Choosing discount rates, growth rates, volatilities, spreads, or probabilities at the favorable edge of the range or outside it | Asset overstated, liability understated |
| 2 | Cash flow forecast inflation | "Hockey stick" projections inconsistent with budgets, history, or market data | Asset overstated |
| 3 | Comparable cherry-picking | Selecting peers or transactions with higher multiples, or dropping weak comparables | Asset overstated |
| 4 | Model and technique shopping | Switching methods or weights until the value reaches a target | Asset overstated, inconsistent period to period |
| 5 | Calibration abuse | Not calibrating to the transaction price, or recalibrating selectively | Value drifts from market evidence |
| 6 | Friendly or solicited quotes | Using broker quotes from dealers with a relationship, or inducing quotes at a desired level | Marks supported by unreliable evidence |
| 7 | Vendor and source shopping | Rotating pricing services or specialists until a favorable answer appears, or overriding a vendor price | Asset overstated |
| 8 | Staleness | Carrying prior marks after deterioration, ignoring subsequent events | Asset overstated |
| 9 | Manufactured price evidence | Small related-party or insider-led transactions at inflated prices used to support marks on larger holdings | Mark supported by unrepresentative price |
| 10 | Headline pricing of securities | Using the post-money valuation of a round without adjusting for liquidation preferences, ratchets, and other terms of the securities held | Asset overstated |
| 11 | Return smoothing | Spreading gains and deferring losses across periods | Understated volatility, inflated risk-adjusted returns |
| 12 | Classification manipulation | Presenting Level 3 items as Level 2, or arguing that an unobservable input is not "significant" | Disclosure avoidance |
| 13 | Day-one gain recognition | Booking profit at inception from model value above transaction price using unobservable inputs | Premature income |
| 14 | Liability understatement | Understating contingent consideration, warrant liabilities, or own-credit effects | Equity and income overstated |
| 15 | Reserve ("cookie jar") construction and release | Overstating a liability at acquisition and releasing it through earnings later | Period income shifted |
| 16 | Specialist capture | Pressuring or paying valuation specialists, limiting their scope, or supplying biased inputs | Biased report with independent appearance |
| 17 | Disclosure manipulation | Omitting ranges, sensitivities, transfers, or valuation process descriptions | Users cannot assess uncertainty |

#### Input Bias and Model Shopping

- **Discount rate**: the weighted average cost of capital (WACC) is built from many assumptions (risk-free rate, equity risk premium, beta, size premium, company-specific premium, cost of debt, capital structure). Each is a lever. The rate must also be consistent with the risk of the cash flows: optimistic forecasts need higher rates, not lower ones.
- **Terminal value**: growth above long-run economic growth, or an exit multiple above peer levels, supplies most of the value in many models.
- **Multiples**: using forward multiples on optimistic forecasts, using enterprise-value multiples without removing non-operating assets, or applying control multiples to minority positions.
- **Illiquidity and marketability discounts**: omitted or reduced without support, or inconsistently applied between assets and liabilities.
- **Probability weights**: scenario probabilities set after the desired answer is known.

#### Evidence Source Manipulation

A **broker quote** is only as good as the quoter's incentives and obligation to transact. Indicative quotes are weaker evidence than executable quotes or trades. Manipulation tactics include:

- Obtaining quotes only from counterparties that benefit from a higher mark or that are asked to provide a "supporting" number.
- Soliciting a quote after informing the dealer of the desired level.
- Circulating a "preferred" price for a position, or providing the dealer with a model to reproduce.
- Discarding lower quotes as "stale" or "outliers" without objective criteria.
- Overriding vendor prices with manager marks without documented rationale.
- Fabricating or altering a quote document.

#### Manufactured Price Evidence

A small trade, a minor follow-on investment, or a convertible note priced above the market value of the holdings can serve as the "observable" input for marking the rest of a position. Related-party or insider transactions may not be orderly or may not represent fair value, and a price for a small quantity or different security class should not automatically support the value of a larger or different holding.

#### Classification and Disclosure Manipulation

- **Significance arguments**: a derivative with a significant unobservable credit or volatility adjustment is kept in Level 2 by arguing that the adjustment is insignificant. Test by measuring the portion of value attributable to the unobservable input and the effect of reasonable changes.
- **Transfers**: transfers into Level 3 signal deteriorating markets, and transfers out must be supported by newly observable inputs. Selective transfer timing can reduce reported Level 3 exposure at period end.
- **Disclosure omissions**: omitting ranges and weighted averages of significant unobservable inputs, the Level 3 reconciliation (opening to closing balance), or the description of valuation processes.
- **Aggregation**: grouping dissimilar Level 3 assets so ranges look narrow.

#### Return Smoothing and Fee Manipulation

A manager can reduce reported volatility by marking gradually. A simple model of smoothing, in which reported return $R^{o}_t$ is a weighted average of true current and lagged returns, is:

$$R^{o}_t=\theta_0R_t+\theta_1R_{t-1}+\theta_2R_{t-2},\qquad \theta_0+\theta_1+\theta_2=1$$

If true returns are independent, the variance of reported returns falls to $\sigma^2(\theta_0^2+\theta_1^2+\theta_2^2)$, which is smaller than $\sigma^2$, and reported returns show positive serial correlation.

Fee extraction occurs when NAV is overstated. For a management fee rate $\phi$ on NAV and an incentive fee rate $c$ above a hurdle, the overcharge is approximately:

$$\Delta Fee\approx\phi\cdot\Delta NAV+c\cdot\Delta Gain$$

where $\Delta NAV$ is the average overstatement during the fee period and $\Delta Gain$ is the overstated profit above the hurdle that crystallizes. Subscribing investors pay too much when NAV is overstated, redeeming investors receive too much at the expense of remaining investors, and the manager benefits through fees and retention of assets.

---

### Worked Examples

#### Example 1: DCF Input Manipulation

**Example**

A fund holds a 40% equity interest in a private operating company. The company has net debt of 30 (all amounts in millions). Forecast free cash flows for five years are 10, 12, 14, 16, and 18. The valuation uses a Gordon growth terminal value. Management selects a 12% discount rate and 4% terminal growth. A supportable reference case, based on peer data and a company-specific risk premium for a small private business, uses 15% and 2%. Neither case is "true." The question is which inputs the market evidence supports.

Management case ($r=12\%$, $g=4\%$):

- Present value of five years of cash flows ≈ 48.84.
- $TV=18\times1.04/(0.12-0.04)=234.0$, discounted ≈ 132.78.
- $EV\approx181.6$.

Reference case ($r=15\%$, $g=2\%$):

- Present value of five years of cash flows ≈ 45.07.
- $TV=18\times1.02/(0.15-0.02)\approx141.23$, discounted ≈ 70.22.
- $EV\approx115.3$.

Equity value effect: after net debt of 30, management's equity value is about 151.6 and the reference equity value is about 85.3, a difference of about 78%. Financial leverage magnifies a 57.5% enterprise value difference. The fund's 40% stake is carried at about 60.6 versus about 34.1, an overstatement of about 26.5.

The sensitivity of enterprise value to the two inputs:

| Discount rate | g = 2% | g = 4% |
| --- | --- | --- |
| 12% | 153.0 | 181.6 |
| 15% | 115.3 | 129.7 |

```python
def dcf_ev(fcf, r, g):
    pv = sum(cf / (1 + r) ** t for t, cf in enumerate(fcf, start=1))
    tv = fcf[-1] * (1 + g) / (r - g)
    pv_tv = tv / (1 + r) ** len(fcf)
    return pv + pv_tv, pv_tv

fcf = [10, 12, 14, 16, 18]
for r, g in [(0.12, 0.04), (0.12, 0.02), (0.15, 0.04), (0.15, 0.02)]:
    ev, pv_tv = dcf_ev(fcf, r, g)
    print(f"{r:.1%}\t{g:.1%}\t{ev:,.1f}\t{pv_tv / ev:.1%}")
```

**Output**

```text
12.0%	4.0%	181.6	73.1%
12.0%	2.0%	153.0	68.1%
15.0%	4.0%	129.7	65.2%
15.0%	2.0%	115.3	60.9%
```

The final column is the terminal value's share of enterprise value. Roughly 60% to 73% of value comes from the terminal value, which is why the spread $r-g$ is the dominant lever.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-label="Enterprise value under four discount rate and terminal growth combinations">
<title>Enterprise Value Sensitivity to Unobservable Inputs (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Enterprise Value Sensitivity to Unobservable Inputs (svg_diagram)</text>
<text x="360" y="44" text-anchor="middle" font-size="12" fill="currentColor">Enterprise value in millions; bar height proportional to value</text>
<line x1="30" y1="270" x2="690" y2="270" stroke="currentColor" stroke-width="1" />
<rect x="80" y="88" width="90" height="182" fill="#c0504d" fill-opacity="0.55" stroke="currentColor" />
<text x="125" y="80" text-anchor="middle" font-size="12" fill="currentColor">181.6</text>
<text x="125" y="292" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">r 12%, g 4%</text>
<text x="125" y="308" text-anchor="middle" font-size="11" fill="currentColor">management case</text>
<rect x="230" y="117" width="90" height="153" fill="#d99694" fill-opacity="0.55" stroke="currentColor" />
<text x="275" y="109" text-anchor="middle" font-size="12" fill="currentColor">153.0</text>
<text x="275" y="292" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">r 12%, g 2%</text>
<rect x="380" y="140" width="90" height="130" fill="#d99694" fill-opacity="0.55" stroke="currentColor" />
<text x="425" y="132" text-anchor="middle" font-size="12" fill="currentColor">129.7</text>
<text x="425" y="292" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">r 15%, g 4%</text>
<rect x="530" y="155" width="90" height="115" fill="#4f81bd" fill-opacity="0.55" stroke="currentColor" />
<text x="575" y="147" text-anchor="middle" font-size="12" fill="currentColor">115.3</text>
<text x="575" y="292" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">r 15%, g 2%</text>
<text x="575" y="308" text-anchor="middle" font-size="11" fill="currentColor">reference case</text>
<line x1="60" y1="155" x2="650" y2="155" stroke="currentColor" stroke-width="1.2" stroke-dasharray="6 4" />
<text x="360" y="330" text-anchor="middle" font-size="12" fill="currentColor">Same cash flows; only the discount rate and terminal growth change, and value differs by 57%</text>
</svg>

#### Example 2: Volatility Manipulation in a Warrant Liability

A company has issued 10 million private placement warrants classified as liabilities and measured at fair value using the Black-Scholes model, with the following inputs: stock price 10, strike 11.50, term 5 years, risk-free rate 4%, no dividends. Volatility is not observable for the private company's own stock and is therefore an unobservable input. The call value is:

$$C=S\,N(d_1)-Ke^{-rT}N(d_2),\quad d_1=\frac{\ln(S/K)+(r+\sigma^2/2)T}{\sigma\sqrt{T}},\quad d_2=d_1-\sigma\sqrt{T}$$

```python
from math import log, sqrt, exp, erf

def ncdf(x):
    return 0.5 * (1 + erf(x / sqrt(2)))

def bs_call(S, K, T, r, sigma):
    d1 = (log(S / K) + (r + sigma ** 2 / 2) * T) / (sigma * sqrt(T))
    d2 = d1 - sigma * sqrt(T)
    return S * ncdf(d1) - K * exp(-r * T) * ncdf(d2)

for vol in (0.25, 0.40):
    value = bs_call(10, 11.5, 5, 0.04, vol)
    print(f"vol={vol:.0%}  value per warrant={value:.2f}  liability on 10m warrants={value * 10:.1f}m")
```

**Output**

```text
vol=25%  value per warrant=2.44  liability on 10m warrants=24.4m
vol=40%  value per warrant=3.65  liability on 10m warrants=36.5m
```

Using 25% volatility instead of 40% understates the liability by about 12.1 million, a 33% understatement, and generates an artificial gain when the liability is remeasured through earnings. Support for volatility should come from implied volatilities of comparable listed options and historical volatility of appropriate peers over a term-matched period. Inputs of this type should be compared with the same entity's choices on other instruments, because choosing different volatilities for different instruments depending on the desired effect is itself a red flag. For a held long option the bias direction reverses: higher volatility would inflate the asset.

#### Example 3: Contingent Consideration

An acquirer agrees to pay an earnout of 50 at the end of year 2 if a target is met.

| Input | Management | Reference |
| --- | --- | --- |
| Probability of payment | 30% | 60% |
| Discount rate | 12% | 8% |
| Liability | $0.30\times50/1.12^2\approx11.96$ | $0.60\times50/1.08^2\approx25.72$ |

The liability is understated by about 13.76 at acquisition, which also understates the consideration transferred and therefore goodwill by the same amount. Later remeasurement through earnings (as the target becomes likely) would then push expense into future periods. The opposite scheme overstates the liability at acquisition to build a reserve that can be released into income later.

---

### Authoritative Guidance

Paragraph references and effective dates change, so verify current text before relying on any of them.

| Area | US GAAP | IFRS |
| --- | --- | --- |
| Fair value measurement and hierarchy | ASC 820 | IFRS 13 |
| Calibration and use of unobservable inputs | ASC 820-10-35 (technique selection, inputs, calibration) | IFRS 13 (valuation techniques, inputs, calibration) |
| Level 3 disclosures (reconciliation, ranges, valuation processes) | ASC 820-10-50 (ASU 2018-13 modified Level 3 disclosures; verify entity-type applicability) | IFRS 13 disclosure paragraphs |
| NAV practical expedient | ASC 820-10-35 (investments in certain entities) | Not directly equivalent; IFRS 13 and IFRS 9 apply |
| Day-one gains and losses | ASC 820 and ASC 815/825 (restrictions on recognition at inception unless supported by observable evidence) | IFRS 9 (deferral unless evidenced by Level 1 or observable-only techniques) |
| Financial instruments classification and measurement | ASC 321, 320, 825, 815 | IFRS 9 |
| Business combinations and contingent consideration | ASC 805 | IFRS 3 |
| Goodwill and impairment | ASC 350, ASC 360 | IAS 36 |
| Investment property and biological assets | ASC 970 (varies) | IAS 40, IAS 41 |
| Share-based payments | ASC 718 | IFRS 2 |
| Error correction | ASC 250 | IAS 8 |
| Materiality | SEC Staff Accounting Bulletin No. 99 | IAS 1, IFRS Practice Statement 2 |

**Auditing, regulatory, and industry references (verify current numbering):**

- **PCAOB**: AS 2501 (auditing accounting estimates, including fair value measurements), AS 1105 (audit evidence), AS 1210 (using the work of an auditor's specialist), AS 1201 (supervision, which governs third-party specialists engaged by management in part), AS 2810 (evaluating audit results, including bias in estimates), AS 2401 (consideration of fraud), AS 2503 (derivatives and securities). **ISA 540 (Revised)**, ISA 500, ISA 620, ISA 240.
- **SEC**: Investment Company Act Section 2(a)(41) (value of assets for registered funds), Rule 2a-5 (fair value determinations for registered funds, including designation of a valuation designee, with compliance required beginning in 2022), Rule 31a-4 (record retention), Advisers Act Sections 206(1), 206(2), and 206(4) with Rule 206(4)-8 (pooled vehicles), Exchange Act Sections 10(b), 13(a), and 13(b)(2), and SOX Sections 302, 404, and 906.
- **Industry guidance**: the AICPA guide on valuation of portfolio company investments of venture capital and private equity funds and other investment companies, the AICPA guide on valuation of privately held company equity securities issued as compensation, and the International Private Equity and Venture Capital Valuation (IPEV) Guidelines.
- **Banking and risk governance**: model risk management guidance (for example, the US supervisory guidance on model risk management, SR 11-7) and independent price verification practices.

#### Valuation Process and Manipulation Points

```mermaid
flowchart TD
    A["Valuation trigger: reporting date, acquisition, financing, new position"] --> B{"Observable price or input available?"}
    B -- Yes --> C["Level 1 or Level 2 measurement"]
    B -- No --> D["Select technique: income, market, or cost approach"]
    D --> M1["Manipulation point: model shopping or weighting"]
    M1 --> E["Select unobservable inputs"]
    E --> M2["Manipulation points: discount rate, growth, volatility, spread, probabilities, discounts"]
    M2 --> F["Obtain supporting evidence: broker quotes, vendor prices, specialist reports, comparables"]
    F --> M3["Manipulation points: friendly quotes, vendor shopping, cherry-picked comparables, specialist capture"]
    M3 --> G["Calibrate to transaction price and market evidence"]
    G --> M4["Manipulation point: skipped or selective calibration"]
    M4 --> H["Valuation committee review and approval"]
    H --> M5["Manipulation point: override, conflicted voters, no challenge"]
    M5 --> I["Classification and disclosure"]
    I --> M6["Manipulation points: Level 2 vs Level 3 judgment, omitted ranges and sensitivities"]
    C --> J["Reported fair value"]
    M6 --> J
```

---

### Notable Cases

Figures and outcomes are approximate and differ by source and stage of the proceedings. Entries marked [Unverified details] should be checked against primary sources before use.

| Entity (year exposed) | Mechanism | Magnitude or outcome |
| --- | --- | --- |
| Enron (2001) | Mark-to-market accounting on long-dated energy contracts and merchant investments using internally generated forward curves and model assumptions without observable prices, with income recognized up front | Not quantified here |
| Doral Financial (2005 restatement) [Unverified details] | Restatement related to valuation of retained interest-only strips, which depend on prepayment and discount rate assumptions | Not quantified here |
| Morgan Keegan funds (2007 to 2008; regulatory actions 2010 to 2011) [Unverified details] | Valuation of subprime-related and other illiquid securities in funds, with alleged unsupported or inconsistent prices and inadequate fair value process | Regulatory settlements of approximately $200 million across authorities [verify] |
| Visium Asset Management (mid-2010s) [Unverified details] | A portfolio manager was alleged to have inflated marks on illiquid bonds, including through obtaining supportive quotes from a broker | Verify charges and outcomes |
| Premium Point Investments (charges 2019) [Unverified details] | Alleged mismarking of illiquid mortgage-related positions using solicited and supportive quotes to meet return targets | Verify charges and outcomes |
| Private placement warrants of special purpose acquisition companies (2021) | A regulatory staff statement led many companies to reclassify warrants as liabilities measured at fair value, introducing volatility as an unobservable input for private warrants. These were largely restatements for classification and valuation, not established fraud. | Widespread restatements, no conclusion of intent implied |

The Enron case illustrates how income recognized from long-dated contracts depends on forecasts of prices decades away. The fund-manager cases illustrate how marks that drive fees and reported returns depend on evidence the manager can influence.

---

### Red Flags

#### Financial and Statistical Red Flags

- Level 3 assets or liabilities that are large relative to equity or total assets and growing faster than the business.
- Unrealized Level 3 gains forming a large share of pre-tax income.
- Marks that do not move when comparable public securities, indices, or credit spreads move sharply.
- Reported returns with unusually low volatility, high positive serial correlation, or a sharp discontinuity in the distribution of returns just above zero (few small losses and many small gains). Academic studies of hedge fund returns document such patterns and associate them with illiquid holdings and potential misreporting [verify specific studies and magnitudes].
- Realized exit prices consistently below the preceding carrying values.
- Discount rates below peer levels, terminal growth above long-run growth, terminal value representing an unusually high share of enterprise value, or implied multiples above any comparables.
- Marks that differ materially from administrator, prime broker, counterparty, or custodian values, or recurring collateral and margin disputes over valuation.
- Different holders of the same security valuing it differently.
- Gains recorded at inception (day-one gains) on instruments with unobservable inputs.
- Level 3 transfers out without a documented change in input observability, or transfers timed to period ends.
- Sensitivity disclosures that omit ranges or present ranges narrower than the market's dispersion.
- Positions in Level 2 despite a large unobservable adjustment.
- Marks revised just before period end, fee calculation dates, redemption dates, or covenant tests.
- Round-number marks, marks identical across periods for illiquid positions, or marks that always equal an acquisition cost plus a small fixed return.

#### Behavioral and Organizational Red Flags

- Portfolio managers or traders setting, adjusting, or approving their own marks.
- A valuation committee dominated by people compensated on the values.
- Resistance to independent price verification, administrator challenge, or auditor use of specialists.
- Instructions to "get the mark to" a target, or communications about hitting a return number.
- Frequent changes of valuation specialist, pricing vendor, or methodology, always in a favorable direction.
- Specialist engagements with restricted scope, fees that depend on the result, or management supplying all inputs.
- Excessive reliance on a single broker quote or an indicative quote.
- Poor documentation of model changes, overrides, or assumptions.
- Compensation tied to unrealized gains or to NAV, with no clawback for later write-downs.
- Turnover or complaints in valuation, risk, or finance functions.

---

### Detection and Analytics

#### Key Ratios and Metrics

$$\text{Level 3 Intensity}=\frac{\text{Level 3 Assets}}{\text{Total Assets}}\quad\text{and}\quad\frac{\text{Level 3 Assets}}{\text{Equity}}$$



$$\text{Unrealized Level 3 Gain Share}=\frac{\text{Unrealized Level 3 Gains in Earnings}}{|\text{Pre-tax Income}|}$$



$$\text{Realization Ratio}=\frac{\text{Realized Proceeds}}{\text{Prior Carrying Value}}$$



$$\text{Mark Dispersion}=\frac{\text{Internal Mark}-\text{Independent Price}}{\text{Independent Price}}$$

Additional tests:

- Back-test marks against exit prices and subsequent financings over a defined window (such as 3 to 12 months), weighted by dollar value, and also test for bias by security type, sector, vintage, and valuer.
- Compare discount rates, multiples, volatilities, and spreads to peers and to market indices at the same date, and test whether input changes between periods follow market changes.
- Compare implied returns and implied multiples with market evidence. A discount rate implied by a transaction price and forecast can reveal an inconsistent set of assumptions.
- Measure forecast accuracy: compare prior-period forecasts to actual results to test the reliability of cash flow projections.
- Perform return-series diagnostics on reported fund returns: first-order serial correlation, a test for kinks at zero, and comparison of reported returns to returns of comparable listed or index exposures.
- Review input consistency: the same instrument, counterparty, or sector valued with different inputs depending on whether it is an asset or liability.
- Run Monte Carlo or sensitivity analysis on the principal unobservable inputs to quantify the range of reasonable values and to test whether the recorded value sits at an extreme.

#### Back-Testing Example

**Example**

A fund exited six positions within six months of a carrying value. The carrying values and proceeds are:

| Position | Carrying value | Proceeds | Realization ratio |
| --- | --- | --- | --- |
| A | 40 | 31 | 0.775 |
| B | 25 | 20 | 0.800 |
| C | 30 | 29 | 0.967 |
| D | 15 | 17 | 1.133 |
| E | 50 | 36 | 0.720 |
| F | 20 | 18 | 0.900 |
| Total | 180 | 151 | 0.839 (value-weighted) |

The value-weighted ratio is 151/180 ≈ 0.839, a shortfall of about 16.1%. The simple mean ratio is 0.8825, with a sample standard deviation of about 0.152. A one-sample t-statistic against 1.0 is about −1.90 with 5 degrees of freedom, which is not significant at the 5% level because there are only six observations. This illustrates two points. The economic size of the shortfall is large, and a small exit sample cannot by itself prove bias. A forensic accountant should extend the test to a larger population (including write-downs, partial sales, and financings), and also consider selection effects, such as better assets being retained and weaker ones sold.

```python
from math import sqrt
from statistics import mean, stdev

carrying = [40, 25, 30, 15, 50, 20]
proceeds = [31, 20, 29, 17, 36, 18]
ratios = [p / c for p, c in zip(proceeds, carrying)]

weighted = sum(proceeds) / sum(carrying)
m, s, n = mean(ratios), stdev(ratios), len(ratios)
t_stat = (m - 1.0) / (s / sqrt(n))

print(f"value-weighted ratio={weighted:.4f}")
print(f"mean ratio={m:.4f}  sd={s:.4f}  t={t_stat:.3f}")
```

**Output**

```text
value-weighted ratio=0.8389
mean ratio=0.8825  sd=0.1517  t=-1.897
```

#### Peer-Relative Level 3 Screening in Python

```python
import pandas as pd

# df columns (illustrative): firm, industry, year, level3_assets, total_assets, equity,
# l3_unrealized_gains_in_earnings, pre_tax_income, l3_transfers_in, l3_transfers_out
df = df.sort_values(["firm", "year"])

df["l3_to_assets"] = df["level3_assets"] / df["total_assets"]
df["l3_to_equity"] = df["level3_assets"] / df["equity"]
df["l3_gain_share"] = df["l3_unrealized_gains_in_earnings"] / df["pre_tax_income"].abs()
df["l3_net_transfers"] = (df["l3_transfers_in"] - df["l3_transfers_out"]) / df["level3_assets"]
df["l3_growth_gap"] = (df.groupby("firm")["level3_assets"].pct_change()
                       - df.groupby("firm")["total_assets"].pct_change())

for m in ["l3_to_equity", "l3_gain_share", "l3_net_transfers", "l3_growth_gap"]:
    grp = df.groupby(["industry", "year"])[m]
    df[m + "_z"] = (df[m] - grp.transform("mean")) / grp.transform("std")

flagged = df[(df["l3_gain_share_z"] > 2) | (df["l3_to_equity_z"] > 2)
| (df["l3_net_transfers_z"] < -2) | (df["l3_growth_gap_z"] > 2)]
```

Results depend on data quality, peer construction, and business model, so treat flags as leads for follow-up rather than conclusions.

#### SQL Tests

Adapt table and column names to the valuation or portfolio system in use.

Marks that diverge from independent sources:

```sql
SELECT p.position_id, p.security_id, p.valuation_date, p.market_value,
       p.internal_mark, v.vendor_price, b.avg_broker_quote,
       (p.internal_mark - v.vendor_price) / NULLIF(v.vendor_price, 0) AS pct_vs_vendor,
       (p.internal_mark - b.avg_broker_quote) / NULLIF(b.avg_broker_quote, 0) AS pct_vs_broker,
       (p.internal_mark - v.vendor_price) * p.quantity AS dollar_impact
FROM positions p
LEFT JOIN vendor_prices v
       ON v.security_id = p.security_id AND v.price_date = p.valuation_date
LEFT JOIN (SELECT security_id, quote_date, AVG(quote_price) AS avg_broker_quote
           FROM broker_quotes
           GROUP BY security_id, quote_date) b
       ON b.security_id = p.security_id AND b.quote_date = p.valuation_date
WHERE p.fair_value_level = 3
  AND (ABS(p.internal_mark - v.vendor_price) / NULLIF(v.vendor_price, 0) > 0.05
       OR ABS(p.internal_mark - b.avg_broker_quote) / NULLIF(b.avg_broker_quote, 0) > 0.05)
ORDER BY ABS((p.internal_mark - v.vendor_price) * p.quantity) DESC;
```

Price overrides near period end that raise the carrying value:

```sql
SELECT o.override_id, o.position_id, o.override_date, o.requested_by,
       o.approved_by, o.reason_code, o.old_mark, o.new_mark,
       (o.new_mark - o.old_mark) * p.quantity AS value_effect
FROM price_overrides o
JOIN positions p ON p.position_id = o.position_id
WHERE o.override_date BETWEEN DATE '2025-12-24' AND DATE '2026-01-05'
  AND o.new_mark > o.old_mark
  AND (o.requested_by IN (SELECT user_id FROM users WHERE role IN ('PORTFOLIO_MANAGER', 'TRADER'))
       OR o.approved_by = o.requested_by
       OR o.reason_code IS NULL)
ORDER BY value_effect DESC;
```

#### Detection Workflow

```mermaid
flowchart TD
    A["Screening: Level 3 intensity, gain share, transfers, return-series diagnostics, peer input benchmarks"] --> B{"Unexplained divergence or directional bias?"}
    B -- No --> C["Document and continue standard procedures"]
    B -- Yes --> D["Back-test marks against exits, financings, and subsequent events"]
    D --> E["Independent re-performance of models with market-supported inputs"]
    E --> F["Price verification against vendors, brokers, counterparties, administrators, and collateral records"]
    F --> G["Evaluate governance: who set, approved, and overrode marks; specialist independence"]
    G --> H{"Recorded values supportable within a reasonable range?"}
    H -- Yes --> I["Document support and conclude"]
    H -- No --> J["Quantify misstatement by position, period, statement line, and fee effect"]
    J --> K["Assess materiality, intent, and affected parties"]
    K --> L["Report, correct or restate, and strengthen controls"]
```

---

### Substantive Forensic Procedures

| Objective | Procedure | Evidence |
| --- | --- | --- |
| Understand the process | Obtain valuation policies, committee minutes, model documentation, and a population of Level 3 items with the technique and key inputs for each | Policies, minutes, inventories |
| Model re-performance | Rebuild the model independently, test mathematical accuracy, and test the logic of formulas, links, and hard-coded values | Model files, version history |
| Input support | Trace each significant input to market data, peer analyses, budgets, contracts, or transactions, and test consistency with other estimates made by the same preparer | Market data, specialist work |
| Discount rate and terminal value | Rebuild WACC or required return from market data, test the terminal growth rate against long-run economic growth, and compare implied exit multiples to peers | Market data, specialists |
| Forecast reliability | Compare the forecast to board-approved budgets, prior forecasts versus actuals, and analyst or lender models | Budgets, minutes, actual results |
| Comparable selection | Re-select guideline companies and transactions using objective criteria and compare with management's set | Databases, filings |
| Evidence source testing | Obtain broker quotes directly, test whether quotes are executable, review vendor methodologies, and confirm with counterparties | Quotes, confirmations |
| Transaction evidence | Assess whether recent transactions were orderly, arm's length, and relevant in size and security terms | Agreements, side letters, cap tables |
| Calibration | Test calibration to initial transaction price and subsequent recalibration | Model history |
| Subsequent events | Review exits, financings, defaults, and news after the valuation date | Transaction records, correspondence |
| Governance | Identify who proposed, challenged, and approved each mark, and any override or exception | Logs, approvals, emails |
| Specialist independence | Review engagement terms, scope, fee basis, information supplied, and any draft-to-final changes | Engagement letters, drafts |
| Classification | Test whether the level assigned is consistent with the significance of unobservable inputs, and test transfers | Sensitivity analysis, transfer log |
| Disclosures | Compare disclosed ranges, weighted averages, and sensitivities to the underlying models | Models, disclosures |
| Fee and investor effect | Recompute management and performance fees and subscription and redemption values using corrected NAV | Fee schedules, investor records |
| Digital evidence | Review email and messaging for instructions to reach a target value, to select or influence quotes, or to change assumptions | Forensic images |

---

### Investigation and Quantification

1. **Scope and preserve**: define the periods, positions, valuers, models, and communications, and preserve valuation systems, spreadsheet versions, pricing feeds, and messaging using forensically sound methods.
2. **Reconstruct the process**: determine who selected each technique and input, what evidence existed on the valuation date, and how and when values changed.
3. **Establish a supportable range**: develop independent valuations or ranges using market-supported inputs. Treat the output as a range of reasonable values rather than a single "true" number, and document the basis for each input.
4. **Measure misstatement**: depending on the applicable standard and method, a misstatement is commonly measured against the point estimate or the nearest end of the supportable range [verify against the applicable standard and engagement scope]:

$$\Delta V=\sum_{i}\left(V^{recorded}_i-V^{supportable}_i\right)\quad\text{for assets, and the reverse for liabilities}$$

5. **Assess directional bias**: if the differences are consistently in one direction across positions and periods, treat that as an indicator of potential management bias.
6. **Quantify effects**: income statement effects (unrealized gains, fair value changes), balance sheet effects (assets, liabilities, equity), disclosure effects (level classification, ranges), and fee and investor effects:

$$\Delta Fee\approx\phi\cdot\Delta NAV_{avg}+c\cdot\Delta Gain$$

where $\phi$ is the management fee rate, $c$ is the incentive fee rate, and the incentive fee term applies only to gains above the hurdle that crystallize.

7. **Evaluate materiality** quantitatively and qualitatively (SAB 99 considerations): whether the misstatement masks a missed target or covenant breach, turns a loss into a gain, affects compensation or fees, or affects investor transactions.

8. **Determine intent and responsibility**: identify who directed, knew of, or benefited from the marks through approval trails, communications, compensation records, and interviews.

9. **Remediate and report**: correct through restatement or revision (ASC 250 or IAS 8), recalculate NAV and fees, inform the board, audit committee, auditors, lenders, investors, and regulators as required, and recommend control changes.

10. **Damages analysis** where litigation is involved: investor losses from subscriptions or redemptions at misstated NAV, lender losses from false collateral or covenant reporting, and excess fees.

**Interview considerations**: begin with open questions about process (who proposes marks, how inputs are chosen, how quotes are obtained, who can override), then move to specific positions and documents. Present contradictory evidence only after obtaining initial explanations. Follow local law and counsel's direction, and document contemporaneously.

---

### Prevention and Controls

- **Valuation policy**: a written policy that defines techniques by asset class, the hierarchy of evidence, input benchmarking requirements, calibration, and escalation.
- **Independent valuation function**: valuation and price verification performed by a group independent of portfolio managers and traders, with reporting lines and compensation that do not depend on the values.
- **Valuation committee**: independent members, documented challenge, recorded dissent, and restrictions on voting by conflicted individuals.
- **Independent price verification**: periodic comparison of marks with vendors, brokers, counterparties, and administrators, with thresholds that trigger investigation and a record of resolutions.
- **Broker quote controls**: quote solicitation by independent staff, multiple sources, written terms (executable versus indicative), and retention of the source documents.
- **Model governance**: validation by an independent team, change control, version history, locked formulas, and documented overrides.
- **Back-testing and calibration reviews**: regular comparison of marks to realized exits and subsequent financings, with reporting of bias statistics to the committee and board.
- **Specialist governance**: engagement by an independent committee, fixed fees not contingent on value, defined scope, access to unfiltered information, and rotation or periodic review.
- **Disclosure controls**: processes to compile the Level 3 reconciliation, ranges, sensitivities, and transfers from the underlying models, with review by someone independent of the valuers.
- **Compensation design**: deferral and clawback of fees and bonuses tied to unrealized gains, and avoidance of incentives that reward valuation at period end.
- **Oversight and culture**: active audit committee or board challenge of significant Level 3 judgments, internal audit testing, direct auditor access to the committee, and independent whistleblower channels with documented follow-up.
- **For registered funds** (US): maintain the board oversight and valuation designee processes required by Rule 2a-5 and related recordkeeping [verify current requirements].

---

### Legal and Regulatory Consequences

Exposure depends on jurisdiction and facts, and professional legal advice is required for any specific matter. Typical consequences include:

- **Securities and investment adviser enforcement** (in the US, the SEC under Securities Exchange Act Section 10(b), Rule 10b-5, and Sections 13(a) and 13(b)(2) books-and-records and internal control provisions, and under Investment Advisers Act Sections 206(1), 206(2), and 206(4) with Rule 206(4)-8 for pooled vehicles, and the Investment Company Act for registered funds): disgorgement, civil penalties, industry and officer and director bars, and fee reimbursement.
- **Criminal liability**: securities fraud, wire fraud, false certifications under SOX Section 906, and obstruction.
- **Clawbacks and compensation consequences**: recovery of erroneously awarded incentive compensation under SOX Section 304 or exchange listing standards implementing the SEC clawback rule, and contractual clawbacks of fees and carry.
- **Private litigation**: investor claims for inflated subscription or unfair redemption prices, shareholder class actions, lender claims on false collateral or covenant certificates, and claims against auditors, administrators, and valuation specialists.
- **Auditor and specialist consequences**: regulatory sanctions and civil liability for failure to perform required procedures on estimates and specialist work.
- **Contractual consequences**: covenant default, margin calls, cross-default, redemption gates or suspensions, and loss of financing.

---

**Conclusion**

Unobservable input valuation manipulation exploits the fact that Level 3 fair values are model outputs whose inputs the preparer often controls. Biased discount rates, growth rates, volatilities, spreads, probabilities, comparables, and quotes can shift values by large amounts while remaining within a defensible-looking range. The harm is financial (overstated assets, understated liabilities, inflated fees and returns) and informational (misclassified levels and understated uncertainty). Because the underlying transactions are often real, effective detection layers three approaches. The first is analytical screening of Level 3 intensity, gain share, transfers, input benchmarks, and return-series behavior. The second is substantive testing grounded in independent evidence: back-testing against realizations, independent re-performance with market-supported inputs, price verification with third parties, and review of specialists and governance. The third is evidence of intent from communications, approvals, incentives, and overrides. A forensic accountant should present misstatement as a supportable range, test for directional bias across the portfolio, quantify the effects on earnings, equity, fees, covenants, and investor transactions, and assess materiality both quantitatively and qualitatively before concluding.

**Related Topics**

- Fair Value Hierarchy and Level 2 versus Level 3 Classification Testing
- Mark-to-Model Accounting and Model Risk
- Private Equity and Venture Capital Valuation Fraud
- Hedge Fund Valuation, NAV Manipulation, and Return Smoothing
- Illiquid Securities, Structured Credit, and Broker Quote Reliability
- Goodwill Impairment Testing and Valuation Model Review
- Business Combination Accounting, Purchase Price Allocation, and Contingent Consideration
- Derivative and Option Valuation Inputs (Volatility, Correlation, Credit Spreads)
- Day-One Gains and Losses on Financial Instruments
- Independent Price Verification and Valuation Governance
- Rule 2a-5 and Fair Value Governance for Funds
- Auditing Accounting Estimates and Use of Valuation Specialists
- Statistical Tests for Misreported Returns
- Fee and Performance Incentive Manipulation in Investment Funds
- SEC Enforcement Actions and Restatement Analysis
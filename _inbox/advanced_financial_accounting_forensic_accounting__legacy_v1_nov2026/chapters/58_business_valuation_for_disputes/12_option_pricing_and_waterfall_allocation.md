## Option Pricing and Waterfall Allocation


**Note on figures:** All amounts, rates, volatilities, and percentages are hypothetical and illustrative unless a source is named. Currency in worked examples is stated in USD thousands unless otherwise shown. Accepted methods, standards of value, tax treatment, and court acceptance of specific inputs vary by jurisdiction, valuation date, and engagement. Confirm the governing law, contract language, and professional standards before relying on any treatment shown here.

### Overview

**Equity allocation** is the process of dividing the total equity value of an enterprise among the several classes of securities that claim it: common stock, preferred stock of one or more series, options, warrants, convertible instruments, profits interests, and other rights. Allocation is required whenever the value of a single class or instrument, rather than the value of the whole entity, must be measured.

A **waterfall** is the sequence of payment priorities that governs who receives what as value increases. It is defined by the company's charter, shareholder agreements, operating agreement, and security terms: liquidation preferences, participation rights, conversion rights, caps, dividends, seniority, and the strike prices of options and warrants.

**Option pricing methods (OPM)** use the mathematics of contingent claims to value each class as a call option on enterprise value, with breakpoints at which the payoff to each class changes. The resulting framework is often called the **breakpoint analysis** or **backsolve** method, depending on how inputs are calibrated.

**Key Points**

- A pro rata allocation by share count is almost never correct for a company with preferred stock, options, or other senior or contingent claims. A share of preferred and a share of common have different rights and different values.
- The OPM treats equity as a sequence of call options on total equity value, each with a strike price equal to a breakpoint in the payout schedule.
- The result depends on the standard of value, the unit of account, the volatility and time-to-liquidity assumptions, and the legal terms of each security.
- In disputes, allocation errors and unsupported inputs are common sources of expert disagreement, and the allocation can reveal manipulation of terms, value shifting among classes, and unreasonable option grants.

### Where Allocation Arises

| Context | Purpose | Typical issue |
| --- | --- | --- |
| Equity compensation (409A, ASC 718) | Value common stock and options of a privately held company | Support for the common stock value after allocating to preferred stock |
| Financial reporting (ASC 805, 820) | Value of contingent consideration, preferred stock, warrants, noncontrolling interests | Fair value of each instrument and consistency with transaction price |
| Venture capital and private equity disputes | Distribution of sale proceeds, down-round conflicts, minority claims | Interpretation of preference terms and drag-along or tag-along rights |
| Shareholder oppression and dissent | Value of a minority common interest in a company with senior securities | Whether the dissenter receives a pro rata share of enterprise equity or the value of the class held |
| Buy-sell and redemption disputes | Redemption price of a class with a preference | Contract formula versus valuation |
| Marital dissolution | Value of startup equity, options, and profits interests | Vested versus unvested, marital versus separate portion, contingent value |
| Estate and gift tax | Value of a class of stock or a limited partnership interest | Fair market value of the specific interest and discounts |
| Bankruptcy and restructuring | Allocation of reorganized equity value among creditor classes and equity | Absolute priority rule and plan of reorganization terms |
| Fraudulent transfer and insolvency | Value of equity transferred at a point in time | Whether the transferred equity had value given senior claims |
| Employment and incentive disputes | Value of profits interests, phantom equity, and option grants | Strike price, vesting, forfeiture, and valuation date |

### Governing Frameworks and Authorities

| Source | Relevance |
| --- | --- |
| AICPA Accounting and Valuation Guide, *Valuation of Privately-Held-Company Equity Securities Issued as Compensation* | Practice guide describing the current value method, OPM, probability-weighted expected return method (PWERM), and hybrid methods [Unverified: confirm current edition and title] |
| IRC §409A and Treas. Reg. §1.409A-1(b)(5)(iv) | Safe harbor presumptions for the valuation of stock for deferred compensation and option strike price purposes |
| ASC 718 (Compensation, Stock Compensation) | Measurement of grant-date fair value of equity awards |
| ASC 820 (Fair Value Measurement) | Exit price, market participant assumptions, unit of account, and calibration to transaction price |
| ASC 805 (Business Combinations) | Contingent consideration and acquired instruments at fair value |
| ASC 480 and ASC 815 | Classification and measurement of liabilities and derivatives, including warrants and embedded features |
| AICPA SSVS No. 1 (VS Section 100) | Standard for valuation engagements, including documentation of judgments |
| Revenue Ruling 59-60 | Factors for valuing closely held stock |
| Revenue Ruling 83-120 | Valuation of common and preferred stock in a recapitalization, noting the relevance of the preferred stock's yield, dividend security, and liquidation protection [Unverified: confirm current authority] |
| IRC §2701 to §2704 | Special valuation rules for transfers of interests in family-controlled entities |
| IRC §83 and §721 | Treatment of property transferred for services, relevant to restricted stock and profits interests |
| Rev. Proc. 93-27 and Rev. Proc. 2001-43 | Safe harbors for receipt of partnership profits interests [Unverified: confirm current authority] |
| Black and Scholes (1973), Merton (1973) | Original option pricing framework |
| Federal Rule of Evidence 702 and *Daubert v. Merrell Dow Pharmaceuticals, Inc.*, 509 U.S. 579 (1993) | Admissibility of expert valuation opinions |

### Capital Structure and Security Terms

Allocation begins with a full reading of the capital structure. Each of the following terms changes the payoff to its holder.

| Term | Description | Effect on allocation |
| --- | --- | --- |
| Liquidation preference | A multiple (for example, 1.0x) of the original issue price that preferred holders receive before common | Creates a breakpoint below which common receives nothing |
| Seniority | Order in which series are paid (senior, pari passu, junior) | Defines the sequence of breakpoints |
| Participation | Preferred shares in remaining proceeds with common after receiving the preference (full, capped, or none) | Increases preferred value at high exit values |
| Participation cap | Total return limit for participating preferred, often expressed as a multiple | Creates a conversion breakpoint |
| Conversion right | Option to convert preferred into common at a conversion ratio | Preferred holder converts when conversion yields more than the preference |
| Cumulative or accruing dividends | Dividends accrue and are added to the preference | Preference grows over time, so the time to exit matters |
| Anti-dilution protection | Adjusts the conversion price upon down-round issuance (full ratchet, weighted average) | Changes conversion ratio and breakpoints |
| Redemption rights | Holder may require redemption after a period | Gives preferred a debt-like feature |
| Options and warrants | Rights to buy shares at a strike price | Create breakpoints at the strike prices and contribute dilution |
| Vesting and forfeiture | Time or performance conditions | Affect the number of exercisable options |
| Profits interests and incentive units | Interests that share only in appreciation above a threshold | Strike is the distribution threshold at grant date |
| Management carve-out plans | A portion of sale proceeds reserved for management | Alters the amount available to other classes |
| Drag-along and tag-along rights | Rights to compel or join a sale | Affect the exit scenario and marketability |
| Debt and other senior claims | Interest-bearing debt, notes, and convertible notes | Deducted before equity or modeled as instruments |

### Allocation Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Current value method (CVM)** | Allocates equity value assuming a hypothetical immediate liquidation at the valuation date | Simple and transparent | Ignores option value of the common and time. Appropriate only when a liquidity event is imminent and the capital structure is simple |
| **Probability-weighted expected return method (PWERM)** | Estimates value to each class under discrete exit scenarios (IPO, sale, dissolution, status quo), weights them by probability, and discounts to present | Captures distinct scenario outcomes and timing | Requires many judgmental inputs. Requires scenario-specific discount rates |
| **Option pricing method (OPM)** | Models each class as a call option on equity value, with breakpoints derived from the terms | Captures the asymmetric payoff and uncertainty. Suitable for complex structures | Sensitive to volatility and time. Assumes lognormal returns |
| **Hybrid method** | Combines PWERM for near-term exits with OPM for the remaining scenario | Handles mixed expectations of IPO and long-term private outcomes | Complexity |
| **Backsolve method** | Calibrates OPM inputs so that the model reproduces a recent arm's-length transaction price of a security | Anchors on observed market evidence | Valid only if the transaction is orderly and recent. Sensitive to volatility assumption |
| **Monte Carlo simulation** | Simulates paths of enterprise value and applies the waterfall at each outcome | Handles path dependence and complex terms (for example, accruing dividends, performance vesting) | Computationally heavier and depends on the same inputs |

```mermaid
flowchart TD
    A["Define purpose, standard of value, valuation date, and unit of account"] --> B["Estimate total equity value from income, market, or asset approaches"]
    B --> C["Analyze capital structure and legal terms of every security"]
    C --> D{"Is a liquidity event expected within a short and well-defined period?"}
    D -- "Yes, imminent" --> E["Current value method or PWERM"]
    D -- "Uncertain timing and outcomes" --> F{"Are distinct exit scenarios identifiable?"}
    F -- "Yes, some near-term" --> G["Hybrid method: PWERM plus OPM"]
    F -- "No" --> H["Option pricing method with breakpoint analysis"]
    H --> I{"Recent arm's-length transaction in company securities?"}
    I -- Yes --> J["Backsolve volatility or equity value to match transaction price"]
    I -- No --> K["Select volatility from guideline companies"]
    J --> L["Compute value per class and per share"]
    K --> L
    E --> L
    G --> L
    L --> M["Apply discounts for lack of marketability and control where the standard permits"]
    M --> N["Reconcile, test sensitivity, and document"]
```

### The Option Pricing Method

#### Conceptual Basis

Equity holders of a levered firm hold a claim on the firm's value that resembles a call option on the assets, with the debt's face value as the strike. Extending this logic, each class of equity holds a claim that pays off only above certain enterprise value thresholds. Preferred stock with a liquidation preference is similar to a senior claim with a strike of zero up to its preference. Common stock behaves like a call option with a strike equal to the total preference. Options and warrants are calls on calls, whose strikes are the exercise prices.

#### Black-Scholes Call Value

The OPM uses the Black-Scholes call value at each breakpoint. For a non-dividend-paying asset:

$$C(S,K) = S\,N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S/K) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

Where $S$ is the total equity value at the valuation date, $K$ is the breakpoint (strike) equity value, $r$ is the risk-free rate matched to the time to liquidity, $T$ is the expected time to a liquidity event in years, $\sigma$ is the annualized volatility of equity value, and $N(\cdot)$ is the standard normal cumulative distribution function.

If the enterprise pays dividends or has a continuous leakage rate $q$, replace $S$ with $S e^{-qT}$ in the formula.

#### Breakpoint Analysis

A **breakpoint** is an equity value at which the sharing of incremental value among classes changes. Between consecutive breakpoints, each class shares in each additional dollar of value according to a fixed percentage.

**Steps**

1. List all instruments and their payoff rules.
2. Determine breakpoints in ascending order of equity value (preferences paid, option strikes reached, conversion thresholds, caps hit).
3. For each interval between breakpoints, compute the percentage of incremental value that each class receives.
4. Treat each interval as a call spread: long a call at the lower breakpoint and short a call at the upper breakpoint, with the last interval having no upper limit.
5. Compute the value of each call spread using Black-Scholes, then multiply by each class's participation percentage in that interval.
6. Sum across intervals to obtain each class's value. Divide by shares outstanding to get a per-share value.

$$V_j = \sum_{i=1}^{M} p_{j,i}\,\bigl[C(S,K_{i-1}) - C(S,K_i)\bigr], \qquad K_0 = 0,\; C(S,K_M)=0$$

Where $V_j$ is the value of class $j$, $K_i$ is breakpoint $i$, $p_{j,i}$ is the share of incremental value allocated to class $j$ in the interval from $K_{i-1}$ to $K_i$, and $M$ is the number of intervals. The sum of $p_{j,i}$ across classes equals 100% in every interval. The total of all class values equals $S$ (the total equity value), which serves as a check.

### Worked Example: Breakpoint Analysis and OPM

**Example**

Meridian Robotics, Inc. is a privately held company. The valuation date is December 31. Total equity value is 40,000 (USD thousands) from an income approach and a market approach reconciliation. The capital structure is:

| Security | Shares (thousands) | Terms |
| --- | --- | --- |
| Series A Preferred | 4,000 | Original issue price $5.00 per share (total 20,000). 1.0x non-participating liquidation preference. Convertible 1:1 |
| Common stock | 8,000 | None |
| Options to common | 2,000 | Strike price $1.00 per share (total strike proceeds 2,000) |

Assumptions: time to liquidity $T = 4$ years, risk-free rate $r = 4\%$, volatility $\sigma = 60\%$, no dividend leakage. Options are fully vested for simplicity.

#### Step 1: Determine breakpoints

| Breakpoint | Event | Equity value (K) |
| --- | --- | --- |
| 1 | Series A liquidation preference paid in full. Common and options receive nothing below this | 20,000 |
| 2 | Options become in the money. Common begins to receive proceeds, and the options exercise when common per-share value exceeds $1.00 | 20,000 + 8,000 × $1.00 = 28,000 |
| 3 | Series A converts. Conversion occurs when the as-converted value per share exceeds $5.00 | See calculation below |

**Breakpoint 2 reasoning.** Between 20,000 and 28,000, only the 8,000 common shares receive proceeds, so common per-share value rises from $0 to $1.00 when incremental value reaches 8,000. At 28,000 the options reach their strike.

**Breakpoint 3 reasoning.** After breakpoint 2, common (8,000) and options (2,000) share incremental value. Per-share value for common rises from $1.00. Series A converts when per-share value on an as-converted basis equals $5.00. Between breakpoints 2 and 3, the incremental value is shared by 10,000 shares (common plus options). Per-share value must rise by $4.00 (from $1.00 to $5.00), so incremental value needed is 10,000 × $4.00 = 40,000. Breakpoint 3 is therefore 28,000 + 40,000 = 68,000.

Check: at 68,000 with all converted, total shares are 4,000 + 8,000 + 2,000 = 14,000. Proceeds including option strike: 68,000 + 2,000 = 70,000, and 70,000 ÷ 14,000 = $5.00 per share. This confirms the breakpoint.

#### Step 2: Percentage participation in each interval

| Interval | Equity value range | Series A | Common | Options |
| --- | --- | --- | --- | --- |
| 1 | 0 to 20,000 | 100.0% | 0.0% | 0.0% |
| 2 | 20,000 to 28,000 | 0.0% | 100.0% | 0.0% |
| 3 | 28,000 to 68,000 | 0.0% | 8,000 ÷ 10,000 = 80.0% | 2,000 ÷ 10,000 = 20.0% |
| 4 | Above 68,000 | 4,000 ÷ 14,000 = 28.57% | 8,000 ÷ 14,000 = 57.14% | 2,000 ÷ 14,000 = 14.29% |

#### Step 3: Black-Scholes call values

With $S = 40{,}000$, $r = 4\%$, $T = 4$, $\sigma = 60\%$:

$$\sigma\sqrt{T} = 0.60 \times 2 = 1.20, \qquad (r+\sigma^2/2)T = (0.04 + 0.18)\times 4 = 0.88$$

Discount factor: $e^{-0.04\times 4} = e^{-0.16} \approx 0.8521$.

| Breakpoint K | $\ln(S/K)$ | $d_1$ | $d_2$ | $N(d_1)$ | $N(d_2)$ | Call value $C$ |
| --- | --- | --- | --- | --- | --- | --- |
| 20,000 | 0.6931 | 1.3109 | 0.1109 | 0.9050 | 0.5442 | 36,200 − 9,274 = 26,926 |
| 28,000 | 0.3567 | 1.0306 | −0.1694 | 0.8486 | 0.4327 | 33,944 − 10,324 = 23,620 |
| 68,000 | −0.5306 | 0.2978 | −0.9022 | 0.6171 | 0.1835 | 24,684 − 10,632 = 14,052 |

Workings for the first row: $S N(d_1) = 40{,}000 \times 0.9050 = 36{,}200$, and $K e^{-rT} N(d_2) = 20{,}000 \times 0.8521 \times 0.5442 \approx 9{,}274$. Other rows are computed the same way, and normal distribution values are rounded.

#### Step 4: Call spread values

| Interval | Spread | Value |
| --- | --- | --- |
| 1 | $C(0) - C(20{,}000) = 40{,}000 - 26{,}926$ | 13,074 |
| 2 | $C(20{,}000) - C(28{,}000) = 26{,}926 - 23{,}620$ | 3,306 |
| 3 | $C(28{,}000) - C(68{,}000) = 23{,}620 - 14{,}052$ | 9,568 |
| 4 | $C(68{,}000)$ | 14,052 |
| **Total** |  | **40,000** |

The total equals the equity value, which confirms the decomposition ($C(S,0) = S$).

#### Step 5: Allocation to each class

| Class | Interval 1 | Interval 2 | Interval 3 | Interval 4 | Total value |
| --- | --- | --- | --- | --- | --- |
| Series A | 13,074 | 0 | 0 | 4,015 | 17,089 |
| Common | 0 | 3,306 | 7,654 | 8,030 | 18,990 |
| Options | 0 | 0 | 1,914 | 2,008 | 3,922 |
| **Total** | 13,074 | 3,306 | 9,568 | 14,052 | **40,000** |

Workings: Interval 3 common is 80% × 9,568 = 7,654 and options 20% × 9,568 = 1,914. Interval 4 Series A is 28.57% × 14,052 ≈ 4,015, common 57.14% × 14,052 ≈ 8,030, and options 14.29% × 14,052 ≈ 2,008. Totals are rounded to the nearest thousand.

#### Step 6: Per-share values

| Class | Value | Shares (thousands) | Value per share |
| --- | --- | --- | --- |
| Series A Preferred | 17,089 | 4,000 | $4.27 |
| Common | 18,990 | 8,000 | $2.37 |
| Options (strike $1.00) | 3,922 | 2,000 | $1.96 per option |

**Output**

A pro rata allocation of 40,000 across 14,000 as-converted shares (treating options as shares) would yield $2.86 per share for every class, which would overstate the common stock and understate the preferred stock. The OPM indicates a common value of about $2.37 per share, 17% below the pro rata figure, because the preferred stock's $20,000 preference ranks ahead of the common and has a high probability of being paid in full. Before any discount for lack of marketability, the OPM common value is the marketable minority basis for the class, and the option value of $1.96 reflects both intrinsic value (common value less strike) and time value from the remaining term.

For comparison, a **current value method** allocation at 40,000 would give Series A its 20,000 preference (or the as-converted value of $2.86 × 4,000 = 11,429, which is less, so the preference governs), leaving 20,000 for common and options. With options exercised at $1.00, per-share value for common is $(20{,}000 + 2{,}000)/10{,}000 = \$2.20$. The OPM result of $2.37 exceeds this figure because the OPM credits the common with the upside value of exceeding the preference over time.

### Visualizing the Waterfall

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="Distribution of equity value among classes at breakpoints">
<title>Waterfall Allocation Intervals (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Waterfall Allocation Intervals (svg_diagram)</text>
<line x1="40" y1="250" x2="730" y2="250" stroke="currentColor" stroke-width="1" />
<rect x="40" y="60" width="140" height="190" fill="#4a6fa5" />
<rect x="180" y="60" width="62" height="190" fill="#3b8b5a" />
<rect x="242" y="60" width="152" height="190" fill="#3b8b5a" opacity="0.65" />
<rect x="242" y="60" width="152" height="38" fill="#c28a2c" />
<rect x="394" y="60" width="336" height="190" fill="#8a5a9e" opacity="0.35" />
<text x="110" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0 to 20,000</text>
<text x="211" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">to 28,000</text>
<text x="318" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">to 68,000</text>
<text x="562" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">above 68,000</text>
<text x="110" y="160" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Series A 100%</text>
<text x="211" y="150" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Common</text>
<text x="211" y="164" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">100%</text>
<text x="318" y="140" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Common 80%</text>
<text x="318" y="82" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Options 20%</text>
<text x="562" y="140" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">A 28.57% | Common 57.14% | Options 14.29%</text>
<text x="40" y="270" text-anchor="start" font-size="11" font-family="sans-serif" fill="currentColor">Equity value breakpoints (USD thousands): 0</text>
<text x="180" y="288" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">20,000</text>
<text x="242" y="306" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">28,000</text>
<text x="394" y="288" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">68,000</text>
<text x="730" y="324" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">Illustrative, interval widths not to exact scale</text>
</svg>

### Key Inputs and Judgments

#### Total Equity Value

The OPM allocates a given total equity value. It does not determine it. Equity value is estimated first, by the income approach, market approach, asset approach, or a reconciliation of these, and should be on the same basis (for example, marketable or nonmarketable, control or minority) as required by the standard of value. The allocation also assumes that debt and any senior claims have been deducted, or are modeled separately.

#### Volatility

| Source of evidence | Consideration |
| --- | --- |
| Guideline public company equity volatility | Historical or implied volatility of comparable companies, unlevered and relevered to the subject's capital structure |
| Time horizon | Volatility should be measured over a period similar to the expected time to liquidity |
| Size and diversification | Smaller and early-stage firms tend to have higher volatility than large public peers [Inference] |
| Backsolve | Volatility implied by a recent transaction price, if the transaction is arm's length |
| Stage of company | Early-stage companies are often modeled with volatility in the range of roughly 50% to 100% in practice [Unverified: confirm against current data and guideline set] |

**Levering volatility.** Public company equity volatility reflects each company's leverage. To compare, analysts commonly unlever the volatility to an asset volatility and relever to the subject's capital structure:

$$\sigma_E \approx \sigma_A \times \frac{V}{E}$$

Where $\sigma_E$ is equity volatility, $\sigma_A$ is asset volatility, $V$ is enterprise value, and $E$ is equity value. This is a simplification that holds under the assumption of risk-free debt. [Inference]

#### Time to Liquidity

The expected time to a liquidity event (IPO, sale, merger, dissolution) is estimated from management's plans, the company's stage, financing history, fund life of investors, and industry norms. A longer horizon increases option values for out-of-the-money breakpoints and increases the value of the common relative to the preference. Preferred stock with cumulative dividends should be modeled with a preference that grows over time.

#### Risk-Free Rate

Use a zero-coupon government rate matched to the time to liquidity at the valuation date.

#### Dividends and Leakage

If the company expects to distribute cash before the liquidity event, the dividend yield $q$ reduces the value of the call options, because distributions reduce the equity value that remains at exit. Dividends declared on preferred stock also alter the preference.

#### Calibration to Transactions

**Backsolve method.** If a recent, arm's-length financing sets a price for a security (for example, Series A Preferred), the analyst solves for the total equity value (or volatility, or both) such that the OPM allocation to that security equals the transaction price.

$$\text{Find } S^* \text{ such that } \frac{V_{A}(S^*,\sigma,T,r)}{N_A} = P_{A}$$

Where $V_A$ is the OPM value of Series A at equity value $S^*$, $N_A$ is the number of Series A shares, and $P_A$ is the transaction price per share. Implicit assumptions include that the price reflects fair value of the security (not a strategic investor premium), that the terms of the security are the same as those modeled, and that conditions have not changed materially between the transaction date and the valuation date. ASC 820 requires consideration of the transaction price as an indicator of fair value and calibration of the model when the transaction is orderly. [Inference: an old or related-party financing has less weight and may require roll-forward adjustments.]

### Discounts and Adjustments After Allocation

The OPM yields values of classes on a **marketable** basis (it models equity as if it could be traded). Depending on the standard of value, the analyst may apply a **discount for lack of marketability (DLOM)** to the common stock value. The DLOM should avoid double counting of risks already embedded in the OPM (for example, the time to liquidity and volatility). A control or minority adjustment depends on whether the interest being valued has control rights and whether the total equity value was determined at a control or minority level.

**Example (continuing)**

If the analyst concludes that a 25% DLOM applies to the common stock under fair market value:

$$\$2.37 \times (1 - 0.25) = \$1.78 \text{ per share}$$

The 25% DLOM is illustrative and is not derived here. Support would come from empirical studies, option-based models, and factors specific to the subject interest.

### Alternative Allocation Methods Compared

Using the same capital structure, the table below compares approaches (illustrative values, USD per common share).

| Method | Common value per share | Comment |
| --- | --- | --- |
| Pro rata by as-converted shares | 2.86 | Ignores preference and option strikes. Not appropriate for the structure |
| Current value method | 2.20 | Assumes immediate liquidation, which ignores option time value |
| OPM (4 years, 60% volatility) | 2.37 | Reflects the preference and the option value of the common |
| OPM with 6 years and 60% volatility | Higher than 2.37 [Inference] | A longer horizon increases the common's option value |
| OPM with 4 years and 40% volatility | Lower than 2.37 [Inference] | Lower volatility reduces the upside value of the common |

**PWERM illustration**

| Scenario | Probability | Equity value at exit | Years to exit | Common per share at exit | Discount rate | Present value |
| --- | --- | --- | --- | --- | --- | --- |
| Sale at low value | 30% | 25,000 | 2 | 0.69 | 25% | 0.44 |
| Sale at base value | 50% | 60,000 | 3 | 4.38 | 25% | 2.24 |
| IPO at high value | 20% | 120,000 | 4 | 8.57 | 25% | 3.51 |
| **Probability-weighted common value** |  |  |  |  |  | **2.28** [Inference: illustrative] |

Workings for the Base scenario: with 60,000 equity value, as-converted per-share value including option proceeds is $(60{,}000 + 2{,}000)/14{,}000 = \$4.43$, which is below the $5.00 conversion threshold, so Series A takes its 20,000 preference. Remaining 40,000 plus option proceeds of 2,000 divided over 10,000 shares gives $4.20 per common share. The table above shows illustrative rounded figures for demonstration, and a fully worked PWERM would recompute each row from the waterfall terms. Differences between the methods reflect the weighting and timing assumptions, not an error in either.

### Profits Interests and Partnership Waterfalls

LLCs and partnerships taxed as partnerships allocate value through distribution provisions. A **profits interest** entitles the holder to a share of future appreciation above a **distribution threshold** (hurdle) equal to the equity value at grant date. It is economically similar to an option with a strike equal to the threshold.

**Typical distribution waterfall in a private equity-style partnership**

| Tier | Description | Allocation |
| --- | --- | --- |
| 1. Return of capital | Distributions to investors until contributed capital is returned | 100% to capital contributors |
| 2. Preferred return | Distributions until investors receive a specified annual return (for example, 8%, compounded) | 100% to capital contributors |
| 3. Catch-up | Distributions to the sponsor or general partner until it has received a specified share of cumulative profits | Often 50% to 100% to the sponsor |
| 4. Carried interest split | Remaining distributions split between investors and sponsor | For example, 80% to investors and 20% to sponsor |

**Valuation of a profits interest at grant**

If the distribution threshold equals the current equity value, then a liquidation at the grant date yields zero to the profits interest holder under the safe harbors. The fair value under an OPM is positive because the interest has upside with no downside, which is the time value of the call option. Under the OPM, the first breakpoint is the threshold, and the profits interest participates in the intervals above the threshold with its percentage.

$$V_{PI} = \sum_{i} p_{PI,i}\,\bigl[C(S,K_{i-1}) - C(S,K_i)\bigr]$$

Tax consequences (for example, treatment as nonrecognition at grant under the safe harbor revenue procedures) differ from the valuation measure. [Unverified: confirm current safe harbor conditions.]

### Application in Disputes

| Dispute context | Typical issues | Notes |
| --- | --- | --- |
| Shareholder oppression and dissent | Whether a minority common holder receives a share of entity equity value or the value of the common class after preferences | Statutory fair value often values the shares as a proportionate interest in the going concern, but the presence of senior securities may require class-level analysis. Confirm state law |
| Venture capital sale proceeds disputes | Interpretation of liquidation preference, participation, conversion, and carve-out terms | Accounting for accrued dividends, deemed liquidation events, and escrow or holdback amounts |
| Down-round and recapitalization claims | Whether new issuance diluted existing holders unfairly | Anti-dilution adjustments change conversion prices and breakpoints |
| Employee option and incentive disputes | Strike price too low or high, backdating, valuation errors, treatment under §409A | Compare grant-date allocation to contemporaneous transaction prices |
| Marital dissolution involving startup equity | Value of vested versus unvested options, marital portion, contingent nature | Valuation by OPM or on an exercise-and-sale basis, depending on the state's approach |
| Estate and gift tax | Value of preferred or common in recapitalized family entities | Rev. Rul. 83-120 factors and the special valuation rules |
| Earnout and contingent consideration disputes | Value of payments contingent on future performance | Option-based models and Monte Carlo simulation commonly measure fair value |
| Bankruptcy and restructuring | Allocation of enterprise value among creditor classes and old equity | Absolute priority and plan terms. Old equity may hold option-like value even if out of the money |
| Fraudulent transfer and insolvency | Whether an equity interest transferred had value at the transfer date | Equity can have positive option value despite negative book equity |
| Management carve-out and bonus plans | Whether the plan diverts proceeds from other holders | Terms and timing of adoption relative to a sale process |

### Forensic Considerations

| Red flag | Possible indication | Procedure |
| --- | --- | --- |
| Common value allocated at a high percentage of total equity despite a large preference | Misapplied pro rata method that benefits option holders or common holders | Rebuild the waterfall from the governing documents and compare |
| Preferred terms changed or amended shortly before a sale | Value shifted among classes | Review amendments, board minutes, and the timing of consents |
| Option grants shortly before a financing or sale at low strike prices | Backdating or inadequate valuation support | Compare the valuation date, financing timeline, and grant dates |
| Volatility or time-to-liquidity inputs that change without explanation between valuation dates | Result-oriented inputs | Compare successive valuations and the documented support |
| Backsolve to a transaction with related parties or strategic investors | Calibration to a nonmarket price | Examine investor relationships, side agreements, and terms not reflected in the model |
| Omission of accrued dividends, redemption rights, or anti-dilution terms | Understated senior claims | Read the charter, certificates of designation, and investor rights agreements |
| Unrecorded side letters or warrants | Hidden dilution | Review closing sets, cap table reconciliations, and legal opinions |
| Cap table that does not reconcile to stock ledgers and filings | Misstated share counts | Reconcile to the minute books, stock ledger, and filings |
| Transfers of equity to related parties at a discount | Value diversion | Compare to contemporaneous allocations and arm's-length transactions |
| Carve-out plans adopted close to a sale and paid to insiders | Diversion of proceeds | Review plan documents, approvals, and recipients |

**Key Points for forensic use**

- Start with a fully reconciled capitalization table, including all outstanding, convertible, and contingent securities, and tie it to source legal documents.
- Verify the terms of each security in the executed documents, not only in summaries or term sheets.
- Confirm that the OPM breakpoints reproduce the contractual payoff at several test exit values by recomputing the waterfall manually.
- Evaluate the direction of advocacy. A party seeking a low common value may favor a high volatility and a short horizon only when those choices reduce the common, and the opposite for a party seeking a high value. Expert positions that change with the client's role invite credibility challenges.

### Common Errors and Challenges

1. **Using pro rata allocation** for a company with preferred stock, options, or other classes with different rights.
2. **Mis-specified breakpoints**, such as omitting conversion thresholds, participation caps, or option exercise proceeds that change the shares sharing in later intervals.
3. **Ignoring option proceeds**, which increase the equity available for distribution once options are exercised.
4. **Unsupported volatility**, including use of public company volatility without adjusting for leverage, size, or stage, or backsolving to an unreliable transaction.
5. **Inconsistent time horizons** among volatility, risk-free rate, and time to liquidity.
6. **Double counting marketability** by applying a full DLOM on top of an OPM that already reflects a long holding period without analyzing the overlap.
7. **Applying the OPM to a company near liquidation** or with a near-term definitive exit, where a current value method or PWERM is more suitable.
8. **Neglecting accruing dividends or redemption features** that change the preference over time.
9. **Calibrating to stale transactions** without adjusting for changes in company performance and market conditions between the transaction and valuation date.
10. **Mixing levels of value**, for example allocating a control-level equity value but valuing a minority interest without addressing the difference.
11. **Not recomputing results across exit values** to confirm the waterfall behaves as the contract provides.
12. **Failing to document sensitivity** to volatility, time to liquidity, and total equity value.

### Reporting and Testimony Considerations

- State the standard of value, valuation date, unit of account, and the interest or security valued.
- Reproduce the capital structure, summarize each security's key terms with document references, and reconcile share counts.
- Show the breakpoint schedule and the participation percentages for every interval.
- Disclose all OPM inputs (equity value, volatility, time to liquidity, risk-free rate, dividend yield) with their sources, and explain the selection.
- Describe the calibration to any recent transactions and the adjustments for time and conditions.
- Explain the selection or rejection of alternative methods (current value, PWERM, hybrid, Monte Carlo).
- Present sensitivity analysis on volatility, time to liquidity, and total equity value, and any discount applied after allocation with its support.
- Be prepared to defend the methodology under *Daubert*, *Frye*, or state variants, particularly the support for volatility and time inputs and the consistency with contractual terms.

**Conclusion**

Option pricing and waterfall allocation convert a single enterprise equity value into class-level and security-level values by respecting the legal priorities and economic rights of each instrument. The OPM treats each class as a claim on equity with payoffs that change at breakpoints, values the resulting call spreads with an option model, and sums the pieces so that class values add back to the total. The approach captures why common stock in a company with a large liquidation preference is worth less than a pro rata share, and why an option can have value even when it is out of the money. Defensible work depends on a reconciled capitalization table, accurate reading of security terms, supported volatility and time inputs, calibration to arm's-length transactions where available, and a clear explanation of how the allocation interacts with the standard of value and any marketability or control adjustments. In disputes, rebuilding the waterfall from source documents is also a forensic step that can reveal altered terms, value shifting among classes, and unsupported option pricing.

**Related Topics**

- Income approach: capitalization of earnings and discounted cash flow
- Discount rate development and volatility estimation
- Discounts and premiums for marketability, minority interest, and control
- Valuation of intangible assets and intellectual property
- Probability-weighted expected return method and scenario analysis
- Monte Carlo simulation in valuation
- Valuation of contingent consideration and earnouts
- Section 409A valuations and ASC 718 equity compensation
- Venture capital method and financing round analysis
- Profits interests and partnership distribution waterfalls
- Statutory fair value in appraisal and oppression cases
- Expert report preparation and admissibility standards
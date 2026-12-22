## Classification Shifting and Income Smoothing


### Overview and Definition

**Classification shifting** is the deliberate misclassification of items within the income statement so that "core" or "recurring" earnings appear higher, without changing bottom-line net income. Typical examples are placing ordinary operating expenses (cost of goods sold or SG&A) into line items labeled "special," "unusual," "restructuring," or "non-recurring," or pushing items into discontinued operations. Net income, accruals, and operating cash flow are unchanged, so the manipulation is invisible to tests built on total accruals.

**Income smoothing** is the use of discretion over accounting choices, estimates, or real activities to reduce the variability of reported earnings relative to the underlying economic variability. It removes peaks and troughs so that the earnings series looks more stable and predictable than the cash-generating process behind it.

The two practices differ in what they alter:

| Dimension | Classification Shifting | Income Smoothing |
| --- | --- | --- |
| What changes | The line item in which an expense or revenue is reported | The timing and amount of earnings across periods |
| Net income effect | None | Yes, shifted between periods |
| Target metric | Core earnings, operating income, EBITDA, adjusted earnings | Earnings volatility, predictability |
| Cash flow effect | None | None for accrual smoothing, real for real smoothing |
| Reversal | None required, repeated each period | Accruals reverse over time |
| Typical venues | Special items, restructuring, discontinued operations, non-GAAP reconciliations, segment reporting | Reserves, allowances, estimates, derivative and hedge timing, real activities |
| Main detection approach | Core earnings expectation models, special items analysis | Volatility ratios, accrual-cash flow correlation, reserve analysis |

**Key Points**

- Both practices target how earnings are perceived. Investors and lenders value persistent, predictable earnings, so managers have incentives to raise apparent persistence (classification shifting) and to lower apparent risk (smoothing).
- Classification shifting is hard to detect with accrual models because net income does not change. It requires analysis of the composition of the income statement.
- Smoothing can be benign if it reflects genuine information about future performance, a distinction central to the "informative versus opportunistic" debate in the literature.
- Both practices can be fully GAAP-compliant, aggressive within GAAP, or fraudulent, depending on whether the underlying classifications, estimates, and disclosures are supportable.
- Model-based indicators are screening tools that identify firm-years for follow-up, not proof of intent.

---

### Classification Shifting

#### Mechanics

Management classifies a portion of recurring operating expenses as non-recurring items. Analysts and valuation models then discount those items as transitory, so the capitalized value of earnings rises.



```
Ordinary operating expense (proper classification)
  Dr  Selling, General and Administrative Expense      10,000,000
      Cr  Cash / Accounts Payable                                    10,000,000

Same cost presented as a special item (shifted classification)
  Dr  Restructuring and Other Special Charges           10,000,000
      Cr  Cash / Accounts Payable                                    10,000,000
```

Both entries produce identical net income. Only the reported subtotal (core operating income) differs.

#### Common Venues

| Venue | Shifting Mechanism | Signal |
| --- | --- | --- |
| Special items and unusual charges | Recurring costs labeled as unusual, one-time, or restructuring | Special items recurring every year, growing while core expenses fall |
| Discontinued operations | Operating losses moved out of continuing operations | Frequent disposals, losses in discontinued operations that look operating in nature |
| Cost of goods sold versus SG&A | Costs moved from COGS to SG&A or the reverse, to manage gross margin | Gross margin improving with unexplained SG&A shifts |
| Non-GAAP reconciliations | Add-backs for stock compensation, "one-time" costs, or recurring items | Growing gap between GAAP and adjusted earnings, repeating add-backs |
| Segment reporting | Corporate costs allocated away from favored segments | Segment margins diverging from consolidated trends |
| Interest, other income, and expense | Operating items reported in other income or expense, below operating income | Other income growing as core operating costs shrink |
| Gross versus net revenue | Presenting revenue gross as principal, or net as agent | Revenue growth with flat gross profit |
| Cash flow statement classification | Operating outflows shown as investing, or financing inflows as operating | CFO rising while investing outflows rise |

Cash flow statement classification is a related but distinct practice, since it shifts cash flows between operating and investing or financing categories and does not affect the income statement.

#### The McVay (2006) Core Earnings Model

McVay (2006) shows that managers can shift expenses into special items, and tests it by modeling expected core earnings. Core earnings are defined as:

$$CE_t = \frac{Sales_t - COGS_t - SGA_t}{Sales_t}$$

Core earnings (scaled by sales) are modeled as a function of lagged core earnings, current and lagged accruals, and sales growth:

$$CE_t = \gamma_0 + \gamma_1 CE_{t-1} + \gamma_2 ATO_t + \gamma_3 ACC_{t-1} + \gamma_4 ACC_t + \gamma_5 \%\Delta Sales_t + \varepsilon_t$$

where $ATO_t$ is asset turnover and $ACC$ is total accruals scaled by sales. The model's expected core earnings are $E[CE_t]$ and the **unexpected core earnings** are:

$$UE\_CE_t = CE_t - E[CE_t]$$

Classification shifting is tested with a regression of unexpected core earnings on special items ($SI_t$, scaled by sales and signed so that expenses are negative):

$$UE\_CE_t = \delta_0 + \delta_1 SI_t + \varepsilon_t$$

A positive and significant $\delta_1$ indicates that firms with larger (more negative) special items also report higher core earnings than the model expects, which is consistent with shifting. Studies commonly report that shifting is more pronounced when firms would otherwise just miss earnings benchmarks. Verify the exact specification and findings in the original paper before citing.

Subsequent work (Fan, Barua, Cready, and Thomas, 2010) re-specifies the test using changes in core earnings and notes concerns about measurement error in the expected core earnings estimate. Many studies therefore use more than one specification.

#### Non-GAAP Classification Shifting

Companies may also exclude recurring items from non-GAAP measures. SEC staff guidance (Regulation G, Item 10(e) of Regulation S-K, and Compliance and Disclosure Interpretations) restricts misleading adjustments such as excluding normal, recurring cash operating expenses, and requires equal or greater prominence for the most comparable GAAP measure. Confirm the current guidance, as interpretations are periodically updated.

<svg viewBox="0 0 780 330" xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="t7">
<title id="t7">Classification Shifting: Same Net Income, Different Core Earnings (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff"/>
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">Classification Shifting: Same Net Income, Different Core Earnings (svg_diagram)</text>

<text x="195" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Proper classification</text>

<rect x="40" y="80" width="310" height="34" fill="`#e8f1fb`" stroke="`#3b6ea5`"/>

<text x="50" y="102" font-family="Arial, sans-serif" font-size="12" fill="#222">Revenue</text>

<text x="340" y="102" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222">1,000</text>

<rect x="40" y="114" width="310" height="34" fill="`#ffffff`" stroke="#999"/>

<text x="50" y="136" font-family="Arial, sans-serif" font-size="12" fill="#222">COGS + SG&A (all recurring)</text>

<text x="340" y="136" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222">(800)</text>

<rect x="40" y="148" width="310" height="34" fill="`#e9f6ea`" stroke="`#3f8a45`"/>

<text x="50" y="170" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">Core operating income</text>

<text x="340" y="170" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">200</text>

<rect x="40" y="182" width="310" height="34" fill="`#ffffff`" stroke="#999"/>

<text x="50" y="204" font-family="Arial, sans-serif" font-size="12" fill="#222">Special items</text>

<text x="340" y="204" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222">(20)</text>

<rect x="40" y="216" width="310" height="34" fill="`#f1f1f1`" stroke="#666"/>

<text x="50" y="238" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">Pre-tax income</text>

<text x="340" y="238" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">180</text>

<text x="585" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#8a1f1f`">After shifting 30 into special items</text>

<rect x="430" y="80" width="310" height="34" fill="`#e8f1fb`" stroke="`#3b6ea5`"/>

<text x="440" y="102" font-family="Arial, sans-serif" font-size="12" fill="#222">Revenue</text>

<text x="730" y="102" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222">1,000</text>

<rect x="430" y="114" width="310" height="34" fill="`#ffffff`" stroke="#999"/>

<text x="440" y="136" font-family="Arial, sans-serif" font-size="12" fill="#222">COGS + SG&A (30 removed)</text>

<text x="730" y="136" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222">(770)</text>

<rect x="430" y="148" width="310" height="34" fill="`#fdeaea`" stroke="`#b33a3a`" stroke-width="2"/>

<text x="440" y="170" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#8a1f1f`">Core operating income</text>

<text x="730" y="170" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#8a1f1f`">230</text>

<rect x="430" y="182" width="310" height="34" fill="`#fdeaea`" stroke="`#b33a3a`"/>

<text x="440" y="204" font-family="Arial, sans-serif" font-size="12" fill="`#8a1f1f`">Special items (30 added)</text>

<text x="730" y="204" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#8a1f1f`">(50)</text>

<rect x="430" y="216" width="310" height="34" fill="`#f1f1f1`" stroke="#666"/>

<text x="440" y="238" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">Pre-tax income (unchanged)</text>

<text x="730" y="238" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">180</text>

<text x="390" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444">Core margin rises from 20.0% to 23.0% with no change in pre-tax income, accruals, or cash flow.</text>

<text x="390" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Amounts in millions of dollars (illustrative).</text>

</svg>

---

### Income Smoothing

#### Definition and Motivation

Smoothing reduces earnings volatility around a trend. Typical motivations include:

| Motivation | Rationale |
| --- | --- |
| Lower perceived risk | Stable earnings are associated with lower cost of capital and higher valuation multiples |
| Meeting expectations | Consistent growth supports a record of meeting or beating forecasts |
| Contracting | Bonus plans with thresholds and caps reward stable results |
| Debt covenants | Avoid periodic breaches caused by volatile earnings |
| Stakeholder relations | Customers, suppliers, regulators, and employees prefer stable counterparties |
| Regulatory capital | Banks and insurers manage reported earnings to smooth capital ratios |

#### Informative Versus Opportunistic Smoothing

| View | Argument | Evidence Pattern |
| --- | --- | --- |
| Informative | Managers use private information about persistent performance to filter transitory shocks, which makes earnings a better predictor of future cash flows | Smoothed earnings forecast future cash flows better |
| Opportunistic | Managers distort earnings to hide risk, obtain compensation, or mislead capital providers | Smoothing associated with weak governance, poor transparency, or later restatements |

Tucker and Zarowin (2006) report that smoothing firms' current stock returns contain more information about future earnings, which is consistent with the informative view. Leuz, Nanda, and Wysocki (2003) report that countries with weak investor protection show more smoothing, which is consistent with an opportunistic view. Verify these findings against the original papers before citing. The two views are not mutually exclusive, and the forensic question is whether the specific estimates and classifications are supportable.

#### Techniques

| Technique | Description | Direction in Good Years | Direction in Bad Years |
| --- | --- | --- | --- |
| Reserve management | Build allowances, warranty, and restructuring reserves | Increase reserves (lower income) | Release reserves (raise income) |
| Estimate timing | Useful lives, impairments, discount rates | Conservative | Aggressive |
| Revenue and expense timing | Cutoff judgments, deferred revenue, accrued expenses | Defer revenue | Accelerate revenue |
| Gains and losses on securities and assets | "Gains trading" of appreciated assets | Realize losses | Realize gains |
| Hedge and derivative accounting | Hedge effectiveness designation, timing of settlements | Defer gains | Recognize gains |
| Real activities | Spending, production, and pricing decisions | Higher discretionary spending | Cuts and discounts |
| Insurance reserve development | Reserve strengthening and release | Strengthen | Release |
| Bank loan loss provisioning | Provision for credit losses | Higher provisions | Lower provisions |

Bank loan loss provisions are a widely studied setting because they are a large and discretionary accrual in the earnings of financial institutions. Behavior depends on regulation and accounting standards (such as the shift to expected credit loss models), so confirm the current framework for any specific institution.

#### Measurement of Smoothing

**Volatility ratio.** Leuz, Nanda, and Wysocki (2003) compare the standard deviation of operating income to the standard deviation of operating cash flow, both scaled by lagged assets:

$$S_1 = \frac{\sigma(NI_t/A_{t-1})}{\sigma(CFO_t/A_{t-1})}$$

A lower $S_1$ means earnings are less volatile than cash flows, which is consistent with more smoothing.

**Accrual-cash flow correlation.** Managers who smooth tend to offset cash flow shocks with accruals, which creates a negative correlation between the change in accruals and the change in cash flow:

$$S_2 = \rho_{Spearman}\left(\Delta ACC_t, \Delta CFO_t\right)$$

A more negative $S_2$ is consistent with more smoothing. Variables are scaled by lagged assets and measured over a rolling window, often five to ten years.

**Eckel (1981) index.** Compares the coefficient of variation of income to that of sales:

$$CV_{\Delta I} = \frac{\sigma(\Delta I)}{\mu(\Delta I)}, \qquad CV_{\Delta S} = \frac{\sigma(\Delta S)}{\mu(\Delta S)}, \qquad \text{Eckel index} = \frac{CV_{\Delta I}}{CV_{\Delta S}}$$

An index below 1 suggests smoothing. This approach assumes that sales are not smoothed and that expenses are the smoothing vehicle, which is a limitation.

**Smoothing relative to a trend.** Some studies use the residual of earnings from a trend line, or the standard deviation of earnings divided by the standard deviation of a "pre-managed" earnings measure.

#### The Accrual Mapping View of Smoothing

Because accruals offset cash flow timing differences, normal accruals also dampen earnings volatility. Dechow (1994) shows that earnings are generally more informative than cash flow over short horizons because accruals alleviate timing and matching problems. Therefore a low earnings-to-cash-flow volatility ratio alone is not proof of manipulation. The tests above require comparison to industry-year norms and attention to the direction of reserve movements.

---

### Interaction Between Classification Shifting and Smoothing

Managers can combine both practices:

- **Smoothing within core earnings.** Reserves smooth net income, while special items are used to keep core earnings on a rising path.
- **Big bath and rebound.** Large "special charges" are recorded in a weak year, and reserve releases later flow into core earnings (see Worked Example 3).
- **Constraint substitution.** When accrual flexibility is limited, classification shifting costs less because it leaves net income and accruals unchanged. Research suggests that shifting increases when other tools are constrained, but confirm findings in the original studies.
- **Non-GAAP overlay.** Adjusted earnings presented to investors can show smooth growth while GAAP earnings are volatile.

```mermaid
flowchart TD
    A["Pre-managed earnings and core earnings versus targets"] --> B{"Net income shortfall or high volatility?"}
    B -- "Volatility or shortfall" --> C{"Accrual flexibility available? reserves, estimates"}
    C -- "Yes" --> D["Income smoothing via reserves and estimates"]
    C -- "No" --> E["Real activities or timing of gains and losses"]
    B -- "Net income acceptable, core earnings weak" --> F["Classification shifting into special items and non-GAAP add-backs"]
    D --> G{"Core earnings still below target?"}
    E --> G
    G -- "Yes" --> F
    G -- "No" --> H["Report smoothed earnings"]
    F --> H
    H --> I["Forensic traces: reserve roll-forwards, special items, volatility ratios, GAAP versus non-GAAP gap"]
```

---

### Worked Example 1: Core Earnings Shifting Test

**Scenario:** A firm reports the following (millions of dollars). A cross-sectional industry-year core earnings model (McVay, 2006 specification) supplies the coefficients.

| Item | Amount |
| --- | --- |
| Sales, current year | $1,000 |
| Reported COGS | $560 |
| Reported SG&A | $210 |
| Special items (expense), reported | $50 |
| Core earnings, reported | $230 |
| Expected core earnings margin from the model | 20.0% |
| Industry-year standard deviation of unexpected core earnings margin | 0.020 |
| Prior-year special items (expense) | $12 |
| Industry-median special items scaled by sales | 1.0% |

**Step 1: Compute reported core earnings margin.**

$$CE = \frac{1{,}000 - 560 - 210}{1{,}000} = \frac{230}{1{,}000} = 0.230$$

**Step 2: Compute unexpected core earnings.**

$$UE\_CE = 0.230 - 0.200 = 0.030$$

**Step 3: Compute scaled special items.**

$$SI = \frac{-50}{1{,}000} = -0.050$$

**Step 4: Standardize and compare special items with the industry.**

$$z_{UE} = \frac{0.030}{0.020} = 1.50$$

Special items are 5.0% of sales, five times the industry median of 1.0%, and more than four times the prior-year level of $12 million (1.2% of sales, assuming comparable sales).

**Step 5: Estimate the potential effect of reclassification.** If $x$ of the special items were recurring costs that were shifted out of operating expenses, restated core earnings margin would fall by $x/1{,}000$. Under the illustrative assumption that the excess of special items over a normal level of $10 million (1.0% of sales) is recurring:

$$x = 50 - 10 = 40, \qquad CE_{adjusted} = \frac{230 - 40}{1{,}000} = 0.190$$

**Output**

| Measure | Value | Reading |
| --- | --- | --- |
| Reported core margin | 23.0% | Above model expectation |
| Unexpected core earnings | +3.0 points ($z = 1.50$) | Elevated relative to peers |
| Special items | 5.0% of sales | Five times the industry median |
| Adjusted core margin under the assumption | 19.0% | Below the 20.0% expected |

The negative special items together with positive unexpected core earnings is the pattern predicted by classification shifting, and the sign of the adjusted margin relative to expectation shows how much depends on the $40 million assumption. The result does not prove shifting. Genuine restructuring, plant closure, or litigation settlement can produce a large special item and a core earnings beat in the same year. The next steps are to read the nature of each special item, test whether similar items recurred in prior years, and compare the classification with the treatment of similar costs in earlier periods and by peers.

---

### Worked Example 2: Smoothing Metrics

**Scenario:** A firm reports five years of earnings and operating cash flow (millions of dollars). Both are scaled by lagged assets of $1,000 in each year for simplicity.

| Year | Net Income | CFO | Accruals ($NI - CFO$) |
| --- | --- | --- | --- |
| 1 | 100 | 60 | 40 |
| 2 | 104 | 130 | -26 |
| 3 | 107 | 70 | 37 |
| 4 | 110 | 150 | -40 |
| 5 | 112 | 80 | 32 |

**Step 1: Volatility ratio.** Using sample standard deviations:

| Series | Mean | Sample Std. Dev. |
| --- | --- | --- |
| NI | 106.6 | 4.45 |
| CFO | 98.0 | 37.5 |

$$S_1 = \frac{4.45}{37.5} = 0.119$$

**Step 2: Changes in accruals and cash flow.**

| Year | $\Delta ACC$ | $\Delta CFO$ |
| --- | --- | --- |
| 2 | -66 | +70 |
| 3 | +63 | -60 |
| 4 | -77 | +80 |
| 5 | +72 | -70 |

Every increase in cash flow is offset by a decrease in accruals of nearly equal size, so the correlation is close to -1. With four observations the Spearman rank correlation is:

$$S_2 = -1.0$$

**Output**

| Metric | Value | Reading |
| --- | --- | --- |
| $S_1$ | 0.119 | Earnings are about 12% as volatile as operating cash flow |
| $S_2$ | -1.0 (n = 4, illustrative) | Accruals almost perfectly offset cash flow swings |
| Year-over-year NI change | +4, +3, +3, +2 | Smooth, steady growth |

The pattern is consistent with smoothing, and the sample is too small for statistical inference. The next step is to determine which accounts carry the accruals (reserves, deferred revenue, receivables, accrued expenses) and test whether they track business activity. Seasonal or contract-based businesses can display similar patterns for legitimate reasons, so comparison with industry-year distributions is essential.

---

### Worked Example 3: Big Bath Followed by Core Earnings Rebound

**Scenario (stylized, millions of dollars):** A new CEO takes over in Year 1. Underlying earnings before any special items or reserve activity are shown below. In Year 1, a restructuring reserve of 60 is recorded when expected costs are 30 (incurred in Year 2). The excess is released into income over Years 2 and 3, and the release is reported inside core operating expenses as a reduction in SG&A.

| Year | Underlying Pre-tax Income | Special Items (Reserve Charge) | Reserve Release in SG&A | Reported Pre-tax Income | Reported Core Income |
| --- | --- | --- | --- | --- | --- |
| 1 | 80 | −60 | 0 | 20 | 80 |
| 2 | 85 | 0 | +15 | 100 | 100 |
| 3 | 90 | 0 | +15 | 105 | 105 |
| Total | 255 | −60 | +30 | 225 | 285 |

The total effect on three-year pre-tax income is −30, because the 60 charge is partly reversed (30 of the original charge is the true cost, and 30 is released). The earnings path comparison is:

| Year | Underlying | Reported | Difference |
| --- | --- | --- | --- |
| 1 | 80 | 20 | −60 |
| 2 | 85 | 100 | +15 |
| 3 | 90 | 105 | +15 |

Note: the underlying figures above are before the genuine restructuring costs of 30, so economic income after the genuine cost is 225 over three years, matching the reported total.

**Forensic observations**

- Year 1 core income of 80 is untouched by the charge, because the charge sits in special items.
- Core income in Years 2 and 3 is lifted by releases booked in SG&A. Core growth of 25% in Year 2 is a product of releases, which a reserve roll-forward would show directly.
- Utilization (30) was half of the provision (60), and the remainder was released rather than spent.
- The sequence combines classification shifting (charge outside core), smoothing and bath mechanics (reserve release), and a management transition.
- Accounting standards for exit costs (ASC 420, IAS 37) restrict liability recognition, so the opportunity usually arises through estimates of costs and termination amounts. Confirm the current guidance for a specific fact pattern.

---

### Worked Example 4: Non-GAAP Add-Back Creep

**Scenario:** A company reports GAAP net income and adjusted (non-GAAP) net income over four years (millions of dollars).

| Year | GAAP Net Income | "One-Time" Add-Backs | Adjusted Net Income | Add-Backs as % of GAAP NI |
| --- | --- | --- | --- | --- |
| 1 | 100 | 8 | 108 | 8.0% |
| 2 | 90 | 20 | 110 | 22.2% |
| 3 | 80 | 35 | 115 | 43.8% |
| 4 | 70 | 55 | 125 | 78.6% |

Adjusted earnings grow smoothly at roughly 4% to 9% per year (from 108 to 125), while GAAP earnings decline 10% to 13% per year.

**Output**

| Metric | Value | Reading |
| --- | --- | --- |
| Add-backs, Year 1 to Year 4 | 8 to 55 | Items called "one-time" recur and grow |
| GAAP-to-adjusted gap, Year 4 | 55 (78.6% of GAAP NI) | Adjusted measure diverges from GAAP |
| Adjusted growth versus GAAP growth | Positive versus negative | Direction reversed by add-backs |

A recurring "one-time" add-back in every period is inconsistent with non-recurring status. Reviewers should test whether the items are recurring, whether they are normal cash operating costs, and whether disclosure satisfies SEC non-GAAP requirements, including equal-or-greater prominence for GAAP measures and consistent treatment across periods.

---

### Case Studies

Summaries rely on public regulatory and court records and are approximate. Confirm details against primary SEC and court documents before relying on them in a report.

**WorldCom (2001-2002)**

- Line costs (fees paid for access to other carriers' networks) were reclassified from operating expense to capital assets, which raised operating income and EBITDA. This is a classification shift between the income statement and balance sheet and also affected operating cash flow classification.
- Reserve releases were also used to reduce line cost expense in earlier periods.
- Lessons: classification shifts that move costs to the balance sheet raise earnings, and not only core earnings. Capital expenditure growth unsupported by network activity was the signal.

**Xerox (1997-2000)**

- The SEC alleged that Xerox used "accounting actions" to accelerate revenue recognition on equipment leases and to release reserves, which helped meet earnings targets and presented steadier results.
- The company restated its results and agreed to a then-record civil penalty.
- Lessons: sustained reserve activity combined with revenue allocation choices generated an apparently smooth earnings path.

**General Electric (SEC action 2009, related smoothing allegations)**

- The SEC alleged that GE used improper hedge accounting for interest rate swaps and sales accounting for locomotive sales, which helped it present results meeting earnings targets. The company settled in 2009 without admitting or denying the allegations.
- Lessons: derivative designation, sale timing, and hedge documentation can be used to adjust earnings and reduce volatility.

**Fannie Mae and Freddie Mac (2000s)**

- Regulators and the SEC alleged that both firms used discretion in derivative and amortization accounting to present smooth earnings growth. Fannie Mae's restatement and Freddie Mac's restatement involved billions of dollars, with settlements in 2003 to 2006.
- Lessons: financial institutions have large accounting discretion, and smoothing can persist across many years before revelation.

**Key Points**

- In each case, the manipulation produced a more stable or higher-quality-looking earnings series. Detection relied on disclosures, reserve roll-forwards, and independent investigation.
- Classification shifts did not need to change net income to mislead investors about the persistent profitability of the business.

---

### Research Evidence

Summaries of widely cited findings. Verify each against the original paper before citing.

| Study | Setting | Reported Finding |
| --- | --- | --- |
| Eckel (1981) | Smoothing index | Introduced the coefficient-of-variation approach to identifying smoothers |
| Dechow (1994) | Earnings versus cash flow | Accruals improve the ability of earnings to measure performance over short horizons |
| Barth, Elliott, and Finn (1999) | Increasing earnings patterns | Firms with consecutive earnings increases receive valuation premia |
| Leuz, Nanda, and Wysocki (2003) | International comparison | Smoothing is higher in countries with weaker investor protection |
| Burgstahler and Dichev (1997) | Earnings distributions | Fewer small losses and earnings decreases than expected, more small profits and increases |
| Tucker and Zarowin (2006) | Smoothing and informativeness | Returns of smoothers incorporate more information about future earnings |
| McVay (2006) | Classification shifting | Managers shift core expenses into special items to raise core earnings, with stronger effects near benchmarks |
| Fan, Barua, Cready, and Thomas (2010) | Classification shifting | Reports shifting using alternative specifications |
| Athanasakou, Strong, and Walker (2011) | UK core earnings | Reports shifting associated with meeting analyst forecast benchmarks |
| Alfonso, Cheng, and Pan (2015) | Classification shifting | Reports that shifting is tied to meeting benchmarks, and examines the role of corporate governance |
| Abernathy, Beyer, Masli, and Rapley (2014) | Classification shifting and constraints | Finds that shifting is associated with other earnings management tools |

---

### Standards and Regulatory Framework

| Source | Relevance |
| --- | --- |
| ASC 225-20 / IAS 1 | Presentation of unusual or infrequent items and extraordinary items (US GAAP eliminated extraordinary items in 2015) |
| ASC 205-20 / IFRS 5 | Discontinued operations presentation and criteria |
| ASC 420 / IAS 37 | Exit cost and provision recognition |
| ASC 280 / IFRS 8 | Segment reporting and allocation of costs |
| ASC 230 / IAS 7 | Cash flow statement classification |
| ASC 815 / IFRS 9 | Hedge accounting and effectiveness documentation |
| ASC 606 / IFRS 15 | Principal versus agent revenue presentation |
| SEC Regulation G and Item 10(e) of Regulation S-K | Non-GAAP financial measures: reconciliation, prominence, and misleading adjustments |
| SEC Non-GAAP Compliance and Disclosure Interpretations | Staff views on recurring items, individually tailored accounting principles, and prominence |
| SEC Staff Accounting Bulletin 99 | Qualitative materiality, including masking a trend and hitting targets |
| SEC Staff Accounting Bulletin 100 / SAB Topic 5.P | Restructuring and impairment charges and accrual of liabilities |
| SEC Regulation S-K Item 303 | MD&A disclosure of unusual or infrequent events and known trends |
| Sarbanes-Oxley Act section 401(b) | Directed the SEC to regulate pro forma financial information |
| Sarbanes-Oxley Act sections 302, 404, 906 | Certification and internal control over financial reporting |
| Exchange Act Rules 13b2-1 and 13b2-2 | Accuracy of books and records, and not misleading auditors |
| PCAOB AS 2501 / ISA 540 | Auditing accounting estimates and management bias |
| PCAOB AS 2401 / ISA 240 / AU-C 240 | Fraud risk and management override |

Paragraph-level requirements and staff interpretations are revised periodically, and standards vary by jurisdiction, so cite the current version in engagement documentation.

---

### Red Flags and Fraud Indicators

**Classification shifting indicators**

| Indicator | Rationale |
| --- | --- |
| Special or "unusual" items in most or all years | Items that recur are not non-recurring |
| Special items growing while operating expenses shrink as a share of sales | Shifting out of core costs |
| Core margin expanding while total margin is flat | Presentation effect |
| Nature of special items resembling ordinary operating costs (salaries, rent, marketing) | Misclassification |
| Restructuring charges with low utilization and later releases into core | Bath then boost |
| Frequent discontinued operations or repeated disposal programs | Losses moved from continuing operations |
| Growing GAAP to non-GAAP gap, with add-backs repeating | Recurring items excluded |
| Segment margin inconsistent with consolidated results or corporate cost allocations | Cost allocation shifting |
| Cash flow items such as capitalized costs or software development growing as CFO strengthens | Operating-to-investing classification |
| Changes in the line-item classification of costs without a stated reason or restatement of comparatives | Shifting between COGS and SG&A |

**Smoothing indicators**

- Earnings volatility far below cash flow volatility (low $S_1$) relative to industry-year norms.
- Strongly negative correlation between changes in accruals and changes in cash flow.
- Reserve balances rising in strong years and falling in weak years, with utilization out of line with provisions.
- Long streaks of steady earnings growth, or earnings that hit analyst targets by one cent or less.
- Gains on assets or securities realized in weak quarters, and losses in strong quarters.
- Earnings that become more volatile after a change in management, auditor, or accounting policy.

**Contextual indicators**

- Executive compensation with thresholds and caps near current results.
- Management narratives emphasizing adjusted or "core" measures over GAAP results.
- Pending equity offerings, covenant tests, or management transitions.
- Reluctance to provide detail on special items, reserves, or add-backs.
- Analyst forecast dispersion that is unusually low, suggesting management guidance on specific lines.

---

### Forensic Detection Methodology

#### Step 1: Assemble Data

- Obtain multi-year income statements with full line-item detail, footnotes on special items, restructuring, and discontinued operations, and non-GAAP reconciliations.
- Collect reserve roll-forwards, management's estimation memos, and prior-period classifications.
- Gather segment disclosures, earnings releases, call transcripts, analyst forecasts, and compensation plan terms.

#### Step 2: Screen with Models

- Estimate expected core earnings (McVay and related models) by industry-year, compute unexpected core earnings, and compare with scaled special items.
- Compute smoothing metrics ($S_1$, $S_2$, Eckel index) over rolling windows and compare with industry-year distributions.
- Flag firm-years where unexpected core earnings are high, special items are large, and reported earnings are just above a benchmark.

#### Step 3: Composition Analysis

Review each income statement line over time as a percentage of sales:

$$\text{Line ratio}_{j,t} = \frac{\text{Line item } j_t}{Sales_t}$$

- Identify lines that fall while special items rise.
- Test the persistence of each special item: how often it recurs and how it relates to prior-year amounts.
- Compare line-item classification with peers' treatment of similar costs.

#### Step 4: Account-Level Drill-Down

| Area | Procedures |
| --- | --- |
| Special items | Obtain the detail by type, vendor, and cost center, and test whether items are incremental to normal operations |
| Restructuring reserves | Roll forward $R_{end} = R_{beg} + P - U - Rel$ and compute utilization and release ratios |
| Discontinued operations | Review whether the criteria for discontinued classification were met and whether losses are operating in nature |
| Non-GAAP add-backs | Test recurrence, nature, and consistency across periods |
| Hedge accounting | Review documentation, effectiveness testing, and timing of designation and de-designation |
| Smoothing reserves | Compare allowances, warranty, and other reserves with drivers (aging, claims, sales) and look-back outcomes |
| Segment allocations | Review allocation keys and changes in corporate cost allocations |

#### Step 5: Corroborate with Independent Evidence

| Area | Corroboration |
| --- | --- |
| Special charges | Board approvals, restructuring plans, severance schedules, vendor invoices |
| Recurring costs in special items | General ledger coding history, budget versus actual, accounting policy documents |
| Reserves | Aging, claims history, legal letters, actuarial reports |
| Non-GAAP | Earnings release drafts, disclosure committee minutes, SEC comment letters |
| Management communications | Email and messaging referring to "core earnings," "targets," or reclassification decisions |

#### Step 6: Assess Intent, Substance, and Disclosure

- Determine whether classifications are consistent with the accounting standards and the company's stated policies.
- Evaluate whether disclosures explain the nature and recurrence of special items.
- Examine whether coding decisions were made by authorized personnel and who requested them.

#### SQL Example: Special Items and Smoothing Screens

Dialect functions vary, and table and column names are illustrative. Standard deviation functions are named `STDDEV_SAMP` in some databases and `STDEV` in others.

```sql
WITH base AS (
    SELECT
        company_id,
        fiscal_year,
        sales,
        cogs,
        sga,
        special_items,           -- positive number = expense
        net_income,
        operating_cash_flow,
        total_assets,
        LAG(total_assets)  OVER (PARTITION BY company_id ORDER BY fiscal_year) AS assets_lag,
        LAG(special_items) OVER (PARTITION BY company_id ORDER BY fiscal_year) AS si_lag,
        LAG(sga * 1.0 / NULLIF(sales, 0))
                           OVER (PARTITION BY company_id ORDER BY fiscal_year) AS sga_ratio_lag
    FROM financials
),
m AS (
    SELECT
        company_id,
        fiscal_year,
        (sales - cogs - sga) * 1.0 / NULLIF(sales, 0)        AS core_margin,
        special_items * 1.0 / NULLIF(sales, 0)               AS si_ratio,
        sga * 1.0 / NULLIF(sales, 0)                         AS sga_ratio,
        sga_ratio_lag,
        si_lag,
        special_items,
        net_income  * 1.0 / NULLIF(assets_lag, 0)            AS ni_scaled,
        operating_cash_flow * 1.0 / NULLIF(assets_lag, 0)    AS cfo_scaled
    FROM base
    WHERE assets_lag IS NOT NULL
),
flags AS (
    SELECT
        m.*,
        CASE WHEN si_ratio > 0.03 THEN 1 ELSE 0 END                                   AS f_large_special,
        CASE WHEN special_items > 0 AND si_lag > 0 THEN 1 ELSE 0 END                  AS f_recurring_special,
        CASE WHEN sga_ratio < sga_ratio_lag AND special_items > COALESCE(si_lag, 0)
             THEN 1 ELSE 0 END                                                        AS f_sga_down_special_up
    FROM m
)
SELECT
    company_id,
    fiscal_year,
    core_margin,
    si_ratio,
    f_large_special,
    f_recurring_special,
    f_sga_down_special_up,
    f_large_special + f_recurring_special + f_sga_down_special_up AS shift_score
FROM flags
ORDER BY shift_score DESC, si_ratio DESC, company_id, fiscal_year;

-- Smoothing screen over each company's full available history
-- (use a rolling window in a production setting)
SELECT
    company_id,
    STDDEV_SAMP(ni_scaled)  AS sd_ni,
    STDDEV_SAMP(cfo_scaled) AS sd_cfo,
    STDDEV_SAMP(ni_scaled) / NULLIF(STDDEV_SAMP(cfo_scaled), 0) AS s1_smoothing_ratio
FROM m
GROUP BY company_id
HAVING COUNT(*) >= 5
ORDER BY s1_smoothing_ratio ASC;
```

The thresholds (0.03 for special items) are illustrative and should be calibrated to the industry and the engagement.

#### Python Example: Core Earnings Model, Special Items Test, and Smoothing Metrics

```python
import numpy as np
import pandas as pd
import statsmodels.api as sm

# Expected columns (Compustat-style names; adapt to your data source):
# gvkey, fyear, sic, at, sale, cogs, xsga, spi, ib, oancf
df = pd.read_csv("financials.csv").sort_values(["gvkey", "fyear"]).reset_index(drop=True)

g = df.groupby("gvkey")
for col in ["at", "sale", "xsga", "cogs", "ib", "oancf"]:
    df[col + "_l1"] = g[col].shift(1)
df["fy_l1"] = g["fyear"].shift(1)
df["fy_l2"] = g["fyear"].shift(2)

ok = (df["fyear"] - df["fy_l1"] == 1) & (df["at_l1"] > 0) & (df["sale"] > 0) & (df["sale_l1"] > 0)
df = df[ok].copy()

# Core earnings margin
df["ce"] = (df["sale"] - df["cogs"] - df["xsga"]) / df["sale"]
df["ce_l1"] = (df["sale_l1"] - df["cogs_l1"] - df["xsga_l1"]) / df["sale_l1"]

# Total accruals (cash flow approach) scaled by sales, current and lagged
df["acc"] = (df["ib"] - df["oancf"]) / df["sale"]
df["acc_l1"] = (df["ib_l1"] - df["oancf_l1"]) / df["sale_l1"]

# Asset turnover and sales growth
df["ato"] = df["sale"] / ((df["at"] + df["at_l1"]) / 2.0)
df["dsales"] = df["sale"] / df["sale_l1"] - 1.0

# Special items: Compustat SPI is negative for expenses. Flip the sign so expenses are
# negative as in the regression specification, then scale by sales.
df["si"] = df["spi"].fillna(0.0) / df["sale"]
df["sic2"] = (df["sic"] // 100).astype(int)

for c in ["ce", "ce_l1", "acc", "acc_l1", "ato", "dsales", "si"]:
    lo, hi = df[c].quantile([0.01, 0.99])
    df[c] = df[c].clip(lo, hi)

MIN_OBS = 30
X_COLS = ["ce_l1", "ato", "acc_l1", "acc", "dsales"]


def fit_core(grp: pd.DataFrame) -> pd.DataFrame:
    grp = grp.copy()
    if len(grp) < MIN_OBS:
        grp["ue_ce"] = np.nan
        return grp
    X = sm.add_constant(grp[X_COLS], has_constant="add")
    grp["ue_ce"] = sm.OLS(grp["ce"], X).fit().resid  # unexpected core earnings
    return grp


parts = [fit_core(grp) for _, grp in df.groupby(["sic2", "fyear"])]
df = pd.concat(parts).dropna(subset=["ue_ce"])

# Pooled shifting test: UE_CE on special items (a positive delta_1 is consistent with shifting)
test = sm.OLS(df["ue_ce"], sm.add_constant(df[["si"]])).fit(cov_type="HC1")
print(test.summary().tables[1])

# Firm-level smoothing metrics on rolling windows of at least 5 years
df["ni_s"] = df["ib"] / df["at_l1"]
df["cfo_s"] = df["oancf"] / df["at_l1"]
df["acc_s"] = df["ni_s"] - df["cfo_s"]


def smoothing(firm: pd.DataFrame) -> pd.Series:
    firm = firm.sort_values("fyear")
    if len(firm) < 6:
        return pd.Series({"s1": np.nan, "s2": np.nan})
    d_acc = firm["acc_s"].diff().dropna()
    d_cfo = firm["cfo_s"].diff().dropna()
    sd_cfo = firm["cfo_s"].std(ddof=1)
    return pd.Series({
        "s1": firm["ni_s"].std(ddof=1) / sd_cfo if sd_cfo > 0 else np.nan,
        "s2": d_acc.corr(d_cfo, method="spearman"),
    })


smooth = df.groupby("gvkey").apply(smoothing)
smooth["s1_pct_rank"] = smooth["s1"].rank(pct=True)
smooth["s2_pct_rank"] = smooth["s2"].rank(pct=True)
smooth["smoothing_score"] = (1 - smooth["s1_pct_rank"]) + (1 - smooth["s2_pct_rank"])
print(smooth.sort_values("smoothing_score", ascending=False).head(20))

# Shifting candidates: high unexpected core earnings with large special-item expenses
df["z_ue"] = df.groupby(["sic2", "fyear"])["ue_ce"].transform(lambda s: (s - s.mean()) / s.std(ddof=1))
cands = df[(df["z_ue"] > 1.5) & (df["si"] < -0.02)]
print(cands[["gvkey", "fyear", "ce", "ue_ce", "si", "z_ue"]].sort_values("z_ue", ascending=False).head(20))
```

**Output** (illustrative, hypothetical data)

| gvkey | fyear | ce | ue_ce | si | z_ue |
| --- | --- | --- | --- | --- | --- |
| 100231 | 2024 | 0.230 | 0.030 | -0.050 | 1.50 |
| 100877 | 2024 | 0.185 | 0.034 | -0.041 | 1.72 |
| 101442 | 2023 | 0.264 | 0.029 | -0.038 | 1.45 |

Pandas, statsmodels, and vendor field definitions vary by version and database, so validate the field mapping (for example, the sign convention of special items) and test the pipeline on a known sample before using the results. A flagged firm-year needs account-level follow-up, because genuine restructuring, acquisitions, and divestitures can produce the same pattern.

---

### Limitations of Detection Models

- **Measurement error in expected core earnings.** The McVay model's residual contains estimation noise, and results can be sensitive to specification (Fan et al., 2010).
- **Genuine non-recurring events.** Real restructurings and impairments are also negative special items, and can coincide with strong core results.
- **Database definitions.** Vendor files may already classify items as special or include them in SG&A, and definitions change over time, so line-item comparisons need verification against filings.
- **Smoothing versus economics.** Normal accruals dampen volatility, so low $S_1$ is consistent with benign accounting. Industries with long-term contracts, stable demand, or regulated pricing display low volatility legitimately.
- **Small samples.** Smoothing measures over five years rely on few observations, and rank correlations on four to nine points have low power. [Inference] Results are most useful as relative rankings within industry-year groups.
- **Intent.** A statistical outlier says nothing about motive. No single measure separates opportunistic from informative smoothing.

---

### Investigation and Evidence Handling

1. **Define the question.** Identify the periods, line items, and reported measures in scope, and whether the engagement concerns misreporting, disclosure, or compensation.
2. **Preserve evidence.** Secure general ledger coding history, account mapping tables, estimation workpapers, reserve schedules, non-GAAP reconciliations, and email and messaging data under counsel's direction and chain-of-custody procedures.
3. **Reconstruct the classification baseline.** Rebuild the income statement using consistent historical classification, and quantify the effect of each reclassification on core earnings, EBITDA, and adjusted measures.
4. **Trace the decision chain.** Determine who set the classification, who approved the special items, and what rationale was documented.
5. **Test accounting support.** Evaluate each special item and reserve against the applicable standard, including recognition criteria, measurement, and presentation.
6. **Compare with peers and prior periods.** Review whether similar costs were previously classified within operating expenses.
7. **Review disclosures and communications.** Evaluate MD&A, earnings releases, and call scripts for how special items, core earnings, and non-GAAP measures were presented.
8. **Interview in sequence.** Start with accounting staff who made the entries, then supervisors, then senior management, using open-ended questions about the rationale and the source of any targets.
9. **Assess materiality and intent.** Consider quantitative and qualitative factors, including the effect on benchmarks, compensation, and trend. Conclusions on intent belong to counsel and the trier of fact.
10. **Evaluate scope.** If one questionable classification is found, extend testing to other periods, segments, and measures.

---

### Preventive and Detective Controls

**Preventive**

- Written policies defining non-recurring, unusual, and special items, with criteria that must be met and documented before classification.
- Independent review and approval of special item designations, with audit committee notification for material items.
- A consistent chart of accounts and mapping, with change control and approval for any remapping.
- Governance of non-GAAP measures through a disclosure committee, with documented definitions applied consistently across periods.
- Compensation plans that rely on GAAP-based and multi-year measures and avoid sharp thresholds, with clawback provisions consistent with applicable recovery rules.

**Detective**

- Quarterly reserve roll-forwards, with utilization and release analysis and look-back reviews.
- Analytics on special items by type and recurrence, core margin trends, and the GAAP to non-GAAP gap.
- Peer benchmarking of line-item ratios and classification practices.
- Review of changes in classification, and of comparatives restated for presentation.
- Monitoring of volatility ratios and accrual-cash flow correlations against industry-year norms.
- A whistleblower channel to the audit committee that reaches finance and accounting staff.

**Governance**

- Audit committees should ask which items are excluded from adjusted measures, how often similar items recur, and how management's estimates have performed against outcomes.
- Auditors should consider classification and presentation assertions as well as measurement, including for special items and non-GAAP reconciliations in other information that accompanies the financial statements.

---

### Documentation and Reporting

A defensible work product should include:

- Scope, data sources, and reconciliation of the data to published financial statements and filings.
- Model specifications, industry-year samples, winsorization, thresholds, and the definition of core earnings used.
- Special item detail, reserve roll-forwards, and non-GAAP add-back schedules with recurrence analysis.
- Reconstructed income statements under consistent classification, with the effect on core earnings and key metrics by period.
- Smoothing metrics with the comparison population, and an assessment of whether patterns have an economic explanation.
- Limitations such as missing records, small samples, model uncertainty, and legitimate alternative explanations, with facts, inferences, and recommendations kept separate and uncertain statements labeled [Inference] or [Unverified].

**Conclusion**

Classification shifting and income smoothing both aim at how earnings are perceived. Shifting raises apparent core profitability by relabeling recurring costs as special, leaving net income, accruals, and cash flow unchanged. Smoothing reduces apparent volatility by moving earnings between periods through reserves, estimates, and real decisions. Effective forensic work pairs model-based screens (expected core earnings, special item tests, volatility and accrual-cash flow measures) with line-item composition analysis, reserve roll-forwards, non-GAAP reconciliation review, and corroboration from business records and communications. Because smoothing can be informative and special items can be genuine, the central judgment is whether each classification and estimate is supportable and consistently applied, and whether the pattern across periods points to deliberate misrepresentation. Conclusions on intent are left to counsel and the fact finder.

**Related Topics**

- Accrual-Based Earnings Management
- Real Activities Manipulation
- Cookie Jar Reserves and Big Bath Accounting
- Non-GAAP Reporting and Regulation G Compliance
- Benchmark Beating and Earnings Distribution Tests
- The Beneish M-Score
- Earnings Quality and Accrual Quality Metrics
- Restructuring Charges and Discontinued Operations Analysis
- Cash Flow Statement Classification Manipulation
- Hedge Accounting and Derivative Earnings Management
- Executive Compensation Incentives and Clawbacks
- Machine Learning Models for Fraud Prediction
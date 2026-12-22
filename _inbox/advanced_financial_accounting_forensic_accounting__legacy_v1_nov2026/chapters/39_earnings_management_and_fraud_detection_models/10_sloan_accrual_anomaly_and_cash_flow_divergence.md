## Sloan Accrual Anomaly and Cash Flow Divergence


### Overview

The **Sloan accrual anomaly** (Sloan, 1996, *The Accounting Review*, "Do Stock Prices Fully Reflect Information in Accruals and Cash Flows About Future Earnings?") is the empirical finding that firms with high **accruals** relative to cash flows tend to have lower subsequent earnings persistence and lower subsequent stock returns. Firms with low (or negative) accruals tend to show the reverse. Sloan interpreted the result as a pricing error: investors appear to "fixate" on headline earnings and underweight the lower persistence of the accrual component.

**Cash flow divergence** is the forensic counterpart. It is the observation that reported earnings and operating cash flow move apart, with earnings rising or staying strong while cash generation lags. A persistent gap is a classic red flag for aggressive revenue recognition, expense deferral, and outright fabrication, because cash is harder to manipulate than accruals.

**Key Points**

- Earnings decompose into **cash flow from operations (CFO)** and **accruals**. The accrual component is more subjective and, on average, less persistent than the cash component.
- Sloan reported that a hedge portfolio (long low-accrual firms, short high-accrual firms) earned abnormal returns of roughly 10% per year in his 1962-1991 sample. This figure is approximate and sample-specific.
- Later research found that the anomaly weakened or shrank in more recent periods, so its size and existence in a given market and period can vary.
- Richardson, Sloan, Soliman and Tuna (2005) broadened accruals to include noncurrent operating and financing accruals, giving **RSST accruals**.
- Cash flow divergence is a screening signal, not proof of misstatement. Legitimate growth, seasonality, working capital build-up, and capital-intensive investing also produce earnings-cash gaps.
- Many forensic screens (Beneish M-Score, Dechow F-Score, Jones-type models) include accrual terms, so this topic underpins several of them.

### Conceptual Foundations

#### Accrual Accounting and the Earnings Decomposition

Accrual accounting recognizes revenue when earned and expenses when incurred, regardless of cash timing. Reported earnings therefore differ from cash flow by accruals. Using the cash flow identity:

$$NI_t = CFO_t + ACC_t$$

where $NI_t$ is income before extraordinary items, $CFO_t$ is net operating cash flow, and $ACC_t$ is total accruals. Accruals include changes in receivables, inventory, payables and accrued liabilities, plus depreciation and amortization, deferred taxes, and asset write-downs.

#### Why Accruals Are Less Persistent

| Property | Cash Flow Component | Accrual Component |
| --- | --- | --- |
| Objectivity | Observable cash movements | Depends on estimates and judgments (bad debts, useful lives, reserves) |
| Susceptibility to manipulation | Lower | Higher |
| Timing reversal | Does not reverse mechanically | Tends to reverse as estimates are corrected and cash is collected or paid |
| Expected earnings persistence | Higher | Lower |
| Typical forensic concern | Misclassification between operating and investing or financing | Premature revenue, deferred expenses, reserve manipulation |

Accruals reverse because they merely shift earnings across periods. A receivable booked this year converts to cash (or a write-off) later. If the cash never arrives, the reversal arrives as a write-off.

#### The Mispricing Hypothesis (Sloan)

Sloan estimated the earnings persistence regression:

$$E_{t+1} = \gamma_0 + \gamma_1 ACC_t + \gamma_2 CFO_t + \nu_{t+1}$$

with earnings and components scaled by average total assets. The key finding was $\gamma_1 < \gamma_2$: a dollar of accruals predicts less future earnings than a dollar of cash flow. He then tested whether the market prices this difference using an abnormal-returns regression:

$$AR_{t+1} = \alpha_0 + \alpha_1 ACC_t + \alpha_2 CFO_t + \xi_{t+1}$$

An efficient market would price the components consistently with the persistence coefficients. Sloan found it behaved as if investors treated accruals and cash flows as equally persistent, overpricing high-accrual firms and underpricing low-accrual firms. The explanation is **earnings fixation**, a form of functional fixation on the headline number. [Inference] Alternative explanations include risk compensation, limits to arbitrage, and research design problems. These remain debated.

### Measuring Accruals

#### Balance Sheet Approach (Sloan 1996)

$$ACC_t = (\Delta CA_t - \Delta Cash_t) - (\Delta CL_t - \Delta STD_t - \Delta TP_t) - DEP_t$$

| Symbol | Meaning |
| --- | --- |
| $\Delta CA$ | Change in current assets |
| $\Delta Cash$ | Change in cash and short-term investments |
| $\Delta CL$ | Change in current liabilities |
| $\Delta STD$ | Change in debt in current liabilities |
| $\Delta TP$ | Change in income taxes payable |
| $DEP$ | Depreciation and amortization expense |

The scaled measure divides by average total assets:

$$SLOAN\_ACC_t = \frac{ACC_t}{(TA_t + TA_{t-1})/2}$$

#### Cash Flow Approach

$$ACC_t = NI_t - CFO_t$$

Hribar and Collins (2002, *Journal of Accounting Research*) showed that the balance sheet approach is contaminated by mergers, acquisitions, divestitures, discontinued operations, and foreign currency translation, which move balance sheet items without being accruals. They recommend the cash flow approach when cash flow statements are available (post-1987 in the U.S.).

#### RSST Comprehensive Accruals

RSST (Richardson, Sloan, Soliman and Tuna, 2005, *Journal of Accounting and Economics*) classify net operating assets into three groups and define accruals as their change:

- $WC = (\text{Current assets} - \text{Cash and short-term investments}) - (\text{Current liabilities} - \text{Debt in current liabilities})$
- $NCO = (\text{Total assets} - \text{Current assets} - \text{Investments and advances}) - (\text{Total liabilities} - \text{Current liabilities} - \text{Long-term debt})$
- $FIN = (\text{Short-term investments} + \text{Long-term investments}) - (\text{Long-term debt} + \text{Debt in current liabilities} + \text{Preferred stock})$

$$RSST\_ACC_t = \frac{\Delta WC_t + \Delta NCO_t + \Delta FIN_t}{\text{Average total assets}}$$

Measurement choice matters. RSST accruals are broader than Sloan accruals, so they capture capitalization, deferred charges, and financing-related accruals that Sloan's definition misses.

| Measure | Includes Noncurrent Items | Typical Use |
| --- | --- | --- |
| Sloan balance sheet accruals | No | Original anomaly tests, long history |
| Cash flow accruals ($NI - CFO$) | Yes, implicitly | Preferred post-1987, fewer M&A distortions |
| RSST accruals | Yes, explicit three-part split | Misstatement prediction, broader screens |

### Worked Example: Sloan Accrual Ratio

**Example**

Two hypothetical firms with identical reported earnings (amounts in $ millions):

| Item | Firm Alpha | Firm Beta |
| --- | --- | --- |
| Net income | 120 | 120 |
| Operating cash flow (CFO) | 40 | 115 |
| Opening total assets | 900 | 900 |
| Closing total assets | 1,100 | 1,000 |

Cash flow accruals:

- Alpha: $ACC = 120 - 40 = 80$
- Beta: $ACC = 120 - 115 = 5$

Average total assets: Alpha = 1,000; Beta = 950.

$$SLOAN\_ACC_{Alpha} = \frac{80}{1000} = 0.080$$



$$SLOAN\_ACC_{Beta} = \frac{5}{950} \approx 0.0053$$

**Output**

| Metric | Alpha | Beta |
| --- | --- | --- |
| Accrual ratio | 8.0% | 0.5% |
| Cash conversion (CFO / NI) | 33% | 96% |
| Signal | High accrual, weak cash backing | Earnings largely cash-backed |

**Interpretation**

Both firms report $120 million of earnings, but Alpha's earnings are 67\% non-cash. Under Sloan's findings, Alpha's earnings would be expected to be less persistent. Alpha warrants analysis of the specific balance sheet accounts behind the $80 million of accruals (receivables, inventory, capitalized costs, reserves). An 8% ratio does not prove manipulation because rapid legitimate growth can produce similar numbers.

### Earnings Persistence Estimation

#### Sensitivity Illustration

Suppose estimated persistence coefficients (assumed for illustration) are $\gamma_1 = 0.77$ for accruals and $\gamma_2 = 0.85$ for cash flow. Taking Alpha and Beta with scaled values $ACC/A$ and $CFO/A$:

| Firm | $ACC/A$ | $CFO/A$ | Predicted $E_{t+1}/A$ (with $\gamma_0 = 0$) |
| --- | --- | --- | --- |
| Alpha | 0.080 | 0.040 | $0.77(0.080) + 0.85(0.040) = 0.0956$ |
| Beta | 0.0053 | 0.1211 | $0.77(0.0053) + 0.85(0.1211) = 0.1070$ |

Although Alpha has a slightly higher current earnings ratio ($120/1000 = 0.120$ versus $120/950 = 0.1263$ for Beta, so actually lower than Beta), the cash-weighted persistence model predicts lower earnings next year for Alpha relative to its current level. The persistence differential grows as the mix shifts toward accruals. Coefficients here are illustrative. Published estimates vary by sample and period.

#### Hedge Portfolio Mechanics

1. At the end of each fiscal year (allowing for reporting lag), rank all firms into deciles by accrual ratio.
2. Go long the lowest-accrual decile and short the highest-accrual decile.
3. Hold for 12 months and measure size-adjusted or characteristic-adjusted returns.
4. Roll forward annually.

[Inference] Hedge returns are concentrated around subsequent earnings announcements in several studies, which is consistent with a correction of expectations. The size of the effect has shrunk in later samples, and transaction costs, short-sale constraints, and risk-factor adjustments materially affect implementable returns.

### Cash Flow Divergence

#### Definition and Variants

Cash flow divergence refers to a sustained gap between accrual-based earnings and cash flow from operations. Common forms:

| Indicator | Formula | Red-Flag Pattern |
| --- | --- | --- |
| Cash conversion ratio | $CFO / NI$ | Persistently below 1.0 and falling |
| Accrual ratio (scaled) | $(NI - CFO)/\text{Avg. Assets}$ | Elevated relative to industry peers |
| Divergence index | $\Delta NI\% - \Delta CFO\%$ | Earnings growth outpaces CFO growth over multiple periods |
| CFO-to-EBITDA | $CFO / EBITDA$ | Declining while EBITDA rises |
| Free cash flow gap | $(CFO - CapEx) / NI$ | Earnings positive while free cash flow is negative |
| DSO trend | $\text{Receivables}/\text{Revenue} \times 365$ | Rising without corresponding terms change |
| Net operating assets (NOA) growth | $NOA_t / Sales_t$ or $NOA/TA$ | Balance sheet bloat relative to sales |

Beneish M-Score components such as DSRI (days' sales in receivables index) and TATA (total accruals to total assets) formalize several of these.

#### Causes of Divergence

| Cause | Benign or Suspicious |
| --- | --- |
| Rapid growth requiring receivables and inventory build-up | Often benign, requires verification |
| Seasonal timing differences | Benign if consistent year over year |
| Changes in credit terms | Benign if disclosed and supported |
| Long-term contract accounting with unbilled revenue | Potentially benign, but a frequent area of aggressive estimation |
| Premature or fictitious revenue recognition | Suspicious: receivables grow without collection |
| Capitalization of operating costs | Suspicious: expenses leave the income statement, cash outflow shifts to investing |
| Under-reserving (bad debts, warranties, obsolescence) | Suspicious: lowers expenses without cash effect |
| Inventory overstatement | Suspicious: reduces cost of goods sold with no cash effect |
| Classification shifting within the cash flow statement | Suspicious: CFO is inflated by moving outflows to investing or financing |

#### Cash Flow Statement Manipulation

Cash flow divergence in the *opposite* direction (CFO rising faster than earnings) can also be a flag. Known techniques include:

- Reclassifying operating outflows as investing (for example, capitalizing costs).
- Selling or factoring receivables to accelerate collections, which is financing in substance but can flatter CFO.
- Stretching payables at period-end to boost CFO temporarily.
- Classifying borrowings as operating inflows.
- Securitization or supply chain finance arrangements that move working capital items outside the reported operating cycle.

Therefore, forensic work should examine both the level of CFO and the quality of CFO.

### Forensic Case Illustrations

The following are widely documented cases. Descriptions are summarized from public enforcement records and commentary and may vary in detail by source.

| Case | Divergence Pattern | Manipulation Mechanism |
| --- | --- | --- |
| WorldCom (2001-2002) | Reported profits stable while the true cost base was higher | Capitalized roughly $3.8 billion of line costs as assets, moving them from operating expense to investing outflows; CFO appeared stronger than economic reality |
| Enron (late 1990s-2001) | Reported earnings and growth well above operating cash generation | Mark-to-market accounting and special-purpose entities produced non-cash earnings and moved debt off the balance sheet |
| Sunbeam (1996-1998) | Revenue and receivables rose together | Bill-and-hold sales and channel loading accelerated revenue ahead of cash |
| Healthsouth (1990s-2003) | Earnings overstated relative to cash | Inflated revenue and fixed assets by large amounts |

In each case, a screen that compared earnings with cash generation and decomposed accruals into specific accounts would have raised questions earlier. That is an observation about the pattern, not a guarantee that any model would have detected them in real time.

### Python Implementation

```python
import numpy as np
import pandas as pd

def accrual_metrics(df: pd.DataFrame) -> pd.DataFrame:
    """
    Expected columns (Compustat-style names; vendor mappings may vary):
    gvkey, fyear, sic2, at, act, che, lct, dlc, txp, dp,
    ib (income before extraordinary items), oancf (operating cash flow), sale, rect, invt, capx
    Assumes consecutive fiscal years per firm; verify gaps before use.
    """
    df = df.sort_values(["gvkey", "fyear"]).copy()
    g = df.groupby("gvkey")
    df["at_lag"] = g["at"].shift(1)
    df["avg_at"] = (df["at"] + df["at_lag"]) / 2

    for c in ["act", "che", "lct", "dlc", "txp", "rect", "invt"]:
        df["d_" + c] = df[c] - g[c].shift(1)

    # Accrual measures
    df["acc_bs"] = ((df["d_act"] - df["d_che"])
                    - (df["d_lct"] - df["d_dlc"] - df["d_txp"])
                    - df["dp"])
    df["acc_cf"] = df["ib"] - df["oancf"]

    df["sloan_bs"] = df["acc_bs"] / df["avg_at"]
    df["sloan_cf"] = df["acc_cf"] / df["avg_at"]

    # Divergence indicators
    df["cash_conv"] = df["oancf"] / df["ib"].replace(0, np.nan)
    df["fcf_ni"] = (df["oancf"] - df["capx"]) / df["ib"].replace(0, np.nan)
    df["dso"] = df["rect"] / df["sale"] * 365
    df["d_dso"] = df["dso"] - g["dso"].shift(1)
    g_ni = g["ib"].pct_change()
    g_cfo = g["oancf"].pct_change()
    df["divergence_idx"] = g_ni - g_cfo
    return df

def industry_relative_flags(df: pd.DataFrame, col="sloan_cf",
                            lo=0.10, hi=0.90) -> pd.DataFrame:
    """Rank within industry-year and flag extreme deciles."""
    df = df.copy()
    df["pct_rank"] = df.groupby(["sic2", "fyear"])[col].rank(pct=True)
    df["flag_high_acc"] = df["pct_rank"] >= hi
    df["flag_low_acc"] = df["pct_rank"] <= lo
    return df

def persistence_regression(df: pd.DataFrame):
    """Estimate E_{t+1}/A = g0 + g1*ACC + g2*CFO using pooled OLS."""
    d = df.copy()
    d["earn_next"] = d.groupby("gvkey")["ib"].shift(-1) / d["avg_at"]
    d["acc_s"] = d["acc_cf"] / d["avg_at"]
    d["cfo_s"] = d["oancf"] / d["avg_at"]
    d = d.dropna(subset=["earn_next", "acc_s", "cfo_s"])
    X = np.column_stack([np.ones(len(d)), d["acc_s"], d["cfo_s"]])
    beta, *_ = np.linalg.lstsq(X, d["earn_next"].to_numpy(), rcond=None)
    return {"gamma0": beta[0], "gamma1_acc": beta[1], "gamma2_cfo": beta[2]}

def hedge_returns(df: pd.DataFrame, ret_col="ret_next", acc_col="sloan_cf", n=10):
    """Form accrual decile portfolios each year and return a long-short series."""
    out = {}
    for yr, grp in df.dropna(subset=[acc_col, ret_col]).groupby("fyear"):
        grp = grp.copy()
        grp["dec"] = pd.qcut(grp[acc_col], n, labels=False, duplicates="drop")
        top = grp.loc[grp["dec"] == grp["dec"].max(), ret_col].mean()
        bot = grp.loc[grp["dec"] == grp["dec"].min(), ret_col].mean()
        out[yr] = bot - top   # long low accruals, short high accruals
    return pd.Series(out, name="hedge_return")
```

**Usage Notes**

- Compute `acc_cf` for post-1987 U.S. samples and `acc_bs` for older samples.
- `ret_next` should be a size-adjusted or characteristic-adjusted return measured after the earnings release date. Constructing it correctly is data-vendor dependent.
- Validate on a few firm-years by hand. Missing values, restatements, and definitional differences across data vendors can change the output.

### Forensic Screening Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Earnings versus cash flow divergence profile (svg_diagram)">
<title>Earnings vs Operating Cash Flow Divergence Profile (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Earnings vs Operating Cash Flow Divergence (svg_diagram)</text>
<line x1="70" y1="320" x2="590" y2="320" stroke="#444444" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="320" stroke="#444444" stroke-width="1.5" />
<text x="330" y="355" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Fiscal year (illustrative, hypothetical firm)</text>
<text x="22" y="190" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a" transform="rotate(-90 22 190)">Amount (index, Year 1 = 100)</text>
<text x="110" y="338" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Y1</text>
<text x="210" y="338" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Y2</text>
<text x="310" y="338" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Y3</text>
<text x="410" y="338" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Y4</text>
<text x="510" y="338" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Y5</text>
<polygon points="110,200 210,170 310,135 410,100 510,70 510,265 410,255 310,235 210,215 110,205" fill="#f6c6c0" fill-opacity="0.6" stroke="none" />
<polyline points="110,200 210,170 310,135 410,100 510,70" fill="none" stroke="#b03a2e" stroke-width="2.5" />
<polyline points="110,205 210,215 310,235 410,255 510,265" fill="none" stroke="#1f5f8b" stroke-width="2.5" />
<circle cx="110" cy="200" r="4" fill="#b03a2e" /><circle cx="210" cy="170" r="4" fill="#b03a2e" /><circle cx="310" cy="135" r="4" fill="#b03a2e" /><circle cx="410" cy="100" r="4" fill="#b03a2e" /><circle cx="510" cy="70" r="4" fill="#b03a2e" />
<circle cx="110" cy="205" r="4" fill="#1f5f8b" /><circle cx="210" cy="215" r="4" fill="#1f5f8b" /><circle cx="310" cy="235" r="4" fill="#1f5f8b" /><circle cx="410" cy="255" r="4" fill="#1f5f8b" /><circle cx="510" cy="265" r="4" fill="#1f5f8b" />
<text x="520" y="62" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#b03a2e">Reported earnings</text>
<text x="520" y="285" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f5f8b">Operating cash flow</text>
<text x="330" y="190" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Widening accrual gap</text>
<text x="330" y="208" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">(shaded region)</text>
</svg>

```mermaid
flowchart TD
    A["Collect 3 to 5 years of statements and cash flow data"] --> B["Compute accrual measures: Sloan, cash flow, RSST"]
    B --> C["Compute divergence indicators: CFO/NI, FCF/NI, DSO, NOA growth"]
    C --> D["Benchmark against industry-year peers"]
    D --> E{"Extreme accruals or persistent divergence?"}
    E -->|"No"| F["Routine analytical review"]
    E -->|"Yes"| G["Decompose accruals by account"]
    G --> H{"Primary driver"}
    H -->|"Receivables"| I["Cut-off tests, confirmations, subsequent collections"]
    H -->|"Inventory"| J["Count observation, NRV and obsolescence review"]
    H -->|"Capitalized costs or noncurrent accruals"| K["Capitalization policy and impairment review"]
    H -->|"Reserves or estimates"| L["Reserve roll-forward and historical accuracy tests"]
    H -->|"CFO classification"| M["Cash flow statement reclassification review"]
    I --> N["Recompute scores on adjusted figures"]
    J --> N
    K --> N
    L --> N
    M --> N
    N --> O["Document findings and escalate if warranted"]
```

#### Step-by-Step Application

1. **Gather data.** Collect at least three to five years of balance sheets, income statements, and cash flow statements, plus segment and footnote details.
2. **Compute multiple accrual measures.** Cash flow, balance sheet, and RSST versions can disagree, and disagreement itself is informative about M&A and classification issues.
3. **Benchmark.** Compare against the same industry and year, since accrual intensity differs by business model (for example, long-term contractors versus retailers).
4. **Test for trend and persistence.** A single high-accrual year is less informative than a multi-year divergence.
5. **Decompose by account.** Identify whether receivables, inventory, payables, deferred costs, or reserves drive the gap.
6. **Link to incentives.** Look for pressure (debt covenants, equity offerings, analyst targets, bonus thresholds).
7. **Design targeted procedures.** Select procedures that fit the driving account.
8. **Recompute on adjusted figures.** If adjustments move the accrual ratio back toward peers, this supports the diagnosis.

### Integrating With Other Models

| Model | Relationship to Accruals and Divergence |
| --- | --- |
| Beneish M-Score | TATA (total accruals to total assets) and DSRI (days' sales in receivables index) directly reflect accrual and receivable build-up |
| Dechow F-Score | RSST accruals, change in receivables, and change in inventory are model inputs |
| Jones and Modified Jones | Regress accruals on revenue and PP&E to isolate the discretionary residual |
| Dechow-Dichev | Measures how well accruals map into past, current, and future cash flows |
| Altman Z-Score | Provides a distress or incentive indicator alongside accrual-based symptoms |
| Benford's Law | Tests the digit distribution of underlying ledger and reporting values for anomalies |

### Limitations and Pitfalls

#### Research-Level Issues

- **Anomaly decay.** [Inference] Several studies report that abnormal returns to accrual strategies have declined in recent decades, possibly due to increased awareness, arbitrage capital, or changes in accounting and market structure. Exact figures vary by period and method.
- **Alternative explanations.** The Sloan result has been attributed to mispricing, risk, growth effects (Fairfield, Whisenant and Yohn, 2003, argue for a general growth-in-net-operating-assets effect), or measurement problems. The debate is not settled.
- **Measurement error.** Balance sheet accruals can be contaminated by non-accrual events (M&A, divestitures). Cash flow measures can be affected by classification choices.
- **Sample and market differences.** Results vary across countries, accounting regimes, and time periods.

#### Forensic Practice Issues

- **False positives.** Fast-growing firms, seasonal businesses, and firms with long-term contracts naturally carry high accruals.
- **False negatives.** Manipulation through real activities, classification shifting, or cash flow statement tactics may not show in a simple accrual ratio.
- **Circularity.** Fraudulent revenue inflates both earnings and receivables, but a skilled fraud that fabricates cash receipts (round-tripping) may keep the accrual ratio normal while the underlying cash is not genuine.
- **Industry structure.** Financial institutions and insurers have accrual structures that make standard measures unsuitable.
- **Data quality.** Restatements, vendor definitions, and reporting lags influence computed values.
- **Interpretation of cut-offs.** [Inference] Practitioner conventions such as top-decile flags or accrual ratios above a given percentage of assets are heuristics. No authoritative threshold exists.

### Practical Checklist

| Question | Evidence to Gather |
| --- | --- |
| Is earnings growth supported by cash? | CFO trend, cash conversion, free cash flow |
| Are receivables growing faster than revenue? | DSO, aging reports, credit terms, subsequent collections |
| Is inventory growing faster than cost of sales? | Days inventory, turnover, NRV reserves |
| Are capitalized costs rising unusually? | Capitalization policy, capex to depreciation, intangible additions |
| Have estimates changed? | Useful lives, bad-debt rates, warranty accruals, disclosure of estimate changes |
| Is CFO high for the wrong reasons? | Payables stretching, receivable factoring, classification changes |
| Do peers show the same pattern? | Industry-year percentile of accrual ratios |
| Are there incentives or pressures? | Covenants, compensation plans, financing events, analyst expectations |

**Conclusion**

The Sloan accrual anomaly shows that the composition of earnings matters: the cash component tends to be more persistent than the accrual component, and markets have at times priced them as if they were equally persistent. For forensic accountants, the practical value lies less in the trading anomaly and more in the diagnostic principle that earnings not backed by cash deserve scrutiny. Cash flow divergence, measured through accrual ratios, cash conversion, receivable and inventory trends, and RSST decomposition, provides a systematic starting point for locating aggressive or fraudulent accounting. Because legitimate factors also generate divergence, these indicators should be benchmarked against peers, traced to specific accounts, and corroborated with transaction-level testing before any conclusion is drawn.

**Related Topics**

- RSST accrual decomposition and net operating assets (NOA) growth
- Dechow-Dichev accrual quality model
- Jones and Modified Jones discretionary accrual models
- Beneish M-Score and the eight manipulation indices
- Dechow F-Score and Altman Z-Score
- Real activities earnings management (Roychowdhury)
- Cash flow statement manipulation and classification shifting
- Quality of earnings analysis and cash conversion cycle diagnostics
- Revenue recognition fraud schemes (channel stuffing, bill-and-hold, round-tripping)
- Fairfield-Whisenant-Yohn growth explanation of the accrual anomaly
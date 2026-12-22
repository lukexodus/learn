## Beneish M Score

### Overview and Purpose

The **Beneish M-Score** is a probit-based screening model that estimates the likelihood that a firm has manipulated its reported earnings upward. Messod Beneish published it in "The Detection of Earnings Manipulation" (*Financial Analysts Journal*, 1999). It combines eight financial-statement ratios, computed from two consecutive years of data, into a single score. Each ratio is designed to capture either a **footprint of manipulation** (distortions in the accounts) or a **predisposition to manipulate** (incentives and pressure).

Two terms matter for what follows:

- **Probit model:** a regression for a binary outcome (here, manipulator versus non-manipulator) in which the probability equals the standard normal cumulative distribution function, $\Phi$, evaluated at a linear index of explanatory variables.
- **AAER:** an SEC Accounting and Auditing Enforcement Release, which announces an enforcement action involving accounting or auditing violations. The original model was calibrated on firms named in such actions.

The M-score is a **risk-ranking tool**. A high score identifies a firm that deserves closer analysis and does not classify conduct as fraud. The SEC enforcement label used for calibration reflects only detected cases that the agency chose to pursue.

| Attribute | Description |
| --- | --- |
| Model type | Probit, weighted exogenous sample maximum likelihood (WESML) to correct for oversampling of manipulators |
| Inputs | Eight indices from financial statements for years $t$ and $t-1$ |
| Output | Score $M$, with implied probability $\Phi(M)$ |
| Target event | Earnings overstatement (GAAP violations) |
| Original sample | US firms, roughly 1982 to 1992, built from SEC enforcement actions and matched comparison firms [Unverified: confirm exact sample construction] |
| Typical users | Auditors, forensic accountants, equity analysts, short sellers, credit analysts, academic researchers |

### Model Specification

The eight-variable model is:

$$M = -4.84 + 0.920\,DSRI + 0.528\,GMI + 0.404\,AQI + 0.892\,SGI + 0.115\,DEPI - 0.172\,SGAI + 4.679\,TATA - 0.327\,LVGI$$

The implied probability of manipulation is:

$$P(\text{manipulator}) = \Phi(M) = \frac{1}{\sqrt{2\pi}}\int_{-\infty}^{M} e^{-u^{2}/2}\,du$$

Higher scores indicate greater estimated likelihood of manipulation. The coefficients above are the commonly cited values from the 1999 paper. Verify them against the original publication before relying on them in formal work.

| Variable | Coefficient | Intended Signal | Category |
| --- | --- | --- | --- |
| Intercept | −4.840 | Baseline | Not applicable |
| DSRI (Days Sales in Receivables Index) | 0.920 | Revenue inflation | Footprint |
| GMI (Gross Margin Index) | 0.528 | Deteriorating margins create pressure | Predisposition |
| AQI (Asset Quality Index) | 0.404 | Cost deferral or capitalization | Footprint |
| SGI (Sales Growth Index) | 0.892 | Growth pressure to sustain expectations | Predisposition |
| DEPI (Depreciation Index) | 0.115 | Slowing depreciation, income-increasing | Footprint |
| SGAI (SG&A Expense Index) | −0.172 | Operating efficiency change | Predisposition |
| TATA (Total Accruals to Total Assets) | 4.679 | Accrual-based earnings | Footprint |
| LVGI (Leverage Index) | −0.327 | Debt covenant pressure | Predisposition |

**Neutral baseline.** A firm whose seven indices all equal 1 (no change from the prior year) and whose $TATA = 0$ scores:

$$M_{neutral} = -4.84 + (0.920 + 0.528 + 0.404 + 0.892 + 0.115 - 0.172 - 0.327) = -4.84 + 2.360 = -2.48$$

This baseline sits below the commonly cited cutoff of $-1.78$, so a firm needs a net contribution of $+0.70$ from deviations in the indices before it is flagged.

### Variable Definitions

Notation: $REC$ is net receivables, $SALES$ is net sales, $COGS$ is cost of goods sold, $CA$ is current assets, $PPE$ is net property, plant, and equipment, $TA$ is total assets, $DEP$ is depreciation expense, $SGA$ is selling, general, and administrative expense, $CL$ is current liabilities, and $LTD$ is long-term debt.

$$DSRI_t = \frac{REC_t / SALES_t}{REC_{t-1} / SALES_{t-1}}$$



$$GMI_t = \frac{(SALES_{t-1} - COGS_{t-1}) / SALES_{t-1}}{(SALES_t - COGS_t) / SALES_t}$$



$$AQI_t = \frac{1 - (CA_t + PPE_t)/TA_t}{1 - (CA_{t-1} + PPE_{t-1})/TA_{t-1}}$$



$$SGI_t = \frac{SALES_t}{SALES_{t-1}}$$



$$DEPI_t = \frac{DEP_{t-1} / (DEP_{t-1} + PPE_{t-1})}{DEP_t / (DEP_t + PPE_t)}$$



$$SGAI_t = \frac{SGA_t / SALES_t}{SGA_{t-1} / SALES_{t-1}}$$



$$LVGI_t = \frac{(CL_t + LTD_t)/TA_t}{(CL_{t-1} + LTD_{t-1})/TA_{t-1}}$$



$$TATA_t = \frac{\Delta CA_t - \Delta CASH_t - \Delta CL_t - \Delta CURLTD_t - \Delta TAXPAY_t - DEP_t}{TA_t}$$

Here $CURLTD$ is the current maturities of long-term debt and $TAXPAY$ is income taxes payable. A common cash-flow-based alternative, convenient when statements are available, is:

$$TATA_t = \frac{NI^{cont}_t - CFO_t}{TA_t}$$

where $NI^{cont}$ is income from continuing operations and $CFO$ is cash flow from operations.

| Index | Economic Rationale | Manipulation Scenario | Value Suggesting Concern |
| --- | --- | --- | --- |
| DSRI | Receivables growing faster than sales may reflect revenue recognized without collectible consideration | Fictitious sales, channel stuffing, premature recognition, lenient credit terms | Well above 1 |
| GMI | A shrinking gross margin signals weakening prospects and an incentive to manage | Margin pressure motivates upward earnings adjustments | Above 1 |
| AQI | A rising share of "soft" non-current assets other than PP&E suggests deferred or capitalized costs | Capitalizing operating expenses, deferred charges | Above 1 |
| SGI | High growth builds pressure to sustain results, and growth also raises the risk of control and cutoff problems | Maintaining a growth streak | Above 1 (a pressure variable, not evidence by itself) |
| DEPI | A falling depreciation rate raises income | Longer useful lives, higher salvage values | Above 1 |
| SGAI | A rising SG&A-to-sales ratio is read as an adverse efficiency signal | Pressure variable | Estimated coefficient is negative [see limitations] |
| LVGI | Rising leverage raises covenant-driven incentives | Avoiding covenant violations | Estimated coefficient is negative [see limitations] |
| TATA | Higher accruals relative to cash earnings indicate lower earnings quality | Broad accrual-based manipulation | Larger positive values |

**Why SGAI and LVGI carry negative coefficients.** Beneish's hypothesized sign for both was positive, but the estimated coefficients are negative and are reported as statistically weak [Unverified: confirm significance levels in the original table]. A plausible explanation is that firms facing rising leverage or SG&A pressure may be less able to manipulate, or that the variables proxy other effects [Inference]. Users should avoid reading a low SGAI or LVGI as a sign of safety.

### Computing the Components

#### Data Mapping

The table gives a typical Compustat mapping. Verify item definitions and availability for the data vendor and period in use.

| Symbol | Typical Compustat Item |
| --- | --- |
| $REC$ | Receivables, total (RECT) |
| $SALES$ | Net sales or revenue (SALE or REVT) |
| $COGS$ | Cost of goods sold (COGS) |
| $CA$ | Current assets, total (ACT) |
| $PPE$ | Net PP&E (PPENT) |
| $TA$ | Total assets (AT) |
| $DEP$ | Depreciation and amortization (DP) |
| $SGA$ | SG&A expense (XSGA) |
| $CL$ | Current liabilities, total (LCT) |
| $LTD$ | Long-term debt, total (DLTT) |
| $CASH$ | Cash and short-term investments (CHE) |
| $CURLTD$ | Debt in current liabilities (DLC) |
| $TAXPAY$ | Income taxes payable (TXP) |

#### Practical Rules

- **Two consecutive periods.** Each index is a year-over-year ratio, so the first firm-year in a panel cannot be scored.
- **Winsorize inputs.** Beneish's approach winsorized variables to limit the influence of outliers. Winsorizing at the 1st and 99th percentiles of the cross-section is a common convention [Unverified: confirm details of the original procedure].
- **Denominator checks.** Zero or negative gross margins, zero sales, or missing depreciation make the indices undefined, so flag these rather than imputing silently.
- **Quarterly data.** Compare the same quarter of the prior year to remove seasonality. The model was estimated on annual data, so quarterly use is an adaptation.
- **Accrual method.** The balance-sheet method for $TATA$ is distorted by acquisitions, divestitures, and foreign currency effects because acquired working capital is counted as accruals. The cash-flow method avoids this distortion when cash flow statements are reliable.
- **Standards changes.** The adoption of lease accounting standards (ASC 842, IFRS 16) changes PP&E, total assets, and leverage ratios for reasons unrelated to manipulation. Revenue recognition standards (ASC 606, IFRS 15) can shift balances between receivables and contract assets.
- **Industry scope.** The model assumes the ratios mean the same thing across firms. Banks, insurers, and other financial companies lack meaningful receivables, COGS, and current-asset classifications, so the model should not be applied to them without re-estimation.

### Interpreting the Score

#### Cutoffs

| Cutoff $M$ | Implied $\Phi(M)$ | Use |
| --- | --- | --- |
| −1.78 | About 3.75% | Commonly cited threshold from the 1999 paper, tied to an assumed cost ratio of 20:1 between missing a manipulator and flagging a clean firm |
| −2.22 | About 1.3% | Stricter threshold cited in later studies for higher assumed cost ratios [Unverified: confirm source and cost ratio] |
| −2.48 | About 0.66% | Neutral baseline when all indices equal 1 and $TATA = 0$ |

Cutoffs depend on assumptions about the relative costs of two errors. A **Type I error** here means failing to flag a manipulator, and a **Type II error** means flagging a clean firm. An investigator with high tolerance for false alarms (for example, a short seller screening a large universe) might choose a lower cutoff than an auditor allocating limited testing resources.

#### Base-Rate Effect

Because manipulation is rare, even a model with good discrimination produces mostly false positives. With sensitivity $S$, false-positive rate $FPR$, and prior manipulation rate $\pi$, the probability that a flagged firm is a manipulator is:

$$PPV = \frac{S\,\pi}{S\,\pi + FPR\,(1-\pi)}$$

Using illustrative inputs of $S = 0.76$ and $FPR = 0.175$, in line with out-of-sample figures often attributed to the original paper [Unverified: confirm against the paper]:

| Assumed Base Rate $\pi$ | $PPV$ |
| --- | --- |
| 0.5% | About 2.1% |
| 1% | About 4.2% |
| 5% | About 18.6% |

A flag therefore raises the manipulation probability several-fold relative to the prior but still leaves most flagged firms clean in a broad population. The M-score works best as one input among several in a targeted review.

#### Single-Driver Headroom

Because the neutral baseline is $-2.48$, a deviation of $0.70$ in the weighted sum is needed to reach $-1.78$. The values below show how far one index would need to move, with all others held neutral, to reach the threshold on its own.

| Index | Value Needed to Cross $-1.78$ Alone |
| --- | --- |
| DSRI | About 1.761 |
| GMI | About 2.326 |
| AQI | About 2.733 |
| SGI | About 1.785 |
| DEPI | About 7.087 |
| TATA | About 0.150 |
| SGAI, LVGI | Not attainable (the required index would be negative) |

In practice, flags arise when several indices deviate moderately at the same time, and $TATA$, $SGI$, and $DSRI$ are the usual dominant contributors.

### Worked Example: Ridgeway Components

This is a hypothetical manufacturer, with figures in USD millions.

| Item | FY2024 ($t-1$) | FY2025 ($t$) |
| --- | --- | --- |
| Net sales | 1,000 | 1,300 |
| Cost of goods sold | 600 | 800 |
| Receivables | 150 | 260 |
| Current assets | 450 | 600 |
| Net PP&E | 400 | 420 |
| Total assets | 1,000 | 1,300 |
| Depreciation | 50 | 48 |
| SG&A | 150 | 190 |
| Current liabilities | 200 | 230 |
| Long-term debt | 250 | 400 |
| Cash | 100 | 90 |
| Current maturities of LTD | 20 | 20 |
| Income taxes payable | 10 | 14 |

**Index computations:**

- $DSRI = (260/1300) / (150/1000) = 0.2000 / 0.1500 = 1.3333$
- $GMI = (400/1000) / (500/1300) = 0.4000 / 0.3846 = 1.0400$
- $AQI = [1 - (600+420)/1300] / [1 - (450+400)/1000] = 0.2154 / 0.1500 = 1.4359$
- $SGI = 1300/1000 = 1.3000$
- $DEPI = [50/(50+400)] / [48/(48+420)] = 0.1111 / 0.1026 = 1.0833$
- $SGAI = (190/1300) / (150/1000) = 0.1462 / 0.1500 = 0.9744$
- $LVGI = [(230+400)/1300] / [(200+250)/1000] = 0.4846 / 0.4500 = 1.0769$
- $TATA = [150 - (-10) - 30 - 0 - 4 - 48] / 1300 = 78 / 1300 = 0.0600$

**Score:**

$$M = -4.84 + 0.920(1.3333) + 0.528(1.0400) + 0.404(1.4359) + 0.892(1.3000) + 0.115(1.0833) - 0.172(0.9744) + 4.679(0.0600) - 0.327(1.0769) \approx -1.439$$

| Term | Value | Contribution |
| --- | --- | --- |
| Intercept |  | −4.8400 |
| DSRI | 1.3333 | +1.2267 |
| GMI | 1.0400 | +0.5491 |
| AQI | 1.4359 | +0.5801 |
| SGI | 1.3000 | +1.1596 |
| DEPI | 1.0833 | +0.1246 |
| SGAI | 0.9744 | −0.1676 |
| LVGI | 1.0769 | −0.3522 |
| TATA | 0.0600 | +0.2807 |
| **M** |  | **−1.4389** |

The implied probability is $\Phi(-1.439) \approx 7.5\%$. The score exceeds the $-1.78$ cutoff by about $0.34$ and is also above the stricter $-2.22$ cutoff, so Ridgeway is flagged under both.

**Reading the drivers.** Measured against the neutral baseline, the largest contributions come from:

- **DSRI (+0.307):** days sales in receivables rose from 54.75 to 73.0 days (receivables grew 73% while sales grew 30%).
- **TATA (+0.281):** accruals are 6% of assets, driven by large growth in current assets other than cash.
- **SGI (+0.268):** sales grew 30%.
- **AQI (+0.176):** the share of assets outside current assets and PP&E rose from 15.0% to 21.5%.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 380" width="560" height="380" role="img" font-family="sans-serif" font-size="12">
<title>Ridgeway M-Score Contributions (svg_diagram)</title>
<text x="280" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Contribution to M-Score above Neutral Baseline (svg_diagram)</text>
<text x="280" y="42" text-anchor="middle" font-size="11" fill="currentColor">Ridgeway Components, FY2025; neutral baseline M = -2.480</text>
<line x1="190" y1="52" x2="190" y2="326" stroke="#888888" stroke-width="1" />
<text x="168" y="75" text-anchor="end" fill="currentColor">DSRI (receivables)</text>
<rect x="190" y="60" width="184" height="20" fill="#4C78A8" />
<text x="380" y="75" fill="currentColor">+0.307</text>
<text x="168" y="109" text-anchor="end" fill="currentColor">GMI (gross margin)</text>
<rect x="190" y="94" width="12.7" height="20" fill="#4C78A8" />
<text x="208" y="109" fill="currentColor">+0.021</text>
<text x="168" y="143" text-anchor="end" fill="currentColor">AQI (asset quality)</text>
<rect x="190" y="128" width="105.6" height="20" fill="#4C78A8" />
<text x="302" y="143" fill="currentColor">+0.176</text>
<text x="168" y="177" text-anchor="end" fill="currentColor">SGI (sales growth)</text>
<rect x="190" y="162" width="160.6" height="20" fill="#4C78A8" />
<text x="356" y="177" fill="currentColor">+0.268</text>
<text x="168" y="211" text-anchor="end" fill="currentColor">DEPI (depreciation)</text>
<rect x="190" y="196" width="5.8" height="20" fill="#4C78A8" />
<text x="202" y="211" fill="currentColor">+0.010</text>
<text x="168" y="245" text-anchor="end" fill="currentColor">SGAI (SG&amp;A)</text>
<rect x="190" y="230" width="2.6" height="20" fill="#4C78A8" />
<text x="198" y="245" fill="currentColor">+0.004</text>
<text x="168" y="279" text-anchor="end" fill="currentColor">LVGI (leverage)</text>
<rect x="174.9" y="264" width="15.1" height="20" fill="#E45756" />
<text x="196" y="279" fill="currentColor">-0.025</text>
<text x="168" y="313" text-anchor="end" fill="currentColor">TATA (accruals)</text>
<rect x="190" y="298" width="168.4" height="20" fill="#4C78A8" />
<text x="364" y="313" fill="currentColor">+0.281</text>
<text x="280" y="348" text-anchor="middle" fill="currentColor">Sum of contributions = +1.041</text>
<text x="280" y="366" text-anchor="middle" fill="currentColor">M = -2.480 + 1.041 = -1.439, above the -1.78 cutoff by 0.341</text>
</svg>

**Follow-up procedures suggested by the drivers:**

1. Confirm year-end receivables directly with customers and test cutoff on shipments in the last weeks of the year.
2. Examine subsequent cash receipts, credit memos, and returns after year-end.
3. Investigate contract terms and side agreements with the customers behind the receivable growth.
4. Identify the assets driving the AQI increase (capitalized costs, intangibles, deferred charges) and test capitalization policies.
5. Reconcile the accrual growth to specific working-capital items and check for acquisitions that could explain it benignly.
6. Compare to peers and to the firm's own history to see whether the growth profile is plausible.

A legitimate explanation is possible. An acquisition, a new distribution channel, or a major new customer could produce the same pattern, which is why the score only directs attention.

### Workflow

```mermaid
flowchart TD
    A["Collect two consecutive years of financial statements"] --> B["Map data items; exclude financial firms and utilities as appropriate"]
    B --> C["Compute eight indices: DSRI, GMI, AQI, SGI, DEPI, SGAI, LVGI, TATA"]
    C --> D["Check denominators and winsorize outliers"]
    D --> E["Compute M = -4.84 plus weighted index terms"]
    E --> F{"M above chosen cutoff?"}
    F -->|"Yes"| G["Decompose contributions and identify dominant drivers"]
    F -->|"No"| H["Lower model risk; still review other red flags"]
    G --> I["Rule out benign causes: acquisitions, standards changes, growth, restructuring"]
    I --> J["Targeted procedures: confirmations, cutoff, capitalization, accrual tracing"]
    J --> K["Corroborate with other models, journal entry tests, and documents"]
    K --> L{"Evidence of misstatement?"}
    L -->|"Yes"| M["Escalate: quantify, assess intent and materiality, report"]
    L -->|"No"| N["Document rationale and monitor in later periods"]
```

### Python Implementation

**Example:**

```python
import numpy as np
import pandas as pd
from scipy.stats import norm

COEF = {"const": -4.84, "DSRI": 0.920, "GMI": 0.528, "AQI": 0.404, "SGI": 0.892,
        "DEPI": 0.115, "SGAI": -0.172, "LVGI": -0.327, "TATA": 4.679}
IDX = ["DSRI", "GMI", "AQI", "SGI", "DEPI", "SGAI", "LVGI", "TATA"]


def beneish_panel(df: pd.DataFrame) -> pd.DataFrame:
    """
    df columns: firm, fy, sales, cogs, rec, ca, ppe, ta, dep, sga,
                cl, ltd, cash, cur_ltd, tax_pay
    Returns indices, M-score, implied probability, and cutoff flags.
    """
    df = df.sort_values(["firm", "fy"]).copy()
    cols = ["sales", "cogs", "rec", "ca", "ppe", "ta", "dep", "sga",
            "cl", "ltd", "cash", "cur_ltd", "tax_pay"]
    prev = df.groupby("firm")[cols].shift(1).add_suffix("_p")
    d = df.join(prev)

    gm, gm_p = (d.sales - d.cogs) / d.sales, (d.sales_p - d.cogs_p) / d.sales_p
    aq, aq_p = 1 - (d.ca + d.ppe) / d.ta, 1 - (d.ca_p + d.ppe_p) / d.ta_p

    out = pd.DataFrame({"firm": d.firm, "fy": d.fy})
    out["DSRI"] = (d.rec / d.sales) / (d.rec_p / d.sales_p)
    out["GMI"] = gm_p / gm
    out["AQI"] = aq / aq_p
    out["SGI"] = d.sales / d.sales_p
    out["DEPI"] = (d.dep_p / (d.dep_p + d.ppe_p)) / (d.dep / (d.dep + d.ppe))
    out["SGAI"] = (d.sga / d.sales) / (d.sga_p / d.sales_p)
    out["LVGI"] = ((d.cl + d.ltd) / d.ta) / ((d.cl_p + d.ltd_p) / d.ta_p)
    out["TATA"] = ((d.ca - d.ca_p) - (d.cash - d.cash_p) - (d.cl - d.cl_p)
                   - (d.cur_ltd - d.cur_ltd_p) - (d.tax_pay - d.tax_pay_p)
                   - d.dep) / d.ta

    out["M"] = COEF["const"] + sum(COEF[k] * out[k] for k in IDX)
    out["prob"] = norm.cdf(out["M"])
    out["flag_178"] = out["M"] > -1.78
    out["flag_222"] = out["M"] > -2.22
    return out.replace([np.inf, -np.inf], np.nan).dropna(subset=["M"])


def contributions(row: pd.Series) -> pd.Series:
    """Contribution of each index relative to the neutral baseline."""
    return pd.Series({k: COEF[k] * (row[k] - (0 if k == "TATA" else 1)) for k in IDX})


def ppv(prior: float, sens: float = 0.76, fpr: float = 0.175) -> float:
    return sens * prior / (sens * prior + fpr * (1 - prior))


data = pd.DataFrame([
    dict(firm="RIDGEWAY", fy=2024, sales=1000, cogs=600, rec=150, ca=450, ppe=400,
         ta=1000, dep=50, sga=150, cl=200, ltd=250, cash=100, cur_ltd=20, tax_pay=10),
    dict(firm="RIDGEWAY", fy=2025, sales=1300, cogs=800, rec=260, ca=600, ppe=420,
         ta=1300, dep=48, sga=190, cl=230, ltd=400, cash=90, cur_ltd=20, tax_pay=14),
])

scored = beneish_panel(data)
row = scored.iloc[0]
contrib = contributions(row)

neutral = COEF["const"] + sum(COEF[k] for k in IDX if k != "TATA")
headroom = -1.78 - neutral
single_driver = {k: headroom / COEF[k] + (0 if k == "TATA" else 1) for k in IDX}

print(row[IDX + ["M", "prob"]].round(4).to_string())
print(contrib.round(4).to_string())
print(f"neutral={neutral:.3f}, sum_contrib={contrib.sum():.4f}, M={row.M:.4f}")
print(f"flags: -1.78 -> {row.flag_178}, -2.22 -> {row.flag_222}")
print({k: round(v, 3) for k, v in single_driver.items()})
print({p: round(ppv(p), 3) for p in (0.005, 0.01, 0.05)})
```

**Output** (indices and score; console formatting varies by pandas and SciPy versions):

| Metric | Value |
| --- | --- |
| DSRI | 1.3333 |
| GMI | 1.0400 |
| AQI | 1.4359 |
| SGI | 1.3000 |
| DEPI | 1.0833 |
| SGAI | 0.9744 |
| LVGI | 1.0769 |
| TATA | 0.0600 |
| M | −1.4389 |
| prob | 0.0751 |

**Output** (contributions relative to the neutral baseline):

| Index | Contribution |
| --- | --- |
| DSRI | 0.3067 |
| GMI | 0.0211 |
| AQI | 0.1761 |
| SGI | 0.2676 |
| DEPI | 0.0096 |
| SGAI | 0.0044 |
| LVGI | −0.0252 |
| TATA | 0.2807 |

```text
neutral=-2.480, sum_contrib=1.0411, M=-1.4389
flags: -1.78 -> True, -2.22 -> True
{'DSRI': 1.761, 'GMI': 2.326, 'AQI': 2.733, 'SGI': 1.785, 'DEPI': 7.087, 'SGAI': -3.07, 'LVGI': -1.141, 'TATA': 0.15}
{0.005: 0.021, 0.01: 0.042, 0.05: 0.186}
```

### SQL Implementation

The query below scores every firm-year in a fundamentals table by joining each year to its predecessor.

**Example** (SQL; dialect, column names, and casting rules vary):

```sql
WITH base AS (
  SELECT c.firm_id, c.fy,
    (c.rec::numeric / c.sales) / (p.rec::numeric / p.sales)                        AS dsri,
    ((p.sales - p.cogs)::numeric / p.sales) / ((c.sales - c.cogs)::numeric / c.sales) AS gmi,
    (1 - (c.ca + c.ppe)::numeric / c.ta) / (1 - (p.ca + p.ppe)::numeric / p.ta)    AS aqi,
    c.sales::numeric / p.sales                                                     AS sgi,
    (p.dep::numeric / (p.dep + p.ppe)) / (c.dep::numeric / (c.dep + c.ppe))        AS depi,
    (c.sga::numeric / c.sales) / (p.sga::numeric / p.sales)                        AS sgai,
    ((c.cl + c.ltd)::numeric / c.ta) / ((p.cl + p.ltd)::numeric / p.ta)            AS lvgi,
    ((c.ca - p.ca) - (c.cash - p.cash) - (c.cl - p.cl)
      - (c.cur_ltd - p.cur_ltd) - (c.tax_pay - p.tax_pay) - c.dep)::numeric / c.ta AS tata
  FROM fundamentals c
  JOIN fundamentals p
    ON p.firm_id = c.firm_id AND p.fy = c.fy - 1
  WHERE c.sales > 0 AND p.sales > 0 AND c.sales > c.cogs AND p.sales > p.cogs
    AND c.ta > 0 AND p.ta > 0
)
SELECT firm_id, fy, dsri, gmi, aqi, sgi, depi, sgai, lvgi, tata,
       -4.84 + 0.920*dsri + 0.528*gmi + 0.404*aqi + 0.892*sgi
             + 0.115*depi - 0.172*sgai + 4.679*tata - 0.327*lvgi AS m_score
FROM base
ORDER BY m_score DESC;
```

The filters exclude cases with undefined or negative denominators. Winsorization is typically applied downstream by cross-sectional percentiles.

### Original Calibration and Empirical Evidence

**Design.** Beneish compared firms subject to SEC enforcement actions for earnings overstatements with a larger sample of non-manipulators, estimated the probit with WESML, and tested out-of-sample performance. The original paper also reported results at several assumed cost ratios.

| Item | Reported Detail | Status |
| --- | --- | --- |
| Manipulator sample | 74 firms, roughly 1982 to 1992 | [Unverified: confirm count and period] |
| Comparison sample | About 2,300 non-manipulating firms | [Unverified: confirm count] |
| Out-of-sample detection | Roughly three-quarters of manipulators flagged, with a false-positive rate under 20% at the 20:1 cutoff | [Unverified: confirm figures] |
| Variable means | Manipulators show higher DSRI, GMI, AQI, SGI, DEPI, LVGI, and TATA than non-manipulators; SGAI is slightly lower | [Unverified: confirm against the paper's descriptive table] |

**Later research.**

- Beneish, Lee, and Nichols (2013, *Financial Analysts Journal*) find that firms with a high probability of manipulation earn lower subsequent returns, consistent with the market not fully pricing manipulation risk [Unverified: confirm magnitude].
- Dechow, Ge, Larson, and Sloan (2011) develop the F-score using a broader AAER-based sample and a richer set of variables.
- Several studies re-estimate the model for other countries or periods, and coefficients vary, which suggests the original estimates are sample-specific.

Popular accounts credit the model with flagging well-known frauds before they surfaced, Enron being the most cited. Treat such accounts as anecdotal, since they are subject to selection and hindsight bias [Unverified].

### Variants and Extensions

| Variant | Description | Notes |
| --- | --- | --- |
| Five-variable model | Reduced model using DSRI, GMI, AQI, SGI, and DEPI, with a different intercept and coefficients | [Unverified: confirm coefficients in the original paper before use] |
| Re-estimated coefficients | Refit the same variables on a local or more recent sample | Needed for non-US markets, changed reporting regimes, and recent periods |
| Industry-adjusted indices | Subtract the industry-year median from each index before scoring | Reduces false positives for structurally high-growth or high-leverage industries |
| Cash-flow $TATA$ | Replace the balance-sheet accrual measure with $(NI - CFO)/TA$ | Avoids acquisition distortions |
| Percentile ranking | Rank firms by M-score within an industry and review the top decile | Avoids dependence on an absolute cutoff |
| Probability-of-manipulation extensions | Add variables (for example, market-based or governance variables) to the base set | Reported in later academic work |

### Comparison with Related Models

| Model | Purpose | Calibration Label | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Beneish M-Score | Likelihood of earnings overstatement | SEC enforcement (AAER) sample | Simple, uses only financial statements, transparent components | Dated sample, many false positives, weak for non-GAAP-violation manipulation |
| Dechow F-Score | Likelihood of material misstatement | AAER-based misstatements | Broader variables including market and nonfinancial inputs | Requires more data, also calibrated on detected cases |
| Modified Jones discretionary accruals | Abnormal accrual estimation | None (regression residual) | Captures the accrual channel for all firms | Noisy, mismeasures growth and restructuring firms |
| Roychowdhury real-activity residuals | Detect operational manipulation | None (regression residual) | Captures channels invisible to accrual models | Residual interpretation depends on the model |
| Altman Z-Score | Bankruptcy risk | Bankruptcy sample | Credit risk screen | Not a manipulation detector |
| Piotroski F-Score | Financial strength | Not calibrated to manipulation | Simple quality screen | Not designed for fraud detection |

### Practical Use

- **Audit planning.** Analytical procedures in risk assessment can incorporate the score and its drivers to focus attention on revenue, receivables, capitalization, and accruals (consistent with the use of analytical procedures in PCAOB AS 2110 and ISA 315 (Revised 2019)). The score is a screening input and does not replace professional judgment.
- **Forensic screening.** Ranking a portfolio or a vendor or acquisition target universe and then decomposing the top scores prioritizes limited investigative resources.
- **Equity analysis and short selling.** High scores feed into quality-of-earnings screens, usually combined with cash-flow, governance, and valuation signals.
- **Credit analysis and due diligence.** Scores supplement lending reviews and transaction diligence, where inflated earnings affect covenants and valuation.
- **Research.** The score is a common proxy for manipulation risk in academic work, usually with robustness checks using other measures.

### Limitations and Pitfalls

- **Dated and US-specific calibration.** The original coefficients come from a sample drawn largely from the late twentieth century. Business models, standards, and manipulation techniques have changed, so performance on current data may differ [Inference].
- **High false-positive rate.** Even with good discrimination, the low base rate of manipulation means most flagged firms are clean. Use flags to prioritize, not to conclude.
- **Benign drivers.** Acquisitions, rapid organic growth, restructuring, new revenue standards, lease accounting adoption, and divestitures can all produce high index values.
- **Income-increasing focus.** The model targets overstatement and revenue and asset-related manipulation. It is less sensitive to income-decreasing practices such as big baths and cookie jar reserves, and to manipulation that leaves these ratios unchanged [Inference].
- **Detected-case bias.** The calibration label captures manipulation that was detected and pursued by the SEC. Undetected or unpursued cases are treated as clean.
- **Unstable coefficients and signs.** The negative coefficients on SGAI and LVGI contradict the original hypotheses, and coefficients are sensitive to sample and period.
- **Sector limits.** The model is unsuitable for financial institutions and has limited relevance for firms with minimal receivables, inventory, or PP&E.
- **Manipulation-aware adaptation.** If managers know which ratios are monitored, they can structure transactions to avoid moving those ratios, which weakens the model over time [Inference].
- **Data quality.** Vendor definitions, restatements, and missing items affect the indices, and winsorization choices change the output.
- **Intent is not measured.** A score does not distinguish error, aggressive-but-compliant accounting, and fraud. That distinction requires transaction-level evidence.

**Key Points**

- The M-score is an eight-variable probit model, $M = -4.84 + 0.920\,DSRI + 0.528\,GMI + 0.404\,AQI + 0.892\,SGI + 0.115\,DEPI - 0.172\,SGAI + 4.679\,TATA - 0.327\,LVGI$, that ranks firms by the estimated likelihood of earnings overstatement.
- A firm with all indices equal to 1 and zero accruals scores $-2.48$. The commonly cited $-1.78$ cutoff therefore requires a net deviation of $+0.70$, and $TATA$, $SGI$, and $DSRI$ most often supply it.
- Components fall into footprints of manipulation (DSRI, AQI, DEPI, TATA) and predisposition or pressure variables (GMI, SGI, SGAI, LVGI).
- Cutoffs reflect assumed trade-offs between missing a manipulator and flagging a clean firm, so the right threshold depends on the user's costs.
- Because manipulation is rare, positive predictive value is low in broad populations, and decomposing the score into drivers is the key follow-up step.
- Acquisitions, standards changes, and growth can inflate indices without any manipulation, so benign explanations must be ruled out.
- The model should be viewed as one screen alongside accrual models, F-scores, cash-flow analysis, journal entry testing, and documentary evidence.

**Conclusion**

The Beneish M-Score condenses a set of well-motivated financial-statement distortions (receivables growth, margin decline, soft-asset buildup, slowing depreciation, accruals, and pressure from growth and leverage) into one interpretable number. Its main value lies in its transparency. Analysts can decompose a score into drivers, tie each driver to a specific manipulation scenario, and design targeted procedures from the result. Its main weaknesses are its dated and detected-case calibration, a high false-positive rate, and sensitivity to benign events. Used as a risk-ranking input, with industry adjustment, driver decomposition, and corroborating evidence, it remains a practical first-pass tool in forensic accounting and audit risk assessment.

**Related Topics**

- Dechow F-Score and misstatement prediction models
- Discretionary accrual models (Jones, modified Jones, performance-matched) and accrual quality
- Total accruals measurement: balance-sheet versus cash-flow approaches
- Revenue recognition manipulation and receivables analysis (ASC 606, IFRS 15)
- Capitalization of expenses and asset quality analysis
- Benford's Law and digital analysis
- Machine-learning approaches to fraud prediction and their validation
- Earnings quality and persistence metrics
- Base rates, precision, and recall in fraud detection
- Analytical procedures in audit risk assessment
- Journal entry testing and forensic data analytics
- SEC AAERs as data sources for fraud research
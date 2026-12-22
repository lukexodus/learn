## Jones and Modified Jones Discretionary Accrual Models


### Overview

The **Jones model** (Jones, 1991, *Journal of Accounting Research*) and the **Modified Jones model** (Dechow, Sloan and Sweeney, 1995, *The Accounting Review*) are regression-based models that split a firm's reported **total accruals** into two parts:

- **Nondiscretionary accruals (NDA):** accruals that normal business activity explains, such as growth in revenue and the depreciable asset base.
- **Discretionary accruals (DA):** the unexplained residual. It is read as a proxy for managerial judgment, including opportunistic **earnings management**.

Accruals are the portion of earnings not backed by cash in the period. Examples are credit sales not yet collected, expenses not yet paid, and depreciation. Because accrual accounting requires estimates, it gives managers room to shift earnings across periods without changing operating cash flow.

**Key Points**

- Both models are regressions of scaled total accruals on a small set of "normal" economic drivers. The residual is the DA estimate.
- The **Jones model** uses the change in revenue ($\Delta REV$) and gross property, plant and equipment ($PPE$) as drivers, with all variables scaled by lagged total assets.
- The **Modified Jones model** replaces $\Delta REV$ with $\Delta REV - \Delta REC$ (change in revenue minus change in receivables) when computing expected accruals. This is meant to stop revenue-based manipulation from being treated as normal.
- The Modified Jones adjustment rests on the assumption that all change in credit sales in the test period is discretionary. That is a strong assumption.
- DA is an estimate with measurement error. A nonzero residual is not proof of manipulation, and a zero residual does not rule it out.
- The models can be misspecified for firms with extreme performance or growth. Later refinements (performance matching and ROA controls) were introduced to address this.
- Results vary with the accrual measurement approach, estimation design, sample, and data vendor definitions.

### Conceptual Foundations

#### The Cash Flow Identity and Accruals

Income before extraordinary items ($NI$) equals operating cash flow ($CFO$) plus total accruals ($TA$):

$$NI_{it} = CFO_{it} + TA_{it}$$

Total accruals are therefore the part of earnings that cash flow does not explain. Cash flow is harder to manipulate than accruals, so earnings management research concentrates on $TA$.

#### Decomposition Logic

$$TA_{it} = NDA_{it} + DA_{it}$$

The models do not observe $NDA$ or $DA$ directly. They estimate $NDA$ as the fitted value of a regression and define $DA$ as the remainder:

$$\widehat{DA}_{it} = \frac{TA_{it}}{A_{i,t-1}} - \widehat{NDA}_{it}$$

#### Why Revenue and PP&E?

| Driver | Economic Rationale | Expected Coefficient Sign |
| --- | --- | --- |
| $\Delta REV$ (revenue change) | Growth in sales raises receivables, inventory, and payables. These are working capital accruals that are normal, not discretionary. | Positive |
| $PPE$ (gross property, plant and equipment) | A larger depreciable base produces more depreciation, which reduces accruals. | Negative |
| $1/A_{t-1}$ (inverse lagged assets) | Scaling variable. It lets the intercept in the original specification absorb size effects. | Varies; small in magnitude |

Gross PP&E is used because the original model needs a measure of the base that generates depreciation expense, and net PP&E would mix in the age of the assets.

### Measuring Total Accruals

The dependent variable can be built from the balance sheet or from the cash flow statement.

#### Balance Sheet Approach

$$TA_{it} = (\Delta CA_{it} - \Delta Cash_{it}) - (\Delta CL_{it} - \Delta STD_{it}) - DEP_{it}$$

| Symbol | Meaning |
| --- | --- |
| $\Delta CA$ | Change in current assets |
| $\Delta Cash$ | Change in cash and cash equivalents |
| $\Delta CL$ | Change in current liabilities |
| $\Delta STD$ | Change in debt included in current liabilities |
| $DEP$ | Depreciation and amortization expense |

Many studies also subtract the change in income taxes payable.

#### Cash Flow Approach

$$TA_{it} = NI_{it} - CFO_{it}$$

where $NI$ is income before extraordinary items and discontinued operations, and $CFO$ is net cash flow from operating activities. Some studies adjust $CFO$ for extraordinary items and discontinued operations that appear in the cash flow statement.

#### Comparison

| Aspect | Balance Sheet Approach | Cash Flow Approach |
| --- | --- | --- |
| Data source | Balance sheet and depreciation | Income statement and cash flow statement |
| Availability | Long history; the only option for years before cash flow statements became mandatory | Generally available only after cash flow statements became mandatory (U.S. standard ASC 230 / SFAS 95, effective around 1988) |
| Main weakness | Contaminated by mergers, acquisitions, divestitures, discontinued operations, and foreign currency translation, which change balance sheet items without being accruals | Fewer such distortions, but still subject to classification choices in the cash flow statement |
| Research guidance | Hribar and Collins (2002, *Journal of Accounting Research*) show that balance sheet measures can contain substantial measurement error and recommend the cash flow approach when available | Preferred by many researchers for post-1988 samples |

### The Jones Model (1991)

#### Origin

Jones (1991) studied whether firms seeking import relief from the U.S. International Trade Commission managed earnings downward in the investigation year to strengthen their case. The sample was small (on the order of two dozen firms). She needed an accrual model that controlled for changes in economic conditions, because earlier models assumed nondiscretionary accruals were constant over time.

#### Specification

$$\frac{TA_{it}}{A_{i,t-1}} = \alpha_1\left(\frac{1}{A_{i,t-1}}\right) + \alpha_2\left(\frac{\Delta REV_{it}}{A_{i,t-1}}\right) + \alpha_3\left(\frac{PPE_{it}}{A_{i,t-1}}\right) + \varepsilon_{it}$$

Scaling by lagged total assets $A_{i,t-1}$ reduces heteroskedasticity, since large firms would otherwise dominate the regression.

#### Estimation Steps (Time-Series Design)

1. For firm $i$, choose an **estimation period** of years before the event year and an **event period** for testing.
2. Fit the regression above by OLS over the estimation period to obtain $\hat{\alpha}_{1i}, \hat{\alpha}_{2i}, \hat{\alpha}_{3i}$. The original design used the firm's own history and required a minimum number of observations.
3. For each event-period year, compute the fitted accruals:

$$\widehat{NDA}_{it} = \hat{\alpha}_{1i}\left(\frac{1}{A_{i,t-1}}\right) + \hat{\alpha}_{2i}\left(\frac{\Delta REV_{it}}{A_{i,t-1}}\right) + \hat{\alpha}_{3i}\left(\frac{PPE_{it}}{A_{i,t-1}}\right)$$

4. Compute the discretionary accrual as actual minus fitted scaled accruals.
5. Test whether the mean DA across the event sample differs from zero.

#### Key Assumption

The Jones model assumes that revenue is nondiscretionary. If management manipulates revenue (for example, by recognizing sales early or recording fictitious sales), the manipulated revenue raises both reported accruals and the expected-accrual benchmark, so the residual understates the manipulation. This weakness motivated the Modified Jones model.

### The Modified Jones Model (1995)

#### Motivation

Dechow, Sloan and Sweeney (1995) examined firms subject to **SEC Accounting and Auditing Enforcement Releases (AAERs)**, which are enforcement actions alleging overstated earnings. Many of these cases involved manipulation of revenue recognition. A model that treats revenue as exogenous cannot detect that manipulation, so they modified it.

#### Specification

Coefficients $\hat{\alpha}_1, \hat{\alpha}_2, \hat{\alpha}_3$ are estimated with the original Jones regression, which uses unadjusted $\Delta REV$. Expected accruals are then computed with the receivables adjustment:

$$\widehat{NDA}_{it} = \hat{\alpha}_1\left(\frac{1}{A_{i,t-1}}\right) + \hat{\alpha}_2\left(\frac{\Delta REV_{it} - \Delta REC_{it}}{A_{i,t-1}}\right) + \hat{\alpha}_3\left(\frac{PPE_{it}}{A_{i,t-1}}\right)$$



$$\widehat{DA}_{it} = \frac{TA_{it}}{A_{i,t-1}} - \widehat{NDA}_{it}$$

#### The Adjustment's Logic and Assumption

Subtracting $\Delta REC$ removes the portion of revenue growth that was not collected in cash. The modification assumes that **all** change in credit sales in the event period results from earnings management. Two consequences follow:

- If receivables growth is high relative to revenue growth, expected accruals fall, so the same reported accruals produce a larger DA. This increases power against revenue-based manipulation.
- If receivables rise for legitimate reasons (for example, a genuine shift to credit terms or rapid legitimate growth), the model overstates DA and produces false positives.

#### Jones versus Modified Jones

| Feature | Jones (1991) | Modified Jones (1995) |
| --- | --- | --- |
| Revenue term in estimation | $\Delta REV$ | $\Delta REV$ (unadjusted) |
| Revenue term in expected accruals | $\Delta REV$ | $\Delta REV - \Delta REC$ |
| Treatment of credit sales | Nondiscretionary | Discretionary in the test period |
| Strength | Simple; controls for growth in normal accruals | More sensitive to revenue-based manipulation |
| Weakness | Misses manipulation that runs through revenue | Misclassifies legitimate receivables growth as discretionary |
| Reported relative performance | Lower power in tests of revenue manipulation | The authors found it the most powerful of the models they compared, in their seeded and AAER tests |

### Estimation Designs

| Design | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Time-series (firm-specific) | Estimate coefficients from a firm's own pre-event history | Allows firm-specific accrual processes | Requires long histories, leading to survivorship bias; assumes stationarity |
| Cross-sectional (industry-year) | Estimate coefficients each year within an industry (for example, 2-digit SIC code) and compute residuals for each firm | No survivorship requirement; large samples; handles economy-wide shocks in the year | Assumes that firms in an industry share the same accrual process; needs adequate observations per group (commonly at least 10 to 20) |

Cross-sectional estimation, popularized by DeFond and Jiambalvo (1994, *Journal of Accounting and Economics*), is common in modern research.

#### Common Design Choices

- **Deflator:** lagged total assets. Alternatives include lagged revenue or average assets.
- **Intercept:** the original Jones specification has none, because $1/A_{t-1}$ plays its role. Many studies add an intercept. Behavior can differ, so state the choice explicitly.
- **Outliers:** winsorize or trim variables (for example, at the 1st and 99th percentiles) by year.
- **Sign vs magnitude:** signed DA is used when the expected direction is known (for example, income-increasing around equity offerings). Absolute DA is used when the direction is unknown or when researchers want a general measure of earnings quality.
- **Gaps in firm-years:** lagged variables assume consecutive years. Confirm that fiscal years are contiguous.

### Worked Example

**Example**

Cascade Components (hypothetical) is in an industry where the cross-sectional regression for the year produced the following coefficients (assumed for illustration, no intercept): $\hat{\alpha}_1 = 5.0$, $\hat{\alpha}_2 = 0.06$, $\hat{\alpha}_3 = -0.07$.

Firm inputs (amounts in $ millions):

| Item | Value |
| --- | --- |
| Lagged total assets $A_{t-1}$ | 400 |
| $\Delta CA$ | 60 |
| $\Delta Cash$ | 6 |
| $\Delta CL$ | 24 |
| $\Delta STD$ | 4 |
| $DEP$ | 14 |
| $\Delta REV$ | 80 |
| $\Delta REC$ | 50 |
| Gross $PPE$ | 200 |

Step 1: total accruals (balance sheet approach)

$$TA = (60 - 6) - (24 - 4) - 14 = 20$$



$$\frac{TA}{A_{t-1}} = \frac{20}{400} = 0.0500$$

Step 2: scaled drivers

- $1/A_{t-1} = 0.0025$
- $\Delta REV/A_{t-1} = 80/400 = 0.20$
- $(\Delta REV - \Delta REC)/A_{t-1} = 30/400 = 0.075$
- $PPE/A_{t-1} = 200/400 = 0.50$

Step 3: Jones expected accruals

$$\widehat{NDA}_{Jones} = 5.0(0.0025) + 0.06(0.20) - 0.07(0.50) = 0.0125 + 0.0120 - 0.0350 = -0.0105$$

Step 4: Modified Jones expected accruals

$$\widehat{NDA}_{MJ} = 5.0(0.0025) + 0.06(0.075) - 0.07(0.50) = 0.0125 + 0.0045 - 0.0350 = -0.0180$$

**Output**

| Metric | Jones | Modified Jones |
| --- | --- | --- |
| Reported scaled accruals | 0.0500 | 0.0500 |
| Expected (nondiscretionary) accruals | -0.0105 | -0.0180 |
| Discretionary accruals | 0.0605 | 0.0680 |
| DA in $ millions ($DA \times A_{t-1}$) | 24.2 | 27.2 |

**Interpretation**

- Both models flag an income-increasing discretionary component of roughly 6% to 7% of lagged assets.
- Receivables grew by $50 million against revenue growth of $80 million, so about 62.5% of the revenue growth was not collected in cash. The Modified Jones model removes $0.06 \times 0.125 = 0.0075$ from expected accruals, which is exactly the DA difference between the models.
- If the industry-year residual standard deviation were 0.04 (assumed), the Modified Jones DA would be about $0.068/0.04 = 1.70$ standard deviations above the industry mean. This would support further analysis but would not prove manipulation.
- If $\Delta REC$ were 0, the two models would give identical results.

### Python Implementation

#### Single-Firm Calculation

```python
def jones_example():
    a_prev = 400.0
    d_ca, d_cash, d_cl, d_std, dep = 60.0, 6.0, 24.0, 4.0, 14.0
    d_rev, d_rec, ppe = 80.0, 50.0, 200.0
    a1, a2, a3 = 5.0, 0.06, -0.07   # assumed industry-year coefficients

    ta = (d_ca - d_cash) - (d_cl - d_std) - dep
    y = ta / a_prev
    x1, x2, x2_adj, x3 = 1 / a_prev, d_rev / a_prev, (d_rev - d_rec) / a_prev, ppe / a_prev

    nda_j = a1 * x1 + a2 * x2 + a3 * x3
    nda_mj = a1 * x1 + a2 * x2_adj + a3 * x3
    print(f"TA = {ta:.1f}, scaled = {y:.4f}")
    print(f"Jones: NDA = {nda_j:.4f}, DA = {y - nda_j:.4f} ({(y - nda_j) * a_prev:.1f})")
    print(f"Modified Jones: NDA = {nda_mj:.4f}, DA = {y - nda_mj:.4f} ({(y - nda_mj) * a_prev:.1f})")

jones_example()
```

**Output**



```
TA = 20.0, scaled = 0.0500
Jones: NDA = -0.0105, DA = 0.0605 (24.2)
Modified Jones: NDA = -0.0180, DA = 0.0680 (27.2)
```

#### Panel Estimation (Industry-Year Cross-Sectional)

```python
import numpy as np
import pandas as pd

def build_accrual_variables(df: pd.DataFrame) -> pd.DataFrame:
    """
    Expected columns (Compustat-style names; vendor mappings may vary):
    gvkey, fyear, sic2, at, act, che, lct, dlc, dp, sale, rect, ppegt, ib, oancf
    Assumes consecutive fiscal years per firm; check for gaps before use.
    """
    df = df.sort_values(["gvkey", "fyear"]).copy()
    g = df.groupby("gvkey")
    df["at_lag"] = g["at"].shift(1)
    for c in ["act", "che", "lct", "dlc", "sale", "rect"]:
        df["d_" + c] = df[c] - g[c].shift(1)

    # Total accruals: balance sheet and cash flow approaches
    df["ta_bs"] = (df["d_act"] - df["d_che"]) - (df["d_lct"] - df["d_dlc"]) - df["dp"]
    df["ta_cf"] = df["ib"] - df["oancf"]

    # Regressors scaled by lagged assets
    df["x1"] = 1.0 / df["at_lag"]
    df["x2"] = df["d_sale"] / df["at_lag"]
    df["x2_adj"] = (df["d_sale"] - df["d_rect"]) / df["at_lag"]
    df["x3"] = df["ppegt"] / df["at_lag"]
    df["roa"] = df["ib"] / df["at_lag"]
    return df

def winsorize_by_year(df, cols, lower=0.01, upper=0.99):
    df = df.copy()
    for c in cols:
        lo = df.groupby("fyear")[c].transform(lambda s: s.quantile(lower))
        hi = df.groupby("fyear")[c].transform(lambda s: s.quantile(upper))
        df[c] = df[c].clip(lo, hi)
    return df

def estimate_discretionary_accruals(df, ta_col="ta_bs", modified=False,
                                    intercept=True, min_obs=15):
    needed = ["x1", "x2", "x2_adj", "x3", ta_col, "at_lag", "sic2", "fyear"]
    d = df.dropna(subset=needed).copy()
    d["y"] = d[ta_col] / d["at_lag"]
    d = winsorize_by_year(d, ["y", "x1", "x2", "x2_adj", "x3"])

    pieces = []
    for _, grp in d.groupby(["sic2", "fyear"]):
        if len(grp) < min_obs:
            continue
        X_fit = grp[["x1", "x2", "x3"]].to_numpy()           # coefficients always use unadjusted revenue
        X_prd = grp[["x1", "x2_adj", "x3"]].to_numpy() if modified else X_fit
        if intercept:
            ones = np.ones((len(grp), 1))
            X_fit, X_prd = np.hstack([ones, X_fit]), np.hstack([ones, X_prd])
        y = grp["y"].to_numpy()
        beta, *_ = np.linalg.lstsq(X_fit, y, rcond=None)
        nda = X_prd @ beta
        pieces.append(grp.assign(nda=nda, da=y - nda))
    return pd.concat(pieces) if pieces else d.iloc[0:0]

def performance_matched_da(res: pd.DataFrame, roa_col="roa") -> pd.DataFrame:
    """Kothari, Leone and Wasley (2005) style: subtract DA of the same-industry-year firm with the closest ROA."""
    out = []
    for _, grp in res.groupby(["sic2", "fyear"]):
        roa = grp[roa_col].to_numpy()
        da = grp["da"].to_numpy()
        diff = np.abs(roa[:, None] - roa[None, :])
        np.fill_diagonal(diff, np.inf)
        match = diff.argmin(axis=1)
        out.append(grp.assign(da_pm=da - da[match]))
    return pd.concat(out)

def mean_da_test(da):
    """Test H0: mean DA = 0 using a one-sample t-test."""
    from scipy import stats
    da = np.asarray(da, dtype=float)
    da = da[~np.isnan(da)]
    t, p = stats.ttest_1samp(da, 0.0)
    return {"mean": da.mean(), "t": t, "p": p, "n": len(da)}
```

Usage notes:

- Run `build_accrual_variables`, then `estimate_discretionary_accruals(df, modified=True)`.
- Use `ta_col="ta_cf"` for the cash flow approach.
- Validate the output by recomputing a few firm-years by hand, and inspect residual distributions by industry and year.
- Data vendor field names, restatements, and missing-value handling can change results.

### Hypothesis Testing with Discretionary Accruals

#### Standard Test

For an event sample of $N$ firm-years, the test of mean DA equal to zero is:

$$t = \frac{\overline{DA}}{s_{DA}/\sqrt{N}}$$

where $\overline{DA}$ is the sample mean and $s_{DA}$ is the sample standard deviation.

#### Regression-Based Test

A common alternative regresses DA on an indicator or incentive variable of interest and on controls:

$$DA_{it} = \beta_0 + \beta_1 Incentive_{it} + \gamma' Controls_{it} + \eta_{it}$$

Typical controls include firm size, leverage, growth, and performance. Some studies estimate the accrual model and the incentive regression in one step to avoid errors-in-variables bias from two-step procedures.

#### Typical Applications and Reported Directions

The following directions are those reported in the literature. They may vary by sample and period.

| Setting | Typical Expected DA Direction | Rationale |
| --- | --- | --- |
| SEC enforcement (AAER) firms | Income-increasing | Overstatement to meet targets or hide poor performance |
| Initial and seasoned equity offerings | Income-increasing | Higher earnings may support a higher offer price |
| Debt covenant proximity | Income-increasing | Avoid covenant violation |
| Import relief petitions | Income-decreasing | Demonstrate injury to the regulator |
| Management buyouts (pre-buyout) | Income-decreasing | Reduce the buyout price |
| New CEO in the first year | Income-decreasing | "Big bath" and attribution of poor results to the predecessor |
| Meeting or just beating earnings thresholds | Income-increasing | Avoid losses or earnings decreases |

### Forensic Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 370" width="640" height="370" role="img" aria-label="Accrual decomposition under the Jones and Modified Jones models (svg_diagram)">
<title>Accrual Decomposition under Jones and Modified Jones Models (svg_diagram)</title>
<rect x="0" y="0" width="640" height="370" fill="#ffffff" />
<text x="320" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Accrual Decomposition (svg_diagram)</text>
<rect x="20" y="55" width="190" height="56" fill="#dbe9f6" stroke="#555555" />
<text x="115" y="78" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Revenue change</text>
<text x="115" y="96" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Jones: ΔREV | Mod. Jones: ΔREV - ΔREC</text>
<rect x="20" y="125" width="190" height="46" fill="#dbe9f6" stroke="#555555" />
<text x="115" y="153" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Gross PP&amp;E (depreciation base)</text>
<rect x="20" y="185" width="190" height="46" fill="#dbe9f6" stroke="#555555" />
<text x="115" y="213" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">1 / lagged total assets</text>
<rect x="265" y="95" width="150" height="100" fill="#e8e0f3" stroke="#555555" />
<text x="340" y="132" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Industry-year OLS</text>
<text x="340" y="152" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Jones coefficients</text>
<text x="340" y="170" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">give fitted accruals</text>
<rect x="265" y="265" width="150" height="50" fill="#fff2cc" stroke="#555555" />
<text x="340" y="287" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Reported accruals</text>
<text x="340" y="304" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">TA / lagged assets</text>
<rect x="470" y="55" width="150" height="56" fill="#cfe8cf" stroke="#555555" />
<text x="545" y="78" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Nondiscretionary</text>
<text x="545" y="96" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">accruals (NDA)</text>
<rect x="470" y="225" width="150" height="70" fill="#f6c6c0" stroke="#555555" />
<text x="545" y="250" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Discretionary</text>
<text x="545" y="268" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">accruals (DA)</text>
<text x="545" y="286" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">= reported - NDA</text>
<line x1="210" y1="83" x2="263" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="148" x2="263" y2="148" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="208" x2="263" y2="172" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="265" x2="340" y2="197" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="352" y="235" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">dependent variable</text>
<line x1="415" y1="125" x2="468" y2="90" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="415" y1="290" x2="468" y2="270" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="545" y1="111" x2="545" y2="223" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="320" y="347" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">The residual is the DA estimate; the Modified Jones adjustment applies to the revenue input when computing NDA</text>
</svg>

```mermaid
flowchart TD
    A["Define sample and event or test years"] --> B["Collect financial statement data"]
    B --> C{"Accrual measurement approach"}
    C -->|"Balance sheet"| D["Compute TA from changes in CA, Cash, CL, STD and DEP"]
    C -->|"Cash flow"| E["Compute TA as NI minus CFO"]
    D --> F["Scale variables by lagged total assets and winsorize"]
    E --> F
    F --> G["Estimate Jones regression by industry-year or firm time series"]
    G --> H["Compute NDA with Jones or Modified Jones revenue term"]
    H --> I["DA = scaled TA minus NDA"]
    I --> J{"Control for performance?"}
    J -->|"Yes"| K["Performance-match or add ROA"]
    J -->|"No"| L["Use raw DA"]
    K --> M["Test mean DA or regress DA on incentive variables"]
    L --> M
    M --> N["Investigate flagged firms: receivables, reserves, cut-off, cash flow divergence"]
    N --> O["Document conclusions and escalate if warranted"]
```

#### Using DA as a Screening Signal

1. **Rank within peers.** Compute DA by industry-year and flag firms in the extreme tail of the distribution. [Inference] Practitioners commonly use top-decile or about 1.5 to 2 standard-deviation conventions, but there is no authoritative cut-off.
2. **Inspect persistence and reversal.** Income-increasing accruals tend to reverse in later periods, which depresses future earnings. A pattern of rising DA followed by a sharp reversal is consistent with manipulation or aggressive estimates.
3. **Compare with cash flow.** Check whether earnings growth is accompanied by weaker CFO.
4. **Decompose.** Look at the components that drive the accruals (receivables, inventory, payables, reserves, capitalized costs) and design targeted procedures such as cut-off testing, confirmations, reserve reviews, and subsequent-collections tests.
5. **Triangulate.** Combine DA with other indicators, such as manipulation scores, distress measures, and governance and incentive red flags.

### Extensions and Refinements

| Refinement | Idea | Source |
| --- | --- | --- |
| Performance-matched DA | Subtract the DA of a same-industry firm with similar ROA, to remove correlation between accruals and performance | Kothari, Leone and Wasley (2005, *Journal of Accounting and Economics*) |
| ROA control | Add current or lagged ROA as an additional regressor in the accrual model | Kothari, Leone and Wasley (2005) |
| Cash flow approach | Use $NI - CFO$ to avoid balance sheet measurement error | Hribar and Collins (2002) |
| Forward-looking and receivables-adjusted variants | Reduce reliance on the assumption that all credit sales are discretionary, for example by estimating the receivables-to-revenue relation from data | Dechow, Richardson and Tuna (2003, *Review of Accounting Studies*) and others |
| Accrual quality (mapping to cash flows) | Measure how well accruals map into past, present, and future operating cash flow | Dechow and Dichev (2002, *The Accounting Review*) |
| Margin model | Regress accruals on the change in cash margin | Peasnell, Pope and Young (2000, *Journal of Business Finance and Accounting*) |

### Limitations and Pitfalls

#### Statistical and Specification Issues

- **Correlation with performance.** Dechow, Sloan and Sweeney (1995) and later work show that the models reject the null of no earnings management too often in samples with extreme financial performance. DA can partly reflect normal accrual behavior for unusually profitable or unprofitable firms.
- **Low power at modest manipulation levels.** Detecting a manipulation equal to a small fraction of total assets (on the order of 1%) is difficult, and power rises with the magnitude of manipulation. Behavior may vary with the sample and design.
- **Measurement error.** DA is a noisy residual that combines true managerial discretion, model misspecification, and unmodeled economic factors. Results can change with the estimation design.
- **Correlated omitted variables.** Growth, financing, and business model differences can load on both the incentive variable and the residual.

#### Interpretive Issues

- **Revenue assumption.** The Jones model treats revenue as exogenous. The Modified Jones model treats credit-sales change as discretionary. Neither fits every setting.
- **Legitimate discretion.** Accrual estimates that follow the accounting standards but reflect managerial judgment (for example, estimating bad-debt reserves) are not necessarily manipulation. DA does not distinguish intentional misreporting from honest estimation error.
- **Other tools of earnings management.** Real activities management (for example, cutting R&D, overproducing inventory, or discounting to boost sales) and classification shifting do not appear in accrual residuals.
- **Industry coverage.** Financial institutions have different accrual structures. Industry-specific models are used for banks and insurers.
- **Balance sheet contamination.** Mergers, acquisitions, divestitures, and discontinued operations distort balance sheet accruals.
- **Sample selection.** Time-series designs require long histories, which creates survivorship bias. Cross-sectional designs require enough peers per industry-year.

#### Robustness Checklist

| Check | Purpose |
| --- | --- |
| Compute DA under both accrual measurement approaches | Test sensitivity to measurement error |
| Report both Jones and Modified Jones results | Show sensitivity to the revenue assumption |
| Add performance matching or an ROA control | Address performance correlation |
| Vary industry definitions and minimum group sizes | Test sensitivity to estimation design |
| Winsorize at several thresholds | Check outlier sensitivity |
| Examine signed and absolute DA | Separate direction from magnitude |
| Examine reversals in later years | Distinguish timing from permanent differences |

**Conclusion**

The Jones and Modified Jones models give a systematic way to separate normal accruals from the unexplained portion that may reflect managerial discretion. The Jones model controls for changes in economic conditions through revenue growth and the depreciable asset base. The Modified Jones model targets revenue-based manipulation by treating changes in credit sales as discretionary. Both are screening tools. Their output is a noisy estimate that can be biased by performance, growth, measurement approach, and estimation design. In a forensic setting, DA is best used to rank firms and direct attention to specific accrual components, and its findings should be corroborated with cash flow analysis, transaction testing, and other indicators before drawing conclusions.

**Related Topics**

- Dechow-Dichev accrual quality model
- Kothari performance-matched discretionary accruals
- Sloan accrual anomaly and RSST total accruals
- Real activities earnings management (Roychowdhury)
- Beneish M-Score and manipulation indices
- Dechow F-Score and Altman Z-Score
- Earnings thresholds and distribution discontinuities (Burgstahler-Dichev)
- Classification shifting in the income statement
- Statistical issues in earnings management tests (Type I and Type II errors)
- SEC enforcement releases (AAERs) as fraud samples
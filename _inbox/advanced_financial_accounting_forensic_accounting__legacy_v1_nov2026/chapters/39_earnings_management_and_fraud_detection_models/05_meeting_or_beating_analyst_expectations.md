## Meeting or Beating Analyst Expectations


### Overview and Definitions

**Meeting or beating analyst expectations** (MBE) refers to reporting earnings per share (EPS) at or above the consensus forecast of sell-side analysts. Beating the forecast is often legitimate: analysts' forecasts are partly shaped by management's own guidance, and many firms outperform because analysts are systematically conservative. In forensic accounting the concern is **managed MBE**, where management uses discretion over accruals, operating decisions, classification, taxes, or the share count to close a gap between pre-managed earnings and the forecast. The most severe cases involve outright misreporting.

| Term | Definition |
| --- | --- |
| Consensus forecast | Mean or median of analysts' most recent EPS estimates before the announcement (from vendors such as I/B/E/S, FactSet, or Bloomberg) |
| Street (actual) earnings | Earnings as defined by the data vendor, usually GAAP adjusted to exclude items most analysts treat as nonrecurring |
| Forecast error (surprise) | $FE = EPS^{A} - EPS^{F}$, actual minus consensus |
| Meet or beat (MBE) | $FE \ge 0$ |
| Just meet or beat (JMB) | $0 \le FE \le 0.01$ (one cent), sometimes extended to two cents |
| Walk-down | Downward revisions of analyst forecasts before the announcement, often prompted by management guidance or commentary |
| Pre-managed earnings | Earnings before discretionary adjustments made to reach the target |
| Earnings management | Use of judgment in financial reporting or in structuring transactions to alter reported earnings, either to mislead stakeholders or to influence contractual outcomes |

```mermaid
flowchart TD
    A["Analyst consensus forms from guidance, history, and models"] --> B["Management estimates pre-managed EPS"]
    B --> C{"Gap = Consensus minus pre-managed EPS"}
    C -->|"Gap not positive"| D["Report; possibly bank excess via reserves or timing"]
    C -->|"Positive gap within discretion capacity"| E["Deploy levers: accruals, real activities, classification, tax, share count"]
    C -->|"Gap exceeds capacity"| F["Accept miss, take big bath, or escalate to misreporting"]
    E --> G["Report EPS at or just above consensus"]
    D --> G
    G --> H["Market premium and compensation outcomes"]
    H --> I["Next period: reversals of borrowed earnings and a higher bar"]
    I --> A
```

### Why Expectations Matter: Incentives

| Incentive Channel | Mechanism | Representative Literature |
| --- | --- | --- |
| Capital-market reward | Firms that meet or beat earn higher returns than firms with similar surprises that narrowly miss | Bartov, Givoly, and Hayn (2002); Kasznik and McNichols (2002) |
| Asymmetric penalty | Negative surprises are punished disproportionately, especially for growth stocks | Skinner and Sloan (2002) |
| Executive compensation | Bonuses, options, and equity vesting tied to EPS or stock price; high equity incentives are associated with meeting or just beating and with insider selling | Cheng and Warfield (2005); Bergstresser and Philippon (2006) |
| Litigation and reputation | A large miss followed by a price drop invites shareholder suits and damages credibility | Skinner (1994) on pre-emptive disclosure |
| Financing | Equity issuance and insider sales are more attractive when the price is supported by beats | Richardson, Teoh, and Wysocki (2004) |
| Contracts and credit | Covenants, rating agencies, and customer or supplier confidence respond to the earnings trend | General evidence; magnitudes vary by setting |
| Reference-point behavior | Managers treat analyst consensus as a salient threshold | Degeorge, Patel, and Zeckhauser (1999) |

Survey evidence (Graham, Harvey, and Rajgopal 2005) found that a large majority of surveyed CFOs would cut discretionary spending such as R&D, advertising, and maintenance to hit an earnings target, and that many would sacrifice economic value to smooth earnings [Unverified: confirm exact percentages against the paper]. Burgstahler and Dichev (1997) found a discontinuity in the earnings distribution around zero profit and zero change. Degeorge et al. (1999) identified a hierarchy of thresholds: avoid losses, then avoid earnings declines, then meet analyst forecasts. Brown and Caylor (2005) documented a shift in relative importance toward meeting analyst forecasts.

**Contested evidence.** Durtschi and Easton (2005) argue that part of the earnings discontinuity arises from scaling and sample-selection choices. Beaver, McNichols, and Nelson (2007) attribute part of it to asymmetric tax and special-item effects, so the empirical kink is not unambiguous proof of manipulation. Bhojraj, Hribar, Picconi, and McInnis (2009) find that firms using discretionary means to beat forecasts show short-term gains but later underperformance relative to firms that miss.

### Quantitative Framework

**Surprise and classification.** Forecast error can be scaled for cross-sectional comparison:

$$FE_{it} = EPS_{it}^{A} - EPS_{it}^{F}, \qquad SURP_{it} = \frac{FE_{it}}{P_{i,t-1}}$$

where $P_{i,t-1}$ is the beginning-of-period share price.

**Gap and capacity.** The gap faced by management is:

$$G_t = F_t - EPS_t^{pre}$$

Reported EPS after discretion is:

$$EPS_t^{R} = \frac{NI_t^{pre} + (1-\tau)\,(DA_t + RM_t) + TX_t}{\bar{N}_t - \Delta N_t}$$

where $NI_t^{pre}$ is pre-managed net income, $\tau$ is the statutory tax rate, $DA_t$ is pre-tax accrual discretion, $RM_t$ is the pre-tax effect of real-activity decisions, $TX_t$ is after-tax discretion in the tax line, $\bar{N}_t$ is unmanaged weighted-average shares, and $\Delta N_t$ is the weighted reduction in shares from repurchases.

Management acts when the gap is positive but within the capacity $\bar{G}_t$ of levers available at tolerable cost:

$$0 < G_t \le \bar{G}_t$$

When $G_t$ exceeds capacity, firms may accept a miss, take a large charge (a "big bath": an oversized one-time charge in an already weak period that resets the baseline), or, in the worst cases, misreport.

**Premium regression.** The reward to meeting expectations is typically tested by controlling for surprise magnitude:

$$AR_{it} = \gamma_0 + \gamma_1\, SURP_{it} + \gamma_2\, MBE_{it} + \varepsilon_{it}$$

A positive $\gamma_2$ indicates a premium for meeting expectations beyond the size of the surprise.

**Discontinuity test (Burgstahler and Dichev).** Partition forecast errors into narrow intervals. For interval $i$ with $O_i$ observed firm-periods out of $N$ total, compare the observed count with the average of its two neighbors:

$$z_i = \frac{O_i - \tfrac{1}{2}(O_{i-1} + O_{i+1})}{\sigma_i}, \qquad \sigma_i^2 = N p_i (1-p_i) + \tfrac{1}{4} N q_i (1-q_i) + N p_i q_i$$

where $p_i = O_i / N$ and $q_i = p_{i-1} + p_{i+1}$. A large positive $z$ at the zero or one-cent interval together with a large negative $z$ at the interval just below is the classic signature of upward shifting across the threshold.

### Mechanisms: The Toolkit for Reaching a Target

#### 1. Expectations management (walk-down)

Instead of moving earnings up to the forecast, management moves the forecast down. Techniques include cautious guidance, negative commentary on calls, and pre-announcements. Richardson, Teoh, and Wysocki (2004) find walk-downs are more common when firms plan equity issuances or insiders intend to sell. Matsumoto (2002) finds that firms with higher transient institutional ownership and greater implicit-claim exposure are more likely to avoid negative surprises, using both guidance and earnings management. Regulation FD (effective 2000) restricts selective disclosure to analysts, which pushed guidance toward public channels such as earnings releases and calls.

A simple walk-down measure is:

$$WD_t = \frac{F_t^{last} - F_t^{first}}{P_{t-1}}$$

where $F_t^{first}$ is the initial consensus for the period and $F_t^{last}$ is the final consensus before the announcement. A negative value indicates a walk-down.

#### 2. Accrual-based earnings management

Discretionary changes in estimates (allowances, warranties, returns, inventory reserves, useful lives, fair value inputs) shift earnings across periods without changing cash. A **cookie jar reserve** is a liability or allowance deliberately overstated in a strong period and released into income in a weak one, so a release can close a gap. Accruals reverse over time, so a boost now creates a headwind later. The balance sheet constrains accrual capacity: Barton and Simko (2002) find that high net operating assets reduce the likelihood of beating the forecast by managing accruals, because accumulated prior manipulation leaves less room.

#### 3. Real activities manipulation

Operating decisions alter earnings and cash flow directly. Typical forms are price discounts or lenient credit terms to pull sales forward, overproduction to spread fixed costs into inventory, and cuts to R&D, advertising, or SG&A. Roychowdhury (2006) proposed measuring abnormal levels as regression residuals by industry-year:

$$\frac{CFO_t}{A_{t-1}} = \alpha_0 + \alpha_1\frac{1}{A_{t-1}} + \beta_1\frac{S_t}{A_{t-1}} + \beta_2\frac{\Delta S_t}{A_{t-1}} + \varepsilon_t$$



$$\frac{PROD_t}{A_{t-1}} = \alpha_0 + \alpha_1\frac{1}{A_{t-1}} + \beta_1\frac{S_t}{A_{t-1}} + \beta_2\frac{\Delta S_t}{A_{t-1}} + \beta_3\frac{\Delta S_{t-1}}{A_{t-1}} + \varepsilon_t$$



$$\frac{DISX_t}{A_{t-1}} = \alpha_0 + \alpha_1\frac{1}{A_{t-1}} + \beta_1\frac{S_{t-1}}{A_{t-1}} + \varepsilon_t$$

Here $PROD$ is cost of goods sold plus the change in inventory, $DISX$ is discretionary expenses (R&D, advertising, SG&A), $S$ is sales, and $A$ is total assets. Unusually low abnormal cash flow, unusually high abnormal production cost, and unusually low abnormal discretionary expense suggest real earnings management. Composite scores combining these residuals vary across studies. Cohen, Dey, and Lys (2008) report a shift from accrual-based to real earnings management after the Sarbanes-Oxley Act (SOX), consistent with accrual manipulation becoming riskier.

#### 4. Classification shifting and street earnings

Management can move recurring expenses into special items or other lines that analysts exclude, raising "core" or "street" earnings without changing GAAP net income. McVay (2006) models expected core earnings and finds that unexpected core earnings are associated with income-decreasing special items, consistent with shifting. Analyst exclusions vary and may not be explained transparently (Doyle, Lundholm, and Soliman 2003; Bradshaw and Sloan 2002).

#### 5. Tax expense management

Because the interim tax provision uses an estimated annual effective rate, late-period changes in that estimate or in valuation allowances and tax reserves can move EPS. Dhaliwal, Gleason, and Mills (2004) find that firms use the tax line as a "last chance" lever to meet or beat forecasts.

#### 6. Share count and rounding

Share repurchases reduce the weighted-average share count and raise EPS. Hribar, Jenkins, and Johnson (2006) find that firms repurchasing shares are more likely to meet or beat forecasts that they would otherwise have missed. Reported EPS is rounded to the nearest cent, so a pre-rounding EPS of $0.995 prints as $1.00. Das and Zhang (2003) find evidence of rounding-up behavior around earnings thresholds.

#### 7. Revenue timing and transaction structuring

Quarter-end shipments, bill-and-hold arrangements, side agreements, channel stuffing, and recognizing revenue before control transfers pull earnings forward. These are the most common vehicles in enforcement actions because they affect both revenue and earnings.

| Mechanism | Primary Line Affected | Observable Trace | Main Detection Tool | Future Cost |
| --- | --- | --- | --- | --- |
| Walk-down | Forecast, not earnings | Falling consensus into the announcement | Revision analysis | Lower credibility if repeated |
| Reserve release | Cost of sales, SG&A, other income | Falling reserves; low utilization | Reserve rollforward | Reserve exhausted |
| Estimate changes | Depreciation, bad debt, warranty | Rate changes near the target | Policy comparison | Reversal or catch-up |
| Real activity | Discretionary expense, inventory, margin | Lower SG&A or R&D; high production relative to sales | Roychowdhury residuals | Real economic damage |
| Classification shifting | Core versus special items | Rising recurring special items | McVay-type models | Credibility; SEC comments |
| Tax management | Tax expense | Quarter-end drop in effective rate | Rate reconciliation | Reversal; audit adjustments |
| Buyback | Denominator | Heavy repurchase in the quarter | Share count tracking | Cash and leverage cost |
| Revenue timing | Revenue and receivables | Q4 spike; receivables growth exceeding sales growth | Receivables-to-sales tests | Next-period shortfall |

### Worked Example: Harlow Systems EPS Bridge

This is a hypothetical manufacturer. Consensus EPS for the quarter is $1.00. Pre-managed net income is $96.0M on 100.0M weighted-average shares, so pre-managed EPS is $0.96 and the gap is $0.04. The tax rate is 25%.

Levers deployed:

1. Release $2.0M (pre-tax) of an allowance judged "no longer needed" (accrual lever).
2. Defer $2.0M (pre-tax) of advertising spending into the next quarter (real-activity lever).
3. Release $0.5M (after-tax) of a tax reserve through a lower estimated annual effective rate (tax lever).
4. Complete a share repurchase that reduces the weighted-average share count by 0.5M (denominator lever).

| Step | Net Income ($M) | Weighted Shares (M) | EPS ($) | Forecast Error ($) |
| --- | --- | --- | --- | --- |
| Pre-managed | 96.00 | 100.0 | 0.960 | -0.040 |
| Reserve release (+1.50 after tax) | 97.50 | 100.0 | 0.975 | -0.025 |
| Advertising deferral (+1.50 after tax) | 99.00 | 100.0 | 0.990 | -0.010 |
| Tax reserve release (+0.50) | 99.50 | 100.0 | 0.995 | -0.005 |
| Share repurchase | 99.50 | 99.5 | 1.000 | 0.000 |

Verification using the EPS equation: $\dfrac{96.0 + 0.75(2.0 + 2.0) + 0.5}{100.0 - 0.5} = \dfrac{99.5}{99.5} = 1.000$.

All $0.04 of the gap is discretionary: 1.5 cents from the reserve, 1.5 cents from the advertising deferral, 0.5 cents from the tax line, and 0.5 cents from the denominator. The result is a zero forecast error, a just-meet outcome. Because reported EPS rounds to the cent, an unrounded $0.995 would also print as $1.00, so the buyback step is shown only to land exactly on the target.

**Consequences for the next period:** the allowance is smaller, the deferred advertising must be incurred or the brand loses momentum, the tax reserve is gone, and the next consensus will probably be higher. The same firm now needs a larger discretionary contribution to repeat the result.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 330" width="540" height="330" role="img" font-family="sans-serif" font-size="11">
<title>Harlow EPS Bridge (svg_diagram)</title>
<text x="270" y="22" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Harlow EPS Bridge, USD per share, axis truncated at 0.95 (svg_diagram)</text>
<line x1="30" y1="260" x2="520" y2="260" stroke="#888888" stroke-width="1" />
<rect x="40" y="226.67" width="60" height="33.33" fill="#4C78A8" />
<text x="70" y="220" text-anchor="middle" fill="currentColor">0.960</text>
<rect x="120" y="176.67" width="60" height="50" fill="#F58518" />
<text x="150" y="170" text-anchor="middle" fill="currentColor">+0.015</text>
<rect x="200" y="126.67" width="60" height="50" fill="#F58518" />
<text x="230" y="120" text-anchor="middle" fill="currentColor">+0.015</text>
<rect x="280" y="110" width="60" height="16.67" fill="#F58518" />
<text x="310" y="104" text-anchor="middle" fill="currentColor">+0.005</text>
<rect x="360" y="93.33" width="60" height="16.67" fill="#F58518" />
<text x="390" y="80" text-anchor="middle" fill="currentColor">+0.005</text>
<rect x="440" y="93.33" width="60" height="166.67" fill="#54A24B" />
<text x="470" y="80" text-anchor="middle" fill="currentColor">1.000</text>
<line x1="30" y1="93.33" x2="520" y2="93.33" stroke="#E45756" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="32" y="87" font-size="10" fill="currentColor">Consensus 1.00</text>
<text x="70" y="278" text-anchor="middle" font-size="10" fill="currentColor">Pre-managed</text>
<text x="150" y="278" text-anchor="middle" font-size="10" fill="currentColor">Reserve</text>
<text x="150" y="291" text-anchor="middle" font-size="10" fill="currentColor">release</text>
<text x="230" y="278" text-anchor="middle" font-size="10" fill="currentColor">Expense</text>
<text x="230" y="291" text-anchor="middle" font-size="10" fill="currentColor">deferral</text>
<text x="310" y="278" text-anchor="middle" font-size="10" fill="currentColor">Tax</text>
<text x="310" y="291" text-anchor="middle" font-size="10" fill="currentColor">cushion</text>
<text x="390" y="278" text-anchor="middle" font-size="10" fill="currentColor">Share</text>
<text x="390" y="291" text-anchor="middle" font-size="10" fill="currentColor">buyback</text>
<text x="470" y="278" text-anchor="middle" font-size="10" fill="currentColor">Reported</text>
</svg>

### Worked Example: Discontinuity Test on Forecast Errors

Suppose a sample of $N = 2{,}000$ firm-quarters yields the following hypothetical counts of forecast errors in one-cent intervals:

| FE (cents) | -3 | -2 | -1 | 0 | +1 | +2 | +3 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Observations | 60 | 70 | 80 | 190 | 170 | 110 | 90 |

For the zero-cent interval: expected count is $\tfrac{1}{2}(80 + 170) = 125$ and observed is 190, a difference of 65. With $p = 0.095$ and $q = 0.125$, $\sigma^2 = 171.95 + 54.69 + 23.75 = 250.39$, so $\sigma \approx 15.82$ and $z \approx 4.11$. For the minus-one-cent interval, observed is 80 versus 130 expected, giving $z \approx -4.17$. The excess mass at zero and the deficit just below it are consistent with firms reaching the threshold, though the alternative explanations noted earlier (scaling, selection, asymmetric tax and special-item effects) must be ruled out before inferring manipulation. The data here are illustrative only.

### Detection Framework

#### Red-Flag Indicators

| Indicator | Metric or Test | Interpretation |
| --- | --- | --- |
| JMB frequency | Share of quarters with $0 \le FE \le 0.01$ relative to industry and history | Persistent zero or one-cent beats are unusual |
| Streaks | Long runs of consecutive meets or beats, or of consecutive growth | Pressure to preserve a streak |
| Pre-announcement accruals | Discretionary accruals (modified Jones or performance-matched) positive when pre-managed earnings fall short | Accrual-based shifting |
| Accrual reversal | Positive discretionary accruals followed by negative accruals in subsequent periods | Borrowing from the future |
| Real activity | Abnormal CFO low, abnormal production high, abnormal discretionary expense low | Real earnings management |
| Fourth-quarter concentration | JMB and abnormal items concentrated in Q4 or in periods with the largest gap | Year-end pressure; interim periods are only reviewed, not audited (PCAOB AS 4105) |
| Classification | Recurring "special items"; core margin rising while GAAP margin is flat | Classification shifting |
| Tax line | Effective tax rate falling at period-end relative to prior quarters | Tax lever |
| Revenue quality | Receivables or inventory growing faster than sales; days sales outstanding rising | Revenue pull-forward |
| Share repurchases | Repurchases timed in quarters where pre-managed EPS missed | Denominator lever |
| Net operating assets | High and rising net operating assets (Barton and Simko 2002) | Limited accrual capacity; possible escalation |
| Guidance pattern | Systematic walk-downs preceding announcements, followed by positive surprises | Expectations management |
| Insider activity | Insider sales or equity issuance following a beat | Incentive context |
| Cash versus earnings | Earnings growth without cash flow from operations | Accrual-driven growth |
| Language | Phrases such as "right on the number" and unusually precise earnings targets in internal communications | Intent evidence (requires context) |
| Controls and audit | Material weaknesses, auditor change, or unusual proposed audit adjustments | Control environment |

#### Python Implementation

**Example:**

```python
import numpy as np
import pandas as pd

# ---------- 1. Surprise classification ----------
def classify_surprise(actual: pd.Series, consensus: pd.Series, tick: float = 0.01) -> pd.DataFrame:
    fe = (actual - consensus).round(2)
    return pd.DataFrame({
        "fe": fe,
        "meet_or_beat": fe >= 0,
        "just_meet_or_beat": (fe >= 0) & (fe <= tick),
        "miss": fe < 0,
        "just_miss": (fe < 0) & (fe >= -tick),
    })

demo = classify_surprise(
    pd.Series([1.00, 0.99, 1.02, 0.97]),
    pd.Series([1.00, 1.00, 1.00, 1.00]),
)

# ---------- 2. EPS bridge from pre-managed to reported ----------
def eps_bridge(pre_ni, shares, tax, pretax_levers, aftertax_levers,
               wtd_share_reduction, consensus):
    steps = [("Pre-managed", pre_ni, shares)]
    ni = pre_ni
    for name, amt in pretax_levers.items():
        ni += amt * (1 - tax)
        steps.append((name, ni, shares))
    for name, amt in aftertax_levers.items():
        ni += amt
        steps.append((name, ni, shares))
    steps.append(("Buyback (wtd shares)", ni, shares - wtd_share_reduction))
    df = pd.DataFrame(steps, columns=["step", "net_income_m", "wtd_shares_m"])
    df["eps"] = df["net_income_m"] / df["wtd_shares_m"]
    df["forecast_error"] = df["eps"] - consensus
    return df

bridge = eps_bridge(
    pre_ni=96.0, shares=100.0, tax=0.25,
    pretax_levers={"Reserve release": 2.0, "Expense deferral": 2.0},
    aftertax_levers={"Tax cushion release": 0.5},
    wtd_share_reduction=0.5, consensus=1.00,
)

# ---------- 3. Burgstahler-Dichev standardized difference ----------
def bd_standardized_difference(counts: pd.Series, n_total: int) -> pd.DataFrame:
    """counts: observations per contiguous, sorted interval (index = interval label in cents)."""
    rows = []
    for b in counts.index[1:-1]:
        o, lo, hi = counts[b], counts[b - 1], counts[b + 1]
        p, q = o / n_total, (lo + hi) / n_total
        expected = (lo + hi) / 2
        var = n_total * p * (1 - p) + 0.25 * n_total * q * (1 - q) + n_total * p * q
        sigma = np.sqrt(var)
        rows.append({"bin_cents": b, "observed": o, "expected": expected,
                     "diff": o - expected, "sigma": sigma,
                     "z": (o - expected) / sigma})
    return pd.DataFrame(rows)

counts = pd.Series({-3: 60, -2: 70, -1: 80, 0: 190, 1: 170, 2: 110, 3: 90})
bd = bd_standardized_difference(counts, n_total=2000)

print(demo.to_string())
print(bridge.round(3).to_string(index=False))
print(bd.round(2).to_string(index=False))
```

**Output** (surprise classification; console formatting varies by pandas version):

|  | fe | meet_or_beat | just_meet_or_beat | miss | just_miss |
| --- | --- | --- | --- | --- | --- |
| 0 | 0.00 | True | True | False | False |
| 1 | -0.01 | False | False | True | True |
| 2 | 0.02 | True | False | False | False |
| 3 | -0.03 | False | False | True | False |

**Output** (EPS bridge):

| step | net_income_m | wtd_shares_m | eps | forecast_error |
| --- | --- | --- | --- | --- |
| Pre-managed | 96.0 | 100.0 | 0.960 | -0.040 |
| Reserve release | 97.5 | 100.0 | 0.975 | -0.025 |
| Expense deferral | 99.0 | 100.0 | 0.990 | -0.010 |
| Tax cushion release | 99.5 | 100.0 | 0.995 | -0.005 |
| Buyback (wtd shares) | 99.5 | 99.5 | 1.000 | 0.000 |

**Output** (discontinuity test):

| bin_cents | observed | expected | diff | sigma | z |
| --- | --- | --- | --- | --- | --- |
| -2 | 70 | 70.0 | 0.0 | 10.25 | 0.00 |
| -1 | 80 | 130.0 | -50.0 | 11.99 | -4.17 |
| 0 | 190 | 125.0 | 65.0 | 15.82 | 4.11 |
| 1 | 170 | 150.0 | 20.0 | 15.65 | 1.28 |
| 2 | 110 | 130.0 | -20.0 | 13.22 | -1.51 |

#### Detection Workflow

1. **Build the expectation dataset.** Capture the consensus at multiple dates (initial, last before announcement), the actual as reported by the vendor, and the GAAP figure. Reconcile vendor "actuals" to GAAP to see what was excluded.
2. **Measure the pre-managed gap.** Estimate normal accruals and abnormal real activities, then compute earnings before those components. Test whether firms with the largest pre-managed gaps show the largest discretionary adjustments.
3. **Test the distribution.** Apply the standardized-difference test to the firm, industry, or auditor population.
4. **Trace levers.** Compare the period with prior quarters on reserve utilization, effective tax rate, discretionary expense, share count, receivables, and special items.
5. **Test for reversal.** Examine whether the benefit disappears in the next one to four quarters.
6. **Cross-check intent and documents.** Review internal forecasts, bonus calculations, board materials, and communications around the close.

### Regulatory and Standards Framework

Standards and rules change over time and differ by jurisdiction. Verify requirements for the relevant period.

| Area | Provision | Relevance |
| --- | --- | --- |
| EPS computation | ASC 260 (US GAAP); IAS 33 (IFRS) | Weighted-average shares, treatment of repurchases and dilutive securities |
| Interim reporting | ASC 270 and ASC 740-270; IAS 34 | Interim periods are treated as integral to the annual period; the estimated annual effective tax rate method governs interim tax |
| Estimates versus errors | ASC 250; IAS 8 | Unsupported estimate changes may be errors requiring restatement rather than prospective changes in estimate |
| Revenue recognition | ASC 606; IFRS 15 | Revenue recognized when control transfers; bill-and-hold and side agreements need specific criteria |
| Reserves | ASC 450-20; IAS 37; SEC SAB Topic 5.P | Reserves must be supportable and used only for their stated purpose |
| Non-GAAP measures | SEC Regulation G and Item 10(e) of Regulation S-K; Form 8-K Item 2.02; SEC staff Compliance and Disclosure Interpretations | Reconciliation to GAAP required; measures may not be misleading, for example by excluding normal recurring operating expenses |
| Selective disclosure | Regulation FD (effective 2000) | Material nonpublic information may not be disclosed selectively to analysts |
| Materiality | SAB 99 (Topic 1.M) | Qualitative factors include whether a misstatement masks a change in earnings or hides a failure to meet analysts' consensus expectations |
| Antifraud and controls | Exchange Act Section 10(b) and Rule 10b-5; Section 13(a); Section 13(b)(2)(A) and (B) | Fraud, accurate reports, books and records, internal accounting controls |
| Certification and clawback | SOX Sections 302, 906, and 304; Exchange Act Rule 10D-1 and related listing standards | Officer certification; recovery of compensation after certain restatements |
| Audit standards | PCAOB AS 2401 and AS 2110; ISA 240; PCAOB AS 4105 for interim review | Pressure to meet third-party expectations is a recognized fraud risk factor; interim periods are reviewed, not audited |

### Illustrative Enforcement Cases

These cases are summarized from public SEC releases and press coverage; verify amounts and allegations against primary documents before relying on them. Settlements were generally without admitting or denying findings.

| Case | Alleged Conduct | Reported Outcome |
| --- | --- | --- |
| Dell Inc. (SEC, 2010) | Failed to disclose substantial exclusivity payments from a supplier that were used to meet analyst targets; used reserves to manage results over multiple years | Settlement of about $100M for the company; individual executives also paid penalties |
| Diebold Inc. (SEC, 2010) | Improper revenue recognition and top-side adjustments to meet analyst forecasts | Settlement of about $25M |
| Under Armour (SEC, 2021) | Revenue pulled forward from a subsequent quarter to meet guidance and growth expectations | Settlement of about $9M |
| Bristol-Myers Squibb (SEC, 2004) | Channel stuffing and reserve manipulation to meet targets | Settlement of about $150M |
| HealthSouth (SEC, 2003) | Years of overstated earnings alleged to keep results in line with Wall Street expectations | Civil and criminal actions; initial SEC complaint alleged overstatement of at least $1.4B [Unverified: confirm magnitude] |

Recurring patterns: reliance on reserves, revenue timing, top-side entries, undisclosed financial arrangements, and explicit internal references to hitting analyst numbers.

### Distinguishing Legitimate Performance from Managed Outcomes

| Question | Supports Legitimacy | Raises Concern |
| --- | --- | --- |
| Does the beat reflect revenue and margin drivers? | Volume, price, mix, cost savings documented | Beat equals the size of a reserve release or timing item |
| Are the same estimation methods applied over time? | Consistent methods; changes explained by new facts | Changes timed to gaps in earnings |
| Do beats correlate with accrual reversal? | Little subsequent reversal | Following-period shortfalls and negative accruals |
| Is guidance reasonable ex ante? | Guidance consistent with internal forecasts | Guidance set below internal forecasts with consistent positive surprises |
| Are discretionary cuts value-consistent? | Cuts follow strategy and returns analysis | Cuts concentrated at quarter-end and later reversed |
| Is classification stable? | Items classified consistently over time | Recurring costs moved to special items |
| Is disclosure transparent? | Clear reconciliation and explanations | Vague or shifting non-GAAP definitions |
| Is the distribution plausible? | Surprises spread smoothly | Excess at exactly zero or one cent |

A single beat is weak evidence. Persistent patterns, concentration at the margin, coincident reversal, and documentary evidence of intent are far stronger.

### Investigation and Audit Procedures

1. Define the period and the consensus at multiple dates, and record all guidance and public commentary.
2. Reconcile reported street earnings to GAAP and identify each excluded item.
3. Estimate pre-managed earnings and the gap to consensus for each period.
4. Test each lever: reserve rollforwards, estimate changes, effective tax rate rationale, discretionary expense trends, share repurchase timing, revenue cutoff, and returns after period-end.
5. Perform journal entry testing for manual, top-side, late, round, and privileged-user entries near period-end.
6. Analyze accruals, real-activity residuals, and subsequent reversals.
7. Review bonus plans and compensation targets for earnings sensitivity.
8. Review board and audit committee materials, forecast models, emails, and call preparation documents.
9. Evaluate qualitative materiality (SAB 99) and decide whether an estimate change or an error is involved (ASC 250; IAS 8).
10. Document findings and conduct interviews under counsel's direction where legal exposure exists.

### Remediation and Control Design

- Independent review of significant estimates by personnel who do not report to those measured on earnings.
- Look-back reviews comparing prior reserves and estimates to actual outcomes, with directional bias analysis.
- Restrictions and approvals for manual and top-side entries at period-end.
- Audit committee oversight of the earnings-to-consensus bridge and any material discretionary items.
- Compensation design that limits payouts sensitive to single-period earnings, with long-term performance measures and clawback provisions.
- Consistent non-GAAP definitions with disclosed rationale.
- Controls over quarter-end sales activity, side agreements, and cutoff.
- Clear communication policies for guidance and analyst interactions consistent with Regulation FD.
- Whistleblower channels and ethics training addressing pressure to "hit the number."

### Limitations and Pitfalls

- Beating consensus is common and often legitimate, since analyst forecasts are frequently set conservatively. Industry trackers commonly report that roughly 70 to 80 percent of S&P 500 companies beat consensus EPS in a typical quarter [Unverified: varies by period, vendor, and index], so base rates matter.
- The earnings discontinuity literature is contested, and the observed kink can partly reflect scaling, selection, and asymmetric tax or special-item effects.
- Discretionary accrual and real-activity models are noisy, produce false positives (especially for restructuring or high-growth firms), and indicate risk, not proof.
- Vendor definitions of actual earnings and consensus vary, and the choice of mean, median, or timing can change the classification of a result.
- Hindsight bias affects reviewers. Evaluate what information was available when estimates and decisions were made.
- Case details reported in secondary sources may differ from primary SEC documents.
- Behavior and regulatory enforcement priorities change over time and vary by jurisdiction.

**Key Points**

- Meeting or beating analyst expectations is rewarded by markets and contracts, which creates an incentive to close small gaps through discretion.
- The gap framework $G_t = F_t - EPS_t^{pre}$ with a limited discretion capacity explains why managed outcomes cluster at zero or one cent above consensus.
- Levers include walk-down of expectations, accrual and reserve manipulation, real activity changes, classification shifting, tax expense adjustments, share repurchases, rounding, and revenue timing.
- Accrual-based benefits reverse, real-activity changes can damage long-term value, and benefit capacity depletes, so repeated use is costly.
- Detection combines distributional tests (Burgstahler-Dichev), accrual and real-activity models, lever-by-lever tracing, reversal tests, and documentary evidence.
- Standards and regulation (ASC 250, ASC 606, ASC 740-270, Regulation G, Regulation FD, SAB 99, Rule 10b-5, SOX) constrain these practices, and SAB 99 explicitly treats hiding a failure to meet analyst consensus as a qualitative materiality factor.
- Statistical evidence identifies risk; intent and misstatement are established through documentary, testimonial, and transaction-level evidence.

**Conclusion**

Analyst consensus works as a reference point that investors, boards, and compensation committees use to judge performance, so small shortfalls create disproportionate pressure. Managers respond with a layered toolkit that ranges from lowering the target to shifting accruals, adjusting operations, reclassifying costs, managing the tax line, and altering the share count, with outright misreporting at the extreme. A forensic analyst's task is to separate genuine outperformance from outcomes that were engineered. The most informative tests combine the pre-managed gap, lever-specific tracing, reversal patterns, distributional anomalies at the threshold, and contemporaneous documents, all judged against the relevant accounting standards and qualitative materiality guidance.

**Related Topics**

- Big bath accounting and cookie jar reserves
- Discretionary accrual models (Jones, modified Jones, performance-matched) and accrual quality
- Real earnings management and its long-term valuation effects
- Classification shifting, core earnings, and non-GAAP reporting
- Revenue recognition manipulation, channel stuffing, and bill-and-hold arrangements
- Earnings guidance, analyst behavior, and expectations management
- Income smoothing and earnings persistence
- Tax expense and valuation allowance management
- Share repurchases and EPS accretion
- Beneish M-score and Dechow F-score misstatement prediction
- Journal entry testing and data analytics in forensic accounting
- SEC enforcement, SOX certification, and compensation clawbacks
- Auditor responsibilities for fraud risk, estimates, and interim reviews
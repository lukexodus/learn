## Event Study Methodology


### Purpose and Forensic Context

An **event study** is a statistical technique that measures the effect of a specific, identifiable event on the value of a security (or a portfolio of securities) by comparing observed returns around the event with the returns that would have been expected had the event not occurred. The method rests on the premise that, in a reasonably efficient market, the price reaction to new, value-relevant information is reflected quickly, so the **abnormal return** in a short window isolates the market's valuation of that information.

In financial accounting and forensic work, event studies are used for:

1. **Securities fraud and class-action litigation.** Establish whether a corrective disclosure (restatement, SEC action, short-seller report, earnings miss) caused a statistically significant price decline, and whether a misrepresentation had **price impact**.
2. **Market efficiency analysis.** Assess whether the security traded in an efficient market (relevant to the fraud-on-the-market presumption of reliance under *Basic v. Levinson*) by testing whether prices respond promptly to news.
3. **Damages quantification.** Estimate the per-share artificial inflation, the out-of-pocket loss, and aggregate damages via a damages-per-share ledger and trading models.
4. **Materiality of accounting disclosures.** Measure investor reaction to restatements, going-concern opinions, internal control weakness disclosures, auditor changes, and goodwill impairments.
5. **Insider trading and leakage analysis.** Detect abnormal returns or volume before public announcements.
6. **Regulatory, M&A, and antitrust matters.** Estimate announcement effects, merger-related price effects, and spillover effects on rivals.
7. **Earnings-quality research.** Evaluate the information content of accounting numbers (earnings response coefficients).

**Key Points**

- An event study identifies a *statistical association in time* between an event and a price movement. Causal attribution requires additional analysis of what information was released and whether other news confounded the window.
- Statistical significance is judged against the stock's normal variability; economic magnitude and the nature of the news must also be considered.
- Event studies are routinely contested in litigation, so every design choice (window, model, benchmark, test) must be documented and subjected to robustness checks.

---

### Conceptual Framework

#### Information, Efficiency, and Price Reaction

The Efficient Market Hypothesis (EMH) in its **semi-strong form** states that prices fully and quickly reflect all publicly available information. Under this premise, the stock price change on the day new public information arrives is the market's estimate of the change in firm value attributable to that information, net of general market movements.

#### Key Terms

| Term | Definition |
| --- | --- |
| Event date ($\tau=0$) | The date the information first became public (or the first trading day on which it could be incorporated) |
| Event window | The period over which the price reaction is measured, $[\tau_1,\tau_2]$ |
| Estimation window | A clean, non-event period used to estimate the normal-return model parameters |
| Normal (expected) return | The return expected absent the event, from the benchmark model |
| Abnormal return (AR) | Actual return minus normal return |
| Cumulative abnormal return (CAR) | Sum of abnormal returns across the event window |
| Price impact | A statistically significant price movement attributable to specific information |

#### Event Study Timeline

```mermaid
flowchart LR
    A["Estimation window<br/>e.g., t = -250 to -31"] --> B["Gap<br/>(optional buffer)"]
    B --> C["Pre-event window<br/>t = -30 to -2<br/>(leakage check)"]
    C --> D["Event window<br/>t = -1 to +1<br/>(or day 0 only)"]
    D --> E["Post-event window<br/>t = +2 to +30<br/>(drift/reversal check)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220" width="700" height="220" font-family="Arial, Helvetica, sans-serif">
<title>Event Study Windows (svg_diagram)</title>
<rect x="0" y="0" width="700" height="220" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Event Study Windows (svg_diagram)</text>
<line x1="30" y1="110" x2="670" y2="110" stroke="#444444" stroke-width="2" />
<rect x="40" y="85" width="270" height="50" fill="#9bb7d4" fill-opacity="0.55" stroke="#2f5f98" stroke-width="1.5" />
<text x="175" y="106" text-anchor="middle" font-size="12" fill="#222222">Estimation window</text>
<text x="175" y="123" text-anchor="middle" font-size="11" fill="#333333">fit normal-return model</text>
<rect x="320" y="85" width="80" height="50" fill="#e8e8e8" stroke="#888888" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="360" y="114" text-anchor="middle" font-size="11" fill="#333333">Gap</text>
<rect x="410" y="85" width="120" height="50" fill="#f4d58d" fill-opacity="0.7" stroke="#b8860b" stroke-width="1.5" />
<text x="470" y="106" text-anchor="middle" font-size="12" fill="#222222">Pre-event</text>
<text x="470" y="123" text-anchor="middle" font-size="11" fill="#333333">leakage check</text>
<rect x="540" y="85" width="50" height="50" fill="#e8a9a0" fill-opacity="0.8" stroke="#c0392b" stroke-width="2" />
<text x="565" y="106" text-anchor="middle" font-size="11" fill="#222222">Event</text>
<text x="565" y="123" text-anchor="middle" font-size="11" fill="#222222">window</text>
<rect x="600" y="85" width="60" height="50" fill="#b9d9b0" fill-opacity="0.7" stroke="#3b7a2e" stroke-width="1.5" />
<text x="630" y="106" text-anchor="middle" font-size="11" fill="#222222">Post-</text>
<text x="630" y="123" text-anchor="middle" font-size="11" fill="#222222">event</text>
<line x1="565" y1="135" x2="565" y2="165" stroke="#c0392b" stroke-width="1.5" />
<text x="565" y="182" text-anchor="middle" font-size="12" fill="#c0392b">Event date (t = 0)</text>
<text x="350" y="205" text-anchor="middle" font-size="11" fill="#555555">Window lengths are illustrative; calendar time runs left to right</text>
</svg>

---

### Step-by-Step Methodology

1. **Define the event and identify the date(s).** Determine precisely what information was disclosed, by whom, when, and through which channel. Use primary sources (SEC filings, press releases, newswire timestamps, call transcripts).
2. **Determine event timing relative to market hours.** A disclosure after the close affects the *next* trading day's return. Intraday timestamps may support intraday analysis.
3. **Select the event window** and justify its length (see below).
4. **Select the estimation window** and check it is free of contaminating events.
5. **Choose the normal-return model** and benchmark (market index, industry index, or both).
6. **Estimate model parameters** over the estimation window.
7. **Compute abnormal returns** and cumulative abnormal returns.
8. **Test statistical significance** with appropriate tests.
9. **Control for confounding news** on the same dates.
10. **Run robustness checks** (alternative windows, models, benchmarks, nonparametric tests).
11. **Interpret and document** the findings, distinguishing statistics from inferences about causation.

---

### Normal Return Models

#### Market Model

The most common specification regresses the security's return on a market index return over the estimation window:

$$R_{i,t}=\alpha_i+\beta_i R_{m,t}+\varepsilon_{i,t}, \qquad E[\varepsilon_{i,t}]=0,\quad \mathrm{Var}(\varepsilon_{i,t})=\sigma_{\varepsilon_i}^2$$

where $R_{i,t}$ is the return of security $i$ on day $t$ and $R_{m,t}$ is the market return. The abnormal return in the event window is:

$$AR_{i,t}=R_{i,t}-\left(\hat{\alpha}_i+\hat{\beta}_i R_{m,t}\right)$$

The OLS estimates are:

$$\hat{\beta}_i=\frac{\sum_{t}(R_{i,t}-\bar{R}_i)(R_{m,t}-\bar{R}_m)}{\sum_{t}(R_{m,t}-\bar{R}_m)^2}, \qquad \hat{\alpha}_i=\bar{R}_i-\hat{\beta}_i\bar{R}_m$$

and the residual variance is:

$$\hat{\sigma}_{\varepsilon_i}^2=\frac{1}{L_1-2}\sum_{t\in\text{est}}\left(R_{i,t}-\hat{\alpha}_i-\hat{\beta}_iR_{m,t}\right)^2$$

where $L_1$ is the number of observations in the estimation window.

#### Market-Adjusted (Constant-Beta) Model

Assumes $\alpha_i=0$ and $\beta_i=1$:

$$AR_{i,t}=R_{i,t}-R_{m,t}$$

It requires no estimation window but is crude for stocks whose beta differs materially from one.

#### Constant Mean Return Model

$$AR_{i,t}=R_{i,t}-\bar{R}_i$$

Simple, but ignores market-wide movements; generally less powerful than the market model unless the market explains little variation.

#### Multifactor Models

| Model | Specification | Notes |
| --- | --- | --- |
| Market + industry | $R_{i,t}=\alpha_i+\beta_{i}R_{m,t}+\gamma_i R_{ind,t}+\varepsilon_{i,t}$ | Common in litigation; controls for sector news |
| Fama-French three-factor | $R_{i,t}-R_{f,t}=\alpha_i+\beta_i(R_{m,t}-R_{f,t})+s_iSMB_t+h_iHML_t+\varepsilon_{i,t}$ | Adds size and value factors |
| Carhart four-factor | Adds momentum (UMD) | Useful over longer horizons |
| Fama-French five-factor | Adds profitability and investment factors | Longer horizons |

#### Other Approaches

- **Matched-firm or control-portfolio benchmarks.** Match on size, book-to-market, and industry; compute the difference between the event firm's return and the benchmark's return. Common in long-horizon studies.
- **Synthetic control.** A weighted combination of peers is chosen to track the event firm before the event.
- **Mean-adjusted with GARCH errors.** Accommodates time-varying volatility.

**Key Points**

- Model choice matters most when the event firm has high beta, high idiosyncratic volatility, or concentrated industry exposure.
- Industry indexes should *exclude* the event firm to avoid mechanical correlation; for a firm with large index weight, the effect can be material.
- Thinly traded securities require adjustments (e.g., Scholes-Williams or Dimson betas) for nonsynchronous trading bias.

---

### Windows

#### Estimation Window

- Typically **120-250 trading days** ending before the event window, with an optional gap (e.g., 10-30 days) to avoid contamination.
- Should be free of unusual company-specific news; if not, exclude those days or model them with dummy variables.
- In securities litigation, the estimation window often spans the **class period** or a clean pre-class period; some analyses use a rolling or extended window to estimate residual volatility. [Inference: choice depends on the stability of the firm's risk profile; a stable beta supports a longer window.]

#### Event Window

| Window | Typical Use |
| --- | --- |
| Day 0 only $[0,0]$ | Clean, precisely timed announcement |
| $[0,+1]$ | After-hours announcements affecting the next day |
| $[-1,+1]$ | Allows for minor leakage and delayed reaction |
| $[-5,+5]$ | Slowly disseminated or ambiguous news |
| $[-30,-2]$ | Information leakage and insider trading checks |
| $[+2,+60]$ | Post-event drift or reversal (longer-horizon) |

Longer windows *increase* the chance of capturing the effect but *reduce statistical power* and *increase confounding risk*, because the cumulative variance grows with window length while the signal does not. Intraday event studies shrink the window further, using minute-level price data around a timestamped announcement.

---

### Computing Abnormal Returns

#### Abnormal Return and Cumulative Abnormal Return

$$AR_{i,t}=R_{i,t}-E\left[R_{i,t}\mid X_t\right]$$



$$CAR_i(\tau_1,\tau_2)=\sum_{t=\tau_1}^{\tau_2}AR_{i,t}$$

#### Buy-and-Hold Abnormal Return (BHAR)

For longer horizons, compounding matters:

$$BHAR_i(\tau_1,\tau_2)=\prod_{t=\tau_1}^{\tau_2}\left(1+R_{i,t}\right)-\prod_{t=\tau_1}^{\tau_2}\left(1+R_{b,t}\right)$$

where $R_{b,t}$ is the benchmark return. BHAR reflects an investor's actual experience, but it is more sensitive to skewness and benchmark choice.

#### Multiple Securities (Cross-Sectional Aggregation)

For $N$ events, the average abnormal return and cumulative average abnormal return are:

$$AAR_t=\frac{1}{N}\sum_{i=1}^{N}AR_{i,t}, \qquad CAAR(\tau_1,\tau_2)=\sum_{t=\tau_1}^{\tau_2}AAR_t$$

When events are aligned in **event time** (each firm's $t=0$ is its own event date), aggregation is straightforward. If events cluster in **calendar time**, cross-sectional correlation of abnormal returns must be addressed.

#### Returns Convention

- **Simple returns:** $R_t=\dfrac{P_t+D_t-P_{t-1}}{P_{t-1}}$, where $D_t$ is any dividend.
- **Log returns:** $r_t=\ln\left(\dfrac{P_t+D_t}{P_{t-1}}\right)$. Log returns aggregate additively over time. In practice, results rarely differ for small daily moves.
- Adjust prices for **splits and dividends** and use closing prices from a consistent, reliable source.

---

### Statistical Testing

#### Test for a Single Security (Single-Event Test)

Under the null hypothesis that the event has no effect, the abnormal return on day $t$ is approximately normal with mean zero. The **forecast-error variance** accounts for estimation error in the market-model parameters:

$$\sigma^2(AR_{i,t})=\hat{\sigma}_{\varepsilon_i}^2\left[1+\frac{1}{L_1}+\frac{(R_{m,t}-\bar{R}_m)^2}{\sum_{s\in\text{est}}(R_{m,s}-\bar{R}_m)^2}\right]$$

A common simplification uses $\hat{\sigma}_{\varepsilon_i}$ (the residual standard deviation), which is accurate when $L_1$ is large. The test statistic is:

$$t_{AR}=\frac{AR_{i,t}}{\hat{\sigma}(AR_{i,t})}$$

compared against a Student's $t$ distribution with $L_1-2$ degrees of freedom.

For the CAR over $L_2=\tau_2-\tau_1+1$ days (ignoring the parameter-estimation correction):

$$\mathrm{Var}\left(CAR_i\right)\approx L_2\,\hat{\sigma}_{\varepsilon_i}^2, \qquad t_{CAR}=\frac{CAR_i(\tau_1,\tau_2)}{\hat{\sigma}_{\varepsilon_i}\sqrt{L_2}}$$

**Critical values (two-tailed, large degrees of freedom).**

| Significance level | Critical $|t|$ |

|---|---|

| 10% | 1.645 |

| 5% | 1.960 |

| 1% | 2.576 |

Litigation practice commonly uses the **95% confidence level** (two-tailed) as the threshold for statistical significance, a convention rather than a law of nature.

#### Tests for Multiple Events (Cross-Sectional Tests)

| Test | Statistic | Strength | Weakness |
| --- | --- | --- | --- |
| Parametric $t$-test (Brown-Warner) | $\dfrac{AAR}{\hat{s}_{AAR}/\sqrt{N}}$ | Simple | Sensitive to event-induced variance increases |
| Patell (standardized AR) | Aggregate standardized ARs | Equal weight to each firm | Over-rejects when event raises variance |
| Boehmer-Musumeci-Poulsen (BMP) | Standardized cross-sectional $t$ | Robust to event-induced variance | Assumes cross-sectional independence |
| Kolari-Pynnönen | BMP adjusted for cross-correlation | Handles clustered events | Requires estimating average correlation |
| Sign test | Fraction of positive ARs | Robust to outliers and non-normality | Lower power; ignores magnitude |
| Wilcoxon signed-rank | Ranks of ARs | Robust, uses magnitude | Assumes symmetry |
| Corrado rank test | Ranks across estimation + event window | Robust to non-normality | Rank-based interpretation |

The BMP statistic is, with standardized abnormal returns $SAR_i=AR_i/\hat{\sigma}(AR_i)$:

$$t_{BMP}=\frac{\overline{SAR}}{\hat{s}_{SAR}/\sqrt{N}}, \qquad \overline{SAR}=\frac{1}{N}\sum_{i=1}^{N}SAR_i$$

with $\hat{s}_{SAR}$ the cross-sectional standard deviation of the $SAR_i$.

#### Nonparametric and Simulation-Based Alternatives

- **Empirical (bootstrap) distribution of ARs.** Resample abnormal returns from the estimation window to construct a firm-specific null distribution; compute the share of null ARs at least as extreme as the observed AR.
- **Placebo (randomization) tests.** Apply the event study design to many randomly selected non-event dates for the same firm and compare the observed AR to the placebo distribution. This is especially persuasive when residuals are heavy-tailed.
- **Heteroskedasticity-robust standard errors** or GARCH residuals when volatility clusters.

**Key Points**

- Daily stock returns are fat-tailed; normal-theory $t$ tests may misstate significance. Add a nonparametric or placebo test as a robustness check.
- Statistical power declines as the event window lengthens and as idiosyncratic volatility increases.
- Failure to reject the null does not prove no effect; it may reflect low power, especially for small price moves on volatile stocks.

---

### Worked Example: Single-Firm Event Study

**Scenario.** A company announces after the market close on Day 0 that it will restate three years of revenue. The first trading day reflecting the news is Day +1. The estimation window yields the following market-model results:

| Parameter | Value |
| --- | --- |
| $L_1$ | 250 trading days |
| $\hat{\alpha}$ | 0.0004 |
| $\hat{\beta}$ | 1.20 |
| $\hat{\sigma}_{\varepsilon}$ | 0.018 (1.8% daily) |

Event window observations:

| Day | Firm return $R_i$ | Market return $R_m$ |
| --- | --- | --- |
| 0 | −0.004 | 0.002 |
| +1 | −0.152 | −0.006 |
| +2 | −0.021 | 0.004 |

**Calculation (expected return $=\hat\alpha+\hat\beta R_m$).**

Day 0:

$$E[R]=0.0004+1.20(0.002)=0.0028, \qquad AR_0=-0.004-0.0028=-0.0068$$

Day +1:

$$E[R]=0.0004+1.20(-0.006)=-0.0068, \qquad AR_{+1}=-0.152-(-0.0068)=-0.1452$$

Day +2:

$$E[R]=0.0004+1.20(0.004)=0.0052, \qquad AR_{+2}=-0.021-0.0052=-0.0262$$

**Test statistics (simplified, using $\hat\sigma_\varepsilon$).**

$$t_{AR,+1}=\frac{-0.1452}{0.018}=-8.07$$



$$t_{AR,0}=\frac{-0.0068}{0.018}=-0.38, \qquad t_{AR,+2}=\frac{-0.0262}{0.018}=-1.46$$

**CAR over $[0,+2]$** ($L_2=3$):

$$CAR=-0.0068-0.1452-0.0262=-0.1782$$



$$t_{CAR}=\frac{-0.1782}{0.018\sqrt{3}}=\frac{-0.1782}{0.03118}=-5.72$$

**Output**

| Day | AR | $t$-stat | Significant at 5%? |
| --- | --- | --- | --- |
| 0 | −0.68% | −0.38 | No |
| +1 | −14.52% | −8.07 | Yes |
| +2 | −2.62% | −1.46 | No |
| CAR[0,+2] | −17.82% | −5.72 | Yes |

**Interpretation.**

- The statistically significant decline is concentrated on Day +1, consistent with the after-close timing. The Day 0 result is insignificant, as expected because the market was still open before the disclosure.
- The Day +1 reaction is about 8 residual standard deviations from zero, which is highly unlikely under normal variation.
- The significant CAR[0,+2] is driven almost entirely by Day +1; the narrower window is more informative.
- Before attributing the decline to the restatement, check for same-day confounding news (e.g., guidance cuts, analyst downgrades, litigation, macro announcements). [Inference: with a drop this large and a clearly timed disclosure, the restatement is the most plausible primary driver, but this depends on the absence of confounding information.]

---

### Worked Example: Python Implementation

The sketch below estimates a market model and computes AR, CAR, and test statistics. API behavior may vary by library version.

```python
import numpy as np
import pandas as pd
import statsmodels.api as sm
from scipy import stats

# Assumes a DataFrame `df` indexed by trading date with columns:
#   'ret'  : firm daily return (dividend-adjusted)
#   'mkt'  : market (or industry-adjusted benchmark) daily return
# plus the trading dates below.
est_start, est_end = "2023-01-03", "2023-12-15"        # estimation window
evt_start, evt_end = "2024-03-14", "2024-03-18"         # event window

est = df.loc[est_start:est_end].dropna()
evt = df.loc[evt_start:evt_end].copy()

# --- 1. Market model over the estimation window ---
X = sm.add_constant(est["mkt"])
ols = sm.OLS(est["ret"], X).fit()
alpha, beta = ols.params["const"], ols.params["mkt"]
sigma = np.sqrt(ols.scale)                 # residual standard error
L1 = len(est)
mkt_bar = est["mkt"].mean()
ss_mkt = ((est["mkt"] - mkt_bar) ** 2).sum()

# --- 2. Abnormal returns in the event window ---
evt["expected"] = alpha + beta * evt["mkt"]
evt["AR"] = evt["ret"] - evt["expected"]

# --- 3. Forecast-error standard deviation (incl. estimation error) ---
evt["se_AR"] = sigma * np.sqrt(1 + 1 / L1 + (evt["mkt"] - mkt_bar) ** 2 / ss_mkt)
evt["t_AR"] = evt["AR"] / evt["se_AR"]
evt["p_AR"] = 2 * (1 - stats.t.cdf(evt["t_AR"].abs(), df=L1 - 2))

# --- 4. CAR and its test (simple variance approximation) ---
L2 = len(evt)
car = evt["AR"].sum()
t_car = car / (sigma * np.sqrt(L2))
p_car = 2 * (1 - stats.t.cdf(abs(t_car), df=L1 - 2))

print(evt[["ret", "mkt", "expected", "AR", "t_AR", "p_AR"]].round(4))
print(f"CAR = {car:.4f}, t = {t_car:.2f}, p = {p_car:.4g}")

# --- 5. Placebo (empirical) check using estimation-window residuals ---
resid = ols.resid.values
rng = np.random.default_rng(7)
B = 20_000
placebo_car = np.array([
    rng.choice(resid, size=L2, replace=True).sum() for _ in range(B)
])
p_emp = (1 + (np.abs(placebo_car) >= abs(car)).sum()) / (B + 1)
print(f"Empirical (bootstrap) p-value for CAR: {p_emp:.4f}")
```

**Notes**

- The first-order check is whether the estimated beta and residual volatility are stable across sub-periods of the estimation window.
- The bootstrap above resamples i.i.d. residuals; if volatility clusters, a GARCH or block-resampling approach is more appropriate.
- Save the data extract, window definitions, model output, and code in the workpapers for replication.

---

### Securities Litigation Applications

#### Price Impact and the *Basic* Presumption

Under the fraud-on-the-market theory, investors in an efficient market are presumed to rely on the integrity of the market price. Event studies are used to show (or rebut) that:

1. The security traded in an **efficient market** (e.g., by testing responsiveness to news).
2. The **misrepresentation** (or the corrective disclosure) had a statistically significant **price impact**.

Cammer factors (average weekly trading volume, analyst coverage, market makers, eligibility to file Form S-3, and *cause-and-effect* relationship between news and price) and Krogman factors (market capitalization, bid-ask spread, float) are often used. The cause-and-effect factor is typically tested with an event study on a set of identified news days. [Legal tests and their application vary by jurisdiction; consult counsel.]

#### Front-End vs. Back-End Price Impact

- **Front-end impact:** a price increase when the misstatement was made. Often hard to detect, because misstatements may *maintain* an already inflated price (the "price maintenance" theory) rather than raise it.
- **Back-end impact:** the price decline when the truth is revealed through a corrective disclosure. This is the primary evidence in most cases.

The *Halliburton II* decision allows defendants to rebut the presumption of reliance at class certification with evidence of no price impact; *Goldman Sachs v. Arkansas Teacher Retirement System* emphasizes that the generic nature of a statement is relevant to the inflation-maintenance inquiry. [Legal developments evolve; verify current case law.]

#### Disaggregating Confounding Information

When a disclosure bundles several items of news (e.g., a restatement plus a guidance cut), the event study yields only the *total* abnormal return. Approaches to apportioning include:

- Analysis of intraday prices and timestamps of each separate piece of news.
- Analyst reports and market commentary that explain the reaction.
- Comparison with peers' reactions to the confounding component.
- Valuation-based estimation of what portion of the decline is attributable to the fraud-related information.
- Regression of the abnormal return on the news content characteristics across multiple events.

#### Damages: Inflation Ribbon and Per-Share Damages

**Artificial inflation** is the difference between the observed price and the but-for price that would have prevailed without the misrepresentation:

$$I_t=P_t^{\text{actual}}-P_t^{\text{but-for}}$$

The **inflation ribbon** is the time series of $I_t$ across the class period. It is often constructed backwards from the corrective-disclosure price drops:

$$I_{\text{before disclosure}}=I_{\text{after disclosure}}+\left(\text{Fraud-related price decline}\right)$$

Fraud-related price decline $=$ (dollar price decline attributed to the corrective information) $=-AR\times P_{t-1}$, after removing confounding components.

A purchaser's **per-share out-of-pocket damage** (simplified) is the inflation at purchase minus the inflation at sale (or at the end of the period if still held), subject to the statutory 90-day lookback cap under the PSLRA:

$$D = \min\!\left\{I_{\text{purchase}} - I_{\text{sale}},\; P_{\text{purchase}} - \bar{P}_{90}\right\}$$

where $\bar{P}_{90}$ is the mean trading price over the 90 days following the end of the class period (for holders who retain shares). Aggregate damages require a **trading model** (proportional, two-trader, multi-trader) that estimates how many shares purchased during the class period were held through the corrective disclosures.

**Example.** If the fraud-related price decline on a corrective-disclosure date is $4.20 and the stock traded at $31.00 beforehand, inflation of $4.20 per share is attributed to the period preceding the disclosure (assuming constant inflation). A purchaser who bought at $30.50 and held through the disclosure has per-share damages of up to $4.20 (subject to the lookback cap and any prior inflation changes). A purchaser who sold before the disclosure and with no inflation change between purchase and sale has no out-of-pocket loss under this approach.

---

### Other Accounting and Forensic Applications

| Application | What Is Measured | Typical Design Notes |
| --- | --- | --- |
| Restatement announcements | Price reaction and volume surge | Compare *revenue-related* vs. non-revenue restatements; fraud-related restatements generally show larger declines |
| Auditor resignation/dismissal | Reaction to auditor change (8-K Item 4.01) | Confounded by concurrent bad news |
| Going-concern opinion | Market reaction to the opinion release | Often anticipated; check pre-event drift |
| Goodwill impairment | Reaction at the announcement or the 10-K | Information may be partially pre-empted by earnings pre-release |
| Internal control weakness (SOX 404) | Reaction to adverse ICFR opinion | Compare with firm-specific risk indicators |
| SEC enforcement/comment letters | Reaction at the litigation release or Wells notice | Disentangle reputational vs. fine effects |
| Short-seller report | Abnormal return after publication | Consider possible price manipulation arguments; separate temporary from permanent components |
| Earnings announcement | Earnings response coefficient (ERC) | Regress CAR on unexpected earnings |
| Insider trading | Pre-announcement run-up and abnormal volume | Combine with options market data |
| M&A announcements | Target and acquirer CARs | Use longer windows if information leaked |
| Rival or spillover (contagion) effects | Competitors' CARs | Tests disclosure-related information transfer |

#### Earnings Response Coefficient (ERC)

$$CAR_{i}=a+b\cdot UE_{i}+\varepsilon_i, \qquad UE_i=\frac{\text{Actual EPS}-\text{Expected EPS}}{P_{i,t-1}}$$

The slope $b$ is the ERC, which measures the market's sensitivity to earnings surprises. Expected EPS commonly comes from analyst consensus or a time-series model.

#### Abnormal Volume

Event studies also test **abnormal trading volume**, using a normalized turnover:

$$AV_{i,t}=\frac{V_{i,t}}{S_i}-\overline{\left(\frac{V_i}{S_i}\right)}_{\text{est}}$$

where $V$ is shares traded and $S$ is shares outstanding. Volume anomalies can corroborate information arrival or reveal leakage.

---

### Robustness and Sensitivity Checks

| Check | Purpose |
| --- | --- |
| Alternative event windows | Confirm the result does not hinge on window length |
| Alternative models (market, industry-adjusted, multi-factor) | Confirm independence from benchmark choice |
| Alternative estimation windows | Verify parameter stability |
| Excluding contaminated days in estimation | Avoid biased beta and volatility |
| Thin-trading adjustments | Correct nonsynchronous beta bias |
| Nonparametric/placebo tests | Guard against non-normality |
| Intraday analysis | Pinpoint timing relative to news timestamp |
| Peer-group comparison | Distinguish firm-specific from sector effects |
| Rolling or time-varying volatility | Handle GARCH effects |
| Multiple-comparison considerations | Avoid cherry-picking among many tested dates |

**Key Points**

- *Multiple testing* is a major source of error: if many dates are examined, some will appear significant by chance. At the 5% level, about one in 20 non-event days will show a significant AR. Pre-specify the dates tested and justify them from the disclosure record.
- Results presented to a court should state which dates were selected, how, and why.

---

### Common Pitfalls and Limitations

- **Imprecise event date.** Using the wrong date (e.g., a filing date rather than the first public disclosure) can dilute or misplace the effect.
- **Confounded events.** Several pieces of news on the same day make attribution ambiguous.
- **Contaminated estimation window.** Prior shocks inflate residual volatility, reducing power.
- **Event-induced variance.** If the event itself raises volatility, standard tests over-reject; use BMP or related tests.
- **Cross-sectional correlation (clustering).** Events on the same calendar date share market shocks, which inflates $t$-statistics if ignored.
- **Thin trading and illiquidity.** Stale prices bias betas and delay price reaction.
- **Market inefficiency.** If the market is slow to incorporate information, the event-window reaction understates the total effect; check post-event drift.
- **Leakage and anticipation.** Pre-event drift suggests part of the news was already reflected; the event-window AR understates the full effect.
- **Low power for small effects.** High-volatility stocks need large price moves to reach significance.
- **Price-maintenance difficulty.** Absence of front-end price movement does not alone prove lack of inflation.
- **Overreliance on statistical significance.** Significance thresholds are conventions; report magnitude, confidence intervals, and the economic story.
- **Survivorship and selection bias.** Samples of restatement firms may omit firms that delisted.
- **Benchmark contamination.** An industry index containing the event firm, or peers affected by the same news, biases AR toward zero.
- **Overfitting multi-factor models.** Additional factors may add noise without improving the benchmark for short windows.

---

### Documentation and Evidentiary Considerations

- Specify the event, the source documents, and the exact timestamps used.
- Provide the data source, return definition, dividend and split adjustments, and trading-calendar conventions.
- Report the estimation window, event windows, model specification, parameter estimates with standard errors, and residual diagnostics.
- Present AR, CAR, test statistics, and p-values in a table; show the price chart with the event window marked.
- Document all confounding news reviewed, including dates with no news found.
- Show the robustness checks and be transparent about results that do not support the conclusion.
- Separate facts (price movements), statistical findings (significance), and inferences (cause, materiality, loss causation).
- Acknowledge that admissibility standards (e.g., *Daubert* and Federal Rule of Evidence 702) generally consider testability, error rates, peer review, and general acceptance; application varies by court.

---

### Method Selection Guide

| Situation | Suggested Approach |
| --- | --- |
| One firm, one clearly dated event | Market (or market + industry) model, day-0/[0,+1] window, single-event $t$-test, placebo check |
| Many firms, events on different dates | AAR/CAAR with BMP or Corrado rank test |
| Many firms, events on the same date | Portfolio method or Kolari-Pynnönen correction for clustering |
| Thinly traded security | Scholes-Williams/Dimson beta; consider longer windows |
| Suspected leakage | Extended pre-event window; abnormal volume; options data |
| Long-horizon outcomes (months to years) | BHAR with matched-firm benchmark; calendar-time portfolio regressions |
| Intraday timing questions | Minute-level returns; timestamped news; short estimation window of intraday data |
| Multiple confounding news items | Intraday analysis; analyst commentary; valuation-based apportionment |
| Non-normal, volatile returns | Bootstrap/placebo tests; GARCH-based standard errors |

---

**Key Points**

- Event studies measure abnormal returns by comparing realized returns with model-based expectations, then test whether the difference exceeds normal variability.
- Good design depends on correct event dating, a clean estimation window, an appropriate benchmark, and a window length that balances power against confounding.
- In securities litigation, event studies support market-efficiency, price-impact, loss-causation, and damages analyses, but they do not by themselves establish materiality, falsity, or intent.
- Robustness checks, nonparametric tests, and transparent documentation are central to defensibility.
- Apportioning a price decline among bundled disclosures is often the most contested part of the analysis.

**Conclusion**

Event study methodology provides a disciplined statistical framework for converting information events into measurable price effects. When applied with precise event timing, appropriate normal-return models, correct significance tests, confounding-news analysis, and thorough robustness checks, it forms a core quantitative tool in securities fraud, restatement, and disclosure-materiality analysis. Its output quantifies *whether and how much* the price moved relative to expectation; establishing *why*, and what it means legally, requires corroborating evidence, valuation reasoning, and legal judgment.

**Related Topics**

- Market Efficiency Testing (Cammer and Krogman Factors)
- Loss Causation and Damages Per Share Models
- Trading Models for Aggregate Damages (Proportional, Two-Trader, Multi-Trader)
- Factor Models: CAPM, Fama-French, and Carhart
- Intraday and High-Frequency Event Studies
- Insider Trading Detection and Abnormal Volume Analysis
- Earnings Response Coefficients and Earnings Quality
- Restatement and Auditor-Change Market Reactions
- GARCH Models and Volatility Clustering
- Synthetic Control and Difference-in-Differences for Damages
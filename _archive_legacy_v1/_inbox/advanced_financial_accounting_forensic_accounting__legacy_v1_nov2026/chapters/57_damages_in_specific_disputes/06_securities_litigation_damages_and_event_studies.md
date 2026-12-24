## Securities Litigation Damages and Event Studies


### Scope and Purpose

Securities litigation damages quantify the loss investors suffered because a false or misleading statement, or a concealed fact, distorted a security's price. Forensic accountants and financial economists are retained by plaintiffs, defendants, insurers, and courts. Their work typically covers:

1. **Market efficiency**: whether the security's price reacted quickly to new, public, value-relevant information.
2. **Event studies**: whether specific dates show a statistically significant abnormal price movement, and how large it was in dollars.
3. **Price impact and loss causation**: whether the alleged misstatement affected the price, and whether the corrective disclosure, rather than other news, caused the loss.
4. **Price inflation measurement**: the per-share amount by which the price was artificially inflated on each day of the class period.
5. **Aggregate damages**: estimating how many shares were damaged using trading models, then applying per-share damages and statutory limits.
6. **Accounting analysis**: whether financial statements departed from GAAP, how large the departure was, and how the market would have valued it.
7. **Settlement and allocation**: valuation, the plan of allocation, and rebuttal of opposing methodologies.

**Key Points**

- An event study measures statistical association between news and price movement. It does not by itself prove materiality, scienter, or legal causation.
- Damages are only as reliable as the disaggregation of confounding news. A price drop on a day with several announcements must be apportioned among fraud-related and non-fraud-related information.
- Per-share inflation, not the price decline from the investor's purchase price, is the core measure in Rule 10b-5 cases. This follows from *Dura Pharmaceuticals v. Broudo* (2005).
- The PSLRA 90-day lookback caps damages by reference to the post-disclosure mean trading price, and it often binds when the stock rebounds.
- Aggregate damages depend heavily on the trading model (proportional, two-trader, multi-trader, or actual-data), so reasonable experts can differ by multiples.
- Statutory (Securities Act) damages follow a different formula than Rule 10b-5 damages and shift the burden to defendants through the negative causation defense.
- Statutes, case law, and circuit rules change frequently. Reporter citations here are for orientation, so verify all legal parameters with counsel as of the engagement date.

---

### Legal and Statutory Framework

#### Principal Claims

| Claim | Statutory Source | Key Elements | Typical Damages Measure |
| --- | --- | --- | --- |
| Rule 10b-5 fraud | Exchange Act §10(b), 15 U.S.C. §78j(b); 17 C.F.R. §240.10b-5 | Material misrepresentation or omission; scienter; connection with purchase or sale; reliance; economic loss; loss causation | Out-of-pocket (price inflation) damages, capped by the PSLRA 90-day lookback |
| Section 11 | Securities Act §11, 15 U.S.C. §77k | Material misstatement or omission in a registration statement; purchaser with standing (tracing); no scienter or reliance required in general; strict issuer liability; due diligence defense for others | Statutory formula in §11(e); negative causation defense |
| Section 12(a)(2) | 15 U.S.C. §77l(a)(2) | Material misstatement in a prospectus or oral communication in a public offering; seller liability | Rescission (consideration paid plus interest less income received), or damages if the security is no longer owned |
| Control person liability | Exchange Act §20(a); Securities Act §15 | Primary violation plus control | Derivative of the primary violation |
| Proxy fraud | Exchange Act §14(a) | Material misstatement in a proxy solicitation; causation | Varies, often tied to transaction consideration |
| Contemporaneous traders | Exchange Act §20A, 15 U.S.C. §78t-1 | Contemporaneous trading opposite an insider trading violator | Limited to the violator's profit gained or loss avoided |
| Short-swing profits | Exchange Act §16(b), 15 U.S.C. §78p(b) | Insider purchase and sale within less than six months | Profit recovered by the issuer, computed by matching lowest-priced purchases against highest-priced sales; no scienter required |
| SEC enforcement | Various | Varies | Disgorgement (limited to net profits and awarded for victims under *Liu v. SEC*, 2020), civil penalties |
| State law | Blue sky statutes, common-law fraud | Varies | Varies. The Securities Litigation Uniform Standards Act (SLUSA) precludes many state-law covered class actions. |

#### Limitations and Repose

| Claim | Limitations | Repose |
| --- | --- | --- |
| Rule 10b-5 (28 U.S.C. §1658(b)) | 2 years after discovery of the facts constituting the violation (*Merck & Co. v. Reynolds*, 2010, addresses what counts as discovery) | 5 years after the violation |
| Section 11 and 12(a)(2) (15 U.S.C. §77m) | 1 year after discovery | 3 years after the offering or sale. *CalPERS v. ANZ Securities* (2017) treats the three-year period as a repose period not tolled by class action filing. |

#### PSLRA Provisions Affecting Damages

| Provision | Effect |
| --- | --- |
| 90-day lookback, 15 U.S.C. §78u-4(e) | Damages cannot exceed the difference between the purchase (or sale) price and the mean trading price during the 90 days beginning on the date the corrective information is disseminated. For shares sold within the 90 days, the mean is measured from disclosure to the date of sale. |
| Proportionate liability, §78u-4(f) | Defendants are generally liable in proportion to responsibility, with joint and several liability reserved for knowing violations |
| Safe harbor for forward-looking statements, §78u-5 | Protects identified forward-looking statements with meaningful cautionary language or lacking actual knowledge of falsity |
| Heightened pleading, §78u-4(b) | Requires particularity on misstatements and a strong inference of scienter (*Tellabs v. Makor*, 2007) |
| Discovery stay, §78u-4(b)(3)(B) | Discovery is stayed during a motion to dismiss |
| Lead plaintiff process, §78u-4(a) | Presumptive lead plaintiff is the movant with the largest financial interest, a calculation that itself uses loss measures such as LIFO or FIFO |

#### Key Supreme Court Authorities

| Case | Holding Relevant to Damages and Experts |
| --- | --- |
| *Basic Inc. v. Levinson*, 485 U.S. 224 (1988) | Fraud-on-the-market presumption of reliance for securities trading in efficient markets |
| *Affiliated Ute Citizens v. United States*, 406 U.S. 128 (1972) | Presumption of reliance for primarily omission cases |
| *Dura Pharmaceuticals v. Broudo*, 544 U.S. 336 (2005) | Loss causation requires more than an inflated purchase price. The plaintiff must show the misrepresentation caused the loss. |
| *Halliburton Co. v. Erica P. John Fund (Halliburton I)*, 563 U.S. 804 (2011) | Loss causation need not be proven at class certification |
| *Amgen Inc. v. Connecticut Retirement Plans*, 568 U.S. 455 (2013) | Materiality need not be proven at class certification |
| *Comcast Corp. v. Behrend*, 569 U.S. 27 (2013) | Class-wide damages model must measure only damages attributable to the plaintiff's liability theory |
| *Halliburton Co. v. Erica P. John Fund (Halliburton II)*, 573 U.S. 258 (2014) | Defendants may rebut the *Basic* presumption at class certification with evidence of no price impact |
| *Goldman Sachs Group v. Arkansas Teacher Retirement System*, 594 U.S. 113 (2021) | Courts consider all evidence on price impact, including the generic nature of a statement. Defendants bear the burden of persuasion by a preponderance. |
| *Macquarie Infrastructure v. Moab Partners*, 601 U.S. 257 (2024) | Pure omissions are not actionable under Rule 10b-5(b) |
| *Slack Technologies v. Pirani*, 598 U.S. 759 (2023) | Section 11 requires tracing to the registration statement |
| *Omnicare v. Laborers District Council*, 575 U.S. 175 (2015) | Opinion statements can be actionable under Section 11 in defined circumstances |
| *Morrison v. National Australia Bank*, 561 U.S. 247 (2010) | Section 10(b) applies to transactions in securities listed on domestic exchanges and domestic transactions in other securities |
| *Cyan, Inc. v. Beaver County Employees Retirement Fund*, 583 U.S. 416 (2018) | State courts retain jurisdiction over covered class actions asserting only Securities Act claims |

[Unverified: confirm reporter citations and any later developments, including how circuits apply *Goldman* and whether any recent Supreme Court decisions have altered price impact doctrine.]

#### Circuit-Level Doctrines Relevant to Experts

- **Price maintenance (inflation maintenance) theory**: a statement can keep a price artificially inflated without increasing it, so the absence of a price increase on the statement date does not by itself show no price impact. Courts have accepted the theory in several circuits, while the *Goldman* mismatch analysis has made generic statements harder to link to specific corrective disclosures [Unverified: confirm the current position in the governing circuit].
- **Leakage**: gradual dissipation of inflation before a formal disclosure. It raises statistical power problems discussed below and has produced mixed results at trial and on appeal.
- **Negative causation and loss causation standards** differ in articulation by circuit, for example whether a corrective disclosure must reveal the fraud itself or merely the relevant truth, or whether a materialization-of-the-risk theory suffices.

---

### Core Concepts and Definitions

| Term | Meaning |
| --- | --- |
| Class period | Period during which purchasers are alleged to have bought at artificially affected prices, from the first actionable misstatement to the last corrective disclosure |
| Corrective disclosure | Public information that reveals, in whole or part, the truth concealed by the alleged misstatement |
| Price inflation | The difference between the observed price and the but-for price that would have prevailed absent the misstatement |
| But-for (true value) price | The price the security would have had if the truth had been disclosed |
| Price impact | The effect of a misstatement or corrective disclosure on the price |
| Front-end price impact | Price reaction when the misstatement is made |
| Back-end price impact | Price reaction when the truth is revealed |
| Loss causation | Causal link between the misrepresentation and the investor's economic loss |
| Negative causation | Defense that some or all of the loss resulted from factors other than the misstatement (statutory in Section 11 and 12) |
| Abnormal return | Return in excess of what a return model predicts from market and industry movements |
| Estimation window | Period used to estimate the return model's parameters |
| Event window | Period over which abnormal returns are measured around the news |
| Confounding information | Other value-relevant news released within the event window |
| Float | Shares available to trade, usually shares outstanding less insider, affiliate, and strategic holdings |
| Damaged shares | Shares purchased during the class period and held through a corrective disclosure (and, in some models, shares sold in between with residual inflation) |
| Recognized loss | A claimant's per-share allowable loss under the plan of allocation |
| Mean trading price | Average of daily closing prices during the lookback period |

---

### Event Study Methodology

#### Purpose

An event study isolates the part of a security's return that cannot be explained by general market and industry movements, then tests whether that part is statistically distinguishable from normal random variation.

#### Return Definitions

Simple return with dividend:

$$R_{it} = \frac{P_{it} + D_{it}}{P_{i,t-1}} - 1$$

Log return:

$$r_{it} = \ln\left(\frac{P_{it}}{P_{i,t-1}}\right)$$

Prices must be adjusted for splits and other corporate actions.

#### Return Models

| Model | Specification | Notes |
| --- | --- | --- |
| Market-adjusted | $\hat{R}_{it} = R_{mt}$ | No estimation needed. Imposes $\alpha=0,\beta=1$. |
| Market model | $R_{it} = \alpha_i + \beta_i R_{mt} + \varepsilon_{it}$ | Most common baseline |
| Market plus industry | $R_{it} = \alpha_i + \beta_{i,m} R_{mt} + \beta_{i,k} R_{kt}^{ind} + \varepsilon_{it}$ | Industry index should exclude the subject firm and may be orthogonalized to the market index |
| Fama-French three-factor | $R_{it} - R_{ft} = \alpha_i + \beta_{i,m}(R_{mt}-R_{ft}) + \beta_{i,s}SMB_t + \beta_{i,h}HML_t + \varepsilon_{it}$ | Adds size and value factors |
| Carhart four-factor | Adds a momentum factor $UMD_t$ | Used where momentum exposure is material |
| Peer-group or synthetic control | Returns of a matched portfolio | Useful when no suitable index exists, such as for recent IPOs |

#### Abnormal Return, Test Statistic, and Cumulative Abnormal Return

$$AR_{it} = R_{it} - \hat{R}_{it}$$

Residual standard error from the estimation window of length $L$ with $k$ estimated parameters:

$$s_i = \sqrt{\frac{1}{L-k}\sum_{\tau=1}^{L}\hat{\varepsilon}_{i\tau}^{2}}$$

Single-day test statistic, approximately $t$-distributed with $L-k$ degrees of freedom under the null of no abnormal return:

$$t_{it} = \frac{AR_{it}}{s_i}$$

Forecast-error-adjusted standard error for the market model:

$$s_{f,t}^{2} = s_i^{2}\left[1 + \frac{1}{L} + \frac{(R_{mt}-\bar{R}_m)^{2}}{\sum_{\tau=1}^{L}(R_{m\tau}-\bar{R}_m)^{2}}\right]$$

Cumulative abnormal return over an $N$-day window and its approximate test statistic (ignoring forecast-error terms):

$$CAR_i(t_1,t_2) = \sum_{t=t_1}^{t_2}AR_{it}, \qquad t_{CAR} = \frac{CAR_i}{s_i\sqrt{N}}$$

Dollar price impact:

$$\Delta P_t = AR_{it}\times P_{i,t-1}$$

For longer horizons, buy-and-hold abnormal returns compare compounded actual and predicted returns:

$$BHAR_i = \prod_{t}(1+R_{it}) - \prod_{t}(1+\hat{R}_{it})$$

#### Statistical Significance Conventions

- Courts and practitioners generally look for statistical significance at the 5% level, two-tailed, which corresponds to a critical value near 1.96 for a long estimation window (about 1.97 for 250 observations with two parameters). Some analyses report the 10% level as well. Disputes arise over whether a 90% confidence level is sufficient [Unverified: acceptance varies by court].
- **Minimum detectable abnormal return** equals the critical value times the residual standard error. With $s=1.8\%$, the minimum is about $1.96\times 1.8\% = 3.53\%$, which is about $1.76 on a $50 stock. A price decline smaller than this cannot be distinguished from normal daily variation on that single day, even if it is economically meaningful in aggregate damages.
- **Multiple testing**: testing every day of a 250-day class period at the 5% level should flag about $0.05\times 250 = 12.5$ days by chance. A significant day without a plausible news explanation is not evidence of anything.

#### Alternative and Robust Tests

| Test | Purpose |
| --- | --- |
| Patell standardized abnormal return test | Standardizes each abnormal return by its forecast standard error |
| Boehmer, Musumeci, and Poulsen (BMP) test | Robust to event-induced variance increases |
| Corrado rank test | Nonparametric, robust to non-normality |
| Sign test | Tests direction only |
| Bootstrap or empirical percentile test | Uses the firm's own residual distribution, useful with fat tails |
| Kolari and Pynnönen adjustment | Corrects for cross-sectional correlation when several firms are tested on the same date |

For a single-firm litigation event study, the parametric $t$-test is standard, but experts commonly report robustness checks.

#### Model Specification Issues

| Issue | Treatment |
| --- | --- |
| Estimation window contamination | Exclude days with the alleged misstatements, corrective disclosures, earnings announcements, and other large news from the estimation window. Alternatively, use dummy variables for those days. |
| Window length | Typically 120 to 250 trading days. Too short increases estimation error. Too long risks structural change. |
| Window placement | Pre-class-period, pre-event, or rolling. Pre-period placement avoids contamination by the fraud, and post-period placement helps for recent IPOs. |
| Thin trading and non-synchronous trading | Use Scholes-Williams or Dimson betas, or weekly returns, where appropriate |
| Volatility changes | Heteroskedasticity or GARCH modeling can matter when volatility spiked around the event |
| Industry index selection | Exclude the defendant from the index. Check for confounding news at the peers. |
| Outliers | Test sensitivity to the removal of extreme observations |
| Look-ahead bias | Do not select the model after seeing which specification yields significance |
| Timing | Align the event window to the news timestamp and trading hours |

#### Intraday Analysis

When news is released during trading hours, daily returns may mix pre- and post-announcement movements. Intraday event studies use trade and quote data with minute or tick returns and intraday market models. They require careful treatment of time stamps, market microstructure noise, and after-hours trading. They are useful for disaggregating overlapping disclosures made on the same day (for example, a press release at 8:00 a.m. followed by a conference call at 10:00 a.m.).

#### Event Study Workflow

```mermaid
flowchart TD
    A["Identify disclosure dates and time stamps"] --> B["Select estimation window free of confounding events"]
    B --> C["Choose return model: market, industry, or factor"]
    C --> D["Estimate parameters and residual standard error"]
    D --> E["Define event window using release time and trading hours"]
    E --> F["Compute abnormal returns and test statistics"]
    F --> G{"Statistically significant?"}
    G -- "Yes" --> H["Review all news in the window and disaggregate"]
    G -- "No" --> I["Report no statistically detectable price impact and assess power"]
    H --> J["Convert fraud-related abnormal return to dollar price impact"]
    I --> K["Consider leakage or alternative evidence with stated limitations"]
    J --> L["Feed the inflation ribbon and damages model"]
    K --> L
```

**Example 1: Single-Day Abnormal Return**

**Facts**: A stock closes at $50.00 and falls to $41.50 on the day the company announces a restatement. The estimated market model has $\alpha=0.0002$ and $\beta=1.10$. The market return that day is +0.4%. The residual standard error from a 250-day estimation window is $s=1.8\%$.

**Calculation**:

- Actual return: $41.50/50.00 - 1 = -17.0\%$
- Expected return: $0.0002 + 1.10\times 0.004 = 0.0046$ (0.46%)
- Abnormal return: $-0.1700 - 0.0046 = -0.1746$ (-17.46%)
- Test statistic: $t = -0.1746/0.018 = -9.70$, far beyond the 5% critical value of about 1.97
- Dollar abnormal decline: $0.1746\times 50 = \$8.73$

The unexpected decline is $8.73, slightly more than the observed $8.50 decline, because the market model predicted a small price increase.

**Example 2: Window Length and Leakage**

**Facts**: Using the same model, the daily abnormal returns around the disclosure are:

| Day | Abnormal Return | Single-Day t-Statistic |
| --- | --- | --- |
| -2 | -0.6% | -0.33 |
| -1 | -1.1% | -0.61 |
| 0 (disclosure) | -17.46% | -9.70 |
| +1 | -1.2% | -0.67 |
| +2 | +0.3% | +0.17 |

**Calculation**:

- CAR over $[0,+1]$: $-17.46\% - 1.2\% = -18.66\%$. Standard error: $1.8\%\times\sqrt{2}=2.546\%$. Test statistic: $-18.66/2.546 = -7.33$, significant.
- CAR over $[-2,-1]$ (alleged leakage): $-0.6\% - 1.1\% = -1.7\%$. Test statistic: $-1.7/2.546 = -0.67$, not significant.
- CAR over $[-2,+2]$: $-20.06\%$, with standard error $1.8\%\times\sqrt{5}=4.025\%$ and $t=-4.98$.

The pre-disclosure decline of 1.7% is not statistically distinguishable from zero. A plaintiff cannot rely on it as leakage without further evidence, such as specific news or a longer-term pattern supported by a different test. Extending the window to capture leakage also adds noise, which lowers statistical power.

---

### Market Efficiency and Price Impact

#### Market Efficiency Factors

A market is efficient, in the sense required for the *Basic* presumption, if its price quickly incorporates new public information.

| Factor | Source | Typical Evidence |
| --- | --- | --- |
| Average weekly trading volume | *Cammer v. Bloom*, 711 F. Supp. 1264 (D.N.J. 1989) | Weekly turnover as a percent of shares outstanding. Heuristics of 2% (strong presumption) and 1% (substantial presumption) are often cited, not bright lines. |
| Analyst coverage | *Cammer* | Number of analysts and research reports |
| Market makers and arbitrageurs | *Cammer* | Number of market makers, short interest, options markets, institutional ownership |
| Form S-3 eligibility | *Cammer* | Public float and reporting history |
| Cause-and-effect relationship | *Cammer* | Event studies showing price reactions to unexpected news |
| Market capitalization | *Krogman v. Sterritt*, 202 F.R.D. 467 (N.D. Tex. 2001) | Size of the company |
| Bid-ask spread | *Krogman* | Low spread suggests low trading frictions |
| Public float | *Krogman* | Share of stock held by non-insiders |

Many courts treat the cause-and-effect factor as the most important. A common test is to compare the frequency and size of significant price reactions on news days and non-news days. A security that moves significantly on news days and rarely on other days is consistent with efficiency. [Inference: no single threshold for the proportion of news days with significant reactions has universal acceptance.]

#### Statistical Evidence of Efficiency

- **Autocorrelation** of returns and the profitability of trading strategies. Significant serial correlation suggests price adjustment is not immediate.
- **Event reaction timing**: whether the reaction occurs on the first trading period after release, not days later.
- **Comparison of significant-day frequency** on news and non-news days (a $2\times 2$ contingency test).
- **Short interest, options listing, institutional ownership, bid-ask spreads, and the Amihud illiquidity measure** as supplementary measures of liquidity and arbitrage activity.

#### Price Impact at Class Certification

*Halliburton II* allows defendants to rebut the presumption of reliance with evidence that the misstatement did not affect the price. *Goldman* adds that courts should weigh all evidence, including whether the generic nature of a statement is mismatched with the specificity of the later corrective disclosure, and that defendants carry the burden of persuasion.

| Approach | Description | Vulnerability |
| --- | --- | --- |
| Front-end price impact | Statistically significant price increase at the misstatement date | Often absent where the statement confirmed prior expectations |
| Back-end price impact with price maintenance | Significant price decline when the truth is revealed, inferring that the statement had maintained inflation | Mismatch if the corrective disclosure is much more specific than the alleged statement |
| Mismatch analysis | Compare the content and specificity of the statement with the corrective disclosure | Requires a linguistic and economic comparison, often with counsel |
| Peer and analyst commentary | Use analyst reports to determine what the market understood | Reports may attribute declines to multiple causes |

---

### Loss Causation and Disaggregation

#### Forms of Corrective Information

| Form | Example | Event Study Consideration |
| --- | --- | --- |
| Direct corrective disclosure | Restatement announcement, admission of improper revenue recognition | Clearest linkage. Disaggregate other news. |
| Materialization of the concealed risk | Product recall, loan losses, or regulatory action revealing a concealed risk | Requires showing the risk was concealed and that the loss was within the zone of risk |
| Partial disclosures | A series of announcements that gradually reveal the truth | Multiple events, each tested separately, and the ribbon steps down over time |
| Third-party analysis | Short-seller report, journalist investigation | Contested whether the reports reveal new information or repackage public information |
| Regulatory or enforcement events | SEC subpoena, Wells notice, auditor resignation, delayed filing (Form 12b-25) | Reflect the market's updated probability of misstatement |
| Leakage | Gradual decline before formal disclosure | Low power in single-day tests. Needs corroborating evidence. |

#### Disaggregation of Confounding Information

When several items of news reach the market in the same window, the analyst must apportion the abnormal return among them. Methods include:

1. **Analyst and news commentary**: attribute declines according to contemporaneous explanations.
2. **Valuation-based allocation**: translate each item into an expected change in earnings or cash flows and multiply by a valuation multiple.
3. **Intraday timing**: separate items released at different times of day.
4. **Peer reactions**: examine whether comparable firms reacted to similar industry news.
5. **Event study of similar prior events**: use previous similar announcements as benchmarks.
6. **Residual approach**: assign to the fraud-related item the remainder after measuring non-fraud items. The sensitivity to the measured items must be reported.

**Example 3: Disaggregation Using Two Approaches**

**Facts**: On the disclosure day (Example 1), the dollar abnormal decline is $8.73. Three items were released together: a restatement of prior-period earnings (fraud-related), a reduction in forward guidance (arguably business-related), and the CEO's resignation (disputed). The restatement lowered annual EPS by $0.40. Analysts' forward EPS fell by $0.08 for the guidance cut. The stock traded at a forward P/E multiple of 16.4 before the disclosure.

**Approach A, apportionment based on analyst commentary**: 75% of the decline is fraud-related, giving $0.75\times 8.73 = \$6.5475$, or about $6.55.

**Approach B, valuation multiple**:

- Restatement effect: $0.40\times 16.4 = \$6.56$
- Guidance effect: $0.08\times 16.4 = \$1.31$ (about $1.312)
- Residual attributed to the CEO resignation: $8.73 - 6.56 - 1.31 = \$0.86$

The two approaches agree within about $0.01 on the fraud-related amount. Agreement this close is uncommon in practice, so differences between approaches must be reconciled and explained. Defendants may argue that the CEO resignation and guidance cut are unrelated to the fraud. Plaintiffs may argue the resignation is a consequence of the fraud. The $0.86 therefore represents a contested range of inflation.

#### Valuation-Based Cross-Check of Inflation

$$\Delta V = \Delta E \times M$$

where $\Delta E$ is the earnings (or other metric) effect of the misstatement and $M$ is the valuation multiple. A forensic accountant is well positioned to estimate $\Delta E$ from the restatement, to evaluate whether a recurring or one-time item would be capitalized at the same multiple, and to adjust for tax effects.

---

### Damages Methodology for Rule 10b-5 Claims

#### Out-of-Pocket Measure

Under the out-of-pocket measure, damages per share equal the inflation the investor paid at purchase less the inflation recovered at sale (if sold before the truth emerged), subject to the lookback cap. It does not equal the decline from purchase price to current price.

$$d_i = \max\left(I_{b} - I_{s},\,0\right)$$

where $I_b$ is inflation on the purchase date and $I_s$ is inflation on the sale date (zero after complete disclosure).

For shares retained through the 90-day lookback, the PSLRA cap applies:

$$d_i = \max\left(\min\left(I_b,\;P_b - \bar{P}_{90}\right),\,0\right)$$

where $P_b$ is the purchase price and $\bar{P}_{90}$ is the mean closing price during the 90 days beginning at the disclosure. For shares sold within the lookback period, the mean is computed from disclosure to the sale date.

#### Constant-Dollar and Constant-Percentage Inflation

| Method | Definition | Implication |
| --- | --- | --- |
| Constant dollar | Inflation per share is the same dollar amount throughout the class period (equal to the fraud-related price decline) | No damages to in-and-out traders, because inflation at purchase equals inflation at sale |
| Constant percentage | Inflation is a fixed percentage of the observed price: $I_t = \pi P_t$ | In-and-out traders can have damages (if the price fell) or negative damages (if it rose, so no recovery) |

For constant percentage inflation, with a fraud-related dollar decline $\Delta$ and pre-disclosure price $P_{-1}$:

$$\pi = \frac{\Delta}{P_{-1}}, \qquad I_t = \pi P_t$$

An alternative convention expresses inflation as a percentage of the but-for price, which gives a different $\pi$. The choice must be explained and supported with evidence, for example by reference to how the market would value the concealed information (a fixed dollar item versus a proportional effect on value).

**Example 4: Constant-Percentage In-and-Out Trader**

**Facts**: Fraud-related decline $\Delta=\$6.5475$ on a pre-disclosure price of $50, so $\pi = 0.13095\approx 13.1\%$.

**Calculation** for an investor who bought at $40 and sold at $48 before any disclosure:

- Inflation at purchase: $0.131\times 40 = \$5.24$
- Inflation at sale: $0.131\times 48 = \$6.288$
- Out-of-pocket: $5.24 - 6.288 = -\$1.048$, so damages are zero (the investor recovered more inflation than was paid)

Under constant-dollar inflation ($6.55 at both dates), the result is also zero. An investor who bought at $48 and held through the disclosure has inflation of $6.288 under constant percentage and $6.55 under constant dollar. The two methods therefore give different damages for different holding patterns.

#### Inflation Ribbon With Multiple Disclosures

When the truth emerges in stages, inflation steps down as each partial disclosure occurs. For constant-dollar inflation, the inflation at any date equals the sum of fraud-related declines on all later disclosures. Percentage ribbons are built backward from the final disclosure by converting each fraud-related decline into a fraction of the pre-disclosure price, and compounding conventions differ across experts [Inference].

**Illustration of Inflation Ribbon**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-labelledby="svgT3 svgD3">
<title id="svgT3">Price Inflation Ribbon and Corrective Disclosure (svg_diagram)</title>
<desc id="svgD3">Stylized chart showing an observed price above a but-for value line during a class period, with the shaded gap representing constant-dollar inflation that disappears at a corrective disclosure.</desc>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Price Inflation Ribbon and Corrective Disclosure (svg_diagram)</text>
<line x1="70" y1="60" x2="70" y2="310" stroke="#1a1a1a" stroke-width="1.5" />
<line x1="70" y1="310" x2="730" y2="310" stroke="#1a1a1a" stroke-width="1.5" />
<text transform="rotate(-90 28 185)" x="28" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Price per share</text>
<text x="730" y="328" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Time</text>
<polygon points="90,200 160,190 230,170 300,160 370,150 440,140 520,130 520,182 440,192 370,202 300,212 230,222 160,242 90,252" fill="#e0a43a" fill-opacity="0.45" stroke="none" />
<polyline points="90,252 160,242 230,222 300,212 370,202 440,192 520,182 532,186 610,182 710,178" fill="none" stroke="#4a7fb5" stroke-width="2" stroke-dasharray="6,4" />
<polyline points="90,200 160,190 230,170 300,160 370,150 440,140 520,130 532,186 610,182 710,178" fill="none" stroke="#1a1a1a" stroke-width="2.5" />
<line x1="526" y1="70" x2="526" y2="310" stroke="#8c3b3b" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="526" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#8c3b3b">Corrective disclosure</text>
<text x="300" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Price inflation (shaded)</text>
<text x="548" y="150" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Fraud-related price decline</text>
<line x1="95" y1="82" x2="125" y2="82" stroke="#1a1a1a" stroke-width="2.5" />
<text x="132" y="86" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Observed price</text>
<line x1="95" y1="102" x2="125" y2="102" stroke="#4a7fb5" stroke-width="2" stroke-dasharray="6,4" />
<text x="132" y="106" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">But-for value (price absent the fraud)</text>
<line x1="90" y1="335" x2="520" y2="335" stroke="#1a1a1a" />
<line x1="90" y1="329" x2="90" y2="341" stroke="#1a1a1a" />
<line x1="520" y1="329" x2="520" y2="341" stroke="#1a1a1a" />
<text x="305" y="353" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Class period</text>
<text x="380" y="372" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#444444">Stylized constant-dollar illustration. Not to scale.</text>
</svg>

**Example 5: Multiple Partial Disclosures**

**Facts**: Fraud-related declines (after disaggregation) are $2.00 on March 1, $3.10 on June 15, and $1.45 on September 10, totaling $6.55. The class period begins before March 1.

**Constant-dollar ribbon**:

| Period | Inflation Per Share |
| --- | --- |
| Class period start through March 1 | $6.55 |
| March 2 through June 15 | $4.55 |
| June 16 through September 10 | $1.45 |
| After September 10 | $0.00 |

**Per-share out-of-pocket damages for selected holders** (before the PSLRA cap):

| Investor | Bought | Sold | $I_b$ | $I_s$ | Damages Per Share |
| --- | --- | --- | --- | --- | --- |
| A | January 10 | Held past September 10 | $6.55 | $0.00 | $6.55 |
| B | January 10 | July 20 | $6.55 | $1.45 | $5.10 |
| C | April 5 | July 20 | $4.55 | $1.45 | $3.10 |
| D | April 5 | May 10 | $4.55 | $4.55 | $0.00 |
| E | July 1 | Held past September 10 | $1.45 | $0.00 | $1.45 |

Whether the 90-day lookback runs from each partial disclosure or only from the final one is contested, and courts differ [Unverified: confirm the governing approach].

**Example 6: PSLRA Lookback Cap**

**Facts**: An investor buys at $52.00 within the class period. Constant-dollar inflation at purchase is $6.55. After the final disclosure, the investor holds through the 90-day period.

| Scenario | Mean Closing Price, 90 Days | Cap ($P_b - \bar P_{90}$) | Out-of-Pocket | Recoverable |
| --- | --- | --- | --- | --- |
| Stock stays depressed | $40.20 | $11.80 | $6.55 | $6.55 |
| Stock rebounds | $47.80 | $4.20 | $6.55 | $4.20 |

In the rebound scenario, the cap binds and reduces damages by $2.35 per share. This makes the stock's post-disclosure recovery a major driver of aggregate damages in some cases.

#### Cross-Check With Valuation (Value-Line Approach)

When there is no single clean price reaction, inflation can be estimated from a fundamental valuation. The analyst estimates what the security would have been worth with accurate information, using discounted cash flow, comparable multiples, or restated earnings, and subtracts it from the observed price. The approach is flexible but depends on assumptions about multiples and forecasts, which are heavily contested. It is generally used to support or cross-check an event study.

---

### Aggregate Damages and Trading Models

#### Why Trading Models Are Needed

The number of shares purchased during the class period and still held at the disclosure is not directly observable in public data. Experts estimate it from daily trading volume and shares outstanding, using stylized assumptions about who trades.

#### Inputs and Adjustments

| Input | Considerations |
| --- | --- |
| Shares outstanding and float | Exclude insider, affiliate, and strategic holdings (Schedule 13D and 13G filers, Form 4 insiders), treasury shares, and defendants' holdings |
| Daily trading volume | Reported volume for dealer-intermediated markets may double count transactions, and adjustments (for example, reducing reported volume by a percentage) are used and debated [Unverified: adjustment size is an expert judgment] |
| Institutional holdings | Form 13F data indicate changes in holdings and help calibrate in-and-out trading |
| Intraday round trips | Shares bought and sold on the same day within the class period carry no net damages |
| Short selling | Short sellers have a different inflation exposure and may be excluded or analyzed separately |
| Option activity | Options and underlying shares are treated separately |

#### Proportional Trading Model

The proportional trading model assumes every float share is equally likely to trade on a given day. With daily volume $V_t$, float $F$, and daily turnover $\tau_t = V_t/F$, the number of shares held at the end of day $t$ by class-period purchasers is:

$$H_t = H_{t-1}\left(1-\tau_t\right) + V_t, \qquad H_0 = 0$$

With constant volume over $T$ days, this reduces to:

$$H_T = F\left[1-(1-\tau)^{T}\right]$$

#### Two-Trader and Multi-Trader Models

Real markets contain active traders with high turnover and passive holders with low turnover. The two-trader model splits the float into two groups, each with its own turnover rate, and applies the proportional recursion to each:

$$H_T = \sum_{g}F_g\left[1-(1-\tau_g)^{T}\right], \qquad \tau_g = \frac{V_g}{F_g}$$

Multi-trader models extend this to more groups, and empirical models calibrate groups to institutional holdings data. Because active traders turn over their positions many times, the share of float that is damaged is lower under a two-trader model than under a proportional model, other things equal.

**Example 7: Trading Model Sensitivity**

**Facts**: Float is 80,000,000 shares. Adjusted volume is 1,000,000 shares per day. The class period is 120 trading days. Constant-dollar inflation is $6.55 for all purchases, and all damaged shares are held through the disclosure (ignoring the lookback cap for simplicity).

**Proportional model**:

- Daily turnover: $\tau = 1{,}000{,}000/80{,}000{,}000 = 1.25\%$
- Fraction of float damaged: $1-(0.9875)^{120} = 1 - 0.2210 = 0.7790$
- Damaged shares: $80{,}000{,}000\times 0.7790\approx 62.3$ million
- Aggregate damages: $62.3\text{ million}\times 6.55\approx \$408.2$ million

**Two-trader model**: 20% of the float (16,000,000 shares) is active and accounts for 80% of volume (800,000 shares per day). The remaining 80% of the float (64,000,000 shares) is passive and accounts for 20% of volume (200,000 shares per day).

- Active turnover: $800{,}000/16{,}000{,}000 = 5.0\%$. Fraction traded: $1-(0.95)^{120}\approx 0.9979$. Damaged active shares: about 15.97 million.
- Passive turnover: $200{,}000/64{,}000{,}000 = 0.3125\%$. Fraction traded: $1-(0.996875)^{120}\approx 0.3131$. Damaged passive shares: about 20.04 million.
- Total damaged shares: about 36.0 million
- Aggregate damages: $36.0\text{ million}\times 6.55\approx \$235.8$ million

The same volume, float, and per-share inflation produce estimates that differ by roughly 1.7 times depending on the trading model. Experts should report the model, its calibration data, and sensitivity ranges.

#### Matching Algorithms for Individual Claims

| Method | Description | Use |
| --- | --- | --- |
| FIFO (first in, first out) | Sales are matched to the earliest purchases | Common in claims processing and plans of allocation |
| LIFO (last in, first out) | Sales are matched to the latest purchases | Used for lead plaintiff loss calculations by some movants |
| Specific identification | Actual lot tracking | Rare for retail accounts |

The chosen method changes which purchases are treated as sold during the class period and which are treated as held through the disclosure.

---

### Section 11 and Section 12(a)(2) Damages

#### Statutory Formula

Under Section 11(e), damages are the difference between the amount paid for the security (not exceeding the public offering price) and:

1. The value at the time the suit was brought, if the investor still held the security;
2. The price at which the investor disposed of it before suit; or
3. The price at which the investor disposed of it after suit but before judgment, if that yields lower damages than measure (1).

Defendants may prove that some or all of the decline in value resulted from factors other than the misstatement (negative causation), which places the burden on defendants. Plaintiffs do not need to prove loss causation.

**Example 8: Section 11 Statutory Damages**

**Facts**: IPO price $20.00. The value at the time of suit is $12.00. A total of 10,000,000 shares are traced to the registration statement.

| Holder Status | Measure | Per-Share Damages |
| --- | --- | --- |
| Held at suit | $20.00 - $12.00 | $8.00 |
| Sold before suit at $15.00 | $20.00 - $15.00 | $5.00 |
| Sold after suit at $9.00 | $11.00 is not less than $8.00, so measure (1) applies | $8.00 |
| Sold after suit at $14.00 | $6.00 is less than $8.00 | $6.00 |

**Negative causation**: An event study using a peer-group index shows that general market and sector movements account for a 12% decline over the period, which is $2.40 of the $8.00 decline. Defendants carry the burden of proving this. If the court accepts it, recoverable damages for shares held at suit are $8.00 - 2.40 = \$5.60$ per share, and aggregate damages are about $56 million for the traced shares.

IPOs lack a pre-offering price history, so event studies typically use post-offering estimation windows, peer-group returns, or a synthetic control, and the model's reliability should be tested accordingly.

#### Tracing and Standing

Aftermarket purchasers must trace shares to the challenged registration statement (*Slack Technologies v. Pirani*). Where registered and unregistered shares are commingled, statistical tracing methods are generally disfavored. Experts analyzing the lockup expiration, float composition, and share distribution may help counsel evaluate standing, but they do not resolve the legal question.

#### Section 12(a)(2)

The remedy is rescission or, for investors who no longer own the security, rescissory damages: consideration paid with interest less income received less the sale price. The negative causation defense is also available.

---

### Other Securities, Claimants, and Transactions

| Situation | Damages Approach |
| --- | --- |
| Options | Option inflation equals the difference in option value computed with the inflated and the but-for underlying price: $I_{opt} = C(S_t) - C(S_t - I_t)$ for calls, with the sign reversed for puts. Experts use option pricing models with implied volatility and consider changes in volatility. |
| Debt securities | Price or yield spread reaction measured with bond returns against a benchmark. Thin trading and stale prices are common. Price discovery may rely on TRACE data. |
| Acquirers in stock-for-stock mergers | Damages relate to inflation in the acquiror's stock multiplied by the exchange ratio, or to the difference in value received |
| Short sellers | Symmetric approach, but covering behavior and borrowing costs matter |
| Section 20A traders | Limited to the violator's profit or loss avoided, reduced by any disgorgement |
| Section 16(b) | Compute short-swing profit by matching lowest-price purchases against highest-price sales within six months |
| Non-efficient markets | No *Basic* presumption, so reliance must be shown directly or through *Affiliated Ute*. Damages may use benefit-of-the-bargain or rescissory measures. |

---

### Accounting Analysis of the Alleged Misstatement

A forensic accountant contributes expertise on whether the financial statements were materially misstated and what the corrected figures would have been.

| Topic | Considerations |
| --- | --- |
| GAAP compliance | Revenue recognition (ASC 606), inventory and reserves, impairment, capitalization versus expense, related-party transactions, consolidation, and non-GAAP measures |
| Restatement mechanics | Error correction under ASC 250. Form 8-K Item 4.02 (non-reliance on previously issued financial statements) is a typical corrective event. |
| Materiality | Quantitative benchmarks (for example, a rule of thumb near 5% of pre-tax income) are starting points only. SEC Staff Accounting Bulletin 99 requires qualitative factors, such as masking a trend or affecting covenant compliance. |
| Earnings effect | Quantify the cumulative and period-specific earnings effects and the effect on key metrics analysts follow |
| Internal controls | Material weaknesses under SOX 404, red flags in control reports, and audit committee investigations |
| Auditor-related events | Resignation, qualified opinion, or delayed audit report |
| Market perception | Determine which metrics the market focused on (for example, same-store sales or subscribers), which determines the connection between the accounting error and the price |

Price impact is a market-based question. A misstatement can be material to the market while falling below a quantitative accounting threshold, or can be immaterial to the market even if an accounting rule was violated.

#### Typical Corrective Events and Analysis Points

| Fraud or Misconduct Type | Typical Corrective Event | Analysis Point |
| --- | --- | --- |
| Premature or fictitious revenue | Restatement, auditor resignation, short-seller report | Earnings multiple versus revenue multiple, recurring versus one-time |
| Channel stuffing | Inventory build-up disclosure, guidance cut | Separate the revenue pulled forward from the future demand shortfall |
| Understated reserves or impairments | Charge announcement | Determine what the market already expected |
| Overstated assets (goodwill, receivables) | Impairment or write-off | Timing of when the market could have known |
| Undisclosed related-party transactions | Regulatory filing, investigation | Valuation of the concealed cost or conflict |
| Compliance failures (FCPA, antitrust) | Subpoena, Wells notice, settlement | Separate expected fines from business impact |
| Product safety or clinical trial misstatements | Regulatory action, recall | Materialization of the risk and distinguishing business risk from fraud |

---

### Settlement, Plan of Allocation, and Valuation

#### Plaintiff-Style Damages

Annual settlement studies commonly measure settlements as a percentage of "plaintiff-style damages", a simplified estimate using a standard trading model and the observed price declines. Published studies report median settlements as a modest percentage of such damages, with the percentage declining as damages rise [Unverified: confirm the current figures from the latest study]. These metrics are benchmarks, not measures of actual loss.

#### Illustrative Valuation

Expected value can be approximated as a product of stage probabilities and damages recoverable if the plaintiffs prevail:

$$EV = P_{MTD}\times P_{cert}\times P_{SJ}\times P_{trial}\times D$$

**Example 9: Expected Value**

**Facts**: Probability of surviving a motion to dismiss 0.60, of class certification 0.80, of surviving summary judgment 0.70, and of a plaintiff verdict 0.50. After disaggregation, the defense-adjusted damages figure is $150 million.

**Calculation**: $0.60\times 0.80\times 0.70\times 0.50 = 0.168$, so $EV = 0.168\times 150 = \$25.2$ million before defense costs, time value, insurance, and fees.

The probabilities are illustrative inputs from counsel or judgment, not outputs of the calculations [Speculation].

#### Plan of Allocation

A settlement fund is allocated among claimants in proportion to their Recognized Losses, usually computed with a formula similar to the out-of-pocket measure and adjusted for the lookback cap and for the relative strength of claims across periods.

**Example 10: Pro Rata Distribution**

**Facts**: The net settlement fund (after fees and expenses) is $20,000,000. Total Recognized Losses of all valid claims are $250,000,000.

- Pro rata factor: $20{,}000{,}000/250{,}000{,}000 = 8.0\%$
- Claimant X owns 2,000 damaged shares at $6.55 per share: Recognized Loss $13,100, payment $1,048
- Claimant Y owns 1,000 damaged shares at $4.20 per share (lookback-capped): Recognized Loss $4,200, payment $336

Relating the $20 million settlement to the damages in Example 7 gives about 4.9\% of the proportional-model figure ($408.2 million) and about 8.5% of the two-trader figure ($235.8 million). The same settlement therefore looks substantially different against different trading models.

---

### Python Illustration: Core Calculations

The code is illustrative and does not replace a documented, auditable model.

```python
import math

def abnormal_return(r_stock, r_mkt, alpha, beta):
    return r_stock - (alpha + beta * r_mkt)

def car_t_stat(ars, s):
    car = sum(ars)
    return car, car / (s * math.sqrt(len(ars)))

def damaged_shares(float_sh, daily_vol, days):
    h, tau = 0.0, daily_vol / float_sh
    for _ in range(days):
        h = h * (1 - tau) + daily_vol
    return h

def two_trader(groups, days):
    return sum(damaged_shares(f, v, days) for f, v in groups)

def pslra_capped(infl_at_purchase, purchase_price, mean_90d):
    return max(min(infl_at_purchase, purchase_price - mean_90d), 0.0)

def sec11(price_paid, offering, value_at_suit, sale=None, after_suit=False, neg_caus=0.0):
    paid = min(price_paid, offering)
    base = paid - value_at_suit
    if sale is None:
        d = base
    elif not after_suit:
        d = paid - sale
    else:
        d = min(paid - sale, base)
    return max(d - neg_caus, 0.0)

s = 0.018
ar = abnormal_return(41.5 / 50 - 1, 0.004, 0.0002, 1.10)
print(round(ar, 4), round(ar / s, 2))

car, t = car_t_stat([ar, -0.012], s)
print(round(car, 4), round(t, 2))

car2, t2 = car_t_stat([-0.006, -0.011], s)
print(round(car2, 4), round(t2, 2))

print(round(abs(ar) * 50, 2), round(abs(ar) * 50 * 0.75, 4))

print(round(pslra_capped(6.55, 52, 40.20), 2), round(pslra_capped(6.55, 52, 47.80), 2))

print(round(0.131 * 40, 3), round(0.131 * 48, 3), round(0.131 * 40 - 0.131 * 48, 3))

h1 = damaged_shares(80e6, 1.0e6, 120)
h2 = two_trader([(16e6, 0.8e6), (64e6, 0.2e6)], 120)
print(round(h1 / 1e6, 1), round(h2 / 1e6, 1))
print(round(h1 * 6.55 / 1e6, 1), round(h2 * 6.55 / 1e6, 1))

print(round(sec11(20, 20, 12), 2), round(sec11(20, 20, 12, 15), 2),
      round(sec11(20, 20, 12, 9, True), 2), round(sec11(20, 20, 12, 14, True), 2),
      round(sec11(20, 20, 12, neg_caus=2.40), 2))
```

**Output** (expected):



```
-0.1746 -9.7
-0.1866 -7.33
-0.017 -0.67
8.73 6.5475
6.55 4.2
5.24 6.288 -1.048
62.3 36.0
408.2 235.8
8.0 5.0 8.0 6.0 5.6
```

Production models must add day-by-day volume and price data, an inflation ribbon with multiple disclosures, class period start and end logic, lookback calculations by sale date, matching rules, and full audit trails from source data to each figure.

---

### Engagement Workflow

```mermaid
flowchart TD
    A["Retention and scope with counsel"] --> B["Collect alleged statements, disclosures, filings, and news"]
    B --> C["Collect price, volume, index, and holdings data"]
    C --> D["Market efficiency analysis"]
    D --> E["Event studies on statement dates and disclosure dates"]
    E --> F["Price impact and loss causation analysis"]
    F --> G["Disaggregate confounding information"]
    G --> H["Construct inflation ribbon: constant dollar and constant percentage"]
    H --> I["Apply PSLRA lookback and holder-level damages rules"]
    I --> J["Estimate damaged shares: proportional, two-trader, multi-trader"]
    J --> K["Aggregate damages and sensitivity analysis"]
    K --> L["Class certification, summary judgment, and trial support"]
    K --> M["Settlement valuation and plan of allocation"]
```

---

### Defense-Side and Rebuttal Analyses

Experts retained by defendants or reviewing plaintiffs' analyses commonly evaluate:

1. **Market efficiency**: failures of cause-and-effect evidence, thin trading, wide spreads, limited analyst coverage, or autocorrelation.
2. **Price impact at statement dates**: no significant price increase and a mismatch between generic statements and specific corrective disclosures.
3. **Corrective disclosure significance**: whether the disclosure revealed new information or merely repackaged public information, and whether the abnormal return is significant under a properly specified model.
4. **Confounding news**: unrelated items in the event window and appropriate apportionment.
5. **Model specification**: estimation window, index selection, and sensitivity to alternative specifications.
6. **Inflation method**: constant dollar versus constant percentage, and whether it is consistent with the plaintiff's liability theory (*Comcast*).
7. **Lookback and rebound**: application of the PSLRA cap and treatment of overreaction.
8. **Trading model**: calibration, volume adjustments, float definition, and institutional data.
9. **In-and-out traders and day traders**: whether they were treated correctly under the inflation method.
10. **Class period boundaries**: whether inflation existed at the start of the class period and whether the truth had been revealed before the stated end.
11. **Damages offsets**: gains realized on other trades, and Section 11 negative causation evidence.

#### Common Methodological Errors to Test For

- Attributing the entire price decline on a disclosure day to the fraud without disaggregation
- Measuring damages as the decline from purchase price to current price (the approach rejected in *Dura*)
- Using an estimation window that includes the event or other large news days
- Reporting a significant abnormal return without checking the multiple-testing problem
- Using a market-only model when the stock has strong industry exposure
- Selecting windows after seeing the results
- Treating non-significant pre-disclosure declines as proven leakage
- Applying constant-percentage inflation without a reasoned basis
- Ignoring the PSLRA lookback or applying it to the wrong date
- Using reported volume without adjusting for double counting or intermediated volume
- Including insider and affiliate shares in the float
- Failing to address in-and-out traders correctly
- Assuming a uniform inflation level across a class period in which partial disclosures occurred

---

### Accounting and Reporting Implications

| Topic | Treatment Summary |
| --- | --- |
| Defendant loss contingencies (ASC 450-20 / IAS 37) | Accrue probable and reasonably estimable losses, and disclose reasonably possible exposures. Early-stage securities class actions often carry no estimate because of uncertainty over certification and damages. |
| Settlement accrual | Recognized when probable and estimable, commonly after a settlement in principle or mediator's proposal |
| Insurance recoveries (directors and officers coverage) | Gain contingency treatment under ASC 450-30. Recognize when realization is assured or probable under the applicable model, and present gross. |
| Legal costs | Accounting policy election to expense as incurred or accrue, applied consistently |
| Restatement effects | Restated financial statements may trigger covenant effects, SOX certifications, and clawback considerations under SEC Rule 10D-1 and exchange listing standards |
| Derivative litigation | Related settlements and insurance recoveries are tracked separately |

---

### Fraud, Misconduct, and Claim Inflation Indicators

| Indicator | Possible Implication |
| --- | --- |
| Abnormal returns found only after trying many windows or models | Data mining |
| Event study with no disclosure of estimation window or model | Lack of reproducibility |
| Inflation equals the entire decline on a multi-news day | Missing disaggregation |
| Damages model with inflation at the class period start but no price increase at the first statement | Price maintenance assumption that needs support |
| Class period starting well before the first false statement | Overstated damaged share count |
| Unrealistically low turnover assumptions | Inflated damaged shares |
| Insider sales just before the disclosure | Evidence relevant to scienter, not damages |
| Short-seller report timed with options activity | Possible coordination, relevant to the information content of the report |
| Plan of allocation favoring particular claimant types | Allocation fairness issues |

These indicators raise questions for further testing and do not establish intent.

---

### Expert Report and Testimony Considerations

#### Report Components

1. Assignment, scope, and materials relied upon
2. Qualifications and compensation
3. Summary of opinions
4. Data sources, time stamps, and validation procedures
5. Event study specification, estimation window, test statistics, and robustness checks
6. Disaggregation analysis, with each assumption flagged as provided by counsel, derived from data, or an expert judgment
7. Inflation ribbon construction and methodology
8. Trading model calibration and sensitivity
9. Application of statutory limits, including the PSLRA lookback and Section 11 formula
10. Limitations and reservation to update
11. Exhibits and summaries compliant with FRE 1006

#### Admissibility Pressure Points (FRE 702 / Daubert)

Federal Rule of Evidence 702, as amended in 2023, requires the proponent to show it is more likely than not that the testimony meets the reliability requirements. Typical challenges:

- Is the event study specification testable, generally accepted, and applied to clean data?
- Are the significance thresholds applied consistently?
- Does the damages model match the liability theory (*Comcast*)?
- Is the disaggregation supported by evidence rather than assumed?
- Is the trading model calibrated to actual data or merely asserted?
- Can the analysis be reproduced from the produced data and code?
- Did the expert rely on counsel's assumptions about materiality, scienter, or the governing legal standard without an independent foundation?

**Conclusion**

Securities litigation damages sit at the intersection of law, finance, statistics, and accounting. A credible analysis begins with the claim type and its statutory damages rules, tests market efficiency, applies a transparent and reproducible event study, disaggregates confounding information, constructs a defensible inflation ribbon, applies statutory limits such as the PSLRA lookback, and estimates damaged shares with explicit trading-model assumptions and sensitivity ranges. Event studies establish statistical association and magnitude, and the legal conclusions on materiality, loss causation, and liability remain with the court. Doctrines evolve, so each engagement should verify the current law and the governing circuit's standards with counsel.

**Related Topics**

- Market Efficiency Testing and the Cammer and Krogman Factors
- Event Study Statistics: Patell, BMP, Corrado, and Bootstrap Tests
- Price Impact, Price Maintenance, and the Goldman Mismatch Analysis
- Loss Causation and Negative Causation Defenses
- Disaggregation of Confounding News
- PSLRA 90-Day Lookback Calculations
- Trading Models: Proportional, Two-Trader, and Multi-Trader
- Section 11 and Section 12(a)(2) Statutory Damages
- Securities Option and Debt Damages
- Plans of Allocation and Claims Administration
- Restatements, Materiality, and SAB 99
- SEC Disgorgement and Enforcement Remedies
- Daubert and FRE 702 Standards for Damages Experts
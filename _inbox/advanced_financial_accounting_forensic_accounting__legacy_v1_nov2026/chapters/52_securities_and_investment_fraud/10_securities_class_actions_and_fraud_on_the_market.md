## Securities Class Actions and Fraud on the Market


### Overview

A securities class action is a representative lawsuit in which one or more investors sue an issuer, its officers, and often its auditors, underwriters, or directors on behalf of everyone who bought or sold a security during a defined period and was harmed by a misstatement or omission. The most common vehicle is a claim under Section 10(b) of the Securities Exchange Act of 1934 and SEC Rule 10b-5. Its hardest element is *reliance*, because proving that thousands of investors each read and relied on a statement is impractical. The **fraud-on-the-market doctrine** solves this by presuming that investors in an efficient market rely on the integrity of the market price, which incorporates all public information, including the misstatement.

Forensic accountants and financial economists are central to these cases. They analyze whether the financial statements were misleading, whether the market was efficient, whether the statement moved the price, what caused the price decline, and how much each investor lost.

| Claim | Statute | Scienter required | Reliance required | Typical defendant | Typical forum issue |
| --- | --- | --- | --- | --- | --- |
| Fraud in connection with purchase or sale | Exchange Act §10(b), Rule 10b-5 | Yes (intent or severe recklessness) | Yes (often presumed via fraud on the market) | Issuer, officers, sometimes auditors | Federal court; PSLRA pleading rules |
| Control person liability | Exchange Act §20(a) | No for the control person's defense of good faith (burden on defendant) | Derivative of the primary violation | Executives, directors, parent companies | Requires a primary violation |
| Registration statement misstatement | Securities Act §11 | No (strict liability for the issuer; due diligence defense for others) | No (except where the investor bought after an earnings statement covering 12 months was available) | Issuer, directors, underwriters, experts | Federal or state court (*Cyan*, 2018); tracing |
| Prospectus or oral offering misstatement | Securities Act §12(a)(2) | No | No | Statutory sellers | Public offerings only (*Gustafson*, 1995) |
| Proxy solicitation misstatement | Exchange Act §14(a), Rule 14a-9 | Negligence suffices | Causation through the vote | Issuer, directors | Merger and say-on-pay disputes |
| Insider trading by contemporaneous traders | Exchange Act §20A | Follows the underlying violation | n/a | Insiders | Contemporaneous trading required |

### Foundational Concepts

- **Class action (Federal Rule of Civil Procedure 23).** A suit brought by representatives for an absent group. Rule 23(a) requires numerosity, commonality, typicality, and adequacy. Rule 23(b)(3) adds predominance of common questions and superiority of the class mechanism.
- **Private Securities Litigation Reform Act of 1995 (PSLRA).** Federal statute that tightened pleading standards (particularity for misstatements and a "strong inference" of scienter), stayed discovery during the motion to dismiss, created a lead-plaintiff process, added a safe harbor for forward-looking statements, capped damages through a 90-day lookback, and established proportionate liability for most defendants.
- **Securities Litigation Uniform Standards Act of 1998 (SLUSA).** Preempts most state-law class actions based on misrepresentations in connection with covered securities, steering them into federal court under federal standards.
- **Class period.** The window during which the alleged misstatements inflated the security's price. It runs from the first actionable misstatement to the last corrective disclosure.
- **Price inflation.** The amount by which the market price exceeded the price that would have prevailed without the misstatement:

$$I_t = P_t - V_t$$

where $P_t$ is the actual price and $V_t$ is the "true value" line, which is the but-for price absent the fraud.

- **Corrective disclosure and materialization of risk.** A corrective disclosure reveals the truth to the market. A materialization of a concealed risk is the event in which the hidden danger actually occurs. Either can support loss causation.
- **Efficient market (semi-strong form).** A market in which prices quickly reflect all publicly available information. The doctrine of fraud on the market depends on this concept.
- **Event study.** A statistical method that estimates whether a security's return on a given date was abnormal relative to what market and industry movements would predict.
- **Price impact.** The effect of a misstatement or its correction on the security's price. In current law, price impact is the central fact connecting the doctrine's presumption to the alleged fraud.
- **Fraud triangle (Cressey).** Pressure (earnings targets, covenants, compensation), opportunity (weak controls, aggressive estimates), and rationalization. Complaints frequently plead facts that map to these three elements as circumstantial evidence of scienter.

### Elements of a Rule 10b-5 Claim

| Element | Meaning | Where forensic analysis contributes |
| --- | --- | --- |
| Material misrepresentation or omission | A false statement, or a half-truth that omits facts necessary to make statements not misleading | Restatement analysis, GAAP departures, comparison of disclosures with internal data |
| Scienter | Intent to deceive, manipulate, or defraud, or severe recklessness | Red-flag analysis, insider sales, knowledge of internal reports |
| Connection with purchase or sale | Statement made in connection with trading in a security | Usually undisputed for public companies |
| Reliance | Investor relied on the misstatement, presumed under fraud on the market in an efficient market | Market efficiency and price impact analysis |
| Economic loss | Out-of-pocket loss | Damages models, trading models |
| Loss causation | The misrepresentation, not other factors, caused the loss | Event studies, disaggregation of confounding news |

The statute of limitations is the earlier of two years after discovery of the facts constituting the violation and five years after the violation (28 U.S.C. §1658(b)). The five-year period is a statute of repose that generally cannot be tolled.

---

### The Fraud-on-the-Market Doctrine

#### Origin and Logic

In *Basic Inc. v. Levinson* (1988), the Supreme Court held that a plaintiff who buys in an efficient market may be presumed to have relied on the integrity of the price, which reflects public misstatements. The reasoning is that an investor who buys at the market price relies on the price as an unbiased estimate of value. The presumption is rebuttable.

The logic chain is:

1. A public, material misstatement is made.
2. The security trades in an efficient market.
3. The misstatement distorts the market price, directly or by maintaining an inflated price.
4. The plaintiff buys at that price between the misstatement and the corrective disclosure.
5. The plaintiff is presumed to have relied on the price, so individual reliance does not have to be proven.

The conditions for the *Basic* presumption, as courts apply them, are: the misstatement was publicly known, it was material, the stock traded in an efficient market, and the plaintiff traded between the time of the misstatement and the time the truth was revealed.

#### Rebuttal of the Presumption

| Rebuttal | Basis |
| --- | --- |
| Market was not efficient | The security did not trade in a market that rapidly incorporated public information |
| No price impact | The misstatement did not affect the price (*Halliburton II*, 2014: defendants may present price impact evidence at class certification) |
| Misstatement immaterial | Defendants may offer this, but under *Amgen* (2013) materiality is not decided at class certification because it is a common question |
| Plaintiff would have traded anyway | Evidence that a specific plaintiff did not rely on market integrity, which defeats that individual's presumption |
| Plaintiff knew the truth | Actual knowledge of the concealed facts |
| Truth on the market | The correct information was already credibly known to the market, so the misstatement did not distort the price |

#### Alternative Presumption for Omissions

In *Affiliated Ute v. United States* (1972), the Court presumed reliance in cases primarily involving failures to disclose. Courts have narrowed its use where the complaint alleges affirmative misstatements, and the Supreme Court's decision in *Macquarie Infrastructure v. Moab Partners* (2024) held that a pure omission, meaning silence in the face of a line-item disclosure requirement that does not render any affirmative statement misleading, is not actionable under Rule 10b-5(b). Half-truths remain actionable.

#### Supreme Court Doctrinal Milestones

| Case (year) | Holding in brief |
| --- | --- |
| *Basic v. Levinson* (1988) | Adopted rebuttable fraud-on-the-market presumption; materiality for contingent events turns on probability and magnitude |
| *Halliburton I* (2011) | Plaintiffs need not prove loss causation at class certification |
| *Amgen v. Connecticut Retirement Plans* (2013) | Materiality need not be proven at class certification |
| *Comcast v. Behrend* (2013) | Class-wide damages model must be consistent with the liability theory |
| *Halliburton II* (2014) | *Basic* retained; defendants may rebut with price impact evidence at class certification |
| *Goldman Sachs v. Arkansas Teacher Retirement System* (2021) | Courts must consider all evidence on price impact, including the generic nature of a statement; defendants bear the burden of persuasion by a preponderance |
| *Dura Pharmaceuticals v. Broudo* (2005) | Purchase at an inflated price alone is not economic loss; plaintiff must plead and prove loss causation |
| *Tellabs v. Makor* (2007) | Inference of scienter must be cogent and at least as compelling as any opposing inference |
| *Stoneridge v. Scientific-Atlanta* (2008) | No private scheme liability against parties whose deceptive acts were not relied upon by investors |
| *Morrison v. National Australia Bank* (2010) | Section 10(b) applies to transactions in securities listed on U.S. exchanges and to domestic transactions in other securities |
| *Matrixx v. Siracusano* (2011) | No bright-line statistical significance test for materiality |
| *Janus Capital v. First Derivative* (2011) | Only the "maker" of a statement (one with ultimate authority) is primarily liable under Rule 10b-5(b) |
| *Omnicare v. Laborers District Council* (2015) | Opinion statements are actionable only in defined circumstances (not sincerely held, embedded false fact, or misleading omission about basis) |
| *Cyan v. Beaver County* (2018) | State courts retain jurisdiction over class actions pleading only Securities Act claims |
| *Lorenzo v. SEC* (2019) | Disseminating false statements with intent to defraud can create scheme liability under Rule 10b-5(a) and (c) |
| *Slack Technologies v. Pirani* (2023) | Section 11 requires the plaintiff to trace shares to the challenged registration statement |
| *Macquarie v. Moab* (2024) | Pure omissions are not actionable under Rule 10b-5(b) |
| *NVIDIA v. E. Ohman* and *Facebook v. Amalgamated Bank* (late 2024) | Certiorari dismissed as improvidently granted, leaving lower-court rulings in place |

Later decisions may have changed the law, so current primary authority should be checked.

```mermaid
flowchart TD
    A[Public misstatement] --> B{Efficient market?}
    B -->|No| X[No Basic presumption; individual reliance required]
    B -->|Yes| C{Price impact shown?}
    C -->|Defendants prove none by preponderance| X
    C -->|Price impact exists| D[Presumption of reliance applies]
    D --> E[Plaintiff traded between misstatement and corrective disclosure]
    E --> F[Class certification: common reliance question]
    F --> G[Merits: materiality, scienter, loss causation, damages]
```

**Key Points**

- Fraud on the market is a presumption of reliance, not a presumption of liability. Materiality, scienter, loss causation, and damages must still be proven.
- Price impact is the pivotal contested fact at class certification after *Halliburton II* and *Goldman*.
- *Basic* also permits rebuttal on an individual basis for plaintiffs who did not rely on the integrity of the market price.

---

### Market Efficiency Analysis

#### Cammer and Krogman Factors

Courts commonly use factors from *Cammer v. Bloom* (D.N.J. 1989) and *Krogman v. Sterritt* (N.D. Tex. 2001). They are guides, not mandatory tests, and no single factor decides the question.

| Factor | What the economist measures | Interpretation |
| --- | --- | --- |
| Average weekly trading volume | Weekly volume as a percentage of shares outstanding | *Cammer* suggested about 2% supports a strong presumption, 1% a substantial one, 0.5% a minimal one |
| Analyst coverage | Number of analysts, reports, and their timing | Coverage indicates that professionals analyze and disseminate information |
| Market makers and arbitrageurs | Number of market makers, institutional ownership, short interest | Capacity to trade the price back toward value |
| Form S-3 eligibility | Whether the issuer met the public-float and reporting-history tests (generally a public float of at least $75 million for primary offerings under current rules) | Proxy for a seasoned issuer with broad public information |
| Cause-and-effect price reaction | Statistical association between news and price movement | The most direct evidence of efficiency |
| Market capitalization | Size of equity value | Larger companies attract more attention |
| Bid-ask spread | Quoted and effective spread as a share of price | Lower spreads suggest lower trading friction |
| Public float | Shares not held by insiders | A high float suggests wide trading |

Non-equity securities, ADRs, over-the-counter stocks, and thinly traded issuers are analyzed with modified approaches, and results are more contested.

#### Testing Cause and Effect

The economist classifies days as news days (material company announcements) or non-news days, and compares the frequency of statistically significant returns.

**Example**

Over a 250-day period, the issuer announced material news on 20 days. The analyst finds statistically significant (5% level) abnormal returns on 11 of the 20 news days and on 12 of the other 230 days.

```python
news_days, news_sig = 20, 11
other_days, other_sig = 230, 12

p_news = news_sig / news_days
p_other = other_sig / other_days
odds_ratio = (news_sig / (news_days - news_sig)) / (other_sig / (other_days - other_sig))

print(f"Significant returns on news days:     {p_news:.1%}")
print(f"Significant returns on non-news days: {p_other:.1%}")
print(f"Odds ratio:                           {odds_ratio:.1f}")
```

**Output**

```text
Significant returns on news days:     55.0%
Significant returns on non-news days: 5.2%
Odds ratio:                           22.2
```

At a 5% significance level, about 5% of non-news days would be expected to show significant returns by chance. The observed 5.2% matches that expectation, while news days show a much higher rate, which is consistent with a market that reacts to information. A formal test of the difference (for example, a Fisher exact test) would normally be reported with the result. The analysis is sensitive to how news days are identified, so the classification rules should be fixed before the returns are examined.

---

### Price Impact and Event Studies

#### Market Model

For security $i$ on day $t$, the market model predicts the return from the market (and often an industry) return, using parameters estimated over a clean window that excludes the event period:

$$R_{i,t} = \alpha_i + \beta_i R_{m,t} + \varepsilon_{i,t}$$

The abnormal return, cumulative abnormal return, and test statistic are:

$$AR_{i,t} = R_{i,t} - (\hat\alpha_i + \hat\beta_i R_{m,t})$$



$$CAR_i(t_1,t_2) = \sum_{t=t_1}^{t_2} AR_{i,t}, \qquad t\text{-stat} = \frac{AR_{i,t}}{\hat\sigma}\quad\text{or}\quad\frac{CAR}{\hat\sigma\sqrt{L}}$$

where $\hat\sigma$ is the standard deviation of residuals in the estimation window and $L$ is the number of days in the event window. The test assumes approximately independent, normally distributed abnormal returns. That assumption weakens for thinly traded stocks, volatile periods, and event clustering, so robust and non-parametric alternatives are often reported.

**Example**

A company discloses on March 3 that it will restate two years of revenue. The prior close was $40.00. On that day the stock fell 9.0\% and the market index fell 0.5\%. Over a 120-day estimation window, the regression gave $\hat\alpha = 0.0003$, $\hat\beta = 1.2$, and a residual standard deviation of 2.1%.

```python
from scipy import stats

alpha, beta, sigma = 0.0003, 1.2, 0.021
n_est, p_prev = 120, 40.00
r_m, r_i = -0.005, -0.090

expected = alpha + beta * r_m
ar = r_i - expected
t = ar / sigma
df = n_est - 2
crit = stats.t.ppf(0.995, df)

print(f"Expected return (%):             {expected * 100:.2f}")
print(f"Abnormal return (%):             {ar * 100:.2f}")
print(f"t-statistic:                     {t:.2f}")
print(f"Significant at 1% (two-tailed):  {abs(t) > crit}")
print(f"Abnormal dollar decline:         ${abs(ar) * p_prev:.2f}")
```

**Output**

```text
Expected return (%):             -0.57
Abnormal return (%):             -8.43
t-statistic:                     -4.01
Significant at 1% (two-tailed):  True
Abnormal dollar decline:         $3.37
```

The announcement is associated with a statistically significant abnormal decline of about $3.37 per share. Whether the full amount is attributable to the alleged fraud depends on whether other information was released the same day (see the section on loss causation).

#### Front-End and Back-End Price Impact

| Approach | What it examines | Limitation |
| --- | --- | --- |
| Front-end impact | Price movement when the misstatement is made | A misstatement that merely confirms prior expectations may produce no movement while still keeping the price inflated |
| Back-end impact | Price movement when the truth is revealed | Requires the corrective event to be linked to the earlier misstatement |
| Inflation-maintenance theory | A false statement prevents the price from falling and so maintains existing inflation | Contested when statements are generic; the *Goldman* decision directs courts to weigh the mismatch between a generic statement and a specific corrective disclosure |

*Goldman* instructs that the "match" between a generic misstatement (for example, a statement about commitment to ethics) and a specific corrective disclosure (for example, news of a regulatory action) bears on whether the back-end price drop shows the earlier statement had price impact. The Second Circuit applied that guidance on remand and decertified the class in 2023.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="infl-title">
<title id="infl-title">Price Inflation and Corrective Disclosure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Price Inflation and Corrective Disclosure (svg_diagram)</text>
<polygon points="150,100 580,100 590,170 150,170" fill="#fff7e0" stroke="none" />
<line x1="60" y1="40" x2="60" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#ia)" />
<line x1="60" y1="230" x2="730" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#ia)" />
<polyline points="60,170 140,170 150,100 580,100 590,170 720,170" fill="none" stroke="#1f5fbf" stroke-width="3" />
<line x1="60" y1="170" x2="720" y2="170" stroke="#b03030" stroke-width="2" stroke-dasharray="6,4" />
<line x1="150" y1="60" x2="150" y2="230" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<line x1="585" y1="60" x2="585" y2="230" stroke="#666666" stroke-width="1" stroke-dasharray="3,3" />
<text x="64" y="38" font-family="Arial, sans-serif" font-size="11" fill="#111111">Price per share</text>
<text x="730" y="250" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">Time</text>
<text x="360" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">Actual market price (P)</text>
<text x="360" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b03030">True value line, price without the fraud (V)</text>
<text x="360" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Inflation I = P - V</text>
<text x="150" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Class period begins</text>
<text x="585" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Corrective disclosure</text>
<line x1="150" y1="260" x2="585" y2="260" stroke="#333333" stroke-width="2" marker-end="url(#ia)" />
<text x="368" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Class period: purchasers who hold through disclosure may claim inflation losses</text>
<text x="380" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Under inflation-maintenance, the price may already include inflation when the class period begins.</text>
</svg>

---

### Materiality

A fact is material if there is a substantial likelihood that a reasonable investor would view it as significantly altering the "total mix" of information (*TSC Industries v. Northway*, 1976; *Basic*, 1988). For contingent or speculative events, materiality depends on the probability of the event and its magnitude in relation to the company.

| Consideration | Detail |
| --- | --- |
| Quantitative | Size of the misstatement relative to earnings, revenue, assets, and key ratios. A common accounting rule of thumb is about 5% of pre-tax income, but it is not a legal safe harbor |
| Qualitative | Whether the item masks a change in earnings trend, hides failure to meet analyst expectations, affects covenant compliance, turns a loss into a profit, involves management, or concerns a significant segment (SEC Staff Accounting Bulletin 99) |
| Statistical | *Matrixx* (2011) rejected a requirement of statistical significance for adverse-event reports |
| Market reaction | A significant price reaction is evidence of materiality but not a requirement, and an absent reaction is not conclusive |
| Puffery | Vague optimism ("we are well positioned") is generally immaterial as a matter of law, while specific, verifiable statements are not |
| Opinions | Actionable under *Omnicare* when the speaker did not hold the opinion, when it contained an untrue embedded fact, or when it omitted facts about its basis that make it misleading |
| Forward-looking statements | Protected by the statutory safe harbor if identified as forward-looking and accompanied by meaningful cautionary language, or if made without actual knowledge of falsity |

---

### Scienter and Forensic Accounting Evidence

Under the PSLRA, a complaint must state with particularity facts giving rise to a "strong inference" of scienter, one that is cogent and at least as compelling as any opposing inference (*Tellabs*, 2007). Courts count facts holistically and do not isolate each allegation. Scienter is generally pleaded through direct evidence (internal reports, confidential witness accounts, admissions) or circumstantial evidence (motive and opportunity, conscious misbehavior, or recklessness).

| Circumstantial indicator | What the forensic accountant examines | Caution |
| --- | --- | --- |
| Restatement of financial statements | Size, period, nature of errors, and who was responsible | A restatement shows error, but by itself does not establish that management knew |
| GAAP violations | Revenue recognition, reserves, capitalization, off-balance-sheet structures | Courts commonly require additional facts beyond the violation |
| Internal control deficiencies | Material weaknesses disclosed or concealed; SOX Section 302 and 404 certifications | Certifications are not alone sufficient; they are stronger when the signers knew of contrary information |
| Insider stock sales | Percentage of holdings sold, timing, departures from past patterns, trading plan adoption date (Rule 10b5-1) | Sales under bona fide pre-set plans or for tax purposes weaken inference |
| Auditor resignation or qualification | Reasons, timing, disclosures on Form 8-K Item 4.01 | Several explanations may exist |
| Regulatory investigations | SEC subpoenas, DOJ inquiries, exchange inquiries | Investigation alone is not proof of fraud |
| Core operations | Whether the information was so central that senior officers must have known | Generally supplementary rather than sufficient |
| Confidential witnesses | Position, access, and basis of knowledge | Courts discount unreliable or vague accounts |
| Compensation structure | Bonus or equity tied to the inflated metric | Ordinary incentives are common to all executives and generally insufficient alone |
| Short-seller or whistleblower reports | Specific facts alleged, source credibility, subsequent confirmation | Courts have divided on how much weight these carry |

**Insider sales screening example.** An analyst computes the proportion of an executive's holdings sold during the class period, compares it with prior periods, and checks the timing relative to adverse internal information. A pattern of unusual, large sales shortly before a decline strengthens the motive inference. A consistent sale pattern under a plan adopted before the class period, or a small percentage of holdings, weakens it.

**Corporate scienter.** The scienter of a corporation is generally derived from the state of mind of the individuals who made or approved the statement, and some courts permit pleading it without identifying a single culpable officer where a statement was so dramatically false that it must have been approved by someone aware of the truth.

---

### Loss Causation

A plaintiff must show that the misrepresentation, not other factors, proximately caused the economic loss (*Dura*, 2005). A price drop that merely follows a purchase at an inflated price is insufficient on its own.

| Theory | Description |
| --- | --- |
| Corrective disclosure | Public revelation of the truth, in whole or in part |
| Materialization of the concealed risk | The hidden risk comes to pass and causes the loss |
| Partial or leakage disclosures | Gradual revelation through multiple events; economists test each date and the combined effect |
| Third-party sources | Short-seller reports, press articles, whistleblower filings, and analyst commentary have been accepted in some decisions and rejected in others, depending on whether the source revealed new, fraud-related facts to the market |

**Disaggregation.** When a disclosure date includes both fraud-related and unrelated news, the economist estimates the portion of the abnormal decline attributable to the fraud. Methods include intraday price analysis, reaction of peer firms, analyst commentary, and the timing of separate releases. This allocation is among the most contested issues in expert testimony.

**Illustration of a confounded disclosure.** On a day the company announces both a restatement and an unrelated product recall, the abnormal decline is $4.50 per share. If intraday evidence shows $0.50 followed the recall news alone, and the rest followed the restatement, the fraud-related decline is estimated at $4.00. The attribution must be supported by data and not only by assertion.

---

### Class Certification

At class certification, courts conduct a rigorous analysis of Rule 23. In securities cases the contested questions are reliance, efficiency, price impact, and the damages model.

| Issue | Plaintiff's showing | Defense challenge |
| --- | --- | --- |
| Market efficiency | Cammer and Krogman factors and an event study | Thin trading, absence of price reactions, or a different security type |
| Price impact | Statement-date or corrective-date price movement, inflation-maintenance theory | No movement, mismatch of generic statements to specific disclosures (*Goldman*) |
| Damages methodology | A class-wide, formulaic approach (out-of-pocket measure with an inflation ledger) | *Comcast* challenge: the model must measure only damages attributable to the theory of liability |
| Typicality and adequacy | Lead plaintiff with a claim like other class members | Unique defenses, conflicts, in-and-out traders, net sellers |
| Class period | Dates tied to the first misstatement and last corrective disclosure | Truncation if some statements are not actionable or have no price impact |
| Predominance | Reliance is common through the presumption | Individualized issues of knowledge, trading motives |

---

### Damages

#### Out-of-Pocket Measure

Damages under Rule 10b-5 are generally measured as out-of-pocket loss: the inflation in the price paid less the inflation in the price received (or the value retained). For a share purchased on day $b$ and held through the corrective disclosure, the unconstrained loss equals the inflation at purchase. For a share bought and sold within the class period, damages equal inflation at purchase minus inflation at sale, and are zero if inflation was the same or lower at purchase.

The **inflation ledger** can follow different patterns:

- *Constant dollar*: $I_t = I$ for all days in the class period.
- *Constant percentage*: $I_t = k\,P_t$, where $k$ is a fixed fraction of the price.
- *Variable*: Inflation changes as partial disclosures and new misstatements occur.

#### PSLRA 90-Day Lookback

Under 15 U.S.C. §78u-4(e), damages for a plaintiff who held the security cannot exceed the difference between the purchase price and the mean trading price over the 90 days beginning on the date of the corrective disclosure. If the plaintiff sold within the 90-day period, the mean trading price runs from the disclosure date to the sale date. The mean trading price is the average of the daily closing prices.

For shares purchased at price $P_b$ with inflation $I_b$, the capped per-share damages are:

$$d = \min\left(I_b,\; \max\left(P_b - \bar{P}_{90},\,0\right)\right)$$

and aggregate damages are:

$$D = \sum_{j} Q_j \times d_j$$

where $Q_j$ is the number of damaged shares in cohort $j$.

**Example**

A class period inflation of $4.00 per share applies, with a constant-dollar ledger. The mean closing price over the 90 days after the corrective disclosure is $36.00. Four investors are analyzed:

- Investor A bought 10,000 shares at $42.00 and held them.
- Investor B bought 5,000 shares at $38.00 and held them.
- Investor C bought 8,000 shares at $41.00 and sold them before the disclosure, when inflation was still $4.00.
- Investor D bought 6,000 shares at $39.00 and sold during the lookback window, with a mean closing price of $35.50 from the disclosure date through the sale date.

```python
inflation = 4.00

# name, shares, buy price, sold before disclosure?, applicable mean price
investors = [
    ("A", 10000, 42.00, False, 36.00),
    ("B",  5000, 38.00, False, 36.00),
    ("C",  8000, 41.00, True,  None),
    ("D",  6000, 39.00, False, 35.50),
]

total = 0.0
for name, shares, buy, sold_early, mean_px in investors:
    if sold_early:
        per_share = 0.0   # inflation at sale equals inflation at purchase
    else:
        per_share = min(inflation, max(buy - mean_px, 0.0))
    dmg = shares * per_share
    total += dmg
    print(f"{name}: shares={shares:>6,} per-share={per_share:5.2f} damages=${dmg:>9,.0f}")

print(f"Total aggregate damages: ${total:,.0f}")
```

**Output**

```text
A: shares=10,000 per-share= 4.00 damages=$   40,000
B: shares= 5,000 per-share= 2.00 damages=$   10,000
C: shares= 8,000 per-share= 0.00 damages=$        0
D: shares= 6,000 per-share= 3.50 damages=$   21,000
Total aggregate damages: $71,000
```

Investor B's recovery is limited by the lookback cap, because the purchase price was only $2.00 above the mean price, which is less than the $4.00 inflation. Investor C had no recoverable loss, because the inflation embedded in the sale price equaled the inflation in the purchase price (an in-and-out trader).

#### Class-Wide Aggregation: Trading Models

The class does not provide complete trade records, so the economist estimates how many shares purchased during the class period were still held at the end, using a trading model.

| Model | Approach | Consideration |
| --- | --- | --- |
| Proportional trading model | Assumes shares bought on any day are equally likely to be sold on any later day | Simple but tends to overestimate retention for stocks with large active-trader volume |
| Two-trader model | Separates active traders (high turnover) from passive holders, with different sale probabilities | Better fit for stocks with distinct investor types; requires assumptions about the split |
| Multi-trader models | Several investor groups with different turnover | More realistic; more parameters to defend |

Institutional holdings data (Form 13F filings), short interest, and volume patterns inform the calibration. The model must also exclude shares held by insiders and by defendants, and adjust for float.

**Illustration.** If the trading model estimates 38 million damaged shares, and the average per-share damages after the lookback cap are $3.20, the aggregate damages are 38,000,000 × $3.20 = $121.6 million. If a settlement were reached at 5\% of that figure, it would be about $6.1 million. These are illustrative numbers.

#### Securities Act Section 11 Damages

Section 11(e) measures damages as the difference between the amount paid (not exceeding the offering price) and, depending on the facts, the value at the time of suit or the price at which the security was sold. Defendants may prove **negative causation**: that part or all of the decline resulted from factors other than the misstatement.

**Example.** An IPO prices at $20.00 and plaintiffs purchase in the offering. When suit is filed, the stock trades at $12.00, so the statutory damage is $8.00 per share. If defendants establish that $3.00 of the decline resulted from a market-wide fall, damages are reduced to $5.00 per share. For 10 million shares, the damages are $50 million.

#### Proportionate Liability

Under the PSLRA, defendants who did not knowingly commit the violation are generally liable only for their proportionate share of fault, while knowing violators remain jointly and severally liable. Defendants may also seek contribution.

---

### Procedural Lifecycle

```mermaid
flowchart TD
    A[Stock drop on disclosure] --> B[First complaint filed]
    B --> C[PSLRA notice published; 60 days for lead plaintiff motions]
    C --> D[Court appoints lead plaintiff and lead counsel]
    D --> E[Consolidated amended complaint]
    E --> F[Motion to dismiss; discovery stayed]
    F -->|Granted| G[Dismissal and possible appeal]
    F -->|Denied| H[Discovery]
    H --> I[Class certification: efficiency, price impact, damages model]
    I --> J[Expert discovery, Daubert, summary judgment]
    J --> K[Mediation and settlement, or trial]
    K --> L[Court approval, plan of allocation, claims process]
```

| PSLRA feature | Detail |
| --- | --- |
| Lead plaintiff | The movant with the largest financial interest who satisfies Rule 23 is presumed most adequate, typically an institutional investor |
| Notice | The first plaintiff publishes notice within 20 days of filing, opening a 60-day window for lead plaintiff motions |
| Heightened pleading | Each misleading statement and the reasons it was misleading must be pleaded with particularity, with a strong inference of scienter |
| Discovery stay | Discovery is stayed during the motion to dismiss, subject to narrow exceptions to preserve evidence |
| Safe harbor | Protects identified forward-looking statements with meaningful cautionary language, or those made without actual knowledge of falsity |
| Fee awards | Attorney fees are limited to a reasonable percentage of the amount recovered |
| Sanctions | Mandatory review of Rule 11 compliance at the end of litigation |
| Proportionate liability | Limits joint and several liability to knowing violators |
| Professional plaintiff limits | Restrictions on serving as lead plaintiff in many actions |

**Federal-forum provisions.** Many issuers adopt charter or bylaw provisions requiring Securities Act claims to be filed in federal court. The Delaware Supreme Court upheld their facial validity in *Salzberg v. Sciabacucchi* (2020).

---

### Settlement and Distribution

Settlement is the typical outcome for cases that survive a motion to dismiss. Aggregate figures are commonly reported by research groups such as Cornerstone Research and the Stanford Securities Class Action Clearinghouse. Typical figures include roughly 200 or more federal filings in recent years, a dismissal rate that is substantial, and a median settlement in the low-to-mid teens of millions of dollars, with settlements expressed as a median percentage of plaintiff-style damages in the mid-single digits [Unverified: confirm current figures from the most recent annual reports].

| Settlement factor | Influence |
| --- | --- |
| Size of provable damages | Larger damages generally increase settlement value in absolute dollars but lower it as a percentage |
| Institutional lead plaintiff | Associated with higher settlements in published studies |
| Accompanying SEC or DOJ action, restatement, or auditor involvement | Generally increase settlement value |
| Strength of scienter and loss causation evidence | Directly affects risk-adjusted value |
| D&O insurance limits | Constrain resources in many cases |
| Related derivative suits | Often follow securities class actions |

**Plan of allocation.** After approval, the net settlement fund (after fees and administration) is allocated pro rata by "recognized loss", a formula that applies the inflation ledger and the lookback cap to each claimant's transactions. For example, if the net fund is $9.0 million and valid claims total $90 million in recognized loss, each claimant receives 10% of recognized loss, so a claimant with $200,000 recognized loss receives $20,000.

---

### Forensic Expert Workflow

1. **Define the allegations.** Identify each alleged misstatement, its date, speaker, and the corrective disclosure dates.
2. **Gather data.** Daily and intraday prices, volume, bid-ask data, market and industry indexes, SEC filings, press releases, call transcripts, analyst reports, news, short interest, institutional holdings, and internal documents when available.
3. **Test market efficiency.** Apply the Cammer and Krogman factors, and run a cause-and-effect event study using a pre-specified definition of news days.
4. **Run event studies.** Estimate market (and industry) model parameters on a clean estimation window, compute abnormal returns on statement and disclosure dates, and test significance with appropriate adjustments for volatility and multiple event dates.
5. **Analyze the content of each event.** Read analyst commentary and news to see what the market reacted to, separating fraud-related from confounding information.
6. **Evaluate materiality and accounting.** Compare statements with GAAP, quantify misstatements, consider qualitative factors, and review any restatement.
7. **Construct the inflation ledger.** Choose and justify constant-dollar, constant-percentage, or variable inflation, tied to the event study findings.
8. **Model trading.** Estimate retained shares using a proportional or multi-trader model, and exclude insider and defendant holdings.
9. **Calculate damages.** Apply the out-of-pocket measure and the 90-day lookback cap, and report ranges and sensitivities.
10. **Test alternatives.** Examine whether other news, industry events, or market conditions explain the price movement.
11. **Report and defend.** Document methodology, sources, code, and limitations so that opinions meet the reliability requirements of Federal Rule of Evidence 702.

**Admissibility.** Courts assess whether expert opinions rest on sufficient facts or data, reliable methods, and a reliable application to the case (Rule 702 and the *Daubert* line of cases). Challenges often target the choice of estimation window, treatment of confounding news, the use of intraday data, and assumptions in trading models.

---

### Defenses and Contested Issues

| Issue | Typical arguments |
| --- | --- |
| Falsity and materiality | Statements were accurate, puffery, opinion, or immaterial |
| Safe harbor and bespeaks caution | Forward-looking statements accompanied by meaningful cautionary language |
| Scienter | The alternative inference (good faith, honest error, reliance on advisors) is more compelling |
| Truth on the market | Information was already public |
| Market efficiency | Thinly traded or illiquid securities |
| Price impact | No statement-date or corrective-date effect, or mismatch with generic statements |
| Loss causation | Decline caused by market, industry, or unrelated company news |
| Damages | Overstated inflation, trading-model errors, ignoring the lookback cap |
| Statute of limitations and repose | Claims filed beyond two years from discovery or five years from violation |
| Reliance on professionals | Auditors, counsel, and underwriters (due diligence defense under Section 11) |
| Extraterritoriality | *Morrison* limits claims on securities traded on foreign exchanges |
| Scheme liability and maker issues | *Janus* and *Stoneridge* limit liability of secondary actors |

Critiques of the underlying doctrine include arguments that markets are not always efficient (behavioral finance literature), that the theory presumes reliance on price rather than on the statement itself, and that the litigation transfers wealth from current shareholders to past ones. Courts have retained *Basic*, and supporters point to its role in enabling private enforcement.

---

### Emerging Issues

[Inference] Recent trends in filings and theories, which may continue to evolve:

- Claims involving artificial intelligence capabilities ("AI-washing"), cybersecurity incidents, and climate or sustainability statements
- Special purpose acquisition company (SPAC) mergers and their forward-looking projections
- Crypto-asset and digital-asset securities claims, where the questions of whether the asset is a security and whether the market is efficient are contested
- Claims after short-seller reports and whistleblower disclosures
- Event-driven litigation following regulatory actions, product recalls, and operational failures
- Use of generic statements and inflation-maintenance theory after *Goldman*
- Application of the *Macquarie* holding on pure omissions to line-item disclosure claims
- Section 11 tracing for direct listings and shelf offerings after *Slack*

---

### Controls and Risk Management

| Area | Practice |
| --- | --- |
| Disclosure governance | Disclosure committee, documented review of earnings releases and filings, and sub-certifications from business units |
| Accounting controls | Internal control over financial reporting, estimate review, timely evaluation of restatement triggers |
| Forward-looking statements | Identify as forward-looking, tailor cautionary language to actual risks, and update when circumstances change |
| Earnings calls and investor communications | Scripts, training, and review for statements about specific facts |
| Insider trading | Pre-clearance, Rule 10b5-1 plan governance, and blackout periods |
| Selective disclosure | Regulation FD compliance |
| Whistleblower and escalation channels | Documented investigation of internal concerns |
| Insurance | Directors and officers liability coverage adequate to likely exposure |
| Litigation readiness | Document preservation, event study analysis soon after a price decline, and early coordination with counsel |
| Investor-side practices | Institutional investors monitor class action notices, evaluate lead plaintiff roles, and decide on opt-out in light of potential individual recovery |

---

### Common Pitfalls

| Pitfall | Consequence | Safeguard |
| --- | --- | --- |
| Treating a price decline as proof of fraud | Fails *Dura* loss causation | Event study and disaggregation of confounding news |
| Ignoring intraday data | Misattributing price moves when several announcements occur on one day | Use time-stamped news and intraday prices |
| Contaminated estimation window | Biased expected returns | Exclude prior event dates from the window |
| Multiple testing across event dates | Spurious significance | Pre-specify event dates, report all tests |
| Constant-dollar ledger without support | Overstated or understated damages | Tie inflation changes to price reactions |
| Ignoring the 90-day lookback | Damages exceed the statutory cap | Apply the cap per investor and per sale date |
| Counting in-and-out traders | Overstated aggregate damages | Model purchases and sales with inflation at both |
| Failing to exclude insiders and defendants | Overstated damaged shares | Adjust float and holdings |
| Treating GAAP errors as automatic scienter | Weak pleading and analysis | Combine accounting evidence with knowledge evidence |
| Using unreliable efficiency proxies | Rejection at class certification | Combine the Cammer factors with a direct cause-and-effect test |

**Key Points**

- Fraud on the market presumes reliance through the integrity of an efficient market's price. It does not presume materiality, scienter, loss causation, or damages.
- Price impact, market efficiency, and the match between the alleged misstatement and the corrective disclosure are central at class certification.
- Event studies are the primary tool for efficiency, price impact, loss causation, and inflation estimation, but they require clean windows, proper treatment of confounding news, and transparent assumptions.
- Damages under Rule 10b-5 are out-of-pocket, constrained by the PSLRA 90-day lookback, and aggregated through trading models.
- Forensic accountants contribute through accounting analysis, scienter indicators, damages modeling, and the reliability of expert methodology.

**Conclusion**

Securities class actions and the fraud-on-the-market doctrine allow dispersed investors to recover for misstatements that distorted the price of a security. The doctrine supplies the reliance element through the efficiency of the market, and modern litigation turns on whether the market was efficient, whether the statement affected the price, whether the truth caused the later decline, and how many investors suffered how much loss. Forensic accountants and financial economists reconstruct the facts from financial statements, trading data, and news, test them with event studies, build inflation ledgers and trading models, apply the PSLRA's statutory limits, and present opinions that must survive scrutiny under Rule 702. Outcomes depend heavily on pleading standards, the price impact framework from *Halliburton II* and *Goldman*, and the quality and transparency of the expert analysis.

**Related Topics**

- Event study methodology and its statistical assumptions
- Loss causation and disaggregation of confounding information
- Materiality and Staff Accounting Bulletin 99
- Restatements and accounting fraud indicators
- Securities Act Section 11 and underwriter due diligence
- Derivative litigation and director liability
- Proxy and merger class actions under Section 14(a)
- Auditor liability and PCAOB standards
- SEC enforcement and parallel proceedings
- D&O insurance and settlement funding
- Damages estimation and expert witness standards under Rule 702
- Forensic analysis of trading data
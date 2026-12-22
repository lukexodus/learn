## Executive Compensation Disclosure and Backdating Risks


### Purpose and Scope

Executive compensation disclosure rules let investors, directors and auditors see what executives are paid, how pay relates to performance, and whether the process that sets pay is sound. Equity awards are the largest and most judgmental component of that pay. The date an award is granted fixes its exercise price and its accounting cost, which makes grant-date practices a central focus of forensic accounting.

**Backdating** means recording a grant date earlier than the date the award was actually approved or finalized, so that the exercise price reflects a lower historical share price. **Spring-loading** means granting options shortly before the release of favorable material nonpublic information (MNPI). **Bullet-dodging** means delaying grants until after unfavorable MNPI is released. Each practice moves value to executives without it appearing in reported pay, and each can distort the financial statements, tax reporting and public disclosures at once.

This topic covers:

- The US disclosure framework for executive pay (Regulation S-K Item 402, Section 16 reporting, clawback rules) and international equivalents.
- How backdating works, and its accounting, tax, legal and internal control consequences.
- Detection analytics, forensic procedures and preventive controls.

**Key Points**

- A backdated option is in the money at the true grant date, and under older accounting rules that intrinsic value was often never expensed. Backdating therefore usually produces an accounting error as well as a disclosure problem.
- One act can create exposure under securities law, tax law (Sections 409A, 422 and 162(m) of the US Internal Revenue Code), corporate law (fiduciary duty), and the Sarbanes-Oxley (SOX) internal control and certification regimes.
- Detection combines statistical patterns in price data, timing gaps in filings, and documentary evidence such as approval records, system logs and file metadata.

### Grant Date Refresher

Under IFRS 2 *Share-based Payment* and ASC 718 *Compensation, Stock Compensation*, equity-settled awards to employees are measured at fair value on the **grant date**, and that value is recognized as cost over the vesting period.

- **IFRS 2:** the date the entity and the counterparty agree to the arrangement (a shared understanding of its terms), with any required approval obtained.
- **ASC 718:** the date on which the employer and employee reach a mutual understanding of the key terms, required approvals are obtained, and the employee begins to be affected by changes in the share price.

Share price, exercise price, volatility window and risk-free rate are all taken as of the grant date. A wrongly dated grant therefore misstates every input.

### The US Executive Compensation Disclosure Framework

#### Regulation S-K Item 402 Components

| Item 402 paragraph | Disclosure | Relevance to equity awards and grant timing |
| --- | --- | --- |
| **(a)(3)** | Named executive officers (NEOs): principal executive officer, principal financial officer, and the three other most highly compensated executive officers. | Defines who is covered by the tables. |
| **(b)** | Compensation Discussion and Analysis (CD&A). | Narrative on objectives, pay elements and decision-making, including practices on timing of option grants. |
| **(c)** | Summary Compensation Table (SCT). | Reports the aggregate **grant-date fair value** of stock and option awards computed under ASC 718, not the expense recognized. |
| **(d)** | Grants of Plan-Based Awards table. | Shows grant date, exercise price and grant-date fair value, and shows the closing market price on the grant date where it exceeds the exercise price. |
| **(f)** | Outstanding Equity Awards at Fiscal Year-End. | Shows unexercised options, exercise prices and expiration dates. |
| **(g)** | Option Exercises and Stock Vested. | Shows value realized on exercise and vesting. |
| **(j)** | Potential payments on termination or change in control. | Shows acceleration and other award consequences. |
| **(k)** | Director compensation. | Applies equity-award transparency to directors. |
| **(u)** | CEO pay ratio. | Ratio of CEO pay to median employee pay. |
| **(v)** | Pay versus performance (PvP). | Reports "compensation actually paid" and relates it to performance measures. |
| **(w)** | Clawback policy and recovery disclosure. | Describes recovery of erroneously awarded compensation. |
| **(x)** | Option grant timing policies and practices. | Narrative on grant timing relative to MNPI releases, plus a table of grants made close to MNPI filings. |

**SCT valuation history.** Before the 2006 overhaul, the SCT reported the number of options granted rather than a dollar value. The 2006 rules reported the dollar amount recognized as expense for financial reporting, and later amendments moved to the aggregate grant-date fair value. [Inference: exact transition dates are less important than the point that the current measure ties the disclosure directly to the grant date and the option pricing inputs at that date.] A misdated grant therefore misstates the SCT, the Grants of Plan-Based Awards table and the financial statements together.

**Compensation actually paid (PvP).** The PvP measure starts from SCT total pay and replaces the grant-date fair value of equity awards with fair-value changes through the period:

$$CAP = SCT_{total} - FV_{grant}^{\,year} + FV_{yearend}^{\,unvested\ current} + \Delta FV^{\,unvested\ prior} + FV_{vest}^{\,granted\ and\ vested} + \Delta FV^{\,prior\ vested} - FV_{prior\ yearend}^{\,forfeited} + \text{dividends} \pm \text{pension adjustments}$$

This measure moves with the share price, so a misdated or mispriced award flows into several years of PvP disclosure.

#### Item 402(x): Option Grant Timing Disclosure

Item 402(x) was adopted in 2022 alongside the amendments on Rule 10b5-1 trading plans. Based on the sources reviewed, it works as follows:

- **Narrative (402(x)(1)):** the issuer describes its policies and practices on timing option awards in relation to the disclosure of MNPI. This covers how the board or compensation committee decides when to grant awards, whether and how MNPI is considered when setting timing and terms, and whether the issuer has timed MNPI disclosure to affect the value of executive pay. The narrative covers all option grantees, not only NEOs. "Option" includes stock appreciation rights and similar instruments with option-like features, and issuers that grant no options still address whether they have a timing policy or practice.
- **Table (402(x)(2)):** a table is required if, during the last fiscal year, the issuer granted an option to an NEO within an MNPI window. The window runs from four business days before to one business day after the filing of a Form 10-Q, Form 10-K, or a Form 8-K that discloses MNPI. If no such grants occurred, the table may be omitted.
- **Effective date for window purposes:** an option is treated as granted on its effective date, even if the committee approved it earlier.
- **Timing of first disclosures:** the requirement applied beginning with the first full fiscal period starting on or after April 1, 2023 (October 1, 2023 for smaller reporting companies), so calendar-year issuers first provided it in annual reports for fiscal 2024. [Unverified: secondary summaries describe the start date in different terms, so confirm against the adopting release.]

The rule is a disclosure rule. It does not prohibit grants near MNPI releases, but a table entry attracts attention and the narrative must be accurate.

#### Section 16 Reporting

Directors, officers and 10% holders report option grants on **Form 4**, due within **two business days** of the transaction. SOX introduced this requirement (effective August 29, 2002). Before then, many grants were reported only after fiscal year-end, which left a long gap between the true grant date and the public record. The Form 4 filing date is therefore a key forensic anchor, and a grant documented weeks before the Form 4 was filed is a red flag.

#### Clawback Requirements (Rule 10D-1)

Rule 10D-1 under the Exchange Act requires listed issuers to adopt a policy for recovering incentive-based compensation erroneously awarded to current and former executive officers after an accounting restatement. Based on the SEC's summary:

- **Triggers:** a restatement due to material noncompliance with financial reporting requirements ("Big R"), and a restatement correcting an error that is material to previously issued statements or would be material if left uncorrected in the current period ("little r").
- **Look-back:** incentive-based compensation received during the three completed fiscal years before the date the issuer is required to prepare the restatement.
- **Amount:** the pre-tax excess of what was received over what would have been received based on the restated figures.
- **No-fault recovery:** recovery is required without a fault element, subject only to limited impracticability exceptions (cost of recovery exceeding the amount recoverable, conflict with certain home-country law, or tax qualification of a retirement plan).
- **No indemnification:** issuers may not indemnify executives against recovery.
- **Disclosure:** amounts recovered or outstanding must be disclosed, with detail for amounts outstanding 180 days or longer.

The rule became effective January 27, 2023, listing standards had to be effective by November 28, 2023, and issuers had 60 days after that to adopt policies. **SOX Section 304** separately allows recovery of bonuses and equity-related profits from the CEO and CFO after a misconduct-related restatement. A backdating-driven restatement can trigger both regimes.

#### Say-on-Pay

Dodd-Frank requires periodic non-binding shareholder votes on executive pay (Rule 14a-21): a say-on-pay vote at least every three years and a frequency vote at least every six years. [Inference: investors and proxy advisors use disclosed grant practices, including timing and discretion, when forming voting positions, so weak grant-timing disclosure can raise the risk of negative votes.]

#### Pending Changes to the Framework

The framework is under review. Verify the status of the following before relying on any of it.

- **Filer status proposal (May 2026).** The SEC proposed on May 19, 2026 (Release No. 33-11419) a two-tier filer framework. Law-firm summaries describe it as a proposal that is not self-effectuating, so current rules still apply. If adopted, companies that would become non-accelerated filers (about 81% of public companies, by one estimate) would be relieved of the CD&A, the PvP table, the CEO pay ratio, quantified termination and change-in-control estimates, the golden parachute table and compensation risk disclosure. They would report three NEOs instead of five, present a two-year SCT, and no longer need mandatory say-on-pay votes. Narrative termination and change-in-control disclosure would remain, and large accelerated filers would keep full Item 402 disclosure. The comment period closed on July 20, 2026.
- **Item 402 reform agenda item.** The Spring 2026 regulatory agenda lists "Executive Compensation Disclosure Reform" at the proposed-rule stage with an aspirational fall 2026 target, described as an effort to rationalize Item 402. The sources reviewed do not say whether it would change Item 402(x), PvP or the clawback disclosure rules for large filers. [Unverified: the content and timing of any further proposal.]

If smaller issuers disclose less, **less public information may exist** about their grant practices. Reviewers should plan to rely more on primary records (board minutes, equity administration data, Form 4 filings) than on proxy tables.

#### International Equivalents

| Framework | Relevant requirement |
| --- | --- |
| **IFRS 2** | Disclosure of the nature and extent of share-based payment arrangements, valuation inputs, and the effect on profit or loss. |
| **IAS 24** | Disclosure of key management personnel compensation by category, including share-based payment. |
| **UK Directors' Remuneration Report** | Single total figure of remuneration for directors, including share-based awards, with a binding policy vote and an annual advisory vote on the report. |
| **EU Shareholder Rights Directive II** | Remuneration policy and report disclosures with shareholder votes. |

### How Backdating Works

```mermaid
flowchart TD
    A["Committee decides to grant options (true decision date)"] --> B["Management reviews recent price history"]
    B --> C{"Choose grant date"}
    C -- "Honest" --> D["Effective date = decision date, exercise price = close on that date"]
    C -- "Backdated" --> E["Documented date = earlier date with a lower close"]
    E --> F["Exercise price set at the lower close"]
    F --> G["Option is in the money at the true grant date"]
    G --> H["Intrinsic value not expensed, records show the earlier date"]
    H --> I["Form 4 filed late or dated to match the documented date"]
    D --> J["No intrinsic value at grant"]
```

**Common methods**

- **Hindsight selection:** reviewing the price series after the actual decision and choosing the lowest close in a recent window (often the prior month or quarter).
- **Unanimous written consent (UWC) backdating:** consents are circulated and signed after the fact but dated to the earlier date.
- **Meeting-date fiction:** minutes of a meeting that did not occur on the stated date, or that did not approve specific grantees and amounts.
- **Incomplete approvals treated as final:** a board approves a pool, but individual allocations are completed later, while the earlier board date is recorded as the grant date.
- **Delegated grants:** officers with delegated authority grant options to employees and select a favorable date.
- **System manipulation:** changing grant dates in the equity administration system after the grant is entered.

**Why it shows up in data.** An option priced at the lowest close of a window will tend to have fallen before the documented date and risen afterward. A date supposedly chosen independently of price therefore shows negative average abnormal returns before the date and positive average abnormal returns after it.

#### Spring-Loading and Bullet-Dodging

- **Spring-loading:** the award is made when management knows favorable MNPI is about to be released. The grant date is genuine, but the exercise price understates the value the market will soon recognize.
- **Bullet-dodging:** the award is postponed until after bad news is released, so the exercise price is lower than it would have been.
- **Disclosure link:** Item 402(x) targets these practices through the narrative on MNPI considerations and the table of grants close to MNPI filings.
- **Legal distinction:** backdating usually involves false records. Spring-loading and bullet-dodging may involve no false records but can raise fiduciary and insider-trading issues. [Inference: outcomes are fact-specific and depend on the board's knowledge and the plan terms.]

### Accounting Consequences

#### Under the Old Intrinsic Value Method (APB 25, before 2006)

Under APB Opinion No. 25, options granted at the market price produced no compensation cost, while options granted in the money required expense equal to intrinsic value over the vesting period. The **measurement date** was the first date on which the number of options and the exercise price were both known and approved. Backdating made options look at-the-money when the measurement-date price was actually higher, so intrinsic value was never expensed.

#### Under ASC 718 and IFRS 2 (Fair Value Method)

Cost is based on grant-date fair value, so even an at-the-money option carries expense. Backdating creates an error because the **wrong grant date** is used. The valuation uses a lower share price than the one at the actual grant date, and the exercise price sits below the actual-date market price, so fair value is understated.

**Example**

A company documents the grant of 500,000 options on 15 March, with a closing price of $24.00 and an exercise price of $24.00. Approvals were actually completed on 12 April, when the closing price was $31.00. The options vest at the end of 4 years. Inputs at both dates: expected term 6 years, volatility 35%, risk-free rate 4.2%, no dividends.

**Output**

| Measure | Recorded (documented date) | Correct (actual date) |
| --- | --- | --- |
| Share price | $24.00 | $31.00 |
| Exercise price | $24.00 | $24.00 |
| Black-Scholes-Merton fair value per option | $10.03 | $15.70 |
| Total grant-date fair value (500,000 options) | $5,015,000 | $7,850,000 |
| Understatement of total cost |  | $2,835,000 |
| Understatement per year (4-year straight-line) |  | $708,750 |

Fair value per option is about 56.5% higher at the correct date. Under the old intrinsic-value method, the unrecorded cost would have been ($31.00 − $24.00) × 500,000 = $3,500,000, or $875,000 per year.

**Example (script)**

```python
import math
from statistics import NormalDist

N = NormalDist().cdf

def bsm(S, K, T, r, s, q=0.0):
    d1 = (math.log(S / K) + (r - q + 0.5 * s * s) * T) / (s * math.sqrt(T))
    d2 = d1 - s * math.sqrt(T)
    return S * math.exp(-q * T) * N(d1) - K * math.exp(-r * T) * N(d2)

opts, K, T, r, s = 500_000, 24.0, 6, 0.042, 0.35
recorded = round(bsm(24.0, K, T, r, s), 2)
actual = round(bsm(31.0, K, T, r, s), 2)
print(recorded, actual, round(opts * (actual - recorded)))
```

**Output**



```
10.03 15.7 2835000
```

#### Other Accounting and Reporting Consequences

- **Error correction:** the misstatement is an error under ASC 250 (IAS 8 under IFRS). Materiality is assessed quantitatively and qualitatively (SAB 99), and prior-period errors are evaluated using both rollover and iron-curtain approaches (SAB 108). Evidence of management misconduct can make a numerically small misstatement material. Many backdating cases led to multi-year restatements.
- **Payroll and withholding:** discounted options can create unrecorded payroll tax and withholding obligations.
- **Deferred taxes:** the wrong grant date changes the deductible amount and the deferred tax asset.
- **Presentation:** prior-year SCT, equity roll-forwards and diluted EPS (through the treasury stock method) are affected.
- **Clawback trigger:** a restatement caused by backdating can trigger Rule 10D-1 recovery if incentive-based compensation was affected, and SOX 304 recovery from the CEO and CFO.

### Tax Consequences (US)

| Provision | Effect of a discounted option |
| --- | --- |
| **Section 409A** | An option granted with an exercise price below fair market value on the grant date is generally treated as deferred compensation that fails 409A. The employee faces income inclusion on vesting, an additional 20% tax and premium interest. The employer faces withholding and reporting failures. |
| **Section 422 (incentive stock options)** | An ISO requires an exercise price at least equal to fair market value at grant. A discounted option does not qualify and is treated as a nonqualified option. |
| **Section 162(m)** | Before 2018, options had to be granted at fair market value to qualify for the performance-based exception to the $1 million deduction limit, so backdated options could cost the employer the deduction. The 2017 tax reform eliminated the exception for most arrangements. [Inference: the issue is mainly historical for new grants but can still matter for grandfathered arrangements.] |
| **Remediation** | The IRS has published corrective procedures for certain 409A failures. [Unverified: availability and conditions depend on the year, the type of failure and the executive's status, so tax counsel should confirm current rules.] |

### Legal and Governance Dimensions

- **Securities violations:** false statements in proxy statements, annual reports and Form 4s, books-and-records and internal-controls violations under the Exchange Act, and false certifications under SOX 302 and 906.
- **Fiduciary duty:** Delaware decisions in *Ryan v. Gifford* (2007), *In re Tyson Foods* (2007) and *Desimone v. Barrows* (2007) addressed backdating and spring-loading claims. Courts treated knowing backdating contrary to shareholder-approved plan terms as potentially a breach of the duty of loyalty and bad faith, and allowed some spring-loading claims to proceed. [Inference: later cases and statutory changes, including Delaware amendments on delegation of equity grant authority, affect how these principles apply today.]
- **Origin of the enforcement wave:** academic studies, notably by Erik Lie (2005) and by Randall Heron and Erik Lie (2007 and 2009), documented abnormal return patterns around option grants, and press coverage in 2006 triggered widespread SEC, Department of Justice and company-led investigations. Companies named in investigations included Comverse Technology, Brocade Communications, UnitedHealth Group, Broadcom, Vitesse Semiconductor, Mercury Interactive and Monster Worldwide. [Unverified: outcomes varied, including restatements, civil settlements, officer bars and criminal cases with mixed results, and estimates of the share of firms that backdated differ across studies.]
- **Individual liability:** officers who approved or concealed backdated grants have faced civil penalties, officer-and-director bars, repayment of compensation and, in some cases, criminal charges. Directors can face derivative suits.

### Detection Analytics

#### Price-Pattern Tests

**Abnormal return around grant dates.** Estimate a market model over a clean estimation window, then compute abnormal returns and cumulative abnormal returns (CAR):

$$AR_{i,t} = R_{i,t} - (\hat{\alpha}_i + \hat{\beta}_i R_{m,t}), \qquad CAR_i(a,b) = \sum_{t=a}^{b} AR_{i,t}$$

For a sample of $n$ grants, the average CAR is tested with a $t$-statistic:

$$t = \frac{\overline{CAR}}{s_{CAR}/\sqrt{n}}$$

Unmanipulated grant dates should show no systematic pre-grant decline and post-grant rise. A significant negative pre-grant CAR together with a significant positive post-grant CAR is a backdating signature. A significant positive post-grant CAR without a pre-grant decline is more consistent with spring-loading.

**Lowest-price clustering test.** For each grant, test whether the documented date is the lowest close within a window of $w$ trading days. The count of grants at the window low is then tested against a binomial distribution:

$$P(X \ge k) = \sum_{i=k}^{n} \binom{n}{i} p^i (1-p)^{n-i}$$

where $p$ is the probability that a randomly chosen date is the window minimum. A naive value is $p = 1/w$. For a random walk, however, the minimum is more likely to fall near the edges of a window than in the middle (an arcsine-type pattern), so for a centered window the true $p$ is below $1/w$. Estimate $p$ empirically, for example by simulating dates on the entity's own price series.

**Example**

An executive team received 9 grants, and 6 of the documented grant dates were the lowest close in the 21 trading days around the date. With the naive $p = 1/21$ and $n = 9$, the expected number at the window low is about 0.43.

**Output**

$P(X \ge 6) \approx 8.6 \times 10^{-7}$, less than one in a million. Because the true $p$ for a centered window is lower than $1/21$, this naive calculation is conservative. [Inference: the test assumes independent grants and a window definition fixed before looking at the data, to avoid data mining.]

#### Simulation Illustration

A simulation shows what a backdating pattern looks like against a random baseline. It uses 5,000 geometric Brownian motion price paths (35% volatility, 8% annual drift, seed 42). Honest grants are made on a random date. For backdated grants, the true decision date is random and the documented date is the lowest close in the prior 20 trading days.

**Output**

| Measure | Random grant dates | Backdated documented dates |
| --- | --- | --- |
| Average return, 20 days before documented date | +0.44% | −6.02% |
| Average return, 20 days after documented date | +0.65% | +7.49% |
| Documented date is the lowest close within ±10 trading days | 3.6% | 54.3% |
| Average in-the-money amount at the true decision date | not applicable | 7.01% of the exercise price |
| Share of backdated grants in the money at decision date | not applicable | 87.1% |
| $t$-statistic of post-date return (backdated) | not applicable | about 55 |

The 3.6% baseline is below $1/21 \approx 4.8\%$ because, in a random walk, the center of a window is less likely to be the minimum than its edges. This is a synthetic illustration. In real data the pattern is weaker because only some grants are manipulated and real prices include market-wide moves, so analysts use abnormal returns instead of raw returns.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Average 20-Day Returns Around Grant Dates (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Average 20-Day Returns Around Grant Dates (svg_diagram)</text>
<line x1="70" y1="74" x2="590" y2="74" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="266" x2="590" y2="266" stroke="#dddddd" stroke-width="1" />
<line x1="70" y1="170" x2="590" y2="170" stroke="#444444" stroke-width="1.5" />
<text x="62" y="78" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">+8%</text>
<text x="62" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">0%</text>
<text x="62" y="270" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">−8%</text>
<rect x="140" y="164.7" width="50" height="5.3" fill="#2b6cb0" />
<text x="165" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">+0.44%</text>
<rect x="200" y="162.2" width="50" height="7.8" fill="#dd6b20" />
<text x="225" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">+0.65%</text>
<rect x="380" y="170" width="50" height="72.2" fill="#2b6cb0" />
<text x="405" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">−6.02%</text>
<rect x="440" y="80.1" width="50" height="89.9" fill="#dd6b20" />
<text x="465" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">+7.49%</text>
<text x="195" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Random grant dates</text>
<text x="435" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Backdated documented dates</text>
<rect x="150" y="310" width="14" height="14" fill="#2b6cb0" />
<text x="170" y="322" font-family="Arial, sans-serif" font-size="12" fill="#222222">20 days before documented date</text>
<rect x="370" y="310" width="14" height="14" fill="#dd6b20" />
<text x="390" y="322" font-family="Arial, sans-serif" font-size="12" fill="#222222">20 days after documented date</text>
</svg>

#### Filing and Timing Tests

- **Form 4 lag:** compare the documented grant date with the Form 4 filing date. A lag beyond two business days is a violation, and a lag consistent with price movement over the interval deserves closer inspection.
- **Period-start clusters:** grants concentrated at the start of fiscal periods, or immediately before large share price moves.
- **MNPI proximity:** compute the share of grants within four business days before to one business day after earnings and other MNPI filings (the Item 402(x) window), and compare it with the share expected by chance.
- **Repeated low-price dates:** repeated grants on dates that are the quarterly or annual low.
- **Price-rule consistency:** exercise price equal to the lowest close of the period rather than the close on the date of the approval record.

#### Documentary and Digital Evidence

- **Approval records:** board and committee minutes, meeting calendars, attendance and travel records for stated meeting dates.
- **Unanimous written consents:** signature dates, fax and email timestamps, and courier records. A consent should become effective only when the last required signature is obtained.
- **Equity administration system logs:** creation date, modification history, user IDs, and changes to grant dates after entry.
- **File metadata:** creation and modification dates of award letters, spreadsheets and consent forms.
- **Email and messaging review:** discussions of price lookbacks, requests to find the best date, and instructions to adjust dates.
- **Grantee communications:** award notices sent to employees, and onboarding records for new-hire grants. A grant dated before the employee's start date is a clear anomaly.
- **Payroll and HR data:** whether grantees were employed on the documented date.

### Forensic Procedures

1. **Obtain the full population of grants** from the equity administration system and reconcile it to the general ledger, Form 4s and proxy tables.
2. **Establish the actual approval date** for each grant from primary evidence rather than the system date.
3. **Run price-pattern tests** (CAR analysis, window-low clustering, MNPI proximity) over the full sample, with window definitions fixed in advance and the baseline probability estimated empirically.
4. **Segment the data** by grantee level, grant type (annual, new hire, promotion, special) and approver. Backdating often concentrates in a few grant types or approvers.
5. **Quantify the accounting effect** by recomputing fair value, and where relevant intrinsic value, at the correct date and comparing it with recorded cost for each year.
6. **Assess materiality** quantitatively and qualitatively, including effect on trends, covenants, executive bonuses tied to earnings and any evidence of intent.
7. **Evaluate tax effects** on 409A, ISO status, 162(m) and withholding, together with tax specialists.
8. **Assess control failures:** who could change grant dates, whether approvals were independent, and whether the equity system had access controls and audit trails. Evaluate whether the failures amount to a material weakness in internal control over financial reporting.
9. **Test disclosure accuracy:** compare the CD&A, Item 402(x) narrative and tables, Form 4s and clawback disclosures with the evidence.
10. **Consider restatement and clawback consequences:** whether incentive-based compensation was affected, the recoverable amount, and any impracticability claims.
11. **Preserve evidence:** legal hold on email, systems and paper records, with forensic imaging of key devices under counsel direction.

**Example (script for a window-low and binomial test)**

```python
import math

def window_low_test(prices, grant_idx, w=21):
    half = w // 2
    hits = 0
    for g in grant_idx:
        window = prices[g - half: g + half + 1]
        if prices[g] == min(window):
            hits += 1
    return hits

def binom_tail(n, k, p):
    return sum(math.comb(n, i) * p**i * (1 - p) ** (n - i) for i in range(k, n + 1))

# 9 grants, 6 at the window low, naive p = 1/21
print(binom_tail(9, 6, 1 / 21))
```

**Output**



```
8.644067076283814e-07
```

### Preventive Controls and Best Practices

| Control | Purpose |
| --- | --- |
| **Fixed grant calendar** | Grants occur on pre-announced dates that do not depend on price movements. |
| **Grants after information is public** | A minimum number of trading days after earnings and other MNPI releases before annual grants. |
| **Formal approval protocol** | Grants approved at a duly convened meeting with minutes listing grantees, amounts and the exercise price formula. Unanimous written consents become effective only on the final signature, with that date recorded. |
| **Exercise price rule** | Exercise price equals the closing price on the effective grant date, or a plan-approved formula applied mechanically. |
| **Delegation limits** | Delegation to officers is limited to non-executive grants within pool and size limits, on fixed dates, with regular reporting to the committee. |
| **System controls** | Grant dates locked after entry, access restrictions, and audit logs reviewed by an independent function. |
| **Reconciliation** | Periodic reconciliation of equity administration records to board approvals, payroll, Form 4 filings and the ledger. |
| **Form 4 monitoring** | Two-business-day filing procedures with an independent check of filing dates. |
| **MNPI policy** | A written grant-timing policy aligned with the Item 402(x) narrative and applied consistently. |
| **Independent compensation consultant and committee** | Independent advice and oversight of the grant process. |
| **Whistleblower channel** | Protected reporting of suspected manipulation. |
| **Internal and external audit testing** | Annual testing of the grant process, with a sample traced to primary evidence. |

### Practical Implementation Checklist

1. **Map the grant process** from decision to system entry to filing, identifying who can change dates and prices.
2. **Define the grant-date policy** in line with IFRS 2 and ASC 718 and apply it consistently.
3. **Align disclosure** (CD&A, Item 402(x), Grants of Plan-Based Awards table, SCT) with the process actually followed, and test accuracy each year.
4. **Monitor regulatory changes** that may reduce or restructure Item 402 disclosure for some issuers, and keep underlying records as if full disclosure were required.
5. **Run annual analytics** on grant dates (abnormal returns, window-low clustering, MNPI proximity).
6. **Maintain clawback readiness:** a compliant recovery policy, procedures for calculating recoverable amounts for stock-price-based awards, and documentation of any impracticability decision.
7. **Coordinate accounting, tax and legal** on any grant-date error, including restatement assessment, 409A remediation and disclosure.
8. **Train** compensation committee members, finance and equity administration staff on grant-date requirements.
9. **Retain evidence** of approvals and system logs for the life of the awards plus the relevant limitation periods.
10. **Escalate** any indication of backdating to the audit committee, with independent counsel and forensic support.

**Conclusion**

Executive compensation disclosure turns the grant date into a public, auditable fact and links it to fair value, the exercise price, tax status and the clawback regime. Backdating, spring-loading and bullet-dodging attack that fact in different ways, but each leaves traces: price patterns, filing gaps, inconsistent approval records and system changes. A forensic review combines statistical tests with primary documentary evidence, quantifies the effect on the financial statements, and assesses the accounting, tax, legal and control consequences together. Disclosure requirements may change for smaller issuers, so reviewers should depend more on underlying records and on preventive controls such as fixed grant calendars, formal approvals, locked system dates and independent reconciliation.

**Sources**

- [SEC Proposal Would Significantly Reduce Executive Pay Disclosure (Morrison & Foerster)](https://www.mofo.com/resources/insights/260622-sec-proposal-would-significantly-reduce-executive-pay-disclosure)
- [An Early Look at New Proxy Disclosures Regarding Stock Option Grant Timing (Troutman)](https://www.troutman.com/insights/an-early-look-at-new-proxy-disclosures-regarding-stock-option-grant-timing/)
- [Listing Standards for Recovery of Erroneously Awarded Compensation (SEC)](https://sec.gov/investment/listing-standards-recovery-erroneously-awarded-compensation)
- [SEC's "Reg Flex" Agenda: "Executive Compensation Disclosure Reform" Makes Its Debut (CompensationStandards.com)](https://www.compensationstandards.com/member/blogs/consultant/2026/07/secs-latest-reg-flex-agenda-executive-compensation-makes-its-debut.html)

**Related Topics**

- Grant-date fair value and option pricing models
- Vesting conditions, modifications and cancellations
- Equity-settled and cash-settled awards under IFRS 2 and ASC 718
- Clawback policies and recovery of erroneously awarded compensation
- Pay versus performance and "compensation actually paid" calculations
- Section 409A, Section 422 and Section 162(m) tax treatment of options
- Event-study methodology for forensic analysis
- Restatement analysis under ASC 250, SAB 99 and SAB 108
- Internal control over financial reporting and SOX 302, 404 and 906 certifications
- Insider trading, Rule 10b5-1 plans and MNPI controls
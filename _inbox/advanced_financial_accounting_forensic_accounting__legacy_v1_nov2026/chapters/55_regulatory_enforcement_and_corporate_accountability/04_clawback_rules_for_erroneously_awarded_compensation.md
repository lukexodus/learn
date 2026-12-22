## Clawback Rules for Erroneously Awarded Compensation


### Regulatory Foundation and Purpose

The modern U.S. compensation recovery ("clawback") regime comes from Section 954 of the Dodd-Frank Act, which added Section 10D to the Securities Exchange Act of 1934. The SEC implemented it through **Rule 10D-1** (17 CFR §240.10D-1), adopted on October 26, 2022. The rule does not impose recovery duties on executives directly. It directs national securities exchanges (NYSE, Nasdaq, NYSE American and others) to adopt listing standards that require each listed issuer to:

1. Adopt a written policy for recovering **erroneously awarded incentive-based compensation** from current and former executive officers after an accounting restatement.
2. Comply with that policy.
3. Disclose the policy and its application under SEC disclosure rules.

The economic logic is that incentive pay tied to financial results should not be retained when those results were wrong. The recovery is **no-fault**: it does not depend on misconduct, on the executive's involvement in the error, or on the executive's knowledge.

**Key Points**

- Rule 10D-1 operates through **exchange listing standards** (for example NYSE Listed Company Manual §303A.14 and Nasdaq Listing Rule 5608). The practical sanction for non-compliance is a deficiency process that can end in delisting.
- The exchanges' compliant listing standards took effect on October 2, 2023. Issuers had until approximately December 1, 2023 to adopt policies, and the policies reach only compensation received on or after October 2, 2023. [justia](https://verdict.justia.com/amp/2024/04/16/sec-expands-employer-cutbacks-in-compensation-for-erroneous-compensation-awards)
- Compensation received before the recovery listing standards became effective is not subject to recovery under the SEC rules, although other applicable issuer policies may still apply. [governance-intelligence](https://www.governance-intelligence.com/regulatory-compliance/what-you-need-know-about-secs-clawback-rules)

### Key Defined Terms

| Term | Meaning for Rule 10D-1 |
| --- | --- |
| Executive officer | President, principal financial officer, principal accounting officer (or controller), any vice-president in charge of a principal business unit, division or function, any other officer performing a policy-making function, and any other person performing similar policy-making functions. Officers of a parent or subsidiary count if they perform policy-making functions for the issuer. |
| Incentive-based compensation | Compensation granted, earned or vested wholly or partly on attainment of a **financial reporting measure**. |
| Financial reporting measure | A measure determined and presented under the accounting principles used for the financial statements, or any measure derived wholly or partly from such a measure. Stock price and total shareholder return (TSR) are included, and the measure need not appear in a filing. |
| Received | Incentive-based compensation is received in the fiscal period in which the measure is attained, even if payment or grant happens later. |
| Recovery period | The three completed fiscal years immediately preceding the trigger date. |
| Erroneously awarded compensation | The excess of what was received over what would have been received on the restated figures, calculated pre-tax. |

### Scope: Who Is Covered

**Issuers.** The rule applies broadly to listed issuers, including emerging growth companies, smaller reporting companies, controlled companies, and foreign private issuers. The limited exemptions cover security futures products, standardized options, securities of unit investment trusts, and certain registered investment companies that have not awarded incentive-based compensation to executive officers.

**Individuals.** Coverage includes **current and former** executive officers, subject to these conditions:

- The person served as an executive officer at any time during the performance period for the incentive-based compensation in question.
- The compensation was received after the person began service as an executive officer.
- The issuer had a class of securities listed when the compensation was received.

Compensation earned before someone became an executive officer is outside the policy.

### Triggering Event: The Accounting Restatement

Recovery is triggered when an issuer is **required to prepare an accounting restatement** because of material noncompliance with a financial reporting requirement under the securities laws. Two restatement forms qualify:

- **"Big R" (reissuance) restatement:** an error correction that is material to previously issued financial statements, typically with a Form 8-K Item 4.02 non-reliance conclusion and reissued statements.
- **"little r" (revision) restatement:** an error correction that is immaterial to prior periods but would produce a material misstatement if corrected in the current period or left uncorrected in the current period.

#### Changes That Are Not Triggers

These retrospective adjustments are not accounting restatements for Rule 10D-1 because they do not correct an error:

- Retrospective application of a change in accounting principle
- Retrospective revision of reportable segment information after an internal reorganization
- Retrospective reclassification for discontinued operations
- Retrospective application of a change in reporting entity, such as a reorganization under common control
- Retrospective adjustment of provisional amounts in a prior business combination
- Retrospective revision for stock splits, reverse splits, stock dividends or other capital structure changes

#### The Trigger Date

The relevant date is the earlier of two dates: when the board, a board committee, or authorized officers concluded, or reasonably should have concluded, that a restatement is required, or when a court or regulator directs the issuer to restate. The trigger is therefore **not** the later date on which the restated financials are filed. The "reasonably should have concluded" language gives forensic evidence real weight. Internal audit reports, whistleblower complaints, auditor communications, and the timing of the issuer's own error-analysis memos can all be used to argue that the trigger date was earlier than the issuer asserts. [natlawreview](https://natlawreview.com/article/clawback-enforcement-under-sec-rule-10d-1)

```mermaid
flowchart TD
    A["Change or correction identified in previously issued financial statements"] --> B{"Is it the correction of an error?"}
    B -- No --> C["Change in principle, segment or entity restructuring, discontinued operations, provisional purchase accounting, or capital structure change: not a 10D-1 trigger"]
    B -- Yes --> D{"Material to previously issued financial statements?"}
    D -- Yes --> E["Big R: reissuance restatement"]
    D -- No --> F{"Material if corrected or left uncorrected in the current period?"}
    F -- Yes --> G["little r: revision restatement"]
    F -- No --> H["Immaterial: out-of-period adjustment, no 10D-1 trigger"]
    E --> I["Recovery analysis required"]
    G --> I
```

### The Recovery Period (Lookback)

The policy must reach incentive-based compensation received during the **three completed fiscal years immediately preceding the trigger date**. Two refinements apply:

- If the issuer changed its fiscal year, a transition period of **nine to twelve months** counts as a completed fiscal year. Shorter transition periods within or immediately after the three years are also included in the recovery period.
- Compensation is attributed to the period in which the measure is attained, not the period in which it is paid. A bonus based on fiscal 2026 EBITDA that is paid in March 2027 is "received" in fiscal 2026.

For a calendar-year issuer that concludes in November 2028 that a restatement is required, the policy would reach compensation received in 2025, 2026 and 2027. [governance-intelligence](https://www.governance-intelligence.com/regulatory-compliance/what-you-need-know-about-secs-clawback-rules)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-label="Rule 10D-1 recovery lookback window">
<rect width="760" height="250" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Rule 10D-1 Recovery Lookback Window (svg_diagram)</text>
<rect x="40" y="70" width="160" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="120" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#111827">FY2025</text>
<rect x="210" y="70" width="160" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="290" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#111827">FY2026</text>
<rect x="380" y="70" width="160" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="460" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#111827">FY2027</text>
<rect x="550" y="70" width="170" height="60" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" />
<text x="635" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111827">FY2028</text>
<text x="635" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">(year of trigger, not complete)</text>
<polygon points="680,52 670,38 690,38" fill="#b91c1c" />
<text x="680" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b91c1c" dy="-26">Trigger: Nov 14, 2028</text>
<line x1="40" y1="150" x2="540" y2="150" stroke="#1d4ed8" stroke-width="2" />
<line x1="40" y1="143" x2="40" y2="157" stroke="#1d4ed8" stroke-width="2" />
<line x1="540" y1="143" x2="540" y2="157" stroke="#1d4ed8" stroke-width="2" />
<text x="290" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111827">Recovery period: three completed fiscal years</text>
<text x="380" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Compensation is attributed to the year its financial reporting measure was attained, not the year it was paid.</text>
</svg>

### What Counts as Incentive-Based Compensation

#### Covered

- Annual cash bonuses and bonus pools funded by a financial reporting measure such as revenue, net income, EPS, EBITDA, adjusted EBITDA, operating income, or cash flow or liquidity measures
- Performance share units, performance-vesting restricted stock, and performance options or stock appreciation rights tied to financial measures
- Awards tied to **stock price or TSR**, including relative TSR plans
- Non-GAAP measures derived from GAAP or IFRS figures, which the rule treats as financial reporting measures
- Sales commissions or profit-sharing amounts driven by financial measures

#### Not Covered

- Base salary
- Bonuses paid solely at the committee's discretion, with no pool or formula tied to a financial reporting measure
- Awards based solely on subjective standards, strategic goals, or operational measures such as safety or headcount
- Time-vesting equity that vests only on continued service
- Awards based solely on non-financial measures

**Mixed plans.** When a plan has both financial and non-financial components, only the portion attributable to the financial reporting measure is analyzed. The issuer needs a documented methodology for isolating that portion, particularly when metrics are weighted or when payout is a product of several factors.

### Computing Erroneously Awarded Compensation

The amount to recover is the excess of what was received over what would have been received had the plan been applied to the restated figures, computed **without regard to taxes paid**:

$$E = P_{\text{original}} - P_{\text{restated}}$$

where $P$ is the payout calculated under the plan's own formula. If $E \le 0$, there is nothing to recover. The rule contains no obligation to pay additional compensation when restated results would have produced a higher payout.

#### Stock Price and TSR Measures

When the measure is stock price or TSR, the restatement effect cannot be recomputed directly from financial statements. The issuer must use a **reasonable estimate** of the restatement's effect on the stock price or TSR, and it must keep documentation of that estimate and provide it to the exchange. Event-study techniques are the usual approach in practice. Their results depend heavily on assumptions about the event window, the market model, and confounding news, so reasonable analysts can reach different estimates [Inference].

#### Equity Awards

| Status of the excess awards | Recoverable amount |
| --- | --- |
| Still held (shares, units) | The excess shares or units themselves |
| Options or SARs unexercised | The excess options or SARs, by forfeiture or cancellation |
| Options exercised, shares still held | The shares underlying the excess options, net of exercise price |
| Shares sold | The sale proceeds attributable to the excess shares |

### Worked Example

**Facts.** A calendar-year issuer has an EBITDA-based annual bonus and a three-year EPS-based PSU plan. On November 14, 2028, the audit committee concludes that revenue recognition errors overstated EBITDA and EPS in fiscal 2026 and fiscal 2027. The recovery period is fiscal 2025 through fiscal 2027. The CFO's incentive plans are as follows:

- **Annual bonus.** Target bonus is $500,000. The EBITDA threshold is $90M (50% payout), target is $100M (100\%), and maximum is $110M (150%), with linear interpolation between points.
- **PSUs.** Target is 10,000 PSUs, vesting as determined by cumulative EPS.

**Step 1: Bonus recalculation for fiscal 2026.**

Originally reported EBITDA of $106M gives a payout of $100\% + \frac{106-100}{110-100} \times 50\% = 130\%$, or $650,000.

Restated EBITDA of $97M gives a payout of $50\% + \frac{97-90}{100-90} \times 50\% = 85\%$, or $425,000.

$$E_{\text{bonus}} = 650{,}000 - 425{,}000 = 225{,}000$$

**Step 2: PSU recalculation for fiscal 2027.**

Original vesting was 120% of target, or 12,000 shares. Restated vesting is 90% of target, or 9,000 shares. The excess is 3,000 shares. If the CFO sold them at an average of $42 per share, the recoverable proceeds are:

$$3{,}000 \times 42 = 126{,}000$$

**Step 3: Aggregate and administer.**

| Item | Original | Restated | Erroneously awarded |
| --- | --- | --- | --- |
| FY2026 cash bonus | $650,000 | $425,000 | $225,000 |
| FY2027 PSUs | 12,000 shares | 9,000 shares | 3,000 shares ($126,000 proceeds if sold) |
| FY2025 awards | Unaffected | Unaffected | $0 |
| **Total (shares sold)** |  |  | **$351,000** |

**Output.** The issuer demands $351,000 pre-tax, reasonably promptly. It cannot indemnify the CFO for the loss. If the amount is still outstanding 180 days or more after the amount is determined, the disclosure in the next annual report or proxy statement must identify the CFO and the unpaid balance.

### Recovery Mechanics and Limits

**Decision authority.** The compensation committee, or a majority of the independent directors if there is no committee, administers recovery.

**Mandatory and prompt.** The policy must provide for recovery **reasonably promptly**. The board has discretion over the method, which can be a lump sum, installments, or a permitted offset against future payments. Offsets against deferred compensation can create adverse tax consequences under Internal Revenue Code Section 409A, and wage-payment laws in some jurisdictions restrict deductions from pay, so each offset should be reviewed individually [Inference].

**No indemnification.** Issuers may not indemnify current or former executive officers for recovered amounts. The same prohibition extends to paying insurance premiums to cover potential recovery losses and to side agreements that would blunt the recovery. [natlawreview](https://natlawreview.com/article/clawback-enforcement-under-sec-rule-10d-1)

#### Impracticability: The Only Exceptions

The independent committee may decline recovery only if it determines recovery is impracticable on one of three grounds:

1. **Direct cost exceeds the recovery.** Third-party enforcement costs would exceed the amount to be recovered, and the issuer first made and documented a reasonable attempt to recover and gave that documentation to the exchange.
2. **Home-country law.** Recovery would violate home-country law that was adopted before November 28, 2022, supported by an opinion of home-country counsel acceptable to the exchange.
3. **Tax-qualified retirement plans.** Recovery would likely cause a broad-based tax-qualified retirement plan to fail the requirements of Internal Revenue Code Section 401(a)(13) or 411(a).

Business judgment, executive hardship, litigation risk, and reputational concerns are not recognized grounds.

```mermaid
flowchart TD
    A["Trigger date: earlier of board conclusion or court/regulator directive"] --> B["Fix lookback: three completed fiscal years before trigger date"]
    B --> C["Identify covered current and former executive officers"]
    C --> D["Map each incentive plan to its financial reporting measure"]
    D --> E["Recompute payouts on restated measures, pre-tax"]
    E --> F{"Excess over original payout?"}
    F -- No --> G["Document analysis; no recovery"]
    F -- Yes --> H{"Independent committee finds recovery impracticable on a permitted ground?"}
    H -- Yes --> I["Document attempts or counsel opinion; provide to exchange; disclose reason"]
    H -- No --> J["Demand recovery reasonably promptly"]
    J --> K["Collect via lump sum, installments or reviewed offset"]
    K --> L["Make disclosures; track balances outstanding 180 days or more"]
```

### Disclosure Requirements

| Requirement | Content |
| --- | --- |
| **Exhibit 97** (Item 601(b)(97)) | File the clawback policy as an exhibit to the annual report (Form 10-K, 20-F, 40-F). |
| **Cover page checkboxes** | Two boxes on the annual report cover. The first indicates whether the financial statements reflect an error correction to previously issued statements. The second indicates whether any of those corrections are restatements requiring a recovery analysis. Both are tagged in Inline XBRL. |
| **Item 402(w)** (Regulation S-K) | If a restatement required recovery, disclose the restatement date, the aggregate erroneously awarded amount (or the estimate methodology for stock price/TSR measures), the amount still outstanding, and the names of persons owing amounts outstanding 180 days or more. If recovery was not pursued, give a brief explanation. |
| **Form 8-K Item 4.02** | Non-reliance disclosure when management or the board concludes previously issued statements should no longer be relied on. |

**Observed practice.**

- First-half 2026 data suggest that the decline in Rule 10D-1 disclosures largely tracks slowing restatement activity and may also reflect a slowdown in the SEC's disclosure review program. [natlawreview](https://natlawreview.com/article/sec-compensation-recovery-rule-restatements-and-related-clawbacks-quarterly-1)
- The share of companies disclosing a recovery analysis rose in 2025. [natlawreview](https://natlawreview.com/article/sec-compensation-recovery-rule-restatements-and-related-clawbacks-quarterly-0?amp)
- Some filers did not check the error-correction box for what looked like "little r" corrections, such as cash flow classification errors, and commentary has questioned whether companies are moving borderline errors into out-of-period adjustments to avoid recovery triggers. That commentary is a hypothesis about behavior, not an established finding. [natlawreview](https://natlawreview.com/article/sec-compensation-recovery-rule-restatements-and-related-clawbacks-quarterly-update)

#### Pending Rulemaking [Unverified: proposal status may change]

On November 13, 2026, the SEC proposed sweeping changes to executive compensation disclosure. The proposal would reduce clawback disclosure and remove the cover-page checkboxes for accounting errors and recovery analyses on Forms 10-K, 20-F and 40-F. The reporting reviewed describes changes to **disclosure** and does not describe a change to the substantive recovery obligation in the exchange listing standards. The proposal is not final, so issuers must continue complying with current requirements until the SEC adopts final rules. Separately, a May 2026 proposal to extend scaled disclosure to more filers would leave the Item 402(w) clawback disclosure in place. [natlawreview](https://natlawreview.com/article/sec-proposes-sweeping-overhaul-executive-compensation-disclosure-rules)[debevoise](https://www.debevoise.com/insights/publications/2026/05/executive-compensation-impacts-of-the-secs-propose)

### Relationship to Other Recovery Regimes

#### Sarbanes-Oxley Section 304

Section 304 (15 U.S.C. §7243) predates Rule 10D-1 and remains an independent recovery right. The two regimes differ in several ways:

| Feature | SOX §304 | Rule 10D-1 |
| --- | --- | --- |
| Persons covered | CEO and CFO | All executive officers |
| Trigger | Restatement due to **misconduct** (issuer misconduct suffices; the officer's personal misconduct is not required, per *SEC v. Jensen*, 9th Cir. 2016) | Any required restatement, including "little r," without regard to misconduct |
| Lookback | 12 months following first public issuance or filing of the erroneous financials | Three completed fiscal years before the trigger date |
| Covered amounts | Bonus, incentive or equity-based compensation, and profits from stock sales | Incentive-based compensation based on financial reporting measures |
| Enforcement | SEC action; courts have held there is no private right of action (*In re Digimarc Corp. Derivative Litigation*, 9th Cir. 2008) | Exchange listing standards and delisting process |
| Written policy required | No | Yes |

Recovery under Rule 10D-1 does not preclude Sarbanes-Oxley enforcement for amounts not yet recovered, and CEOs and CFOs are not subject to duplicative recovery. [akingump](https://www.akingump.com/en/news-insights/sec-adopts-final-clawback-rules.html)

#### Other Regimes

- **Broader contractual and discretionary clawbacks.** Many issuers also maintain policies covering misconduct, restrictive covenant breaches, or reputational harm, and these operate alongside the mandatory policy.
- **DOJ Criminal Division compliance incentives.** The Department of Justice's Compensation Incentives and Clawbacks Pilot Program (launched in 2023) credited companies for recovering compensation from culpable employees. These policies change frequently, so check the current version [Unverified].
- **Bank regulatory frameworks.** Financial institutions face separate incentive-compensation rules and supervisory expectations, and the details vary by regulator.

### Forensic Accounting Perspectives

**Restatement classification is the pivotal judgment.** Whether an error is a Big R, a little r, or an immaterial out-of-period adjustment determines whether recovery is mandatory. Forensic reviewers test the issuer's materiality analysis against SEC Staff Accounting Bulletins No. 99 (qualitative and quantitative materiality) and No. 108 (rollover and iron-curtain methods). They also test whether the analysis was applied consistently over time and independently of compensation exposure.

**Red flags in the compensation data.**

- Results that land just above payout thresholds or just below caps
- Frequent mid-cycle redefinition of non-GAAP measures
- Large committee adjustments to formulaic results
- A concentration of errors in line items that drive incentive metrics, such as revenue cutoff, capitalized costs, reserves, or accruals

**Reconstructing the payout.**

- Obtain plan documents, award agreements, committee minutes, and the payout calculation workpapers.
- Re-perform the calculation on both the original and restated measures.
- Separate formula-driven amounts from discretionary adjustments.
- Trace amounts actually delivered, including taxes withheld, shares sold, and options exercised.

**Establishing the trigger date.** Compare the date the issuer says it reached its conclusion with the earliest evidence of knowledge: whistleblower tips, auditor communications, internal audit findings, short-seller reports, regulator inquiries, and the timing of the board's engagement of outside accountants. Because the trigger date sets the lookback, a one- or two-month difference can pull a full fiscal year of awards into or out of scope.

**Taxes and accounting for recoveries.**

- Recovery is computed pre-tax. Executives who repay in a later year may be able to pursue relief under the claim-of-right provisions of Internal Revenue Code Section 1341, depending on the amount and their facts; this is a matter for the executive's tax advisers.
- The issuer's accounting for a recovery receivable is judgmental. Practice generally looks to when the right to recover is established and collectible under the applicable gain-contingency and credit-loss guidance [Inference].
- A restatement that triggers recovery usually raises internal control over financial reporting questions, including whether a material weakness existed and whether management's certifications were accurate.

### Governance and Implementation Checklist

1. **Policy design.** Draft the policy to the exchange's text and keep it current, since both the policy and any amendments must be filed.
2. **Plan inventory.** Catalog every plan, award type, and metric, and classify each as incentive-based or not.
3. **Enforceability.** Obtain signed acknowledgments from executive officers and amend award agreements where needed. Check that no agreement purports to waive or indemnify against recovery.
4. **Monitoring controls.** Build processes that connect error evaluations to the compensation committee so that trigger-date and recovery questions are raised early.
5. **Documentation.** Retain the recovery analysis, estimate methodologies for stock-price measures, impracticability findings, and demand letters.
6. **Coordination.** Align the audit committee (restatement determination), compensation committee (recovery), legal (enforcement), and tax and payroll (administration).
7. **Disclosure readiness.** Prepare Item 402(w) content and track balances outstanding at 180 days.
8. **Regulatory watch.** Monitor the status of the November 2026 disclosure proposal and any exchange guidance.

### Conclusion

Rule 10D-1 converts executive incentive pay into a conditional entitlement. If the financial results behind that pay are later restated, the excess must be recovered. The rule removes fault from the analysis and limits the board's discretion to a short list of impracticability grounds. As a result, restatement classification, trigger-date determination, payout recomputation, and the quality of supporting documentation are the issues most likely to be contested in practice. Because requirements and exchange interpretations can change, practitioners should confirm current rule text, exchange guidance, and facts with qualified securities counsel; this material is educational and is not legal advice.

### Related Topics

- SEC Staff Accounting Bulletins 99 and 108 and materiality assessment of errors
- Form 8-K Item 4.02 non-reliance determinations and restatement procedures
- Sarbanes-Oxley Sections 302, 304 and 404 and management certification liability
- Pay-versus-performance disclosure (Item 402(v)) and compensation-risk policies
- Event-study methodology for estimating stock price and TSR restatement effects
- Earnings management detection tied to incentive thresholds
- Internal Revenue Code Section 409A, Section 1341 claim of right, and tax treatment of repayments
- DOJ corporate enforcement policies and compensation clawback incentives
- Internal control over financial reporting: material weakness evaluation after restatements
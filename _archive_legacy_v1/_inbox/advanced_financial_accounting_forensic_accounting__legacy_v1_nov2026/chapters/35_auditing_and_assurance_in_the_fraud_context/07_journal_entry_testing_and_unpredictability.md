## Journal Entry Testing and Unpredictability


### Scope and Fraud-Context Orientation

A **journal entry** is a record in the general ledger (GL) of a transaction or adjustment. For audit purposes it covers more than ledger postings:

- **Standard entries** are recurring, routine postings, usually system-generated (for example, daily sales or payroll interfaces).
- **Non-standard entries** are manual, non-recurring postings for unusual transactions, estimates, or corrections.
- **Other adjustments** are changes made outside the GL, such as consolidation eliminations, top-side adjustments in a reporting package, post-closing adjustments, and reclassifications made in spreadsheets.

**Management override of controls** is management's ability to circumvent controls that otherwise appear to operate effectively. Management is uniquely positioned to commit fraud because it controls the accounting records and can post entries or direct others to do so. Auditors treat the risk of override as present in every audit and not rebuttable.

**Unpredictability** is the deliberate variation of the nature, timing, and extent of audit procedures so that management and employees cannot easily anticipate which procedures will be performed and conceal misstatements accordingly.

Both topics are standard responses to the risk of management override. Three procedures are normally performed in every audit regardless of assessed risk:

1. Examine journal entries and other adjustments for evidence of possible material misstatement due to fraud.
2. Review accounting estimates for bias, including a retrospective review of prior-period estimates.
3. Evaluate the business rationale for significant unusual transactions.

**Key Points**

- Fraudulent financial reporting is frequently carried out by recording inappropriate or unauthorized entries, especially near period-end, so the entries themselves are a primary source of evidence.
- JE testing is only as good as the **population**. An incomplete extract can leave the most important entries untested.
- Selection should be driven by fraud risk characteristics and the entity's circumstances, not by a generic filter applied every year.
- Targeted selections are not statistical samples. Results cannot be projected to the population, and a single well-supported finding can be significant.
- Unpredictability only works if the entity cannot infer next year's tests from this year's. Repeating identical thresholds, dates, locations, and people defeats the purpose.
- JE testing cannot detect fraud that never passes through the ledger or that enters via fictitious source data through a legitimate automated interface.

### Standards Framework and Currency

| Topic | PCAOB (US issuers) | AICPA (US non-issuers) | IAASB (international) |
| --- | --- | --- | --- |
| Fraud consideration, JE testing, unpredictability | AS 2401 | AU-C 240; SAS No. 151 (new) | ISA 240; ISA 240 (Revised) |
| Responses to assessed risks | AS 2301 | AU-C 330 | ISA 330 |
| Risk assessment | AS 2110 | AU-C 315 | ISA 315 (Revised 2019) |
| Audit evidence and technology-assisted analysis | AS 1105 | AU-C 500 | ISA 500 |
| Audit sampling | AS 2315 | AU-C 530 | ISA 530 |
| Documentation | AS 1215 | AU-C 230 | ISA 230 |

**Currency Notes** (verify against current text before relying on them)

- ISA 240 (Revised) applies to audits of financial statements for periods beginning on or after December 15, 2026. It strengthens the responses to risks of material misstatement due to fraud, including testing journal entries, reviewing estimates for management bias, and incorporating unpredictability. [rsmus](https://rsmus.com/insights/financial-reporting/aicpa-issues-exposure-draft-and-iaasb-issues-new-standard-on-fraud.html)[blob](https://ifacweb.blob.core.windows.net/publicfiles/2025-07/IAASB-ISA-240-Revised-Fraud-Fact-Sheet.pdf)
- The revised international standard, as adopted in Canada, adds a requirement to obtain audit evidence about the completeness of the population of journal entries and other adjustments made in preparing the financial statements throughout the period, and links selection of entries to fraud-focused risks of material misstatement. It also includes an appendix of considerations for selecting entries to test. [cpaontario](https://assets.cpaontario.ca/members/regulations-guidance/pdfs/standards-in-focus-fraud.pdf)
- The AICPA's Auditing Standards Board has issued SAS No. 151, which supersedes AU-C 240 and applies to audits of periods ending on or after December 15, 2028, with early implementation permitted. During exposure, commenters addressed a proposed requirement to obtain evidence about the completeness of the journal entry population and urged a principles-based approach. [Unverified] whether the final SAS retains that requirement in the same form. [accountingweekly](https://www.accountingweekly.com/trending-news/new-us-audit-standard-sas-no-151-what-auditors-need-to-know)[ey](https://www.ey.com/content/dam/ey-unified-site/ey-com/en-us/technical/accountinglink/documents/ey-cl28437-251us-10-03-2025.pdf)
- PCAOB AS 2401 continues to govern issuer audits. Consult the PCAOB website for any amendments.
- The PCAOB's technology-assisted-analysis amendments to AS 1105 and AS 2301 apply to audits of fiscal years beginning on or after December 15, 2025 and are relevant when auditors use analytics to test full populations of entries.

### Why Journal Entries Are a Primary Fraud Vector

| Scheme | How a journal entry is used | Typical signature |
| --- | --- | --- |
| Premature or fictitious revenue | Manual Dr Receivables / Cr Revenue at quarter-end | Round amounts, executive posting, reversal in the first days of the next period |
| Cookie-jar reserves and releases | Dr Reserve / Cr Expense to boost earnings, or over-accrual in good years | Entries to estimate accounts, thin support, timed to hit a target |
| Capitalizing operating costs | Dr Asset / Cr Expense | Unusual account pair, entries just under approval limits |
| Concealing misappropriation | Entries to suspense, expense, or intercompany accounts | Generic descriptions, unusual users, entries to seldom-used accounts |
| Round-tripping and related-party entries | Dr Cash / Cr Revenue (or loan) with affiliated counterparties | Entries linked to related-party counterparties, period-end timing |
| Top-side and consolidation manipulation | Adjustments in the consolidation file not posted to a subsidiary ledger | Adjustments outside the GL, hard-coded spreadsheet values |
| Window dressing | Entries posted before period-end and reversed immediately after | Reversal within days |
| Backdating | Entries posted after the close with an effective date within the closed period | Entry date later than the effective date, closed-period unlock |

These patterns reflect the fraud triangle: **pressure** (earnings targets, covenants, bonuses), **opportunity** (privileged access, weak review of manual entries), and **rationalization** ("it will reverse next quarter").

### Journal Entry Testing Process

#### Step 1: Understand the Financial Reporting Process and Controls

- Identify how entries are initiated, authorized, recorded, and processed. Include the ERP and GL, subledgers, consolidation tools, spreadsheets, and interfaces.
- Distinguish automated from manual entries, and identify post-closing and top-side adjustments.
- Identify who can post, approve, and unlock closed periods, including privileged and emergency access.
- Inquire of individuals involved in financial reporting (accounting staff, controller, IT, internal audit) about inappropriate or unusual activity in processing entries and adjustments.
- Understand the period-end close calendar and when books are locked.

#### Step 2: Obtain the Population and Test Its Completeness

Selection is meaningless if the extract omits entries. Completeness procedures include:

- Reconcile the entry-level detail to the trial balance for **every account**: opening balance plus period debits minus period credits must equal the closing balance:

$$OB_a + \sum D_a - \sum C_a = CB_a$$

- Confirm that debits equal credits for each entry and in total.
- Check document-number sequences for gaps and duplicates.
- Reconcile subledgers to control accounts and the consolidation file to subsidiary ledgers.
- Compare record counts and control totals to system-generated totals. Document the source tables, extraction parameters, date range, and the user who ran the extract.
- Where practicable, have the auditor or an independent party extract the data, or observe the extraction, instead of accepting a report prepared by the accounting department.
- Include all sources and ledgers, including post-closing, adjustment periods, and consolidation, and identify any "excluded" source types.
- Consider whether the system permits deletion or modification of historical entries, and what logs exist.

**Example: Completeness Reconciliation**

| Item | Amount |
| --- | --- |
| Accounts receivable, opening | $12.0M |
| Period debits per the extract | $149.2M |
| Period credits per the extract | $138.0M |
| Computed closing balance | $23.2M |
| Closing balance per the trial balance | $24.0M |
| **Unexplained difference** | **$0.8M** |

The $0.8M gap means some debit entries are missing from the extract. Investigate before any testing (for example, a post-closing batch or a source type that was filtered out).

#### Step 3: Select Entries and Adjustments Using Risk Criteria

Selection should reflect the fraud risk assessment, the effectiveness of controls over entries, the nature and complexity of accounts, and characteristics of fraudulent entries. Standards include considerations such as:

| Criterion | Why it matters |
| --- | --- |
| Entries to unrelated, unusual, or seldom-used accounts | Concealment routes through unfamiliar accounts |
| Entries by individuals who do not normally post | Executives, IT administrators, and temporary users are atypical posters |
| Entries at period-end or post-closing with little or no explanation | The usual timing of earnings management |
| Round numbers or consistent ending digits | Estimates and fabricated amounts often lack natural variation |
| Entries without account numbers or descriptions, or with generic text | Rushed or concealed entries |
| Entries just below approval thresholds | Avoiding review |
| Entries to accounts that contain significant estimates or reserves | Judgmental accounts are easier to bias |
| Unusual account pairs (for example, Dr Asset / Cr Expense, Dr Cash / Cr Revenue) | Capitalization, round-tripping |
| Weekend, holiday, or after-hours postings | Reduced observation and review |
| Backdated entries and entries posted to closed periods | Circumvention of cutoff |
| Entries reversed shortly after period-end | Window dressing |
| Entries with segregation-of-duties conflicts (preparer equals approver) | Control circumvention |
| Entries linked to related parties or significant unusual transactions | Higher motivation for concealment |
| Top-side and consolidation adjustments | Outside normal transaction processing |
| Entries by terminated or non-HR-registered users | Misuse of credentials |
| Entries affecting metrics that drive compensation, covenants, or guidance | Incentive-driven manipulation |

Selection criteria should be tailored each period, and every material criterion should have a documented rationale.

#### Step 4: Design Tests and Inspect Entries

For each selected entry, evaluate:

- **Authorization**: Was it approved by a person with authority and independent of the preparer?
- **Support**: Inspect underlying documents such as contracts, shipping evidence, calculations, and third-party evidence. Prefer external evidence over internal memos.
- **Business rationale**: Does the entry make sense given the entity's operations? A well-documented entry with no logical business purpose is a red flag.
- **Accuracy and period**: Correct amount, account, and period.
- **Subsequent treatment**: Was it reversed, adjusted, or settled in cash after period-end?
- **Corroboration**: Do not accept management's explanation alone. Corroborate through independent evidence or direct inquiry of relevant third parties.

#### Step 5: Timing

- Test entries made at period-end, including those posted in the first days after period-end that affect the closed period.
- Consider the need to test entries **throughout the period**. Fraud can accumulate across months, and testing only year-end entries misses it. Quarter-ends and interim periods are commonly weighted more heavily.
- Revisit the population close to report issuance to catch late adjustments.

#### Step 6: Evaluate Results

- Distinguish errors from indicators of fraud. Unsupported, unauthorized, or irrational entries should be escalated, especially when they cluster by user, account, or period.
- Judgmental or risk-based selections are not statistical samples, so results are not projected to the population. The auditor responds to each exception and considers whether the pattern calls for expanded testing.
- Reassess the fraud risk assessment and the nature, timing, and extent of other procedures.
- Evaluate whether the findings are indicators of a material weakness in internal control.

#### Step 7: Document

Record the population definition and completeness work, selection criteria and rationale, how unpredictability was applied, results, follow-up, conclusions, and communications.

```mermaid
flowchart TD
    A["Understand reporting process, systems, and controls over entries"] --> B["Obtain full population including other adjustments"]
    B --> C{"Population complete?"}
    C -->|"No"| D["Investigate gaps, re-extract, involve IT"]
    D --> B
    C -->|"Yes"| E["Apply risk criteria and analytics to all entries"]
    E --> F["Select flagged entries plus unpredictable items"]
    F --> G["Inspect authorization, support, rationale, timing"]
    G --> H{"Exceptions found?"}
    H -->|"No"| I["Document and conclude"]
    H -->|"Yes"| J["Expand testing, corroborate, reassess fraud risk"]
    J --> K["Escalate: management, audit committee, specialists as needed"]
    K --> I
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Journal Entry Testing Funnel (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Journal Entry Testing Funnel (svg_diagram)</text>
<rect x="60" y="46" width="640" height="40" rx="4" fill="#0d47a1" />
<text x="380" y="71" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">1. Full population of entries and adjustments (41,200)</text>
<rect x="100" y="96" width="560" height="40" rx="4" fill="#1565c0" />
<text x="380" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2. Completeness reconciled to trial balance and subledgers</text>
<rect x="140" y="146" width="480" height="40" rx="4" fill="#00695c" />
<text x="380" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">3. Risk criteria and analytics flag entries (211)</text>
<rect x="180" y="196" width="400" height="40" rx="4" fill="#e65100" />
<text x="380" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">4. Inspect selected items (63)</text>
<rect x="220" y="246" width="320" height="40" rx="4" fill="#b71c1c" />
<text x="380" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">5. Evaluate exceptions (9) and respond</text>
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Illustrative counts from the hypothetical case. Targeted results are not projected to the population.</text>
</svg>

### Other Adjustments and Consolidation

Adjustments made outside the GL are commonly overlooked and prime fraud locations. Procedures:

- Obtain the consolidation file and reconcile it to subsidiary trial balances.
- List and inspect all top-side adjustments, eliminations, and reclassifications, and trace to supporting calculations.
- Review spreadsheets for hard-coded values overriding formulas, hidden sheets, broken links, and unexplained manual changes, and consider version history and file metadata.
- Compare the draft financial statements to the final ones and review late adjustments between the two.
- Evaluate intercompany accounts that do not eliminate or that carry unexplained balances.

### Analytical Tests for Journal Entries

Full-population analytics narrow the entries that need human inspection. Common tests:

| Test | Logic | Detects | Caveats |
| --- | --- | --- | --- |
| Integrity | Debits equal credits per entry, sequence gaps, duplicates | Missing or altered records | Requires complete line-level data |
| Unusual account pairs | Compare Dr and Cr pairs to historical frequency | Capitalization, round-tripping, concealment | Needs a mature baseline and a chart of accounts mapping |
| Timing | Weekend, holiday, after-hours, last days of period, post-close, entry date versus effective date | Window dressing, backdating | Shared-service and offshore teams generate legitimate off-hours postings |
| User | Creator equals approver, first-time posters, executive postings, users absent from HR roster, privileged accounts | Control circumvention | Requires reliable user and HR master data |
| Amount | Round numbers, just-below-threshold, Benford first-two-digit test on manual entries | Fabricated or targeted amounts | Benford's Law is unsuitable for constrained or assigned amounts |
| Description | Keyword and blank-text analysis ("adjustment", "true-up", "per management", blanks) | Concealment | Language, abbreviations, and multiple scripts |
| Reversal | Manual entries reversed within a short window | Window dressing | Legitimate accrual reversals are common |
| Frequency and trend | Spikes of manual entries at quarter-end, rising manual-to-automated ratio | Process or control degradation | Requires multi-period data |
| Source anomaly | Manual entries to accounts normally fed by interfaces | Override of automated processes | Needs a map of account-to-source |
| Target-gap | Entries that move a metric from just below to just above a target (earnings, covenant) | Incentive-driven manipulation | Needs an understanding of key targets |
| Machine-learning anomaly detection | Unsupervised models flag unusual entries | Novel patterns | [Inference] Typically high false-positive rates and limited explainability, so outputs need human review |

#### Risk Scoring Approach

An entry's risk score combines weighted flags:

$$S_j = \sum_{i=1}^{m} w_i f_{ij}$$

where $f_{ij} = 1$ if entry $j$ triggers test $i$, and $w_i$ is the weight reflecting how strongly the characteristic indicates risk. Entries above a threshold (or those with specific high-risk features) are selected for inspection.

**Example: Weights and Scoring**

| Flag | Weight |
| --- | --- |
| Posted in the last three days of the period or after period-end | 1 |
| After hours, weekend, or holiday | 1 |
| Round amount | 1 |
| Generic or missing description | 1 |
| Executive or infrequent user | 2 |
| Manual entry to revenue or receivables | 2 |
| Entry to an estimate or reserve account | 2 |
| Reversed within 15 days of next period | 2 |
| Just below approval threshold | 2 |
| Unusual account pair | 3 |
| Post-closing or backdated | 3 |

Selection threshold: score of 6 or more.

| Entry | Description | Flags triggered | Score | Selected |
| --- | --- | --- | --- | --- |
| J-1 | Dr Receivables / Cr Revenue $480,000, posted by an executive at 11:40 pm on the last day of the year, text "adj", reversed on January 5 | Manual revenue (2), executive (2), last days (1), after hours (1), round (1), generic (1), reversed (2) | 10 | Yes |
| J-2 | Dr Allowance / Cr Bad-debt expense $300,000, "true-up", posted by the controller on December 30 | Estimate account (2), round (1), last days (1), generic (1) | 5 | No by score |
| J-3 | Dr Capitalized software / Cr Operating expense $1,250,000, just below a $1,300,000 approval limit | Unusual pair (3), below threshold (2), round (1), last days (1) | 7 | Yes |
| J-4 | Dr Inventory / Cr Cost of sales $87,412.55 from an automated interface | None | 0 | No |
| J-5 | Dr Suspense / Cr Revenue $2,000,000, posted on a Saturday by an IT administrator with an effective date of December 31 | Post-closing or backdated (3), weekend (1), round (1), executive or infrequent (2), manual revenue (2), unusual pair (3) | 12 | Yes |

J-2 illustrates a limitation: a score threshold can miss a risky entry. Designate certain features (for example, all entries to specified estimate accounts above a size, or all post-closing entries) for automatic inclusion, and complement the score with judgment.

**Selection arithmetic (illustrative)**: of 18,400 entries, analytics flag 142 (0.77%). The auditor inspects all 142 and adds a random selection of 25 from the 18,258 unflagged entries, which keeps some selections outside the predictable risk filter.

### Unpredictability

#### Rationale

A perpetrator who understands the audit approach can design concealment around it: entries just below a selection threshold, activity in accounts that are never tested, or timing that avoids the dates the auditor usually examines. An audit plan that is identical year after year, in the same locations, with the same sample sizes, thresholds, and people, is easy to anticipate. Unpredictability is a response to that dynamic and is built into the standards as a feature of the overall response to fraud risk.

#### What Unpredictability Is and Is Not

- It **is** deliberate variation, purposefully chosen, in the nature, timing, and extent of procedures, informed by fraud risk.
- It is **not** random or arbitrary activity that weakens the audit, lowers the quality of evidence, or ignores risk.
- It does not replace risk-based procedures. It supplements them.
- Extent can be varied with any selection method, but it must be consistent with the objective of the procedure.

#### Dimensions and Examples

| Dimension | Predictable pattern | Unpredictable variation |
| --- | --- | --- |
| Nature | Same confirmation population and tests each year | Perform substantive procedures on balances not otherwise tested due to materiality or risk, use external data, telephone customers, change the type of evidence |
| Timing | Interim and year-end tests on the same dates | Test at different interim dates, perform unannounced visits and counts, test entries from mid-quarter periods and the days after close |
| Extent | Same sample sizes, thresholds, and selection method | Vary sample sizes, use different selection methods, include items below normal thresholds |
| Population | Only significant accounts and locations | Include small subsidiaries, dormant or zero-balance accounts, low-risk accounts |
| Location | Same sites annually | Rotate sites, visit unannounced |
| People | Same contacts and team structure | Rotate team members, interview staff at different levels, speak to people not usually consulted |
| Data and sources | Entity-prepared reports | Independent extracts, third-party data, snapshots of the ledger at different dates |

#### Unpredictability in Journal Entry Testing

- Vary the **cut-off windows** tested (for example, days 1 to 5 after period-end in one year and mid-month dates in another).
- Vary risk criteria and thresholds, for example by changing the dollar level for "just below approval" tests.
- Include a **random component** drawn from unflagged entries, using a selection method the entity does not know.
- Test **different periods** than expected, including mid-quarter, not only quarter-ends.
- Obtain **ledger snapshots at different dates**, including an unannounced re-extraction, and compare. Differences can reveal entries deleted, altered, or backdated after the original extraction.
- Vary which users, accounts, and business units are emphasized.
- Perform procedures during fieldwork, such as observing postings made while auditors are on site.

**Example: Why Predictable Thresholds Fail**

Suppose the entity knows the auditor inspects only manual entries above $250,000. A perpetrator posts 40 entries of $240,000 ($9.6M total), hidden in a population of 2,000 manual entries below the threshold.

- If the auditor inspects none below the threshold, detection probability is zero.
- If the auditor adds a random selection of $n = 60$ from the 2,000 sub-threshold entries, the probability of selecting at least one fraudulent entry is approximately:

$$P = 1 - (1 - p)^n = 1 - (1 - 0.02)^{60} \approx 70\%$$

where $p = 40/2000 = 2\%$.

- The sample size for a given detection probability of at least one fraudulent entry (discovery sampling) is approximately:

$$n = \frac{\ln(1 - P)}{\ln(1 - p)}$$

For 95% detection: $n = \ln(0.05)/\ln(0.98) \approx 148.3$, so about 149 entries.

Random selection, while not targeted, gives a chance of detection that a fixed threshold does not.

#### Practical Rules

- **Plan unpredictability explicitly.** Review the prior-year workpapers to identify procedures and parameters that are identical across years, and decide what to vary.
- **Keep the plan within the engagement team.** Do not provide advance lists for procedures meant to be unpredictable.
- **Document how unpredictability was incorporated.** Documenting the plan is not the same as disclosing it to the client.
- **Avoid fixed random seeds known in advance.** A fixed seed produces predictable selections. Generate the seed at the time of selection and record it in the workpapers for reproducibility.
- **Maintain evidence quality.** Variation must not reduce the sufficiency or appropriateness of evidence.

```mermaid
flowchart TD
    A["Review prior-year procedures and parameters"] --> B["Identify predictable elements: dates, thresholds, sites, people, populations"]
    B --> C["Choose variations by dimension: nature, timing, extent, location, people"]
    C --> D["Keep plan within engagement team"]
    D --> E["Execute, including unannounced procedures and independent data pulls"]
    E --> F["Evaluate results and update fraud risk assessment"]
    F --> G["Document how unpredictability was incorporated"]
    G --> A
```

### Controls over Journal Entries

Journal entry controls are a core component of the entity's antifraud and internal control environment. In an ICFR audit, controls over journal entries and period-end adjustments are among those the auditor evaluates for fraud risk and management override.

| Control | Objective | Test |
| --- | --- | --- |
| Restricted posting and privileged access | Limit who can post and unlock periods | Review access lists, privileged-user monitoring, and user provisioning |
| Approval workflow for manual entries | Independent authorization | Reperform approvals, test for creator-equals-approver conflicts |
| Required support and descriptions | Auditability | Inspect support for selected entries |
| Closed-period locks | Prevent backdating | Test period-control settings and exceptions |
| Independent review of manual-entry listings | Detect unusual entries | Evaluate reviewer independence, criteria, and follow-up |
| Monitoring of unusual-entry analytics | Detect anomalies | Evaluate precision and investigation of flagged items |
| Audit committee oversight | Governance of override risk | Inspect committee minutes and reports on unusual entries |

The effectiveness of these controls affects how much JE testing is needed and how risk criteria are tuned. Weak controls increase the likelihood that fraudulent entries are posted without detection.

### Forensic Perspective

JE testing in an audit is risk-based and time-limited. A forensic investigation, triggered by an allegation or suspected fraud, goes further:

| Dimension | Audit JE testing | Forensic JE analysis |
| --- | --- | --- |
| Objective | Detect material misstatement | Establish what happened, who did it, and the amount |
| Scope | Risk-based selection | Targeted, often exhaustive over the relevant period |
| Data | Extracts and ledger data | Full ledger, audit logs, change logs, deleted records, system and database logs, email and other communications |
| Handling | Working papers | Chain of custody, forensic copies, hash verification, documented extraction |
| Output | Audit conclusion | Report and evidence suitable for legal proceedings, potentially expert testimony |

Forensic techniques:

- Reconstruct the ledger "as originally posted" versus "as adjusted" using logs and snapshots.
- Timeline analysis of postings against corporate events, emails, and meetings.
- Link analysis of users, approvers, counterparties, and accounts.
- Verification of source documents with third parties.
- Preservation of data in read-only form, with documented handling, to protect authenticity and admissibility.

### Technology Setup

#### Data Requirements

| Data | Key fields |
| --- | --- |
| JE header | Entry ID, ledger, company code, document type, source module, manual or automated flag, entry date, posting date, effective date, period, creator, approver, timestamp, reversal flag and date |
| JE line | Line number, account, debit and credit amounts, currency, local and group amounts, description, cost center, counterparty, reference to source document |
| Master data | Chart of accounts and mapping, user master, HR roster, role and privilege assignments, calendars and holidays, approval limits |
| Control data | Trial balance by account, subledger balances, period-close log, change and access logs |

#### Pipeline

Ingest and secure data, then validate completeness (control totals and reconciliation), enrich (calendar, HR, thresholds), run tests, score, triage, select items for inspection, inspect, and document. Preserve extracts and scripts for reproducibility.

#### Illustrative SQL (dialect-specific; adapt for your database)

```sql
-- Completeness roll-forward by account (debit-positive convention)
SELECT t.account_id,
       t.opening_balance + COALESCE(SUM(l.debit_amount - l.credit_amount), 0) AS computed_closing,
       t.closing_balance,
       t.closing_balance - (t.opening_balance + COALESCE(SUM(l.debit_amount - l.credit_amount), 0)) AS difference
FROM trial_balance t
LEFT JOIN je_lines l ON l.account_id = t.account_id
GROUP BY t.account_id, t.opening_balance, t.closing_balance
HAVING t.closing_balance <> t.opening_balance + COALESCE(SUM(l.debit_amount - l.credit_amount), 0);

-- Manual entries where creator and approver are the same person
SELECT je_id, posting_date, total_amount, created_by, approved_by
FROM je_headers
WHERE source_type = 'MANUAL' AND created_by = approved_by;

-- Post-closing or backdated entries
SELECT je_id, entry_date, effective_date, created_by, total_amount
FROM je_headers h
JOIN period_calendar p ON h.period_id = p.period_id
WHERE h.entry_date > p.close_date AND h.effective_date <= p.close_date;
```

#### Illustrative Scoring and Random Selection (Python, pandas)

```python
import pandas as pd
import secrets

weights = {
    "last_days": 1, "after_hours": 1, "round_amount": 1, "generic_text": 1,
    "exec_user": 2, "manual_revenue": 2, "estimate_acct": 2,
    "reversed_soon": 2, "below_threshold": 2,
    "unusual_pair": 3, "post_close": 3,
}

df["score"] = sum(df[flag] * w for flag, w in weights.items())
flagged = df[df["score"] >= 6]

# Unpredictable random component: seed generated at selection time and recorded in the workpaper
seed = secrets.randbits(32)
unflagged = df[df["score"] < 6]
random_items = unflagged.sample(n=25, random_state=seed)
```

Code is illustrative. Validate logic, data quality, and assumptions before relying on any output.

### Evaluating Results, Documentation, and Communication

**Evaluating exceptions**

- Classify: error, unsupported, unauthorized, supported but without business rationale, or indicative of fraud.
- Look for patterns by user, account, period, counterparty, or approver.
- Do not project results from targeted selections. Instead, evaluate each exception, consider the likely extent of similar entries, and extend testing where warranted.
- Reassess the fraud risk assessment and the nature, timing, and extent of other procedures, including revenue, estimates, and related-party testing.

**Escalation**

- Discuss findings within the engagement team and with appropriate levels of management. If senior management may be involved, communicate directly with the audit committee or equivalent.
- Consider engaging forensic specialists and legal counsel.
- Evaluate legal and regulatory reporting obligations (for example, Section 10A of the US Securities Exchange Act for issuers) and professional responsibilities, including whether to continue the engagement.
- Evaluate the effect on the opinion and, for ICFR audits, whether findings indicate a material weakness.

**Documentation**: population and completeness procedures, selection criteria and rationale, unpredictability approach, entries inspected and evidence, results, follow-up, conclusions, and communications.

### Integrated Case (Hypothetical)

**Brightwater Logistics** has revenue of $610M, pre-tax income of $48M, and financial statement materiality of $2.4M. The entity recorded 41,200 journal entries during the year, of which 9,850 (23.9%) were manual.

1. **Completeness**: Reconciliation of receivables shows a $1.1M gap. The accounting department's report excluded a post-closing batch source. The auditor re-extracts the full population, adding 1,140 post-closing entries.
2. **Selection**: Analytics flag 211 entries (0.51%). The auditor inspects 38 selected by risk plus 25 random entries from the unflagged population, a total of 63.
3. **Findings**: Nine entries totaling $7.3M, posted in the last two days of the year by a delegate of the CFO, debit receivables and credit revenue and reverse in early January. Support consists of unsigned "customer commitment letters". Three customers contacted directly by the auditor deny the commitments.
4. **Unpredictability**: The team re-extracts the ledger two weeks later without notice and finds 14 entries whose posting dates differ from the first extraction, indicating post-extraction alteration.
5. **Evaluation**: $7.3M is 3.0 times materiality and 15.2\% of pre-tax income ($7.3/48.0 \approx 15.2\%$). The pattern, timing, lack of support, third-party denial, and ledger alteration indicate possible fraud involving senior management.
6. **Response**: Escalate to the audit committee without involving the CFO, engage forensic specialists, expand revenue and receivables procedures, assess legal reporting obligations, evaluate ICFR (fraud by senior management is a material weakness indicator), and consider the effect on the audit opinion and the engagement.

### Common Pitfalls

- Accepting a population extract prepared by the accounting department without completeness testing.
- Testing only year-end and ignoring interim periods and post-closing entries.
- Excluding other adjustments and consolidation entries.
- Using the same thresholds, dates, and criteria every year, making the audit predictable.
- Using a fixed random seed that is known in advance.
- Inspecting support for existence without evaluating business rationale.
- Accepting management's explanation without corroboration.
- Projecting the results of targeted selections to the population.
- Treating a scoring threshold as a hard rule and missing high-risk entries just below it.
- Ignoring entries from automated interfaces, where fictitious source data can enter legitimately.
- Failing to consider access rights, privileged users, and segregation of duties.
- Investigating exceptions as isolated errors without assessing the fraud risk.
- Insufficient documentation of selection rationale and results.

**Conclusion**

Journal entry testing converts the abstract risk of management override into concrete procedures: obtain a complete population, select entries and adjustments using risk-based characteristics, inspect authorization, support, and rationale, and respond to what is found. Unpredictability keeps those procedures from becoming a pattern that can be avoided. Both depend on the quality of the data and on the auditor's skepticism toward explanations. Neither can detect every fraud, particularly fraud that never touches the ledger or that rests on fabricated source documents, so they work alongside estimates review, unusual-transaction evaluation, and substantive testing of high-risk areas. Standards are changing, with ISA 240 (Revised) taking effect for periods beginning on or after December 15, 2026 and SAS No. 151 for periods ending on or after December 15, 2028, so confirm the requirements for the applicable framework and period.

**Related Topics**

- Management override of controls and the three mandatory override procedures
- Review of accounting estimates for management bias and retrospective review
- Evaluating the business rationale for significant unusual transactions
- Data analytics, full-population testing, and audit data quality
- Benford's Law and digital analysis in forensic accounting
- Segregation of duties analytics and ERP access governance
- Consolidation, top-side adjustments, and spreadsheet controls
- Audit logs, database forensics, and chain of custody for financial data
- Revenue recognition fraud schemes and responses
- Fraud risk assessment and engagement team brainstorming
- ICFR controls over journal entries and the period-end reporting process
- Reporting suspected fraud to audit committees and regulators
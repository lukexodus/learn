## Topside Journal Entries

### Overview and Definition

**Topside journal entries** (also written "top-side" or "top level" entries) are manual adjustments recorded at the corporate, consolidation, or financial-reporting level, after the underlying transactions have been processed in entity-level subledgers and general ledgers. Instead of flowing from a source transaction such as an invoice, payroll run, or inventory movement, they are keyed directly into a consolidation tool, a reporting layer, or a corporate ledger. Related terms include post-close entries, consolidation adjustments, manual top-level adjustments, and "corporate adjustments."

Two facts about them matter for forensic work:

- They sit at the end of the reporting chain, so they can change reported results without touching the transaction-level records that operational controls, reconciliations, and many analytics monitor.
- They are normally posted by a small group of senior finance personnel with elevated privileges, who are also the people most able to override controls. This is why auditing standards single out manual journal entries as a mandatory fraud-risk response area.

**Key Points**

- Topside entries are legitimate and necessary in consolidation (eliminations, currency translation, GAAP conversions) but are also the classic instrument of management override.
- Their fraud risk comes from the combination of **high authority**, **low transactional evidence**, and **timing at period end**.
- Detection relies on full-population journal-entry analytics, evidence testing, and corroboration with non-financial data. Sampling alone is ineffective.
- Standards such as PCAOB AS 2401, AU-C 240, and ISA 240 require auditors to test journal entries and other adjustments for evidence of management override, whatever the assessed fraud risk.

---

### Legitimate Versus Improper Use

| Category | Legitimate Purpose | Improper or Fraudulent Pattern |
| --- | --- | --- |
| Consolidation eliminations | Remove intercompany sales, balances, and unrealized profit in inventory | Eliminations deliberately left unmatched to hide intercompany round-tripping |
| Foreign currency translation | Record the cumulative translation adjustment (ASC 830 / IAS 21) | Manipulated rates or plugs to offset other misstatements |
| Accounting-basis conversion | Convert local GAAP ledgers to US GAAP or IFRS | Conversion adjustments with no documented policy basis that conveniently improve earnings |
| Acquisition accounting | Push-down fair-value adjustments, amortization of intangibles | Understated liabilities or inflated assets to shift future expense |
| Reclassifications | Presentation corrections between line items | Reclassifying operating expenses to capital assets to inflate EBITDA |
| Estimates and accruals | Corporate-level tax provision, bonus, or litigation accruals | "Cookie jar" reserves built in good years and released in weak years |
| Audit adjustments | Recording proposed audit differences | Reversing or never recording adjustments to hit a target |
| Late subsidiary corrections | Fixing cutoff errors after the entity ledger locks | Unsupported "plugs" to reach forecast or covenant thresholds |

---

### Why Topside Entries Are a Fraud Vector

**Fraud triangle alignment**

- **Pressure:** earnings targets, debt covenants, bonus plans, and market expectations.
- **Opportunity:** privileged access to consolidation systems, weak review of manual entries, and few reconciliations at the consolidated level.
- **Rationalization:** "temporary," "timing only," or "we will true it up next quarter."

**Control bypass characteristics**

- Subledger validations (three-way match, credit-approval workflows, inventory costing logic) do not apply.
- Entity controllers may never see the adjustment if it is posted only in the consolidation layer.
- Approval may be self-granted, or "approved" by a subordinate who reports to the poster.
- Supporting documentation is often an internal spreadsheet or memo created by the same person.

**Management override of controls** is a presumed fraud risk in every audit. Because the override is performed by people entitled to run the controls, a control can be technically in place yet ineffective in practice. Behavior of specific ERP and consolidation platforms varies by configuration, so verify actual workflow, locking, and logging settings in each environment.

---

### Position in the Reporting Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" role="img" aria-labelledby="t1">
<title id="t1">Topside Entry Placement in the Reporting Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">Topside Entry Placement in the Reporting Flow (svg_diagram)</text>
<rect x="30" y="55" width="190" height="55" rx="6" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="125" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222">Subledgers</text>
<text x="125" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">AR, AP, Fixed Assets, Payroll</text>
<rect x="285" y="55" width="190" height="55" rx="6" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222">Entity General Ledger</text>
<text x="380" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Automated + manual postings</text>
<rect x="540" y="55" width="190" height="55" rx="6" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="635" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222">Entity Trial Balance</text>
<text x="635" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Reconciled, locked at close</text>
<line x1="220" y1="82" x2="283" y2="82" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="475" y1="82" x2="538" y2="82" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="635" y1="110" x2="635" y2="160" stroke="#444" stroke-width="2" />
<line x1="635" y1="160" x2="380" y2="160" stroke="#444" stroke-width="2" />
<line x1="380" y1="160" x2="380" y2="195" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<rect x="200" y="200" width="360" height="70" rx="6" fill="#f1f1f1" stroke="#666" />
<text x="380" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222">Consolidation / Reporting System</text>
<text x="380" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444">Eliminations, translation, reclassifications</text>
<rect x="30" y="200" width="140" height="70" rx="6" fill="#fdeaea" stroke="#b33a3a" stroke-width="2" />
<text x="100" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#8a1f1f">Topside Entries</text>
<text x="100" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">Manual, post-ledger</text>
<text x="100" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">Often senior-user posted</text>
<line x1="170" y1="235" x2="198" y2="235" stroke="#b33a3a" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="270" x2="380" y2="315" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<rect x="200" y="318" width="360" height="45" rx="6" fill="#e9f6ea" stroke="#3f8a45" />
<text x="380" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222">Consolidated Financial Statements</text>
<text x="600" y="235" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">Bypasses subledger</text>
<text x="600" y="250" font-family="Arial, sans-serif" font-size="11" fill="#8a1f1f">and entity-level controls</text>
</svg>

```mermaid
flowchart TD
    A["Subledger transactions"] --> B["Entity general ledger"]
    B --> C["Entity trial balance"]
    C --> D["Consolidation system"]
    T["Topside journal entry request"] --> R{"Supporting documentation and business rationale?"}
    R -- "No" --> X["Reject and escalate"]
    R -- "Yes" --> AP{"Independent approval by authorized reviewer?"}
    AP -- "No" --> X
    AP -- "Yes" --> D
    D --> F["Consolidated financial statements"]
    D --> L["Immutable audit log"]
    L --> M["Analytics: risk scoring, Benford, reversal, pairing tests"]
    M --> I["Investigate flagged entries"]
    I --> X
```

---

### Common Fraud Mechanics

Topside entries are used to execute most of the classic financial statement fraud schemes. The accounting mechanics usually involve one side of the entry hitting an income statement account and the other side hitting a balance sheet account that is less closely monitored.

| Scheme | Typical Topside Entry | Effect | Why It Evades Detection |
| --- | --- | --- | --- |
| Premature or fictitious revenue | Dr Accounts Receivable / Cr Revenue | Inflates revenue and profit | No shipment, invoice, or customer record behind it |
| Expense capitalization | Dr PP&E or Capitalized Software / Cr Operating Expense | Inflates EBITDA and operating income | Looks like a reclassification and may be spread across many small entries |
| Reserve release ("cookie jar") | Dr Accrued Liability or Allowance / Cr Expense | Boosts current period income | Reserves are estimates and can be defended as "reassessments" |
| Reserve building ("big bath") | Dr Expense / Cr Accrued Liability | Depresses current income to shift profit later | Often occurs in a bad quarter or restructuring |
| Understated liabilities or expenses | Dr Accrued Liability / Cr Expense (or entry never made) | Understates costs | Absence of an entry is harder to detect than an entry |
| Asset overstatement | Dr Inventory or Goodwill / Cr Cost of Sales | Inflates assets and margin | Counts and impairment tests may be unreconciled to the entry |
| Consolidation manipulation | Eliminations omitted or altered | Hides intercompany revenue or inflates group results | Eliminations are complex and intercompany differences are explained away |
| Tax provision plugs | Dr Deferred Tax Asset / Cr Tax Expense | Reduces effective tax rate | Tax provisions involve judgment |
| Quarter-end smoothing | Entries reversed in the following period | Shifts profit across periods | The reversal can look like a normal accrual reversal |

---

### Worked Example

**Scenario:** A manufacturing group is preparing its Q4 results with the following pre-adjustment figures. The CFO wants to meet consensus EPS of $2.25.

| Item | Amount |
| --- | --- |
| Net income before adjustments | $42,000,000 |
| Weighted-average shares | 20,000,000 |
| EPS before adjustments | $2.10 |
| Consensus EPS target | $2.25 |
| Effective tax rate | 25% |

**Step 1: Quantify the gap.**

$$\Delta EPS_{\text{needed}} = 2.25 - 2.10 = 0.15$$



$$\Delta NI_{\text{after tax}} = 0.15 \times 20{,}000{,}000 = 3{,}000{,}000$$



$$\Delta EBT_{\text{pre-tax}} = \frac{3{,}000{,}000}{1 - 0.25} = 4{,}000{,}000$$

**Step 2: Topside entries (improper) totaling $4.0M pre-tax.**



```
Entry 1 - Reserve release (no change in underlying credit risk)
  Dr  Allowance for Doubtful Accounts         1,500,000
      Cr  Bad Debt Expense                                 1,500,000

Entry 2 - Capitalization of operating costs (no future-benefit support)
  Dr  Capitalized Software Development        1,800,000
      Cr  Selling, General and Administrative                1,800,000

Entry 3 - Premature revenue (bill-and-hold without ASC 606 criteria)
  Dr  Accounts Receivable                       700,000
      Cr  Revenue                                            700,000

Tax effect
  Dr  Income Tax Expense                      1,000,000
      Cr  Income Taxes Payable                               1,000,000
```

**Output**

| Metric | Before | After | Change |
| --- | --- | --- | --- |
| Pre-tax income | $56,000,000 | $60,000,000 | +$4,000,000 |
| Net income | $42,000,000 | $45,000,000 | +$3,000,000 |
| EPS | $2.10 | $2.25 | +$0.15 |

The group now exactly meets consensus. **Exact attainment of a target** is itself a recognized analytical red flag, particularly when the unadjusted results were just short of it.

**Forensic observations on this example**

- All three entries are round or nearly round, posted by a corporate user, and unsupported by source documents.
- The allowance release contradicts an aging report showing deterioration in receivables, which would be revealed by comparing subledger aging to the allowance balance.
- The capitalized software has no matching project plan, timesheets, or technical-feasibility documentation.
- The $700,000 receivable has no shipment record, customer acknowledgement, or subsequent cash collection.
- If these entries reverse in the first month of the next quarter, the reversal pattern strengthens the inference of period-end earnings management.

---

### Case Studies

Dollar figures below are approximations drawn from public regulatory and court records. Confirm against the primary SEC releases before relying on them in a report.

**WorldCom (2001-2002)**

- Senior finance management directed that line costs (fees paid to other carriers for network access) be reclassified from operating expense to capital assets.
- Accounting staff posted these as corporate-level entries to reduce expenses and inflate reported earnings and EBITDA. Reserve releases were also used earlier to reduce line cost expense.
- The initially disclosed misstatement was approximately $3.8 billion, and subsequent investigation increased the total restatement to a much larger figure (in excess of $10 billion).
- Detection came from internal audit, which pursued unexplained capital expenditures and found entries lacking supporting documentation and approval.
- Lessons: **expense-to-asset reclassification is a core topside pattern**, and internal audit access to ledger-level data and independence from the CFO are decisive.

**Xerox (1997-2000)**

- The SEC alleged that senior management used top-level "accounting actions" (including reserve releases and accelerated recognition of lease revenue) to meet earnings targets.
- Reported figures were approximately $3 billion in accelerated equipment revenue and around $1.5 billion of added pre-tax earnings over the period, and Xerox agreed to a then-record civil penalty and restated its financials.
- Lessons: adjustments executed outside the operating units can be systematic, documented as "opportunities," and tracked against a gap to the earnings target.

**Key Points**

- Both cases involved corporate-level entries that did not originate from normal transaction processing.
- Both involved instructions from senior management to subordinates who executed the entries, which illustrates why the instruction-source question is central in interviews.

---

### Regulatory and Standards Framework

| Source | Relevance to Topside Entries |
| --- | --- |
| PCAOB AS 2401 (Consideration of Fraud in a Financial Statement Audit) | Requires examining journal entries and other adjustments for evidence of material misstatement due to fraud |
| AU-C 240 (AICPA, non-issuers) | Same requirement for non-public company audits |
| ISA 240 (Revised) (IAASB) | Requires testing the appropriateness of journal entries and other adjustments, and evaluating estimate bias |
| PCAOB AS 2201 | Auditor evaluation of controls over journal entries and management override in an integrated audit |
| Sarbanes-Oxley Act §302 / §906 | CEO and CFO certification of financial statements and disclosure controls |
| Sarbanes-Oxley Act §404 | Management's assessment of internal control over financial reporting, including controls over period-end reporting |
| Sarbanes-Oxley Act §304 and Dodd-Frank clawback rules (Exchange Act Rule 10D-1) | Recovery of incentive compensation after a restatement |
| Exchange Act Rule 13b2-1 | Prohibits falsification of books, records, and accounts |
| Exchange Act Rule 13b2-2 | Prohibits officers and directors from misleading auditors |
| SEC Staff Accounting Bulletin 99 | Materiality includes qualitative factors, such as meeting targets or masking a trend |
| SEC Staff Accounting Bulletin 108 | Quantifying prior-year misstatements using both rollover and iron-curtain approaches |
| ASC 250 / IAS 8 | Accounting for error corrections and restatements |

Paragraph-level requirements are revised periodically, so cite the current version of each standard in engagement documentation.

---

### Red Flags and Fraud Indicators

**Entry-level indicators**

| Indicator | Rationale |
| --- | --- |
| Posted by senior finance executives or users who do not normally post | Unusual preparer for the account and size |
| Round or nearly round amounts (for example 1,500,000.00) | Estimates and plugs tend to be round, while real transactions rarely are |
| Posted on the last day or last hours of the period | Period-end pressure |
| Posted after the period end or after the books are reported to be closed | Backdated or late adjustments |
| Posted on weekends or holidays, or at unusual hours | Reduced oversight |
| Missing, vague, or generic descriptions ("adj," "reclass," "per management") | Concealment of rationale |
| Seldom-used or suspense accounts | Hiding place for adjustments |
| Entries with no corresponding source document or subledger reference | No evidential trail |
| Reversing entries in the next period | Temporary period shifting |
| Out-of-sequence journal numbers or gaps | Possible deletion or manual numbering |
| Debit and credit combinations that are economically unusual | For example, revenue credited with no receivable or cash debit |
| Entries posted to consolidation only and never to the entity ledger | Entity and group records will not agree |

**Contextual indicators**

- Management setting aggressive targets, with compensation tied to meeting them.
- Reported results that just meet or marginally beat targets across several periods.
- Revenue or margin growth that diverges from operating cash flow or from industry peers.
- Declining reserves while receivables or inventory age.
- Unusually high capitalization of internally generated costs relative to prior periods.
- Reluctance of finance management to provide ledger-level data, or frequent changes in consolidation personnel.
- Disagreements between the controller and CFO about accounting treatment.

---

### Forensic Detection Methodology

#### Step 1: Obtain and Validate the Population

- Extract the complete journal-entry population from the ERP and the consolidation system, including entries posted outside the ERP (spreadsheets uploaded, flat-file loads, and direct database changes).
- Reconcile the population to the trial balance: total debits equal total credits, and opening balance plus period activity equals closing balance for every account.
- Check for gaps in journal numbering and confirm that system-generated and manual sequences are complete.
- Record source, user, entry date, posting date, document date, and approver fields. Field names differ by system (for instance, SAP header and line tables such as BKPF and BSEG, or the universal journal table in S/4HANA), so map to the actual schema.

#### Step 2: Apply Risk Filters

Combine attributes into targeted selections rather than reviewing all entries equally. Typical filter set:

1. Manual source entries to revenue, reserves, allowances, accruals, and capitalized-asset accounts.
2. Entries posted by privileged or executive users.
3. Entries posted within the final days of a period or after close.
4. Round-amount entries above a threshold.
5. Entries with blank or generic descriptions.
6. Entries to rarely used accounts.
7. Entries later reversed.
8. Entries where posting date and entry date are far apart.

#### Step 3: Account Pairing Analysis

Examine debit-credit combinations for economic implausibility.

| Pairing | Concern |
| --- | --- |
| Dr Fixed Assets / Cr Operating Expense | Capitalization of period costs |
| Dr Accounts Receivable / Cr Revenue without a shipping record | Fictitious or premature revenue |
| Dr Allowance / Cr Bad Debt Expense (credit to expense) | Reserve release |
| Dr Revenue / Cr Cash outside normal returns patterns | Concealing or reversing channel stuffing |
| Dr Liability / Cr Expense in a loss-making period | Undocumented reserve release |
| Dr Inventory / Cr Cost of Sales (manual) | Cost deferral |

#### Step 4: Benford's Law Test

For naturally occurring financial data, the expected frequency of leading digit $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d = 1, \dots, 9$$

The chi-square statistic and mean absolute deviation (MAD) quantify the departure:

$$\chi^2 = \sum_{d=1}^{9} \frac{(O_d - E_d)^2}{E_d}, \qquad MAD = \frac{1}{9}\sum_{d=1}^{9}\left|\frac{O_d}{n} - P(d)\right|$$

With 8 degrees of freedom, the 5% critical value of $\chi^2$ is approximately 15.51. A common MAD guide for first-digit tests treats values at or below 0.006 as close conformity and values above 0.015 as nonconformity. With large populations, chi-square is highly sensitive, so MAD is often more informative. Benford tests identify anomalous clusters for follow-up and do not prove manipulation, since the test is unreliable for populations with assigned numbers, fixed prices, or narrow ranges.

#### Step 5: Composite Risk Scoring

Assign each journal $j$ a weighted score based on binary indicators:

$$R_j = \sum_{i=1}^{n} w_i f_{ij}, \qquad f_{ij} \in \{0,1\}$$

where $f_{ij}$ is 1 if indicator $i$ is present on journal $j$ and $w_i$ is its weight. Weights are a judgment call that should be calibrated to the entity's risk profile and documented. [Inference] Entries that combine multiple indicators (for instance manual, senior user, period end, round, no description) carry much higher likelihood of being improper than any single flag alone.

#### SQL Example

This ANSI-style query flags manual entries with several risk attributes. Date functions (such as day-of-week extraction) and modulo syntax vary by database dialect, and table names are illustrative.

```sql
WITH je AS (
    SELECT
        h.journal_id,
        h.user_id,
        h.source,
        h.description,
        h.entry_date,
        h.posting_date,
        p.period_end,
        l.account,
        l.debit,
        l.credit
    FROM journal_header h
    JOIN journal_line  l ON l.journal_id = h.journal_id
    JOIN fiscal_period p ON h.posting_date BETWEEN p.period_start AND p.period_end
    WHERE h.source IN ('MANUAL', 'TOPSIDE', 'CONSOL_ADJ')
)
SELECT
    journal_id,
    user_id,
    posting_date,
    entry_date,
    SUM(debit) AS total_debit,
    MAX(CASE WHEN debit >= 10000 AND MOD(debit, 1000) = 0 THEN 1 ELSE 0 END) AS f_round,
    MAX(CASE WHEN period_end - posting_date <= 2 THEN 1 ELSE 0 END)          AS f_period_end,
    MAX(CASE WHEN entry_date > period_end THEN 1 ELSE 0 END)                 AS f_post_close,
    MAX(CASE WHEN description IS NULL OR LENGTH(TRIM(description)) < 5
             THEN 1 ELSE 0 END)                                              AS f_no_desc
FROM je
GROUP BY journal_id, user_id, posting_date, entry_date
HAVING SUM(debit) >= 100000
ORDER BY total_debit DESC;
```

#### Python Example

```python
import numpy as np
import pandas as pd

je = pd.read_csv(
    "gl_journal_lines.csv",
    parse_dates=["document_date", "posting_date", "entry_date", "period_end"],
)
# Expected columns: journal_id, line_no, account, debit, credit, source,
# user_id, description, document_date, posting_date, entry_date, period_end

privileged_users = {"CFO01", "CORPCTRL", "CONSOL_ADM"}

je["debit"] = je["debit"].fillna(0.0)
je["credit"] = je["credit"].fillna(0.0)
je["amount"] = je["debit"] + je["credit"]

cents = (je["amount"] * 100).round().astype("int64")
days_to_end = (je["period_end"] - je["posting_date"]).dt.days
acct_freq = je.groupby("account")["journal_id"].transform("nunique")

je["f_manual"]     = je["source"].isin(["MANUAL", "TOPSIDE", "CONSOL_ADJ"])
je["f_senior"]     = je["user_id"].isin(privileged_users)
je["f_round"]      = (je["amount"] >= 10_000) & (cents % 100_000 == 0)
je["f_weekend"]    = je["posting_date"].dt.dayofweek >= 5
je["f_period_end"] = days_to_end.between(0, 2)
je["f_post_close"] = je["entry_date"] > je["period_end"]
je["f_backdated"]  = (je["entry_date"] - je["posting_date"]).dt.days > 5
je["f_no_desc"]    = je["description"].fillna("").str.strip().str.len() < 5
je["f_rare_acct"]  = acct_freq <= 5

weights = {
    "f_manual": 2, "f_senior": 3, "f_round": 2, "f_weekend": 1,
    "f_period_end": 2, "f_post_close": 3, "f_backdated": 2,
    "f_no_desc": 2, "f_rare_acct": 2,
}

journals = je.groupby("journal_id")[list(weights)].max()
journals["risk_score"] = sum(journals[c].astype(int) * w for c, w in weights.items())
journals["total_debit"] = je.groupby("journal_id")["debit"].sum()

top = journals.sort_values(["risk_score", "total_debit"], ascending=False).head(25)
print(top)

# Benford first-digit test
amt = je.loc[je["amount"] > 0, "amount"].to_numpy()
magnitude = 10 ** np.floor(np.log10(amt))
first = np.clip((amt // magnitude).astype(int), 1, 9)

obs = np.bincount(first, minlength=10)[1:10]
n = obs.sum()
exp_p = np.log10(1 + 1 / np.arange(1, 10))
obs_p = obs / n

chi2 = (((obs - n * exp_p) ** 2) / (n * exp_p)).sum()
mad = np.abs(obs_p - exp_p).mean()
print(f"chi-square = {chi2:.2f} (critical 15.51 at 5%, df=8), MAD = {mad:.4f}")
```

**Output** (illustrative, hypothetical data)

| journal_id | risk_score | total_debit | Flags present |
| --- | --- | --- | --- |
| TS-2026-Q4-017 | 16 | $1,800,000 | manual, senior, round, period end, no description, rare account |
| TS-2026-Q4-009 | 14 | $1,500,000 | manual, senior, round, period end, post close |
| TS-2026-Q4-021 | 11 | $700,000 | manual, senior, period end, no description |

The highest-scoring entries become the priority list for document inspection and interviews, and the scoring is a triage aid, not a conclusion.

#### Step 6: Reversal and Timing Analysis

- Match entries in one period to offsetting entries in the following period by account, amount, and description similarity.
- Compare reversal rates by user and by period, since persistent period-end entries that reverse soon after close suggest period shifting.
- Compare the posting-time distribution of manual entries against a baseline of earlier periods.

#### Step 7: Corroborate With Non-Financial Data

| Entry Type | Corroborating Evidence |
| --- | --- |
| Revenue | Shipping logs, customer confirmations, contracts, subsequent cash receipts, credit memos in the following period |
| Capitalized costs | Project approvals, timesheets, engineering records, vendor invoices |
| Reserve releases | Aging reports, litigation correspondence, claims experience, actuarial or legal assessments |
| Inventory | Physical counts, production records, cost roll-ups |
| Consolidation entries | Intercompany confirmations, entity-level reconciliations |
| Tax adjustments | Return workpapers, tax authority correspondence |

---

### Investigation and Evidence Handling

1. **Preserve evidence.** Take forensic images of relevant systems, preserve ERP and consolidation logs, and secure email and messaging data under a legal hold. Follow counsel's instructions and chain-of-custody procedures.
2. **Identify the decision chain.** Determine who requested, prepared, approved, and posted each suspect entry, and who knew its purpose.
3. **Reconstruct the unadjusted results.** Rebuild the trial balance without suspect entries to quantify their effect.
4. **Interview in sequence.** Start with the staff who posted the entries, then supervisors, then senior management. Ask open-ended questions first, and ask for the business rationale and supporting documents behind each entry.
5. **Test the accounting basis.** Evaluate each entry against the applicable framework (for example, ASC 606 for revenue timing, ASC 360 and ASC 350-40 for capitalization, ASC 450 for loss contingencies, ASC 326 for credit losses).
6. **Assess intent.** Distinguish error from fraud by examining concealment, repetition, documentation quality, and links to compensation or target attainment. Conclusions about intent belong to counsel and the trier of fact, so frame the report around findings of fact.
7. **Assess materiality.** Consider both quantitative and qualitative factors (SAB 99), including whether the misstatement changes a trend, turns a loss into a profit, or enables compliance with covenants or compensation targets.

---

### Quantifying the Impact

For each entry, compute the effect on the primary metrics and aggregate them.

$$\Delta NI = \sum_{k} \Delta EBT_k \times (1 - t)$$



$$\Delta EPS = \frac{\Delta NI}{\text{Weighted-average shares}}$$



$$\Delta \text{EBITDA margin} = \frac{EBITDA + \Delta EBITDA}{Revenue + \Delta Revenue} - \frac{EBITDA}{Revenue}$$

**Example:** Capitalizing $1.8 million of operating costs raises EBITDA by $1.8 million, since the cost moves to the balance sheet and is amortized below EBITDA. If revenue is $400 million and EBITDA is $80 million, the margin moves from 20.0% to $\frac{81.8}{400} = 20.45\%$. Because of amortization in later periods, the income statement effect reverses over time, but the cash flow classification shifts from operating to investing for the full period.

Also model the multi-period effect: improper entries often need to be repeated or increased in later periods to sustain the reported results, which produces the escalation pattern seen in many large frauds.

---

### Preventive and Detective Controls

**Preventive**

- Require documented business rationale, supporting evidence, and independent approval for every topside entry, with approval thresholds tied to amount and account sensitivity.
- Enforce segregation of duties so that preparers cannot approve their own entries and executives do not hold posting rights unless required.
- Lock periods after close and require a controlled reopening process with logged approval.
- Restrict access to consolidation and top-level posting functions and review privileged access regularly.
- Use standardized entry templates and a topside entry register capturing preparer, approver, purpose, and expected reversal date.
- Reconcile consolidation results back to the entity ledgers so that adjustments recorded only in consolidation are explicitly identified.

**Detective**

- Perform full-population journal-entry analytics every period, with the risk filters and scoring above.
- Have an independent party (such as internal audit or the audit committee's designee) review high-risk and top-dollar topside entries.
- Review consolidation adjustments against analytical expectations and prior-period patterns.
- Monitor system logs for changes to user rights, deleted or modified entries, and direct database access.
- Provide a whistleblower channel to the audit committee and test its operation.

**Tone and governance**

- The audit committee should receive a periodic summary of all topside entries by category and amount, with explanations of any changes to estimates or reserves.
- Compensation structures that depend heavily on single short-term metrics can increase pressure and should be evaluated by the board.

---

### Documentation and Reporting

A defensible forensic work product for topside entry testing contains:

- Scope, data sources, and the reconciliation proving population completeness.
- The criteria and weights used in filtering and scoring, with the rationale for each.
- A listing of entries selected, the evidence examined, and the conclusion on each entry (supported, unsupported, or improper).
- Quantified effects on each financial statement line item and on key metrics, with the period affected.
- Limitations, such as unavailable records or untested systems.
- Clear separation of facts, inferences, and recommendations.

**Conclusion**

Topside journal entries are legitimate tools of consolidation and close, and also the most direct route for senior management to alter reported results without leaving the operational trail that transaction-level controls depend on. Effective forensic treatment requires obtaining a complete population, applying targeted risk filters and statistical tests, corroborating entries with independent non-financial evidence, and evaluating both quantitative and qualitative materiality. Strong preventive controls over authorization, access, and documentation, supported by independent review and audit committee oversight, reduce both the opportunity and the temptation.

**Related Topics**

- Management Override of Controls
- Journal Entry Testing and Data Analytics
- Benford's Law and Digital Analysis
- Revenue Recognition Fraud Schemes
- Improper Capitalization of Expenses
- Cookie Jar Reserves and Big Bath Accounting
- Consolidation and Intercompany Elimination Fraud
- Earnings Management and the Beneish M-Score
- SAB 99 Materiality and Restatement Analysis
- Interviewing Techniques in Fraud Examinations
- Audit Committee Oversight of Financial Reporting
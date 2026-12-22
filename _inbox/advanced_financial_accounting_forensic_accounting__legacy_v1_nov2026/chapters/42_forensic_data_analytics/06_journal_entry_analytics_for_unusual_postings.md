## Journal Entry Analytics for Unusual Postings


### Introduction and Purpose

A journal entry is the mechanism by which every transaction, adjustment, estimate, and consolidation step reaches the general ledger. Financial statement manipulation, concealment of misappropriation, and earnings management usually need an entry to be posted, altered, or reversed. Journal entry analytics applies rule-based, statistical, and machine-learning tests to the full population of entries to surface postings that are unusual in who made them, when, to which accounts, in what amount, and with what explanation.

| Dimension | Core question | Example indicator |
| --- | --- | --- |
| Who | Is the poster authorized and expected to make this entry? | Manual entry by a user who rarely posts journals |
| When | Does the timing fit the business process and the close calendar? | Entry made after period close but dated inside the closed period |
| What | Are the accounts and account combinations plausible? | Expense credited and construction-in-progress debited |
| How much | Is the amount unusual for the account, user, or period? | Round amount just below an approval threshold |
| Why | Is there a sensible description and supporting reference? | Description is blank, `adj`, or `per CFO` |
| How | Did the entry come through the normal channel? | Manual or top-side entry to a subledger-controlled account |

**Key Points**

- Output of these tests is a ranked set of exceptions that require inspection of support and inquiry. It is not a finding of fraud.
- No single characteristic proves anything. Entries flagged by several independent characteristics are far more likely to be meaningful than entries flagged once.
- Test design starts from fraud scenarios and ends with documented follow-up, and data completeness must be proven before any result is relied on.

### Professional Context and Standards

Auditing and fraud-examination frameworks treat journal entries as a primary vehicle for management override of controls, a risk they regard as present in every entity and not rebuttable.

- **PCAOB AS 2401, AICPA AU-C 240, and ISA 240** require procedures that test the appropriateness of journal entries and other adjustments. They generally call for understanding the financial reporting process and controls over entries, identifying and selecting entries and adjustments for testing, considering the timing of testing, and inquiring of people involved in the process about inappropriate or unusual activity. They also require review of accounting estimates for bias and evaluation of the business rationale for significant unusual transactions. Paragraph numbering differs by standard and version, and ISA 240 has been revised, so confirm the current text and effective dates for the engagement.
- **Characteristics of fraudulent entries** listed in these standards map directly onto the tests in this reference: entries to unrelated, unusual, or seldom-used accounts; entries by people who do not typically post; entries at period end or after closing with little or no explanation; entries without account numbers; and entries with round or consistently ending numbers.
- **Internal control frameworks** (for example COSO) and management's assessment of internal control over financial reporting treat journal entry authorization, segregation of duties, and access restrictions as key controls. Analytics can test whether those controls operated.
- **Fraud-examination practice** (for example the ACFE scheme taxonomy) supplies the scheme library from which test hypotheses are drawn.

### Fraud Scenarios and Corresponding Indicators

Each test should trace to a hypothesis about how a misstatement or concealment would appear in the ledger.

| Scenario | Typical entry pattern | Primary tests |
| --- | --- | --- |
| Premature or fictitious revenue | Manual debit to receivables and credit to revenue at period end, later reversed after period start | Timing, sensitive accounts, reversal analysis |
| Expense capitalization | Debit to construction-in-progress or fixed assets, credit to repairs, maintenance, or operating expense | Rare account pairs, sensitive accounts, round amounts |
| Reserve and estimate manipulation ("cookie jar" releases) | Debit to reserve or allowance, credit to expense, near period end, often round | Sensitive accounts, round amounts, period end |
| Cutoff manipulation | Entries dated in a period but entered after close | Entry-versus-posting lag, post-close tests |
| Concealing misappropriation | Write-offs, adjustments to cash, receivables, or inventory without support | Seldom-used accounts, description tests, user concentration |
| Disguised improper payments | Round "consulting" or "miscellaneous" expense entries | Round amounts, text tests, threshold proximity |
| Override of approval controls | Creator equals approver, or entries just under limits | Segregation of duties, threshold proximity |
| Window dressing | Period-end entries reversed shortly after period start | Reversal tests |
| Unauthorized or direct ledger changes | Ledger rows with no application audit trail | Integrity and audit-log reconciliation |

### Journal Entry Data Model

#### Conceptual Fields

| Field | Purpose in testing | Notes |
| --- | --- | --- |
| Entry (document) number | Uniqueness, gap, and sequence tests | Often partitioned by company code, document type, and fiscal year |
| Posting date (effective date) | Period assignment | Can be user-selected |
| Entry timestamp (creation date and time) | Weekend, after-hours, and lag tests | Check whether system-generated, and which time zone |
| Last-changed date and user | Detects post-creation edits | Not always extracted |
| Created-by and approved-by users | Segregation of duties, user profiling | Distinguish preparer, poster, and approver |
| Source or document type | Manual versus subledger or interface | Central to risk weighting |
| Category and batch | Groups related entries | Useful for identifying top-side and consolidation entries |
| Account, debit, credit | Account and amount tests | Check sign conventions and currency |
| Entry and line description | Text analytics | Header and line text may differ |
| Reversal indicator and linked entry | Reversal pattern tests | Separate auto-reversing accruals from manual reversals |

#### Mapping to Common ERP Tables

Field names vary by product, version, and configuration, so verify against the system's data dictionary.

| Concept | SAP (ECC and S/4HANA, typical) | Oracle EBS (typical) |
| --- | --- | --- |
| Header | `BKPF` (document number `BELNR`, company `BUKRS`, year `GJAHR`) | `GL_JE_HEADERS` (with `GL_JE_BATCHES`) |
| Lines | `BSEG`, or the universal journal `ACDOCA` in S/4HANA | `GL_JE_LINES` |
| Posting date | `BUDAT` | `DEFAULT_EFFECTIVE_DATE` and period name |
| Document date | `BLDAT` | Effective date on header or line |
| Entry date and time | `CPUDT`, `CPUTM` | `CREATION_DATE` |
| User | `USNAM` | `CREATED_BY` |
| Source | Document type `BLART`, transaction code `TCODE` | `JE_SOURCE`, `JE_CATEGORY` |
| Debit or credit | Indicator `SHKZG` (amounts stored positive) | `ENTERED_DR`, `ENTERED_CR`, `ACCOUNTED_DR`, `ACCOUNTED_CR` |
| Reversal link | Reversal document fields | `REVERSED_JE_HEADER_ID` |

**Key Points**

- Analyze at both **line level** (account and amount tests) and **entry level** (balance, timing, user, and combination tests). Entry amount is commonly defined as total debits.
- Normalize sign conventions before testing, because some systems store all amounts positive with a separate debit/credit indicator.
- Confirm whether timestamps are generated by the system or editable by users, and record the server time zone.

#### Sample Data Used in the Examples

Amounts are in USD. Dates are in March and April 2026 (31 March 2026 is a Tuesday; 4 April 2026 is a Saturday). The March soft close in the period calendar is 2 April 2026 at 23:59.

**Chart of accounts (excerpt)**

| Account | Name |
| --- | --- |
| 1000 | Cash |
| 1200 | Accounts receivable |
| 1500 | Construction in progress |
| 2000 | Accounts payable |
| 2100 | Accrued liabilities |
| 2400 | Warranty reserve |
| 4000 | Revenue |
| 6100 | Rent expense |
| 6200 | Repairs and maintenance |
| 6300 | Utilities |
| 6400 | Travel |
| 6500 | Warranty expense |

**`gl_headers`**

| je_id | post_date | entered_at | user_id | source | description |
| --- | --- | --- | --- | --- | --- |
| 700101 | 2026-03-31 | 2026-03-31 23:47 | U045 | MANUAL | adj |
| 700102 | 2026-03-12 | 2026-03-12 10:12 | U012 | MANUAL | March rent accrual |
| 700103 | 2026-03-31 | 2026-04-04 09:20 | U045 | MANUAL | reclass per CFO |
| 700104 | 2026-03-31 | 2026-03-31 16:05 | U003 | AUTO | AP subledger posting |
| 700105 | 2026-03-30 | 2026-03-30 14:30 | U045 | MANUAL | Release of reserve |
| 700106 | 2026-03-20 | 2026-03-20 15:41 | U012 | MANUAL | Travel reimbursement |

**`gl_lines`**

| je_id | line_no | account | debit | credit |
| --- | --- | --- | --- | --- |
| 700101 | 1 | 1200 | 250000.00 | 0.00 |
| 700101 | 2 | 4000 | 0.00 | 250000.00 |
| 700102 | 1 | 6100 | 18450.75 | 0.00 |
| 700102 | 2 | 2100 | 0.00 | 18450.75 |
| 700103 | 1 | 1500 | 480000.00 | 0.00 |
| 700103 | 2 | 6200 | 0.00 | 480000.00 |
| 700104 | 1 | 6300 | 9320.40 | 0.00 |
| 700104 | 2 | 2000 | 0.00 | 9320.40 |
| 700105 | 1 | 2400 | 150000.00 | 0.00 |
| 700105 | 2 | 6500 | 0.00 | 150000.00 |
| 700106 | 1 | 6400 | 5200.00 | 0.00 |
| 700106 | 2 | 1000 | 0.00 | 5020.00 |

### Data Acquisition and Completeness

Every result is only as reliable as the extract. A "missing" entry caused by a filtered extract or an "unbalanced" entry caused by a truncated line table wastes effort and damages credibility.

1. Define the scope: entities, ledgers, fiscal periods (include the periods before and after year end), and all entry sources, including manual, subledger, interface, consolidation, and top-side.
2. Obtain independent control totals from the system or reporting layer: entry count, line count, total debits, total credits, and balances by account.
3. Reconcile the extract: total debits equal total credits; opening balance plus period activity equals closing balance for every account; the extract ties to the trial balance.
4. Compare entry counts and number ranges to the system's number-range or document-count information.
5. Record a cryptographic hash (for example SHA-256) of each received file, keep the original read-only, and document who extracted it, when, and with what query.
6. Enrich with master data: user roles, department, hire and termination dates, account attributes (account type, subledger-controlled flag, estimate flag), fiscal calendar, holiday calendar, and period-close dates.

```sql
-- PostgreSQL syntax; dialect differs across database systems
SELECT COUNT(DISTINCT je_id)                       AS entry_count,
       COUNT(*)                                    AS line_count,
       SUM(debit)                                  AS total_debits,
       SUM(credit)                                 AS total_credits,
       SUM(debit) - SUM(credit)                    AS net_imbalance
FROM gl_lines;
```

**Example**

Applied to the sample data:

**Output**



```
entry_count | line_count | total_debits | total_credits | net_imbalance
6           | 12         | 912971.15    | 912790.15     | 180.00
```

The 180.00 imbalance is isolated by the balance test below. In practice, an imbalance in a full extract usually indicates an extraction or transformation error and must be resolved before other tests run.

### Test Workflow

```mermaid
flowchart TD
    A["Risk assessment: fraud scenarios and journal entry characteristics"] --> B["Obtain complete ledger, header, line, user, and period data"]
    B --> C["Reconcile to trial balance and control totals"]
    C --> D{"Reconciles?"}
    D -- No --> B
    D -- Yes --> E["Normalize fields and enrich with HR, role, and account metadata"]
    E --> F["Run rule tests: integrity, user, timing, account, amount, text"]
    E --> G["Run statistical tests: Benford, robust outliers, rare pairs, machine learning"]
    F --> H["Combine flags into an entry-level risk score"]
    G --> H
    H --> I["Select entries: all above cutoff, high-score, and random"]
    I --> J["Inspect support and inquire with preparer and approver"]
    J --> K{"Valid business rationale?"}
    K -- Yes --> L["Document and clear"]
    K -- No --> M["Escalate, expand scope, evaluate misstatement and fraud risk"]
    L --> N["Tune thresholds and weights"]
    M --> N
```

### Test Catalog

| ID | Test | Logic | Primary risk addressed |
| --- | --- | --- | --- |
| INT-01 | Unbalanced entries | Debits differ from credits within an entry | Data integrity, tampering |
| INT-02 | Missing mandatory fields | Null user, description, source, or approver | Weak audit trail |
| INT-03 | Duplicate numbers and numbering gaps | Same number twice, or missing numbers within a partitioned series | Deleted or unauthorized entries |
| INT-04 | Zero or one-sided lines | Zero-amount lines, lines without accounts | Data quality, manipulation |
| INT-05 | Ledger rows without application audit trail | Rows in ledger tables with no matching document log record | Direct database changes |
| INT-06 | Roll-forward break | Opening balance plus activity differs from closing balance | Altered balances |
| USR-01 | Rare posters | Users with few or no manual entries historically | Unauthorized or unexpected access |
| USR-02 | Inactive, terminated, or generic IDs | Posting after termination date, shared or default IDs | Credential misuse |
| USR-03 | Segregation of duties | Creator equals approver, or no approver above a threshold | Override of approval |
| USR-04 | Out-of-area posting | User posts to accounts outside their function | Unauthorized access |
| USR-05 | Privileged account posting | Administrative or IT users posting entries | Access abuse |
| USR-06 | Risk concentration by user | A user's share of risky entries far above peers | Targeted override |
| TIM-01 | Weekend and holiday | Entry timestamp on non-working days | Override, hurried entries |
| TIM-02 | After-hours | Entry timestamp outside normal hours | Override, unauthorized access |
| TIM-03 | Period end and post-close | Posting in final days, or entered after close | Earnings management |
| TIM-04 | Entry-to-posting lag | Large gap between entry date and posting date | Backdating, cutoff |
| TIM-05 | Closed or reopened periods | Entries to periods that were closed | Control bypass |
| TIM-06 | Reversal patterns | Mirror-image entries soon after period start | Window dressing |
| TIM-07 | Bulk entry bursts | Many entries by one user within minutes | Batch manipulation |
| SRC-01 | Manual entries to controlled accounts | Manual postings to accounts normally fed by subledgers | Subledger-to-ledger divergence |
| SRC-02 | Top-side and spreadsheet uploads | Entries from consolidation or uploaded files | Unsupported adjustments |
| SRC-03 | No supporting reference | Blank document reference | Lack of support |
| ACC-01 | Rare account pairs | Debit/credit pairs with very low historical frequency | Unusual transactions |
| ACC-02 | Seldom-used accounts | Accounts with few postings, suspense and clearing accounts | Concealment |
| ACC-03 | Sensitive accounts | Revenue, reserves, estimates, capitalized costs, related parties | Targeted misstatement |
| ACC-04 | Implausible combinations | Revenue directly against cash, or revenue debited | Bypass of normal flow |
| ACC-05 | Unusual line counts | Very many or very few lines | Obfuscation, data issues |
| AMT-01 | Round amounts | Multiples of 1,000 or 10,000, repeated trailing zeros | Estimates, invented values |
| AMT-02 | Threshold proximity | Amounts just under approval or materiality limits | Approval avoidance |
| AMT-03 | Large entries | Entries above a materiality-based cutoff | Material misstatement |
| AMT-04 | Benford digit tests | Leading-digit distribution versus expected | Fabricated amounts |
| AMT-05 | Robust outliers | Modified z-score within account or user peer group | Inflated or mis-keyed entries |
| AMT-06 | Repeated identical amounts | Same amount posted repeatedly | Duplicate or scheduled manipulation |
| TXT-01 | Weak descriptions | Blank, very short, non-descriptive text | Lack of explanation |
| TXT-02 | Keyword hits | Terms such as adjustment, plug, reclass, per CFO, true-up | Management-directed entries |
| TXT-03 | Text anomalies | Unexpected language, initials of executives, odd formatting | Unusual authorship |
| ML-01 | Unsupervised anomaly detection | Isolation Forest, LOF, autoencoders on engineered features | Unknown patterns |

### Integrity and Audit-Trail Tests

#### Unbalanced Entries (INT-01)

```sql
SELECT je_id,
       SUM(debit)  AS total_debit,
       SUM(credit) AS total_credit,
       SUM(debit) - SUM(credit) AS imbalance
FROM gl_lines
GROUP BY je_id
HAVING ROUND(SUM(debit) - SUM(credit), 2) <> 0;
```

**Output**



```
je_id  | total_debit | total_credit | imbalance
700106 | 5200.00     | 5020.00      | 180.00
```

Modern systems normally reject unbalanced postings, so an imbalance points to an extraction error, a data conversion issue, or direct manipulation of the tables. Resolve it before relying on any other test.

#### Numbering Gaps and Duplicates (INT-03)

A gap test compares each number with its successor in the sorted series, and a difference greater than 1 marks missing numbers. Partition by whatever defines an independent series, otherwise range boundaries create false gaps.

```sql
WITH ordered AS (
  SELECT company_code, fiscal_year, je_no,
         LEAD(je_no) OVER (PARTITION BY company_code, fiscal_year ORDER BY je_no) AS next_no
  FROM je_register
)
SELECT company_code, fiscal_year,
       je_no + 1 AS gap_start, next_no - 1 AS gap_end,
       next_no - je_no - 1 AS gap_size
FROM ordered
WHERE next_no - je_no > 1;
```

Legitimate causes include number-range buffering, rolled-back transactions, and deliberately unassigned ranges, because many databases do not guarantee gapless sequences. A gap in the ledger that matches an entry present in a backup or in the audit log is a stronger exception.

#### Ledger Rows Without an Audit Trail (INT-05)

Entries that exist in ledger tables but have no corresponding record in the application's document or change log may have been inserted or altered directly in the database. Compare the two sources by document key and review the database administrators' access to production tables and any scripts executed against them.

### User and Access Tests

#### User Profiling (USR-01 and USR-06)

```sql
SELECT h.user_id,
       COUNT(DISTINCT h.je_id) AS manual_entries,
       SUM(l.debit)            AS total_debits
FROM gl_headers h
JOIN gl_lines   l USING (je_id)
WHERE h.source = 'MANUAL'
GROUP BY h.user_id
ORDER BY total_debits DESC;
```

**Output**



```
user_id | manual_entries | total_debits
U045    | 3              | 880000.00
U012    | 2              | 23650.75
```

User U045 accounts for roughly 97% of manual-entry value in the sample and every one of its entries is later flagged on other tests. In a real population, compare against the user's role and the user's own history, because a controller legitimately posts large manual entries and an accounts-payable clerk does not.

**Concentration test.** To judge whether one user's share of period-end manual entries is unusual, compare it with the population share using a one-sample proportion test:

$$z=\frac{\hat{p}-p_0}{\sqrt{p_0(1-p_0)/n}}$$

Here $\hat{p}$ is the user's observed share, $p_0$ is the population (or peer-group) share, and $n$ is the user's number of manual entries. Suppose 33 of a user's 60 manual entries fall in the last two days of the period ($\hat{p}=0.55$) while the population share is $p_0=0.22$:

$$z=\frac{0.55-0.22}{\sqrt{0.22\times0.78/60}}\approx 6.17$$

Treat $p_0$ as a peer or historical baseline and not as a uniform calendar share, because period-end clustering is normal in aggregate. The normal approximation is reasonable when $np_0\ge 10$ and $n(1-p_0)\ge 10$.

#### Terminated Users and Generic IDs (USR-02)

```sql
SELECT h.je_id, h.user_id, h.entered_at, t.termination_date
FROM gl_headers h
JOIN hr_terminations t ON t.user_id = h.user_id
WHERE h.entered_at::date > t.termination_date;
```

Also search for shared or default identifiers (for example `ADMIN`, `TEMP`, `BATCH`, `TEST`) that post manual entries.

#### Segregation of Duties (USR-03)

```sql
SELECT je_id, created_by, approved_by, entry_amount
FROM je_approval_log
WHERE entry_amount >= 25000          -- illustrative approval threshold
  AND (approved_by IS NULL OR approved_by = created_by);
```

Where the system supports self-approval or has an override path, review the configuration and the privileged users, and not only the data.

### Timing Tests

#### Entry Date, Weekend, After-Hours, and Post-Close Tests (TIM-01 to TIM-05)

```sql
SELECT h.je_id, h.post_date, h.entered_at,
       h.entered_at::date - h.post_date                       AS lag_days,
       EXTRACT(ISODOW FROM h.entered_at) IN (6, 7)           AS weekend,
       (EXTRACT(HOUR FROM h.entered_at) < 6
        OR EXTRACT(HOUR FROM h.entered_at) >= 20)            AS after_hours,
       h.entered_at > p.soft_close_at                         AS entered_after_close
FROM gl_headers h
JOIN period_calendar p
  ON h.post_date BETWEEN p.start_date AND p.end_date
ORDER BY h.je_id;
```

**Output**



```
je_id  | post_date  | entered_at       | lag_days | weekend | after_hours | entered_after_close
700101 | 2026-03-31 | 2026-03-31 23:47 | 0        | f       | t           | f
700102 | 2026-03-12 | 2026-03-12 10:12 | 0        | f       | f           | f
700103 | 2026-03-31 | 2026-04-04 09:20 | 4        | t       | f           | t
700104 | 2026-03-31 | 2026-03-31 16:05 | 0        | f       | f           | f
700105 | 2026-03-30 | 2026-03-30 14:30 | 0        | f       | f           | f
700106 | 2026-03-20 | 2026-03-20 15:41 | 0        | f       | f           | f
```

Entry 700103 was entered on a Saturday, two days after the soft close, and dated 31 March. That combination (posting into a closed period after the fact) is a standard cutoff-manipulation indicator. Entry 700101 was made at 23:47 on the final day of the period.

(svg_diagram) The timeline below shows the two flagged entries against the close calendar.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="sans-serif">
<title>Period-End Timeline of Unusual Postings (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222222">Period-End Timeline of Unusual Postings (svg_diagram)</text>
<text x="20" y="48" font-size="12" fill="#555555">March 2026 close: entry timestamps plotted against the posting-date assignment</text>
<rect x="60" y="70" width="200" height="140" fill="#fff4d6" />
<rect x="460" y="70" width="300" height="140" fill="#fde0e0" />
<line x1="60" y1="150" x2="760" y2="150" stroke="#555555" stroke-width="2" />
<line x1="60" y1="144" x2="60" y2="156" stroke="#555555" />
<line x1="160" y1="144" x2="160" y2="156" stroke="#555555" />
<line x1="260" y1="144" x2="260" y2="156" stroke="#555555" />
<line x1="360" y1="144" x2="360" y2="156" stroke="#555555" />
<line x1="460" y1="144" x2="460" y2="156" stroke="#555555" />
<line x1="560" y1="144" x2="560" y2="156" stroke="#555555" />
<line x1="660" y1="144" x2="660" y2="156" stroke="#555555" />
<line x1="760" y1="144" x2="760" y2="156" stroke="#555555" />
<text x="110" y="172" font-size="11" text-anchor="middle" fill="#222222">Mon 30 Mar</text>
<text x="210" y="172" font-size="11" text-anchor="middle" fill="#222222">Tue 31 Mar</text>
<text x="310" y="172" font-size="11" text-anchor="middle" fill="#222222">Wed 1 Apr</text>
<text x="410" y="172" font-size="11" text-anchor="middle" fill="#222222">Thu 2 Apr</text>
<text x="510" y="172" font-size="11" text-anchor="middle" fill="#222222">Fri 3 Apr</text>
<text x="610" y="172" font-size="11" text-anchor="middle" fill="#222222">Sat 4 Apr</text>
<text x="710" y="172" font-size="11" text-anchor="middle" fill="#222222">Sun 5 Apr</text>
<line x1="460" y1="70" x2="460" y2="210" stroke="#c62828" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="120" cy="150" r="6" fill="#e0a100" stroke="#7a5a00" />
<text x="120" y="128" font-size="11" text-anchor="middle" fill="#222222">JE 700105 (14:30)</text>
<circle cx="259" cy="150" r="6" fill="#e0a100" stroke="#7a5a00" />
<text x="259" y="196" font-size="11" text-anchor="middle" fill="#222222">JE 700101 (23:47)</text>
<circle cx="599" cy="150" r="6" fill="#c62828" stroke="#7f1d1d" />
<text x="599" y="196" font-size="11" text-anchor="middle" fill="#222222">JE 700103 entered Sat 09:20</text>
<circle cx="215" cy="150" r="6" fill="#ffffff" stroke="#c62828" stroke-width="2" />
<path d="M 599,142 C 560,80 260,80 220,142" fill="none" stroke="#c62828" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#jearrow)" />
<text x="410" y="86" font-size="11" text-anchor="middle" fill="#c62828">Posting date set to 31 Mar (4 days earlier than entry)</text>
<text x="460" y="228" font-size="11" text-anchor="middle" fill="#c62828">Soft close: Thu 2 Apr 23:59</text>
<text x="640" y="228" font-size="11" text-anchor="middle" fill="#c62828">Period closed to routine posting</text>
<rect x="20" y="276" width="14" height="14" fill="#fff4d6" stroke="#7a5a00" />
<text x="40" y="288" font-size="12" fill="#222222">Period-end window (last two days)</text>
<rect x="260" y="276" width="14" height="14" fill="#fde0e0" stroke="#c62828" />
<text x="280" y="288" font-size="12" fill="#222222">After soft close</text>
<circle cx="420" cy="283" r="6" fill="#ffffff" stroke="#c62828" stroke-width="2" />
<text x="434" y="288" font-size="12" fill="#222222">Assigned posting date</text>
</svg>

#### Statistical Period-End Analysis (TIM-03)

Period-end posting is normal for accruals, depreciation, and allocations, so the test must focus on the characteristics of the manual, unusual, and non-recurring entries. Compare each user's and each account's period-end share to a baseline from prior periods and from peers, and treat a change in the pattern as more informative than the presence of period-end activity.

#### Reversal Patterns (TIM-06)

Window dressing often appears as an entry posted at period end and reversed shortly after the next period begins. The test looks for lines that mirror an earlier line.

```sql
SELECT a.je_id AS original_je, b.je_id AS reversing_je, a.account,
       a.debit, a.credit,
       ha.post_date AS original_date, hb.post_date AS reversing_date
FROM gl_lines a
JOIN gl_headers ha ON ha.je_id = a.je_id
JOIN gl_lines b
  ON  b.account = a.account
  AND b.debit   = a.credit
  AND b.credit  = a.debit
  AND b.je_id  <> a.je_id
JOIN gl_headers hb ON hb.je_id = b.je_id
WHERE (a.debit + a.credit) >= 10000
  AND ha.post_date BETWEEN DATE '2026-03-29' AND DATE '2026-03-31'
  AND hb.post_date BETWEEN DATE '2026-04-01' AND DATE '2026-04-15';
```

Exclude entries designated as auto-reversing accruals (a legitimate and common design), and focus on manual originals reversed manually, particularly where the reversal is not itself accompanied by an equivalent real transaction.

### Source, Account, and Combination Tests

#### Manual Entries to Controlled Accounts (SRC-01)

Accounts such as receivables, payables, inventory, and fixed assets are normally updated by subledgers. A manual entry to such an account can create a difference between the ledger and its subledger. Identify manual-source entries posting to accounts flagged as subledger-controlled in the account master, then reconcile those accounts to their subledgers.

#### Rare Account Pairs (ACC-01)

Count how often each debit and credit account pair appears across the full history, and flag pairs with very low frequency.

```sql
WITH pairs AS (
  SELECT d.account AS debit_acct, c.account AS credit_acct, COUNT(*) AS n
  FROM gl_lines d
  JOIN gl_lines c
    ON c.je_id = d.je_id AND d.debit > 0 AND c.credit > 0
  GROUP BY d.account, c.account
)
SELECT debit_acct, credit_acct, n,
       ROUND(100.0 * n / SUM(n) OVER (), 4) AS pct
FROM pairs
WHERE n <= 5
ORDER BY n;
```

**Output** (illustrative, against a hypothetical full-year population of several hundred thousand entries)



```
debit_acct | credit_acct | n | pct
1500       | 6200        | 3 | 0.0007
2400       | 6500        | 4 | 0.0010
```

Pairing every debit line with every credit line is a simplification that is exact for two-line entries and creates cross-combinations for allocations and other multi-line entries. For multi-line entries, restrict to entries with one debit and one credit line, or use allocation-aware logic.

The rare pairs shown are meaningful: a debit to construction in progress against a credit to repairs and maintenance is the pattern of reclassifying operating expense into an asset, and a debit to a warranty reserve against a credit to warranty expense is the pattern of a reserve release.

#### Sensitive and Seldom-Used Accounts (ACC-02, ACC-03)

Maintain an account-attribute table that flags: revenue, estimates and reserves, capitalized cost accounts, related-party and intercompany accounts, suspense and clearing accounts, "other" and "miscellaneous" accounts, and accounts with very few annual postings. Manual entries touching these accounts receive higher weight.

### Amount Tests

#### Round Amounts (AMT-01)

```sql
SELECT h.je_id, h.user_id, SUM(l.debit) AS entry_amount
FROM gl_headers h
JOIN gl_lines   l USING (je_id)
GROUP BY h.je_id, h.user_id
HAVING SUM(l.debit) >= 10000
   AND MOD(SUM(l.debit), 1000) = 0
ORDER BY entry_amount DESC;
```

**Output**



```
je_id  | user_id | entry_amount
700103 | U045    | 480000.00
700101 | U045    | 250000.00
700105 | U045    | 150000.00
```

Round amounts are natural for budgets, loan principal, and negotiated settlements, but ordinary operating entries rarely land on a round thousand. Three round entries by one user, all manual, is the type of concentration worth reviewing. Also test the last two digits of amounts recorded to the cent: each pair `00` to `99` should appear roughly 1% of the time, so a spike at `00` indicates estimates or invented figures.

#### Threshold Proximity (AMT-02)

Entries clustered just beneath an approval or review limit $L$ suggest avoidance of the control. Compare the count in the band $[0.95L, L)$ with the count in the band immediately below, and with the count just above $L$.

```sql
SELECT created_by, COUNT(*) AS near_limit_count
FROM je_approval_log
WHERE entry_amount >= 0.95 * 25000 AND entry_amount < 25000   -- illustrative limit
GROUP BY created_by
ORDER BY near_limit_count DESC;
```

#### Benford's Law on Journal Entry Amounts (AMT-04)

Benford's Law gives the expected frequency of the leading digit $d$ in many naturally occurring financial populations that span several orders of magnitude:

$$P(d)=\log_{10}\left(1+\frac{1}{d}\right)$$

The first-two-digits version uses $P(ab)=\log_{10}\left(1+\frac{1}{10a+b}\right)$ for $10\le 10a+b\le 99$, and is more sensitive to amounts clustered just under thresholds. Overall conformity is commonly summarized by the mean absolute deviation across $K$ digit bins ($K=9$ for first digit, $K=90$ for first two digits):

$$\text{MAD}=\frac{1}{K}\sum_{k=1}^{K}\left|AP_k-EP_k\right|$$

Here $AP_k$ is the actual proportion and $EP_k$ the expected proportion. Nigrini's commonly cited first-digit guidelines are: up to 0.006 close conformity, 0.006 to 0.012 acceptable, 0.012 to 0.015 marginal, above 0.015 nonconformity. For first-two digits the corresponding cutoffs are about 0.0012, 0.0018, and 0.0022. Chi-square tests become over-sensitive on very large populations, which is why MAD is generally preferred as the overall measure, with a per-digit z-statistic for drill-down:

$$z=\frac{\left|AP-EP\right|-\frac{1}{2n}}{\sqrt{\frac{EP(1-EP)}{n}}}$$

```python
import numpy as np
import pandas as pd

def benford_first_digit(amounts: pd.Series):
    x = amounts[amounts > 0].astype(float)
    first = (x / 10 ** np.floor(np.log10(x))).astype(int)        # leading digit 1-9
    actual = first.value_counts(normalize=True).reindex(range(1, 10), fill_value=0.0)
    expected = pd.Series({d: np.log10(1 + 1 / d) for d in range(1, 10)})
    table = pd.DataFrame({"actual": actual, "expected": expected})
    table["abs_diff"] = (table["actual"] - table["expected"]).abs()
    return table, table["abs_diff"].mean(), len(first)
```

**Output** (illustrative, for a hypothetical population of manual-entry line amounts in which many entries sit just under a 50,000 approval limit)

| Digit | Expected | Actual | Absolute difference |
| --- | --- | --- | --- |
| 1 | 0.301 | 0.262 | 0.039 |
| 2 | 0.176 | 0.151 | 0.025 |
| 3 | 0.125 | 0.109 | 0.016 |
| 4 | 0.097 | 0.190 | 0.093 |
| 5 | 0.079 | 0.070 | 0.009 |
| 6 | 0.067 | 0.062 | 0.005 |
| 7 | 0.058 | 0.056 | 0.002 |
| 8 | 0.051 | 0.054 | 0.003 |
| 9 | 0.046 | 0.046 | 0.000 |

The mean absolute deviation is $\frac{0.192}{9}\approx 0.0213$, above the 0.015 nonconformity line, and the over-representation of digit 4 directs attention to amounts between 40,000 and 49,999. A drill-down on those entries (by user, account, and date) is the follow-up.

**Benford applicability cautions**

- Do not apply it to assigned or capped numbers, populations with enforced minimums or maximums, or small populations.
- Journal entry populations contain large volumes of recurring, formula-driven, and interface-generated amounts that distort the digit pattern, so segment by source and test manual entries separately.
- Nonconformity directs where to look and does not establish error or fraud.

#### Robust Outliers Within Peer Groups (AMT-05)

A value can be normal across the ledger and extreme for its account, user, or month. Compute statistics within peer groups, apply a log transformation to skewed amounts, and prefer robust measures. The modified z-score uses the median $\tilde{x}$ and the median absolute deviation (MAD):

$$M_i=\frac{0.6745\,(x_i-\tilde{x})}{\text{MAD}},\qquad \text{MAD}=\text{median}\left(|x_i-\tilde{x}|\right)$$

A common cutoff is $|M_i|>3.5$. The classical z-score $z_i=\frac{x_i-\bar{x}}{s}$ is unreliable here because outliers inflate $\bar{x}$ and $s$ (masking), and in a sample of size $n$ the largest attainable $|z|$ is $\frac{n-1}{\sqrt{n}}$, which is about 2.85 for $n=10$. Tukey fences ($Q_1-1.5\,\text{IQR}$ and $Q_3+1.5\,\text{IQR}$) are an alternative that is also robust.

### Description and Text Tests

Journal entry text is often the best available statement of business purpose.

| Test | Logic | Interpretation |
| --- | --- | --- |
| Blank or very short | Null, or length below a small threshold | Entry lacks explanation |
| Keyword hits | Terms such as `adj`, `adjustment`, `plug`, `reclass`, `true-up`, `per CFO`, `as directed`, `misc`, `correction`, `override` | Management-directed or unsupported entries |
| Names and initials | Executive names or initials in text | Possible directed entries |
| Language and format anomalies | Text in an unexpected language, all-caps, or format differing from the user's norm | Unusual authorship |
| Duplicate text | Identical descriptions across unrelated entries or accounts | Template-driven or copy-pasted entries |

```sql
SELECT je_id, user_id, description
FROM gl_headers
WHERE description IS NULL
   OR LENGTH(TRIM(description)) < 6
   OR description ~* '\m(adj|plug|reclass|true[- ]?up|misc|per cfo|as directed)\M';
```

**Output**



```
je_id  | user_id | description
700101 | U045    | adj
700103 | U045    | reclass per CFO
```

Maintain the keyword list in a version-controlled table and review it periodically. Keyword lists are also easy to evade once their content is known, so they work best as one signal among several. Regular-expression syntax varies by database.

### Machine-Learning Anomaly Detection (ML-01)

Unsupervised methods complement rules by scoring combinations of features that no rule anticipated.

**Feature engineering** typically includes: log of entry amount, number of lines, number of distinct accounts, hour of day, day of week, entry-to-posting lag, round-amount indicators, source, user's historical entry count, account rarity score, and text-derived features.

**Methods**

- **Isolation Forest** isolates records by random splits, so anomalies need fewer splits. Its score is $s(x,n)=2^{-E[h(x)]/c(n)}$, where $h(x)$ is the path length, $c(n)=2H(n-1)-\frac{2(n-1)}{n}$ normalizes by sample size, and $H$ is the harmonic number.
- **Local Outlier Factor** compares a point's local density to its neighbors' density.
- **Autoencoders** learn to reconstruct typical entries, and entries with high reconstruction error are anomalous. Academic work (for example, by Schreyer and colleagues) applies this to ERP journal entry data.

```python
from sklearn.ensemble import IsolationForest

features = je[["log_amount", "n_lines", "hour", "lag_days", "is_weekend", "acct_rarity"]]
model = IsolationForest(n_estimators=300, contamination=0.01, random_state=42)
model.fit(features)
je["if_score"] = -model.score_samples(features)     # higher = more anomalous
je["if_flag"]  = model.predict(features) == -1
```

**Key Points**

- The `contamination` parameter sets how many records are flagged, so it should be driven by review capacity and not by an assumption about the true rate of fraud.
- Results depend on feature scaling, encoding, the random seed, and the data supplied, and so can change between runs and library versions.
- Scores must be explainable in business terms (which features drove the score), because a reviewer cannot clear or escalate an entry on "the model said so."
- Treat ML scores as one more weighted flag in the composite score and not as a replacement for rule-based tests.

### Integrated Risk Scoring and Prioritization

Independent flags accumulate evidence. For entry $e$ with binary flags $f_{ek}\in\{0,1\}$ and weights $w_k$:

$$R_e=\sum_{k}w_k f_{ek}$$

Weights should reflect each test's historical precision and the severity of the scenario it addresses. Where no outcome history exists, they are set by professional judgment and revisited [Inference].

| Flag | Weight | Notes |
| --- | --- | --- |
| Unbalanced entry | 5 | Integrity failure |
| Posted after close into a closed period | 3 | Cutoff and override indicator |
| Manual entry touching a sensitive account | 3 | Revenue, reserve, or capitalization accounts in this example |
| Round amount (at least 10,000, multiple of 1,000) | 2 |  |
| After-hours or weekend entry | 2 |  |
| Weak or keyword description | 2 |  |
| Manual source | 1 |  |
| Period-end posting (manual entries only) | 1 | Applied to manual entries because period-end posting is expected for automated ones |

```python
import numpy as np
import pandas as pd

hdr   = pd.read_csv("gl_headers.csv", parse_dates=["post_date", "entered_at"])
lines = pd.read_csv("gl_lines.csv")

agg = (lines.groupby("je_id")
            .agg(total_debit=("debit", "sum"), total_credit=("credit", "sum"))
            .reset_index())
je = hdr.merge(agg, on="je_id")
je["amount"] = je["total_debit"]

CLOSE      = pd.Timestamp("2026-04-02 23:59:59")   # soft close for March, from the period calendar
PERIOD_END = pd.Timestamp("2026-03-31")
SENSITIVE  = {4000, 2400, 1500}                    # revenue, warranty reserve, construction in progress

hour = je["entered_at"].dt.hour
dow  = je["entered_at"].dt.dayofweek
sens_je = set(lines.loc[lines["account"].isin(SENSITIVE), "je_id"])

je["is_manual"]  = je["source"].eq("MANUAL")
je["unbalanced"] = (je["total_debit"] - je["total_credit"]).abs().round(2) > 0
je["round_amt"]  = (je["amount"] >= 10_000) & (je["amount"] % 1_000 == 0)
je["off_hours"]  = (dow >= 5) | (hour < 6) | (hour >= 20)
je["post_close"] = (je["entered_at"] > CLOSE) & (je["post_date"] <= PERIOD_END)
je["period_end"] = je["is_manual"] & (je["post_date"] >= PERIOD_END - pd.Timedelta(days=1))
je["weak_desc"]  = (je["description"].str.len().lt(6)
| je["description"].str.contains(
                        r"\b(?:adj|plug|reclass|per cfo|true[- ]?up|misc)\b",
                        case=False, regex=True))
je["sensitive"]  = je["is_manual"] & je["je_id"].isin(sens_je)

W = {"is_manual": 1, "unbalanced": 5, "round_amt": 2, "off_hours": 2,
     "post_close": 3, "period_end": 1, "weak_desc": 2, "sensitive": 3}
LABEL = {"is_manual": "MANUAL", "unbalanced": "UNBAL", "round_amt": "ROUND",
         "off_hours": "OFFHRS", "post_close": "POSTCLOSE", "period_end": "PERIODEND",
         "weak_desc": "WEAKDESC", "sensitive": "SENSITIVE"}

je["score"] = sum(je[k].astype(int) * w for k, w in W.items())
je["flags"] = je.apply(lambda r: ",".join(LABEL[k] for k in W if r[k]), axis=1)

print(je.sort_values(["score", "amount"], ascending=False)
        [["je_id", "user_id", "amount", "score", "flags"]]
        .to_string(index=False))
```

**Output** (formatting approximate)



```
 je_id user_id    amount  score  flags
700103    U045 480000.00     14  MANUAL,ROUND,OFFHRS,POSTCLOSE,PERIODEND,WEAKDESC,SENSITIVE
700101    U045 250000.00     11  MANUAL,ROUND,OFFHRS,PERIODEND,WEAKDESC,SENSITIVE
700105    U045 150000.00      7  MANUAL,ROUND,PERIODEND,SENSITIVE
700106    U012   5200.00      6  MANUAL,UNBAL
700102    U012  18450.75      1  MANUAL
700104    U003   9320.40      0
```

Ranking by score and then by amount focuses review on the strongest evidence and the largest exposure. The three highest-scoring entries share one user, one period, and one manual channel, and they form the kind of cluster that warrants expanding the review to all entries by that user. The entry ranked fourth is flagged for an integrity problem that is more likely a data issue than manipulation.

Track each test's **precision** over time using confirmed and rejected exceptions:

$$\text{Precision}=\frac{TP}{TP+FP}$$

Tests with persistently low precision should have thresholds tightened or weights reduced, while tests that surface confirmed issues deserve higher weight.

### Selecting Entries and Performing Follow-Up

Analytics narrow the population, and the conclusion comes from corroboration.

1. **Define selection criteria**: all entries above a materiality-based cutoff, all entries above a risk-score cutoff, entries to sensitive accounts, and a random selection from the remainder to test the completeness of the criteria.
2. **Obtain support**: contracts, approvals, calculations, subledger detail, bank statements, and board or committee minutes, and not only the entry itself.
3. **Inquire** of the preparer, the approver, and others involved about the business purpose, and compare answers with the documents. Consider legal counsel's involvement before inquiries that could affect individuals.
4. **Evaluate business rationale** for significant unusual entries, including whether the explanation is consistent with the entity's operations and understanding of the business.
5. **Assess estimates for bias**: for reserve and estimate entries, compare direction and timing to targets, prior-period outcomes, and covenant or bonus thresholds.
6. **Expand scope** around confirmed issues: the same user, accounts, period, approver, and entry pattern.
7. **Evaluate effect**: misstatement, control deficiency, and indicators of fraud, and escalate according to policy.
8. **Document** the population definition, completeness reconciliation, test logic, parameters, exceptions, disposition of each exception, and who reviewed it.

**Example**

For entry 700103, an examiner would obtain the capitalization approval, the project or asset records, the underlying repair invoices, and the policy on capitalization thresholds. They would ask why a Saturday entry was dated into a closed period and who authorized reopening or bypassing the close.

### Limitations and Pitfalls

- **Data scope**: tests detect only what the data records. Fraud that is fully documented and entered through normal channels with proper approval may pass every test.
- **Timestamp semantics**: confirm whether timestamps are system-generated or editable, and which time zone and server clock they reflect. A weekend flag generated by a time-zone shift is a false positive.
- **Period-end normality**: month-end and year-end spikes are expected, so baseline comparisons are essential.
- **Legitimate causes**: recurring entries, auto-reversing accruals, consolidation and translation entries, system migration and conversion entries, and corrections after audit adjustments all produce unusual-looking entries.
- **Evasion**: perpetrators who know the tests can avoid them, so thresholds, keyword lists, and weights should be restricted to the investigative team and varied over time.
- **Population bias**: ML models trained on populations that already contain manipulation learn it as normal.
- **Behavior may vary**: window-function, date, and regular-expression behavior varies across database systems and versions, and library defaults vary across package versions. Validate each test on a small known dataset (such as the sample above) before running it on the full population.
- **Privacy and access**: user and payroll-related data may be personal data, so limit access and document the lawful basis for the analysis.

**Conclusion**

Journal entry analytics converts the standards' list of fraudulent-entry characteristics into reproducible tests across who posted, when, to which accounts, in what amounts, and with what explanation. Rule-based tests, Benford and robust-outlier statistics, and unsupervised models each cover different blind spots, and a composite score combines their evidence into a manageable review queue. The reliability of the work depends on proven data completeness, hypothesis-driven test design, calibration against outcomes, and disciplined follow-up that distinguishes unusual from improper.

**Related Topics**

- Benford's Law and digital analysis (first-two, last-two, and second-digit tests)
- Duplicate, gap, sequence, and outlier testing fundamentals
- Management override of controls and fraud risk assessment
- Revenue recognition fraud analytics and cutoff testing
- Reserve, estimate, and accrual bias analysis
- Segregation of duties and access-rights analytics
- Text analytics and natural language processing for entry descriptions
- Machine-learning anomaly detection (Isolation Forest, autoencoders) and explainability
- Continuous controls monitoring and automated exception workflows
- Evidence preservation, chain of custody, and working-paper documentation
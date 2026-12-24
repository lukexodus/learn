## Duplicate, Gap, Sequence, and Outlier Testing


### Introduction and Purpose

Forensic data analytics applies computational tests to entire populations of transactions, rather than samples, to surface records that indicate error, fraud, or control failure. Duplicate, gap, sequence, and outlier tests are the core "integrity and pattern" tests. They need little statistical machinery, but they find a large share of real-world schemes: double payments, fictitious vendors, deleted or backdated records, threshold avoidance, and inflated claims.

| Test family | Core question | Typical populations | Typical findings |
| --- | --- | --- | --- |
| Duplicate | Does the same, or nearly the same, record, payee, or identifier appear more than once? | AP invoices, payments, expense claims, payroll, vendor and employee master files | Double payments, fictitious vendors, ghost employees |
| Gap | Are expected items missing from a series that should be continuous? | Check numbers, invoice, PO, and journal entry numbers, daily activity | Deleted or suppressed records, unrecorded sales, voided-check abuse |
| Sequence | Do items occur in the order, rhythm, or numbering pattern the process requires? | Document numbers versus dates, PO versus invoice dates, vendor invoice numbers | Backdating, after-the-fact POs, shell vendors, process bypass |
| Outlier | Is a value, ratio, or combination unusual relative to its peers or history? | Amounts, quantities, account pairs, time series | Inflated claims, threshold avoidance, manipulated entries, estimates posted as fact |

**Key Points**

- These tests produce exceptions, not conclusions. An exception is a lead that needs corroboration with source documents and inquiry.
- Each test should trace back to a specific hypothesis about how error or fraud would appear in the data (for example, "a fictitious vendor would share a bank account with an employee").
- Completeness and integrity of the data extract must be proven before any test result is trusted.
- The tests are most effective in combination, because a record flagged by several independent tests is far more likely to be meaningful than one flagged once.

### Professional Context and Standards

Auditing and fraud-examination standards expect fraud-responsive procedures that go beyond sampling.

- **PCAOB AS 2401, AICPA AU-C 240, and ISA 240** require procedures that address management override of controls, including testing of journal entries and other adjustments. The characteristics they describe (unusual accounts, round amounts, entries by unexpected users, posting at period end) map directly onto the outlier and sequence tests below.
- **ACFE fraud-scheme taxonomy** (corruption, asset misappropriation, financial statement fraud) provides the scheme library from which test hypotheses are drawn.
- **Evidence handling** expectations require that extracts be documented, queries reproducible, and results preserved so they can withstand challenge.

Specific paragraph requirements and applicability vary by jurisdiction and engagement type, so confirm against the current standard text for your engagement.

### Data Readiness Before Testing

A test is only as reliable as the population it runs on. A "gap" that is really an extraction error, or a "duplicate" created by a join fan-out, wastes investigative effort and damages credibility.

**Completeness and integrity checks**

1. Obtain independent control totals from the source system or general ledger: record counts, sum of amounts, and date ranges.
2. Reconcile the extract to those totals and to the trial balance where relevant.
3. Record a cryptographic hash of the received file (for example, SHA-256) and keep the original read-only.
4. Profile fields: null rates, data types, value ranges, and distinct counts.
5. Preserve original values next to normalized values so findings can be traced.

```sql
-- PostgreSQL syntax; dialect differs across database systems
SELECT COUNT(*)                         AS record_count,
       SUM(amount)                      AS amount_total,
       SUM(ABS(amount))                 AS absolute_total,
       MIN(invoice_date)                AS first_date,
       MAX(invoice_date)                AS last_date,
       COUNT(*) FILTER (WHERE invoice_no IS NULL OR amount IS NULL) AS null_key_fields
FROM ap_payments;
```

**Normalization rules**

- Trim whitespace, standardize case, and strip punctuation from identifiers and names.
- Decide explicitly how to treat leading zeros (`00123` versus `123`), and apply the rule consistently.
- Convert dates to one format and time zone.
- Separate credit memos and reversals (negative amounts) from invoices so they do not masquerade as duplicates.
- Standardize legal suffixes in names (`LLC`, `L.L.C.`, `Limited`) before name matching.

### Test Design Framework

Every test follows the same lifecycle: hypothesis, data, test, exception, triage, corroboration, documentation.

```mermaid
flowchart TD
    A[Define fraud and error hypotheses] --> B[Map each hypothesis to a test family]
    B --> C[Acquire data and prove completeness]
    C --> D[Profile and normalize fields]
    D --> E{Select test family}
    E --> F[Duplicate tests]
    E --> G[Gap tests]
    E --> H[Sequence tests]
    E --> I[Outlier tests]
    F --> J[Consolidate exceptions]
    G --> J
    H --> J
    I --> J
    J --> K[Score and rank exceptions]
    K --> L[Triage against source documents]
    L --> M{Explained by legitimate cause?}
    M -- Yes --> N[Document rationale and close]
    M -- No --> O[Escalate and expand scope]
    O --> B
```

### Duplicate Testing

#### Objectives and Scenarios

Duplicate testing looks for repeated values in fields that should be unique, or combinations of fields that should rarely repeat. It addresses:

- **Accidental duplicate payments** from double keying, resubmitted invoices, or system migrations.
- **Intentional duplicate billing** by vendors or insiders, such as resubmitting an invoice under a slightly altered number.
- **Fictitious vendors and ghost employees**, where the same bank account, address, phone number, or tax ID appears under multiple master records.
- **Conflict of interest**, where a vendor's bank account or address matches an employee's.

#### Matching Hierarchy

Run tests from strictest to loosest, since each level trades precision for coverage.

| Level | Match keys | Detects | Typical false positives |
| --- | --- | --- | --- |
| 1. Exact | vendor + invoice no. + amount | Double entry, resubmitted invoices | EDI retransmissions that were correctly voided |
| 2. Same invoice no., different amount | vendor + invoice no. | Altered invoices, split payments | Partial payments, progress billing |
| 3. Same amount, different invoice no. | vendor + amount (+ date window) | Resubmission under a new number | Recurring fixed charges (rent, subscriptions) |
| 4. Fuzzy invoice no. | vendor + amount + edit distance up to $k$ | Transpositions, typos, suffixes such as `-A` or `-R` | Legitimate consecutive invoice numbers |
| 5. Cross-vendor | invoice no. + amount + date across vendors | Duplicate vendor master records | Generic invoice numbers such as `1001` |
| 6. Master data | bank account, tax ID, address, phone, email | Fictitious vendors, ghost employees, employee-vendor conflicts | Shared-service addresses, payment processors, factoring arrangements |
| 7. Cross-system or cross-period | Any of the above across entities, ERP instances, or fiscal years | Duplicate payments after migration or across subsidiaries | Intercompany recharges |

Forensic analytics literature (notably Nigrini's work) also describes "same-same-different" style tests, which hold some fields constant and require others to differ (for example, same vendor and same amount but a different invoice number). Levels 2 to 4 above are instances of this idea.

#### Sample Data

The following extract of `ap_payments` (amounts in USD) is used in the examples for duplicate testing and integrated scoring.

| payment_id | vendor_id | invoice_no | invoice_date | amount | pay_date |
| --- | --- | --- | --- | --- | --- |
| 5001 | V102 | INV-4471 | 2026-03-02 | 12450.00 | 2026-04-01 |
| 5002 | V102 | INV-4471 | 2026-03-02 | 12450.00 | 2026-04-15 |
| 5003 | V207 | 88213 | 2026-03-05 | 9980.00 | 2026-04-04 |
| 5004 | V207 | 88231 | 2026-03-05 | 9980.00 | 2026-04-18 |
| 5005 | V315 | A-9001 | 2026-03-10 | 4200.00 | 2026-04-09 |
| 5006 | V318 | A-9001 | 2026-03-10 | 4200.00 | 2026-04-09 |
| 5007 | V410 | 2210 | 2026-03-12 | 49900.00 | 2026-04-11 |
| 5008 | V410 | 2211 | 2026-03-19 | 49900.00 | 2026-04-18 |

#### Exact Duplicates

**Example**

```sql
SELECT vendor_id,
       invoice_no,
       amount,
       COUNT(*)                                  AS n,
       ARRAY_AGG(payment_id ORDER BY payment_id) AS payment_ids,
       SUM(amount)                               AS total_paid,
       SUM(amount) - amount                      AS potential_overpayment
FROM ap_payments
GROUP BY vendor_id, invoice_no, amount
HAVING COUNT(*) > 1;
```

**Output**



```
vendor_id | invoice_no | amount   | n | payment_ids  | total_paid | potential_overpayment
V102      | INV-4471   | 12450.00 | 2 | {5001,5002}  | 24900.00   | 12450.00
```

Payments 5001 and 5002 pay the same invoice twice, 14 days apart, leaving 12,450.00 potentially recoverable.

#### Near Duplicates and Fuzzy Matching

Same vendor, same amount, different invoice number is the classic pattern for resubmission under an altered number.

```sql
-- Requires the fuzzystrmatch extension for levenshtein() in PostgreSQL
SELECT a.payment_id AS pay_a, b.payment_id AS pay_b,
       a.vendor_id, a.invoice_no AS inv_a, b.invoice_no AS inv_b,
       a.amount,
       levenshtein(a.invoice_no, b.invoice_no) AS lev_dist
FROM ap_payments a
JOIN ap_payments b
  ON  a.vendor_id  = b.vendor_id
  AND a.amount     = b.amount
  AND a.payment_id < b.payment_id
  AND a.invoice_no <> b.invoice_no
  AND ABS(a.invoice_date - b.invoice_date) <= 30
ORDER BY a.vendor_id;
```

**Output**



```
pay_a | pay_b | vendor_id | inv_a | inv_b | amount   | lev_dist
5003  | 5004  | V207      | 88213 | 88231 | 9980.00  | 2
5007  | 5008  | V410      | 2210  | 2211  | 49900.00 | 1
```

The pair 5003/5004 is a probable transposition error (`13` versus `31`) with identical amount and invoice date. The pair 5007/5008 has consecutive invoice numbers a week apart and an amount just under a round approval limit. That could be legitimate recurring billing or a split of a larger obligation, so it needs document review.

**Edit-distance measures**

The Levenshtein distance counts the minimum insertions, deletions, and substitutions needed to turn string $a$ into string $b$:

$$d_{a,b}(i,j)=\min\begin{cases}d_{a,b}(i-1,j)+1\\d_{a,b}(i,j-1)+1\\d_{a,b}(i-1,j-1)+\mathbb{1}[a_i\neq b_j]\end{cases}$$

A normalized similarity score lets one threshold work across strings of different lengths:

$$\text{sim}(a,b)=1-\frac{d(a,b)}{\max(|a|,|b|)}$$

For `INV-4471` and `INV-4417`, plain Levenshtein distance is 2 (two substitutions), so $\text{sim}=1-\frac{2}{8}=0.75$. The Damerau-Levenshtein and optimal-string-alignment variants treat an adjacent transposition as one edit, giving distance 1 and $\text{sim}=0.875$. Transposition errors are common in manual keying, so the variants that count them as one edit often suit invoice numbers better.

For names and addresses, the Jaro-Winkler similarity rewards a shared prefix:

$$JW=J+\ell p(1-J)$$

Here $J$ is the Jaro similarity, $\ell$ is the common prefix length (capped at 4), and $p$ is a scaling factor (commonly 0.1).

**Blocking for scale.** Comparing every record to every other is $O(n^2)$. Restrict comparisons to records that share a blocking key (vendor, amount bucket, or first characters of a normalized name) to keep run time manageable.

```python
import re
import pandas as pd
from rapidfuzz.distance import OSA, JaroWinkler  # API may vary by library version

def norm_name(s: str) -> str:
    s = re.sub(r"[^\w\s]", "", s.upper())
    s = re.sub(r"\b(LLC|INC|LTD|LIMITED|CORP|CO)\b", "", s)
    return re.sub(r"\s+", " ", s).strip()

print(norm_name("Acme Consulting L.L.C."))   # ACME CONSULTING
print(OSA.distance("INV-4471", "INV-4417"))  # 1 (adjacent transposition counts as one edit)
print(round(JaroWinkler.normalized_similarity(norm_name("Acme Consulting LLC"),
                                              norm_name("ACME Consulting")), 2))
```

#### Cross-Vendor and Master-Data Duplicates

The pair 5005/5006 shows an identical invoice number, amount, and date under two vendor IDs.

```sql
SELECT invoice_no, amount, invoice_date,
       COUNT(DISTINCT vendor_id)            AS vendor_count,
       ARRAY_AGG(DISTINCT vendor_id)        AS vendor_ids
FROM ap_payments
GROUP BY invoice_no, amount, invoice_date
HAVING COUNT(DISTINCT vendor_id) > 1;
```

**Output**



```
invoice_no | amount  | invoice_date | vendor_count | vendor_ids
A-9001     | 4200.00 | 2026-03-10   | 2            | {V315,V318}
```

A follow-up master-data test checks whether those vendors share identifying attributes:

```sql
SELECT bank_account_hash, COUNT(DISTINCT vendor_id) AS vendor_count,
       ARRAY_AGG(DISTINCT vendor_id) AS vendor_ids
FROM vendor_master
GROUP BY bank_account_hash
HAVING COUNT(DISTINCT vendor_id) > 1;
```



```
bank_account_hash | vendor_count | vendor_ids
a91f03c7          | 2            | {V315,V318}
```

A shared bank account across two vendor IDs, combined with identical invoices paid the same day, strongly suggests a duplicate master record that allows one invoice to be paid twice. Related master-data tests include:

- Vendor bank account, address, phone, or email equal to an employee's record.
- Multiple employees sharing one bank account or tax ID in payroll.
- Vendor address that is a post office box or residential address.
- Vendors created and paid within a very short time.

#### Legitimate Causes to Rule Out

- Recurring fixed payments (rent, leases, subscription fees).
- Partial payments or installments against one invoice number.
- Credit memos and rebills after a corrected invoice.
- Intercompany charges that are intentionally identical.
- Payment-run retries where the first payment was returned or voided.

**Key Points**

- Always report both the count of duplicate groups and the potential overpayment value, since value drives prioritization.
- Test duplicates across the full history, not just the current period, because resubmissions often arrive months later.
- Exclude voided and reversed items explicitly rather than leaving them to confuse results.

### Gap Testing

#### Objectives

Gap testing identifies missing items in a series that should be complete. In forensic work a missing item can mean a deleted record, an unrecorded transaction, or a concealed document. Typical series:

- Check or payment numbers.
- Sales invoice, shipping document, receiving report, and purchase order numbers.
- Journal entry numbers.
- Daily or periodic activity (a business day with no postings).
- Approval or audit-log event IDs.

#### Detecting Numeric Gaps

The `LEAD` window function compares each number with its successor in sorted order. A difference greater than 1 marks a gap.

**Example**

```sql
WITH ordered AS (
  SELECT check_no,
         LEAD(check_no) OVER (ORDER BY check_no) AS next_no
  FROM check_register
  WHERE bank_account = 'OPERATING'
)
SELECT check_no + 1            AS gap_start,
       next_no - 1             AS gap_end,
       next_no - check_no - 1  AS gap_size
FROM ordered
WHERE next_no - check_no > 1;
```

For a register containing checks 100231 to 100233, 100236 to 100238, and 100241 to 100245:

**Output**



```
gap_start | gap_end | gap_size
100234    | 100235  | 2
100239    | 100240  | 2
```

(svg_diagram) The illustration below shows these gaps and a related sequence violation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="sans-serif">
<title>Gap and Sequence Detection (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222222">Gap and Sequence Detection (svg_diagram)</text>
<text x="20" y="48" font-size="12" fill="#555555">Check register 100231 to 100245 (labels show last three digits)</text>
<rect x="20" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="43" y="87" font-size="13" text-anchor="middle" fill="#222222">231</text>
<rect x="70" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="93" y="87" font-size="13" text-anchor="middle" fill="#222222">232</text>
<rect x="120" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="143" y="87" font-size="13" text-anchor="middle" fill="#222222">233</text>
<rect x="170" y="62" width="46" height="40" fill="#fde0e0" stroke="#c62828" stroke-dasharray="4 3" /><text x="193" y="87" font-size="13" text-anchor="middle" fill="#222222">234</text>
<rect x="220" y="62" width="46" height="40" fill="#fde0e0" stroke="#c62828" stroke-dasharray="4 3" /><text x="243" y="87" font-size="13" text-anchor="middle" fill="#222222">235</text>
<rect x="270" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="293" y="87" font-size="13" text-anchor="middle" fill="#222222">236</text>
<rect x="320" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="343" y="87" font-size="13" text-anchor="middle" fill="#222222">237</text>
<rect x="370" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="393" y="87" font-size="13" text-anchor="middle" fill="#222222">238</text>
<rect x="420" y="62" width="46" height="40" fill="#fde0e0" stroke="#c62828" stroke-dasharray="4 3" /><text x="443" y="87" font-size="13" text-anchor="middle" fill="#222222">239</text>
<rect x="470" y="62" width="46" height="40" fill="#fde0e0" stroke="#c62828" stroke-dasharray="4 3" /><text x="493" y="87" font-size="13" text-anchor="middle" fill="#222222">240</text>
<rect x="520" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="543" y="87" font-size="13" text-anchor="middle" fill="#222222">241</text>
<rect x="570" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="593" y="87" font-size="13" text-anchor="middle" fill="#222222">242</text>
<rect x="620" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="643" y="87" font-size="13" text-anchor="middle" fill="#222222">243</text>
<rect x="670" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="693" y="87" font-size="13" text-anchor="middle" fill="#222222">244</text>
<rect x="720" y="62" width="46" height="40" fill="#d9f2e3" stroke="#2e7d4f" /><text x="743" y="87" font-size="13" text-anchor="middle" fill="#222222">245</text>
<line x1="170" y1="112" x2="266" y2="112" stroke="#c62828" stroke-width="2" />
<text x="218" y="130" font-size="11" text-anchor="middle" fill="#c62828">Gap 1: 100234-100235 (size 2)</text>
<line x1="420" y1="112" x2="516" y2="112" stroke="#c62828" stroke-width="2" />
<text x="468" y="130" font-size="11" text-anchor="middle" fill="#c62828">Gap 2: 100239-100240 (size 2)</text>
<text x="20" y="168" font-size="13" font-weight="bold" fill="#222222">Sequence violation: entry date earlier than predecessor</text>
<rect x="20" y="180" width="150" height="54" fill="#d9f2e3" stroke="#2e7d4f" /><text x="95" y="203" font-size="13" text-anchor="middle" fill="#222222">JE 90001</text><text x="95" y="222" font-size="12" text-anchor="middle" fill="#222222">entry 2026-03-30</text>
<rect x="210" y="180" width="150" height="54" fill="#d9f2e3" stroke="#2e7d4f" /><text x="285" y="203" font-size="13" text-anchor="middle" fill="#222222">JE 90002</text><text x="285" y="222" font-size="12" text-anchor="middle" fill="#222222">entry 2026-03-31</text>
<rect x="400" y="180" width="150" height="54" fill="#fde0e0" stroke="#c62828" stroke-dasharray="4 3" /><text x="475" y="203" font-size="13" text-anchor="middle" fill="#222222">JE 90003</text><text x="475" y="222" font-size="12" text-anchor="middle" fill="#222222">entry 2026-03-28</text>
<rect x="590" y="180" width="150" height="54" fill="#d9f2e3" stroke="#2e7d4f" /><text x="665" y="203" font-size="13" text-anchor="middle" fill="#222222">JE 90004</text><text x="665" y="222" font-size="12" text-anchor="middle" fill="#222222">entry 2026-04-01</text>
<line x1="170" y1="207" x2="208" y2="207" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="207" x2="398" y2="207" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="550" y1="207" x2="588" y2="207" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<text x="475" y="256" font-size="11" text-anchor="middle" fill="#c62828">Date 2026-03-28 is earlier than predecessor 2026-03-31 (-3 days)</text>
<text x="475" y="274" font-size="11" text-anchor="middle" fill="#555555">Possible backdating, reserved number block, or clock misconfiguration</text>
<rect x="20" y="304" width="14" height="14" fill="#d9f2e3" stroke="#2e7d4f" /><text x="40" y="316" font-size="12" fill="#222222">Expected</text>
<rect x="120" y="304" width="14" height="14" fill="#fde0e0" stroke="#c62828" stroke-dasharray="4 3" /><text x="140" y="316" font-size="12" fill="#222222">Exception</text>
</svg>

#### Partitioning the Series

A single register often contains several independent number ranges. Partition the test by whichever attribute defines a series, otherwise range boundaries appear as huge false gaps.

```sql
LEAD(doc_no) OVER (PARTITION BY company_code, doc_type, fiscal_year ORDER BY doc_no)
```

Typical partition keys are company code, bank account, document type, fiscal year, plant or branch, and numbering prefix.

#### Date and Activity Gaps

Missing periods in a time series can reveal suppressed activity or system outages. Compare a calendar table with actual posting dates:

```sql
SELECT d::date AS missing_date
FROM generate_series('2026-03-01'::date, '2026-03-31'::date, '1 day') AS d
LEFT JOIN (SELECT DISTINCT posting_date FROM gl_entries) g
       ON g.posting_date = d::date
WHERE g.posting_date IS NULL
  AND EXTRACT(ISODOW FROM d) < 6;   -- exclude weekends; also exclude holidays via a calendar table
```

The same logic applies to per-user or per-branch activity, such as a cash-intensive location that records no sales on an ordinary business day.

#### Interpreting Gaps

| Possible cause | Legitimate? | How to verify |
| --- | --- | --- |
| Voided or spoiled checks and documents | Usually | Void log, physical voided checks, approval of void |
| Number ranges assigned to different banks, entities, or locations | Yes | Number-range assignment records |
| Database sequence or identity cache losses and rolled-back transactions | Yes (sequences are not guaranteed gapless) | System administrator, database configuration |
| Extraction or filtering error | Yes | Reconcile to control totals |
| Deleted or suppressed records (skimming, concealment) | No | Audit logs, backups, third-party confirmations |
| Checks issued but not recorded | No | Bank statement clearing data against the register |

Some jurisdictions' VAT or tax invoicing rules require sequential invoice numbering, which raises the significance of any unexplained invoice gap. Verify local requirements.

**Reverse tests.** The inverse also matters: duplicate numbers within a series (the same check number twice), and numbers outside the assigned range (a check number that should not exist for that account).

**Key Points**

- Evaluate gap size as well as count. A single missing document differs in risk from a block of 200.
- For checks, compare the register with bank-cleared items. A gap in the register combined with cleared checks at the bank is a high-risk exception.
- Always rule out extraction error and numbering design before suspecting concealment.

### Sequence Testing

#### Objectives

Sequence testing checks whether records follow the ordering, timing, and numbering patterns that a legitimate process produces. It has five main variants.

1. **Number-versus-time ordering** (backdating detection).
2. **Vendor invoice number progression** (shell-vendor detection).
3. **Process event ordering** (control bypass).
4. **Consecutive or patterned values** (structuring and synthetic data).
5. **Temporal placement** (weekends, after-hours, period-end, post-close).

#### Number-Versus-Time Ordering

In most systems, document numbers increase with creation time. A number that appears out of chronological order suggests backdating, manual number assignment, or a reserved number block. Let $n_i$ be the document number and $t_i$ the entry date of record $i$. A violation occurs when:

$$n_i>n_{i-1}\ \text{and}\ t_i<t_{i-1}$$

**Example**

```sql
SELECT je_no, entry_date, prev_entry_date,
       entry_date - prev_entry_date AS day_delta
FROM (
  SELECT je_no, entry_date,
         LAG(entry_date) OVER (ORDER BY je_no) AS prev_entry_date
  FROM journal_entries
) t
WHERE entry_date < prev_entry_date;
```

**Output**



```
je_no | entry_date | prev_entry_date | day_delta
90003 | 2026-03-28 | 2026-03-31      | -3
```

Also compare the **entry date, posting date, and effective (document) date** for each entry. Large lags between entry and effective date, especially entries made after period close but dated within the closed period, are standard manipulation indicators.

#### Vendor Invoice Number Progression

Legitimate vendors with many customers issue invoice numbers that climb quickly, and a single customer sees large, irregular jumps. A vendor whose numbers advance by exactly one per invoice and at a slow, regular pace may have only one customer: the victim organization. That is a recognized shell-company indicator.

The implied issuance rate across the vendor's invoices is:

$$r=\frac{s_{\text{last}}-s_{\text{first}}}{t_{\text{last}}-t_{\text{first}}}$$

where $s$ is the numeric invoice sequence and $t$ is the invoice date in days.

```sql
WITH steps AS (
  SELECT vendor_id, invoice_seq, invoice_date,
         invoice_seq  - LAG(invoice_seq)  OVER w AS seq_step,
         invoice_date - LAG(invoice_date) OVER w AS day_step
  FROM vendor_invoices
  WINDOW w AS (PARTITION BY vendor_id ORDER BY invoice_date)
)
SELECT vendor_id,
       COUNT(*)                          AS n_invoices,
       AVG(seq_step)                     AS avg_seq_step,
       AVG(day_step)                     AS avg_day_step,
       (MAX(invoice_seq) - MIN(invoice_seq))::numeric
         / NULLIF(MAX(invoice_date) - MIN(invoice_date), 0) AS invoices_per_day
FROM steps
GROUP BY vendor_id
HAVING COUNT(*) >= 4
   AND AVG(seq_step) <= 1.5;
```

**Output**



```
vendor_id | n_invoices | avg_seq_step | avg_day_step | invoices_per_day
V777      | 5          | 1.00         | 30.0         | 0.0333
```

Vendor V777 issued invoices 1001 to 1005 exactly 30 days apart, an implied rate of about one invoice per 30 days across all its customers. That is highly unusual for an operating business and warrants vendor verification (site visit, registration check, ownership review). Many small or new legitimate vendors will also trip this test, so treat it as a lead, not proof.

#### Process Event Ordering

A normal procure-to-pay process follows a defined order. Violations show that a control step was skipped or documents were created after the fact.

| Expected order | Violation | What it can imply |
| --- | --- | --- |
| Requisition, then PO | PO dated after the invoice | After-the-fact POs, circumventing pre-approval |
| PO, then goods receipt, then invoice | Invoice before receipt | Billing for goods not received, bypass of the three-way match (comparing PO, receipt, and invoice before payment) |
| Invoice, then approval, then payment | Payment before approval | Override of approval controls |
| Vendor creation, then first PO | Vendor created and paid within days | Fictitious vendor fast-tracked |
| Creator, then approver | Same user creates and approves | Segregation-of-duties breach |

```sql
SELECT i.invoice_no, i.invoice_date, p.po_no, p.po_date,
       i.invoice_date - p.po_date AS days_po_to_invoice
FROM invoices i
JOIN purchase_orders p ON p.po_no = i.po_no
WHERE p.po_date > i.invoice_date;
```

#### Patterned and Consecutive Values

- **Consecutive checks to one payee** or consecutive amounts that step up regularly can indicate fabricated documents or structured payments.
- **Runs of identical amounts** at identical intervals can indicate scheduled skimming or a duplicated recurring entry.
- **Sequential submission** of expense claims or invoices with incrementing amounts just below a limit suggests structuring.

#### Temporal Placement

| Indicator | Why it matters |
| --- | --- |
| Entries posted on weekends or holidays | Unusual for normal operations, common in override scenarios |
| Entries posted outside normal hours | Possible unauthorized access or hurried manual entries |
| Entries posted in the last days of a period or after close | Earnings management, cutoff manipulation |
| Entries by users who rarely post journals | Unauthorized or unexpected access |
| Large lag between event date and posting date | Backdating, delayed recognition |

**Key Points**

- Sequence tests need reliable timestamps. Confirm time zones, system clock accuracy, and whether the field is system-generated or user-editable.
- Many sequence anomalies have operational explanations: batch imports, interfaces that assign numbers in blocks, and manual documents entered later. Corroborate before concluding.
- A single sequence violation is weak evidence, while a pattern by one user, vendor, or period is strong evidence.

### Outlier Testing

#### Objectives

Outlier testing finds values or combinations that differ markedly from the rest of a population, a peer group, or the entity's own history. Fraudulent items are often unusual in size, frequency, timing, or account combination, but not every outlier is fraudulent. Outlier methods split into four groups: univariate statistics, digit and pattern tests, peer-group and multivariate methods, and categorical rarity.

#### Univariate Statistical Tests

**Classical z-score**

$$z_i=\frac{x_i-\bar{x}}{s}$$

A common cutoff is $|z|>3$. Financial amounts, however, are typically right-skewed and heavy-tailed, and the mean and standard deviation are themselves distorted by the outliers being sought (a masking effect). For a sample of size $n$, the largest attainable sample z-score is bounded:

$$|z|_{\max}=\frac{n-1}{\sqrt{n}}$$

For $n=10$ this equals about 2.85, so no value in a sample of 10 can ever exceed a cutoff of 3. The classical z-score is therefore unreliable on small groups and on skewed data.

**Modified z-score (robust)**

Using the median and the median absolute deviation (MAD) avoids masking:

$$M_i=\frac{0.6745\,(x_i-\tilde{x})}{\text{MAD}},\qquad \text{MAD}=\text{median}\left(|x_i-\tilde{x}|\right)$$

A common cutoff is $|M_i|>3.5$.

**Tukey fences (IQR)**

$$\text{Lower}=Q_1-1.5\,\text{IQR},\qquad \text{Upper}=Q_3+1.5\,\text{IQR},\qquad \text{IQR}=Q_3-Q_1$$

Use a multiplier of 3 for "far out" values. Applying a logarithmic transformation before these tests is often appropriate for amounts spanning several orders of magnitude.

**Relative size factor (RSF)**

The RSF compares the largest value in a group to the second largest:

$$\text{RSF}=\frac{x_{(1)}}{x_{(2)}}$$

A large RSF within a vendor, customer, or employee group indicates one transaction dwarfing the rest, a common signature of keying errors (an extra digit) and of single inflated invoices.

**Example**

```python
import pandas as pd

claims = pd.Series([98, 99, 101, 105, 108, 112, 115, 120, 130, 2450], name="claim_amount")

z = (claims - claims.mean()) / claims.std(ddof=1)

med = claims.median()
mad = (claims - med).abs().median()
mod_z = 0.6745 * (claims - med) / mad

q1, q3 = claims.quantile([0.25, 0.75])
iqr = q3 - q1
upper, lower = q3 + 1.5 * iqr, q1 - 1.5 * iqr

out = pd.DataFrame({"claim": claims,
                    "z": z.round(2),
                    "mod_z": mod_z.round(2),
                    "iqr_flag": (claims > upper) | (claims < lower)})
print(f"median={med}, MAD={mad}, Q1={q1}, Q3={q3}, upper_fence={upper}")
print(out.tail(2))
```

**Output** (formatting approximate)



```
median=110.0, MAD=9.5, Q1=102.0, Q3=118.75, upper_fence=143.875
   claim      z   mod_z  iqr_flag
8    130  -0.29    1.42     False
9   2450   2.85  166.14      True
```

The 2,450 claim is 18.85 times the next largest (130), so its RSF is about 18.85. The classical z-score of 2.85 falls below the conventional cutoff of 3, and the mean and standard deviation are inflated by the outlier itself, while the modified z-score (166.14) and the IQR fence flag it unambiguously. This illustrates why robust methods are preferred for forensic work.

#### Digit and Pattern Tests

**Benford's Law.** Benford's Law describes the expected frequency of leading digits in many naturally occurring financial datasets that span several orders of magnitude and are not assigned or capped. The expected probability of leading digit $d$ is:

$$P(d)=\log_{10}\left(1+\frac{1}{d}\right)$$

| Digit | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Expected % | 30.1 | 17.6 | 12.5 | 9.7 | 7.9 | 6.7 | 5.8 | 5.1 | 4.6 |

The same idea extends to the first two digits (10 to 99), with $P(ab)=\log_{10}\left(1+\frac{1}{10a+b}\right)$, which is more sensitive to threshold-hugging and invented numbers.

Conformity is commonly measured with the mean absolute deviation across $K$ digit bins ($K=9$ for first digit, $K=90$ for first two digits):

$$\text{MAD}=\frac{1}{K}\sum_{k=1}^{K}\left|AP_k-EP_k\right|$$

where $AP_k$ is the actual proportion and $EP_k$ the expected proportion. Nigrini's commonly cited first-digit guidelines are: up to 0.006 close conformity, 0.006 to 0.012 acceptable, 0.012 to 0.015 marginal, and above 0.015 nonconformity. The first-two-digit thresholds are smaller (about 0.0012, 0.0018, and 0.0022). Per-digit significance can be assessed with a z-statistic:

$$z=\frac{\left|AP-EP\right|-\frac{1}{2n}}{\sqrt{\frac{EP(1-EP)}{n}}}$$

Chi-square tests become over-sensitive on very large datasets, which is why MAD is generally preferred as an overall measure.

```python
import numpy as np
import pandas as pd

def benford_first_digit(amounts):
    x = amounts[amounts > 0].astype(float)
    first = (x / 10 ** np.floor(np.log10(x))).astype(int)      # leading digit 1-9
    actual = first.value_counts(normalize=True).reindex(range(1, 10), fill_value=0)
    expected = pd.Series({d: np.log10(1 + 1 / d) for d in range(1, 10)})
    mad = (actual - expected).abs().mean()
    table = pd.DataFrame({"actual": actual, "expected": expected, "diff": actual - expected})
    return table, mad, len(first)
```

Benford testing is **not** appropriate for assigned numbers (check numbers, phone numbers), data with enforced minimums or maximums (approval limits), or small populations. A nonconforming digit pattern only indicates where to look, and it should be followed by drilling into the over-represented digit.

**Round-number and last-two-digits tests.** For amounts recorded to the cent, the last two digits should be roughly uniform, so each pair from `00` to `99` should appear about 1% of the time. A spike at `00`, or at `50`, indicates estimates, negotiated lump sums, or fabricated figures.

**Threshold proximity.** Fraudulent items often sit just under an approval or review limit $L$. Flag items in a band such as $[0.95L,\,L)$ and compare their frequency to the band immediately below it:

```sql
SELECT approver_id, COUNT(*) AS near_limit_count
FROM ap_payments
WHERE amount >= 0.95 * 50000 AND amount < 50000
GROUP BY approver_id
ORDER BY near_limit_count DESC;
```

A pronounced bunching of amounts just under the limit, relative to the count just above it, is the signal. The limit of $50,000 here is illustrative.

#### Peer-Group and Multivariate Outliers

An amount can be normal globally but extreme for its context: a $900 meal is ordinary for an executive trip and anomalous for a clerk's local travel. Compute robust statistics within peer groups (job grade, vendor category, cost center, month) rather than across the entire population.

For several variables at once, the Mahalanobis distance accounts for scale and correlation:

$$D_M^2=(\mathbf{x}-\boldsymbol{\mu})^{\top}\Sigma^{-1}(\mathbf{x}-\boldsymbol{\mu})$$

Machine-learning detectors scale to many features:

- **Isolation Forest** isolates points by random splits. Anomalies need fewer splits, giving a score $s(x,n)=2^{-E[h(x)]/c(n)}$, where $h(x)$ is the path length and $c(n)=2H(n-1)-\frac{2(n-1)}{n}$ normalizes by sample size ($H$ is the harmonic number).
- **Local Outlier Factor (LOF)** compares local density to neighbors' density.
- **DBSCAN** labels points outside any dense cluster as noise.

```python
from sklearn.ensemble import IsolationForest

features = df[["log_amount", "days_to_pay", "line_count"]]   # log-transform skewed fields
model = IsolationForest(n_estimators=300, contamination=0.01, random_state=42)
df["if_score"] = -model.fit(features).score_samples(features)  # higher = more anomalous
df["if_flag"] = model.predict(features) == -1
```

The `contamination` setting directly controls how many records are flagged, so it should be set from investigative capacity, not from an assumption about the true fraud rate. These methods are unsupervised, scores are relative to the data supplied, and flags must be explained in business terms before anyone acts on them. Results depend on feature scaling, encoding, and random seed.

#### Categorical and Pattern Rarity

Rare combinations are outliers even when amounts look normal.

```sql
WITH pairs AS (
  SELECT debit_acct, credit_acct,
         COUNT(*) AS n,
         COUNT(*) * 1.0 / SUM(COUNT(*)) OVER () AS freq
  FROM je_pairs
  GROUP BY debit_acct, credit_acct
)
SELECT * FROM pairs WHERE freq < 0.0005 ORDER BY freq;
```

Examples of rare patterns worth testing:

- Unusual debit and credit account pairs (for example, revenue debited and cash credited outside of refunds).
- Journal entries posted by a user who has never posted to that account.
- Manual entries to accounts normally fed only by interfaces.
- Entries with blank, generic, or duplicated descriptions.

#### Time-Series Outliers

Compare each period to a baseline that accounts for trend and seasonality. A simple approach is to decompose the series and test the residual with the modified z-score, or to flag values outside a rolling median plus or minus $k$ times the rolling MAD. Typical targets are month-end revenue spikes, sudden jumps in accrual releases, and abrupt changes in the days-to-pay for one vendor.

**Key Points**

- Prefer robust statistics (median, MAD, IQR) over mean and standard deviation for financial data.
- Transform heavy-tailed amounts (logarithm) before applying symmetric methods.
- Test within peer groups, not just across the whole population.
- Report why an item is an outlier (which metric, how far, versus which peers), so a reviewer can evaluate it quickly.

### Integrating Tests: Risk Scoring and Prioritization

A single flag is often noise, but independent flags accumulate evidence. A simple composite score for record $i$ is:

$$R_i=\sum_{k}w_k f_{ik}$$

where $f_{ik}\in\{0,1\}$ indicates whether test $k$ flagged the record and $w_k$ is the weight reflecting the test's precision and the severity of the scenario it addresses. Weights should be calibrated using past investigation outcomes where available, and otherwise set by judgment and revisited [Inference].

| Flag | Weight |
| --- | --- |
| Exact duplicate | 5 |
| Cross-vendor duplicate | 4 |
| Near duplicate (fuzzy invoice number) | 3 |
| Just below approval limit (within 5%) | 1 |

Applying the weights to the earlier sample data, assigning the score to the later payment of each pair (the one representing the potential overpayment):

| payment_id | Flags | Score | Amount | Priority |
| --- | --- | --- | --- | --- |
| 5002 | Exact duplicate | 5 | 12450.00 | 1 |
| 5008 | Near duplicate + just below limit | 4 | 49900.00 | 2 |
| 5006 | Cross-vendor duplicate | 4 | 4200.00 | 3 |
| 5004 | Near duplicate | 3 | 9980.00 | 4 |

Ranking by score and then by amount focuses effort on the items with the strongest evidence and the largest exposure. Track the **precision** of each test over time as:

$$\text{Precision}=\frac{TP}{TP+FP}$$

where $TP$ and $FP$ are confirmed and rejected exceptions. Tests with persistently low precision should have thresholds tightened or be retired.

### Mapping Tests to Fraud Schemes

| Scheme | Primary test | Indicator |
| --- | --- | --- |
| Duplicate vendor billing | Duplicate (levels 1 to 4) | Same vendor and amount, altered invoice number |
| Fictitious vendor | Duplicate (master data), Sequence (invoice progression) | Shared bank account or address; slow, consecutive invoice numbers |
| Ghost employee | Duplicate (payroll master) | Shared bank account or tax ID; no leave or benefits records |
| Employee-vendor conflict | Duplicate (cross-master match) | Vendor bank account or address equals an employee's |
| Check tampering or concealment | Gap (check register) versus bank clearing | Cleared check numbers missing from the register |
| Skimming and unrecorded sales | Gap (sales documents, daily activity) | Missing invoice numbers or business days |
| Invoice splitting to avoid approval | Outlier (threshold proximity), Duplicate (same-same-different) | Several payments to one vendor just under the limit |
| Backdated or late entries | Sequence (number versus time, entry versus effective date) | Entry dates earlier than predecessor; entries after close |
| Management override entries | Outlier (rare account pairs, round amounts), Sequence (temporal) | Manual entries, unusual users, weekends, period end |
| Fabricated or estimated figures | Outlier (Benford, last-two-digits, round numbers) | Digit spikes, excess round amounts |
| Inflated expense claims | Outlier (peer group, RSF) | Single claim far above peers |
| Procurement control bypass | Sequence (event order) | PO after invoice, payment before approval |

### Tooling

| Capability | SQL | Python | Excel | Audit analytics software |
| --- | --- | --- | --- | --- |
| Exact duplicates | `GROUP BY ... HAVING COUNT(*) > 1` | `df.duplicated(subset, keep=False)` | `COUNTIFS` over key columns | Duplicate-detection command |
| Gaps | `LEAD`/`LAG`, calendar anti-join | `df.sort_values().diff()` | Sort, then `=A3-A2-1` | Gap-detection command |
| Sequence ordering | Window functions | `shift()`, `diff()` | Helper columns | Filters and joins |
| Outliers | Percentiles, window stats | `scipy`, `scikit-learn`, `statsmodels` | Quartile functions, conditional formatting | Stratify, statistics, Benford commands |

Commercial audit-analytics tools (for example, ACL Analytics and IDEA) provide dedicated duplicate, gap, stratification, and Benford commands, and their syntax and names differ across versions, so confirm against the product documentation. Whatever the tool, keep scripts under version control and record the software version, parameters, and run date, so results can be reproduced.

### Triage, Corroboration, and Documentation

1. **Review exceptions against source documents**: invoices, purchase orders, receiving reports, contracts, bank statements, and approval records.
2. **Look for legitimate explanations first** (voids, partial payments, recurring charges, number-range design), and document why each exception was cleared.
3. **Expand scope around confirmed issues**: if one duplicate payment is real, test the same vendor, the same entering user, and the same period for others.
4. **Separate facts from inference** in working papers: "the data shows two payments of 12,450.00 for the same invoice number" is a fact, while "the vendor intentionally double billed" is an inference that needs evidence of intent.
5. **Escalate according to policy** when exceptions suggest possible fraud, and involve legal counsel before inquiries that could affect individuals.
6. **Preserve evidence**: hashed source extracts, saved query text, outputs, and a log of who ran what and when.
7. **Respect data-protection rules**: payroll, banking, and employee data are often personal data, so access should be limited, with a documented lawful basis.

**Limitations**

- Tests detect only what the data records. Fraud that is fully and consistently documented (for example, collusion with a coherent paper trail) may pass every test.
- Perpetrators who understand the tests can avoid them, which is why the specific parameters and thresholds should not be disclosed beyond the investigative team.
- Over-reliance on thresholds produces both false positives and false negatives, so combine analytics with inquiry, observation, and document inspection.
- Behavior of window functions, string-distance functions, and library defaults varies by database and package version, so verify results on a small known dataset before running against the full population.

**Conclusion**

Duplicate, gap, sequence, and outlier tests form a practical foundation for forensic data analytics. Duplicate tests expose repeated payments and shared identities, gap tests reveal missing records, sequence tests expose backdating and process bypass, and outlier tests surface unusual values and combinations. Their value comes from disciplined execution: proven data completeness, hypothesis-driven design, robust statistics, combined scoring, and careful corroboration before drawing any conclusion about error or intent.

**Related Topics**

- Benford's Law and Digital Analysis in depth (first-two, last-two, and second-digit tests)
- Journal Entry Testing and Management Override Analytics
- Vendor Master File Analytics and Shell Company Detection
- Payroll Analytics and Ghost Employee Detection
- Three-Way Match and Procure-to-Pay Exception Analytics
- Fuzzy Matching and Entity Resolution at Scale
- Statistical Sampling versus Full-Population Testing
- Machine-Learning Anomaly Detection for Financial Data (Isolation Forest, autoencoders)
- Continuous Controls Monitoring and Automated Exception Workflows
- Evidence Preservation, Chain of Custody, and Working-Paper Documentation
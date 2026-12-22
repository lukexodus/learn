## Data Completeness, Accuracy, and Reconciliation of Extracts


### Overview

An **extract** is a copy of data pulled from a source system (an ERP, a banking platform, a payroll system, a data warehouse) for use in an audit or forensic analysis. Because the analyst relies on the extract rather than the live system, every conclusion depends on whether the extract faithfully represents the source.

Three related concepts govern that reliance:

- **Completeness:** every in-scope record, and every in-scope field value, in the source is present in the extract, and nothing out of scope is present.
- **Accuracy:** each value in the extract equals the value in the source and has not been altered, truncated, rounded, mis-typed, or mis-decoded in transit.
- **Reconciliation:** the documented process of tying the extract to an independent reference (source-side control totals, a trial balance, bank statements, a subledger-to-ledger relationship) and explaining every difference.

In audit terminology, an extract is **Information Produced by the Entity (IPE)**, and testing its completeness and accuracy (often abbreviated **C&A**) is a precondition for using it as evidence. A related concept is **relevance**: the extract must contain the fields and periods needed for the specific question being asked.

### Why It Matters

- **False findings:** Duplicated rows inflate totals, and dropped rows hide the very transactions under investigation.
- **Missed fraud:** A filter that silently excludes a date range, document type, ledger, or status can remove exactly the high-risk population (for example, year-end postings or manual journals).
- **Defensibility:** Opposing experts, auditors, and courts routinely probe how the data was obtained. An analysis built on an unreconciled extract is exposed to challenge.
- **Efficiency:** Reconciliation failures found before analysis cost hours, while those found after reporting cost credibility.
- **Reproducibility:** Documented reconciliation lets an independent party repeat the work and reach the same result.

**Reference points (verify the current version in scope):**

| Source | Relevance |
| --- | --- |
| PCAOB AS 1105 and ISA 500 | Evaluating the reliability of audit evidence, including information produced by the entity |
| AICPA Audit Data Standards | Standardized field definitions and reconciliation expectations for general ledger and subledger extracts |
| ISO/IEC 27037 | Collection and preservation of digital evidence, including integrity verification |
| COBIT 2019 and COSO 2013 | Governance and control over data integrity and technology general controls |
| DAMA-DMBOK | Data quality dimensions (completeness, validity, accuracy, consistency, uniqueness, timeliness) |
| ISO 8000 | Data quality standards |

### Data Quality Dimensions Relevant to Extracts

| Dimension | Question | Typical failure in an extract |
| --- | --- | --- |
| Completeness (record level) | Are all in-scope records present? | Row limit truncation, filter mismatch, failed batch |
| Completeness (field level) | Are required fields populated? | Null values from failed joins or unmapped columns |
| Accuracy | Do values match the source? | Rounding, sign errors, currency decimal errors |
| Validity | Do values conform to format and domain rules? | Dates that fail to parse, invalid codes |
| Uniqueness | Is each record present once? | Duplicate rows from many-to-many joins |
| Consistency | Do related data agree? | Header total differs from sum of lines |
| Timeliness and cutoff | Does the extract reflect the intended point in time? | Data changing during a long extraction |
| Integrity of relationships | Do keys link properly? | Orphan lines with no header |

### Common Causes of Extract Defects

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img">
<title>Where Extract Defects Arise (svg_diagram)</title>
<rect x="0" y="0" width="860" height="400" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Where Extract Defects Arise (svg_diagram)</text>
<rect x="10" y="60" width="150" height="120" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="85" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">Source</text>
<text x="85" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1e3a8a">Wrong table or view</text>
<text x="85" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1e3a8a">Data not yet posted</text>
<text x="85" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1e3a8a">Multiple ledgers</text>
<text x="85" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1e3a8a">Archived data excluded</text>
<rect x="185" y="60" width="150" height="120" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="260" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#78350f">Selection</text>
<text x="260" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#78350f">Wrong date field</text>
<text x="260" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#78350f">Filter on status or type</text>
<text x="260" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#78350f">Partial join keys</text>
<text x="260" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#78350f">Authorization limits rows</text>
<rect x="360" y="60" width="150" height="120" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="435" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">Export</text>
<text x="435" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#14532d">Row or size limit</text>
<text x="435" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#14532d">Timeout, silent truncation</text>
<text x="435" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#14532d">Field width cut-off</text>
<text x="435" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#14532d">Failed batch not detected</text>
<rect x="535" y="60" width="150" height="120" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="610" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#831843">Transfer</text>
<text x="610" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#831843">Encoding corruption</text>
<text x="610" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#831843">Delimiter in text fields</text>
<text x="610" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#831843">Partial file transfer</text>
<text x="610" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#831843">Manual file editing</text>
<rect x="710" y="60" width="140" height="120" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="780" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#4c1d95">Load / Transform</text>
<text x="780" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4c1d95">Type conversion</text>
<text x="780" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4c1d95">Lost leading zeros</text>
<text x="780" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4c1d95">Rejected rows ignored</text>
<text x="780" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#4c1d95">Duplicate joins</text>
<line x1="160" y1="120" x2="183" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr4)" />
<line x1="335" y1="120" x2="358" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr4)" />
<line x1="510" y1="120" x2="533" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr4)" />
<line x1="685" y1="120" x2="708" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr4)" />
<rect x="10" y="220" width="840" height="150" rx="8" fill="#f3f4f6" stroke="#4b5563" stroke-width="2" />
<text x="430" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Reconciliation Anchors (independent of the extract file)</text>
<text x="430" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Source-side row counts and control totals | Trial balance by account and period</text>
<text x="430" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Subledger-to-general-ledger control accounts | Bank statements and confirmations</text>
<text x="430" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Sequential document number ranges | Previously issued financial statements</text>
<text x="430" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">A defect introduced at any stage is detectable only if some anchor sits outside the pipeline</text>
</svg>

### Reconciliation Anchors

A reconciliation is only meaningful if the reference value is **independent of the extract**. Comparing an extract to a copy produced by the same query proves only that the query is repeatable.

| Anchor | What it validates | Notes |
| --- | --- | --- |
| Source-side row count | Record completeness | Count generated in the source system itself, using the same filters |
| Source-side control totals | Completeness and accuracy of amounts | Debit total, credit total, absolute-amount hash total |
| Trial balance | Completeness of ledger line items by account and period | Reconcile opening balance plus activity to closing balance |
| Subledger-to-ledger | Completeness across modules | Accounts payable subledger total equals the control account balance |
| Bank statements and confirmations | Existence and accuracy of cash records | Independently obtained from the bank where possible |
| Document number sequences | Completeness of numbered populations | Gaps need explanation, not assumption |
| Prior-period reports | Consistency over time | Prior published balances should agree with extract-derived balances |
| Second extraction method | Method independence | A second route (for example, a different table or report) to cross-check |

### Completeness Testing

#### Record-Level Completeness

For $N_{source}$ records counted in the source and $N_{extract}$ records in the loaded extract, the completeness rate is:

$$C = \frac{N_{extract}}{N_{source}}$$

The target is $C = 1$ after reconciliation, or every difference is identified and explained. The number of unexplained missing records is:

$$N_{missing} = N_{source} - N_{extract}$$

A value above 1 is equally a defect, indicating duplication.

#### Population Boundary Tests

| Test | Method | What it catches |
| --- | --- | --- |
| Date range verification | Minimum and maximum of the date field used for selection | Wrong period boundaries |
| Date field consistency | Confirm the same date field (entry, posting, document) was used for the source count and the extract | Period definition mismatch |
| Status and type distribution | Compare counts by document type, status, company, ledger between source and extract | Silent filters |
| Key range coverage | Minimum, maximum, and count by key range or partition | Missing batches |
| Header-to-line integrity | Every line has a header and every header has at least one line | Partial loads and orphans |

#### Sequence Gap Test

For document numbers $n_1 < n_2 < \dots < n_m$ from a single number range, a gap occurs wherever:

$$n_{i+1} - n_i > 1$$

and the number of missing numbers is:

$$\text{missing} = (n_m - n_1 + 1) - m$$

Gaps are not automatically defects. Legitimate causes include number buffering, rolled-back transactions, archiving, and intentionally skipped intervals. Each gap must be investigated against the source system's number range documentation and logs.

#### Duplicate and Overlap Tests

Uniqueness is tested on the **full composite primary key**, not on a single field:

```sql
SELECT client, company_code, doc_no, fiscal_year, line_no, COUNT(*) AS n
FROM acct_line_extract
GROUP BY client, company_code, doc_no, fiscal_year, line_no
HAVING COUNT(*) > 1;
```

Duplicates on the full key indicate overlapping batches, repeated loads, or a many-to-many join. Rows duplicated with different keys but identical content require separate analysis since they may be legitimate repeated transactions or true duplicates in the source.

#### Field-Level Completeness

For a required field with $m$ missing (null or blank) values among $N$ records, the missingness rate is:

$$M = \frac{m}{N}$$

Missing values should be analyzed by pattern: concentrated in one source, period, or user suggests a mapping or interface failure rather than random omission.

### Accuracy Testing

| Test | Method | What it catches |
| --- | --- | --- |
| Control total tie-out | Compare debit, credit, and absolute-amount totals by period to source figures | Value loss, truncation, sign errors |
| Document balance test | Each posted journal sums to zero | Missing lines, altered amounts |
| Trial balance roll-forward | $B_{close} = B_{open} + \sum DR - \sum CR$ by account | Missing or distorted activity |
| Sample trace to source | Compare selected extract records to the source screen or document | Field mapping and transformation errors |
| Format and type validation | Dates parse, amounts are numeric, identifiers have expected length | Conversion damage |
| Domain validation | Codes belong to the valid value set | Corrupt or shifted columns |
| Re-performance | An independent party reruns the extraction and compares | Hidden logic errors |
| Recalculation of derived fields | Recompute totals, ages, or converted amounts from base fields | Transformation errors |

For each posted document $d$ with lines $i = 1,\dots,n_d$:

$$\sum_{i=1}^{n_d} DR_{d,i} - \sum_{i=1}^{n_d} CR_{d,i} = 0$$

At account level for a period:

$$B_{close} = B_{open} + \sum DR - \sum CR$$

#### Tolerance and Rounding

Exact decimal equality is expected for amounts stored as fixed-point values. Differences arise from currency conversion, rounding, and floating-point arithmetic in analysis tools. Define a documented tolerance $\epsilon$ and treat a difference as a reconciling item only if:

$$|T_{source} - T_{extract}| > \epsilon$$

For financial data, use exact decimal types in analysis code. A small unexplained difference is still a signal and must be explained, not dismissed.

#### Sampling to Test Accuracy

For an attribute sample of size $n$ with zero deviations found, the one-sided upper bound on the population deviation rate at confidence $1-\alpha$ is:

$$p_u = 1 - \alpha^{1/n}$$

For $n = 60$ and $\alpha = 0.05$, $p_u = 1 - 0.05^{1/60} \approx 0.049$, or about 4.9%. Sample design should follow the engagement methodology. If any deviation is found, investigate its cause, since it may indicate a systematic mapping error affecting the whole population.

### The Reconciliation Process

```mermaid
flowchart TD
    A[Obtain Independent Source Control Totals] --> B[Load Extract to Staging, Unmodified]
    B --> C[Compute Same Metrics on Extract]
    C --> D{Metrics Agree Within Tolerance}
    D -->|Yes| E[Run Integrity Checks: Keys, Duplicates, Formats]
    D -->|No| F[Isolate Differences by Partition, Period, Key]
    F --> G{Cause Identified}
    G -->|Extraction Defect| H[Correct Parameters and Re-extract]
    H --> B
    G -->|Legitimate Reconciling Item| I[Document and Quantify Item]
    G -->|Unknown| J[Escalate to Data Owner and Re-test Source]
    J --> F
    I --> E
    E --> K{All Checks Pass}
    K -->|No| F
    K -->|Yes| L[Sign Off Reconciliation and Release for Analysis]
    L --> M[Archive Reconciliation Workpaper and Hashes]
```

#### Isolating Differences (Divide and Conquer)

When totals disagree, narrow the discrepancy systematically rather than inspecting records at random:

1. Compare counts and totals **by partition** (fiscal year, period, company code, document type, ledger).
2. Identify the partitions with differences.
3. Within those partitions, compare **key ranges** and then individual keys.
4. For the specific documents, inspect field values to find the pattern (shared date, user, type, status).
5. Trace the pattern to a filter, join, limit, or transformation step.

#### Reconciling Items

Not every difference is a defect. Document each category separately:

| Reconciling item | Typical explanation |
| --- | --- |
| Timing difference | Cutoff time differs between source count and extraction |
| Scope difference | Source figure includes a ledger, entity, or document type excluded by design |
| Parked or unposted items | Documents saved but not posted sit in different tables |
| Reversal pairs | Original and reversal both present, netting to zero |
| Currency translation | Local versus document currency fields |
| Rounding | Documented currency rounding rules |
| Archived data | Older records moved to archive storage |
| Known system adjustments | Automatic postings, such as foreign currency revaluation |

An unexplained residual is not a reconciling item. It must be investigated until explained.

### Representation Pitfalls That Corrupt Accuracy

| Issue | Description | Handling |
| --- | --- | --- |
| Leading zeros | Fixed-length identifiers (for example `0000001001`) converted to numbers lose padding and break joins | Load identifiers as text and never edit raw extracts in spreadsheet software |
| Debit/credit sign | Some systems store amounts as positives with a separate indicator | Derive a signed amount explicitly and test against totals |
| Trailing negative sign | Exports may show negatives as `1500.00-` | Detect and normalize during parsing |
| Date sentinels | Empty dates stored as `00000000` or `1900-01-01` | Treat as null, not as real dates |
| Currency decimals | Internal storage may assume two decimals regardless of the currency's real decimals | Apply the currency decimal rule before aggregating |
| Multiple ledgers | Parallel ledgers duplicate line items | Filter to one ledger or totals double-count |
| Encoding | Non-ASCII text corrupts under the wrong character set | Use UTF-8 and test with known special characters |
| Embedded delimiters | Free text contains separators or line breaks | Use quoting, safe delimiters, or a binary format |
| Time zones | Server time differs from user or reporting time | Record the source time zone and normalize |
| Precision | Floating-point conversion of large or high-precision amounts | Use decimal types |
| Case and whitespace | Key mismatches from trailing spaces or case differences | Trim and standardize keys without destroying the raw value |

### Practical Examples

#### SQL: Control Totals Comparison by Period

Assumed schema: `acct_line_extract(period, dr_cr, amount_local)` for the extract and `source_totals(period, total_debits, total_credits, line_count)` supplied from the source system.

```sql
WITH ext AS (
    SELECT period,
           COUNT(*) AS line_count,
           SUM(CASE WHEN dr_cr = 'S' THEN amount_local ELSE 0 END) AS total_debits,
           SUM(CASE WHEN dr_cr = 'H' THEN amount_local ELSE 0 END) AS total_credits
    FROM acct_line_extract
    GROUP BY period
)
SELECT s.period,
       s.line_count     AS src_lines,
       e.line_count     AS ext_lines,
       s.total_debits   - e.total_debits  AS debit_diff,
       s.total_credits  - e.total_credits AS credit_diff
FROM source_totals s
LEFT JOIN ext e ON e.period = s.period
WHERE e.period IS NULL
   OR s.line_count <> e.line_count
   OR s.total_debits  <> e.total_debits
   OR s.total_credits <> e.total_credits
ORDER BY s.period;
```

Any row returned is a period that fails reconciliation. The `LEFT JOIN` with `e.period IS NULL` also catches a period entirely absent from the extract. Debit and credit symbols (`S`/`H`) follow SAP-style conventions and differ by system. SQL dialects also differ, so adjust for the target database.

#### SQL: Header-Line Integrity in Both Directions

```sql
-- Lines with no header
SELECT 'orphan_line' AS issue, l.client, l.company_code, l.doc_no, l.fiscal_year
FROM acct_line_extract l
LEFT JOIN acct_header_extract h
       ON h.client = l.client AND h.company_code = l.company_code
      AND h.doc_no = l.doc_no AND h.fiscal_year  = l.fiscal_year
WHERE h.doc_no IS NULL
UNION ALL
-- Headers with no lines
SELECT 'header_without_lines', h.client, h.company_code, h.doc_no, h.fiscal_year
FROM acct_header_extract h
LEFT JOIN acct_line_extract l
       ON h.client = l.client AND h.company_code = l.company_code
      AND h.doc_no = l.doc_no AND h.fiscal_year  = l.fiscal_year
WHERE l.doc_no IS NULL;
```

Both directions matter: orphan lines suggest a missing header batch, while headers without lines suggest a missing line batch.

#### Python: Automated Reconciliation Report

```python
import io
import pandas as pd

lines = pd.read_csv(io.StringIO("""BELNR;PERIOD;SHKZG;DMBTR
0100000001;03;S;1500.00
0100000001;03;H;1500.00
0100000002;03;S;980.50
0100000002;03;H;980.00
0100000003;04;S;2000.00
0100000003;04;H;2000.00
"""), sep=";", dtype={"BELNR": str, "PERIOD": str, "SHKZG": str, "DMBTR": str})

source = pd.DataFrame({
    "PERIOD": ["03", "04"],
    "src_lines": [4, 2],
    "src_debits": ["2480.50", "2000.00"],
    "src_credits": ["2480.50", "2000.00"],
})

from decimal import Decimal
lines["amt"] = lines["DMBTR"].map(Decimal)

def agg(g):
    return pd.Series({
        "ext_lines": len(g),
        "ext_debits": sum(g.loc[g.SHKZG == "S", "amt"], Decimal(0)),
        "ext_credits": sum(g.loc[g.SHKZG == "H", "amt"], Decimal(0)),
    })

ext = lines.groupby("PERIOD").apply(agg).reset_index()
rec = source.merge(ext, on="PERIOD", how="outer")
rec["debit_diff"] = rec.apply(lambda r: Decimal(r.src_debits) - r.ext_debits, axis=1)
rec["credit_diff"] = rec.apply(lambda r: Decimal(r.src_credits) - r.ext_credits, axis=1)
print(rec[["PERIOD", "src_lines", "ext_lines", "debit_diff", "credit_diff"]].to_string(index=False))

doc_bal = lines.assign(s=lines.apply(lambda r: r.amt if r.SHKZG == "S" else -r.amt, axis=1)) \
               .groupby("BELNR")["s"].sum()
print(doc_bal[doc_bal != 0])
```

**Output**

```plaintext
PERIOD  src_lines  ext_lines debit_diff credit_diff
    03          4          4          0        0.50
    04          2          2          0.00        0.00

BELNR
0100000002    0.50
Name: s, dtype: object
```

Period 03 reconciles on counts and debits but fails on credits by 0.50, and the document-level test isolates document `0100000002` as the unbalanced item. The counts matched, which shows why row counts alone are insufficient: a value can be altered or truncated without changing the record count. Output formatting varies with the pandas version, and the `groupby.apply` behavior may differ across versions.

#### Python: Sequence Gap Detection

```python
import pandas as pd

nums = pd.Series([100001, 100002, 100003, 100007, 100008, 100012]).sort_values()
gap = nums.diff().fillna(1)
gaps = pd.DataFrame({"gap_start": nums.shift(1)[gap > 1] + 1,
                     "gap_end": nums[gap > 1] - 1})
print(gaps.astype(int).to_string(index=False))
print("missing:", int((nums.max() - nums.min() + 1) - len(nums)))
```

**Output**

```plaintext
 gap_start  gap_end
    100004   100006
    100009   100011
missing: 6
```

Six numbers are absent from the range. Each interval must be explained from number range settings, rollbacks, or archiving before any conclusion is drawn about deletion.

### Worked Example 1: Truncated Export Detected by Control Totals

**Scenario:** A GUI-based table export is used to pull accounts payable invoice lines for fiscal year 2026. The source system's count reports 842,300 invoice lines with a debit total of $61,480,200.00. The loaded file shows 500,000 lines.

**Completeness check:**

$$C = \frac{500{,}000}{842{,}300} \approx 0.5936 = 59.36\%$$



$$N_{missing} = 842{,}300 - 500{,}000 = 342{,}300$$

**Isolation:** Comparing counts by period shows periods 1 through 7 reconcile exactly and periods 8 through 12 are entirely absent. The extract contains exactly 500,000 rows, a round number.

**Root cause:** The export tool enforced a maximum row limit and stopped without an error message. The file looked normal and parsed cleanly.

**Resolution:** Re-extract in batches partitioned by fiscal period (for example, one extraction per period), reconcile each batch to source counts and totals, and document the limit in the extraction log.

**Interpretation:** [Inference] A suspiciously round row count in an extract is a common signature of a tool limit, though it is not proof. The periods affected here included year-end, which is the high-risk part of the population. Silent truncation would have biased any journal or invoice analysis toward earlier periods.

### Worked Example 2: Duplication From a Many-to-Many Join

**Scenario:** An analyst joins vendor invoices to a vendor bank-details table on vendor ID only. The source ledger total for the vendor population is $5,000,000.00. The joined extract totals $5,730,000.00.

$$5{,}730{,}000 - 5{,}000{,}000 = 730{,}000$$

**Cause:** The bank-details table holds multiple rows per vendor (one per bank account), so each invoice was repeated once per account. Invoices for vendors with several accounts were multiplied.

**Test:** Count rows per invoice key before and after the join:

```sql
SELECT invoice_id, COUNT(*) AS n
FROM joined_invoices
GROUP BY invoice_id
HAVING COUNT(*) > 1;
```

**Resolution:** Join to a deduplicated or filtered bank table (for example, the active primary account only), or aggregate bank details before joining. Re-run the totals and confirm the joined total returns to $5,000,000.00.

**Lesson:** An analysis total above the source total indicates duplication or double-counting, so reconciliation must flag differences in both directions. A joined dataset should be reconciled to the pre-join dataset before any further analysis.

### Worked Example 3: Currency Decimal Error

**Scenario:** An extract mixes USD and JPY amounts stored as numeric values with an implicit two-decimal convention. A JPY invoice appears as `150000.00` internally, but the real amount is 1,500 yen (the system divides by 100 for display using the currency's zero-decimal rule).

If the examiner sums the raw values across currencies without applying the decimal rule:

| Treatment | Value for this invoice |
| --- | --- |
| Raw stored value | 150,000.00 |
| Correct amount in yen | 1,500 |
| Overstatement factor | 100 |

**Impact:** Any amount-based test (Benford analysis, outlier detection, threshold testing) would be distorted for JPY records, producing false outliers.

**Detection:** Compare extract totals by currency to the source's totals by currency. The discrepancy appears only in zero-decimal currencies.

**Handling:** Apply the currency decimal configuration from the source system's currency table before aggregation, and record the rule in the extract documentation. [Inference] The exact storage convention is platform and release dependent, so confirm it from the system's data dictionary and a sample trace.

### Documentation and Evidence Requirements

A reconciliation workpaper should allow an independent reviewer to reperform the work.

| Element | Content |
| --- | --- |
| Extract identification | Evidence ID, file names, SHA-256 hashes, extraction date and time with time zone |
| Source and environment | System, release, client or organization, production or replica, replication lag |
| Extraction method | Query or script version, tool and version, parameters, account used |
| Population definition | Date field, statuses, ledgers, document types, inclusions and exclusions |
| Source control totals | Counts, debit and credit totals, hash totals, who produced them and when |
| Extract metrics | Same measures computed on the loaded data, with the script used |
| Differences | Each difference, its amount, cause, and resolution |
| Integrity checks | Orphans, duplicates, format and domain results |
| Sample trace | Items traced, results, and any deviations |
| Conclusion | Statement of whether the extract is complete and accurate for the intended purpose, with limitations |
| Review | Preparer and independent reviewer sign-off with dates |

**Hash verification supports integrity but not completeness.** A file hash proves the file has not changed since hashing. It says nothing about whether the file captured the full population. Both controls are needed.

### Special Situations

| Situation | Consideration |
| --- | --- |
| Data warehouse or lake as the source | The warehouse may have transformed, filtered, or lagged the data. Reconcile to the original system or its reports, not only to the warehouse |
| Delta or incremental extracts | Late-arriving data and physical deletions cause missed records. Use overlap windows, deletion flags, and periodic full reconciliation |
| Very large populations | Reconcile by partition and use hash totals by partition so differences can be localized quickly |
| Multiple source systems | Reconcile each to its own source, then reconcile across systems for intercompany or interface balances |
| Extracts supplied by the subject | Obtain independent confirmation, or re-extract under supervision, since the supplier could have altered or filtered the data |
| Unstructured data (email, documents) | Reconcile document counts and custodians to collection logs, test OCR accuracy on samples, and record search and processing exceptions (corrupt or password-protected files) |
| Cloud and API sources | Handle pagination and throttling, record API versions, and reconcile record counts against provider-reported totals where available |
| Archived or purged data | Confirm whether archived records fall inside the scope and obtain them separately |

### Common Pitfalls

- **Reconciling to a circular reference:** Using a count produced by the same query as the extract.
- **Counting only rows:** Row counts match even when amounts or fields are corrupted.
- **Checking only one direction:** Examining shortfalls but not excess totals from duplication.
- **Different population definitions:** The source count uses posting date while the extraction uses entry date, or vice versa.
- **Ignoring reversed, parked, and cancelled documents:** Excluding them without documenting the choice.
- **Trusting a clean-looking file:** Parsing without errors does not prove completeness.
- **Spreadsheet editing of raw files:** Silently drops leading zeros, converts dates, and truncates rows beyond the sheet limit.
- **Unexplained residuals dismissed as rounding:** Small differences may mask systematic mapping errors.
- **Reconciling once:** A re-extraction, a changed filter, or a new batch requires re-reconciliation.
- **Validating the warehouse but not the source:** Downstream transformations can hide defects.
- **Missing cutoff documentation:** Data changing during extraction produces an inconsistent snapshot.
- **Treating an anomaly as proof:** A reconciliation difference is an indicator requiring explanation, not evidence of manipulation. Behavior and storage conventions vary by system and release.

### Key Performance Indicators

| Metric | Purpose |
| --- | --- |
| Completeness rate $C = N_{extract}/N_{source}$ | Record-level coverage, target of 1 |
| Control total variance by period | Value-level accuracy |
| Count of unbalanced documents | Integrity of document structure |
| Orphan and header-without-line counts | Relationship integrity |
| Duplicate key count | Uniqueness |
| Field missingness rate $M$ and validity rate $V = N_{valid}/N$ | Field-level quality |
| Number of unexplained reconciling differences | Reconciliation closure |
| Percentage of extracts with independent source totals | Strength of the anchor |
| Percentage of extracts independently reperformed | Reliability of the evidence |
| Time from extraction to signed-off reconciliation | Process efficiency |

**Key Points**

- Completeness asks whether everything in scope is present, and accuracy asks whether what is present is correct. Both must be shown before analysis relies on the data.
- Reconcile to anchors that are independent of the extract: source-side control totals, the trial balance, subledger control accounts, bank records, and document number ranges.
- Test in both directions. Shortfalls indicate dropped records, while excesses indicate duplication.
- Use full composite keys for joins and uniqueness tests, and reconcile a dataset before and after every join.
- Row counts alone are insufficient. Compare amounts, balance documents, and roll forward account balances.
- Isolate differences by partition, then by key range, then by record, and document every reconciling item.
- Representation issues (leading zeros, signs, date sentinels, currency decimals, ledgers, encodings) corrupt accuracy silently.
- A file hash protects integrity over time but does not prove completeness.
- Document the reconciliation so an independent reviewer can reperform it.
- Differences are indicators requiring explanation, and unexplained residuals must be investigated.

**Conclusion**

An extract is trustworthy only to the extent that it has been reconciled to something outside itself. A disciplined approach defines the population precisely, captures independent control totals at the source, tests completeness and accuracy with count, value, structural, and relational checks, isolates and explains every difference, and documents the work for independent review. With this foundation in place, later analytics such as journal entry testing, Benford analysis, link analysis, and timeline reconstruction rest on data that can be defended to auditors, regulators, and courts.

**Related Topics**

- Information Produced by the Entity (IPE) Testing
- Data Extraction from ERP Tables
- Forensic Data Lifecycle from Acquisition to Reporting
- Data Cleansing, Normalization, and Entity Resolution
- Trial Balance and Subledger Reconciliation Techniques
- Document Sequence and Gap Analysis
- SQL and Python for Forensic Data Analysis
- Hash Verification and Chain of Custody
- Incremental Extraction and Change Data Capture Validation
- Data Quality Frameworks for Audit Analytics
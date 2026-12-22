## Analytics Tools including SQL, Python, R, ACL, and IDEA


### Overview

Forensic data analytics relies on a small set of tools, each with its own strengths. This item covers five common ones:

| Tool | Type | Core idea |
| --- | --- | --- |
| **SQL** (Structured Query Language) | Declarative language for relational databases | Describe the result set you want. The database engine decides how to compute it |
| **Python** | General-purpose programming language | Scripts and libraries (pandas, NumPy, scikit-learn, NetworkX) for data shaping, statistics, machine learning, and automation |
| **R** | Statistical programming language | Strong in statistics, sampling, and visualization, with packages for Benford analysis and audit sampling |
| **ACL** (Audit Command Language) | Command-driven audit analytics software | Pre-built audit commands (duplicates, gaps, stratify, summarize, join) with an automatic command log |
| **IDEA** (CaseWare IDEA) | Menu-driven audit analytics software | Imports data into its own database and applies pre-built audit functions, with a recorded history of every operation |

Tool selection is part of methodology. The same duplicate-payment test can be built in all five tools. The choice affects reproducibility, audit trail quality, scalability, cost, and how easily a reviewer or opposing expert can re-perform the work.

[Inference] Vendor branding, packaging, and features of commercial tools change over time. ACL has been marketed under several corporate names, and IDEA is a CaseWare product. Verify the current product name, edition, version, and capabilities before relying on specific features.

### Why It Matters

- **Population coverage:** Analytics tools can test 100% of a population, while manual review is limited to samples.
- **Speed and repeatability:** A saved script or command sequence can be re-run on a refreshed extract or by an independent reviewer.
- **Evidence quality:** A tool that records each step supports the claim that results are reproducible.
- **Fit to question:** Rule-based tests, statistical tests, text matching, network analysis, and machine learning each suit different tools.
- **Risk of tool error:** A wrong join, a mishandled data type, or a misunderstood default can create false findings or hide real ones.

### Tool Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 390" width="880" height="390" role="img">
<title>Analytics Tool Roles (svg_diagram)</title>
<rect x="0" y="0" width="880" height="390" fill="#ffffff" />
<text x="440" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Analytics Tool Roles (svg_diagram)</text>
<rect x="10" y="60" width="170" height="230" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="95" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">Reconciled Extracts</text>
<text x="95" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">CSV, Parquet, database</text>
<text x="95" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Raw copy kept untouched</text>
<text x="95" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">File hashes recorded</text>
<text x="95" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e3a8a">Control totals tied out</text>
<rect x="300" y="50" width="270" height="75" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="435" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#78350f">SQL</text>
<text x="435" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Filter, join, aggregate, window functions</text>
<text x="435" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#78350f">Data shaping at scale, close to the data</text>
<rect x="300" y="140" width="270" height="75" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="435" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">Python / R</text>
<text x="435" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Statistics, fuzzy matching, networks, ML</text>
<text x="435" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Custom logic, charts, notebooks</text>
<rect x="300" y="230" width="270" height="75" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="435" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#831843">ACL / IDEA</text>
<text x="435" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#831843">Pre-built audit commands, low code</text>
<text x="435" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#831843">Built-in command log or history trail</text>
<rect x="690" y="60" width="180" height="230" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="780" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#4c1d95">Workpapers</text>
<text x="780" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Scripts and logs saved</text>
<text x="780" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Parameters recorded</text>
<text x="780" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Results reviewed</text>
<text x="780" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Exhibits and evidence IDs</text>
<line x1="180" y1="175" x2="298" y2="90" stroke="#374151" stroke-width="2" marker-end="url(#arr5)" />
<line x1="180" y1="175" x2="298" y2="178" stroke="#374151" stroke-width="2" marker-end="url(#arr5)" />
<line x1="180" y1="175" x2="298" y2="268" stroke="#374151" stroke-width="2" marker-end="url(#arr5)" />
<line x1="570" y1="90" x2="688" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#arr5)" />
<line x1="570" y1="178" x2="688" y2="178" stroke="#374151" stroke-width="2" marker-end="url(#arr5)" />
<line x1="570" y1="268" x2="688" y2="210" stroke="#374151" stroke-width="2" marker-end="url(#arr5)" />
<rect x="10" y="325" width="860" height="50" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="440" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7f1d1d">Common controls for every tool: source data never modified, steps saved, versions recorded, independent re-performance</text>
<text x="440" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Tools are often combined: SQL to shape data, Python or R for statistics, ACL or IDEA for logged audit tests</text>
</svg>

### Selection Criteria

| Criterion | SQL | Python | R | ACL | IDEA |
| --- | --- | --- | --- | --- | --- |
| Learning curve | Moderate | Moderate to steep | Moderate to steep | Low to moderate | Low |
| Interface | Query editor | Code, notebooks | Code, notebooks | Command line and scripts | Menus and wizards |
| Scale | Very large, in the database | Large (memory-bound unless using out-of-core libraries) | Large (memory-bound by default) | Large file handling by design | Large file handling by design |
| Built-in audit tests | None (you write them) | None (libraries available) | Packages for Benford and sampling | Extensive native commands | Extensive native functions |
| Statistics and machine learning | Limited | Excellent | Excellent | Limited | Limited |
| Text and fuzzy matching | Limited and dialect-specific | Excellent | Excellent | Basic fuzzy functions | Fuzzy duplicate and grouping features |
| Automatic audit trail | Query logs depend on the platform | Only if you build it (version control, logging) | Only if you build it | Command log built in | History recorded per database |
| Reproducibility | High (saved queries) | High (versioned scripts, locked environment) | High (versioned scripts, locked environment) | High (saved scripts and logs) | High (history and scripts) |
| Cost model | Often free or part of the database | Free, open source | Free, open source | Commercial licence | Commercial licence |
| Reviewer familiarity in audit teams | Common | Growing | Growing | Common in audit | Common in audit |

[Inference] Costs, licensing, and record limits of commercial products vary by edition and contract.

**Other tools often used alongside these:** spreadsheets with Power Query for small data sets, business intelligence tools (Power BI, Tableau) for visualization, workflow tools (for example Alteryx) for visual pipelines, link-analysis software for relationship charts, and e-discovery platforms for email and document review. A spreadsheet is a weak choice for primary forensic analysis because of row limits, silent type conversion, and poor change tracking.

### Task-to-Tool Mapping

| Forensic task | Strong fits | Notes |
| --- | --- | --- |
| Joining header and line items, filtering populations | SQL, ACL, IDEA, Python, R | SQL is usually the most direct for large relational data |
| Duplicate payment or invoice detection | All five | Normalize identifiers first |
| Gap and sequence analysis | SQL (`LAG`), ACL (`GAPS`), IDEA (gaps detection), Python, R | Explain legitimate causes before concluding |
| Benford's Law tests | ACL, IDEA, Python, R | See formulas below |
| Stratification and aging | ACL, IDEA, SQL, Python, R | Useful for threshold and concentration analysis |
| Outlier and statistical anomaly detection | Python, R | ACL and IDEA offer basic statistics |
| Fuzzy matching of vendors to employees | Python, R, IDEA, ACL | Review every candidate manually |
| Network and link analysis | Python (NetworkX), R (igraph) | Shared bank accounts, addresses, phone numbers |
| Audit sampling (attribute, monetary unit) | ACL, IDEA, R, Python | Record the design and the selection seed |
| Text analytics | Python, R | Search and entity extraction on communications |
| Timeline reconstruction | Python, R, SQL | Normalize time zones first |
| Continuous monitoring | SQL, Python, ACL or IDEA scripting | Needs scheduling and exception handling |

### Reference Dataset Used in Examples

Several examples below use the same six-row invoice table. Assume an approval limit of $10,000, and that invoices below the limit need no second approval.

| invoice_id | vendor_id | invoice_date | amount | entered_by |
| --- | --- | --- | --- | --- |
| 1 | V1 | 2026-03-01 | 4,900.00 | JSMITH |
| 2 | V1 | 2026-03-02 | 4,800.00 | JSMITH |
| 3 | V1 | 2026-03-03 | 4,950.00 | JSMITH |
| 4 | V2 | 2026-03-01 | 12,000.00 | AREYES |
| 5 | V3 | 2026-03-04 | 3,000.00 | MCRUZ |
| 6 | V3 | 2026-03-20 | 3,100.00 | MCRUZ |

The test is **split-invoice detection**. For each invoice below the limit, sum the amounts the same user entered for the same vendor within a 7-day window. Flag the invoice if the sum exceeds the limit and at least two invoices are involved.

### SQL

#### Strengths and Role

SQL works directly in the database or on a loaded replica. It is the natural tool for joins across large tables, set-based tests, and reconciliation queries. Its weaknesses are limited statistics, dialect differences, and awkward text matching.

#### Core Constructs for Forensic Work

| Construct | Use |
| --- | --- |
| `JOIN` (inner, left) and anti-join (`LEFT JOIN ... WHERE key IS NULL`) | Link tables, find orphans and unmatched records |
| `GROUP BY` / `HAVING` | Duplicates, summaries, concentration |
| Window functions (`LAG`, `LEAD`, `ROW_NUMBER`, `SUM() OVER`) | Gaps, running totals, ranking within groups |
| Common table expressions (`WITH`) | Readable multi-step logic |
| `CASE` | Debit/credit sign handling, flags |
| Set operators (`UNION`, `EXCEPT`) | Compare populations |
| String and date functions | Normalization, weekday tests (dialect-specific) |

#### Dialect Differences

| Task | PostgreSQL | SQL Server | Oracle | MySQL |
| --- | --- | --- | --- | --- |
| Date minus 7 days | `d - 7` or `d - INTERVAL '7 days'` | `DATEADD(day,-7,d)` | `d - 7` | `DATE_SUB(d, INTERVAL 7 DAY)` |
| Weekday | `EXTRACT(DOW FROM d)` (0 = Sunday) | `DATEPART(weekday,d)` (depends on `DATEFIRST`) | `TO_CHAR(d,'D')` (depends on NLS settings) | `DAYOFWEEK(d)` (1 = Sunday) |
| Regex replace | `REGEXP_REPLACE(s,'[^A-Za-z0-9]','','g')` | No native regex (use nested `REPLACE` or CLR) | `REGEXP_REPLACE(s,'[^A-Za-z0-9]','')` | `REGEXP_REPLACE(s,'[^A-Za-z0-9]','')` (MySQL 8+) |
| Natural log | `LN(x)` | `LOG(x)` | `LN(x)` | `LN(x)` |

Verify syntax against the database in use.

#### Example: Split Invoices

```sql
CREATE TABLE invoice (
    invoice_id   INT,
    vendor_id    VARCHAR(10),
    invoice_date DATE,
    amount       DECIMAL(12,2),
    entered_by   VARCHAR(20)
);

INSERT INTO invoice VALUES
 (1,'V1','2026-03-01', 4900.00,'JSMITH'),
 (2,'V1','2026-03-02', 4800.00,'JSMITH'),
 (3,'V1','2026-03-03', 4950.00,'JSMITH'),
 (4,'V2','2026-03-01',12000.00,'AREYES'),
 (5,'V3','2026-03-04', 3000.00,'MCRUZ'),
 (6,'V3','2026-03-20', 3100.00,'MCRUZ');

-- PostgreSQL syntax
SELECT a.invoice_id, a.vendor_id, a.entered_by, a.invoice_date, a.amount,
       SUM(b.amount) AS sum_7d,
       COUNT(*)      AS cnt_7d
FROM invoice a
JOIN invoice b
  ON  b.vendor_id    = a.vendor_id
  AND b.entered_by   = a.entered_by
  AND b.invoice_date <= a.invoice_date
  AND b.invoice_date >  a.invoice_date - 7
WHERE a.amount < 10000
GROUP BY a.invoice_id, a.vendor_id, a.entered_by, a.invoice_date, a.amount
HAVING SUM(b.amount) > 10000
   AND COUNT(*) >= 2;
```

**Output**

```plaintext
 invoice_id | vendor_id | entered_by | invoice_date | amount  |  sum_7d  | cnt_7d
------------+-----------+------------+--------------+---------+----------+--------
          3 | V1        | JSMITH     | 2026-03-03   | 4950.00 | 14650.00 |      3
```

Three sub-limit invoices to one vendor by one user within three days total $14,650, which exceeds the $10,000 limit. The self-join is portable. A windowed `SUM(...) OVER (PARTITION BY ... ORDER BY ... RANGE ...)` is an alternative where the dialect supports range frames on dates.

#### Example: Duplicate Payments With Normalized Invoice Numbers

```sql
-- PostgreSQL syntax
WITH norm AS (
    SELECT payment_id, vendor_id, amount, pay_date,
           UPPER(REGEXP_REPLACE(invoice_no, '[^A-Za-z0-9]', '', 'g')) AS inv_norm
    FROM payment
)
SELECT vendor_id, inv_norm, amount,
       COUNT(*)      AS n,
       MIN(pay_date) AS first_paid,
       MAX(pay_date) AS last_paid
FROM norm
GROUP BY vendor_id, inv_norm, amount
HAVING COUNT(*) > 1
ORDER BY n DESC, amount DESC;
```

Normalization catches variants such as `INV-001` and `INV001`. Without it, an exact-match test misses the most common duplicate pattern.

#### Example: Gap Detection With `LAG`

```sql
SELECT prev_no + 1 AS gap_start,
       doc_no - 1  AS gap_end
FROM (
    SELECT doc_no,
           LAG(doc_no) OVER (ORDER BY doc_no) AS prev_no
    FROM fi_document
    WHERE company_code = '1000' AND fiscal_year = 2026
) s
WHERE doc_no - prev_no > 1;
```

#### Example: Benford First-Digit Distribution

```sql
-- Assumes amounts >= 1. Portable log: LN(x)/LN(10).
WITH d AS (
    SELECT CAST(SUBSTRING(CAST(FLOOR(ABS(amount)) AS VARCHAR(30)), 1, 1) AS INT) AS digit
    FROM payment
    WHERE ABS(amount) >= 1
),
c AS (
    SELECT digit, COUNT(*) AS obs FROM d GROUP BY digit
)
SELECT digit,
       obs,
       obs * 1.0 / SUM(obs) OVER ()  AS obs_share,
       LN(1.0 + 1.0 / digit) / LN(10) AS expected_share
FROM c
ORDER BY digit;
```

Amounts below 1 need separate handling. Cast and substring functions vary by dialect.

#### Performance and Safety Practices

- Select named columns, not `SELECT *`.
- Filter early on indexed columns and inspect the plan (`EXPLAIN`).
- Test join keys for uniqueness before joining, and compare row counts before and after each join.
- Use a read-only account on a replica or reporting copy, never a write-capable production login.
- Store queries in version control with a header recording purpose, author, date, and source system.

### Python

#### Strengths and Role

Python covers the entire analytical chain: loading, cleansing, statistics, fuzzy matching, graph analysis, machine learning, visualization, and automation. It requires deliberate reproducibility practices because it has no built-in audit log.

#### Key Libraries

| Library | Use |
| --- | --- |
| `pandas` | Tabular data, grouping, merging, time-window operations |
| `numpy`, `scipy`, `statsmodels` | Numerical work, statistical tests |
| `decimal` | Exact decimal arithmetic for money |
| `scikit-learn` | Clustering, isolation forest, classification |
| `rapidfuzz`, `recordlinkage`, `difflib` (standard library) | Fuzzy matching and record linkage |
| `networkx` | Link and network analysis |
| `sqlalchemy`, `duckdb` | Database access, SQL over local CSV and Parquet files |
| `pyarrow` | Parquet files, efficient storage |
| `matplotlib`, `plotly` | Charts |
| `openpyxl` | Read and write Excel workbooks |
| `hashlib`, `logging` | File hashes and run logs |

#### Data Loading Rules

```python
import pandas as pd

# Keep identifiers as text so leading zeros survive
df = pd.read_csv("bkpf_2026.csv", sep=";", dtype=str, encoding="utf-8")

# Convert amounts deliberately, and parse dates with an explicit format
df["amount"] = df["amount"].str.replace(",", "", regex=False).astype(float)
df["posting_date"] = pd.to_datetime(df["posting_date"], format="%Y%m%d", errors="coerce")
```

For monetary totals in formal work, use `decimal.Decimal` or integer minor units rather than binary floating point. Floating-point sums can differ from source totals in the last digits.

#### Example: Split Invoices

```python
import pandas as pd

inv = pd.DataFrame({
    "invoice_id": [1, 2, 3, 4, 5, 6],
    "vendor_id": ["V1", "V1", "V1", "V2", "V3", "V3"],
    "invoice_date": pd.to_datetime(["2026-03-01", "2026-03-02", "2026-03-03",
                                    "2026-03-01", "2026-03-04", "2026-03-20"]),
    "amount": [4900.0, 4800.0, 4950.0, 12000.0, 3000.0, 3100.0],
    "entered_by": ["JSMITH", "JSMITH", "JSMITH", "AREYES", "MCRUZ", "MCRUZ"],
})
LIMIT = 10000

parts = []
for _, g in inv.groupby(["vendor_id", "entered_by"]):
    g = g.sort_values("invoice_date").set_index("invoice_date")
    g["sum_7d"] = g["amount"].rolling("7D").sum()
    g["cnt_7d"] = g["amount"].rolling("7D").count()
    parts.append(g.reset_index())
res = pd.concat(parts)

flag = res[(res.amount < LIMIT) & (res.sum_7d > LIMIT) & (res.cnt_7d >= 2)]
print(flag[["invoice_id", "vendor_id", "entered_by", "invoice_date",
            "amount", "sum_7d", "cnt_7d"]].to_string(index=False))
```

**Output**

```plaintext
 invoice_id vendor_id entered_by invoice_date  amount   sum_7d  cnt_7d
          3        V1     JSMITH   2026-03-03  4950.0  14650.0     3.0
```

The result matches the SQL result. Agreement between two independent implementations is a useful validation technique. Column spacing varies with the pandas version.

#### Example: Duplicate Payments

```python
import pandas as pd

pay = pd.DataFrame({
    "payment_id": [1, 2, 3, 4, 5, 6, 7],
    "vendor_id": ["V1", "V1", "V2", "V3", "V3", "V3", "V2"],
    "invoice_no": ["INV-001", "INV001", "INV-777", "A/55", "A55", "A55", "INV-778"],
    "amount": [5000.0, 5000.0, 1200.50, 800.0, 800.0, 800.0, 1200.50],
    "pay_date": pd.to_datetime(["2026-03-01", "2026-03-05", "2026-03-02", "2026-03-03",
                                "2026-03-10", "2026-03-15", "2026-03-04"]),
})

pay["inv_norm"] = pay["invoice_no"].str.upper().str.replace(r"[^A-Z0-9]", "", regex=True)
key = ["vendor_id", "inv_norm", "amount"]
grp = pay.groupby(key)
pay["dup_rank"] = grp.cumcount()
dups = pay[grp["payment_id"].transform("count") > 1]
excess = pay[pay["dup_rank"] > 0]

print(dups[["payment_id", "vendor_id", "inv_norm", "amount", "pay_date"]].to_string(index=False))
print("Potential overpayment:", excess["amount"].sum(), "across", dups.groupby(key).ngroups, "groups")
```

**Output**

```plaintext
 payment_id vendor_id inv_norm  amount   pay_date
          1        V1   INV001  5000.0 2026-03-01
          2        V1   INV001  5000.0 2026-03-05
          4        V3      A55   800.0 2026-03-03
          5        V3      A55   800.0 2026-03-10
          6        V3      A55   800.0 2026-03-15
Potential overpayment: 6600.0 across 2 groups
```

The exposure is $5{,}000 + 2 \times 800 = 6{,}600$. [Inference] These are candidates only. Legitimate recurring charges or credit-and-rebill sequences can produce the same pattern, so each group requires source-document review.

#### Example: Link Analysis for Shared Bank Accounts

```python
import networkx as nx

links = [("V1", "BANK-111"), ("E7", "BANK-111"),
         ("V2", "BANK-222"),
         ("V3", "BANK-333"), ("E9", "BANK-333"), ("V4", "BANK-333")]
G = nx.Graph()
G.add_edges_from(links)

for comp in nx.connected_components(G):
    ids = sorted(comp)
    has_vendor = any(n.startswith("V") for n in ids)
    has_employee = any(n.startswith("E") for n in ids)
    if has_vendor and has_employee:
        print(ids)
```

**Output**

```plaintext
['BANK-111', 'E7', 'V1']
['BANK-333', 'E9', 'V3', 'V4']
```

Two clusters connect vendor records to employee records through a shared bank account. A shared account is an indicator, not proof of a relationship. Joint accounts, payroll processors, and data-entry errors can all create such links.

#### Example: Outlier Scoring With Isolation Forest

```python
from sklearn.ensemble import IsolationForest

X = df[["amount", "hour_of_day", "days_to_period_end"]]
model = IsolationForest(n_estimators=200, contamination="auto", random_state=42)
df["score"] = model.fit(X).decision_function(X)
suspects = df.nsmallest(50, "score")
```

Unsupervised scores rank records for review and do not identify fraud. Fix the random seed, record library versions, and document which fields and scaling were used. Treat the top-ranked items as a prioritized review list.

#### Reproducibility Practices

- Record `python --version` and a locked dependency list (for example `pip freeze > requirements.txt`).
- Fix random seeds for any sampling or machine learning step.
- Keep raw, processed, and output data in separate folders, and never overwrite raw files.
- Write results from scripts, not from manual edits.
- Log inputs (file name, SHA-256 hash, row count), parameters, and outputs for each run.
- Store scripts in version control and have a second person re-run them.

### R

#### Strengths and Role

R is built around statistics and data analysis. It is well suited to sampling design, distribution testing, and publication-quality graphics, and R Markdown or Quarto documents combine code, results, and narrative in one reproducible file.

#### Key Packages

| Package | Use |
| --- | --- |
| `dplyr`, `tidyr`, `readr`, `stringr` (tidyverse) | Data shaping, parsing, text cleaning |
| `data.table` | Fast operations on large tables |
| `lubridate` | Date handling |
| `stringdist` | Fuzzy string distance |
| `benford.analysis` | Benford's Law testing and reporting |
| `jfa` | Audit sampling (including monetary unit sampling) and evaluation |
| `igraph` | Network analysis |
| `ggplot2` | Charts |
| `renv` | Locked, reproducible package environments |
| `rmarkdown`, `quarto` | Reproducible reports |

#### Example: Duplicate Payments With the Tidyverse

```r
library(readr)
library(dplyr)
library(stringr)

pay <- read_csv("payments.csv", col_types = cols(.default = col_character())) |>
  mutate(amount = as.numeric(amount))

dups <- pay |>
  mutate(inv_norm = str_to_upper(str_replace_all(invoice_no, "[^A-Za-z0-9]", ""))) |>
  group_by(vendor_id, inv_norm, amount) |>
  filter(n() > 1) |>
  ungroup()
```

Reading every column as character first keeps identifiers intact. Convert only the columns that need numeric or date types.

#### Example: Benford Test in Base R

```r
obs <- c(200, 120, 100, 90, 80, 70, 60, 50, 230)   # counts of leading digits 1 to 9
p   <- log10(1 + 1 / (1:9))                          # Benford expected proportions
chisq.test(obs, p = p)
```

`chisq.test` returns a chi-square statistic of about 799 on 8 degrees of freedom, with a p-value far below 0.001. The statistical result is identical to the Python example in the Statistical Tests section below.

#### Audit Sampling Note

For monetary unit sampling with a Poisson assumption, zero expected errors, tolerable misstatement rate $\theta$, and risk of incorrect acceptance $\alpha$, the required sample size is approximately:

$$n = \left\lceil \frac{-\ln(\alpha)}{\theta} \right\rceil$$

For $\theta = 0.03$ and $\alpha = 0.05$, $n = \lceil 2.9957 / 0.03 \rceil = \lceil 99.86 \rceil = 100$. The sampling interval is population value divided by sample size, so a $40,000,000 population gives an interval of $400,000. Packages such as `jfa`, and the sampling functions in ACL and IDEA, implement these designs. Follow the engagement's sampling methodology and record the design, parameters, and selection seed.

### Statistical Tests Used Across Tools

#### Benford's Law

**Benford's Law** states that in many naturally occurring financial data sets, the leading digit $d$ appears with probability:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d = 1,\dots,9$$

so $P(1) \approx 30.1\%$ and $P(9) \approx 4.6\%$. Three common measures of departure are:

$$\chi^2 = \sum_{d=1}^{9}\frac{(O_d - E_d)^2}{E_d}$$



$$MAD = \frac{1}{9}\sum_{d=1}^{9}\left|\frac{O_d}{N} - P(d)\right|$$



$$z_d = \frac{\left|\,p_{o,d} - p_{e,d}\,\right| - \frac{1}{2N}}{\sqrt{\dfrac{p_{e,d}(1-p_{e,d})}{N}}}$$

With 8 degrees of freedom, the 5% critical value of $\chi^2$ is about 15.51. Chi-square becomes oversensitive for very large $N$, so MAD is commonly used alongside it. Commonly cited guideline bands for first-digit MAD are 0 to 0.006 (close conformity), 0.006 to 0.012 (acceptable), 0.012 to 0.015 (marginal), and above 0.015 (nonconformity). Treat these as rules of thumb, not standards. Benford testing suits data that spans several orders of magnitude and is not assigned or capped (for example, assigned account numbers or amounts capped by policy may not conform).

```python
import numpy as np
import pandas as pd

obs = pd.Series([200, 120, 100, 90, 80, 70, 60, 50, 230], index=range(1, 10))
n = obs.sum()
p = pd.Series({d: np.log10(1 + 1 / d) for d in range(1, 10)})
exp = n * p

chi2 = ((obs - exp) ** 2 / exp).sum()
mad = (obs / n - p).abs().mean()
z = ((obs / n - p).abs() - 1 / (2 * n)) / np.sqrt(p * (1 - p) / n)

print("chi-square:", round(float(chi2)), "(critical value 15.51 at 5%, 8 df)")
print("MAD:", round(float(mad), 4))
print("z (digit 9):", round(float(z[9]), 1))
```

**Output**

```plaintext
chi-square: 799 (critical value 15.51 at 5%, 8 df)
MAD: 0.0422
z (digit 9): 27.8
```

Digit 9 appears in 23.0% of 1,000 records against an expected 4.6%. The pattern is consistent with amounts clustering just below a round limit. This is an indicator for targeted follow-up, not proof of fraud. ACL (`BENFORD`), IDEA (Benford's Law function), and the R `benford.analysis` package produce comparable tests.

#### Outlier Measures

For observations $x_i$ with mean $\bar{x}$ and standard deviation $s$:

$$z_i = \frac{x_i - \bar{x}}{s}$$

Because outliers inflate $s$, a robust alternative uses the median and the median absolute deviation $\text{MAD}_{med} = \text{median}(|x_i - \tilde{x}|)$:

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}_{med}}$$

where values with $|M_i| > 3.5$ are commonly flagged. The abbreviation "MAD" is used in this item both for the Benford mean absolute deviation and for the median absolute deviation, so label which one is meant in workpapers. The interquartile range rule flags values below $Q_1 - 1.5\,IQR$ or above $Q_3 + 1.5\,IQR$.

#### Multiple Testing

If $k$ independent tests each use significance level $\alpha$, the probability of at least one false positive is:

$$P = 1 - (1-\alpha)^k$$

For $k = 20$ and $\alpha = 0.05$, $P \approx 0.64$. Running many tests and reporting only the hits inflates false positives, so record every test performed, including those that produced nothing.

### ACL

#### Overview

ACL is a command-driven audit analytics package. Its main characteristics are:

- **Project structure:** A project file contains table layouts (definitions that point to the source data), views, scripts, and a log.
- **Read-only treatment of source data:** Commands read the source through the table layout and write results to new tables or files, which leaves the source data unchanged.
- **Command log:** Each command executed, with parameters and record counts, is written to the log. The log is a built-in audit trail that can be saved with the workpapers.
- **Data access:** Connects to text files, Excel, databases through ODBC, and many ERP exports. Field definitions (data type, length, format) are set in the table layout, so check them against the data dictionary.
- **Scripting:** Commands can be saved as scripts for repeatable runs, and parameters can be exposed for reuse.

[Inference] Related automation and results-management platforms from the same vendor family may be available, and their names and features change. Verify what the licensed edition includes.

#### Common Commands

| Command | Purpose | Forensic use |
| --- | --- | --- |
| `OPEN` | Open a table | Select the data to analyze |
| `COUNT`, `TOTAL`, `STATISTICS` | Record count, field totals, descriptive statistics | Control totals and profiling |
| `FILTER` / `SET FILTER` / `IF` clause | Limit the records processed | Population definition |
| `EXTRACT` | Copy records to a new table | Create exception or sub-populations |
| `SUMMARIZE` | Group and subtotal | Totals by vendor, user, account |
| `CLASSIFY` | Count and total by a character key | Distribution by category |
| `STRATIFY` | Distribute by numeric intervals | Value bands, threshold clustering |
| `AGE` | Age by date | Aged receivables, stale items |
| `DUPLICATES` | Find duplicate keys | Duplicate invoices and payments |
| `GAPS` | Find missing sequence numbers | Missing documents or checks |
| `JOIN` / `RELATE` | Combine or link tables | Vendor-to-employee, header-to-line |
| `BENFORD` | Digit analysis | Fabricated or manipulated amounts |
| `SAMPLE` | Record and monetary unit sampling | Substantive and attribute testing |
| `FUZZYDUP` / fuzzy functions | Near-duplicate text and values | Variant vendor names |
| `SORT`, `INDEX` | Order data | Preparation for other commands |
| Computed fields | Derived values | Weekday flags, ratios, normalized keys |

#### Example Script

```plaintext
COMMENT === Duplicate invoices: same vendor, invoice number, amount ===
OPEN AP_Invoice
DUPLICATES ON Vendor_No Invoice_No Amount OTHER Invoice_Date Entered_By PRESORT TO "Dup_Invoices" OPEN

COMMENT === Missing invoice sequence numbers ===
OPEN AP_Invoice
GAPS ON Invoice_Seq PRESORT TO "Invoice_Gaps" OPEN

COMMENT === Weekend postings (ACL DOW: Sunday = 1, Saturday = 7) ===
OPEN GL_Entries
EXTRACT RECORD IF DOW(Post_Date) = 1 OR DOW(Post_Date) = 7 TO "Weekend_Postings"

COMMENT === Amounts just below a 10,000 approval limit ===
OPEN AP_Invoice
EXTRACT RECORD IF Amount >= 9500 AND Amount < 10000 TO "Near_Limit"

COMMENT === Leading-digit analysis ===
OPEN AP_Invoice
BENFORD ON Amount LEADING 1

COMMENT === Totals by vendor ===
OPEN AP_Invoice
SUMMARIZE ON Vendor_No SUBTOTAL Amount PRESORT TO "Vendor_Totals" OPEN
```

Exact syntax, option names, and function behavior (for example `DOW` numbering) vary by product version, so confirm against the installed version's help before relying on a script.

#### Practical Points

- Verify the table layout against the source: field length, data type, date format, and decimal places.
- Run `COUNT` and `TOTAL` first and tie them to source control totals before any test.
- Save the log with the workpaper, and label scripts with purpose, author, date, and source.
- Join behavior (matched, unmatched, many-to-many) changes row counts, so reconcile counts after every join.

### IDEA

#### Overview

IDEA (CaseWare IDEA) is a menu-driven audit analytics package. Its main characteristics are:

- **Import to its own database format:** Source files (delimited text, Excel, report-format print files, PDF, XML, ODBC sources) are imported into IDEA databases. The original files are not modified.
- **History trail:** Each operation applied to a database is recorded in its history and properties, which supports re-performance and review.
- **Pre-built audit functions:** Duplicate key detection and exclusion, gaps detection, summarization, stratification, aging, Benford's Law, join and compare databases, append, extraction, and sampling (random, systematic, attribute, monetary unit).
- **Field and equation editor:** Computed fields and filter criteria are written in IDEA's equation syntax.
- **Scripting:** IDEAScript supports repeatable automation. [Inference] Newer versions may add other scripting options, so verify what the installed version supports.
- **Fuzzy features:** Fuzzy duplicate and fuzzy grouping functions help with variant names and addresses.

#### Typical Workflow

1. Import the file with the Import Assistant. Verify field types, lengths, and record count against the source control totals.
2. Run a record count and field statistics, and compare to the source.
3. Apply the pre-built function for the test (for example duplicate key detection on vendor number, invoice number, and amount).
4. Review the result database and add comments and criteria as needed.
5. Export the exception list and keep the database history with the workpaper.

#### Example Criteria

For a near-limit extraction, a direct extraction on the invoice database with this criteria:

```plaintext
AMOUNT >= 9500 .AND. AMOUNT < 10000
```

selects invoices just below a $10,000 limit. Equation syntax uses dotted logical operators. Function names and menu paths differ by version, so confirm in the installed product.

#### Practical Points

- Check import specifications for each field. Fixed-width and report-format imports are prone to misaligned columns.
- Keep identifiers as character fields so leading zeros survive.
- Document join type (for example, matches only versus all records in the primary file), and reconcile row counts before and after.
- Save the history and an export of results. A database can be re-created from the source and the recorded steps.

### Cross-Tool Equivalents

| Test | SQL | Python (pandas) | R (dplyr) | ACL | IDEA |
| --- | --- | --- | --- | --- | --- |
| Duplicates | `GROUP BY ... HAVING COUNT(*)>1` | `duplicated(keep=False)` or `groupby().transform('count')` | `group_by() |> filter(n()>1)` | `DUPLICATES ON` | Duplicate Key Detection |
| Gaps | `LAG()` and compare | `Series.diff()` | `diff()` | `GAPS ON` | Gaps Detection |
| Totals by group | `GROUP BY` and `SUM` | `groupby().sum()` | `group_by() |> summarise()` | `SUMMARIZE` | Summarization |
| Value bands | `CASE` or `WIDTH_BUCKET` (where available) | `pd.cut` | `cut()` | `STRATIFY` | Stratification |
| Join two tables | `JOIN` | `merge` | `left_join`, `inner_join` | `JOIN` / `RELATE` | Join Databases |
| Benford | Manual query | Manual or library | `benford.analysis` | `BENFORD` | Benford's Law function |
| Sampling | `ORDER BY` random function (limited) | `sample`, custom MUS code | `jfa` and base R | `SAMPLE` | Sampling functions |
| Audit trail | Query and platform logs | Script, log, version control | Script, log, version control | Command log | Database history |

### Combining Tools

```mermaid
flowchart TD
    A[Define Test and Data Volume] --> B{Large relational data in a database}
    B -->|Yes| C[SQL to filter, join, aggregate]
    B -->|No| D[Load extract directly]
    C --> E{Statistics, fuzzy match, network, or ML needed}
    D --> E
    E -->|Yes| F[Python or R with saved scripts]
    E -->|No| G{Audit team standard is ACL or IDEA}
    G -->|Yes| H[ACL or IDEA with command log or history]
    G -->|No| F
    F --> I[Independent re-performance using a second method]
    H --> I
    I --> J{Results agree}
    J -->|No| K[Investigate logic, data types, joins]
    K --> E
    J -->|Yes| L[Archive scripts, logs, hashes, parameters]
```

**Common combinations:**

- SQL shapes and reconciles the population, then Python or R handles statistics, matching, and charts.
- ACL or IDEA runs the standard audit tests with logged steps, and Python or R handles specialized analytics (fuzzy matching, network analysis, machine learning).
- A second tool re-performs the key test as an independent check (for example, SQL result versus ACL result).

### Tool Validation and Quality Control

Because findings depend on tool behavior, validate tools for their use:

| Control | Description |
| --- | --- |
| Known-answer test | Run the test on a small file with planted duplicates, gaps, and outliers and confirm every planted item is found and nothing else |
| Control total tie-out | Compare record counts and amount totals after load, join, and filter steps |
| Independent re-performance | Implement the key test a second way, for example SQL versus Python, or ACL versus R |
| Version recording | Record software, library, and operating system versions in the workpaper |
| Locked environments | Pin dependency versions (`requirements.txt`, `renv.lock`) so results can be reproduced later |
| Peer review | A second person reviews scripts, parameters, and results before conclusions are drawn |
| Change control for scripts | Version control with comments on each change |
| Documentation of defaults | Record tool defaults that affect results (null handling, case sensitivity, join type, rounding, time zone) |

```python
def find_duplicates(df, keys):
    return df[df.duplicated(subset=keys, keep=False)]

import pandas as pd
seed = pd.DataFrame({
    "vendor": ["A", "A", "B", "C"],
    "inv":    ["1", "1", "2", "3"],
    "amt":    [10.0, 10.0, 10.0, 10.0],
})
out = find_duplicates(seed, ["vendor", "inv", "amt"])
assert len(out) == 2 and set(out["vendor"]) == {"A"}   # planted duplicate, nothing else
```

A known-answer test is quick to build and gives a documented basis for relying on a script.

### Data Security and Handling

- Run analysis in an approved secure environment with access limited to the engagement team.
- Do not upload evidence or personal data to unapproved external services, including online notebooks, converters, and generative AI tools. Confirm what the engagement terms and data protection law allow.
- Keep raw evidence read-only and work on copies.
- Mask or exclude personal data fields that the objective does not require.
- Encrypt stored extracts and results, and record every transfer in the chain-of-custody log.

### Worked Example: Choosing and Cross-Checking Tools in a Procurement Investigation

**Scenario:** A forensic accountant investigates suspected invoice splitting and duplicate payments. The AP system holds 14 million invoice lines, and the team includes auditors fluent in ACL.

**Approach:**

1. **Extract and reconcile:** An independent IT person extracts tables from a read-only replica. Row counts, debit and credit totals, and file hashes are recorded at the source and re-checked after load.
2. **SQL:** Joins invoice headers to lines and the vendor master, and defines the population (period, company codes, posting status). It produces the split-invoice and normalized-duplicate queries.
3. **Python:** Applies fuzzy matching of vendor names and addresses to the employee master and builds a bank-account network. Results are ranked for review.
4. **ACL:** The audit team runs `DUPLICATES`, `GAPS`, and `STRATIFY` on the same population. The log is saved with the workpapers.
5. **Cross-check:** The SQL and ACL duplicate counts are compared. A difference of 40 groups is traced to ACL treating trailing spaces as significant, which the SQL normalization removed. The team documents the setting and re-runs ACL on a trimmed field.
6. **Interpretation:** Flagged items are corroborated with purchase orders, receiving records, and bank data. Candidates that prove to be legitimate recurring invoices are removed from the findings.

**Quantification of the final confirmed duplicates:** 14 duplicate payment groups totaling $212,400 of excess payments, with $38,900 recovered through credit notes:

$$212{,}400 - 38{,}900 = 173{,}500$$

The net exposure is $173,500. The lesson is that independent implementations exposed a tool-default difference that either tool alone would have hidden.

### Common Pitfalls

- **Choosing the tool by habit:** The right tool depends on data volume, required statistics, audit trail needs, and who will review the work.
- **Spreadsheet-first analysis:** Row limits, silent conversions, and weak change tracking undermine evidence quality.
- **Trusting defaults:** Case sensitivity, trailing spaces, null handling, join types, and date interpretation differ by tool.
- **Floating-point money:** Binary floats can create small differences from source totals. Use decimal types for formal totals.
- **Many-to-many joins:** Joins on partial keys multiply rows and inflate totals. Reconcile before and after every join.
- **No logging in scripting tools:** Python and R need deliberate logging and version control to match the audit trail ACL and IDEA provide by default.
- **Unlocked environments:** Library updates can change results months later.
- **Over-reliance on unsupervised models:** Scores rank records but do not explain them, and they need corroboration.
- **Testing until something appears:** Reporting only significant results without recording all tests inflates false positives.
- **Treating a flag as proof:** Duplicates, Benford deviations, shared bank accounts, and outliers are indicators requiring explanation.
- **Version drift in commercial tools:** Syntax and function behavior change between releases, so verify against the installed version.
- **Sending sensitive data to unapproved services:** Breaches confidentiality, privilege, or data protection obligations.

### Key Performance Indicators

| Metric | Purpose |
| --- | --- |
| Percentage of tests with saved scripts or logs | Reproducibility |
| Percentage of key tests independently re-performed with a second method | Reliability of results |
| Number of unexplained differences between tools | Open validation issues |
| False-positive rate of flagged items after triage | Precision of analytics |
| Runtime and data volume handled per test | Scalability |
| Percentage of analyses with recorded tool and library versions | Documentation discipline |
| Percentage of known-answer tests passed | Tool validation |
| Time from extract sign-off to first results | Efficiency |

**Key Points**

- SQL, Python, R, ACL, and IDEA are complementary. No single tool is best for every task.
- SQL excels at large joins and set-based tests, Python and R at statistics, matching, networks, and machine learning, and ACL and IDEA at pre-built, logged audit tests.
- ACL's command log and IDEA's database history give built-in audit trails. Python and R need version control, logging, and locked environments to match them.
- Keep identifiers as text, use decimal arithmetic for money, and reconcile counts and totals after every load, join, and filter.
- Validate tools with known-answer tests and cross-check key results with a second, independent implementation.
- Benford, outlier, and similarity results are indicators requiring corroboration, and many tests increase the risk of false positives.
- Record software versions, parameters, and defaults, and protect data in a secure environment.
- Commercial product names, features, and syntax change over time, so verify against the installed version.

**Conclusion**

Tool choice should follow the question, the data, and the need for a defensible record. A practical forensic workflow shapes and reconciles data with SQL, applies statistics and custom matching in Python or R, uses ACL or IDEA where their logged, pre-built tests fit the team's practice, and cross-checks critical results with a second method. Documented, validated, and reproducible analysis allows findings to stand up to review by auditors, regulators, and courts.

**Related Topics**

- Data Completeness, Accuracy, and Reconciliation of Extracts
- Benford's Law and Digital Analysis
- Journal Entry Testing and Fraud Analytics
- Fuzzy Matching and Entity Resolution
- Link and Network Analysis
- Audit Sampling and Monetary Unit Sampling
- Reproducible Analysis and Workpaper Documentation
- Machine Learning for Anomaly Detection in Forensic Accounting
- Continuous Monitoring and Automated Audit Scripts
- Data Visualization for Forensic Reporting
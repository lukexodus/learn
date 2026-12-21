## Data Quality Management


**Data quality** is the degree to which data is fit for its intended purpose in a given context. **Data Quality Management (DQM)** is the set of practices, roles, processes, and technologies used to define quality requirements, measure data against them, remediate defects, prevent recurrence, and report on trust in data over time. In a Digital Maturity & Sustainability context, DQM determines whether analytics, automation, AI, and public or commercial services can be relied upon. It also reduces the hidden cost of rework, duplicate pipelines, repeated reprocessing, and the storage and compute spent on data that no one trusts.

### Foundations

**Key Points**

- Quality is **fitness for purpose**, not perfection. The same dataset can be adequate for trend reporting and unacceptable for individual eligibility decisions.
- Quality is multi-dimensional. A dataset can be complete yet inaccurate, or accurate yet stale.
- Defects are cheapest to fix at the **point of capture** and most expensive after they have propagated into reports, models, and decisions.
- DQM is a continuous cycle (define, measure, analyze, improve, control), not a one-time cleansing project.
- Quality requirements must be owned by the business. Technical teams implement checks, but business owners decide what "good enough" means.
- Prevention (validation at entry, contracts, process redesign) generally yields more durable results than detection and downstream correction.
- Poor quality has cost, risk, and sustainability consequences: rework, wrong decisions, regulatory exposure, and wasted compute and storage.

**Core Terminology**

| Term | Definition |
| --- | --- |
| Data quality dimension | A measurable aspect of quality (completeness, validity, uniqueness, and others) |
| Data quality rule | An executable assertion that data must satisfy (for example, "birth_date must not be in the future") |
| Data profiling | Statistical analysis of data to discover structure, patterns, and anomalies |
| Data cleansing (cleaning) | Correcting or removing erroneous, duplicate, or inconsistent data |
| Standardization | Converting values to a consistent format or vocabulary |
| Data matching / entity resolution | Identifying records that refer to the same real-world entity |
| Survivorship | Rules that determine which attribute values are retained when matched records are merged |
| Critical Data Element (CDE) | A data field with outsized importance to key decisions, regulatory reporting, or core operations |
| Data quality score | A numeric summary of conformance to rules, often per dimension, dataset, or domain |
| Data quality issue | A recorded instance where data fails a rule or fails to meet a consumer's need |
| Root cause analysis (RCA) | Structured investigation of why a defect occurred |
| Data quality service level | A measurable commitment (for example, completeness at or above 98%) agreed with consumers |
| Data observability | Continuous monitoring of data health signals (freshness, volume, schema, distribution, lineage) |
| Data contract | A formal agreement on schema, semantics, and quality expectations between a producer and consumers |

### Why Data Quality Management Matters

Typical consequences of unmanaged quality:

- **Wrong decisions:** executives and analysts act on figures that disagree between reports.
- **Rework and manual reconciliation:** staff spend a large share of time locating, checking, and correcting data. [Inference: commonly reported in practitioner surveys, but proportions vary widely.]
- **Failed automation and AI:** models trained on biased, duplicated, or mislabeled data produce unreliable or unfair outputs.
- **Compliance exposure:** inaccurate personal data conflicts with accuracy obligations under many privacy laws, and incorrect regulatory reports can incur penalties.
- **Service failures:** misspelled names, wrong addresses, and duplicate records lead to missed or duplicated service delivery.
- **Eroded trust:** once users distrust data, they build shadow spreadsheets, multiplying copies and inconsistencies.
- **Sustainability waste:** reprocessing failed loads, storing duplicates, and re-running analyses consume avoidable energy and hardware.

### Data Quality Dimensions

Dimension names and counts vary between frameworks (for example, DAMA-DMBOK, ISO/IEC 25012, and others). The set below is a practical synthesis, not a single canonical standard.

| Dimension | Definition | Example rule | Example metric |
| --- | --- | --- | --- |
| Completeness | Required data is present | `resident_id` and `birth_date` are not null | % records with all required fields populated |
| Validity | Values conform to format, type, range, or domain | `status` is in the approved list; dates are real calendar dates | % values passing validation |
| Uniqueness | Each real-world entity appears once | No two active records share a national ID | Duplicate record rate |
| Accuracy | Values correctly describe the real-world entity | Address matches an authoritative address register | Match rate against reference source |
| Consistency | Values agree across datasets or fields | Account status is the same in billing and CRM | Cross-system mismatch rate |
| Timeliness | Data is available and current enough for the use | Records appear within 1 hour of source change | Median event-to-availability lag |
| Integrity (referential) | Relationships between entities are intact | Every permit references an existing resident | Orphaned foreign-key rate |
| Reasonableness | Values are plausible given context | Age is between 0 and 120; amounts within expected band | Outlier rate |
| Traceability | Origin and transformation can be demonstrated | Lineage exists for every reported figure | % CDEs with lineage |

**Generic conformance score for a rule $r$ over a dataset of $N$ evaluated records:**

$$Q_r = \frac{N_{pass}}{N} \times 100\%$$

**Weighted composite quality score for a dataset with rules $r = 1 \dots R$ and importance weights $w_r$ where $\sum_r w_r = 1$:**

$$Q_{dataset} = \sum_{r=1}^{R} w_r \, Q_r$$

Composite scores hide detail and can mask a critical failure behind many passing minor rules. Report dimension-level and CDE-level results alongside any composite. [Inference]

**Accuracy, precision, and recall of a duplicate-detection process.** Let $TP$ be true duplicate pairs found, $FP$ pairs wrongly flagged, and $FN$ true pairs missed:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

### The Data Quality Management Lifecycle

```mermaid
flowchart LR
    A["Define: requirements, CDEs, dimensions, thresholds"] --> B["Profile and baseline"]
    B --> C["Measure: rules and monitoring"]
    C --> D["Analyze: issues and root causes"]
    D --> E["Improve: fix at source, cleanse, redesign process"]
    E --> F["Control: prevent, monitor, report"]
    F -->|"Continuous improvement"| A
```

This cycle resembles Total Data Quality Management (TDQM) and the Plan-Do-Check-Act (PDCA) loop. Each phase is described below.

### Phase 1: Define Requirements

Quality begins with consumer needs, not with technology.

**Steps**

1. **Identify business-critical use cases** (regulatory reports, eligibility decisions, financial close, model training).
2. **Identify Critical Data Elements** that these use cases depend on.
3. **Elicit quality requirements** from data owners and consumers: which dimensions matter, and how good is "good enough."
4. **Set thresholds** and severity levels per rule.
5. **Document in the catalog or glossary** with owner, steward, and rule definitions.

**Example: CDE quality requirement register (YAML)**

```yaml
cde_requirements:
  - element: resident.resident_id
    owner: city-civil-registrar
    steward: registry-records-supervisor
    use_cases: [eligibility-matching, permit-processing, statistical-reporting]
    rules:
      - id: R-001
        dimension: completeness
        description: resident_id must be populated
        threshold_pct: 99.5
        severity: critical
      - id: R-002
        dimension: uniqueness
        description: resident_id must be unique among active records
        threshold_pct: 99.9
        severity: critical
  - element: resident.birth_date
    owner: city-civil-registrar
    steward: registry-records-supervisor
    use_cases: [eligibility-matching, statistical-reporting]
    rules:
      - id: R-010
        dimension: validity
        description: birth_date must be a real date not in the future and not before 1900-01-01
        threshold_pct: 99.9
        severity: high
      - id: R-011
        dimension: completeness
        description: birth_date must be populated
        threshold_pct: 98
        severity: high
```

Thresholds are examples. Real thresholds must be agreed with the accountable business owner, and different uses of the same data may justify different thresholds.

**Severity and response matrix (example)**

| Severity | Meaning | Response expectation |
| --- | --- | --- |
| Critical | Breaks a legal obligation or a core automated decision | Stop downstream use or quarantine; immediate escalation |
| High | Materially distorts key reports or decisions | Fix within defined days; notify consumers |
| Medium | Degrades analysis but has workarounds | Scheduled remediation |
| Low | Cosmetic or minor | Backlog; fix opportunistically |

**Cost of quality**

A useful planning frame separates prevention, detection, and failure costs:

$$C_{total} = C_{prevention} + C_{detection} + C_{failure}$$

Prevention and detection spending usually reduces failure costs (rework, wrong decisions, penalties), though the optimal balance is organization-specific and rarely measured precisely. [Inference]

### Phase 2: Data Profiling and Baselining

Profiling discovers what the data actually looks like before rules are finalized.

| Profiling type | What it reveals |
| --- | --- |
| Column profiling | Null counts, distinct counts, min/max, length, pattern frequency, value distribution |
| Cross-column profiling | Dependencies (for example, postal code determines city), correlation, conditional nulls |
| Cross-table profiling | Referential integrity, overlap between key sets, orphan records |
| Pattern and format analysis | Date formats, phone patterns, mixed case, embedded whitespace |
| Outlier analysis | Extreme or implausible values |

**Example: a profiling function in Python (pandas)**

```python
import pandas as pd

def profile(df: pd.DataFrame) -> pd.DataFrame:
    rows = []
    n = len(df)
    for col in df.columns:
        s = df[col]
        non_null = s.notna().sum()
        distinct = s.nunique(dropna=True)
        rows.append({
            "column": col,
            "dtype": str(s.dtype),
            "null_pct": round(100 * (n - non_null) / n, 2) if n else None,
            "distinct": int(distinct),
            "distinct_pct": round(100 * distinct / non_null, 2) if non_null else None,
            "sample_min": s.min() if s.dtype.kind in "iufM" else None,
            "sample_max": s.max() if s.dtype.kind in "iufM" else None,
        })
    return pd.DataFrame(rows)

# df = pd.read_csv("residents.csv", parse_dates=["birth_date"])
# print(profile(df).to_string(index=False))
```

**Output** (illustrative)

```text
      column     dtype  null_pct  distinct  distinct_pct sample_min sample_max
 resident_id    object      8.74    114010         100.0       None       None
  birth_date datetime64      3.91     31204          27.4 1894-01-01 2031-06-14
     barangay    object     11.20       212           0.2       None       None
```

The profile shows missing identifiers, a birth date in the future (2031), and a very low distinct ratio for `barangay`, suggesting a controlled vocabulary that may have inconsistent spellings.

**Pattern frequency analysis (SQL)**

```sql
-- Convert characters to a shape pattern: digits -> 9, letters -> A
SELECT
    REGEXP_REPLACE(REGEXP_REPLACE(phone, '[0-9]', '9', 'g'), '[A-Za-z]', 'A', 'g') AS pattern,
    COUNT(*) AS cnt
FROM residents
GROUP BY 1
ORDER BY cnt DESC;
```

Regular-expression function names and flags (such as `'g'`) vary across database engines, so adapt the syntax to the target system.

**Baseline** the profiling results as the starting point for improvement targets, so progress can be demonstrated.

### Phase 3: Measure with Rules and Checks

#### Rule Types

| Rule type | Description | Example |
| --- | --- | --- |
| Not-null | Field must be populated | `resident_id IS NOT NULL` |
| Format / pattern | Field must match a regular expression | Postal code matches `^\d{4}$` |
| Range / domain | Field within numeric range or allowed list | `age BETWEEN 0 AND 120` |
| Uniqueness | No duplicates on a key | One active record per `resident_id` |
| Referential | Foreign key resolves | `permit.resident_id` exists in `residents` |
| Cross-field | Relationship between columns | `end_date >= start_date` |
| Cross-system | Agreement between sources | Status equal in two systems |
| Statistical / distribution | Values within expected distribution | Daily row count within expected band |
| Freshness | Data updated within window | Last load less than 2 hours ago |
| Reconciliation | Totals match a control source | Sum of payments equals ledger total |

#### Where to Apply Checks

```mermaid
flowchart LR
    A["Source system / capture point"] -->|"Entry validation"| B["Ingestion"]
    B -->|"Contract and schema checks"| C["Raw zone"]
    C -->|"Standardize and cleanse"| D["Curated zone"]
    D -->|"Business rule checks"| E["Data products"]
    E -->|"Reconciliation and monitoring"| F["Consumers: BI, ML, APIs"]
    D -.->|"Failed records"| Q["Quarantine and issue queue"]
    E -.->|"Threshold breach"| AL["Alerts to steward"]
    Q --> ST["Steward triage"]
    AL --> ST
    ST -->|"Fix at source"| A
```

Checks are most effective when layered: validation at entry, contract checks at ingestion, rule checks in curated layers, and reconciliation before consumption.

#### Example: Declarative Rules as Code (Python)

```python
from dataclasses import dataclass
from typing import Callable
import pandas as pd

@dataclass
class Rule:
    rule_id: str
    dimension: str
    description: str
    severity: str
    threshold_pct: float
    check: Callable[[pd.DataFrame], pd.Series]  # returns boolean Series: True = pass

today = pd.Timestamp.today().normalize()

RULES = [
    Rule("R-001", "completeness", "resident_id populated", "critical", 99.5,
         lambda d: d["resident_id"].notna()),
    Rule("R-002", "uniqueness", "resident_id unique", "critical", 99.9,
         lambda d: ~d["resident_id"].duplicated(keep=False) | d["resident_id"].isna()),
    Rule("R-010", "validity", "birth_date plausible", "high", 99.9,
         lambda d: d["birth_date"].between("1900-01-01", today) | d["birth_date"].isna()),
]

def run_rules(df: pd.DataFrame, rules: list[Rule]) -> pd.DataFrame:
    results = []
    n = len(df)
    for r in rules:
        passed = r.check(df)
        pct = 100 * passed.sum() / n if n else None
        results.append({
            "rule_id": r.rule_id,
            "dimension": r.dimension,
            "severity": r.severity,
            "pass_pct": round(pct, 2),
            "threshold_pct": r.threshold_pct,
            "status": "PASS" if pct is not None and pct >= r.threshold_pct else "FAIL",
        })
    return pd.DataFrame(results)

# df = pd.read_csv("residents.csv", parse_dates=["birth_date"])
# print(run_rules(df, RULES).to_string(index=False))
```

**Output** (illustrative)

```text
rule_id    dimension severity  pass_pct  threshold_pct status
  R-001 completeness critical     91.26           99.5   FAIL
  R-002   uniqueness critical     98.43           99.9   FAIL
  R-010     validity     high     99.97           99.9   PASS
```

Note the design choice in `R-010`: null birth dates pass the validity rule because missing values are evaluated by the separate completeness rule. Keeping one dimension per rule avoids double-counting and makes root causes easier to assign.

#### Example: Rule Definitions in a Declarative Testing Framework

Many pipeline frameworks let teams declare tests beside the data model. The following is a generic example in the style of dbt schema tests. Exact keys and available tests depend on the tool and version, so consult its current documentation. [Unverified]

```yaml
version: 2
models:
  - name: residents
    description: Authoritative resident records
    columns:
      - name: resident_id
        tests:
          - not_null
          - unique
      - name: status
        tests:
          - accepted_values:
              values: ["active", "inactive", "deceased", "transferred"]
      - name: barangay_code
        tests:
          - relationships:
              to: ref('ref_barangays')
              field: barangay_code
```

#### Example: Referential Integrity and Cross-System Reconciliation (SQL)

```sql
-- Orphaned permits (referential integrity)
SELECT p.permit_id
FROM permits p
LEFT JOIN residents r ON r.resident_id = p.resident_id
WHERE r.resident_id IS NULL;

-- Reconciliation: row count and control total between source and warehouse
SELECT
    (SELECT COUNT(*) FROM staging.payments)        AS src_rows,
    (SELECT COUNT(*) FROM warehouse.payments)      AS dwh_rows,
    (SELECT SUM(amount) FROM staging.payments)     AS src_total,
    (SELECT SUM(amount) FROM warehouse.payments)   AS dwh_total;
```

### Data Quality Scorecards

A scorecard communicates quality to owners and executives.

| Scope | Metric | Example target | Typical audience |
| --- | --- | --- | --- |
| CDE | Rule pass rates by dimension | At or above agreed threshold | Owners, stewards |
| Dataset / data product | Composite score and SLO attainment | At or above service level | Product owners, consumers |
| Domain | Trend of open issues and aging | Declining | Domain council |
| Enterprise | Percentage of CDEs under active monitoring; critical-severity open issues | Rising coverage, falling critical issues | Governance council, executives |

**Monitoring coverage**

$$\text{DQ monitoring coverage} = \frac{\text{CDEs with at least one automated quality rule}}{\text{Total CDEs}} \times 100\%$$

**Trend and control limits.** For a metric measured repeatedly (for example, weekly completeness $x_t$), a simple control chart flags unusual changes. With mean $\bar{x}$ and standard deviation $s$ over a stable baseline:

$$UCL = \bar{x} + 3s, \qquad LCL = \bar{x} - 3s$$

Points outside the limits suggest a special-cause change (a source system change, a failed load) rather than normal variation. Data with strong seasonality or trend needs more suitable methods. [Inference]

### Phase 4: Analyze Issues and Root Causes

An issue management process turns detected defects into learning.

```mermaid
flowchart TD
    A["Defect detected: rule failure, user report, monitor alert"] --> B["Log issue: dataset, rule, severity, impact"]
    B --> C["Triage by steward: valid? duplicate? severity?"]
    C --> D{"Impact assessment"}
    D -->|"Critical"| E["Quarantine data and notify consumers"]
    D -->|"Non-critical"| F["Schedule remediation"]
    E --> G["Root cause analysis"]
    F --> G
    G --> H["Corrective action: fix records"]
    G --> I["Preventive action: fix process, system, or rule"]
    H --> J["Verify fix by re-running rules"]
    I --> J
    J --> K["Close issue and update documentation"]
```

**Common root cause categories**

| Category | Examples |
| --- | --- |
| Capture and entry | Free-text fields, no validation, mandatory fields bypassed with placeholders ("N/A", "000") |
| Process | Unclear procedures, handoffs, missing ownership of an update step |
| System and integration | Truncation, character encoding errors, timezone mismatches, faulty transformation logic |
| Master/reference data | Outdated code lists, no single source of truth |
| Migration | Mapping errors, unmerged duplicates from system consolidation |
| Organizational | No data owner, conflicting definitions, steward without time |
| Decay | Real-world change (address moves, deaths, name changes) not reflected |

**Root cause techniques:** the "5 Whys," fishbone (Ishikawa) diagrams, Pareto analysis, and process mapping.

**Pareto analysis.** Rank issue causes by frequency or impact. Often a minority of causes drive the majority of defects, so fixing the top few yields disproportionate benefit. This 80/20 pattern is a heuristic, not a law. [Inference]

**Example: Pareto summary of defect causes in Python**

```python
import pandas as pd

issues = pd.DataFrame({
    "cause": ["Free-text address", "Placeholder IDs", "Duplicate re-registration",
              "Encoding errors", "Outdated code list", "Other"],
    "count": [420, 310, 180, 60, 40, 30],
})
issues = issues.sort_values("count", ascending=False)
issues["cum_pct"] = (issues["count"].cumsum() / issues["count"].sum() * 100).round(1)
print(issues.to_string(index=False))
```

**Output**

```text
                    cause  count  cum_pct
        Free-text address    420     40.4
          Placeholder IDs    310     70.2
Duplicate re-registration    180     87.5
          Encoding errors     60     93.3
       Outdated code list     40     97.1
                    Other     30    100.0
```

The first three causes explain about 87.5% of recorded defects, indicating where prevention effort should concentrate.

### Phase 5: Improve and Remediate

#### Prevention vs. Correction

| Approach | Description | Durability | Examples |
| --- | --- | --- | --- |
| Prevent at source | Stop defects from entering | High | Input validation, picklists instead of free text, mandatory fields with real validation, address autocomplete, API schema enforcement |
| Detect and block in pipeline | Reject or quarantine failing data | Medium | Contract checks, circuit breakers on pipelines |
| Correct downstream | Cleanse after the fact | Low if the source is unfixed | Standardization and deduplication jobs |
| Redesign the process | Change roles, handoffs, or incentives | High | Assign update ownership; reward accuracy at capture |

Correcting data only downstream without changing the source guarantees recurrence and creates conflicting versions.

#### Standardization and Cleansing

Typical operations: trimming whitespace, normalizing case, converting date formats, mapping synonyms to canonical values, parsing composite fields (full name, address) into components, and applying reference lookups.

**Example: standardization in Python**

```python
import re
import pandas as pd

BARANGAY_MAP = {
    "brgy. poblacion": "Poblacion",
    "poblacion": "Poblacion",
    "pob.": "Poblacion",
}

def normalize_text(s):
    if pd.isna(s):
        return s
    s = re.sub(r"\s+", " ", str(s)).strip()
    return s

def standardize(df: pd.DataFrame) -> pd.DataFrame:
    out = df.copy()
    out["last_name"] = out["last_name"].map(normalize_text).str.title()
    out["first_name"] = out["first_name"].map(normalize_text).str.title()
    key = out["barangay"].map(normalize_text).str.lower()
    out["barangay_std"] = key.map(BARANGAY_MAP).fillna(out["barangay"])
    out["birth_date"] = pd.to_datetime(out["birth_date"], errors="coerce")
    return out
```

Caution: automated title-casing damages names such as "de la Cruz" or "McDonald," and aggressive cleansing can destroy valid information. Preserve the original value in a raw layer and record every transformation so changes remain auditable and reversible.

#### Entity Resolution (Matching and Deduplication)

Duplicate detection typically combines **blocking** (reduce candidate pairs), **comparison** (similarity scoring), **classification** (match, possible match, non-match), and **survivorship** (build the golden record).

**Candidate pair growth.** Comparing every record with every other requires:

$$\text{Pairs} = \binom{N}{2} = \frac{N(N-1)}{2}$$

For $N = 100{,}000$ records this is about $5 \times 10^{9}$ pairs, which is why blocking (comparing only records sharing a key such as a normalized last-name prefix and birth year) is essential.

**String similarity** can be measured with edit distance. The Levenshtein distance $d(a,b)$ is the minimum number of single-character insertions, deletions, or substitutions to turn $a$ into $b$. A normalized similarity is:

$$\text{sim}(a,b) = 1 - \frac{d(a,b)}{\max(|a|,|b|)}$$

**Example: simple blocking and matching in Python**

```python
import pandas as pd
from difflib import SequenceMatcher

def similarity(a: str, b: str) -> float:
    return SequenceMatcher(None, a.lower(), b.lower()).ratio()

def find_candidates(df: pd.DataFrame, threshold: float = 0.88) -> list[tuple]:
    df = df.copy()
    df["block"] = df["last_name"].str[:3].str.lower() + df["birth_date"].dt.year.astype(str)
    pairs = []
    for _, grp in df.groupby("block"):
        recs = grp.to_dict("records")
        for i in range(len(recs)):
            for j in range(i + 1, len(recs)):
                name_sim = similarity(
                    f"{recs[i]['first_name']} {recs[i]['last_name']}",
                    f"{recs[j]['first_name']} {recs[j]['last_name']}",
                )
                same_dob = recs[i]["birth_date"] == recs[j]["birth_date"]
                if name_sim >= threshold and same_dob:
                    pairs.append((recs[i]["resident_id"], recs[j]["resident_id"], round(name_sim, 3)))
    return pairs
```

`SequenceMatcher.ratio()` is a similarity heuristic and not the same quantity as normalized Levenshtein similarity, so thresholds are not interchangeable between measures. Production matching typically uses specialized libraries or probabilistic (Fellegi-Sunter style) models, and borderline pairs should go to a human steward rather than being merged automatically. Wrongly merging two different people is usually more harmful than leaving a duplicate. [Inference]

**Survivorship rules (examples)**

| Attribute | Rule |
| --- | --- |
| Name | Most recently verified source |
| Birth date | Source with highest trust ranking (civil registry over benefits system) |
| Address | Most recent update date |
| Phone | Most frequently occurring valid value |

#### Missing Data

Options for handling missing values include source correction, derivation from other fields, imputation (mean, median, model-based), flagging as unknown, or exclusion. The treatment depends on the use. Imputation can bias analysis and must be documented. Never silently fill missing values with plausible-looking defaults, because that converts a visible defect into an invisible one.

#### Quarantine and Remediation Workflow

- Failing records go to a **quarantine** table with the failing rule, timestamp, and source reference.
- A steward reviews, corrects at the source where possible, and the record is reprocessed.
- Fixes are logged to demonstrate remediation to auditors.

**Example: quarantine routing in SQL**

```sql
-- Valid records to curated, failing records to quarantine with reason
INSERT INTO curated.residents
SELECT * FROM staging.residents s
WHERE s.resident_id IS NOT NULL
  AND s.birth_date BETWEEN DATE '1900-01-01' AND CURRENT_DATE;

INSERT INTO quarantine.residents (record_json, failed_rule, quarantined_at)
SELECT TO_JSON(s), 
       CASE WHEN s.resident_id IS NULL THEN 'R-001'
            ELSE 'R-010' END,
       CURRENT_TIMESTAMP
FROM staging.residents s
WHERE s.resident_id IS NULL
   OR s.birth_date NOT BETWEEN DATE '1900-01-01' AND CURRENT_DATE
   OR s.birth_date IS NULL;
```

Note that the quarantine predicate here routes null birth dates to `R-010` for simplicity. A production design should keep separate rules for null versus invalid values. Function names such as `TO_JSON` differ across engines.

### Phase 6: Control and Prevention

Control keeps quality from regressing.

#### Data Contracts

A data contract specifies schema, semantics, and quality expectations between producer and consumers, with a change policy.

```yaml
data_contract:
  name: permit_applications
  version: 1.3.0
  owner: permits-office
  schema:
    - name: application_id
      type: string
      required: true
      unique: true
    - name: submitted_at
      type: timestamp
      required: true
    - name: status
      type: string
      required: true
      allowed_values: [submitted, under_review, approved, rejected, withdrawn]
  quality:
    completeness_min_pct: 99
    freshness_max_minutes: 60
    duplicate_max_pct: 0.1
  on_violation: quarantine_and_alert
  change_policy:
    breaking_change_notice_days: 30
```

Data contracts are an emerging practice and no single specification dominates, so choose a format supported by your tooling. [Unverified]

#### Data Observability

Observability applies monitoring practices to data pipelines. Common signal categories:

| Signal | Question |
| --- | --- |
| Freshness | Did the data arrive on time? |
| Volume | Is the row count within the expected range? |
| Schema | Did columns change unexpectedly? |
| Distribution | Did value distributions shift? |
| Lineage | Which downstream assets are affected by an upstream problem? |

**Example: freshness and volume monitor (Python)**

```python
import pandas as pd

def monitor_load(history: pd.DataFrame, today_rows: int, last_load_minutes_ago: float,
                 max_age_minutes: float = 120, z_threshold: float = 3.0) -> list[str]:
    """history: DataFrame with a 'rows' column of prior daily row counts."""
    alerts = []
    if last_load_minutes_ago > max_age_minutes:
        alerts.append(f"FRESHNESS: last load {last_load_minutes_ago:.0f} min ago (limit {max_age_minutes})")
    mu = history["rows"].mean()
    sigma = history["rows"].std(ddof=1)
    if sigma and abs(today_rows - mu) / sigma > z_threshold:
        alerts.append(f"VOLUME: {today_rows} rows vs mean {mu:.0f} (z > {z_threshold})")
    return alerts

# history = pd.DataFrame({"rows": [10120, 10005, 9980, 10210, 10090, 10150, 9995]})
# print(monitor_load(history, today_rows=4200, last_load_minutes_ago=30))
```

**Output** (illustrative)

```text
['VOLUME: 4200 rows vs mean 10077 (z > 3.0)']
```

Row-count monitors using a simple z-score are sensitive to weekday seasonality, holidays, and trend, so production monitors typically account for those patterns. Behavior may vary by dataset.

#### Pipeline Circuit Breakers

A **circuit breaker** halts downstream processing when critical rules fail, preventing bad data from reaching consumers.

```python
class QualityGateError(Exception):
    pass

def quality_gate(results):
    """results: list of dicts with 'rule_id', 'severity', 'status'."""
    critical_failures = [r for r in results if r["severity"] == "critical" and r["status"] == "FAIL"]
    if critical_failures:
        ids = ", ".join(r["rule_id"] for r in critical_failures)
        raise QualityGateError(f"Critical rule failure(s): {ids}. Downstream load halted.")
```

Blocking everything on any failure can create availability problems, so many teams reserve hard stops for critical rules and use warnings with annotations for the rest. [Inference]

### Metadata, Lineage, and Quality

Quality management depends on metadata:

- **Business glossary** gives rules unambiguous meaning ("active resident" has one definition).
- **Lineage** enables impact analysis. When a defect is found, lineage shows which reports and models are affected.
- **Quality results published in the catalog** let consumers judge fitness before using data.

**Example: quality annotation attached to a catalog record (YAML)**

```yaml
asset: curated.residents
last_assessed: 2026-10-01
dimensions:
  completeness: {score_pct: 97.1, target_pct: 98.0, status: below_target}
  uniqueness:   {score_pct: 99.6, target_pct: 99.5, status: ok}
  validity:     {score_pct: 99.9, target_pct: 99.9, status: ok}
known_issues:
  - id: DQ-2041
    summary: Legacy records missing resident_id (pre-2010 migration)
    severity: high
    status: remediation_in_progress
fit_for:
  recommended: [aggregate reporting, trend analysis]
  not_recommended: [individual eligibility decisions until DQ-2041 closes]
```

### Roles and Responsibilities

| Role | Contribution to DQM |
| --- | --- |
| Data owner | Accountable for quality targets and risk acceptance in the domain |
| Data steward | Defines rules, triages and resolves issues, reports quality |
| Data quality analyst / engineer | Builds profiling, rules, monitors, and dashboards |
| Data producer / process owner | Fixes capture and process defects at the source |
| Custodian / platform team | Implements technical controls, quarantine, and recovery |
| Data consumer | Reports defects, states fitness requirements |
| Governance council | Approves policy, thresholds for enterprise-critical data, and resolves cross-domain disputes |

Exactly one role should be accountable for each rule and each CDE. Quality ownership assigned to IT alone usually fails because IT cannot judge business fitness.

### Data Quality for Analytics and AI

AI and machine learning impose additional quality concerns:

| Concern | Description | Mitigation |
| --- | --- | --- |
| Label quality | Incorrect or inconsistent labels degrade models | Labeling guidelines, inter-annotator agreement checks, audits |
| Representativeness / bias | Training data under-represents groups or conditions | Distribution analysis by subgroup, sampling review |
| Leakage | Features include information unavailable at prediction time | Time-aware splits, feature review |
| Drift | Input distributions change after deployment | Monitoring of input and prediction distributions |
| Duplicates across splits | Same record in train and test inflates accuracy | Deduplicate before splitting |
| Provenance and consent | Unknown origin or lawful basis for training data | Lineage records, consent tracking |

**Population Stability Index (PSI)** is a common drift indicator comparing a baseline distribution $e_i$ and a current distribution $a_i$ across $B$ bins:

$$PSI = \sum_{i=1}^{B} (a_i - e_i)\ln\left(\frac{a_i}{e_i}\right)$$

Commonly cited rule-of-thumb thresholds (below about 0.1 stable, 0.1 to 0.25 moderate shift, above 0.25 significant shift) are conventions rather than statistical guarantees, and they should be validated for the use case. [Unverified]

**Example: PSI computation (Python)**

```python
import numpy as np

def psi(expected: np.ndarray, actual: np.ndarray, bins: int = 10, eps: float = 1e-6) -> float:
    edges = np.quantile(expected, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    e = np.histogram(expected, bins=edges)[0] / len(expected)
    a = np.histogram(actual, bins=edges)[0] / len(actual)
    e = np.clip(e, eps, None)
    a = np.clip(a, eps, None)
    return float(np.sum((a - e) * np.log(a / e)))
```

### Tooling Landscape

| Category | Examples of capability | Notes |
| --- | --- | --- |
| Profiling and rule engines | Column statistics, rule libraries, expectation suites | Open-source libraries and commercial platforms exist |
| Pipeline testing frameworks | Declarative tests embedded in transformation code | Fits analytics-engineering workflows |
| Data observability platforms | Automated freshness, volume, schema, and distribution monitoring | Often add lineage-based impact analysis |
| Master data and matching tools | Entity resolution, survivorship, golden records | Needed for large-scale duplicate control |
| Catalog and governance platforms | Glossary, lineage, quality results, issue workflows | Central place for quality context |
| Address and reference validation services | Standardization against authoritative address or code registers | Value depends on coverage in the relevant country |

Tool capabilities and licensing change frequently, so evaluate current documentation before selecting a product. A tool does not replace ownership, defined thresholds, and a remediation process.

### Maturity Progression

Frameworks define maturity stages differently. The staged view below is a generic synthesis and not any single published model.

| Stage | Characteristics | Typical focus |
| --- | --- | --- |
| Ad hoc | Quality fixed by individuals in spreadsheets, no shared definitions | Identify critical data and obvious defects |
| Reactive | Cleansing after complaints, some documented rules | Establish owners and a basic issue log |
| Defined | Standard dimensions and thresholds, profiling, scorecards, stewards in place | Standardize rules and reporting |
| Managed | Automated monitoring on CDEs, root cause tracking, SLOs, contracts | Shift left toward prevention |
| Optimized | Quality embedded in design and delivery, predictive monitoring, continuous improvement | Innovation, AI-assisted quality, ecosystem data sharing |

Assess maturity per capability (profiling, monitoring, issue management, prevention) rather than as a single score, because capabilities advance unevenly.

### Sustainability Considerations

- **Avoid reprocessing waste.** Early validation prevents failed loads and repeated full reloads that consume compute and energy.
- **Reduce duplicates.** Deduplication and authoritative-source decisions shrink storage, backup, and replication footprints.
- **Right-size monitoring.** Running every rule on every table at high frequency adds compute cost. Tier monitoring by CDE criticality and change rate, and use incremental or sampled checks where appropriate.
- **Retire untrusted data.** Datasets that fail quality targets and have no owner willing to fix them should be archived or deleted under retention rules rather than carried indefinitely.
- **Sustainable stewardship.** Quality programs that depend on a few heroic individuals decay. Fund stewardship time, document rules, and name deputies.
- **Prevention economics.** Fixing a capture form once is cheaper in effort and energy than repeatedly cleaning its output.

### Common Anti-Patterns

| Anti-pattern | Why it fails | Remedy |
| --- | --- | --- |
| One-time "cleanup project" | Defects return because sources are unchanged | Embed continuous measurement and source fixes |
| Treating quality as an IT problem | Business meaning and thresholds are undefined | Assign business owners and stewards |
| Chasing 100% everywhere | Cost grows steeply with little benefit | Set thresholds by use and criticality |
| Fixing only downstream | Creates conflicting versions and recurrence | Correct at source; document transformations |
| Rules without owners | Failures are ignored | One accountable owner per rule and CDE |
| Composite score only | Hides critical failures | Report by dimension and CDE alongside the composite |
| Silent defaulting of missing values | Converts visible defects into hidden ones | Flag unknowns; document imputation |
| Alert fatigue | Too many low-value alerts get ignored | Severity tiers, tuned thresholds, grouped alerts |
| Aggressive auto-merge of duplicates | Wrongly merges distinct entities | Route borderline matches to human review |
| No consumer feedback loop | Rules miss real-world fitness problems | Provide an easy way to report issues and publish fitness notes |
| Measuring everything | Dilutes attention | Start with critical data elements |

### Implementation Roadmap

1. **Secure sponsorship and ownership.** Tie quality work to concrete business outcomes and name accountable owners.
2. **Identify Critical Data Elements.** Choose a small, high-impact set linked to key decisions and obligations.
3. **Profile and baseline.** Discover actual defects and document starting scores.
4. **Define requirements and rules.** Agree dimensions, thresholds, and severities with owners and consumers.
5. **Implement automated checks.** Start at the source and ingestion layers for CDEs, with quarantine for failures.
6. **Stand up issue management.** Create a logged, triaged, and tracked workflow with root cause analysis and closure verification.
7. **Fix the top causes at source.** Use Pareto analysis to select preventive changes (validation, picklists, process ownership).
8. **Publish scorecards.** Share results with owners, stewards, and consumers, and surface quality in the catalog.
9. **Add contracts and observability.** Formalize producer-consumer expectations and monitor freshness, volume, schema, and distribution.
10. **Scale and tier.** Extend to more domains while tiering effort by criticality and managing compute cost.
11. **Review and improve.** Reassess thresholds, rules, and roles regularly and retire rules that no longer matter.

### Worked Example: Improving Resident Record Quality

**Scenario:** A local government consolidates resident data from a civil registry, a permits system, and a social services system. Staff manually reconcile spreadsheets each month, and the same person sometimes appears under multiple spellings or identifiers.

**Step 1: Define.** The Civil Registrar (data owner) and domain steward agree on CDEs: `resident_id`, `last_name`, `first_name`, `birth_date`, `barangay`. Requirements: `resident_id` completeness at or above 99.5%, `resident_id` uniqueness at or above 99.9%, and valid birth dates at or above 99.9%.

**Step 2: Profile and baseline.** A profiling run produces illustrative results.

| CDE | Completeness | Uniqueness | Validity | Notes |
| --- | --- | --- | --- | --- |
| resident_id | 91.3% | 98.4% | n/a | Placeholder values ("000000"), legacy records without IDs |
| birth_date | 96.1% | n/a | 99.2% | Future dates and 1900-01-01 defaults |
| barangay | 88.8% | n/a | 94.0% | Free text with many spellings |

**Step 3: Measure.** The team implements the rules from the requirement register and runs them on each load. Failing records go to quarantine with the rule ID.

**Step 4: Analyze.** Pareto analysis shows that most defects come from three causes: free-text address entry, placeholder identifiers entered when staff lack an ID, and duplicate registrations.

**Step 5: Improve.**

| Root cause | Preventive action | Corrective action |
| --- | --- | --- |
| Free-text barangay | Replace with a validated picklist sourced from a reference table | Standardize historical values using a mapping table |
| Placeholder IDs | Block save when ID is missing and provide a documented exception path | Steward reviews and resolves quarantined records |
| Duplicate registrations | Search-before-create check using name and birth date | Blocked matching with steward review of borderline pairs, then survivorship merge |

**Step 6: Control.** The team adds a data contract for the curated resident data product (completeness at or above 98%, freshness within 24 hours), freshness and volume monitors, and a circuit breaker for critical failures. Scores are published in the catalog with a fitness note.

**Step 7: Report.**

**Output** (illustrative KPI movement after two quarters)

| Metric | Baseline | After 2 quarters |
| --- | --- | --- |
| resident_id completeness | 91.3% | 98.9% |
| resident_id uniqueness | 98.4% | 99.8% |
| Valid birth dates | 99.2% | 99.9% |
| Valid barangay (picklist) | 94.0% | 99.7% |
| CDEs with automated rules | 0 of 5 | 5 of 5 |
| Monthly reconciliation effort (staff hours) | 120 | 40 |
| Median days to resolve a critical issue | 21 | 4 |

These figures are hypothetical and illustrate the shape of improvement. Actual results depend on starting conditions, resourcing, source system flexibility, and adoption. The improvement holds because the owner set thresholds, defects were fixed at capture rather than only downstream, and monitoring was embedded in the pipeline.

**Conclusion**

Data Quality Management turns "bad data" from a recurring complaint into a managed, measurable capability. The essentials are:

- Define quality as fitness for purpose, owned by the business, and expressed as measurable rules on critical data elements.
- Use dimensions (completeness, validity, uniqueness, accuracy, consistency, timeliness, integrity) to make quality concrete, and report detail alongside composite scores.
- Profile before setting rules, baseline before improving, and measure continuously at layered checkpoints.
- Run a disciplined issue process with root cause analysis, and prioritize prevention at the point of capture over repeated downstream cleansing.
- Use matching with human review for duplicates, preserve original values, and keep transformations auditable.
- Control quality with data contracts, observability, and circuit breakers, and publish quality results where consumers can see them.
- Scale proportionately, tier monitoring by criticality, and account for the sustainability cost of compute and duplicate data.

Organizations that manage data quality systematically gain more trustworthy decisions, lower rework, safer automation and AI, and a sustainable foundation for digital services.

**Related Topics**

- Data quality dimensions and ISO/IEC 25012 data quality model
- Data profiling techniques and tooling
- Master data management and golden record design
- Entity resolution and probabilistic record linkage
- Data observability and pipeline monitoring
- Data contracts and schema evolution
- Reference data management and code list governance
- Data cleansing, standardization, and address validation
- Root cause analysis methods for data defects
- Data quality scorecards and KPI design
- Data lineage and impact analysis
- Metadata management and business glossaries
- Data quality for machine learning (label quality, bias, drift)
- Data issue management and remediation workflows
- Data quality maturity assessment and cost of poor quality
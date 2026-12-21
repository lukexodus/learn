## Data Quality, Controls and Audit Trails


### Overview

Sustainability data used in external disclosures must be reliable enough to withstand scrutiny from regulators, investors, lenders, and independent assurance providers. Three complementary capabilities deliver that reliability:

- **Data quality (DQ)** is the degree to which data is fit for its intended purpose, measured through defined dimensions, rules, and thresholds.
- **Controls** are the policies, procedures, and automated mechanisms that prevent, detect, and correct errors or unauthorized changes in the reporting process.
- **Audit trails** are the chronological, tamper-evident records that show who did what, when, why, and from which source, so that any reported figure can be reconstructed and verified.

Together they form the evidence chain that supports assurance: quality rules find problems, controls make the process dependable, and audit trails prove it.

**Key Points**

- Data quality is measurable. If a rule cannot be expressed as a test with a threshold, it is an aspiration rather than a control.
- Controls should be designed against specific risks (misstatement, omission, manipulation, unauthorized change) and mapped to specific assertions about the reported data.
- An audit trail is only useful if it is complete, immutable or tamper-evident, time-stamped, attributable, and retained for the required period.
- Assurance readiness is a design property. Retrofitting evidence after the reporting period closes is costly and often incomplete.

---

### Conceptual Foundations

#### Data quality versus data governance versus controls

| Concept | Primary question | Typical artefact |
| --- | --- | --- |
| Data governance | Who is accountable, and by what policy? | Data owners, standards, data dictionary |
| Data quality | Is the data fit for purpose? | Rules, scores, profiling reports, issue logs |
| Internal control | Does the process reliably prevent or catch errors? | Risk and control matrix, control test results |
| Audit trail | Can every number be traced and reconstructed? | Event logs, lineage graphs, evidence packs |
| Assurance | Does an independent party conclude the information is reliable? | Assurance report, management letter |

#### Assertions applied to sustainability data

Assurance practitioners reason about whether reported information meets certain assertions. These are commonly adapted from financial audit concepts, and exact wording varies by standard and firm.

| Assertion | Meaning for sustainability data | Example control |
| --- | --- | --- |
| Occurrence | Reported activities actually happened | Match fuel litres to purchase records |
| Completeness | All in-scope data is included | Site-month submission tracker |
| Accuracy | Values and calculations are correct | Recalculation tests, unit validation |
| Cut-off | Data is in the correct period | Period lock, billing-period proration check |
| Classification | Data is assigned to the correct category | Scope and category mapping review |
| Consistency / comparability | Methods are applied consistently over time | Method change log, base-year policy |
| Presentation | Disclosure matches underlying data | Tie-out of report to approved dataset |

---

### Layered Assurance Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-labelledby="dqcTitle">
<title id="dqcTitle">Data Quality, Controls and Audit Trails Layered Model (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Data Quality, Controls and Audit Trails Layered Model (svg_diagram)</text>
<rect x="40" y="55" width="820" height="62" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="450" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Layer 4: Independent Assurance and Disclosure</text>
<text x="450" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Limited / reasonable assurance, regulator inquiries, investor questions, evidence packs</text>
<rect x="40" y="135" width="820" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="450" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Layer 3: Audit Trail and Lineage</text>
<text x="450" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Change logs | approvals | hash-chained events | column-level lineage | versioned datasets</text>
<rect x="40" y="215" width="820" height="62" rx="8" fill="#fff7e6" stroke="#c05621" />
<text x="450" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Layer 2: Internal Controls</text>
<text x="450" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Preventive | detective | corrective | segregation of duties | ITGC | review and sign-off</text>
<rect x="40" y="295" width="820" height="62" rx="8" fill="#e9f7ef" stroke="#2f855a" />
<text x="450" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Layer 1: Data Quality Management</text>
<text x="450" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Profiling | validation rules | anomaly detection | reconciliation | scoring | issue management</text>
<rect x="40" y="375" width="820" height="50" rx="8" fill="#edf2f7" stroke="#4a5568" />
<text x="450" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Foundation: Governed Sources (meters, ERP, HRIS, EHS, suppliers, documents)</text>
<text x="450" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ownership | data dictionary | methodology documents | access management</text>
<polygon points="450,372 440,362 460,362" fill="#4a5568" />
<polygon points="450,292 440,282 460,282" fill="#4a5568" />
<polygon points="450,212 440,202 460,202" fill="#4a5568" />
<polygon points="450,132 440,122 460,122" fill="#4a5568" />
</svg>

---

### Data Quality Management

#### Dimensions and metric definitions

| Dimension | Definition | Measurement formula |
| --- | --- | --- |
| Completeness | Share of expected data actually present | $C = \frac{N_{received}}{N_{expected}}$ |
| Accuracy | Agreement with a verified reference | $A = 1 - \frac{N_{errors}}{N_{tested}}$ |
| Timeliness | Share of data delivered by the deadline | $T = \frac{N_{on\,time}}{N_{total}}$ |
| Validity | Share conforming to format, domain, and range rules | $V = \frac{N_{valid}}{N_{total}}$ |
| Uniqueness | Share of records that are not duplicates | $U = 1 - \frac{N_{duplicates}}{N_{total}}$ |
| Consistency | Agreement between related values or systems | $K = \frac{N_{consistent\,pairs}}{N_{compared\,pairs}}$ |
| Traceability | Share of values with retrievable source evidence | $R = \frac{N_{with\,evidence}}{N_{total}}$ |

**Composite quality score**

$$DQS = \sum_{k=1}^{n} w_k \cdot s_k, \qquad \sum_{k=1}^{n} w_k = 1$$

where $s_k$ is the normalized score for dimension $k$ and $w_k$ is a policy-defined weight. Weights should reflect the risk of each dimension for the specific metric. For example, emissions metrics often weight accuracy and traceability higher, while a headcount metric may weight consistency across systems higher.

**Gating rule.** A composite score can hide a critical failure. Define *hard gates* (for example, completeness below a minimum or any unresolved blocking validation) that stop approval regardless of the weighted score.

#### Data quality lifecycle

1. **Profile** the data to learn distributions, null rates, value domains, and relationships.
2. **Define rules** in terms of dimensions, with owner, severity, threshold, and remediation path.
3. **Implement tests** close to the data (at ingestion, in transformation, before approval).
4. **Score and publish** results by metric, site, and period.
5. **Manage issues** through a ticketed workflow with root-cause categories.
6. **Improve** by fixing sources, not just correcting downstream values.

#### Rule severity model

| Severity | Behavior | Example |
| --- | --- | --- |
| Blocking | Record or batch cannot proceed | Missing unit, negative quantity, unknown site ID |
| Warning with required comment | Proceeds only after explanation | Month-over-month change above threshold |
| Informational | Logged for trend monitoring | Minor rounding differences |

#### Data contracts

A *data contract* is a machine-readable agreement between a data producer and its consumers that describes schema, semantics, quality expectations, and delivery timing. It moves quality checks from reactive to preventive.

**Example: data contract (YAML)**

```yaml
contract:
  name: site_energy_monthly
  version: 1.2.0
  owner: facilities-data-team
  delivery:
    frequency: monthly
    deadline_business_day: 5
  schema:
    - name: site_id
      type: string
      required: true
    - name: period
      type: string
      format: "YYYY-MM"
      required: true
    - name: activity_type
      type: string
      allowed: [electricity, natural_gas, diesel, district_heat]
    - name: quantity
      type: decimal
      min: 0
    - name: unit
      type: string
      allowed_by_activity:
        electricity: [kWh]
        natural_gas: [m3]
        diesel: [L]
        district_heat: [MWh]
    - name: origin_type
      type: string
      allowed: [metered, invoice, estimated]
    - name: source_ref
      type: string
      required_when: "origin_type != 'estimated'"
  quality:
    completeness_min: 0.98
    max_estimated_share: 0.10
  on_breach:
    notify: [data-steward, sustainability-lead]
    action: quarantine_batch
```

The contract format shown is a generic illustration, not a specific tool's syntax.

#### Completeness check in SQL

**Example**

```sql
-- Expected site-months versus received (PostgreSQL syntax; varies by database)
WITH expected AS (
    SELECT s.site_id, gs::date AS period_start
    FROM dim_site s
    CROSS JOIN generate_series('2026-01-01'::date, '2026-12-01'::date, interval '1 month') AS gs
    WHERE s.in_reporting_scope = TRUE
),
received AS (
    SELECT DISTINCT site_id, period_start
    FROM fact_activity_data
    WHERE activity_type = 'electricity'
      AND approval_status IN ('submitted', 'approved')
)
SELECT e.site_id, e.period_start
FROM expected e
LEFT JOIN received r
  ON r.site_id = e.site_id AND r.period_start = e.period_start
WHERE r.site_id IS NULL
ORDER BY e.site_id, e.period_start;
```

Each returned row is a missing site-month, which can feed a chasing workflow and the completeness metric $C$.

#### Statistical anomaly detection

Simple threshold rules (for example, plus or minus 20 percent versus the prior month) are easy to explain but generate false positives when seasonality exists. A robust statistical alternative uses the median and the median absolute deviation (MAD), which resist distortion by the very outliers being sought.

$$MAD = \text{median}\left(\left|x_i - \tilde{x}\right|\right), \qquad M_i = \frac{0.6745\,(x_i - \tilde{x})}{MAD}$$

where $\tilde{x}$ is the median. A common rule of thumb flags values with $|M_i| > 3.5$.

**Example**

```python
import pandas as pd

s = pd.Series(
    [100, 104, 98, 101, 103, 99, 102, 100, 97, 160, 101, 99],
    index=pd.period_range("2025-01", periods=12, freq="M"),
    name="kwh_thousands",
)

med = s.median()
mad = (s - med).abs().median()
mz = 0.6745 * (s - med) / mad
flags = s[mz.abs() > 3.5]

print(med, mad)
print(pd.DataFrame({"value": flags, "modified_z": mz[flags.index].round(2)}))
```

**Output**



```
100.5 1.5
         value  modified_z
2025-10    160       26.76
```

Month 2025-10 is flagged. A flag is a prompt for explanation (a meter fault, a production campaign, a data-entry error), not a conclusion. For sites with strong seasonality, compute the baseline per season or use deseasonalized residuals. Behavior and thresholds should be tuned to the metric.

#### Reconciliation controls

Reconciliation tests whether two independent views of the same quantity agree within a tolerance.

$$\left| \sum_{i} x_i - X \right| \le \tau \cdot X$$

where $x_i$ are component values (for example, site-level energy), $X$ is the reference total (for example, a corporate utility ledger), and $\tau$ is a relative tolerance set by policy.

| Reconciliation | Source A | Source B |
| --- | --- | --- |
| Energy | Meter data | Utility invoices |
| Fuel | Fleet telematics | Fuel card purchases |
| Headcount | HRIS | Payroll |
| Revenue-aligned metrics | Sustainability dataset | General ledger |
| Roll-up | Sum of sites | Consolidated figure |

#### Uncertainty as a quality attribute

Quality includes knowing how uncertain a number is. For a single emission calculation with independent activity-data and factor uncertainties expressed as relative values:

$$U_E = \sqrt{U_A^2 + U_{EF}^2}$$

For a sum of independent emission sources:

$$U_{total} = \frac{\sqrt{\sum_i (U_i \cdot E_i)^2}}{\sum_i E_i}$$

**Example (illustrative values).** If activity data uncertainty is 2 percent and the factor uncertainty is 5 percent, then $U_E = \sqrt{2^2 + 5^2} \approx 5.39\%$. For two Scope 1 sources, gas at 30.3 tCO2e with 6 percent uncertainty and diesel at 10.72 tCO2e with 4 percent uncertainty:

$$U_{total} = \frac{\sqrt{(0.06 \times 30.3)^2 + (0.04 \times 10.72)^2}}{41.02} \approx 4.55\%$$

This analytical approach assumes independence and roughly symmetric, small uncertainties. Correlated errors or large uncertainties require other methods such as Monte Carlo simulation.

#### Data quality tiers for estimates

Label each record with an **origin type** so quality can be aggregated and reported honestly.

| Origin type | Typical reliability | Evidence expected |
| --- | --- | --- |
| Metered / measured | Highest | Calibration records, meter IDs |
| Invoice / document-based | High | Invoice reference |
| Supplier-specific primary | Medium to high | Supplier statement, method note |
| Calculated from proxies | Medium | Proxy parameters, method ID |
| Spend-based or modelled | Lower | Spend extract, factor and currency basis |
| Manually estimated | Lowest | Estimator, rationale, approver |

---

### Internal Controls over Sustainability Reporting

#### Frameworks

- **COSO Internal Control, Integrated Framework** (five components: control environment, risk assessment, control activities, information and communication, monitoring) is widely used for financial reporting. COSO also published guidance on applying internal control concepts to sustainability reporting (often abbreviated ICSR); confirm the current edition before adopting it.
- **Three lines model**: first line (operations and data owners) runs controls, second line (risk, compliance, sustainability governance) oversees and challenges, third line (internal audit) provides independent assurance.
- Regulatory regimes may require a description of internal control and risk management processes for sustainability reporting; the specifics depend on jurisdiction.

#### Control taxonomy

| Dimension | Types | Notes |
| --- | --- | --- |
| Timing | Preventive, detective, corrective | Prefer preventive for high-risk points |
| Nature | Manual, automated, IT-dependent manual | Automated controls are more consistent but need IT general controls |
| Level | Entity-level, process-level, transaction-level | Entity-level sets tone and structure |
| Frequency | Continuous, daily, monthly, quarterly, annual, event-driven | Drives testing sample size |

#### Risk assessment for data points

A simple scoring model rates each data point (or metric) on likelihood and impact of misstatement:

$$R_{inh} = L \times I$$

Residual risk after considering control effectiveness $CE \in [0,1]$:

$$R_{res} = R_{inh} \times (1 - CE)$$

[Inference: this multiplicative model is a simplification used for prioritization; real assessments also use qualitative judgment.]

**Inherent risk factors to score**

- Complexity of calculation or estimation
- Degree of manual intervention
- Number of contributing sites or systems
- Reliance on third-party data
- Judgment required (boundaries, allocations, assumptions)
- Prior-period errors or restatements
- Incentive or pressure to meet targets
- Rapidly changing rules or methods

#### Risk and control matrix (excerpt)

| ID | Risk | Assertion | Control | Type | Frequency | Owner | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| C-01 | Missing site data causes understated totals | Completeness | Submission tracker with automated reminders and escalation | Detective, automated | Monthly | Data steward | Tracker export |
| C-02 | Wrong unit applied | Accuracy | Unit validation against allowed list per activity type | Preventive, automated | Per record | Data engineering | Rule config, rejection log |
| C-03 | Outdated emission factor used | Accuracy | Factor library with validity dates; annual review and approval | Preventive, manual | Annual | Sustainability lead | Review sign-off |
| C-04 | Unexplained variance | Occurrence, accuracy | Variance analysis with mandatory commentary above threshold | Detective, manual | Monthly | Site controller | Signed variance report |
| C-05 | Data changed after approval | Cut-off, integrity | Period lock; reopen requires dual approval | Preventive, automated | Per period | Finance controller | Lock log |
| C-06 | Unauthorized manual override | Integrity | Role-based access; overrides require reason code and second approver | Preventive, automated | Per event | System owner | Override log |
| C-07 | Report differs from approved dataset | Presentation | Tie-out of every reported figure to the locked dataset | Detective, manual | Per report | Reporting lead | Tie-out workbook |
| C-08 | Calculation logic error after change | Accuracy | Peer review and regression tests before deploying formula changes | Preventive, manual | Per change | Data engineering | Pull request, test results |

#### Segregation of duties

| Activity | Submitter | Reviewer | Approver | System admin |
| --- | --- | --- | --- | --- |
| Enter or upload data | Allowed | Not allowed | Not allowed | Not allowed |
| Review and comment | Not allowed | Allowed | Allowed | Not allowed |
| Approve period | Not allowed | Not allowed | Allowed | Not allowed |
| Change factor library | Not allowed | Allowed (peer) | Allowed (owner) | Technical change only |
| Change access rights | Not allowed | Not allowed | Not allowed | Allowed with ticket |

Conflicts should be enforced through role design in the platform rather than by policy alone.

#### IT general controls and application controls

| Area | Control examples |
| --- | --- |
| Access management | Least privilege, joiner-mover-leaver process, periodic access recertification |
| Change management | Version control, code review, separate environments, approved deployments |
| Operations | Job monitoring, backup and restore tests, incident management |
| Data integrity | Checksums for file transfers, schema enforcement, immutable raw layer |
| Application controls | Input validation, calculation logic, approval workflows, locked periods |

**End-user computing (spreadsheets).** Where spreadsheets remain in the process, apply controls: inventory of critical files, version and naming control, protected formulas, input and output checks, independent review, and storage in controlled repositories. Reduce reliance on them over time.

#### Controls for estimates and judgment

- Document the method, assumptions, source of parameters, and range of reasonable alternatives.
- Perform sensitivity analysis on material assumptions.
- Require management review and approval of significant judgments.
- Retain prior-period comparison and reasons for method changes.

#### Controls for AI-assisted steps

When language models or machine learning classify spend, extract document fields, or draft commentary:

- Log model identifier, version, prompt or configuration, and input reference.
- Set confidence thresholds and route low-confidence items to human review.
- Perform periodic sample testing against human-verified ground truth and track error rates.
- Prohibit autonomous changes to approved data; AI outputs enter as proposals subject to the normal approval controls.

[Inference: accuracy depends on the model and document types and should be measured on your own data rather than assumed.]

---

### Audit Trails and Lineage

#### Audit trail requirements

An effective audit trail records, for every material event:

| Element | Description | Example |
| --- | --- | --- |
| Who | Authenticated identity or service account | `steward_1` |
| What | Object and field changed, old and new values | `kwh: 120000 to 118500` |
| When | Time stamp, preferably in UTC with consistent clock source | `2026-02-04T14:40:00Z` |
| Why | Reason code or free-text justification | `invoice correction INV-0042` |
| Source | Origin system and document or transaction reference | `ERP:GR-88213` |
| Context | Dataset version, calculation version, workflow step | `dataset_v7, calc_v3.2` |
| Outcome | Approval, rejection, lock, release | `approved` |

#### Properties of a trustworthy audit trail

- **Completeness**: all relevant events are captured, including reads of sensitive data where policy requires.
- **Immutability or tamper-evidence**: entries cannot be altered or deleted without detection.
- **Attribution**: actions are tied to individuals, not shared accounts.
- **Time integrity**: synchronized time sources.
- **Retention**: kept for the legally and contractually required period.
- **Accessibility**: retrievable and understandable by reviewers and auditors.

#### Append-only audit table

**Example**

```sql
CREATE TABLE audit_event (
    event_id        BIGSERIAL PRIMARY KEY,
    occurred_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
    actor_id        VARCHAR(100) NOT NULL,
    action          VARCHAR(30)  NOT NULL,   -- 'insert','update','approve','lock','reopen','override'
    object_type     VARCHAR(50)  NOT NULL,
    object_id       VARCHAR(100) NOT NULL,
    field_name      VARCHAR(100),
    old_value       TEXT,
    new_value       TEXT,
    reason_code     VARCHAR(30),
    reason_text     TEXT,
    source_ref      VARCHAR(200),
    dataset_version INT,
    calc_version    VARCHAR(20),
    prev_hash       CHAR(64),
    row_hash        CHAR(64)
);

-- Block updates and deletes (PostgreSQL-style trigger; syntax varies by database)
CREATE OR REPLACE FUNCTION prevent_audit_mutation() RETURNS trigger AS $$
BEGIN
    RAISE EXCEPTION 'audit_event is append-only';
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_audit_no_update
BEFORE UPDATE OR DELETE ON audit_event
FOR EACH ROW EXECUTE FUNCTION prevent_audit_mutation();
```

A database trigger deters casual tampering but does not stop a privileged administrator. Stronger protection comes from write-once storage, restricted administrative access, external log shipping, and periodic anchoring of hash values in a separate system.

#### Tamper-evident hash chain

Each entry stores the hash of the previous entry together with its own content. Altering any past entry breaks every subsequent hash.

$$h_i = H(h_{i-1} \,\|\, \text{payload}_i)$$

where $H$ is a cryptographic hash such as SHA-256 and $\|$ denotes concatenation.

**Example**

```python
import hashlib
import json

def entry_hash(prev_hash: str, payload: dict) -> str:
    body = json.dumps(payload, sort_keys=True, separators=(",", ":"))
    return hashlib.sha256((prev_hash + body).encode("utf-8")).hexdigest()

def append(log: list, payload: dict) -> None:
    prev = log[-1]["hash"] if log else "GENESIS"
    log.append({"payload": payload, "prev": prev, "hash": entry_hash(prev, payload)})

def verify(log: list):
    prev = "GENESIS"
    for i, e in enumerate(log):
        if e["prev"] != prev or e["hash"] != entry_hash(prev, e["payload"]):
            return False, i
        prev = e["hash"]
    return True, None

log = []
append(log, {"record": 1, "field": "kwh", "old": None, "new": 120000,
             "user": "site_a", "ts": "2026-02-03T09:12:00Z"})
append(log, {"record": 1, "field": "kwh", "old": 120000, "new": 118500,
             "user": "steward_1", "ts": "2026-02-04T14:40:00Z",
             "reason": "invoice correction INV-0042"})
append(log, {"record": 1, "action": "approve",
             "user": "lead_1", "ts": "2026-02-05T10:05:00Z"})

print(verify(log))
log[1]["payload"]["new"] = 90000   # simulated tampering
print(verify(log))
```

**Output**



```
(True, None)
(False, 1)
```

The second verification fails at index 1, the tampered entry. In production, the chain head hash should be periodically written to an independent location so that the entire log cannot be silently rebuilt.

#### Data lineage

Lineage describes how a reported value is derived from sources through transformations.

| Level | Describes | Use |
| --- | --- | --- |
| Table or dataset-level | Which datasets feed which | Impact analysis, system documentation |
| Column-level | Which fields feed which calculations | Metric derivation, formula audit |
| Record-level | Which source records contribute to a figure | Drill-down for auditors |
| Process-level | Which steps, people, and approvals touched the data | Control evidence |

Two commonly used open specifications are **OpenLineage** (an open standard for collecting lineage metadata from jobs and runs) and **W3C PROV** (a provenance model built around entities, activities, and agents). Adopt them where tooling supports it to avoid proprietary lock-in.

**Mermaid view of an auditable data flow**

```mermaid
flowchart LR
    A[Source system or document] --> B[Raw immutable landing zone]
    B --> C[Validation and DQ rules]
    C -- Blocking failure --> Q[Quarantine and issue ticket]
    Q --> B
    C -- Pass or warn --> D[Curated dataset]
    D --> E[Calculation engine with factor library]
    E --> F[Review and approval workflow]
    F -- Approved --> G[Locked versioned dataset]
    F -- Rejected --> Q
    G --> H[Disclosure and reports]
    G --> I[Evidence pack for assurance]
    B -. events .-> L[(Audit log)]
    C -. events .-> L
    E -. events .-> L
    F -. events .-> L
    G -. events .-> L
    L -. lineage and logs .-> I
```

#### Versioning, locking, and restatements

- **Dataset versioning**: every approved period has an immutable version identifier.
- **Period lock**: after approval, changes require a controlled reopen with documented reason and dual authorization.
- **Restatement process**: classify the cause (data error, method change, factor update, boundary change, structural change), quantify the impact, record approvals, and retain both original and restated values.
- **Base-year recalculation policy**: define significance thresholds and triggers (for example, acquisitions, divestments, method improvements) in advance so decisions are not made ad hoc.

**Example restatement log entry**

| Field | Value |
| --- | --- |
| Restatement ID | RS-2026-004 |
| Metric | Scope 2 location-based emissions, FY2025 |
| Original value | 48,000 tCO2e |
| Restated value | 47,200 tCO2e |
| Cause | Corrected grid factor for one region |
| Impact | Minus 800 tCO2e (minus 1.7 percent) |
| Approved by | Sustainability lead; finance controller |
| Disclosed in | FY2026 report, restatement note |

---

### Evidence Management and Assurance Readiness

#### Assurance standards and levels

| Standard | Scope (general description) |
| --- | --- |
| ISAE 3000 (Revised) | Assurance engagements other than audits or reviews of historical financial information |
| ISAE 3410 | Assurance engagements on greenhouse gas statements |
| ISSA 5000 | General requirements for sustainability assurance engagements, issued by the IAASB; effective for periods beginning on or after a stated date (commonly cited as late 2026), so confirm the current status and jurisdictional adoption |
| Jurisdiction-specific standards and national variants | May apply instead of or in addition to the above |

**Assurance levels**

- **Limited assurance**: negative-form conclusion ("nothing came to our attention"), based on less extensive procedures.
- **Reasonable assurance**: positive-form conclusion, based on more extensive testing, closer to a financial audit.

Which level applies, to which disclosures, and on what timeline depends on the regime (for example, regulation or voluntary choice) and may change. Verify against current legal texts.

#### Typical assurance procedures

1. Understand the process and boundary.
2. Assess risks of material misstatement.
3. Evaluate design of controls.
4. Test operating effectiveness of selected controls (inquiry, observation, inspection, re-performance).
5. Perform substantive procedures (recalculation, analytical review, agreement to source documents, site visits).
6. Evaluate misstatements against materiality.
7. Form a conclusion and report, with any management letter.

#### Control testing sample sizes

Practitioners often base the number of items tested on how frequently a control operates. The following are *common practice guidelines*; actual sample sizes depend on firm methodology and risk. [Inference]

| Control frequency | Typical sample range |
| --- | --- |
| Annual | 1 |
| Quarterly | 2 |
| Monthly | 2 to 5 |
| Weekly | 5 to 15 |
| Daily | 20 to 40 |
| Multiple times per day or automated | 25 to 60 for manual; often one test per configuration for automated controls with effective ITGC |

#### Materiality in sustainability assurance

Quantitative materiality may be set as a percentage of a reference metric (for example, a share of total reported emissions), combined with qualitative factors (legal significance, sensitivity of a target, stakeholder interest). Illustrative planning logic:

$$M_{plan} = p \times E_{total}$$

where $p$ is a percentage chosen by the practitioner. Individual misstatements are aggregated and compared with $M_{plan}$ and a lower performance threshold. Practitioners decide actual thresholds; management should not rely on guessed percentages.

#### Evidence pack structure (per metric)

| Section | Content |
| --- | --- |
| Definition | Metric definition, unit, framework mapping |
| Methodology | Boundary, method, factors, estimation rules, limitations |
| Data | Locked dataset extract with version identifier |
| Source evidence | Invoices, meter reads, HR extracts, supplier statements |
| Calculation | Query or workbook, factor references, recalculation |
| Controls | Control descriptions, test results, exceptions and remediation |
| Review | Variance analysis, commentary, approvals |
| Changes | Restatements, method changes, factor updates |
| Tie-out | Link from the reported figure to the dataset |

**Retention.** Retain evidence for the period required by regulation, contract, or policy, whichever is longest. Retention requirements vary by jurisdiction, and personal data must also respect minimization and deletion obligations.

---

### Worked Scenario: Monthly Close with Controls

A company with 40 sites runs a monthly cycle for electricity and fuel data.

1. **Day 1 to 5: collection.** Sites submit through a form enforcing unit and required evidence upload (control C-02, preventive). The automated tracker reports completeness and escalates missing sites (C-01).
2. **Day 6: validation.** Batch rules run. A site with negative fuel quantity is blocked and returned. A site with electricity 59.5 thousand kWh above its median is flagged by the MAD rule, and the site controller must provide commentary (C-04).
3. **Day 7: reconciliation.** Sum of site electricity compared with the utility ledger. Difference of 0.4 percent is within the 1 percent tolerance and logged.
4. **Day 8: calculation.** Calculation engine joins activity data to the factor library by activity type, unit, region, and validity date. Calculation version is recorded.
5. **Day 9: review.** Sustainability lead reviews variance report and estimated-share metrics. Estimated share of 8 percent is below the 10 percent limit in the data contract.
6. **Day 10: approval and lock.** Finance controller approves; the period is locked and assigned dataset version 7 (C-05). Audit events for each step are written to the append-only log.
7. **Quarterly:** Internal audit samples three site-months, traces them from the report back to source documents using lineage and evidence references, and records exceptions.
8. **Annual:** The assurance provider receives evidence packs, access to the audit log and lineage views, and performs testing.

---

### Maturity Model

| Level | Data quality | Controls | Audit trail |
| --- | --- | --- | --- |
| 1 Ad hoc | Manual checks, no scoring | Informal, person-dependent | Email and file versions |
| 2 Repeatable | Standard templates and checklists | Documented review steps | Change comments in spreadsheets |
| 3 Defined | Central rule set, DQ metrics per period | Risk and control matrix, defined owners | Central log of submissions and approvals |
| 4 Managed | Automated validation, anomaly detection, DQ dashboards | Automated and monitored controls, ITGC coverage | Immutable logs, column-level lineage, evidence packs |
| 5 Optimized | Continuous monitoring, predictive issue detection, data contracts with suppliers | Continuous controls monitoring, integration with enterprise risk | Real-time lineage, cryptographic integrity, auditor read-only access |

**Operational KPIs**

- Share of data points covered by automated validation
- DQ score by metric and site, plus trend
- Percentage of blocking exceptions resolved within service level
- Estimated-data share per metric
- Number of post-approval changes and restatements
- Percentage of controls tested with no exceptions
- Percentage of reported figures with complete lineage and evidence
- Assurance findings by severity and time to remediate

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Rules exist only in documents, not in systems | Inconsistent enforcement | Implement as automated tests with logs |
| Alert fatigue from too many warnings | Real issues ignored | Tune thresholds, use severity tiers, review false-positive rates |
| Overwriting corrected values with no history | No reconstruction possible | Append-only changes with old and new values |
| Shared accounts or generic admin logins | No attribution | Individual identities, privileged access management |
| Controls designed but never evidenced | Failed operating effectiveness testing | Capture evidence automatically at the point of execution |
| Manual overrides without second review | Manipulation risk | Reason codes, dual approval, periodic override analysis |
| Lineage broken by spreadsheet steps | Gaps in traceability | Move calculations into governed pipelines or control spreadsheets rigorously |
| Treating estimates as measured data | Overstated reliability | Origin-type labels and estimated-share disclosure |
| Unsynchronized clocks across systems | Unreliable event ordering | Central time source, UTC storage |
| Logs retained shorter than required | Evidence unavailable | Align retention policy with regulatory and contractual obligations |
| Changing methods without documentation | Non-comparable trends | Method change log with impact quantification |
| Relying on control testing once a year | Late discovery of failures | Continuous monitoring plus periodic independent testing |

---

### Implementation Roadmap

1. **Inventory and prioritize**: list reported metrics, rate inherent risk, and focus on high-risk, high-visibility data first.
2. **Define quality rules and thresholds** with data owners; record them in a catalogue.
3. **Build the risk and control matrix** and map each control to an assertion, owner, frequency, and evidence.
4. **Automate preventive checks** at ingestion and in forms.
5. **Establish the audit log and period lock** before expanding automation, so every later change is traceable.
6. **Add lineage** for the highest-risk metrics, then widen coverage.
7. **Run a dry-run assurance exercise** (internal audit or a readiness review) to find gaps before an external engagement.
8. **Monitor and improve** using KPIs, root-cause analysis of exceptions, and periodic control redesign.

**Conclusion**

Data quality rules catch problems early, controls make the reporting process dependable, and audit trails make every figure reconstructable. The three are most effective when designed together: a rule that fires should create a logged issue, a control should produce its own evidence, and every approved number should carry lineage back to its source. Organizations that invest in this foundation reduce restatement risk, shorten assurance cycles, and gain confidence in using sustainability data for decisions. Standards, regulatory requirements, and assurance expectations differ by jurisdiction and change over time, so confirm current requirements with primary sources before finalizing policy.

**Related Topics**

- COSO-based internal control over sustainability reporting
- Three lines model for sustainability governance
- Data contracts and producer-consumer agreements
- Statistical process control and anomaly detection for operational data
- Emission factor governance and versioning
- Digital tagging (XBRL) and machine-readable disclosure integrity
- ISAE 3000, ISAE 3410, and ISSA 5000 engagement planning
- Continuous controls monitoring
- Lineage standards (OpenLineage, W3C PROV)
- Records retention and privacy in sustainability data
- Uncertainty analysis and Monte Carlo methods for GHG inventories
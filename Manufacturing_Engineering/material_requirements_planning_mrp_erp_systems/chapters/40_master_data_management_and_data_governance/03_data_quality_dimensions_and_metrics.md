## Data Quality Dimensions and Metrics


### Overview

Data quality dimensions are the standardized attributes against which the fitness of enterprise data is evaluated. In ERP/MRP systems, data quality is not an abstract IT concern — a single inaccurate lead time or duplicate material record propagates directly into MRP net requirements calculations, procurement decisions, and financial postings. This section defines the core quality dimensions, how each is measured, and how metrics translate into monitoring and remediation programs, building on the governance roles and processes covered previously.

### The Core Quality Dimensions

```mermaid
flowchart TD
    DQ[Data Quality (svg_diagram)] --> COMP[Completeness]
    DQ --> ACC[Accuracy]
    DQ --> CONS[Consistency]
    DQ --> TIME[Timeliness]
    DQ --> UNIQ[Uniqueness]
    DQ --> VALID[Validity]
    DQ --> INTEG[Integrity]
```



```
#### 1. Completeness

Whether required fields are populated.

- **Definition**: the proportion of mandatory attributes that contain a non-null, non-placeholder value.
- **Example**: a material master missing the "planned delivery time" field will not generate correctly timed planned orders in MRP, even though the record technically exists and passes basic system validation.

$$\text{Completeness} = \frac{\text{Number of populated mandatory fields}}{\text{Total mandatory fields} \times \text{Number of records}} \times 100\%$$

**Key Points**
- Completeness should be measured only against *mandatory* fields defined by governance policy, not all fields — an optional field being blank is not a quality defect.
- Different material types have different mandatory field sets (a service material does not need a weight field), so completeness rules must be segmented by object type/category.

#### 2. Accuracy

Whether the recorded value correctly reflects the real-world state.

- **Definition**: the degree to which data values match a verified ground truth (an external system, a physical count, an authoritative registry).
- **Example**: an inventory record showing 500 units on-hand when a physical cycle count finds 420 is an accuracy defect, not a completeness or format issue — the field is populated and well-formed but wrong.

$$\text{Accuracy Rate} = \frac{\text{Records matching verified source}}{\text{Total records verified}} \times 100\%$$

**Key Points**
- Accuracy is the most expensive dimension to measure directly, since it typically requires an independent verification source (cycle counts for inventory, bank verification for vendor accounts, government registries for tax IDs).
- Proxy measures are common where direct verification is impractical — e.g., inventory accuracy inferred from the frequency and magnitude of adjustment postings rather than continuous physical counts.

#### 3. Consistency

Whether data conforms to defined formats and does not contradict itself across records or systems.

- **Definition**: adherence to standardized formats, naming conventions, and cross-field/cross-system logical coherence.
- **Example**: a customer's address recorded as "123 Main St, Suite 4" in the ERP but "123 Main Street #4" in the CRM is a consistency defect even if both are individually accurate.

**Key Points**
- Consistency has two sub-forms: **intra-system** (does the material description follow the naming convention?) and **inter-system** (does the same customer record match across ERP, CRM, and APS?).
- Inter-system consistency is directly relevant to the ERP/APS integration architecture covered earlier — divergence here is what reconciliation jobs are designed to detect.

#### 4. Timeliness

Whether data reflects the current real-world state within an acceptable lag.

- **Definition**: the elapsed time between a real-world change and its reflection in the system of record.
- **Example**: a vendor's updated lead time (now 30 days instead of 15) not being updated in the material master for six weeks causes MRP to plan orders too late, producing stockouts despite the vendor's actual capability.

$$\text{Timeliness Lag} = t_{\text{system update}} - t_{\text{real-world change}}$$

**Key Points**
- Timeliness thresholds should be risk-weighted: a change to a strategic long-lead-time component's lead time warrants near-immediate update; a cosmetic description change does not.
- In real-time/event-driven ERP-APS integration architectures, timeliness is largely an infrastructure property (sync latency); in batch architectures, it is a design parameter (refresh frequency) directly traded off against system load.

#### 5. Uniqueness

Whether each real-world entity is represented by exactly one record.

- **Definition**: absence of duplicate records referring to the same entity.
- **Example**: the same vendor entered twice under slightly different names ("Acme Corp" and "Acme Corporation") fragments spend visibility and can cause duplicate payments.

$$\text{Duplicate Rate} = \frac{\text{Number of duplicate records}}{\text{Total records}} \times 100\%$$

**Key Points**
- Duplicate detection typically uses fuzzy matching (Levenshtein distance, phonetic algorithms like Soundex, tokenized address matching) rather than exact string comparison, since duplicates rarely match character-for-character.
- Prevention (fuzzy-match at creation time) is markedly cheaper than remediation (merge/deduplication after the fact, which requires transaction history reassignment).

#### 6. Validity

Whether data conforms to defined business rules and domain constraints, independent of real-world accuracy.

- **Definition**: conformance to syntactic and semantic rules (data type, range, allowed value sets, referential constraints).
- **Example**: a lot size field containing a negative number is invalid regardless of whether it's "accurate" — the value violates the domain's business logic.

**Key Points**
- Validity is largely enforceable at the point of entry through field-level validation rules, dropdown/value-list constraints, and cross-field logic checks (e.g., "ship-to date cannot precede order date").
- Validity is a necessary but not sufficient condition for accuracy — a validly formatted tax ID can still belong to the wrong entity.

#### 7. Integrity

Whether relationships between data objects remain intact and referentially sound.

- **Definition**: absence of orphaned records or broken relationships across linked objects (e.g., a BOM component referencing a material number that has been deleted).
- **Example**: a routing referencing a work center that was deleted without updating dependent routings breaks capacity planning for every order using that routing.

### Metric Aggregation and Scorecards

```mermaid
flowchart LR
    A[Raw Field-Level Checks (svg_diagram)] --> B[Record-Level Score]
    B --> C[Domain-Level Score]
    C --> D[Enterprise Scorecard]
    D --> E[Executive Reporting]
    C --> F[Steward Remediation Queue]
```
```

A composite domain-level quality score is typically a weighted aggregate across dimensions:

$$Q_{\text{domain}} = \sum_{i=1}^{n} w_i \cdot D_i, \quad \sum_{i=1}^{n} w_i = 1$$

where $D_i$ is the normalized score (0–100%) for dimension $i$, and $w_i$ reflects the business-criticality weighting assigned by the data owner (e.g., Accuracy may be weighted more heavily than Completeness for the Vendor domain given fraud/compliance exposure).

**Key Points**

- Weights should be domain-specific and owner-approved, not uniform across all master data types — a weighting scheme appropriate for Finance master data (accuracy-heavy) differs from one appropriate for descriptive material text fields (completeness-heavy).
- Scorecards should distinguish **critical field** scores from **all-field** scores; a 98% overall completeness score can mask a 40% completeness rate on a single MRP-critical field.

### Linking Quality Metrics to Business Impact

| Data Quality Defect | Downstream Business Impact |
| --- | --- |
| Missing/incorrect lead time (Material) | MRP generates late planned orders → stockouts |
| Duplicate vendor record | Fragmented spend visibility, duplicate payment risk |
| Stale inventory balance | Inaccurate net requirements calculation in MRP |
| Inconsistent UoM conversion factor | Incorrect planned order quantities on APS write-back |
| Invalid GL account mapping | Misstated financial postings, audit findings |
| Incomplete customer credit data | Sales orders blocked or credit risk unmanaged |

**Key Points**

- Framing quality metrics in terms of downstream operational/financial impact (rather than abstract percentage scores) is generally more effective for securing continued governance investment, since it ties directly to KPIs stakeholders already track (forecast accuracy, on-time delivery, days sales outstanding).

### Monitoring Approaches

- **Rule-Based Validation**: automated checks run against defined business rules (field format, range, mandatory presence) — typically executed via batch jobs or embedded in creation/change workflows.
- **Statistical Profiling**: outlier detection (e.g., a lead time value far outside the historical distribution for similar materials) to flag likely errors even when individually valid.
- **Cross-System Reconciliation**: comparing the same entity's attributes across ERP, APS, and MDM systems to surface inter-system consistency defects.
- **Sampling-Based Audits**: periodic manual verification of a statistically representative sample, used especially for accuracy dimensions that cannot be fully automated (e.g., physical inventory counts).

### Common Pitfalls

**Key Points**

- Measuring completeness alone and treating a high completeness score as a proxy for overall quality, while accuracy and consistency defects go undetected.
- Applying uniform quality thresholds across all fields regardless of business criticality, diluting attention away from MRP/finance-critical fields.
- Building quality dashboards that report scores without linking them to remediation workflows or business impact, causing the program to stall at "measurement" without driving improvement.
- Underinvesting in duplicate prevention at data entry, resulting in an ever-growing remediation backlog that recurring cleanup projects can never fully catch up with.
- Treating quality metrics as a one-time audit deliverable rather than a continuously monitored operating metric tied to governance SLAs.

### Related Topics

- Fuzzy matching and deduplication algorithms for master data (Levenshtein, Soundex, tokenized matching)
- Statistical profiling and outlier detection techniques for automated data quality monitoring
- Root-cause analysis frameworks for systemic data quality issues
- Data quality tooling (Informatica Data Quality, SAP MDG data quality services, Talend)
- Linking data quality KPIs to MRP/planning accuracy metrics (forecast bias, schedule adherence)
- Statistical process control applied to ongoing data quality monitoring
## Data Quality Assessment and Cleansing


### Overview

Data quality assessment and cleansing is the systematic process of evaluating raw cost and operational data for reliability, completeness, and consistency, then correcting or documenting identified issues before that data is used as an input to a Total Cost of Ownership (TCO) or Make-or-Buy model. Cost estimates are only as reliable as the data feeding them; data drawn from interviews, surveys, time studies, system logs, and vendor quotes each carry distinct quality risks that must be actively assessed rather than assumed away. Skipping this step is one of the most common — and least visible — sources of error in an otherwise methodologically sound TCO analysis.

**Key Points**

- Data quality has multiple distinct dimensions (accuracy, completeness, consistency, timeliness, validity, uniqueness), each requiring different assessment techniques.
- Cleansing decisions (correct, exclude, flag, or impute) should be documented and auditable, not applied silently.
- Data quality assessment should occur before the data enters cost calculations, since errors propagate and compound through downstream formulas (labor rate × hours, failure rate × cost per event, discounted multi-year projections).
- The appropriate rigor of data quality assessment should scale with the estimate class of the analysis — a Class 5 screening estimate warrants lighter data vetting than a Class 1 contract-ready estimate.

### Dimensions of Data Quality

| Dimension | Definition | Example Issue in TCO Data |
| --- | --- | --- |
| Accuracy | Data correctly reflects the real-world value it represents | Self-reported labor hours that don't match system log timestamps |
| Completeness | All required data points are present, with no missing values | Survey responses missing for a subset of cost categories |
| Consistency | Data agrees across sources and does not internally contradict itform | Two departments reporting different overhead multipliers for the same cost pool |
| Timeliness | Data reflects the current or relevant period, not stale figures | Using a 3-year-old vendor quote in a current TCO comparison |
| Validity | Data conforms to expected format, range, or business rules | A negative value recorded for annual maintenance hours |
| Uniqueness | No unintended duplicate records inflating aggregate figures | The same maintenance work order counted twice across two source systems |

### Assessment Techniques

#### 1. Profiling

Statistical and structural examination of a dataset to characterize its shape, distribution, and anomalies before any correction is applied.

- **Summary statistics**: Mean, median, standard deviation, min/max for numeric cost fields — used to identify implausible outliers (e.g., a reported repair time of 400 hours for a task with a typical range of 2–6 hours).
- **Missing-value analysis**: Percentage of null/blank values per field, and whether missingness is random or systematically correlated with a particular respondent group, time period, or data source (non-random missingness is a stronger signal of a data collection problem than a low but random missing rate).
- **Frequency/distribution checks**: Identifying values that cluster suspiciously (e.g., a high proportion of survey responses at exactly "5 hours," suggesting rounding or low-effort responses rather than genuine measurement).
- **Cross-tabulation**: Comparing a variable across subgroups (e.g., average reported task time by department) to detect systematic divergence that may indicate inconsistent definitions or measurement practices.

#### 2. Validation Rules

Explicit business-rule checks applied to each record.

$$\text{Valid record} = \bigwedge_{i=1}^{n} \text{Rule}_i(\text{record})$$

Where each $\text{Rule}_i$ is a logical constraint — e.g., "annual maintenance hours must be $\geq 0$ and $\leq 8{,}760$," "loaded labor rate must fall within the organization's published salary band range," or "failure event cost must not exceed the asset's total replacement cost."

**Example validation rule set for a labor-hours dataset:**

| Field | Rule | Action if Violated |
| --- | --- | --- |
| Hours per week | $0 \leq x \leq 80$ | Flag for manual review |
| Loaded hourly rate | Within ±25% of the role's published rate band | Flag for manual review |
| Respondent ID | Must exist in active employee roster | Exclude record |
| Survey completion time | $\geq 60$ seconds | Flag as potential low-effort response |

#### 3. Cross-Source Triangulation

Comparing the same underlying fact as reported by two or more independent data sources — a direct extension of the triangulation principle used in primary data collection, refreshed here: cross-checking figures gathered from an interview, a survey, and a system log for the same cost driver helps surface systematic reporting bias in any single source.

$$\Delta_{triangulation} = \left| \frac{V_{source\ A} - V_{source\ B}}{V_{source\ B}} \right|$$

A large $\Delta_{triangulation}$ for a given cost driver signals either a genuine measurement discrepancy requiring investigation or a definitional mismatch (e.g., one source measuring gross hours, another measuring only billable hours).

#### 4. Outlier Detection

- **Rule-based**: Simple threshold checks (values beyond N standard deviations from the mean, or outside a domain-plausible range).
- **Statistical**: Interquartile range (IQR) method — flagging values below $Q_1 - 1.5 \times IQR$ or above $Q_3 + 1.5 \times IQR$ as candidate outliers.
- **Contextual**: An outlier is not automatically an error — a genuinely high-cost failure event may be a true tail-risk data point that should be retained (and used to inform contingency modeling) rather than discarded simply because it is extreme.

### Cleansing Decision Framework

Not every identified data quality issue should be handled the same way. A defensible cleansing process documents which action was taken and why, for every flagged record.

```mermaid
flowchart TD
    A[Data quality issue identified] --> B{Is the correct value knowable?}
    B -- Yes, via authoritative source --> C[Correct: replace with verified value]
    B -- No, but pattern suggests plausible value --> D{Is imputation defensible for this use case?}
    D -- Yes --> E[Impute: statistical or rule-based estimate, flagged as imputed]
    D -- No --> F[Exclude: remove record, document reason]
    B -- Value may be legitimate outlier --> G[Retain: flag for contextual review, do not discard]
    C --> H[Document action in data quality log]
    E --> H
    F --> H
    G --> H
```

#### Correction

Applied when the true value is knowable from an authoritative source — e.g., replacing a self-reported salary figure with the verified HR system value.

#### Imputation

Applied when a value is missing or invalid but a statistically or logically defensible estimate can be substituted, always flagged as imputed rather than presented as an original observation.

- **Mean/median imputation**: Substituting the central tendency of comparable records — simple, but can understate variance in downstream calculations if overused.
- **Regression imputation**: Predicting the missing value from correlated variables in the same dataset.
- **Hot-deck imputation**: Substituting the value from a similar ("donor") record.

[Inference] Imputation should generally be used sparingly and disclosed explicitly in any TCO analysis, since heavy reliance on imputed values can create a false impression of data completeness; the appropriate imputation threshold (e.g., what percentage of missing data is acceptable before imputation becomes inadvisable) is context-dependent and should follow organizational data-governance policy where one exists.

#### Exclusion

Applied when a record cannot be corrected or defensibly imputed and its inclusion would distort the analysis more than its removal — e.g., a survey response completed in under 10 seconds, indicating the respondent did not meaningfully engage with the questions.

#### Retention with Flagging

Applied to legitimate outliers or ambiguous cases where removal would itself introduce bias (e.g., discarding all high-cost failure events would systematically understate tail risk in a reliability-driven cost model).

### Documentation: The Data Quality Log

A defensible TCO analysis maintains an auditable record of every cleansing decision, supporting both internal review and reproducibility.

| Record ID | Field | Issue Identified | Action Taken | Rationale | Reviewer |
| --- | --- | --- | --- | --- | --- |
| INT-014 | Weekly support hours | Reported 45 hrs/week (exceeds plausible range) | Flagged, followed up via re-interview | Original figure likely included on-call standby time not distinguished from active work | J. Alvarez |
| SRV-092 | Survey completion time | 8 seconds | Excluded | Below minimum plausible engagement threshold | J. Alvarez |
| LOG-221 | Failure event cost | $0 recorded | Corrected to $1,850 | Cross-referenced against work order system; $0 was a data entry default, not a true zero-cost event | M. Chen |
| SRV-140 | Department field | Missing | Imputed via most frequent value for respondent's job title | Missingness pattern appeared random, not systematic | M. Chen |

### Scaling Rigor to Estimate Class

Data quality assessment effort should be proportionate to the estimate class of the analysis being supported, echoing the estimate-classification concept: lower-maturity estimates (Class 5/4) do not typically warrant the same level of record-by-record validation as a contract-ready Class 1 estimate.

| Estimate Class | Data Quality Rigor |
| --- | --- |
| Class 5/4 (screening, concept) | Lightweight profiling; sanity-check ranges; rely on analogous/benchmark data |
| Class 3 (budget authorization) | Formal validation rules; cross-source triangulation on major cost drivers |
| Class 2/1 (detailed/contract-ready) | Full profiling, validation, triangulation, and documented cleansing log for all material cost inputs |

### Common Pitfalls

- Applying corrections or exclusions silently without a documented rationale, undermining the auditability and defensibility of the final TCO figures.
- Treating all missing data as safe to impute, without first checking whether missingness is systematic (which can itself bias the imputed result) rather than random.
- Discarding legitimate high-cost outliers (e.g., rare but real catastrophic failure events) purely because they are statistical outliers, understating true tail-risk cost.
- Skipping data quality assessment entirely for "obviously reliable" sources such as system logs, which can still contain default-value errors, duplicate records, or unit-of-measure inconsistencies.
- Applying Class 1-level data scrutiny to a Class 5 screening estimate, consuming disproportionate analyst time relative to the decision's current maturity and stakes.
- Failing to re-triangulate data sources after a cleansing correction, potentially leaving other dependent figures internally inconsistent with the corrected value.

**Next Steps / Related Topics**

- Interviews, Surveys, and Workshops
- Time Studies and Activity Sampling
- Estimate Classes and Accuracy Ranges
- Cost Forecasting and Trend Analysis
- Building the Baseline (Status-Quo) Cost Model
- Contingency and Risk Loading in TCO Models
- Data Governance Frameworks for Cost Analysis
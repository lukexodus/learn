## Handling Missing and Conflicting Data

### Overview

Missing and conflicting data are two distinct but related obstacles that arise when assembling inputs for a Total Cost of Ownership (TCO) or Make-or-Buy model: missing data occurs when a required cost figure is simply absent, while conflicting data occurs when two or more sources report materially different values for the same underlying fact. Both problems require deliberate resolution methodology rather than ad hoc judgment calls, because how they are handled directly affects the credibility and defensibility of the resulting cost comparison. A concise refresher on scope: this builds on data quality assessment and cleansing, which covers the broader process of profiling, validating, and documenting data issues; the present topic addresses the two most common and consequential issue types in depth.

**Key Points**

- Missing data must first be diagnosed by its missingness mechanism (random vs. systematic) before a handling strategy is chosen, since the wrong strategy can introduce bias rather than remove it.
- Conflicting data requires a defined reconciliation protocol — a hierarchy of source authority, a triangulation threshold, or an escalation process — decided in advance rather than resolved arbitrarily case by case.
- Both missingness and conflict should be treated as information in their own right: a systematic pattern of missing or conflicting data about a specific cost category is itself a risk signal for the TCO model.
- Every missing-data or conflict-resolution decision should be logged with rationale, consistent with the documentation practice used for general data cleansing.

### Missing Data

#### Classifying the Missingness Mechanism

The appropriate handling strategy depends heavily on *why* data is missing, a distinction drawn from standard statistical missing-data theory:

| Mechanism | Definition | Example in TCO Data | Risk if Mishandled |
| --- | --- | --- | --- |
| MCAR (Missing Completely At Random) | Missingness is unrelated to any observed or unobserved variable | A survey response lost due to a technical submission error | Low risk; deletion or imputation generally safe |
| MAR (Missing At Random) | Missingness is related to observed variables, but not to the missing value itself | Employees on a specific shift pattern systematically skip a time-tracking field due to a scheduling conflict, unrelated to their actual task time | Moderate risk; can be corrected using the observed variable |
| MNAR (Missing Not At Random) | Missingness is related to the value that would have been observed | Employees with unusually high overtime hours are less likely to report them, avoiding scrutiny | High risk; naive imputation or deletion produces systematically biased results |

[Inference] Distinguishing MCAR from MAR from MNAR with statistical rigor typically requires either domain knowledge of why the data is missing or a formal statistical test; in most operational TCO settings, this classification is made through practical judgment (e.g., interviewing the data source about why a field was left blank) rather than through a formal missing-data diagnostic procedure, and the resulting classification should be treated as a reasoned judgment rather than a certainty.

#### Handling Strategies by Missingness Mechanism

```mermaid
flowchart TD
    A[Missing data identified] --> B{Classify missingness mechanism}
    B -- MCAR --> C[Listwise deletion or simple imputation generally defensible]
    B -- MAR --> D[Regression or model-based imputation using observed correlated variables]
    B -- MNAR --> E[High caution: naive imputation likely biased]
    E --> F[Investigate root cause directly, e.g. targeted follow-up interview]
    F --> G[Document limitation explicitly if root cause cannot be resolved]
    C --> H[Proceed with cost calculation]
    D --> H
    G --> H
```

**1. Deletion**

- **Listwise deletion**: Removing the entire record if any required field is missing. Simple, but reduces effective sample size and can introduce bias if missingness is not MCAR.
- **Pairwise deletion**: Using all available data for each individual calculation, excluding only the missing field rather than the whole record. Preserves more data but can produce inconsistent sample sizes across different calculations within the same model.

**2. Imputation**

- **Mean/median substitution**: Replacing a missing value with the central tendency of observed values for that field. [Inference] This approach tends to understate the true variance of the underlying data if applied extensively, which can produce falsely narrow uncertainty ranges in downstream Monte Carlo or three-point cost estimates.
- **Regression/model-based imputation**: Predicting the missing value from other observed, correlated fields (e.g., estimating missing support-hours data from observed ticket-volume data for the same respondent).
- **Multiple imputation**: Generating several plausible imputed datasets (rather than one single substituted value), running the cost calculation across all of them, and reporting the resulting range — a more statistically defensible approach for MAR data where the added complexity is warranted by the stakes of the estimate.

**3. Follow-Up Data Collection**

Rather than substituting a computed value, the most direct remedy for missing data — particularly for MNAR situations where imputation risk is highest — is targeted follow-up: a supplementary interview, a reminder survey pass, or a direct request to the specific data owner. This is often the preferred first option when the missing field represents a material cost driver, since it replaces an inference with an actual observation.

**4. Explicit Non-Resolution**

Where missing data cannot be resolved through any of the above (the source is unavailable, the record cannot be recovered, and imputation is judged too unreliable), the defensible practice is to disclose the limitation explicitly in the analysis rather than silently omitting or estimating the figure — e.g., stating that a specific cost category could not be quantified for a named subset of the population, with an assessment of the potential directional impact on the overall TCO comparison.

#### Materiality-Based Prioritization

Not all missing data warrants the same investment of remediation effort. A materiality assessment — estimating the potential cost impact of the missing field — should guide which gaps receive follow-up collection versus lighter-touch imputation or documented limitation.

$$\text{Materiality} = P(\text{missing value is far from central estimate}) \times \text{Cost weight of the field in the total TCO}$$

A missing field with low weight in the overall cost model (e.g., a minor consumables line item) warrants far less remediation effort than a missing field driving a major cost category (e.g., core labor hours).

### Conflicting Data

#### Sources of Conflict

Conflicting data arises when two or more sources report materially different values for what should be the same underlying fact — a common outcome of the triangulation process used in both interviews/surveys/workshops and cross-source data quality validation.

| Conflict Type | Example |
| --- | --- |
| Definitional mismatch | One source reports "support hours" including on-call standby time; another excludes it |
| Temporal mismatch | A vendor quote from Q1 conflicts with an updated Q3 price list for the same service |
| Measurement mismatch | Self-reported task time (interview) conflicts with system-log-derived task time (time study) |
| Genuine disagreement | Two departments hold different, non-reconcilable views on the true overhead allocation rate |
| Data entry/transcription error | One of the two conflicting figures is simply a recording mistake |

#### Reconciliation Protocol

```mermaid
flowchart TD
    A[Conflicting values identified for same data point] --> B{Is one source clearly authoritative?}
    B -- Yes --> C[Use authoritative source; document why the other was set aside]
    B -- No, both plausible --> D{Is the conflict due to definitional mismatch?}
    D -- Yes --> E[Reconcile definitions; recompute both to a common definition]
    D -- No --> F{Can direct follow-up resolve it?}
    F -- Yes --> G[Conduct targeted follow-up: re-interview, re-verify system data]
    F -- No --> H[Escalate to stakeholder workshop for resolution]
    H --> I[Document final resolved value and dissenting view]
    C --> J[Update data quality log]
    E --> J
    G --> J
    I --> J
```

**1. Source Authority Hierarchy**

Establishing, in advance, which data sources take precedence when conflicts arise — typically ranked by proximity to the system of record and susceptibility to bias:

| Priority | Source Type | Rationale |
| --- | --- | --- |
| 1 (Highest) | System-of-record data (financial systems, timestamped logs) | Least subject to recall or self-report bias |
| 2 | Vendor contractual documentation | Legally binding, verifiable |
| 3 | Structured survey data (large sample) | Statistically aggregated, reduces individual outlier influence |
| 4 | Interview data (SME judgment) | Rich context but small sample, subject to individual bias |
| 5 (Lowest) | Informal/anecdotal input | Useful for hypothesis generation, not as a resolved value |

[Inference] This is a common-sense default hierarchy rather than a fixed rule; in specific cases a lower-ranked source may in fact be more accurate (e.g., an SME interview correctly identifying that a system log undercounts time due to a known instrumentation gap), so the hierarchy should inform, not automatically override, professional judgment on a given conflict.

**2. Definitional Reconciliation**

Many apparent conflicts dissolve once both sources' underlying definitions are made explicit and aligned to a common standard — e.g., recomputing both a survey figure and a system-log figure to a shared definition of "active work time" that excludes standby/on-call periods from both.

**3. Triangulation Threshold**

Setting a pre-defined tolerance for acceptable disagreement between independent sources, beyond which formal reconciliation is triggered rather than an ad hoc averaging of the two figures.

$$\Delta_{triangulation} = \left| \frac{V_A - V_B}{V_B} \right|$$

If $\Delta_{triangulation}$ exceeds an organization-defined threshold (e.g., 15–20%) for a material cost driver, the conflict should be escalated for direct resolution rather than resolved by simple averaging, since averaging two conflicting figures without understanding the cause of the discrepancy can mask a genuine data quality problem.

**4. Stakeholder Workshop Escalation**

For conflicts that resist resolution through source hierarchy or definitional reconciliation — typically genuine disagreements about assumptions rather than data errors — escalation to a structured workshop is appropriate, drawing on the same consensus-building and anonymous-estimation techniques used for cost-estimation workshops generally, refreshed here: facilitated group sessions using anonymous initial input followed by discussion help resolve disagreement without allowing a single dominant voice to force an unexamined resolution.

**Example**

Two sources report conflicting figures for annual support labor hours on a legacy system under Make-or-Buy evaluation:

| Source | Reported annual hours | Basis |
| --- | --- | --- |
| Help-desk lead interview | 2,400 hours | Includes informal, undocumented troubleshooting time |
| Ticketing system logs | 1,650 hours | Only counts time logged against formally opened tickets |

$$\Delta_{triangulation} = \left| \frac{2{,}400 - 1{,}650}{1{,}650} \right| \approx 45\%$$

This exceeds a typical materiality threshold and triggers investigation rather than averaging. Follow-up reveals the definitional mismatch: the interview captures informal support work never logged as a ticket. The reconciled figure combines both: 1,650 logged hours plus a separately validated estimate of informal support time (obtained via a brief activity-sampling exercise), rather than either original figure alone or their naive average.

### Documenting Resolution Decisions

Consistent with the data quality log practice used for general cleansing, every missing-data and conflict-resolution decision should be recorded for auditability:

| Record | Issue Type | Resolution | Rationale | Residual Uncertainty |
| --- | --- | --- | --- | --- |
| Support hours (legacy system) | Conflict (45% variance) | Combined logged + validated informal estimate | Definitional mismatch identified and reconciled | Low — resolved via targeted follow-up |
| Q3 vendor rate for module X | Missing (vendor did not respond) | Used prior quarter's rate, flagged as stale | No authoritative current source available | Moderate — flagged for update before final decision |
| Overhead multiplier, Dept. Y | Conflict (Finance vs. Dept view) | Escalated to workshop; Finance figure adopted | Finance holds system-of-record authority per source hierarchy | Low — documented dissent retained |

### Common Pitfalls

- Silently averaging conflicting values without investigating the cause, which can mask a definitional mismatch or a genuine data-quality error rather than resolving it.
- Applying simple mean imputation to data that is MNAR, systematically biasing the result in the direction of the unobserved true values.
- Treating all missing data as equally worth remediating, rather than prioritizing follow-up effort based on the missing field's materiality to the overall TCO.
- Establishing a source authority hierarchy but applying it mechanically even when context indicates the lower-ranked source is more accurate for a specific data point.
- Failing to document why a conflict was resolved a particular way, undermining the auditability of the final TCO figures under later scrutiny.
- Omitting explicit disclosure of unresolved missing or conflicting data, rather than acknowledging the resulting limitation and its potential directional impact on the analysis.

**Next Steps / Related Topics**

- Data Quality Assessment and Cleansing
- Interviews, Surveys, and Workshops
- Time Studies and Activity Sampling
- Estimate Classes and Accuracy Ranges
- Contingency and Risk Loading in TCO Models
- Building the Baseline (Status-Quo) Cost Model
- Sensitivity Analysis and Tornado Diagrams
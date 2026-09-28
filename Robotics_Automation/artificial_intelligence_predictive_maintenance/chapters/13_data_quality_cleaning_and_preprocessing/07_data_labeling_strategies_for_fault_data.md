## Data Labeling Strategies for Fault Data


### Overview

Data labeling strategies for fault data encompass the methods used to assign ground-truth fault status, fault type, or severity labels to sensor data segments, enabling supervised machine learning models for fault classification and Remaining Useful Life (RUL) estimation. Unlike many machine learning domains where labels can be obtained through direct human annotation of the data itself (e.g., labeling images), predictive maintenance (PdM) fault labels typically must be derived from indirect, often imperfect sources: maintenance work order records, inspection reports, run-to-failure test data, or expert review of condition-indicator trends. This indirect labeling process introduces distinctive challenges around label accuracy, timing precision, and class imbalance that materially affect downstream model quality.

### Motivation: Why Fault Labeling Is Uniquely Challenging in PdM

Several factors distinguish fault data labeling from more conventional supervised learning labeling tasks:

- **Labels are rarely directly observable in the sensor data itself**: A human labeler generally cannot look at a raw vibration waveform and definitively assign a fault label without substantial additional context (maintenance records, teardown inspection findings, or expert diagnostic interpretation).
- **Fault onset timing is inherently ambiguous**: A bearing does not fail at a single, precisely identifiable instant; it degrades gradually, meaning the exact point at which a "fault" label should first apply is a matter of definition and judgment rather than an unambiguous fact.
- **Severe class imbalance**: Genuine fault events are, by the nature of a well-maintained industrial fleet, comparatively rare relative to the vast majority of "healthy" operating data, creating a substantial class imbalance that complicates both model training and evaluation.
- **Label noise from imperfect maintenance records**: Work order descriptions are often written in inconsistent free-text by maintenance personnel with varying detail and terminology, and the recorded maintenance date may not precisely correspond to the actual fault onset time.

### Labeling Data Sources

```mermaid
flowchart TD
    A[Maintenance Work Order Records] --> E[Label Derivation Process]
    B[Inspection / Teardown Reports] --> E
    C[Run-to-Failure Test Data] --> E
    D[Expert Review of Condition Indicator Trends] --> E
    E --> F[Fault Type Label]
    E --> G[Fault Onset Timing Label]
    E --> H[Severity / Stage Label]
    F --> I[Labeled Training Dataset]
    G --> I
    H --> I
```

**Key Points**

- **Maintenance work order records**: The most common source of ground-truth labels, associating a specific asset and approximate timestamp with a recorded maintenance action, but frequently limited by inconsistent free-text descriptions and imprecise timing relative to true fault onset.
- **Inspection and teardown reports**: When a failed component is physically disassembled and inspected, the resulting report can provide the most precise available ground truth regarding fault type and severity, though this level of detail is not available for every maintenance event.
- **Run-to-failure test data**: Data collected under controlled laboratory or accelerated life testing conditions, where a component is deliberately run until failure under monitored conditions, providing well-characterized labels but potentially limited representativeness of real-world operating conditions and failure modes.
- **Expert review of condition-indicator trends**: Domain experts reviewing vibration trend data (potentially in hindsight, once a failure has occurred) to retrospectively identify when a fault signature first became apparent, useful for establishing more precise fault onset timing than the maintenance record alone typically provides.

### Label Types for Fault Data

| Label Type | Description | Typical Use Case |
| --- | --- | --- |
| Binary (healthy/faulty) | Simple classification of whether a fault condition is present | Anomaly detection, coarse-grained alerting |
| Multi-class fault type | Categorizing which specific fault mode is present (e.g., outer race defect, inner race defect, gear tooth crack) | Diagnostic classification models |
| Severity/stage | Ordinal categorization of fault progression (e.g., incipient, moderate, severe) | Severity trending, maintenance prioritization |
| Time-to-failure / RUL | Continuous regression target representing remaining operational time before failure | Remaining Useful Life estimation models |
| Weak/coarse labels | Labels applied at a coarser granularity than individual samples (e.g., "this entire month of operation preceded a bearing failure") | Weakly supervised learning approaches when precise labeling is infeasible |

### Fault Onset Timing Strategies

Determining precisely when a "fault" label should begin to apply within a gradually degrading signal is one of the most consequential and difficult labeling decisions in PdM:

**Key Points**

- **Maintenance date as fault onset**: The simplest approach, treating the recorded maintenance/replacement date as the fault onset point; straightforward but likely to significantly understate how far in advance the fault actually began developing, since maintenance is typically performed sometime after a fault has already been present and detectable.
- **Change-point detection on condition indicators**: Applying statistical change-point detection algorithms to historical condition-indicator trends (RMS, kurtosis, envelope spectrum peak amplitude) to identify the point at which the signal's statistical behavior shifted from its healthy baseline, providing a potentially more accurate, data-driven estimate of true fault onset than the maintenance record alone.
- **Expert-annotated onset windows**: Domain experts reviewing historical trend data retrospectively to identify a plausible onset window, often expressed as a range rather than a single precise date, reflecting genuine uncertainty rather than false precision.
- **Physics-informed degradation models**: Using known degradation physics (e.g., expected bearing fatigue life models) combined with observed operating conditions to estimate a plausible fault initiation point, particularly relevant when data-driven change-point detection is inconclusive.

[Inference] Relying solely on the maintenance date as the fault onset label is a common but potentially significant source of systematic label noise, since it likely mislabels a meaningful portion of the actual pre-failure degradation period as "healthy," which could degrade a model's ability to learn genuinely early, subtle fault signatures if used uncritically as ground truth.

### Handling Class Imbalance

**Key Points**

- **Resampling techniques**: Oversampling the minority (fault) class (e.g., via SMOTE — Synthetic Minority Oversampling Technique — or simple duplication) or undersampling the majority (healthy) class to achieve a more balanced training distribution.
- **Class-weighted loss functions**: Adjusting the training objective to penalize misclassification of the minority class more heavily than the majority class, without altering the underlying data distribution itself.
- **Anomaly detection framing**: Reframing the problem as one-class or anomaly detection (training primarily or exclusively on abundant healthy data, flagging deviations as potential faults) rather than standard balanced-class supervised classification, sidestepping the imbalance problem in a different way.
- **Data augmentation for the minority class**: Generating additional synthetic fault-condition examples through techniques such as adding realistic synthetic fault signatures to healthy baseline data (where the fault's physical characteristics are well understood, such as bearing fault characteristic frequencies), or leveraging generative models trained on available genuine fault examples.

### Weak and Semi-Supervised Labeling Approaches

Given the difficulty and cost of obtaining precisely labeled fault data at scale, several approaches reduce reliance on complete, precise manual labeling:

- **Weak supervision**: Using coarse, approximate, or heuristically derived labels (e.g., labeling an entire operational period preceding a known failure event as "degrading," without precise per-sample fault labels) to train models, often combined with programmatic labeling functions that encode domain heuristics.
- **Semi-supervised learning**: Combining a smaller set of precisely labeled examples with a larger pool of unlabeled data, using the model's own learned structure on the unlabeled data to improve generalization beyond what the limited labeled set alone would support.
- **Self-supervised pretraining**: Pretraining a model on a proxy task using abundant unlabeled sensor data (e.g., predicting a masked portion of a signal, or contrastive learning between augmented views of the same signal), then fine-tuning on the smaller labeled fault dataset, potentially improving data efficiency for the ultimately labeled task.

### Practical Implementation Sketch (Change-Point-Based Onset Labeling)

```python
import numpy as np
import pandas as pd
import ruptures as rpt

def detect_fault_onset_changepoint(condition_indicator_series, penalty=10):
    """
    Detect a likely fault onset point in a condition indicator
    trend using change-point detection, as a data-driven
    alternative or complement to using the maintenance date alone.

    Parameters
    ----------
    condition_indicator_series : np.ndarray
        Time-ordered condition indicator values (e.g., RMS trend)
        leading up to a known maintenance/failure event.
    penalty : float
        Penalty term controlling sensitivity to detecting additional
        change points; higher values detect fewer, more confident changes.
    """
    signal_values = condition_indicator_series.values.reshape(-1, 1)
    algo = rpt.Pelt(model="rbf").fit(signal_values)
    change_points = algo.predict(pen=penalty)
    return change_points  # indices where the trend statistically shifts


def label_dataset_with_onset(df, timestamp_col, maintenance_date,
                              estimated_onset_date):
    """
    Apply binary fault labels using an estimated onset date
    (e.g., from change-point detection or expert review) rather
    than only the maintenance date, to better capture the true
    pre-failure degradation period.
    """
    df = df.copy()
    df['label'] = np.where(
        df[timestamp_col] >= estimated_onset_date, 'faulty', 'healthy'
    )
    df['days_to_maintenance'] = (
        maintenance_date - df[timestamp_col]
    ).dt.total_seconds() / 86400
    return df

# Example usage
# change_points = detect_fault_onset_changepoint(rms_trend_series, penalty=10)
# labeled_df = label_dataset_with_onset(
#     sensor_df, 'timestamp',
#     maintenance_date=pd.Timestamp('2026-08-15'),
#     estimated_onset_date=pd.Timestamp('2026-07-01')  # from change-point analysis
# )
```

[Unverified] The `ruptures` library and PELT (Pruned Exact Linear Time) algorithm shown are established, commonly used tools for change-point detection; however, the choice of cost model (`"rbf"` here) and penalty value are dataset-dependent and generally require tuning and validation against known historical fault cases to ensure detected change points genuinely correspond to fault onset rather than benign operational changes (e.g., a load or speed change unrelated to degradation).

### Applications in Predictive Maintenance

- **Supervised fault classification model training**: Constructing labeled datasets that associate specific vibration signatures with confirmed fault types, using maintenance records and inspection reports as the primary label source.
- **Remaining Useful Life model training**: Deriving time-to-failure regression targets by combining a confirmed failure date with an estimated (rather than assumed-precise) fault onset point, providing a more accurate training signal for RUL estimation.
- **Model validation and benchmarking**: Establishing a labeled test set with known fault ground truth against which different fault-detection algorithms (envelope analysis-based, machine-learning-based) can be objectively compared.
- **Active learning for labeling efficiency**: Using an initial model's uncertainty on unlabeled data to prioritize which specific historical events or borderline cases most warrant expert review and precise manual labeling, making efficient use of limited expert labeling capacity.

### Limitations and Practical Considerations

- Labels derived purely from maintenance work order dates likely understate the true duration of pre-failure degradation, potentially biasing models trained on such labels toward detecting only relatively advanced-stage faults rather than genuinely early-stage signatures.
- Change-point detection and other data-driven onset estimation methods can mistake benign operational changes (e.g., a legitimate load or speed change) for fault onset if not validated carefully against independent context, risking mislabeling.
- Severe class imbalance, even after applying resampling or class-weighting techniques, can still result in models that generalize poorly to fault types or severities underrepresented in the available historical labeled data.
- [Inference] Given the inherent imprecision in most available fault-onset labeling sources, treating labels as having some associated uncertainty (rather than as unambiguous ground truth) — for example by using onset *windows* rather than single precise dates, or by explicitly modeling label uncertainty during training — is likely to produce more robust and honestly evaluated models than an approach that implicitly assumes perfectly precise, noise-free labels.

### Next Steps

- Change-Point Detection Algorithms for Long-Term Condition Indicator Trends
- Remaining Useful Life (RUL) Estimation — Label Construction from Fault Onset Estimates
- Class Imbalance Handling Techniques for Rare Fault Event Classification
- Active Learning Strategies for Efficient Expert Labeling in PdM
- Weak Supervision and Programmatic Labeling for Industrial Time-Series Data
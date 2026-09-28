## Developing a Fault Classification System from Scratch


### Overview

Developing a fault classification system from scratch covers the complete workflow of building a supervised machine-learning model that assigns a specific fault-type label (e.g., healthy, outer-race defect, inner-race defect, imbalance, misalignment) to a segment of sensor data — spanning label definition, data preparation, feature engineering, model architecture selection, training methodology, and evaluation. Unlike anomaly detection (which answers "is something wrong"), fault classification answers "what specifically is wrong," providing the diagnostic granularity needed to guide a specific corrective maintenance action rather than only triggering generic inspection.

### Step 1: Defining the Classification Taxonomy

**Key Points**

- The fault taxonomy must be defined before data collection or modeling begins, since it determines both the labeling scheme and the granularity of diagnostic value the system can ultimately provide.
- A taxonomy that is too coarse (e.g., only "healthy" vs. "faulty") provides limited actionable guidance; one that is too fine-grained (dozens of highly specific sub-fault categories) may be infeasible given realistic label availability, since rare fault subtypes may have only a handful of historical examples.
- Standardized failure-mode taxonomies (e.g., those referenced in ISO 14224 for reliability data, or equipment-class-specific taxonomies such as bearing fault categories: outer race, inner race, rolling element, cage defect) provide a useful starting structure, adapted to the specific equipment and failure modes relevant to the deployment.
- Class definitions should be mutually exclusive and collectively exhaustive relative to the fault types the system is expected to encounter, with an explicit "other/unknown" category to handle genuinely novel fault patterns not covered by the defined taxonomy, rather than forcing every input into one of the predefined classes.

### Step 2: Data Collection and Labeling Strategy

Three general label-acquisition strategies apply, often used in combination:

**1. Seeded/Induced Fault Data**: deliberately introducing controlled faults into test equipment (e.g., a bearing with an artificially machined defect of known type and severity) under laboratory or test-rig conditions, providing clean, confidently-labeled ground truth at the cost of not perfectly replicating real-world fault progression and combined/compound fault scenarios.

**2. Run-to-Failure Historical Data**: using naturally occurring failure events from field operation, with labels derived from post-failure teardown inspection findings or, more commonly, cross-validated against maintenance work-order free text (as covered in structured/unstructured maintenance data fusion), given that a single structured CMMS failure-code field is frequently unreliable in isolation.

**3. Domain-Expert Annotation of Ambiguous Cases**: for segments where the fault type is not definitively established by either the above sources, structured expert review — ideally with defined inter-annotator agreement checks when multiple experts are involved — provides labels for otherwise-unlabeled data, though this approach is more labor-intensive and should be reserved for cases where the first two sources are insufficient.

```mermaid
flowchart TD
    A[Fault Taxonomy Definition] --> B{Label Source}
    B --> C[Seeded/Induced Fault Test Rig Data]
    B --> D[Run-to-Failure Field Data + CMMS Cross-Validation]
    B --> E[Domain-Expert Annotation of Ambiguous Cases]
    C --> F[Combined Labeled Dataset]
    D --> F
    E --> F
    F --> G[Class Balance Assessment]
    G --> H[Feature Engineering Pipeline]
```

### Step 3: Handling Class Imbalance

Fault classification datasets are almost universally imbalanced — healthy operation vastly outnumbers any specific fault class, and among fault classes, some are inherently rarer than others. Standard mitigation techniques:

- **Resampling**: oversampling minority fault classes (e.g., via SMOTE — Synthetic Minority Oversampling Technique — adapted for time-series data) or undersampling the majority healthy class, adjusting the effective class balance seen during training.
- **Class-weighted loss functions**: weighting the training loss inversely proportional to class frequency, penalizing misclassification of rare fault classes more heavily than misclassification of the abundant healthy class:

$$\mathcal{L}_{weighted} = -\sum_{c} w_c \sum_{i: y_i = c} \log P(y_i = c \mid x_i), \quad w_c \propto \frac{1}{N_c}$$

where $N_c$ is the number of training examples in class $c$.

- **Anomaly-detection-first, classification-second architecture**: given the severe imbalance between healthy and any-fault data, a two-stage architecture — first a binary anomaly detector (healthy vs. anomalous, benefiting from abundant healthy-class data) followed by a fault-type classifier applied only to flagged anomalous segments (benefiting from a more balanced effective class distribution among fault types) — is a commonly effective pattern.

### Step 4: Feature Engineering for Fault Classification

Feature selection should be informed by the physical mechanism distinguishing the target fault classes, per bearing-fault-frequency and other physics-derived features:

- **Time-domain statistical features**: RMS, kurtosis (particularly sensitive to impulsive fault signatures such as spalling), crest factor, skewness.
- **Frequency-domain features**: FFT peak frequencies and amplitudes at known fault-characteristic frequencies (e.g., $f_{BPFO}$, $f_{BPFI}$ for bearing faults), spectral energy distribution across defined frequency bands.
- **Envelope spectrum analysis**: demodulating the high-frequency resonance-band signal to reveal low-frequency fault-repetition-rate impulses otherwise masked by the raw spectrum — a standard technique specifically for distinguishing bearing fault subtypes.
- **Learned features via pretrained encoder**: where self-supervised pretraining has been applied, the pretrained encoder's embedding can serve as (or augment) the feature representation, particularly valuable when labeled data for the classification task itself is limited.

### Step 5: Model Architecture Selection

| Architecture | Strengths | Considerations |
| --- | --- | --- |
| Classical ML (Random Forest, Gradient Boosting) on hand-engineered features | Strong performance with limited data, interpretable feature importance | Requires domain-informed feature engineering upfront |
| 1D-CNN on raw or lightly-processed waveform | Learns relevant features automatically, captures local waveform morphology | Requires more training data than classical ML on hand-crafted features |
| Spectrogram-CNN (2D) | Leverages mature 2D-CNN architectures, captures time-frequency patterns | Requires converting signal to spectrogram representation first |
| Transformer-based | Captures long-range dependencies, benefits substantially from self-supervised pretraining | Typically requires larger data volumes or pretraining to perform well |

A common and often effective practical starting point is a gradient-boosted tree classifier (e.g., XGBoost/LightGBM) on carefully hand-engineered physics-informed features — providing strong baseline performance, fast training/iteration cycles, and interpretable feature-importance output, against which more complex deep-learning architectures can be benchmarked to justify their additional complexity.

### Step 6: Training Methodology

```mermaid
flowchart LR
    A[Labeled Dataset] --> B[Time-Based / Asset-Based Train-Val-Test Split]
    B --> C[Class Imbalance Mitigation]
    C --> D[Model Training with Cross-Validation]
    D --> E[Hyperparameter Tuning]
    E --> F[Held-Out Test Set Evaluation]
    F --> G{Meets Acceptance Criteria?}
    G -- No --> H[Revisit Features / Architecture / Data]
    G -- Yes --> I[Deployment-Ready Model]
```

**Split strategy** should reflect the deployment scenario: a time-based split (training on earlier data, testing on later data) guards against temporal leakage, while an asset-based split (holding out entire equipment units, not just time windows, from training) assesses whether the model generalizes across the fleet rather than memorizing unit-specific characteristics — both splits are typically more representative of real deployment performance than a naive random split.

**Cross-validation** for hyperparameter tuning should respect the same temporal/asset-based grouping used in the final train-test split, to avoid the same leakage risk during the tuning process itself.

### Step 7: Evaluation Metrics for Fault Classification

Standard classification metrics require interpretation specific to the imbalanced, multi-class, safety-relevant nature of fault classification:

- **Per-class precision, recall, F1-score**: reported per fault class rather than only as an aggregate accuracy figure, since aggregate accuracy on a heavily imbalanced dataset can be misleadingly high while performing poorly on the rare fault classes that matter most.
- **Confusion matrix analysis**: revealing which specific fault types are commonly confused with each other — diagnostically important, since confusing two fault types with substantially different corrective actions (e.g., misalignment vs. bearing defect) carries a different operational cost than confusing two closely related sub-types.
- **Cost-weighted evaluation**: assigning explicit cost weights to different misclassification types (a missed critical fault generally carrying higher cost than a false alarm on a minor fault) and evaluating the model against this cost-weighted metric rather than treating all misclassifications as equally costly.
- **Calibration assessment**: checking whether the model's predicted class probabilities are well-calibrated (a fault predicted with 90% confidence should, empirically, be correct roughly 90% of the time) — important when downstream automation or human-oversight thresholds are calibrated based on the model's stated confidence.

### Example: Building a Three-Class Bearing Fault Classifier

**Example**

1. **Taxonomy**: Healthy, Outer-Race Defect, Inner-Race Defect (a deliberately constrained 3-class scope for a first iteration, deferring rarer classes like cage/rolling-element defects to a later expansion).
2. **Data**: combination of seeded-fault test-rig data (40 samples per fault class, high labeling confidence) and field run-to-failure data cross-validated against work-order text (15 additional confirmed field examples per fault class).
3. **Class imbalance handling**: healthy-class data vastly exceeds fault-class data (thousands of healthy segments vs. ~55 examples per fault class); class-weighted loss applied, with weights inversely proportional to class frequency.
4. **Features**: RMS, kurtosis, crest factor, and envelope-spectrum energy at $f_{BPFO}$ and $f_{BPFI}$ computed per 2-second window.
5. **Model**: gradient-boosted tree classifier as baseline, benchmarked against a 1D-CNN trained with self-supervised pretraining initialization given the limited labeled fault data.
6. **Evaluation**: asset-based split (specific test-rig units and field units held out entirely from training).

**Output**



```
Model: Gradient-Boosted Tree Classifier (baseline)
Test Set (asset-based holdout):

Class              Precision   Recall   F1-Score   Support
Healthy               0.98       0.99     0.985      420
Outer-Race Defect     0.87       0.82     0.845       11
Inner-Race Defect     0.79       0.75     0.769        8

Confusion Matrix (fault classes only):
                  Predicted OR   Predicted IR
Actual OR              9              2
Actual IR              2              6

Notable Confusion: 2 Inner-Race cases misclassified as Outer-Race
  --> Envelope spectrum feature review recommended; possible
      overlapping frequency content at current operating speed

Comparison Model: 1D-CNN w/ Self-Supervised Pretraining
  Outer-Race F1: 0.86 (comparable to baseline)
  Inner-Race F1: 0.81 (improvement over baseline, benefits from
                        pretraining given limited labeled IR examples)
Recommendation: Proceed with 1D-CNN + pretraining given improved
  performance on the more data-scarce Inner-Race class
```

### Common Pitfalls

- **Defining the fault taxonomy after data collection rather than before**: retrofitting a classification scheme onto already-collected, inconsistently-labeled data is considerably harder than designing the labeling process around a predefined, deliberately-scoped taxonomy.
- **Ignoring class imbalance and reporting only aggregate accuracy**: a model that never correctly identifies rare fault classes can still achieve high aggregate accuracy on a heavily healthy-skewed dataset, masking poor performance on the classes of greatest diagnostic interest.
- **Using random (non-temporal, non-asset-based) train-test splits**: as with fault detection more broadly, this risks substantially overstating real-world generalization performance.
- **Treating all misclassifications as equally costly in model selection**: selecting a model based purely on aggregate F1-score without considering the differential operational cost of specific misclassification types can lead to a model that is technically well-scoring but operationally suboptimal.
- **Skipping baseline classical-ML comparison before committing to deep learning**: without a well-tuned classical-ML baseline for comparison, it is difficult to determine whether a more complex deep-learning architecture's added complexity is actually justified by meaningfully improved performance.

### Conclusion

Developing a fault classification system from scratch requires a deliberately sequenced workflow: defining an actionable, appropriately-scoped fault taxonomy before data collection begins; combining seeded-fault, run-to-failure, and expert-annotated labeling strategies; explicitly addressing the severe class imbalance characteristic of fault data; engineering physics-informed features aligned with the specific fault mechanisms being distinguished; selecting a model architecture matched to actual data volume and complexity; and evaluating with per-class, confusion-matrix, and cost-weighted metrics rather than aggregate accuracy alone. This disciplined approach produces a classifier that provides genuinely actionable diagnostic granularity rather than merely a technically-scoring but operationally uninformative model.

**Next Steps**

- Standardized Failure-Mode Taxonomies (ISO 14224) Adapted to Specific Equipment Classes
- SMOTE and Time-Series-Adapted Resampling Techniques for Imbalanced Fault Data
- Envelope Spectrum Analysis for Distinguishing Bearing Fault Subtypes
- Cost-Weighted Evaluation Metric Design for Safety-Relevant Fault Classification
- Combining Classical ML Baselines with Self-Supervised Pretrained Deep Learning Models
- Expanding a Constrained Initial Fault Taxonomy to Additional Fault Classes Over Time
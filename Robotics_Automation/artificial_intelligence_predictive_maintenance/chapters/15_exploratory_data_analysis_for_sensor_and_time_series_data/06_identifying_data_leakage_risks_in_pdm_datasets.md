## Identifying Data Leakage Risks in PdM Datasets

### Overview

Data leakage occurs when information that would not be legitimately available at prediction time is inadvertently incorporated into model training, producing artificially inflated validation performance that collapses in production deployment. Predictive maintenance datasets are particularly susceptible to leakage due to their run-to-failure structure, temporal autocorrelation, and multi-unit fleet composition — failure modes distinct from, though sometimes confused with, the exploratory analysis pitfalls raised under Correlation Analysis Across Sensors and Change Point Detection. This item catalogs the specific leakage mechanisms that arise during the exploratory-to-modeling transition and the diagnostic checks that catch them before they silently corrupt a prognostic model's validation results.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Feature Engineering / EDA Outputs] --> B[Identifying Data Leakage Risks]
    B --> C[Train/Validation/Test Split Design]
    B --> D[Feature Audit for Future Information]
    B --> E[Cross-Validation Strategy Selection]
    C --> F[Model Training]
    D --> F
    E --> F
    F --> G[Trustworthy Validation Performance Estimate]
```

### Taxonomy of Leakage Types in PdM

```mermaid
flowchart TD
    L[Data Leakage in PdM] --> L1["Temporal Leakage"]
    L --> L2["Unit-Level (Group) Leakage"]
    L --> L3["Target Leakage"]
    L --> L4["Preprocessing Leakage"]
    L --> L5["Label Construction Leakage"]
    L1 --> A1["Random (non-chronological) train/test split"]
    L1 --> A2["Feature windows spanning the split boundary"]
    L2 --> B1["Same asset unit in both train and test"]
    L2 --> B2["Fleet-level statistics computed across all units before split"]
    L3 --> C1["Features derived from post-failure or repair data"]
    L3 --> C2["Features indirectly encoding time-to-failure"]
    L4 --> D1["Normalization/scaling fit on full dataset before split"]
    L4 --> D2["Feature selection performed before split"]
    L5 --> E1["RUL label computed using future censoring information"]
```

### Temporal Leakage

The most common leakage category in any time-series modeling task, and especially acute in PdM given the strong autocorrelation of degradation signals.

#### Random (Non-Chronological) Train/Test Splitting

Applying a standard random shuffle-based train/test split to time-ordered sensor data allows the model to train on observations from *both before and after* a given test-set observation in time. Because consecutive windows in a degradation trajectory are highly autocorrelated, a model can effectively "memorize" the local trend surrounding a test point from adjacent training points, producing validation performance that reflects interpolation within a known trajectory rather than genuine extrapolation to unseen future degradation — the actual task the model must perform in deployment.

```mermaid
flowchart TD
    A["Full run-to-failure series, chronologically ordered"] --> B{"Split method?"}
    B -->|"Random shuffle"| C["Train and test windows interleaved in time"]
    C --> D["Model exploits adjacent-window autocorrelation"]
    D --> E["Inflated validation score, does not reflect true forecasting task"]
    B -->|"Chronological split"| F["Train = early cycles, Test = late cycles"]
    F --> G["Validation reflects genuine extrapolation performance"]
```

The correct approach is a **chronological split**: for a single-unit run-to-failure series, training data must precede test data in time; for a multi-unit fleet, entire units' full life histories are typically held out (see unit-level leakage below) rather than splitting within a unit's timeline, unless the modeling task specifically requires within-unit temporal generalization.

#### Feature Windows Spanning the Split Boundary

Even with a chronological split, a feature computed using a sliding window (e.g., a 100-cycle rolling RMS) can leak if the window for a training-set observation extends into the test-set time range, or vice versa. The split boundary must account for the maximum window length used anywhere in the feature pipeline, excluding a buffer region equal to that window length from both sides of the boundary.

### Unit-Level (Group) Leakage

In fleet-based PdM datasets containing multiple physical units (e.g., 20 bearings, each with a full run-to-failure history), leakage occurs when data from the *same physical unit* appears in both training and test sets, even if the specific time windows used do not overlap.

#### Same-Unit Cross-Contamination

If a single unit's early-life cycles are placed in the training set and its later-life cycles are placed in the test set, the model can learn unit-specific idiosyncrasies (a particular unit's baseline vibration signature, sensor calibration offset, or manufacturing variance) that will not generalize to a genuinely new, unseen unit — inflating validation performance relative to the model's true ability to generalize across a fleet. The correct approach is **group-based (unit-based) splitting**: entire units are assigned wholly to either the training or test set, ensuring no unit contributes data to both.

```mermaid
flowchart LR
    A["Fleet: Units 1-20"] --> B{"Split strategy?"}
    B -->|"Within-unit split (WRONG)"| C["Same unit's early cycles → train, late cycles → test"]
    C --> D["Model learns unit-specific signature, not general degradation pattern"]
    B -->|"Group/unit-based split (CORRECT)"| E["Units 1-15 → train, Units 16-20 → test entirely"]
    E --> F["Validation reflects generalization to genuinely unseen units"]
```

This directly connects to the prognosability evaluation metric introduced under Health Indicator Construction: an HI or model that appears highly accurate under same-unit leakage may show poor prognosability (high variance in behavior) when correctly validated against held-out units.

#### Fleet-Level Statistics Computed Before Splitting

Computing normalization statistics (mean, standard deviation for z-scoring), PCA components, or GMM operating-regime clusters using the *entire* fleet dataset — including units later assigned to the test set — before performing the train/test split leaks fleet-wide distributional information into the training process. All such statistics must be fit exclusively on the training partition and then applied (transformed, not refit) to the validation/test partition.

### Target Leakage

Target leakage occurs when a feature is constructed using information that is, directly or indirectly, derived from the outcome the model is trying to predict, or from data that would not be available at the actual time of prediction.

#### Post-Failure or Repair Data Contamination

If sensor logging continues briefly after a maintenance intervention or component replacement, and this post-repair data is inadvertently included in feature computation for pre-failure windows (e.g., due to a labeling or file-boundary error), the resulting features can trivially separate healthy from about-to-fail states in a way that does not reflect genuine pre-failure degradation signal.

#### Indirect Time-to-Failure Encoding

A more subtle form: a feature that is nominally a sensor-derived quantity but is, by construction, a near-deterministic function of elapsed operating time or cycle count (rather than of the physical degradation state) can appear highly predictive of RUL purely because it encodes "how far into the recorded dataset this observation is" — information unavailable for a genuinely new unit at deployment time, where the total lifespan is unknown in advance. A useful audit question: "would this feature's value be computable in an identical way for a currently-operating unit whose failure time is unknown?" If not, the feature likely encodes leaked future information.

### Preprocessing and Feature Selection Leakage

#### Fitting Preprocessing Transforms on the Full Dataset

Normalization (z-score, min-max), missing-value imputation, and outlier-clipping thresholds must be fit exclusively on the training partition, exactly analogous to the fleet-statistics leakage above but applying equally to single-unit temporal splits. Fitting a scaler on the combined train+test data — even when the split itself is correctly chronological or group-based — leaks test-set distributional information (e.g., the true maximum/minimum values, which the model should not have access to) into the preprocessing step.

#### Feature Selection Performed Before Splitting

Automated Feature Selection Methods such as correlation filtering, RFE, or LASSO must be fit using only training-partition data and the training-partition target. Performing feature selection (or even monotonicity/trendability scoring against operational time) using the full dataset before splitting allows information about which features happen to work well on the test set to influence which features are retained — a subtle leakage form easy to overlook precisely because feature selection is conceptually positioned "before modeling" in a typical pipeline diagram.

```mermaid
flowchart TD
    A[Full dataset] --> B{"When is split performed relative to preprocessing/selection?"}
    B -->|"Split AFTER fitting scalers/selecting features (WRONG)"| C["Test-set distribution/relevance leaks into pipeline"]
    B -->|"Split BEFORE any fitting (CORRECT)"| D["Fit scaler, PCA, feature selection on train only"]
    D --> E["Apply (transform only) to validation/test"]
```

### Label Construction Leakage

Specific to RUL-labeled PdM datasets: the RUL label for a given observation is typically computed as (total unit lifespan − current cycle number). If the "total unit lifespan" used in this calculation is derived from the complete, already-known failure time of a unit in a way that implicitly differs in availability between training and deployment (e.g., using a smoothed or corrected failure time based on inspection data unavailable in real time), the label itself can encode information not genuinely available during online operation. This is particularly relevant when censored units (removed from service before failure, for reasons unrelated to the monitored fault) are present: naively treating a censored unit's removal time as its "failure time" for RUL labeling silently biases the label distribution and constitutes a distinct leakage-adjacent labeling error, addressed more fully as its own topic under Run-to-Failure Dataset Construction and Censoring Handling.

### Diagnostic Checks for Detecting Leakage

```mermaid
flowchart TD
    A[Suspiciously high validation performance] --> B["Audit: any feature with near-perfect correlation to target?"]
    B -->|Yes| C["Inspect feature construction for future-information dependence"]
    A --> D["Audit: does test performance collapse on a newly held-out unit not seen during any tuning?"]
    D -->|Yes, large gap| E["Likely unit-level leakage during original validation"]
    A --> F["Audit: was any statistic (scaler, PCA, selection) fit on combined train+test?"]
    F -->|Yes| G["Re-fit exclusively on training partition and re-validate"]
```

**Key Points**

- A single feature with correlation to the target near $|r| = 1.0$, or a model achieving near-zero validation error unusually early in a project, is the most common practical trigger for a leakage audit — genuine PdM signals are rarely this clean.
- A true, final generalization check requires a **held-out unit** that was not used in any stage of the pipeline — not training, not hyperparameter tuning, not feature selection, not preprocessing statistic fitting — since leakage into any of these earlier stages will not be caught by a standard train/test split alone if that split itself was contaminated by group- or preprocessing-level leakage.
- Nested or grouped cross-validation (e.g., Leave-One-Unit-Out or Grouped K-Fold, using the unit ID as the group variable) is the standard cross-validation strategy for PdM specifically because it enforces unit-level separation automatically across all folds, rather than relying on a single manual train/test split to get the grouping right.

### Worked Example: Auditing a Suspiciously High-Performing RUL Model

**Example**

A gradient-boosted RUL regression model on a 20-unit bearing fleet achieves an unusually low validation RMSE using a standard random 80/20 row-wise split.

1. Check whether the split was performed at the row level or the unit level — discovered: rows were randomly shuffled without regard to unit ID, so most units have data in both train and test.
2. Re-split at the unit level (16 units train, 4 units test, entire histories), re-fit the model, and observe validation RMSE increases substantially — confirming unit-level leakage inflated the original result.
3. Audit the feature set for any feature with unusually high raw correlation to the RUL label; identify a "cycle index" feature that was intended as an internal bookkeeping column but was inadvertently included in the model's feature set, directly encoding elapsed time in a way not available for a new in-service unit of unknown total lifespan.
4. Remove the leaked feature, re-fit preprocessing (scaler, feature selection) exclusively on the training units, and re-validate using Leave-One-Unit-Out cross-validation across all 20 units.

**Output**

A corrected, leakage-free validation protocol and a substantially more conservative (and trustworthy) RMSE estimate, along with a documented list of the specific leakage sources identified and corrected — establishing the validation methodology that any subsequent RUL model iteration must follow.

### Comparative Guidance

| Leakage Type | Typical Symptom | Detection Method | Correction |
| --- | --- | --- | --- |
| Temporal (random split) | Inflated accuracy, collapses on true future data | Compare random vs. chronological split performance | Chronological or unit-based split |
| Unit-level | Inflated accuracy, collapses on genuinely new unit | Leave-One-Unit-Out validation gap | Group/unit-based splitting |
| Target (indirect time encoding) | Near-perfect single-feature correlation | Audit "would this be computable for an in-service unit?" | Remove or reconstruct feature |
| Preprocessing (fit on full data) | Subtle, moderate inflation, hard to detect by inspection alone | Re-fit scaler/selection on train-only and compare | Fit only on training partition, transform test |
| Label construction (censoring) | Biased RUL distribution, systematic under/over-prediction | Compare labeled vs. true failure mechanism across censored/uncensored units | Explicit censoring-aware labeling |

### Common Pitfalls

- **Assuming a chronological split alone is sufficient**: a correctly time-ordered split can still leak via unit-level cross-contamination in fleet data, or via preprocessing statistics fit on the full dataset; all leakage categories must be checked independently, since fixing one does not imply the others are absent.
- **Treating leakage audits as a one-time pre-modeling step**: leakage can be reintroduced at any pipeline iteration (e.g., adding a new engineered feature late in a project without re-auditing it against the "computable at deployment time" test), so the audit questions above should be reapplied whenever the feature set or splitting strategy changes.
- **Using k-fold cross-validation without grouping by unit**: standard (non-grouped) k-fold cross-validation on row-level PdM data reproduces the same unit-level leakage as a naive random train/test split, simply distributed across folds rather than eliminated.
- **Conflating a legitimately predictive feature with a leaked one**: a feature can be genuinely, strongly predictive of degradation without being leaked (e.g., a well-constructed Health Indicator is *supposed* to correlate highly with RUL); the distinguishing test is not correlation strength alone but whether the feature's value is computable identically for a currently-operating unit of unknown remaining life, not the magnitude of its correlation with the target. [Inference: this distinction can be genuinely ambiguous for some engineered features and may require domain-expert review rather than a purely statistical test.]

**Related Topics**

- Run-to-Failure Dataset Construction and Censoring Handling
- Health Indicator Construction
- Automated Feature Selection Methods
- Remaining Useful Life (RUL) Estimation Models
- Cross-Validation Strategies for Time-Series and Grouped Data
- Change Point Detection
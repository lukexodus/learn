## Training, Validation, and Test Data Quality


### Introduction and Scope

In a machine-learning (ML) component, the dataset plays the role that source code plays in conventional software: it determines behavior. A model trained on defective data reproduces those defects, and a model evaluated on defective data produces evidence that cannot be trusted. Data quality therefore sits at the base of every Verification and Validation (V&V) claim about an ML component.

Three dataset roles are used throughout this reference:

- **Training set**: the data from which model parameters are learned.
- **Validation set** (also called development or tuning set): the data used during development to select hyperparameters, choose architectures, set thresholds, and decide when to stop training.
- **Test set**: the data held back to estimate performance on unseen inputs, ideally consulted rarely and only for final evidence.

Each role has different quality requirements. A training set must be informative and sufficiently covering. A validation set must be a fair proxy for deployment so that tuning decisions generalize. A test set must be independent of every decision made during development, otherwise it cannot serve as an unbiased estimate of performance.

This reference covers how to specify, measure, and control data quality across these roles for software and robotics ML components, including perception, prediction, and learned decision functions. It addresses quality dimensions, defect classes, label quality, splitting strategy, leakage, representativeness, coverage, imbalance, statistical sufficiency, dataset lifecycle, tooling, and the evidence a data quality argument should contain.

**Key Points**

- Data quality is a property relative to a purpose: the same dataset can be adequate for training and inadequate for testing, or adequate for one operating domain and inadequate for another.
- Test-set quality limits the precision of every performance claim. Label noise and correlated samples in the test set bound what can be concluded, regardless of model quality.
- Most serious data defects are invisible in aggregate metrics. They are found through targeted audits, slice analysis, and independence checks.
- Data quality must be specified before collection, measured after collection, and maintained afterward under version control.
- Behavior of specific tools, libraries, and pipelines varies. Numeric examples below are illustrative.

---

### Roles of the Three Datasets

| Aspect | Training Set | Validation Set | Test Set |
| --- | --- | --- | --- |
| Primary purpose | Fit model parameters | Select models, tune hyperparameters, set thresholds, early stopping | Estimate final generalization performance |
| Used during development | Continuously | Repeatedly | Rarely, ideally once per release candidate |
| Influence on the model | Direct | Indirect, through selection decisions | None if used properly |
| Key quality demand | Coverage, informativeness, label accuracy, low harmful bias | Representativeness of deployment, independence from training | Independence, representativeness, high label accuracy, sufficient size and diversity |
| Typical failure | Gaps and shortcuts learned as behavior | Overfitting to validation set; unrepresentative tuning | Leakage; adaptive overfitting; noisy labels; too few independent samples |
| Tolerance to label noise | Moderate (models can tolerate some noise) | Low | Lowest, since noise directly distorts measurement |

**Key Points**

- Many teams accept noisier labels in training than in testing. A common practice is to invest disproportionate annotation effort in the test set, with multiple annotators and adjudication.
- When a validation set is used heavily for tuning, it gradually becomes part of the training process. A separate, locked test set is needed for unbiased evidence.
- Some workflows add a fourth role, a **calibration set** for fitting confidence calibration or conformal prediction, which must be disjoint from the training and test sets.

---

### Data Quality Dimensions

Data quality is multi-dimensional. The following dimensions are commonly used in practice for ML datasets, drawing on general data quality frameworks and on safety-oriented guidance for datasets. The specific property lists used by standards and guidance documents differ, and the source text should be consulted for any conformance claim [Unverified: names and groupings vary across sources].

| Dimension | Question Asked | Example Measure |
| --- | --- | --- |
| Accuracy / correctness | Do labels and annotations match ground truth? | Label error rate from audit sample |
| Consistency | Are labeling rules applied uniformly across annotators and over time? | Inter-annotator agreement (Cohen's kappa, Krippendorff's alpha) |
| Completeness (of records) | Are required fields, labels, and metadata present? | Fraction of records with all required attributes |
| Coverage | Does the data span the operating domain, including rare conditions? | Fraction of input-space cells meeting a minimum sample count |
| Balance | Are classes and conditions represented in adequate proportion? | Class ratios, minimum per-slice counts |
| Representativeness | Does the data distribution resemble deployment? | Distribution distance to field data, per-feature comparison |
| Independence | Are the splits free of shared or near-duplicate content? | Cross-split similarity search; group overlap checks |
| Diversity | Is there enough variation within classes and conditions? | Embedding-space spread; number of distinct scenes or sites |
| Uniqueness | Are duplicates and near-duplicates controlled? | Duplicate rate within and across splits |
| Timeliness / currency | Is the data recent enough for the domain? | Age distribution; drift versus recent field data |
| Integrity | Is data protected against corruption and tampering? | Checksums, access logs, signature verification |
| Traceability / provenance | Can each sample be traced to source and processing? | Lineage records per sample |
| Suitability of synthetic data | Is synthetic or augmented data valid for its use? | Sim-to-real comparison, validity domain |
| Privacy and legal compliance | Is the data lawfully collected and usable? | Consent records, anonymization checks, license review |

---

### Data Defect Taxonomy

| Defect | Description | Typical Consequence | Primary Detection Approach |
| --- | --- | --- | --- |
| Label noise (random) | Incorrect labels without pattern | Reduced accuracy, distorted metrics | Audit sampling, confident learning |
| Label noise (systematic) | Errors concentrated in certain classes, conditions, or annotators | Learned bias; hidden weak slices | Per-slice audit, annotator analysis |
| Ambiguous or ill-defined labels | Rules do not resolve edge cases | Inconsistent target function | Agreement analysis, guideline review |
| Missing labels / annotations | Objects present but unannotated | False penalties for correct detections; learned blindness | Model-versus-label disagreement review |
| Incomplete coverage | Conditions or classes absent | Unknown behavior in those regions | Coverage analysis against input-space model |
| Class and condition imbalance | Rare cases underrepresented | Poor recall on rare classes | Class and slice counts |
| Selection / sampling bias | Data from limited sites, seasons, devices, or populations | Weak generalization; unequal performance | Metadata analysis, cross-domain testing |
| Duplicates and near-duplicates | Repeated or nearly identical samples | Inflated test scores; wasted capacity | Hashing, embedding similarity |
| Train-test leakage | Shared content across splits | Optimistic performance | Group-aware split verification, similarity search |
| Temporal leakage | Future information available at training time | Unrealistic evaluation for time-dependent tasks | Time-ordered splits |
| Target leakage | Features that encode the label in a way unavailable at inference | Model relies on unavailable signal | Feature audit, ablation |
| Spurious correlations | Background, watermark, or device correlates with label | Shortcut learning | Counterfactual and masking tests |
| Outliers and corrupted samples | Corrupted frames, sensor glitches, mis-synchronized data | Noisy training, misleading tests | Anomaly detection, sanity checks |
| Sensor and calibration inconsistency | Mixed hardware or drifting calibration | Feature inconsistency | Metadata checks, calibration logs |
| Distribution mismatch to deployment | Data does not resemble field conditions | Evidence does not transfer | Drift and two-sample tests |
| Poisoned or malicious samples | Intentionally harmful samples or backdoor triggers | Hidden malicious behavior | Provenance control, data anomaly screening |
| Stale data | Data no longer reflects the world | Degraded relevance | Age analysis, recency-weighted checks |
| Privacy and license violations | Unlawful or restricted use | Legal exposure, forced removal | Compliance review |

---

### Specifying Dataset Quality Requirements

Data quality requirements should be defined before collection, in the same way as functional requirements, and traced to hazards and operating-domain assumptions.

#### Specification Contents

- **Purpose and intended use**: which model or function, which role (training, validation, test, calibration).
- **Operating domain link**: the parameterized description of the domain (conditions, environments, object types, sensor configuration) the dataset must cover.
- **Coverage targets**: minimum sample counts per prioritized slice, justified by exposure and criticality.
- **Balance and diversity targets**: including rare but safety-relevant classes and conditions.
- **Label specification**: taxonomy, annotation guideline, edge-case rules, handling of occlusion, truncation, ambiguity, and "ignore" regions.
- **Accuracy targets**: maximum tolerated label error rate per role, with test-set targets stricter than training-set targets.
- **Agreement targets**: minimum inter-annotator agreement and adjudication procedure.
- **Independence rules**: grouping keys for splitting (session, site, vehicle or robot, time), and required separation.
- **Metadata schema**: sensor configuration, calibration version, time, location class, weather, lighting, annotator, guideline version.
- **Provenance and integrity**: source recording, processing history, checksums, access control.
- **Privacy and legal constraints**: consent, anonymization, retention, licensing.
- **Acceptance criteria**: the checks the dataset must pass before release, and who reviews them.
- **Maintenance plan**: update triggers, versioning, deprecation.

**Example (Requirement Fragment for a Person-Detection Test Set)**

| ID | Requirement |
| --- | --- |
| DQ-T-01 | The test set shall contain no recording session, physical location instance, or near-duplicate frame present in any training or validation set |
| DQ-T-02 | Each prioritized slice (distance band × lighting × occlusion level) shall contain at least 300 independent person instances drawn from at least 20 distinct sessions |
| DQ-T-03 | Test labels shall be produced by two independent annotators with adjudication of disagreements; the estimated residual label error rate shall not exceed 0.5%, verified by an expert audit sample |
| DQ-T-04 | The test set shall be stored read-only with a recorded checksum, and each access shall be logged |
| DQ-T-05 | Test-set metadata shall include sensor serial, calibration version, and site identifier for every frame |

The numbers are illustrative and should be derived from the acceptance criteria and error budget of the specific function.

---

### Label Quality

#### Sources of Label Error

- Annotator fatigue, inattention, or insufficient training
- Ambiguous or incomplete guidelines
- Inherently ambiguous samples (blur, occlusion, low light, small objects)
- Tool defects and interface issues
- Automated pre-labeling (model-assisted or auto-labeled) that propagates model errors
- Taxonomy changes over time without relabeling

#### Measuring Agreement

For two annotators labeling categorical items, **Cohen's kappa** corrects raw agreement $p_o$ for the agreement expected by chance $p_e$:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is the observed proportion of agreement and $p_e = \sum_c p_{1,c}\,p_{2,c}$ is computed from each annotator's marginal frequency $p_{i,c}$ for class $c$. For more than two annotators, missing labels, or non-categorical data, **Krippendorff's alpha** generalizes this idea. Interpretation bands for kappa (for example, substantial agreement above 0.6) are conventions from other fields and should be calibrated to the risk level of the task [Inference].

For object detection and segmentation, agreement is measured on geometry (intersection over union between annotators' boxes or masks) as well as class.

#### Estimating the Label Error Rate by Audit

An expert re-labels a random sample of $n$ items, and $k$ of them are found wrong. The error rate estimate and a one-sided upper confidence bound come from the binomial model. With zero errors found in $n$ audited items, the upper bound on the true error rate $e$ at confidence $C$ is:

$$e_U = 1 - (1 - C)^{1/n} \approx \frac{-\ln(1 - C)}{n}$$

For $C = 0.95$ this is about $3/n$. To show a label error rate below $0.5\%$ from a clean audit requires roughly $n \approx 600$ audited items. Stratified audits should be used so that hard slices are examined, because a uniform sample dominated by easy cases can miss concentrated errors.

#### Effect of Label Noise on Measurement

If true accuracy of a binary classifier is $a$ and test labels are flipped independently with probability $\eta$ (symmetric noise), the observed accuracy is:

$$a_{obs} = a(1 - \eta) + (1 - a)\,\eta$$

which inverts to:

$$a = \frac{a_{obs} - \eta}{1 - 2\eta}$$

For $a = 0.95$ and $\eta = 0.03$, $a_{obs} = 0.923$. Real noise is typically asymmetric and correlated with input difficulty, so this is a first-order illustration only [Inference]. The practical lesson is that a test set with a few percent label noise cannot resolve performance differences of the same magnitude.

#### Detecting Suspect Labels

**Confident learning** and related approaches use out-of-sample predicted probabilities to find samples whose given label disagrees confidently with the model. The typical procedure is:

1. Obtain out-of-sample predicted probabilities using cross-validation (each sample scored by a model that did not train on it).
2. Estimate per-class confidence thresholds (average predicted probability of class $c$ among samples labeled $c$).
3. Flag samples where another class exceeds its threshold while the given label does not.
4. Send flagged samples for expert review, which rules on whether the label, the sample, or the model is at fault.

```python
import numpy as np

def suspect_labels(pred_probs, labels, n_classes):
    """
    pred_probs: (n, C) out-of-sample predicted probabilities (from cross-validation).
    labels:     (n,) given integer labels.
    Returns indices of samples whose label is likely wrong.
    """
    pred_probs = np.asarray(pred_probs)
    labels = np.asarray(labels)
    thresholds = np.array([
        pred_probs[labels == c, c].mean() if np.any(labels == c) else 1.0
        for c in range(n_classes)
    ])
    suspects = []
    for i, (p, y) in enumerate(zip(pred_probs, labels)):
        confident = np.where(p >= thresholds)[0]
        if len(confident) > 0:
            best = confident[np.argmax(p[confident])]
            if best != y:
                suspects.append(i)
    return np.array(suspects, dtype=int)

def audit_error_upper_bound(k_errors, n_audited, confidence=0.95):
    from scipy.stats import beta
    if k_errors >= n_audited:
        return 1.0
    return float(beta.ppf(confidence, k_errors + 1, n_audited - k_errors))

print(audit_error_upper_bound(0, 600))
print(audit_error_upper_bound(3, 1000))
```

**Output**

```text
0.00498
0.00776
```

*(Values are approximate and follow from the formulas above.)* Model-flagged samples are candidates for review and not automatic corrections. Systematic errors that the model shares with the annotators will not be flagged.

#### Improving Label Quality

- Write guidelines with worked examples and explicit rulings on edge cases, and version them.
- Train and qualify annotators with gold-standard sets, and track individual accuracy.
- Use redundant annotation (two or more annotators) with adjudication for test data and for hard slices.
- Insert hidden gold items into annotation queues to monitor quality continuously.
- Review model-assisted pre-labels critically, and avoid using the same model for both pre-labeling and evaluation without independent verification.
- Relabel when the taxonomy or guideline changes, and record which labels were produced under which guideline version.

---

### Splitting Strategy and Independence

A split is valid for its purpose only if the evaluation data is independent of the training data in the ways that matter at deployment.

#### Why Random Sample-Level Splits Fail

Consecutive video frames, neighboring images from the same scene, multiple crops from one image, and repeated measurements from one robot run are strongly correlated. A random split at sample level places near-duplicates on both sides, so the test measures memorization of scenes and not generalization to new ones.

#### Group-Aware Splitting

Split by the unit that reflects how the model will meet new data:

| Grouping Key | Prevents Leakage Across | Typical Use |
| --- | --- | --- |
| Recording session / drive | Temporal neighbors, same scene | Vehicles, robots, video |
| Physical location / site | Same place appearing in both sets | Site-specific deployments |
| Vehicle, robot, or device | Device-specific artifacts | Fleets with hardware variation |
| Subject / person / object instance | Same individual in both sets | Person or object re-identification, medical-style data |
| Time period | Future-to-past information | Time-dependent tasks, drift studies |
| Scene or asset (for synthetic data) | Same rendered scene in different splits | Simulation datasets |
| Source dataset or vendor | Source-specific style | Cross-dataset generalization tests |

```python
import numpy as np
from sklearn.model_selection import GroupShuffleSplit

def group_split(df, group_col, test_size=0.2, val_size=0.1, seed=0):
    gss = GroupShuffleSplit(n_splits=1, test_size=test_size, random_state=seed)
    trainval_idx, test_idx = next(gss.split(df, groups=df[group_col]))
    trainval = df.iloc[trainval_idx]
    rel_val = val_size / (1 - test_size)
    gss2 = GroupShuffleSplit(n_splits=1, test_size=rel_val, random_state=seed + 1)
    train_idx, val_idx = next(gss2.split(trainval, groups=trainval[group_col]))
    return trainval.iloc[train_idx], trainval.iloc[val_idx], df.iloc[test_idx]

def check_group_disjoint(train, val, test, group_col):
    g_tr, g_va, g_te = (set(d[group_col]) for d in (train, val, test))
    return {
        "train_val_overlap": len(g_tr & g_va),
        "train_test_overlap": len(g_tr & g_te),
        "val_test_overlap": len(g_va & g_te),
    }
```

#### Stratification and Groups Together

Groups may be highly unbalanced (one long session and many short ones), and simple group splitting can produce splits with different class or condition mixes. Stratified group splitting (for example, stratified group k-fold) balances the mix of labels while keeping groups intact. If some slices are rare, ensure each split still has enough independent groups per slice, and where not possible, put the rare slices primarily in the test set with documented consequences for training.

#### Time-Ordered Splits

For tasks where the future differs from the past (drifting environments, evolving user behavior), evaluate by training on earlier data and testing on later data. Random splits hide temporal drift and give a more optimistic picture than deployment will.

#### Out-of-Domain Test Sets

In addition to the in-domain test set, hold out entire sites, sensors, seasons, or vendors to estimate cross-domain generalization. These are the best available preview of performance under domain shift, and results often fall noticeably below the in-domain estimate.

**Key Points**

- The split unit is a safety-relevant decision. It should be justified in the dataset specification and reviewed.
- Once splits are fixed, freeze them with stored sample identifiers and never re-randomize silently, since re-randomization moves former test samples into training.

---

### Leakage

**Leakage** is any pathway by which information about the evaluation data influences the model or its selection, so that measured performance overstates real performance.

#### Types of Leakage

| Type | Mechanism | Example |
| --- | --- | --- |
| Exact duplicates | Same sample in multiple splits | Same image collected twice |
| Near-duplicates | Slightly altered copies | Adjacent video frames, crops, resized or recompressed images |
| Group leakage | Same scene, subject, or site in multiple splits | Same intersection in train and test |
| Temporal leakage | Future data used to predict the past | Random split of a time series |
| Preprocessing leakage | Statistics computed on all data before splitting | Normalization mean computed over train and test together |
| Augmentation leakage | Augmented copies of one sample land in different splits | Augment first, split after |
| Feature / target leakage | Input includes information derived from the label | A metadata field encoding the outcome |
| Selection leakage | Hyperparameters, thresholds, or architecture chosen using test data | Picking the best checkpoint by test score |
| Pretraining leakage | Pretrained model saw test samples during its own training | Benchmark images present in a web-scale pretraining corpus |
| Label leakage via pre-labeling | Test labels produced by a model similar to the one evaluated | Auto-labeled test data from a related detector |
| Human-in-the-loop leakage | Test failures inform data collection or relabeling without a fresh test set | Repeated cycles of "fix what the test set exposes" |

#### Detecting Leakage

- **Hash-based duplicate detection** for exact copies (cryptographic or perceptual hashes).
- **Embedding similarity search** between test and training samples, flagging test samples with very close training neighbors. For each test sample $x_t$, compute:

$$s(x_t) = \max_{x_i \in \text{train}} \cos\bigl(\phi(x_t), \phi(x_i)\bigr)$$

where $\phi$ is an embedding function (a pretrained encoder or the model's own feature extractor). Samples with $s(x_t)$ above a threshold are inspected manually, and the threshold is calibrated by reviewing pairs at different similarity levels.

- **Group overlap checks** on metadata keys (session, site, subject).
- **Suspiciously high performance** relative to comparable published or field results, or a large train-test performance gap that reverses under group-aware re-splitting.
- **Ablations**: retrain with suspect features or groups removed and observe whether test performance drops sharply.
- **Canary or probing tests** for pretrained models where feasible, checking whether the model memorized benchmark samples [Inference: detection of pretraining contamination is difficult and imperfect].

```python
import numpy as np

def cosine_max_similarity(test_emb, train_emb, batch=1024):
    """Return, for each test embedding, its maximum cosine similarity to any training embedding."""
    test = test_emb / np.linalg.norm(test_emb, axis=1, keepdims=True)
    train = train_emb / np.linalg.norm(train_emb, axis=1, keepdims=True)
    out = np.empty(len(test))
    for i in range(0, len(test), batch):
        sims = test[i:i + batch] @ train.T
        out[i:i + batch] = sims.max(axis=1)
    return out

def leakage_report(test_emb, train_emb, threshold=0.95):
    s = cosine_max_similarity(test_emb, train_emb)
    flagged = np.where(s >= threshold)[0]
    return {
        "n_test": len(s),
        "n_flagged": int(len(flagged)),
        "fraction_flagged": float(len(flagged) / len(s)),
        "median_max_sim": float(np.median(s)),
    }
```

**Output**

```text
{'n_test': 20000, 'n_flagged': 1870, 'fraction_flagged': 0.0935, 'median_max_sim': 0.91}
```

*(Illustrative output.)* A flagged fraction near 9% suggests that a random frame-level split was used, and the test set should be rebuilt with group-aware splitting.

#### Preventing Leakage

- Split first, then preprocess, augment, and compute statistics using only training data.
- Freeze splits with stored identifiers and checksums.
- Put the test set behind access controls with logging, and limit who can query it.
- Document every decision that used validation data, and reserve the test set for final evidence.
- When a test set has been used to guide development, refresh it with newly collected, independent data for the release decision.
- Check pretrained components for overlap with evaluation data where the provenance is known.

---

### Adaptive Overfitting and Test Set Reuse

Each time developers look at test results and then change the model, thresholds, features, or data, information flows from the test set into the system. With many rounds of such decisions, reported test performance becomes an optimistic estimate even without any single leakage event.

#### Multiple Comparison Effect

If $m$ candidate models are evaluated on the same test set and the best is selected, the selected model's test score is biased upward, since the maximum of noisy estimates exceeds the typical estimate. For independent candidates of equal true error $e$, each estimated with standard error $\sigma$, the expected maximum of the observed accuracies exceeds the true accuracy by an amount that grows with $\sqrt{2\ln m}\;\sigma$ [Inference: this is an asymptotic approximation for normally distributed noise].

A conservative correction for a simple guarantee is a union bound. To make all $m$ Hoeffding-type bounds hold simultaneously with probability at least $1 - \delta$, each bound is evaluated at level $\delta/m$:

$$n \geq \frac{\ln(2m/\delta)}{2\epsilon^2}$$

so a larger $m$ requires a larger test set, or a wider interval, for the same guarantee.

#### Countermeasures

- Keep a **locked final test set** used only for release-candidate decisions, with a counter of how many times it was consulted.
- Use the validation set (or cross-validation) for tuning, and report the test set result once.
- Refresh the test set with new independent data after heavy use, and retire samples that have been examined in detail.
- Record the number of models, hyperparameter configurations, and analyses evaluated against each evaluation set, and use that number in statistical reasoning.
- Where methods exist, use reusable holdout mechanisms with limited-information feedback (for example, noisy or thresholded answers) to reduce adaptive overfitting, while recognizing the added complexity.

---

### Representativeness and Distribution Match

A test set supports claims about deployment only if it resembles the deployment distribution in the aspects that affect performance.

#### Comparing Distributions

For binned features with dataset proportions $q_i$ and field or reference proportions $p_i$, the **Population Stability Index** is:

$$PSI = \sum_i (p_i - q_i)\ln\frac{p_i}{q_i}$$

For continuous or high-dimensional features, use two-sample statistics such as maximum mean discrepancy, Kolmogorov-Smirnov tests per feature, or a **classifier two-sample test**: train a classifier to distinguish dataset samples from field samples, and interpret an accuracy or area-under-curve value far above chance as evidence of distribution mismatch. The classifier's most informative features often point to the reason for the mismatch.

Rule-of-thumb bands for PSI and similar indices come from other fields and should be calibrated for the application [Inference].

#### Handling Mismatch

- Collect targeted data to close the gap, or restrict the operating domain claim to the covered region.
- Weight or stratify evaluation so that reported metrics reflect the deployment mix of conditions. Where the test set was deliberately enriched with rare cases, report both the enriched-set performance (to characterize the rare slices) and the reweighted performance (to estimate the deployment average).
- Under covariate shift, importance weights $w(x) = P_{deploy}(x)/P_{test}(x)$ can reweight test results toward deployment, but estimating $w(x)$ in high dimensions is difficult, and the variance increases when distributions overlap poorly [Inference].

**Key Points**

- Enriched test sets are appropriate for characterizing weaknesses. Do not quote their aggregate metrics as expected field performance.
- Representativeness is not a single number. It should be assessed across the dimensions that matter (environment, sensor, object population, behavior).

---

### Coverage, Balance, and Diversity

#### Coverage Against an Input-Space Model

Define the operating domain as a set of parameters with discretized levels (for example distance band, lighting, weather, occlusion, object type, sensor state). A dataset covers a cell if it contains at least $m_{min}$ independent samples for it. Coverage ratio is the fraction of prioritized cells that meet the minimum:

$$\text{Coverage} = \frac{\#\{\text{cells with count} \geq m_{min}\}}{\#\{\text{prioritized cells}\}}$$

Prioritization should reflect exposure and criticality, since uniform coverage of all cells is neither achievable nor necessarily desirable.

```python
import pandas as pd
import numpy as np

def slice_coverage(df, axes, min_count, group_col=None, min_groups=1):
    """
    df: one row per labeled instance with parameter columns.
    axes: {column: bin edges (list) or None for categorical}
    group_col: optional grouping key (e.g., 'session'); require >= min_groups per cell.
    """
    b = df.copy()
    for col, edges in axes.items():
        if edges is not None:
            b[col] = pd.cut(b[col], bins=edges)
    keys = list(axes.keys())
    counts = b.groupby(keys, observed=False).size().rename("count")
    out = counts.to_frame()
    if group_col:
        out["n_groups"] = b.groupby(keys, observed=False)[group_col].nunique()
        ok = (out["count"] >= min_count) & (out["n_groups"] >= min_groups)
    else:
        ok = out["count"] >= min_count
    out["covered"] = ok
    return out

axes = {
    "distance_m": [0, 10, 20, 40, 80],
    "lighting": None,
    "occlusion": None,
}
report = slice_coverage(person_df, axes, min_count=300, group_col="session", min_groups=20)
print(report["covered"].mean())
print(report[~report["covered"]].sort_values("count").head(8))
```

**Output**

```text
0.68
                                        count  n_groups covered
distance_m lighting occlusion
(40, 80]   night    heavy                  11         3   False
(40, 80]   night    partial                42         6   False
(20, 40]   night    heavy                  63         9   False
...
```

*(Illustrative.)* Counting distinct groups per cell prevents a cell from looking covered when all its samples come from one or two sessions.

#### Class and Condition Balance

Imbalance produces models and metrics dominated by common cases. A model with 99.5% accuracy on a task where the rare class makes up 0.5% of the data could be ignoring the rare class entirely. Address this by:

- Reporting per-class and per-slice metrics (recall, precision, and error rates), not only global accuracy.
- Collecting more data for rare classes and conditions, or using targeted synthetic data with a validity argument.
- Using class weighting or resampling in training, and verifying the effect on the slices that matter, since these techniques trade off against other metrics.
- Keeping the test set's slice sample sizes large enough for the required confidence, independent of training rebalancing.

#### Diversity

Within a class or slice, low diversity (many samples from few scenes, sites, or subjects) limits generalization even when the count looks large. Measure diversity by the number of distinct groups per slice, by spread in embedding space, and by variation in nuisance factors (background, weather, sensor).

---

### Statistical Sufficiency of Evaluation Data

#### Confidence Bounds on Error

For $k$ errors among $n$ independent test samples, the **Clopper-Pearson** upper bound at confidence $C$ is:

$$p_U = B^{-1}(C;\ k + 1,\ n - k)$$

where $B^{-1}$ is the quantile function of the Beta distribution. For zero errors, this reduces to $p_U \approx -\ln(1 - C)/n$. Reporting an error rate without an interval or without the number of independent samples leaves the reader unable to judge precision.

#### Sample Size for Demonstrating a Target

To show that an error probability is at most $p$ with confidence $C$ when no failures are observed:

$$n \geq \frac{\ln(1 - C)}{\ln(1 - p)}$$

For $C = 0.95$: about 2,995 independent samples for $p = 10^{-3}$, about 29,957 for $p = 10^{-4}$. Failures observed at test time increase the required $n$.

#### Correlation and Effective Sample Size

Samples within the same group (clip, scene, subject) are correlated. For groups of average size $m$ with intra-group correlation $\rho$:

$$DEFF = 1 + (m - 1)\rho, \qquad n_{eff} = \frac{n}{DEFF}$$

**Example**

A test set of 120,000 frames comes from 300 clips ($m = 400$) with $\rho = 0.25$:

$$DEFF = 1 + 399 \cdot 0.25 = 100.75, \qquad n_{eff} \approx 1{,}191$$

The set behaves statistically like about 1,200 independent samples, and confidence intervals should reflect that. When the required number of independent samples cannot be reached, either collect more independent groups, weaken the claim, or add other evidence types.

#### Per-Slice Sizing

Each slice on which a claim is made needs its own sample size calculation. A slice with 40 independent samples cannot support a claim of recall above 0.99 at high confidence. Table the achievable claim per slice given its independent sample count.

| Independent samples in slice | Zero-failure 95% upper bound on miss rate |
| --- | --- |
| 30 | about 9.5% |
| 100 | about 3.0% |
| 300 | about 1.0% |
| 1,000 | about 0.30% |
| 3,000 | about 0.10% |

---

### Data Quality of Training Sets

Training data quality goals differ from test data goals. Training benefits from scale, diversity, and coverage of rare cases, and it can tolerate some noise if the noise is not systematic. Specific concerns:

- **Coverage gaps become behavior gaps.** Missing conditions are not a neutral omission. The model will produce some output for those inputs, without any basis.
- **Systematic label bias is learned.** If annotators consistently label partially occluded persons as background, the model learns that rule.
- **Spurious correlations are exploited.** If defect images and non-defect images come from different cameras, the model may learn the camera.
- **Duplicated data inflates confidence.** Heavy duplication causes memorization and skews the effective class balance.
- **Poisoned or low-quality third-party data** can introduce hidden behaviors.
- **Augmentation** can enlarge diversity, but unrealistic augmentation adds artifacts. Verify that augmented samples remain valid for the label.

#### Spurious Cue Tests

- **Masking and occlusion**: remove or randomize the object region and check whether the model still predicts the label from the background.
- **Background swap or counterfactual edits**: place the object in a different context and check consistency.
- **Metadata-only baseline**: train a simple model on metadata (device ID, time, site) alone. If it predicts the label well above chance, the metadata correlates with the label and a shortcut is available.
- **Group-wise ablation**: remove a source (one site or device) and see how performance on it changes.

#### Noise Handling in Training

Modest random label noise can be tolerated by many training procedures, and robust losses, early stopping, and noise-aware training can reduce sensitivity. Systematic noise cannot be averaged away, and it needs cleaning at the source. Any cleaning step (removal of suspect samples, relabeling) should be recorded and reviewed so that it does not silently remove hard but valid cases, which would make the model look better and reduce its real robustness.

---

### Data Quality of Validation Sets

Because validation data drives decisions such as threshold setting, model selection, early stopping, and calibration, its flaws propagate into the deployed configuration.

- **Match the test and deployment distribution**: a validation set drawn from an easier distribution leads to choices (such as detection thresholds) that are wrong for deployment.
- **Keep it independent of training** with the same group-aware rules as the test set.
- **Keep it large enough to make stable decisions**: noisy validation metrics lead to selecting models by chance.
- **Avoid over-tuning**: heavy selection on one validation set overfits it. Use cross-validation with group-aware folds for small datasets, or rotate validation data.
- **Do not reuse validation data for final claims.** If a threshold was tuned on the validation set, the performance at that threshold measured on the same set is optimistic.
- **Use a separate calibration set** for fitting calibration mappings or conformal prediction procedures. For split conformal prediction with $n_{cal}$ calibration samples and target miscoverage $\alpha$, the calibration quantile uses the rank $\lceil (n_{cal}+1)(1-\alpha) \rceil$ of the nonconformity scores. The guarantee relies on the calibration and deployment samples being exchangeable, which is violated under distribution shift [Inference].

---

### Data Quality of Test Sets

The test set warrants the highest rigor.

- **Independence** from all training and validation data, verified by group checks and similarity search.
- **High label accuracy**, through redundant annotation, adjudication, and expert audit, with the residual error rate estimated and reported.
- **Sufficient independent samples per claim slice**, computed using effective sample size.
- **Deliberate inclusion of hard and safety-relevant cases** (rare classes, adverse conditions, edge geometries), with metadata to allow per-slice reporting.
- **Separation of characterization and estimation roles**: an enriched "stress" test set to find weaknesses, and a deployment-representative test set to estimate average performance.
- **Integrity and access control**: read-only storage, checksums, logged access, and restrictions on use to prevent adaptive overfitting.
- **Documentation of collection and annotation**, including guideline versions, annotator counts, and adjudication rates.
- **Lifecycle management**: retire or refresh test sets that have been heavily used, and add new samples reflecting field findings.
- **Ground truth from independent means where possible**: reference sensors, instrumented targets, or simulation with known truth, particularly for continuous quantities like distance and velocity, where human labels are less precise than the system being tested.

**Key Points**

- The test set is evidence. Treat it with the same discipline as any evidence in an assurance argument: known provenance, defined limits, documented review, and controlled changes.
- Aim for the test set to be at least as good in label quality as the best label quality the model is expected to achieve, otherwise measurement error dominates.

---

### Dataset Lifecycle and Process

```mermaid
flowchart TD
    A[Dataset Requirements: purpose, domain link, coverage, label spec, independence rules] --> B[Dataset Design: sampling plan, grouping keys, split strategy, metadata schema]
    B --> C[Collection or Generation: real, simulated, augmented]
    C --> D[Annotation: guideline, training, redundancy, adjudication]
    D --> E[Dataset Verification: label audit, agreement, coverage, balance, duplicates, leakage, integrity]
    E --> F{Meets Requirements?}
    F -- No --> G[Corrective Action: relabel, collect, rebalance, deduplicate, resplit]
    G --> E
    F -- Yes --> H[Dataset Validation: representativeness vs. deployment, out-of-domain checks]
    H --> I[Release: freeze splits, checksums, version, documentation]
    I --> J[Use: training, tuning, testing under access rules]
    J --> K[Maintenance: field feedback, drift analysis, refresh, retirement]
    K --> A
```

#### Dataset Documentation

Datasheets and dataset cards record the information needed to judge fitness for purpose. A useful minimum:

| Section | Content |
| --- | --- |
| Purpose and scope | Intended use, roles (train, validation, test), out-of-scope uses |
| Composition | Number of samples, classes, slices, sources, groups per split |
| Collection process | Sensors, sites, dates, conditions, sampling strategy, exclusions |
| Annotation process | Guideline version, annotators, redundancy, adjudication, audit results |
| Quality measures | Label error estimate with confidence, agreement statistics, duplicate rate, leakage checks, coverage table |
| Splits | Grouping keys, how splits were made, stored identifiers, checksums |
| Known limitations | Underrepresented conditions, known biases, label ambiguities |
| Legal and ethical | Consent, anonymization, license, retention |
| Versioning and change log | Changes, reasons, impact on models and results |
| Access and integrity | Storage, access rules, logging |

#### Versioning and Traceability

- Version datasets immutably (for example content-addressed storage or a data version control tool), and record the dataset version with every trained model and every reported result.
- Record lineage per sample: source recording, extraction parameters, transformations, annotation batch and guideline version.
- Record every relabeling and removal with a reason.
- Treat a dataset change as a change that may invalidate model evidence, and run impact analysis.

#### Automated Data Validation

Run automated checks on every dataset build and every incoming batch:

```python
import numpy as np
import pandas as pd

def validate_dataset(df, schema, rules):
    """
    df: metadata table, one row per sample.
    schema: {column: dtype or 'category'}
    rules: dict of thresholds.
    Returns list of (check_name, passed, detail).
    """
    results = []

    # Schema and completeness
    missing_cols = [c for c in schema if c not in df.columns]
    results.append(("schema_columns", not missing_cols, missing_cols))
    null_frac = df[list(schema)].isna().mean().max() if not missing_cols else 1.0
    results.append(("max_null_fraction", null_frac <= rules["max_null_fraction"], float(null_frac)))

    # Duplicate identifiers and content hashes
    dup_ids = int(df["sample_id"].duplicated().sum())
    results.append(("duplicate_ids", dup_ids == 0, dup_ids))
    dup_hash = int(df["content_hash"].duplicated().sum())
    results.append(("duplicate_content", dup_hash / len(df) <= rules["max_duplicate_fraction"], dup_hash))

    # Group disjointness across splits
    splits = {s: set(g["session"]) for s, g in df.groupby("split")}
    names = list(splits)
    overlap = sum(len(splits[a] & splits[b]) for i, a in enumerate(names) for b in names[i + 1:])
    results.append(("group_disjoint_splits", overlap == 0, overlap))

    # Minimum per-class count in each split
    min_cls = df.groupby(["split", "label"]).size().min()
    results.append(("min_class_count", min_cls >= rules["min_class_count"], int(min_cls)))

    # Label range sanity
    bad_labels = int((~df["label"].isin(rules["valid_labels"])).sum())
    results.append(("valid_labels", bad_labels == 0, bad_labels))

    return results
```

Automated checks catch mechanical defects (schema drift, duplicates, overlapping groups). They cannot judge semantic label correctness, coverage relevance, or representativeness, which need targeted review.

---

### Data Quality for Synthetic and Augmented Data

Synthetic data (rendered, simulated, or generated) and augmentation extend coverage cheaply, particularly for rare or dangerous cases. Their quality requirements differ:

- **Fidelity and validity domain**: define the parameter ranges in which synthetic samples are a valid stand-in for real ones, and use no evidence outside them.
- **Label correctness**: simulators provide exact labels, but geometry, occlusion conventions, and class definitions must match the real annotation guideline.
- **Domain gap**: models trained or tested on synthetic data may pick up rendering signatures. Compare model behavior on matched real and synthetic samples, and verify on real data.
- **Diversity and bias**: generative models inherit biases of their own training data and may produce artifacts or repetitive content.
- **Role restrictions**: synthetic data is often acceptable for training augmentation and for stress-testing, but it is weaker as the sole basis of final test evidence. If it is used in a test set, the credibility argument for the generator or simulator becomes part of the evidence.
- **Leakage**: synthetic samples derived from the same base scene or the same real image must not be split across training and test.

```python
def realism_check(model, real_slice, synth_slice, metric):
    """
    Compare a model's metric on matched real and synthetic slices.
    A large gap indicates the synthetic data is not a valid proxy for that slice.
    """
    m_real = metric(model, real_slice)
    m_synth = metric(model, synth_slice)
    return {"real": m_real, "synthetic": m_synth, "gap": m_synth - m_real}
```

---

### Data Quality in Robotics and Multi-Sensor Contexts

Robotic and automated systems introduce additional quality concerns:

- **Multi-sensor synchronization and calibration**: timestamp offsets and extrinsic calibration errors corrupt fused labels and features. Log calibration versions and verify synchronization quality per recording.
- **Sensor configuration variation**: different mounting positions, lens types, or firmware versions create hidden subpopulations, so metadata should record them and splits should test transfer across them.
- **Temporal structure**: sequences, tracks, and closed-loop interaction mean samples are not independent and labels (for example track identities) span frames.
- **3D and sensor-specific annotation**: point cloud labeling, radar annotation, and cross-sensor label consistency need their own guidelines and audits (for example checking that camera and LiDAR labels of the same object agree in position).
- **Interaction and closed-loop data**: data collected under a particular policy reflects that policy's behavior. Retraining on it can create feedback loops and selection bias (a system that rarely enters a region never collects data from it).
- **Site-specific deployments**: each site is effectively a domain. Data quality claims should be made per site or with explicit cross-site tests.
- **Ground truth via reference systems**: motion capture, RTK-GNSS, or high-end reference sensors can produce trustworthy truth for continuous quantities in selected data.

---

### Worked Example: Auditing a Pedestrian Detection Dataset

**Context**

A team reports 97.8% recall on a held-out test set for a pedestrian detector on an outdoor delivery robot. The dataset has 180,000 annotated frames from 360 recording sessions across 6 sites. Numbers are illustrative.

**Step 1: Independence audit**

- Split was made randomly at frame level. Group check: all 360 sessions appear in both training and test sets.
- Embedding similarity search: 41% of test frames have a training neighbor with cosine similarity of at least 0.95.
- Action: rebuild the split by session and hold out 2 whole sites for the test. After re-splitting, recall drops from 97.8% to 93.6% on the in-domain test data and to 88.9% on the held-out sites.

**Step 2: Label quality audit**

- A stratified audit of 1,500 test frames (oversampling occlusion and low light) by an expert finds 74 errors, for an estimated error rate of 4.9%. Errors concentrate in partially occluded persons (11.8%) and small distant persons (9.3%).
- Inter-annotator agreement (kappa on person versus background for partially visible instances) is 0.52.
- Action: revise the annotation guideline with explicit occlusion rules, relabel the test set with two annotators plus adjudication, and re-audit. Post-relabel audit error: 0.6%.

**Step 3: Coverage and balance**

- Slice coverage against the operating-domain model (distance band × lighting × occlusion × site class) shows 68% of prioritized cells meet the minimum of 300 independent instances across at least 20 sessions. Night and heavy occlusion cells have under 50 instances.
- Action: targeted collection at dusk and night, and a documented restriction of the recall claim for the uncovered cells until data is available.

**Step 4: Statistical sufficiency**

- Test set: 60,000 frames from 120 sessions, $m = 500$, $\rho = 0.3$:

$$DEFF = 1 + 499\cdot 0.3 = 150.7, \qquad n_{eff} \approx 398$$

- Only about 400 effective independent samples. A recall claim at the level 0.99 cannot be supported at high confidence from this test set. The team collects data from 250 additional sessions to reach a per-slice sample size adequate for the claim.

**Step 5: Representativeness**

- A classifier two-sample test between test frames and 3 months of field frames reaches area-under-curve 0.81. The most informative features point to lens haze and wet pavement reflections present in field data but rare in the test set.
- Action: add field-collected samples (with labels by adjudicated annotation) and a small dedicated "degraded lens" slice.

**Step 6: Spurious cue test**

- A metadata-only model (site, time of day, device ID) predicts "pedestrian present" with 71% accuracy, well above the base rate. One device was deployed mainly in a pedestrian-heavy area, so device ID is a shortcut.
- Action: balance samples across devices, add devices to the grouping keys, and test transfer across devices.

**Step 7: Governance**

- Freeze the rebuilt test set with checksums, read-only storage, and access logging. Record dataset version 2.0 in every model card. Use a new locked final test set for release decisions and rotate the older set into development use.

**Conclusion**

The initial headline of 97.8% recall dissolved once independence, labels, coverage, effective sample size, and representativeness were examined. The revised evidence statement reports per-slice results with confidence bounds based on effective sample size, distinguishes in-domain from held-out-site performance, and lists the conditions not yet covered.

---

### Common Pitfalls

- Splitting at frame or sample level when samples are grouped by session, scene, site, or subject.
- Computing normalization statistics, augmentations, or feature selection before splitting.
- Treating labels as ground truth without measuring label error and agreement.
- Investing equal (low) annotation effort in test data and training data, when test-set quality bounds measurement precision.
- Using automatically pre-labeled data in the test set without independent verification.
- Reporting metrics without confidence intervals, or with intervals that ignore correlation between samples.
- Tuning thresholds and models against the test set, then quoting the test score as unbiased.
- Assuming class counts imply diversity, when many samples may come from a few scenes.
- Quoting the performance on an enriched (stress) test set as the expected field performance.
- Using validation performance at a tuned threshold as the final estimate.
- Silently re-randomizing splits between experiments, which moves former test data into training.
- Cleaning away hard cases as "noise," which inflates metrics and hides real failure modes.
- Ignoring sensor, calibration, and device variation in metadata and splits.
- Relying on synthetic data outside its validity domain, or splitting related synthetic variants across training and test.
- Missing provenance and versioning, so results cannot be tied to the data that produced them.
- Neglecting privacy, licensing, and integrity requirements, which can force removal of data later.

---

### Practical Checklist

1. Write dataset requirements per role, linked to the operating domain and hazards, including coverage, label, independence, and integrity targets.
2. Define grouping keys and split strategy before collection, and justify them.
3. Produce annotation guidelines with edge-case rulings, qualify annotators, and use redundancy and adjudication for test data.
4. Measure inter-annotator agreement and estimate the label error rate through stratified expert audits, with confidence bounds.
5. Split first, then preprocess and augment using training data only, and freeze splits with identifiers and checksums.
6. Verify independence with group overlap checks, hash-based duplicate detection, and embedding similarity search.
7. Assess coverage, balance, and diversity per slice, counting independent groups and not just samples.
8. Compare the dataset with deployment data for representativeness, and keep enriched and representative test sets distinct.
9. Compute effective sample size, per-slice confidence bounds, and the achievable claim from the data.
10. Test for spurious cues with masking, counterfactual edits, and metadata-only baselines.
11. Restrict test-set access, log use, count consultations, and refresh it after heavy use.
12. Justify and document any synthetic or augmented data, with validity domain and real-data confirmation.
13. Version datasets immutably, record lineage and changes, and tie every model and result to a dataset version.
14. Automate data validation on every build, and complement it with periodic manual review.
15. Maintain the dataset through field feedback, drift analysis, refresh, and retirement, and include the results in the assurance argument.

---

### Related Topics

- Dataset specification and safety-oriented data requirements for ML
- Label noise, inter-annotator agreement, and confident learning
- Group-aware cross-validation and time-series splitting
- Train-test leakage detection and data deduplication
- Adaptive overfitting, reusable holdouts, and multiple comparison control
- Distribution shift detection and representativeness analysis
- Coverage analysis and input-space modeling for ML datasets
- Effective sample size, confidence bounds, and rare-event evaluation
- Synthetic data, simulation credibility, and sim-to-real validation
- Data versioning, lineage, and dataset documentation (datasheets, dataset cards)
- Data poisoning, provenance, and supply chain security for training data
- Data quality in ISO 21448 and ISO/PAS 8800 assurance arguments
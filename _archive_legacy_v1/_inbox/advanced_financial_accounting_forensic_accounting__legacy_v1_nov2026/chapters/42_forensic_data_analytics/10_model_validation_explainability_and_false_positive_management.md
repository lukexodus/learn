## Model Validation, Explainability, and False Positive Management


### Overview

Forensic data analytics models, such as journal entry anomaly detectors, vendor-fraud classifiers, Benford-based screens, financial statement fraud scores, and transaction-monitoring scenarios, produce leads, not conclusions. Three disciplines determine whether those leads are trustworthy, defensible, and operationally useful:

- **Model validation** is the independent, evidence-based assessment of whether a model is conceptually sound, built on reliable data, performs as intended on unseen data, and keeps performing after deployment.
- **Explainability** is the ability to state, in terms an auditor, investigator, regulator, or court can follow, why a record or entity was flagged and how the model reaches its outputs generally.
- **False positive management** is the set of statistical, procedural, and governance controls that keep alert volume within investigative capacity without silently sacrificing detection of real fraud.

**Key Points**

- Fraud is rare, so even highly accurate models generate mostly false alerts. This is the base-rate effect, and it is a mathematical property of the problem, not a defect to be removed.
- Validation in forensic settings must handle label scarcity, label delay, selection bias in investigated cases, and adversaries who adapt.
- Explanations support triage and testimony, but an explanation is not proof of fraud. Corroborating documentary evidence is.
- Reducing false positives is only valuable if recall at investigative capacity and expected total cost are monitored at the same time.
- Governance (model inventory, independent challenge, change control, documentation) is as important as the statistics.

### Foundational Concepts

#### Why Forensic Models Are Hard to Validate

| Challenge | Consequence for validation |
| --- | --- |
| Extreme class imbalance (prevalence often well below 1%) | Accuracy and ROC-AUC mislead; precision-oriented metrics are required |
| Few, noisy, delayed labels | Performance estimates have wide confidence intervals; ground truth may arrive months or years later |
| Selection bias | Only investigated items receive labels, so the training data reflects past detection, not true fraud |
| Adversarial adaptation | Performance decays as perpetrators learn what is detected |
| Non-stationarity | Period-end spikes, acquisitions, system migrations, and policy changes shift distributions |
| Asymmetric costs | A missed fraud and an unnecessary review have very different costs |
| Evidentiary scrutiny | Methods may be examined by opposing experts, regulators, or courts |

#### Confusion Matrix, Core Metrics, and the Base-Rate Effect

For a binary flagging decision:

|  | Actually anomalous | Actually normal |
| --- | --- | --- |
| **Flagged** | TP | FP |
| **Not flagged** | FN | TN |

$$\text{Precision (PPV)} = \frac{TP}{TP+FP}, \qquad \text{Recall (Sensitivity)} = \frac{TP}{TP+FN}, \qquad FPR = \frac{FP}{FP+TN}$$

The positive predictive value depends on prevalence $\pi$, sensitivity $Se$, and specificity $Sp$:

$$PPV = \frac{Se \cdot \pi}{Se \cdot \pi + (1-Sp)(1-\pi)}$$

**Example: Base-Rate Effect on Journal Entry Testing**

Assume 1,000,000 journal entries, of which 1,000 are truly anomalous ($\pi = 0.1\%$), and a test with $Se = 90\%$.

| Specificity | FP count | TP count | PPV |
| --- | --- | --- | --- |
| 98.0% | 19,980 | 900 | 4.31% |
| 99.0% | 9,990 | 900 | 8.26% |
| 99.5% | 4,995 | 900 | 15.27% |
| 99.9% | 999 | 900 | 47.39% |

Even at 98% specificity, which sounds excellent, roughly 96 of every 100 alerts are false. Doubling specificity performance has a larger effect on workload than any gain in sensitivity, which is why false positive management is central to forensic analytics.

#### Error Costs and the Cost-Optimal Threshold

Let $C_{FP}$ be the cost of reviewing a non-fraudulent alert and $C_{FN}$ the loss from a missed fraud. Expected cost is:

$$E[\text{Cost}] = C_{FP}\cdot FP + C_{FN}\cdot FN$$

If the model outputs well-calibrated probabilities $p$, flagging an item is cost-justified when the expected cost of flagging, $(1-p)\,C_{FP}$, is below the expected cost of not flagging, $p\,C_{FN}$:

$$p > \frac{C_{FP}}{C_{FP}+C_{FN}}$$

With $C_{FP} = \$150$ per review and $C_{FN} = \$25{,}000$ per missed anomaly, the threshold is $150/25{,}150 \approx 0.60\%$. This threshold is typically far below 50%, and it often implies more alerts than the team can review. In that case a capacity constraint (review the top $k$ by risk score) becomes the binding rule, and the cost framing is used to justify capacity, not to set the threshold.

### Standards and Governance Landscape

| Framework | Relevance |
| --- | --- |
| Federal Reserve SR 11-7 / OCC Bulletin 2011-12 (Model Risk Management) | De facto reference for model development, independent validation, effective challenge, inventory, and ongoing monitoring; the three core validation elements are conceptual soundness, ongoing monitoring, and outcomes analysis |
| Interagency Statement on Model Risk Management for BSA/AML Systems (2021) | Clarifies that model risk management expectations apply to transaction-monitoring and related AML systems |
| PCAOB AS 2401, AICPA AU-C 240, ISA 240 | Auditor responsibilities for fraud, including journal entry testing |
| PCAOB AS 1105, ISA 500 | Evidence reliability; auditors must evaluate the accuracy and completeness of company-produced data feeding analytics |
| ISA 520, AU-C 520 | Analytical procedures, including expectation development and investigation of deviations |
| COSO/ACFE Fraud Risk Management Guide | Positions data analytics as a detective control within an anti-fraud program |
| AICPA Statement on Standards for Forensic Services No. 1 | Professional competence, due care, planning, and sufficient relevant data for forensic engagements |
| Federal Rule of Evidence 702 and the Daubert factors (some US states use Frye) | Admissibility of expert methods: testability, peer review, known error rate, standards controlling operation, general acceptance |
| GDPR Article 22 and similar regimes | Constraints on solely automated decisions with significant effects; human review of leads is commonly relied upon, but interpretation varies by jurisdiction and requires legal advice |
| EU AI Act | Classifies some financial AI as high-risk; by its text, creditworthiness systems are high-risk with an exception for systems used to detect financial fraud. Verify the current text and guidance for any specific deployment |

Supervisory expectations evolve, so confirm current guidance for the relevant jurisdiction and engagement type. Nothing here is legal advice.

### Model Validation

#### Validation Lifecycle

```mermaid
flowchart TD
    A[Define fraud scenario and risk objective] --> B[Acquire data and reconcile to ledger]
    B --> C[Feature engineering and leakage review]
    C --> D[Model development]
    D --> E[Independent validation and effective challenge]
    E -->|Fail| D
    E -->|Pass| F[Calibration and threshold setting]
    F --> G[Deployment with explanations]
    G --> H[Alert triage and disposition coding]
    H --> I[Ongoing monitoring: drift, precision, recall proxies]
    I -->|Degradation| D
    H -->|New labels| D
```

#### The Three Pillars of Validation

1. **Conceptual soundness:** Is the modeling approach appropriate for the fraud scenario? Are assumptions (for example, that fraudulent entries differ in observable attributes) defensible? Are features economically meaningful, with documented rationale for inclusion and exclusion? Is the design compared with credible alternatives?
2. **Ongoing monitoring:** Does the model still perform after deployment? This covers input drift, score drift, alert volume trends, disposition outcomes, and periodic re-estimation.
3. **Outcomes analysis:** Do the model's outputs match actual results? This covers backtesting, out-of-time testing, comparison of predicted and realized rates, and seeded-error testing.

#### Data Validation

Garbage in, garbage out applies with extra force in forensic work because evidentiary integrity is at stake.

- **Completeness and accuracy:** Reconcile extracted populations to control totals (trial balance, sub-ledger to GL, record counts, hash totals). Document extraction queries and parameters.
- **Lineage:** Record source systems, transformations, joins, and filters so the analysis can be reproduced.
- **Field semantics:** Confirm that posting date vs. entry date vs. effective date, currency, sign conventions, and reversal flags mean what the model assumes.
- **Entity resolution:** Duplicate or near-duplicate vendors, customers, and employees corrupt features and inflate false positives.
- **Data integrity checks:** Missingness patterns, impossible values, timestamp anomalies, and system-migration discontinuities.

#### The Label Problem

| Issue | Description | Mitigation |
| --- | --- | --- |
| Label scarcity | Few confirmed fraud cases | Use confidence intervals, avoid over-tuning, consider simpler models |
| Label delay | Fraud is discovered long after the transaction | Use time-aware evaluation and treat recent data as incomplete |
| Label noise | "Not fraud" often means "not detected" | Treat negatives as unlabeled and consider positive-unlabeled formulations |
| Selection bias | Only investigated items are labeled | Random sampling of un-flagged items, inverse-propensity weighting [Inference: effectiveness depends on how well the sampling propensity is known] |
| Proxy labels | Using "alert closed as suspicious" as the label | Distinguish investigator judgment from confirmed outcomes |

#### Data Splitting and Leakage Control

- **Time-based splits:** Train on earlier periods, validate and test on later ones. Random splits overstate performance when patterns drift.
- **Group-aware splits:** Keep all records for the same entity (vendor, employee, customer) in one fold to prevent entity-level leakage.
- **Target leakage:** Exclude features created after the fraud was identified (for example, a "vendor blocked" flag, or a post-investigation reclassification).
- **Preprocessing leakage:** Fit scalers, encoders, and imputers on training data only.
- **Tuning leakage:** Use a nested or separate validation period for hyperparameter and threshold selection, keeping a final untouched test period.

#### Performance Metrics for Imbalanced Fraud Problems

| Metric | Formula or definition | When useful |
| --- | --- | --- |
| Precision, recall, FPR | See above | Operating-point evaluation |
| $F_\beta$ | $(1+\beta^2)\dfrac{P\cdot R}{\beta^2 P + R}$ | Weight recall more ($\beta>1$) when misses are costly |
| PR-AUC (average precision) | Area under precision-recall curve | Preferred summary under heavy imbalance |
| ROC-AUC | Area under ROC curve | Ranking quality; can look strong while precision is poor |
| MCC | $\dfrac{TP\cdot TN - FP\cdot FN}{\sqrt{(TP+FP)(TP+FN)(TN+FP)(TN+FN)}}$ | Single balanced score for one threshold |
| Precision@k, Recall@k | Precision or recall among the top $k$ scored items | Capacity-constrained review |
| Lift@k | $\dfrac{\text{Precision@}k}{\pi}$ | Improvement over random review |
| KS statistic | Max separation between cumulative score distributions of positives and negatives | Scorecard-style discrimination |
| Brier score | $\dfrac{1}{N}\sum_i (p_i - y_i)^2$ | Probability accuracy |
| Expected calibration error | $\sum_{m=1}^{M}\dfrac{\lvert B_m\rvert}{N}\,\lvert \text{acc}(B_m)-\text{conf}(B_m)\rvert$ | Reliability of probabilities |
| Expected cost | $C_{FP}\cdot FP + C_{FN}\cdot FN$ | Decision-focused evaluation |

Accuracy is nearly useless here: a model that flags nothing is 99.9% accurate at 0.1% prevalence.

#### Calibration

Scores from boosted trees and many classifiers are not probabilities. Calibration is required before using cost-based thresholds or communicating risk.

- **Platt scaling:** Fit a logistic regression on the scores. It is robust with few positives.
- **Isotonic regression:** Flexible and monotone, but can overfit and produce coarse steps when positives are few.
- **Reliability diagrams:** Plot observed fraud rate against predicted probability by bin; with rare events, use quantile bins and show intervals.
- **Re-calibration:** Re-estimate on recent labeled data when prevalence shifts, because calibration is prevalence-sensitive.

#### Validating Unsupervised, Rule-Based, and Statistical Screens

Many forensic tools have no labeled target: isolation forests, clustering, autoencoders, Benford tests, duplicate-payment rules, and threshold rules. Validation approaches include:

- **Seeded-error (injection) testing:** Insert known synthetic anomalies modeled on documented fraud schemes into a copy of the data and measure the detection rate. This tests only schemes you thought of, so it measures coverage of known scenarios, not unknown fraud. Use a scenario library based on a fraud taxonomy.
- **Expert-judgment sampling:** Have experienced investigators blind-review random samples of flagged and un-flagged items and compare dispositions with model outputs.
- **Stability testing:** Rerun with different seeds, subsamples, and parameter settings. Unstable top-ranked items indicate fragile detection.
- **Parameter justification:** For example, the contamination parameter in isolation forests or the number of clusters must be justified and sensitivity-tested, not set by default.
- **Above-the-line and below-the-line testing (AML tuning):** Test whether items just above the threshold are productive and sample items below the threshold to show that lowering the threshold would not have caught materially more suspicious activity.
- **Benchmarking against simple baselines:** Compare against simple rules, peer-group z-scores, or prior-period expectations. A complex model that does not beat a transparent baseline is hard to justify.

**Example: Benford Conformity with MAD and Multiplicity Control**

Chi-square tests on large populations reject nearly any real dataset because power increases with $n$. Nigrini's published guidance uses the mean absolute deviation (MAD) of the first-digit proportions instead:

$$MAD = \frac{1}{9}\sum_{d=1}^{9}\left|AP_d - EP_d\right|, \qquad EP_d = \log_{10}\!\left(1+\frac{1}{d}\right)$$

| First-digit MAD | Nigrini's conformity interpretation |
| --- | --- |
| 0.000 to 0.006 | Close conformity |
| 0.006 to 0.012 | Acceptable conformity |
| 0.012 to 0.015 | Marginally acceptable |
| Above 0.015 | Nonconformity |

The digit-level z-statistic with continuity correction is:

$$z = \frac{\left|AP_d - EP_d\right| - \frac{1}{2n}}{\sqrt{\dfrac{EP_d(1-EP_d)}{n}}}$$

When testing many subsets (by vendor, account, period), the number of tests inflates false positives. Control the false discovery rate with the Benjamini-Hochberg procedure: sort $m$ p-values $p_{(1)}\le\dots\le p_{(m)}$, find the largest $k$ with $p_{(k)} \le \frac{k}{m}q$, and flag the first $k$.

```python
import numpy as np

def benford_first_digit(amounts):
    a = np.abs(np.asarray(amounts, dtype=float))
    a = a[a >= 1]
    first = (a / 10 ** np.floor(np.log10(a))).astype(int)
    n = len(first)
    obs = np.bincount(first, minlength=10)[1:10] / n
    exp = np.log10(1 + 1 / np.arange(1, 10))
    mad = np.mean(np.abs(obs - exp))
    z = (np.abs(obs - exp) - 1 / (2 * n)) / np.sqrt(exp * (1 - exp) / n)
    return obs, exp, mad, z

def benjamini_hochberg(pvals, q=0.05):
    p = np.asarray(pvals)
    m = len(p)
    order = np.argsort(p)
    passed = p[order] <= q * np.arange(1, m + 1) / m
    k = (np.max(np.where(passed)[0]) + 1) if passed.any() else 0
    reject = np.zeros(m, dtype=bool)
    reject[order[:k]] = True
    return reject
```

Benford screens are only meaningful for data that plausibly follows the law (wide-ranging, multiplicative, no imposed minimums, maximums, or assigned numbering). Nonconformity indicates a deviation worth examining, not fraud.

#### Quantifying Uncertainty and Comparing Models

- **Bootstrap confidence intervals** for PR-AUC, precision@k, and recall@k. With few positives, intervals are wide, and reporting a single point estimate is misleading.
- **DeLong test** for comparing correlated ROC-AUCs of two models on the same data.
- **McNemar's test** for paired comparison of two classifiers at fixed thresholds.
- **Bootstrap paired differences** for PR-AUC and precision@k, where no standard closed-form test exists.
- **Repeated time-forward evaluation** (rolling-origin) to show stability across periods, not one lucky split.

#### Robustness, Stress, and Adversarial Testing

- **Sensitivity analysis:** Perturb inputs and parameters and measure the change in scores and top-$k$ membership.
- **Stress scenarios:** Period-end surges, acquisitions, ERP migrations, currency shocks, and extraordinary legitimate events.
- **Evasion testing:** Simulate perpetrators who structure transactions just under thresholds, rotate vendors, or mimic normal timing, and measure detection degradation.
- **Subgroup performance:** Evaluate by business unit, geography, account type, and entity size, because aggregate metrics can hide poor local performance.

#### Drift Monitoring

The Population Stability Index compares a baseline distribution (expected, $e_i$) with a current one (actual, $a_i$) across bins:

$$PSI = \sum_{i=1}^{B}\left(a_i - e_i\right)\ln\!\left(\frac{a_i}{e_i}\right)$$

Common industry rules of thumb treat PSI below 0.10 as stable, 0.10 to 0.25 as moderate shift, and above 0.25 as significant shift. These are conventions rather than statistical thresholds, so tune them to the use case. Also monitor:

- Score distribution drift and alert volume
- Feature-level drift (PSI, KS, Jensen-Shannon divergence)
- Disposition mix (share of alerts closed as benign vs. escalated)
- Delayed-label performance, updated as outcomes arrive
- Proxy indicators when labels lag, such as investigator-confirmed rates on a rolling sample

#### Validation Report Contents

An independent validation report generally includes:

1. Purpose, scope, risk tier, and intended use (and out-of-scope uses)
2. Data sources, lineage, reconciliation evidence, and quality findings
3. Methodology review and comparison with alternatives
4. Out-of-time and out-of-sample performance with confidence intervals
5. Calibration assessment and threshold rationale with cost assumptions
6. Sensitivity, stress, and robustness results
7. Explainability assessment (faithfulness, stability, usability)
8. Limitations and known weaknesses
9. Findings classified by severity, with remediation owners and dates
10. Ongoing monitoring plan, metrics, and re-validation triggers
11. Reproducibility package: code version, environment, seeds, data snapshot hashes

**Example: End-to-End Validation Workflow in Python**

The code below uses a synthetic dataset. Behavior and results will vary with library versions, data, and configuration.

```python
import numpy as np
import pandas as pd
import xgboost as xgb
from sklearn.isotonic import IsotonicRegression
from sklearn.metrics import (average_precision_score, roc_auc_score,
                             brier_score_loss, confusion_matrix)

rng = np.random.default_rng(42)

# --- 1. Synthetic journal-entry population (illustrative only) ---
n = 400_000
posted = pd.to_datetime("2023-01-01") + pd.to_timedelta(
    rng.integers(0, 730 * 24 * 60, n), unit="m")
day = posted.normalize()
df = pd.DataFrame({
    "posted_at": posted,
    "amount_log": rng.normal(7, 1.2, n),
    "is_manual": rng.binomial(1, 0.15, n),
    "is_round": rng.binomial(1, 0.05, n),
    "weekend": (posted.dayofweek >= 5).astype(int),
    "days_to_month_end": (day + pd.offsets.MonthEnd(0) - day).days,
})
logit = (-7.0 + 1.6 * df.is_manual + 1.3 * df.is_round + 0.7 * df.weekend
         + 1.0 * (df.days_to_month_end <= 2) + 0.4 * (df.amount_log - 7))
df["y"] = rng.binomial(1, 1 / (1 + np.exp(-logit)))

# --- 2. Time-based split: train / calibration / test ---
feats = ["amount_log", "is_manual", "is_round", "weekend", "days_to_month_end"]
train = df[df.posted_at < "2024-01-01"]
calib = df[(df.posted_at >= "2024-01-01") & (df.posted_at < "2024-04-01")]
test = df[df.posted_at >= "2024-04-01"]

# --- 3. Model with monotonic constraints (supports explainability) ---
model = xgb.XGBClassifier(
    n_estimators=300, max_depth=3, learning_rate=0.05, subsample=0.8,
    colsample_bytree=0.8, tree_method="hist", eval_metric="aucpr",
    monotone_constraints="(1,1,1,1,-1)", random_state=42)
model.fit(train[feats], train.y)

# --- 4. Calibration on a separate, later period ---
s_cal = model.predict_proba(calib[feats])[:, 1]
s_test = model.predict_proba(test[feats])[:, 1]
iso = IsotonicRegression(out_of_bounds="clip", y_min=0, y_max=1).fit(s_cal, calib.y)
p_test = iso.predict(s_test)

# --- 5. Metrics with uncertainty ---
y = test.y.to_numpy()

def precision_at_k(y_true, score, k):
    return y_true[np.argsort(-score)[:k]].mean()

def bootstrap_ci(y_true, score, metric, B=500, seed=0):
    r = np.random.default_rng(seed)
    vals = []
    for _ in range(B):
        idx = r.integers(0, len(y_true), len(y_true))
        if y_true[idx].sum() == 0:
            continue
        vals.append(metric(y_true[idx], score[idx]))
    return np.percentile(vals, [2.5, 97.5])

k = 500
print("Prevalence:", y.mean())
print("PR-AUC:", average_precision_score(y, s_test),
      "CI:", bootstrap_ci(y, s_test, average_precision_score))
print("ROC-AUC:", roc_auc_score(y, s_test))
print("Brier raw vs calibrated:", brier_score_loss(y, s_test), brier_score_loss(y, p_test))
pk = precision_at_k(y, s_test, k)
print(f"precision@{k}: {pk:.3f}  lift: {pk / y.mean():.1f}x")

# --- 6. Cost-based operating point ---
c_fp, c_fn = 150.0, 25_000.0
thr = c_fp / (c_fp + c_fn)
flag = (p_test >= thr).astype(int)
tn, fp, fn, tp = confusion_matrix(y, flag, labels=[0, 1]).ravel()
print(f"threshold={thr:.4%} flagged={flag.sum()} TP={tp} FP={fp} FN={fn}")
print("expected cost:", fp * c_fp + fn * c_fn)

# --- 7. Drift monitoring (PSI) ---
def psi(expected, actual, bins=10):
    cuts = np.quantile(expected, np.linspace(0, 1, bins + 1))
    cuts[0], cuts[-1] = -np.inf, np.inf
    e = np.clip(np.histogram(expected, cuts)[0] / len(expected), 1e-6, None)
    a = np.clip(np.histogram(actual, cuts)[0] / len(actual), 1e-6, None)
    return float(np.sum((a - e) * np.log(a / e)))

s_train = model.predict_proba(train[feats])[:, 1]
print("Score PSI:", psi(s_train, s_test))
for col in feats:
    print(col, psi(train[col].to_numpy(dtype=float), test[col].to_numpy(dtype=float)))
```

**Output**

Results depend on the random draw. A well-built evaluation should report: prevalence in the test period, PR-AUC with a bootstrap interval, precision@k and lift, calibrated vs. raw Brier score, the cost-based operating point with confusion counts, and PSI for scores and features. The synthetic labels are generated from the same features the model sees, so performance will look optimistic compared with real data.

### Explainability

#### Why Explainability Matters in Forensic Work

- **Investigator triage:** Investigators need to know what to look at first and what documents to pull.
- **Audit evidence:** Auditors must be able to describe why items were selected for testing and demonstrate that the selection criteria are appropriate.
- **Regulatory review:** Examiners expect model documentation and the ability to explain alert logic.
- **Testimony:** Experts must explain methods without relying on "the algorithm said so" and be prepared for cross-examination on error rates and assumptions.
- **Model debugging:** Explanations reveal spurious features (for example, a vendor ID acting as a proxy for a specific past case).
- **Fairness and legality:** Explanations help detect proxy discrimination, for example when employee-monitoring models rely on attributes correlated with protected characteristics.

#### Taxonomy of Explanation Approaches

| Dimension | Options |
| --- | --- |
| Timing | Intrinsically interpretable models vs. post-hoc explanation of complex models |
| Scope | Global (how the model behaves overall) vs. local (why this record was flagged) |
| Dependence | Model-specific vs. model-agnostic |
| Output | Feature attributions, rules, examples, counterfactuals, surrogate models |

#### Intrinsically Interpretable Options

- **Logistic regression and scorecards:** Coefficients are directly readable. Scorecards use weight of evidence, $WOE_i = \ln(\%\text{non-event}_i / \%\text{event}_i)$, and information value, $IV = \sum_i(\%\text{non-event}_i - \%\text{event}_i)\,WOE_i$, to bin and rank features.
- **Decision rules and short trees:** Transparent and easy to translate into audit programs.
- **Generalized additive models, including Explainable Boosting Machines:** Each feature has a visible shape function, with accuracy often competitive with boosted trees on tabular data [Inference: depends on dataset].
- **Monotonic constraints in gradient boosting:** Enforce economically sensible directions (for example, risk does not decrease as an entry approaches period-end), improving defensibility without abandoning ensembles.

#### Post-Hoc Techniques

| Technique | Scope | Strengths | Limitations | Forensic use |
| --- | --- | --- | --- | --- |
| Permutation importance | Global | Model-agnostic, simple | Misleading with correlated features | Identify which features drive performance |
| Partial dependence / ICE | Global / local | Show marginal effect of a feature | Assume feature independence; may extrapolate into unrealistic regions | Check that monotonic relationships make sense |
| ALE plots | Global | Handle correlated features better than PDP | More complex to interpret | Same as PDP with correlated accounting variables |
| SHAP | Local and global | Additive attributions with consistency properties; exact, fast TreeSHAP for tree ensembles | Sensitive to correlated features, background data choice; not causal | Per-alert reason codes |
| LIME | Local | Model-agnostic, intuitive | Unstable across samples; depends on perturbation design | Quick exploratory explanations |
| Counterfactual explanations | Local | Show what minimal change would alter the flag | May suggest unrealistic or exploitable changes | Rule tuning, benign-pattern discovery |
| Global surrogate models | Global | Readable approximation (shallow tree) | Only as good as its fidelity | Documentation and communication |
| Anchors and rule extraction | Local | High-precision if-then rules | Computationally heavier; coverage can be narrow | Translating scores into audit-program criteria |
| Reconstruction-error attribution (autoencoders) | Local | Shows which fields were poorly reconstructed | Depends on architecture | Unsupervised anomaly detection |

#### Shapley Values

For a model $f$ with feature set $N$, the attribution of feature $i$ is:

$$\phi_i = \sum_{S \subseteq N\setminus\{i\}} \frac{|S|!\,(|N|-|S|-1)!}{|N|!}\Big[v(S\cup\{i\}) - v(S)\Big]$$

where $v(S)$ is the model's expected output when only the features in $S$ are known. Key properties are efficiency (attributions sum to the difference between the prediction and the baseline), symmetry, dummy (irrelevant features receive zero), and additivity. For a log-odds output:

$$f(x) = \phi_0 + \sum_{i}\phi_i$$

**Example: Reason Codes for a Flagged Vendor Payment**

| Component | Log-odds contribution |
| --- | --- |
| Baseline (average case) | -6.0 |
| Vendor bank account changed shortly before payment | +1.8 |
| Payment amount just under approval limit | +1.2 |
| Vendor address matches an employee address | +0.9 |
| Payment posted on weekend | +0.4 |
| Three-way match (PO, receipt, invoice) present | -0.3 |
| **Sum** | **-2.0** |

The predicted probability is $\dfrac{1}{1+e^{2.0}} \approx 11.9\%$. Compared with a baseline probability of roughly $1/(1+e^{6}) \approx 0.25\%$, this is about a 48-fold increase in modeled risk. An investigator-ready narrative would read: "Flagged primarily because the vendor's bank details changed shortly before payment, the amount sits just below the approval threshold, and the vendor's address matches an employee record; a matched purchase order slightly reduces the risk."

**Example: SHAP Reason Codes in Python**

```python
import shap

explainer = shap.TreeExplainer(model)          # model from the validation example
top_idx = np.argsort(-s_test)[:5]
sv = explainer.shap_values(test[feats].iloc[top_idx])   # log-odds contributions
base = float(np.ravel(explainer.expected_value)[0])

for i, row in enumerate(sv):
    top3 = sorted(zip(feats, row), key=lambda t: -abs(t[1]))[:3]
    print(f"case {top_idx[i]}: base={base:.2f}, total={base + row.sum():.2f}, drivers={top3}")
```

API details (for example, the shape of `expected_value` and `shap_values`) can vary by `shap` and `xgboost` versions.

#### Evaluating Explanation Quality

- **Faithfulness (fidelity):** Do explanations reflect what the model actually does? For surrogates, report fidelity (for example, accuracy against model flags on held-out data).
- **Stability:** Do similar records receive similar explanations? Re-run with different seeds and background samples.
- **Sparsity and comprehensibility:** Can an investigator absorb the top reasons in under a minute?
- **Actionability:** Do explanations point to documents or tests an investigator can perform?
- **Domain plausibility:** Review a sample of explanations with subject-matter experts and record disagreements.

#### Limitations and Risks of Explanations

- **Attribution is not causation.** A high SHAP value means the feature moved the model's output, not that it caused fraud.
- **Correlated features** split or shift attribution arbitrarily, so group related features (for example, all vendor-bank-change signals) before reporting.
- **Manipulable explanations:** Research has shown that post-hoc methods such as LIME and SHAP can be fooled by adversarially designed models. Validate explanations against intrinsic behavior.
- **Anchoring and confirmation bias:** Investigators shown a persuasive explanation may stop looking for exculpatory evidence. Procedures should require independent corroboration.
- **Security tension:** Detailed explanations and counterfactuals can teach perpetrators how to evade detection. Restrict access by role, avoid exposing exact thresholds externally, and observe confidentiality rules (for example, suspicious activity report confidentiality in AML contexts).
- **Fairness:** Test for disparate impact across relevant groups. The four-fifths rule from employment practice is a screening heuristic only, not a legal conclusion.

#### Explainability for Testimony and Reporting

- Present the model as a lead-generation or selection tool. Findings should rest on documentary evidence, such as invoices, contracts, bank records, and system logs.
- State known error rates (precision, recall with confidence intervals) and the conditions under which they were measured, consistent with Daubert-style questions about testing and error rate.
- Document method, parameters, data provenance, and software versions so that opposing experts can replicate the work.
- Use plain-language reason codes and limit technical jargon.
- Retain the stored explanation (for example, per-alert SHAP values and model version) with each scored case to create an audit trail.

### False Positive Management

#### Sources of False Positives

| Source | Illustration |
| --- | --- |
| Low base rate | PPV is bounded by prevalence regardless of model quality |
| Overly broad rules | A single global threshold, such as "all payments over $9,000", ignoring peer groups |
| Data quality problems | Duplicate vendors, mis-keyed amounts, timezone and date-format errors |
| Legitimate unusual activity | Restructurings, acquisitions, audit adjustments, seasonal peaks, one-off contracts |
| Population heterogeneity | One model applied across dissimilar business units |
| Poor calibration | Scores treated as probabilities when they are not |
| Concept drift | Business processes changed but rules did not |
| Redundant alerts | Several alerts raised on the same underlying event or entity |

#### The Cost of False Positives

- Investigator time and opportunity cost (time not spent on real leads)
- **Alert fatigue:** Reviewers become less careful as volume rises, which can increase false negatives
- Backlog growth and delayed detection of true fraud
- Employee or customer friction and reputational damage
- Legal exposure from accusations without adequate basis (for example, employment or defamation claims)
- Regulatory consequences when alert backlogs breach internal or supervisory expectations

Industry commentary frequently claims that the large majority of AML transaction-monitoring alerts are false positives, often cited at 90% or more [Unverified: figures vary by institution, scenario, and source]. Treat any benchmark as indicative, and measure your own conversion rates.

#### Root-Cause Triage

```mermaid
flowchart TD
    A[Alert volume too high] --> B{Is data complete and reconciled?}
    B -->|No| C[Fix data quality and entity resolution]
    B -->|Yes| D{Are thresholds uniform across peer groups?}
    D -->|Yes| E[Segment populations and tune per segment]
    D -->|No| F{Are scores calibrated?}
    F -->|No| G[Recalibrate on recent labeled data]
    F -->|Yes| H{Is precision at capacity acceptable?}
    H -->|No| I[Add second stage scoring and enrichment]
    H -->|Yes| J[Monitor and sample below threshold]
```

#### Strategies for Reducing False Positives

| Strategy | How it works | Cautions |
| --- | --- | --- |
| Data cleansing and entity resolution | Merge duplicates, standardize names and addresses, fix reference data | Document match rules; over-merging can hide real separate entities |
| Segmentation and peer grouping | Set thresholds or baselines per business unit, vendor class, account type | Segments must be stable and have enough data |
| Risk-based tiering | Different thresholds for higher-risk populations | Tier definitions need governance and periodic review |
| Multi-stage pipelines | Cheap rules first, ML scoring second, human review last | Combined recall is bounded by the first stage |
| Alert prioritization models | Train a secondary model on historical investigator dispositions to rank alerts | Inherits selection bias; needs exploration sampling |
| Entity-level and case-level aggregation | Roll related alerts up to one case | Aggregation rules can mask distinct schemes |
| Contextual enrichment | Auto-attach approvals, contracts, master-data history, prior dispositions | Enrichment sources must be reliable |
| Governed suppression and whitelisting | Suppress known-benign patterns | Require owner, rationale, expiry, and periodic revalidation |
| Threshold tuning with cost curves | Choose operating points using expected cost and capacity | Requires defensible cost estimates |
| Abstention and conformal approaches | Route low-confidence items to a different queue rather than forcing a decision | Requires additional validation [Inference: benefits depend on data volume and drift] |
| Multiple-testing control | Use FDR or Bonferroni-type corrections when running many tests | Reduces power; choose $q$ deliberately |

#### Disposition Coding and Feedback Loops

High-quality investigator feedback is the raw material for future validation. Use a controlled disposition taxonomy, for example:

1. Confirmed fraud or misstatement
2. Error (non-fraudulent, corrected)
3. Benign with documented business reason
4. Data or system issue
5. Duplicate or related alert
6. Insufficient information (escalated or parked)

Feedback-loop hazards and mitigations:

- **Selection bias:** Retraining only on reviewed alerts makes the model reinforce earlier detection patterns. Include a random sample of below-threshold items in the review queue.
- **Label inconsistency:** Provide investigator guidance and periodic calibration sessions; measure inter-reviewer agreement.
- **Dispositions driven by workload:** Quick closures under pressure produce noisy "benign" labels. Track time-to-disposition and sample dispositions for quality assurance.

#### Operational Metrics

| Metric | Purpose |
| --- | --- |
| Alert volume and trend | Detect drift and capacity strain |
| Alert-to-case conversion rate | Proxy for precision at the first review stage |
| Case-to-finding conversion rate | Productivity of deeper investigations |
| Investigator hours per confirmed finding | Efficiency |
| Time-to-disposition and backlog age | Timeliness |
| Precision@capacity and recall@capacity | Quality at the volume the team can actually review |
| Below-the-line yield | Evidence that thresholds are not hiding material risk |
| Seeded-error detection rate | Ongoing coverage check |

**Example: Two-Stage Triage and the Recall Trade-Off**

Continue the journal-entry example (1,000,000 entries, 1,000 anomalous). Stage 1 (rules) has 90% sensitivity and 98% specificity. Stage 2 (a model) is applied only to Stage 1 alerts, with illustrative conditional performance of 80% sensitivity and a 10% false positive rate among Stage 1 false alerts. Independence of Stage 2 error from Stage 1 error is assumed for illustration only.

| Metric | Stage 1 only | Two-stage |
| --- | --- | --- |
| Alerts reviewed | 20,880 | 2,718 |
| True positives | 900 | 720 |
| False positives | 19,980 | 1,998 |
| False negatives | 100 | 280 |
| PPV | 4.31% | 26.49% |
| Recall | 90% | 72% |
| Review cost at $150 per alert | $3,132,000 | $407,700 |
| Missed-anomaly cost at $25,000 each | $2,500,000 | $7,000,000 |

Because review cost is charged on all alerts, not only false ones, total expected cost is $5,632,000 for Stage 1 only and $7,407,700 for the two-stage design. To compare against flagging only false alerts' cost (the $C_{FP}\cdot FP$ formulation used earlier), the totals are $5,497,000 and $7,299,700 respectively. Under either accounting, with a missed-anomaly cost this high, the two-stage design costs more despite a sixfold gain in precision, because it gives up 18 points of recall.

**Conclusion:** Workload reduction is only a win if (a) review capacity genuinely cannot cover Stage 1 alerts, (b) the recall loss is acceptable under the true cost of missed fraud, or (c) Stage 2 can be improved to retain more recall. False positive reduction should always be evaluated alongside recall and total expected cost, never alone.

#### Visual Summary of the Funnel

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Two-stage alert funnel">
<title>Two-Stage Alert Funnel (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">Two-Stage Alert Funnel (svg_diagram)</text>
<rect x="80" y="50" width="600" height="64" fill="#cfe3f7" stroke="#2b6cb0" stroke-width="1.5" />
<text x="380" y="78" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111111">Population: 1,000,000 journal entries</text>
<text x="380" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">1,000 truly anomalous (prevalence 0.1%)</text>
<rect x="150" y="130" width="460" height="64" fill="#fde8c8" stroke="#c05621" stroke-width="1.5" />
<text x="380" y="158" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111111">Stage 1 rules flag 20,880 entries</text>
<text x="380" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">900 true positives, PPV 4.31%, recall 90%</text>
<rect x="250" y="210" width="260" height="64" fill="#d5f0d8" stroke="#2f855a" stroke-width="1.5" />
<text x="380" y="238" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Stage 2 model flags 2,718 entries</text>
<text x="380" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">720 TP, PPV 26.49%, recall 72%</text>
<text x="380" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">Widths illustrative, not to scale. Recall is measured against the 1,000 anomalous entries.</text>
</svg>

### Applied Forensic Contexts

| Use case | Validation emphasis | Explainability emphasis | False positive levers |
| --- | --- | --- | --- |
| Journal entry testing (for example, entries by senior management, unusual accounts, round amounts, period-end, weekend postings, entries without descriptions) | Seeded-entry tests; reconciliation of the entry population to the trial balance | Rule-based reason codes mapped to audit criteria | Peer-group baselines by account and preparer; exclude documented recurring entries |
| Accounts payable and vendor fraud (duplicates, shell vendors, split purchases) | Group-aware splits by vendor; entity-resolution quality | Reasons tied to master-data changes and approvals | Vendor deduplication; threshold segmentation by category |
| Financial statement fraud prediction (for example, Beneish M-score, Dechow F-score, ML models on accounting variables) | Out-of-time and cross-industry testing; published cutoffs were calibrated on specific samples and periods and need re-validation | Variable-level contributions linked to accounting concepts (accruals, receivables growth) | Industry-specific recalibration; combine with qualitative risk indicators |
| AML transaction monitoring | Above- and below-the-line testing; model risk management per interagency guidance | Scenario-level narratives; SAR confidentiality constraints | Segmentation by customer risk; alert aggregation by entity |
| Payroll and expense fraud (ghost employees, duplicate claims) | Seeded anomalies; matching quality across HR and payroll data | Field-level mismatches (shared bank accounts, addresses) | Reference-data cleansing; policy-aware thresholds |

### Common Pitfalls

- Reporting accuracy or ROC-AUC alone on a 0.1% prevalence problem
- Random train-test splits on time-dependent data
- Using post-investigation fields as features (target leakage)
- Treating un-flagged items as confirmed non-fraud
- Setting thresholds by convention (for example, 0.5) instead of cost and capacity
- Treating isolation forest or clustering outputs as probabilities
- Presenting feature attributions as causal explanations
- Suppressing alert types without an owner, rationale, or expiry date
- Optimizing false-positive counts while ignoring recall and below-the-line yield
- Failing to version models, data snapshots, and explanation outputs
- Running many statistical tests across subsets without multiplicity control
- Over-relying on explanations that were never evaluated for stability

### Practitioner Checklist

1. Define the fraud scenario, intended use, and decision the model supports.
2. Reconcile data to authoritative control totals and document lineage.
3. Split by time and entity; run a leakage review.
4. Select metrics suited to imbalance (PR-AUC, precision@k, recall@k) and report confidence intervals.
5. Calibrate probabilities on a later period and set thresholds from cost and capacity.
6. Validate unlabeled methods with seeded errors, expert sampling, and stability tests.
7. Compare against simple baselines and challenger models.
8. Choose an explanation method; test its faithfulness and stability and review it with domain experts.
9. Design the alert pipeline with segmentation, aggregation, enrichment, and governed suppression.
10. Capture structured investigator dispositions and sample below-threshold items to avoid feedback bias.
11. Monitor drift, volumes, conversion rates, and delayed-label performance; define re-validation triggers.
12. Retain a reproducibility package and the audit trail of scores and explanations.

### Limitations and Disclaimers

- Metrics and thresholds quoted here (for example, PSI bands, MAD bands, cost values) are conventions or illustrations and must be adapted to the engagement, data, and regulatory context.
- Behavior of libraries and models can vary with versions, data, and configuration; always re-test in your environment.
- Regulatory and evidentiary standards differ by jurisdiction and change over time; consult qualified counsel and current guidance before relying on any framework for a specific engagement.
- Cost assumptions in the worked examples are illustrative, and real engagements require documented, defensible estimates.

**Next Steps**

- Apply the validation workflow to a real or public journal-entry dataset and document findings in a validation report format.
- Build an explanation template that converts per-alert attributions into audit-program language.
- Design a below-the-line sampling protocol and a disposition taxonomy for an investigation team.

**Related Topics**

- Anomaly detection methods (isolation forest, autoencoders, one-class models)
- Benford's Law testing and digital analysis
- Journal entry testing and audit data analytics
- Transaction monitoring and AML scenario tuning
- Model risk management and governance frameworks
- Cost-sensitive learning and decision-theoretic thresholding
- Positive-unlabeled learning and weak supervision
- Concept drift detection and adaptive monitoring
- Fairness and bias auditing for risk-scoring systems
- Expert witness testimony and admissibility of analytical methods
- Fraud risk assessment and fraud taxonomy design
- Entity resolution and master data quality
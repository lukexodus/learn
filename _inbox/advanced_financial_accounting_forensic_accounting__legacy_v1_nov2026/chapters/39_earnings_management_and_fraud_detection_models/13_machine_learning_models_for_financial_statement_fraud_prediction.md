## Machine Learning Models for Financial Statement Fraud Prediction


### Overview

**Machine learning (ML) fraud prediction** uses supervised, unsupervised, and semi-supervised algorithms to estimate the probability that a firm-year contains a material financial statement misstatement, typically one that is intentional. It generalizes classical screens, namely the Beneish M-Score (probit), the Dechow F-Score (logit), and Jones-type accrual models (regression residuals), by allowing many more predictors, nonlinear relationships, and interactions.

The modeling problem is unusual in three ways:

1. **Extreme class imbalance.** Confirmed misstatement firm-years are a fraction of a percent of all firm-years. The Dechow F-Score uses an unconditional probability of about 0.37% as its scaling base rate.
2. **Noisy and delayed labels.** The label (an SEC enforcement action, a restatement, or a non-reliance filing) is observed years after the misstatement and captures only detected cases.
3. **Non-stationarity and adaptation.** Fraud patterns, accounting standards, and enforcement priorities change, and perpetrators may adapt to known detection methods.

**Key Points**

- ML models are **screening and prioritization tools**. They rank firm-years by relative risk and do not establish intent or prove fraud.
- Published studies commonly report improvement over logit-based benchmarks when richer features (raw financial data, text, and audit and governance variables) and ensemble methods are used. The size of the improvement depends on the sample, the label, the period, and especially the validation design [Inference on generality].
- **Validation design often matters more than algorithm choice.** Random splits, look-ahead bias, and overlapping firm-years can inflate performance substantially.
- **Evaluation metrics must suit rare events.** Accuracy is meaningless when 99.6% of observations are negative. Use precision at top-$k$, precision-recall curves, lift, and cost-weighted measures, and treat ROC AUC with caution.
- **Interpretability and explainability** matter for audit, regulatory, and legal use. Feature attribution tools such as SHAP help, but their outputs are associations and not causal explanations.
- Detected-fraud labels are a **biased sample** of true fraud. Models learn what enforcement has caught, so they may under-detect types of fraud that regulators rarely pursue.
- Results, rankings, and variable importance can vary across data vendors, label definitions, and software versions.

### Problem Formulation

#### Unit of Analysis and Label

| Design Choice | Options | Notes |
| --- | --- | --- |
| Unit | Firm-year (most common), firm-quarter | Quarterly models need quarterly labels, which are scarcer |
| Positive label | SEC Accounting and Auditing Enforcement Release (AAER) years; restatement with intentional indicators; non-reliance filing (8-K Item 4.02); securities class action; whistleblower or auditor-identified cases | Each has a different bias, described below |
| Label assignment | Mark every fiscal year identified as misstated in the enforcement release, not the year of the release | Misstatement years and discovery dates differ, often by years |
| Prediction horizon | Predict using data from year $t$ whether year $t$ (contemporaneous) or $t+1$ (forward) is misstated | Contemporaneous detection is the standard for audit-risk assessment |
| Exclusions | Financial institutions, utilities, and firms with missing data, depending on study | Accrual structures differ for banks and insurers |

#### Label Sources and Their Biases

| Label Source | Strength | Weakness |
| --- | --- | --- |
| AAER | Closer to intentional, material misreporting. Years of misstatement are often listed explicitly | Severely censored. Captures only cases the SEC pursued. Time lag to publication of several years |
| Restatement (all types) | Larger sample | Mixes intentional misstatement with unintentional errors and technical corrections |
| Restatement with severity filters (for example, non-reliance, revenue related, multi-period) | Reduces noise | Subjective classification rules |
| Securities class action | Captures market-visible problems | Includes meritless suits and non-accounting issues |
| Composite labels | Combine several sources | Higher coverage, harder to interpret |

Researchers have built public and semi-public datasets from AAERs (for example, the Berkeley Center for Financial Reporting and Analytics AAER dataset is widely cited in the academic literature). Verify availability, coverage, and licensing before use.

#### Class Imbalance

$$\text{Prevalence} = \frac{\text{positive firm-years}}{\text{total firm-years}} \approx 0.003 \text{ to } 0.02$$

The prevalence depends on how the sample is assembled. Studies that use matched samples (one fraud firm to one or more control firms) have artificially high prevalence, so predicted probabilities and precision from such models are not interpretable on the full population without recalibration.

### Feature Engineering

#### Feature Families

| Family | Examples | Rationale |
| --- | --- | --- |
| **Raw financial statement items** | Receivables, inventory, PP&E, cash, total assets, debt, sales, COGS, SG&A, net income, operating cash flow | Bao, Ke, Li, Yu and Zhang (2020, *Journal of Accounting Research*) argue that raw items, not engineered ratios, fed to an ensemble can detect fraud, reducing reliance on human-specified ratios |
| **Ratios and indices** | Beneish indices (DSRI, GMI, AQI, SGI, DEPI, SGAI, LVGI, TATA); gross margin, leverage, asset turnover | Capture established manipulation symptoms |
| **Accrual measures** | Sloan accruals, RSST accruals, discretionary accruals from Jones or Modified Jones models, accrual quality | Core earnings-management signals |
| **Dechow F-Score inputs** | RSST accruals, change in receivables, change in inventory, soft assets, change in cash sales, change in ROA, security issuance | Established predictors from misstatement research |
| **Growth and change variables** | Year-over-year changes, abnormal growth relative to industry | Rapid growth correlates with pressure and weak controls |
| **Cash flow divergence** | Cash conversion (CFO divided by net income), free cash flow to net income | Earnings not backed by cash |
| **Market-based variables** | Returns, return volatility, market-to-book, abnormal returns | Capital-market pressure, as in the F-Score extension with market variables |
| **Distress and pressure** | Altman Z-Score, leverage, covenant proximity, loss indicators | Incentive to manipulate |
| **Governance and audit** | Board independence, CEO duality, auditor tier, auditor change, audit fees, non-audit fees, audit report lag, material weakness flags | Opportunity and oversight |
| **Event signals** | Late filing (NT) indicators, restatement history, auditor resignation | Reporting process stress |
| **Textual features** | Net tone, uncertainty, readability, year-over-year similarity, topic proportions, embedding vectors | Impression management and obfuscation |
| **Executive and compensation features** | Option and equity incentives, CFO turnover | Incentive structure |
| **Industry and peer-relative features** | Deviations from industry-year medians or z-scores | Fraud signals are usually relative to peers |

#### Feature Engineering Practices

1. **Scale** monetary values by lagged or average total assets (or sales, when appropriate) to remove size effects.
2. **Winsorize** extreme values by year, for example at the 1st and 99th percentiles. Compute the cutoffs on training data only.
3. **Industry- and year-adjust.** Subtract the industry-year median or standardize within industry-year groups. This removes sector and macro effects.
4. **Handle missing data explicitly.** Options are median imputation (fitted on training data), model-native handling (for example, gradient boosting libraries that route missing values), or missing-indicator features. State the choice, since missingness itself may correlate with fraud.
5. **Create lags and changes.** Many fraud signals appear in changes, such as growth in receivables relative to sales.
6. **Avoid post-period leakage.** Variables must be known at the time of the prediction. Restated financial data, reissued figures, and later-added database fields can leak information about the label.
7. **Record data vintage.** Original (as first reported) versus restated financials give materially different feature values. Fraud detection should use the as-first-reported values that an auditor or analyst would have seen.

### Model Families

| Model | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Logistic regression (with L1 or L2 regularization)** | Linear model of log-odds | Interpretable, stable, calibrated probabilities, strong baseline | Misses nonlinearities and interactions unless engineered |
| **Probit** | Normal CDF link | Used in the Beneish M-Score | Same as logit |
| **Decision tree** | Recursive splits | Rules are easy to read | High variance, overfits |
| **Random forest** | Bagged randomized trees | Handles nonlinearity, robust, few tuning parameters | Probabilities may be poorly calibrated, less interpretable |
| **Gradient boosting (XGBoost, LightGBM, CatBoost, and similar)** | Sequential trees fitted to residuals | Often the strongest tabular performer, handles missing values | More tuning, risk of overfitting in rare-event settings, needs calibration |
| **RUSBoost** | Boosting combined with random under-sampling of the majority class | Designed for imbalance. Used in Bao et al. (2020) | Under-sampling discards data and distorts probabilities |
| **Support vector machines** | Maximum-margin classifier | Used in earlier fraud studies | Scales poorly, probabilities need calibration |
| **Neural networks** | Multi-layer nonlinear models | Flexible, can ingest text and tabular features jointly | Data-hungry, harder to interpret, unstable on small positive classes |
| **Naive Bayes** | Conditional independence of features | Fast text baseline | Independence assumption is unrealistic |
| **Transformer-based text models** | Pretrained language models fine-tuned on filings or call transcripts | Capture context in narrative | Costly, validate against look-ahead bias, results can vary by model version |
| **Unsupervised anomaly detection** (isolation forest, one-class SVM, autoencoders, clustering) | Score departures from typical patterns without labels | Useful where labels are unavailable or for new fraud types | Anomaly does not equal fraud, high false-positive rates |
| **Semi-supervised and positive-unlabeled (PU) learning** | Treat unlabeled data as a mix of clean and undetected cases | Addresses the fact that many "negatives" are undetected frauds | More complex to implement and validate |
| **Graph-based methods** | Model relationships among firms, auditors, executives, and counterparties | Can detect network patterns | Requires relational data |

**Key Points**

- A **regularized logistic regression** on well-designed features is a necessary baseline. If a complex model does not clearly beat it under proper validation, prefer the simpler model.
- Tree ensembles are the usual choice for tabular financial data. [Inference] Their advantage is sensitive to feature design, the label, and the validation scheme.
- Models trained on matched samples and models trained on the full population answer different questions. Use full population data when the goal is prioritization of real audit populations.

### Handling Class Imbalance

| Technique | Description | Caution |
| --- | --- | --- |
| Class weights | Increase the loss weight of positives, for example `class_weight="balanced"` | Shifts predicted probabilities, so recalibrate |
| Random under-sampling | Discard some majority-class observations | Loses information, bias in probabilities |
| Random over-sampling | Duplicate positives | Overfits to repeated observations |
| SMOTE and variants | Synthesize minority examples by interpolation | Interpolating financial ratios may create implausible profiles. Apply only inside training folds |
| Ensemble methods designed for imbalance (RUSBoost, balanced random forest) | Combine resampling and ensembling | Same probability distortion as under-sampling |
| Threshold moving | Train normally, then choose a decision threshold from costs and capacity | Preserves the information in all data |
| Focal loss and cost-sensitive learning | Reweight loss toward hard or costly examples | Needs tuning |

**Practical rule.** Resampling and weighting change the effective base rate, so predicted probabilities no longer match true probabilities. If calibrated probabilities are needed, recalibrate on an untouched validation set using Platt scaling or isotonic regression, or apply the prior-shift correction below.

$$\text{odds}_{true} = \text{odds}_{model} \times \frac{\pi/(1-\pi)}{\pi_s/(1-\pi_s)}$$

where $\pi$ is the true prevalence and $\pi_s$ is the prevalence in the training sample.

### Validation Design

Validation determines whether reported performance is credible. The following design principles apply.

#### Time-Based Splitting

Train on earlier years and test on later years. Random splits mix years, so the model can learn period-specific patterns (accounting standards, market conditions, regulatory regimes) and be scored on the same period.

| Scheme | Description |
| --- | --- |
| Expanding window | Train on years $1..T$, test on year $T+1$, then extend |
| Rolling window | Fixed-length training window that moves forward |
| Gap or embargo | Leave a gap between the end of training and the start of testing |

#### The Label-Lag Problem

Fraud is discovered years after it occurs. When testing on year $T+1$, many true frauds in the training years are still **undetected** and sit in the data as negatives, and the test year's frauds are largely unlabeled at the time of the experiment. Two consequences:

- Using only labels that would have been known at the training date (a **realistic information set**) is stricter than using today's complete labels. Studies that use the full label set for training understate the problem [Inference].
- Use an embargo period of at least the typical detection lag for training labels when simulating real-time deployment. The appropriate length is an empirical question, and published detection lags are often on the order of several years.

#### Firm-Level Leakage

The same firm's consecutive years are highly correlated. If years from the same firm appear in both training and test sets, performance is inflated. For stricter tests, split **by firm** (grouped cross-validation) or combine grouping with time.

#### Hyperparameter Tuning and Nested Validation

Tune hyperparameters with time-aware cross-validation inside the training window only. Hold out the final test periods until the end. Repeated peeking at the test set invalidates it.

### Evaluation Metrics

With very low prevalence, a few metrics are informative.

| Metric | Definition | Use |
| --- | --- | --- |
| **Precision at top-$k$** | Share of true positives among the $k$ highest-scored firms | Matches limited investigation capacity |
| **Recall at top-$k$ (capture rate)** | Share of all true positives found in the top $k$ | How much fraud the budget covers |
| **Lift** | Precision at $k$ divided by overall prevalence | How much better than random |
| **Precision-recall AUC (average precision)** | Area under the PR curve | Better than ROC AUC when positives are rare |
| **ROC AUC** | Area under the ROC curve | Threshold-independent ranking quality, but can look high even with poor precision |
| **NDCG at top-$k$ (normalized discounted cumulative gain)** | Rank-weighted gain, placing more weight on higher ranks | Used in Bao et al. (2020) for ranking quality |
| **Brier score / calibration curve** | Mean squared error of predicted probabilities | Probability reliability |
| **Cost-weighted loss** | $C_{FN}\cdot FN + C_{FP}\cdot FP$ | Decision-relevant, requires cost assumptions |

$$\text{Precision@}k = \frac{TP_k}{k} \qquad \text{Recall@}k = \frac{TP_k}{P} \qquad \text{Lift@}k = \frac{\text{Precision@}k}{P/N}$$

where $P$ is the number of positives and $N$ is the number of observations.

#### Expected-Cost Threshold

Given costs $C_{FN}$ of missing a fraud and $C_{FP}$ of investigating a clean firm, the decision rule that minimizes expected cost flags an observation when its calibrated probability $p$ satisfies:

$$p > \frac{C_{FP}}{C_{FP} + C_{FN}}$$

### Worked Examples

#### Example 1: Precision and Lift on a Rare-Event Screen

**Example**

A model scores 20,000 firm-years in a test period. The test set contains 80 confirmed misstatement firm-years (prevalence 0.4%). Investigators can review the top 400 scores, and 36 of the top 400 are true positives.

$$\text{Precision@}400 = \frac{36}{400} = 0.09$$



$$\text{Recall@}400 = \frac{36}{80} = 0.45$$



$$\text{Lift@}400 = \frac{0.09}{0.004} = 22.5$$

**Output**

| Metric | Value |
| --- | --- |
| Precision at top 400 | 9.0% |
| Recall at top 400 (2% of firms reviewed) | 45% |
| Lift | 22.5x |

**Interpretation.** Reviewing 2% of firm-years captures 45% of the detected cases, 22.5 times better than random selection. Still, 91% of flagged firms are not confirmed misstatements. Some of those may be undetected frauds, but many are false positives. This illustrates why scores are leads and not conclusions.

#### Example 2: Cost-Based Threshold

**Example**

Assume (illustratively) that investigating a flagged firm costs $20,000 ($C_{FP}$) and that missing a material fraud costs an expected $2,000,000 ($C_{FN}$).

$$p^* = \frac{20{,}000}{20{,}000 + 2{,}000{,}000} \approx 0.0099$$

**Output**

Flag any firm whose calibrated fraud probability exceeds about 1.0%. With a base rate near 0.4%, this threshold is only about 2.5 times the base rate, so many firms would be flagged. This shows why cost assumptions and capacity constraints strongly influence thresholds and why calibrated probabilities are needed for this rule.

#### Example 3: Prior-Shift Recalibration

**Example**

A model is trained on a sample where fraud prevalence is 10% ($\pi_s = 0.10$) because of under-sampling. The true prevalence is 0.4% ($\pi = 0.004$). The model outputs a probability of 0.30 for a firm.

$$\text{odds}_{model} = \frac{0.30}{0.70} = 0.4286$$



$$\text{adjustment} = \frac{0.004/0.996}{0.10/0.90} = \frac{0.004016}{0.1111} = 0.03614$$



$$\text{odds}_{true} = 0.4286 \times 0.03614 = 0.01549 \Rightarrow p_{true} = \frac{0.01549}{1.01549} \approx 0.0153$$

**Output**

The model's 30% output corresponds to roughly a 1.5% fraud probability at the true base rate. Relative to the 0.4% base rate, this is about 3.8 times the average risk.

### Python Implementation

```python
import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import make_pipeline
from sklearn.impute import SimpleImputer
from sklearn.metrics import roc_auc_score, average_precision_score, brier_score_loss
from sklearn.calibration import CalibratedClassifierCV

# Optional: gradient boosting. Install lightgbm or xgboost separately; API details vary by version.
try:
    from lightgbm import LGBMClassifier
    HAS_LGBM = True
except ImportError:
    HAS_LGBM = False

def winsorize_by_year(df, cols, lo=0.01, hi=0.99, fit_df=None):
    """Clip each column to year-specific quantiles.
    Quantiles come from fit_df (training data) when provided, to avoid leakage."""
    ref = fit_df if fit_df is not None else df
    out = df.copy()
    q = ref.groupby("fyear")[cols].quantile([lo, hi]).unstack()
    for c in cols:
        lower = out["fyear"].map(q[(c, lo)])
        upper = out["fyear"].map(q[(c, hi)])
        out[c] = out[c].clip(lower, upper)   # years unseen in fit_df produce NaN bounds, so the value is left unchanged
    return out

def industry_year_adjust(df, cols, group=("sic2", "fyear")):
    """Subtract the industry-year median from each feature."""
    out = df.copy()
    med = out.groupby(list(group))[cols].transform("median")
    out[cols] = out[cols] - med
    return out

def temporal_splits(df, first_test_year, last_test_year, label_lag=3):
    """Expanding-window splits with an embargo of label_lag years.
    Training years must end at least label_lag years before the test year,
    to mimic labels that would be known at the time (illustrative; tune to the label source)."""
    for test_year in range(first_test_year, last_test_year + 1):
        train_idx = df.index[df["fyear"] <= test_year - 1 - label_lag]
        test_idx = df.index[df["fyear"] == test_year]
        if len(train_idx) and len(test_idx):
            yield test_year, train_idx, test_idx

def precision_recall_lift_at_k(y_true, scores, k):
    y_true = np.asarray(y_true)
    order = np.argsort(-np.asarray(scores))[:k]
    tp = y_true[order].sum()
    prevalence = y_true.mean()
    prec = tp / k
    rec = tp / y_true.sum() if y_true.sum() else np.nan
    lift = prec / prevalence if prevalence > 0 else np.nan
    return {"precision": prec, "recall": rec, "lift": lift}

def prior_shift(p_model, pi_true, pi_train):
    """Correct predicted probabilities after resampling changed the base rate."""
    odds = p_model / (1 - p_model)
    adj = (pi_true / (1 - pi_true)) / (pi_train / (1 - pi_train))
    odds_true = odds * adj
    return odds_true / (1 + odds_true)

def build_models(pos_rate):
    models = {
        "logit_l2": make_pipeline(
            SimpleImputer(strategy="median"),
            StandardScaler(),
            LogisticRegression(C=0.5, max_iter=2000, class_weight="balanced")),
        "rf": make_pipeline(
            SimpleImputer(strategy="median"),
            RandomForestClassifier(n_estimators=500, min_samples_leaf=20,
                                   class_weight="balanced_subsample",
                                   n_jobs=-1, random_state=0)),
    }
    if HAS_LGBM:
        models["lgbm"] = LGBMClassifier(
            n_estimators=400, learning_rate=0.03, num_leaves=15,
            min_child_samples=50, subsample=0.8, colsample_bytree=0.8,
            scale_pos_weight=(1 - pos_rate) / max(pos_rate, 1e-6) ** 0.5,  # damped weight; tune
            random_state=0, verbose=-1)
    return models

def run_backtest(df, feature_cols, label_col="fraud", first_test_year=2005,
                 last_test_year=2015, label_lag=3, top_k_frac=0.01):
    """Expanding-window backtest with an embargo. Returns one row per (year, model)."""
    rows = []
    for test_year, tr, te in temporal_splits(df, first_test_year, last_test_year, label_lag):
        train_raw, test_raw = df.loc[tr], df.loc[te]
        train = winsorize_by_year(train_raw, feature_cols)
        test = winsorize_by_year(test_raw, feature_cols, fit_df=train_raw)
        train = industry_year_adjust(train, feature_cols)
        test = industry_year_adjust(test, feature_cols)
        X_tr, y_tr = train[feature_cols], train[label_col]
        X_te, y_te = test[feature_cols], test[label_col]
        if y_tr.sum() < 10 or y_te.sum() < 1:
            continue
        pos_rate = y_tr.mean()
        k = max(int(len(test) * top_k_frac), 1)
        for name, model in build_models(pos_rate).items():
            model.fit(X_tr, y_tr)
            s = model.predict_proba(X_te)[:, 1]
            rows.append({"year": test_year, "model": name,
                         "auc": roc_auc_score(y_te, s),
                         "avg_precision": average_precision_score(y_te, s),
                         **precision_recall_lift_at_k(y_te, s, k)})
    return pd.DataFrame(rows)
```

**Usage Notes**

- `df` needs `fyear`, `sic2`, a binary `fraud` label, and numeric feature columns. Feature columns are assumed to be already scaled by lagged assets, with industry-year medians removed inside the function.
- The industry-year median in `industry_year_adjust` uses same-period data only and not labels, so it does not leak the target. Winsorization cutoffs for the test set come from training data.
- The embargo (`label_lag`) is illustrative. Choose it from observed detection lags in the label source.
- Class weights change predicted probabilities. Apply `prior_shift` or recalibrate on a clean validation set when calibrated probabilities are needed.
- The LightGBM `scale_pos_weight` setting is a heuristic and should be tuned. Library parameters and defaults may differ across versions.
- Verify the pipeline on a small synthetic dataset where the answer is known, check that results are stable across random seeds, and confirm no label or restated data leaks into features.

#### Explainability with SHAP

```python
# Requires: pip install shap  (API details may vary by version)
import shap

def explain_top_flags(model, X_test, top_n=20):
    """Return SHAP attributions for the highest-risk firm-years from a fitted tree model."""
    explainer = shap.TreeExplainer(model)
    shap_values = explainer.shap_values(X_test)
    if isinstance(shap_values, list):        # some versions return one array per class
        shap_values = shap_values[1]
    scores = model.predict_proba(X_test)[:, 1]
    top_idx = np.argsort(-scores)[:top_n]
    return pd.DataFrame(shap_values[top_idx], columns=X_test.columns,
                        index=X_test.index[top_idx])
```

SHAP values attribute a prediction to features relative to a baseline expectation. They describe how the model uses features and do not demonstrate that a feature caused the misstatement. Correlated features share credit unpredictably, so confirm important findings with account-level evidence.

### Model Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img" aria-label="Machine learning fraud prediction pipeline (svg_diagram)">
<title>Machine Learning Fraud Prediction Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="700" height="300" fill="#ffffff" />
<text x="350" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Machine Learning Fraud Prediction Pipeline (svg_diagram)</text>
<rect x="15" y="70" width="120" height="90" fill="#dbe9f6" stroke="#555555" />
<text x="75" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">1. Data and labels</text>
<text x="75" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Financials, text,</text>
<text x="75" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">AAER / restatement</text>
<text x="75" y="148" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">labels</text>
<rect x="150" y="70" width="120" height="90" fill="#e8e0f3" stroke="#555555" />
<text x="210" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">2. Features</text>
<text x="210" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Scale, winsorize,</text>
<text x="210" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">industry-adjust</text>
<rect x="285" y="70" width="120" height="90" fill="#fff2cc" stroke="#555555" />
<text x="345" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">3. Train</text>
<text x="345" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Logit baseline,</text>
<text x="345" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">ensembles, imbalance</text>
<text x="345" y="148" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">handling</text>
<rect x="420" y="70" width="120" height="90" fill="#fde7b0" stroke="#555555" />
<text x="480" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">4. Validate</text>
<text x="480" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Time-based splits,</text>
<text x="480" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">embargo, top-k metrics</text>
<rect x="555" y="70" width="130" height="90" fill="#f6c6c0" stroke="#555555" />
<text x="620" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">5. Deploy</text>
<text x="620" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Rank, explain,</text>
<text x="620" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">investigate, monitor</text>
<line x1="135" y1="115" x2="148" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="270" y1="115" x2="283" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="405" y1="115" x2="418" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="540" y1="115" x2="553" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow3)" />
<path d="M620,160 L620,215 L75,215 L75,162" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrow3)" />
<text x="350" y="240" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Feedback loop: investigation outcomes become new labels; retrain and monitor drift</text>
<text x="350" y="275" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Scores prioritize review and do not prove intent</text>
</svg>

```mermaid
flowchart TD
    A["Define target: AAER, restatement, or composite label"] --> B["Assemble as-first-reported financials, text, audit and governance data"]
    B --> C["Engineer features: scale, winsorize, industry-year adjust"]
    C --> D["Split by time with embargo and firm grouping"]
    D --> E["Train baseline logit and tree ensembles"]
    E --> F["Handle imbalance: weights, resampling, or threshold moving"]
    F --> G["Calibrate probabilities on untouched validation data"]
    G --> H["Evaluate: precision at top-k, lift, PR-AUC, ROC AUC, Brier"]
    H --> I{"Beats baseline under strict validation?"}
    I -->|"No"| J["Prefer simpler model or revisit features and labels"]
    I -->|"Yes"| K["Explain flagged firms with SHAP and peer comparisons"]
    J --> K
    K --> L["Corroborate with accrual, cash flow, text, and event signals"]
    L --> M["Targeted account-level procedures"]
    M --> N["Feed outcomes back as labels and monitor drift"]
```

### Literature Landscape

The following studies are commonly cited. Descriptions are summaries, so verify details in the original papers.

| Study | Contribution |
| --- | --- |
| Beneish (1999, *Financial Analysts Journal*) | Probit model of earnings manipulation using eight indices |
| Dechow, Ge, Larson and Sloan (2011, *Contemporary Accounting Research*) | Logit models of AAER misstatements and the F-Score |
| Perols (2011, *Auditing: A Journal of Practice & Theory*) | Compared classification algorithms on fraud data, noted the importance of handling imbalance and costs |
| Cecchini, Aytug, Koehler and Pathak (2010, *Decision Support Systems*) | SVM with financial kernels for management fraud detection |
| Larcker and Zakolyukina (2012, *Journal of Accounting Research*) | Linguistic models from conference calls for predicting restatements |
| Purda and Skillicorn (2015, *Contemporary Accounting Research*) | Text-based classification of filings combined with financial variables |
| Bao, Ke, Li, Yu and Zhang (2020, *Journal of Accounting Research*) | Ensemble learning (RUSBoost) on raw financial data items, evaluated with out-of-sample time splits and NDCG at top 1% |
| Brown, Crowley and Elliott (2020, *Journal of Accounting Research*) | Topic modeling of 10-K text to detect misreporting |
| Bertomeu, Cheynel, Floyd and Pan (2021, *Review of Accounting Studies*) | Added audit, market, and text features to ML models and discussed the limits and measurement of misreporting |

### Interpretation and Operational Use

#### From Scores to Action

1. **Rank and triage.** Use the score to prioritize audit or investigation resources within a population (an audit portfolio, a loan book, or an investment universe).
2. **Explain.** Identify which features drive each flagged firm's score, and compare those features with peers.
3. **Corroborate.** Cross-check with the Beneish M-Score, Dechow F-Score, discretionary accruals, cash flow divergence, textual red flags, and auditor, late-filing, and restatement events.
4. **Investigate the accounts.** Convert the driving features into account-level procedures: for example, receivables growth leads to cut-off tests, confirmations, and subsequent collections; inventory growth leads to count observation and net realizable value review.
5. **Document.** Record the data vintage, features, model version, thresholds, and reasoning so the process is reproducible and defensible.

#### Monitoring and Governance

| Practice | Purpose |
| --- | --- |
| Track score distributions and feature drift by period | Detect distribution shift |
| Re-estimate on a schedule and after rule changes | Adapt to new standards and enforcement patterns |
| Maintain a challenger model | Compare a simpler or alternative model against production |
| Keep a human-labeled review sample | Estimate real precision and recall |
| Model risk management and validation | Independent review, documentation, and limits on use |
| Fairness and bias checks | Check for systematic over-flagging of certain industries, sizes, or geographies, since predictors such as size and industry can create persistent flags |

### Limitations and Pitfalls

#### Label and Sample Issues

- **Detected-fraud bias.** Models learn to predict *detected* and *prosecuted* misstatement, a non-random subset of fraud.
- **Contaminated negatives.** Undetected frauds are labeled as clean, which depresses measured precision and can mislead training. PU learning and sensitivity analyses help.
- **Label heterogeneity.** AAER, restatement, and class action labels capture different phenomena, and results do not transfer automatically across them.
- **Small positive class.** Few hundred to few thousand positives limit model complexity and make performance estimates noisy. Report confidence intervals or bootstrap variability where possible.

#### Modeling and Validation Issues

- **Look-ahead and leakage.** Restated data, future labels, and firm-level overlap between training and test sets inflate results.
- **Overfitting and multiple testing.** Many models, features, and specifications searched on the same test data produce optimistic estimates.
- **Calibration drift.** Imbalance handling distorts probabilities, and base rates change over time.
- **Non-stationarity.** Relationships estimated on older periods can degrade as standards, enforcement, and fraud methods change.
- **Adversarial adaptation.** Once a detection approach is known, perpetrators may alter behavior [Inference]. Features that are costly to manipulate (cash flow, third-party-verified data) are more robust than easily managed ones.
- **Black-box risk.** Complex models without adequate explanation can be hard to defend to auditors, regulators, and courts.
- **Portability.** Models trained on U.S. data may not transfer to other accounting regimes, legal systems, or enforcement environments.

#### Interpretive and Ethical Issues

- A high score is a risk indicator and not evidence of intent. Avoid public or personal accusations on the basis of a model score alone.
- Respect data licensing terms for commercial datasets and transcripts.
- Document limitations when reporting results to clients, boards, or regulators.

### Practical Checklist

| Question | What to Verify |
| --- | --- |
| What exactly is the label? | Source, definition, years assigned, detection lag |
| Is the prediction realistic? | Features available at decision time, as-first-reported data |
| Is the validation honest? | Time-based split, embargo, firm grouping, untouched test set |
| Does the model beat a regularized logit baseline? | Same features and same validation design |
| Are the metrics appropriate for rare events? | Precision at top-$k$, lift, PR-AUC, calibration, not accuracy |
| Are probabilities calibrated? | Prior-shift correction or recalibration after resampling |
| Can the flags be explained? | SHAP or partial dependence, peer comparisons, driving accounts |
| Is the result robust? | Alternative labels, feature sets, periods, and random seeds |
| Is performance stable over time? | Year-by-year metrics and drift monitoring |
| Is the human process in place? | Investigation protocol, documentation, escalation rules |

**Conclusion**

Machine learning extends fraud screening from a handful of hand-built ratios to rich, nonlinear models that can combine financial statement data, accrual measures, audit and governance variables, event signals, and narrative text. Gains over classical logit and probit screens are reported in the literature but depend heavily on label definition, feature construction, and above all on strict out-of-sample, time-aware validation that respects detection lags and avoids leakage. Because misstatement is rare, imperfectly labeled, and adaptive, ML outputs are best used as calibrated rankings that direct limited investigative effort, supported by explanation, peer benchmarking, and corroboration from accrual, cash flow, textual, and event-based signals, and they remain probabilistic indicators of risk and not proof of intent.

**Related Topics**

- Beneish M-Score and Dechow F-Score as baseline benchmarks
- AAER, restatement, and enforcement datasets as fraud labels
- Rare-event learning: RUSBoost, SMOTE, cost-sensitive learning, and PU learning
- Probability calibration (Platt scaling, isotonic regression) and prior-shift correction
- Explainable AI for audit: SHAP, partial dependence, and counterfactual explanations
- Unsupervised and semi-supervised anomaly detection for journal entries and financial statements
- Text and transformer models for filings and earnings calls
- Time-aware validation, embargoes, and look-ahead bias in accounting research
- Model risk management, governance, and drift monitoring
- Network and graph analytics for related-party and collusion detection
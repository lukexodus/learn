## Stacking and Model Blending

### Overview

Stacking (stacked generalization) and blending are ensemble techniques that combine predictions from multiple heterogeneous base models using a second-stage "meta-learner," rather than relying on simple averaging or voting. Unlike bagging and boosting, which typically combine many instances of the same base learner type, stacking is designed to exploit complementary strengths across structurally different models (e.g., a gradient boosted tree, a neural network, and a support vector machine), learning how to optimally weight or combine their outputs rather than assuming equal or heuristic weighting.

### Stacking (Stacked Generalization)

#### Core Mechanism

Stacking trains a set of diverse base learners (level-0 models) on the training data, then trains a separate meta-learner (level-1 model) whose inputs are the *predictions* of the base learners rather than the original features. The meta-learner learns how to optimally combine base-model outputs, potentially capturing which base models are more reliable in which regions of the input space.

$$\hat{y} = g\big(f_1(x), f_2(x), \ldots, f_K(x)\big)$$

where $f_1, \ldots, f_K$ are the base learners and $g$ is the meta-learner.

**Key Points**

- Base learners should be **diverse** in their inductive biases (e.g., tree-based, kernel-based, linear, neural) so that their errors are uncorrelated; stacking a set of near-identical models provides little benefit over a single model.
- The meta-learner is typically kept simple (logistic/linear regression, shallow tree, or small neural network) to avoid overfitting on the relatively low-dimensional space of base-model predictions.
- **Cross-validated (out-of-fold) predictions** are required to generate the meta-learner's training data — using in-sample predictions from base learners trained on the full training set would leak information and cause the meta-learner to overfit to each base learner's memorization of the training data rather than its genuine generalization behavior.

#### Out-of-Fold Prediction Procedure

To avoid data leakage, base-learner predictions used to train the meta-learner must come from data each base learner did not see during its own training:

1. Split training data into $K$ folds.
2. For each fold $k$, train each base learner on the other $K-1$ folds and predict on fold $k$ (out-of-fold prediction).
3. Assemble out-of-fold predictions from all $K$ folds into a new feature matrix — one column per base learner.
4. Train the meta-learner on this out-of-fold prediction matrix against the true labels.
5. Retrain each base learner on the *full* training set for use at inference time; the meta-learner combines their outputs on new data.

This procedure is essential: without it, base learners that overfit the training data (e.g., a deep unpruned tree) would appear artificially strong to the meta-learner during training, causing the meta-learner to over-rely on them at inference time when their true generalization performance is weaker.

### Blending

#### Core Mechanism

Blending is a simplified variant of stacking that uses a single fixed holdout set instead of full $K$-fold cross-validation to generate meta-learner training data.

1. Split training data into a training subset and a holdout ("blend") subset.
2. Train base learners on the training subset only.
3. Generate base-learner predictions on the holdout subset.
4. Train the meta-learner on the holdout subset's predictions.
5. Retrain base learners on the full training set (training + holdout) for inference, or leave as-is, depending on implementation.

**Key Points**

- Simpler and faster to implement than stacking, since it avoids the $K$-fold training loop for each base learner.
- Uses less data to train the meta-learner (only the holdout portion) compared to stacking's use of the full training set via cross-validation, which can make blending's meta-learner training less stable on smaller PdM datasets.
- More prone to overfitting the meta-learner to the specific holdout split, since it lacks the averaging effect of cross-validation folds.

### Stacking vs. Blending vs. Simple Averaging

| Aspect | Simple Averaging | Blending | Stacking |
| --- | --- | --- | --- |
| Combination weights | Fixed/equal (or manually tuned) | Learned via meta-learner | Learned via meta-learner |
| Meta-learner training data | N/A | Single holdout set | Full data via out-of-fold predictions |
| Computational cost | Low | Medium | High (K-fold training per base learner) |
| Data efficiency | N/A | Lower (holdout unused by base learners) | Higher (all data used for both stages) |
| Risk of meta-learner overfitting | N/A | Higher | Lower (with adequate K) |

### Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 380" font-family="Arial, sans-serif">
<text x="440" y="25" font-size="16" font-weight="bold" text-anchor="middle">Stacking Ensemble Architecture (svg_diagram)</text>
<rect x="30" y="60" width="160" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="110" y="90" font-size="12" text-anchor="middle">Training Data (K folds)</text>
<line x1="190" y1="85" x2="240" y2="55" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="190" y1="85" x2="240" y2="85" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="190" y1="85" x2="240" y2="115" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="240" y="30" width="150" height="45" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="315" y="57" font-size="11" text-anchor="middle">Base Learner 1 (e.g., XGBoost)</text>
<rect x="240" y="85" width="150" height="45" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="315" y="112" font-size="11" text-anchor="middle">Base Learner 2 (e.g., SVM)</text>
<rect x="240" y="140" width="150" height="45" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="315" y="167" font-size="11" text-anchor="middle">Base Learner 3 (e.g., MLP)</text>
<line x1="390" y1="52" x2="450" y2="100" stroke="#166534" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="390" y1="107" x2="450" y2="107" stroke="#166534" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="390" y1="162" x2="450" y2="115" stroke="#166534" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="450" y="80" width="220" height="60" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="560" y="105" font-size="11" text-anchor="middle">Out-of-Fold Prediction Matrix</text>
<text x="560" y="122" font-size="10" text-anchor="middle">[pred_1, pred_2, pred_3]</text>
<line x1="670" y1="110" x2="720" y2="110" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="720" y="80" width="130" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="785" y="105" font-size="11" text-anchor="middle">Meta-Learner</text>
<text x="785" y="122" font-size="10" text-anchor="middle">(Logistic/Linear)</text>
<line x1="785" y1="140" x2="785" y2="230" stroke="#1e3a8a" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="680" y="230" width="210" height="50" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="785" y="260" font-size="11" text-anchor="middle">Final Ensemble Prediction</text>
</svg>

### Application in Predictive Maintenance

- **Combining complementary model families**: A common PdM stacking configuration pairs a gradient boosted tree (strong on engineered tabular features), a recurrent/sequence model such as LSTM (strong on raw time-series patterns), and a simpler linear/statistical baseline, allowing the meta-learner to weight each according to which best captures a given degradation regime.
- **Multi-sensor fusion**: Stacking can combine models trained on different sensor modalities (vibration, temperature, acoustic emission) as separate base learners, with the meta-learner learning how to fuse modality-specific predictions rather than requiring a single model to jointly process all raw signals.
- **RUL regression ensembling**: Base learners predicting RUL via different approaches (physics-based degradation model, gradient boosted regressor on health indicators, deep sequence model) can be stacked with a meta-regressor, often improving robustness over any single approach, particularly when different base models fail in different operating regimes.
- **Fault classification with heterogeneous features**: When some fault indicators are naturally tabular (operating parameters, maintenance logs) and others are sequential (raw sensor streams), stacking allows each base learner to specialize in its natural input representation rather than forcing all information into one architecture.

### Mermaid: Out-of-Fold Prediction Generation

```mermaid
flowchart TD
    A[Full Training Set] --> B[Split into K folds]
    B --> C[Fold 1 held out]
    B --> D[Fold 2 held out]
    B --> E[Fold K held out]
    C --> F[Train on folds 2..K]
    D --> G[Train on folds 1,3..K]
    E --> H[Train on folds 1..K-1]
    F --> I[Predict on Fold 1]
    G --> J[Predict on Fold 2]
    H --> K[Predict on Fold K]
    I --> L[Assemble Out-of-Fold Prediction Matrix]
    J --> L
    K --> L
    L --> M[Train Meta-Learner]
```

### Example

```python
from sklearn.ensemble import StackingClassifier, RandomForestClassifier
from sklearn.svm import SVC
from sklearn.linear_model import LogisticRegression
from sklearn.neural_network import MLPClassifier
from sklearn.model_selection import cross_val_score, StratifiedKFold

# X: multi-sensor extracted features, y: fault class labels
base_learners = [
    ("rf", RandomForestClassifier(n_estimators=200, random_state=42)),
    ("svm", SVC(probability=True, kernel="rbf", random_state=42)),
    ("mlp", MLPClassifier(hidden_layer_sizes=(64, 32), max_iter=500, random_state=42)),
]

meta_learner = LogisticRegression(max_iter=1000)

stacking_model = StackingClassifier(
    estimators=base_learners,
    final_estimator=meta_learner,
    cv=StratifiedKFold(n_splits=5, shuffle=True, random_state=42),  # out-of-fold generation
    n_jobs=-1,
)

scores = cross_val_score(stacking_model, X, y, cv=5, scoring="f1_macro")
print(f"Stacked ensemble F1 (macro): {scores.mean():.4f} ± {scores.std():.4f}")
```

`StackingClassifier`'s `cv` parameter automatically implements the out-of-fold prediction procedure internally, avoiding the manual leakage risk of naively predicting on in-sample data.

### Common Pitfalls

- Generating meta-learner training data from in-sample (non-out-of-fold) base-learner predictions, causing the meta-learner to over-trust base learners that overfit the training set rather than those that generalize best.
- Using an overly complex meta-learner (e.g., a deep neural network) on a small number of base-model prediction columns, which risks overfitting the second stage rather than genuinely learning complementary combination weights.
- Stacking base learners that are not sufficiently diverse (e.g., several gradient boosted tree variants with similar hyperparameters), which yields marginal improvement over a single well-tuned model while adding substantial complexity and inference latency.
- Neglecting inference-time latency and maintenance overhead: a stacked ensemble requires all base learners to be deployed, versioned, and monitored simultaneously, which is a meaningfully higher operational burden in production PdM systems than a single model [Inference — actual overhead depends on deployment infrastructure and base-learner count].

**Related Topics**

- Bagging and Boosting Techniques
- Cross-Validation Strategies for Time-Series Sensor Data
- Multi-Sensor Data Fusion Architectures
- Model Interpretability for Ensemble Systems (SHAP, LIME)
- Deployment and Monitoring of Ensemble Models in Production PdM Systems
## Bagging and Boosting Techniques


### Overview

Bagging and boosting are the two foundational ensemble learning paradigms used to combine multiple weak or base learners into a stronger predictive model. Both are widely applied in predictive maintenance (PdM) for tasks such as fault classification, anomaly detection, and Remaining Useful Life (RUL) regression, but they differ fundamentally in how base learners are trained and combined. Bagging trains learners independently and in parallel to reduce variance; boosting trains learners sequentially, each correcting the errors of its predecessors, to reduce bias.

### Bagging (Bootstrap Aggregating)

#### Core Mechanism

Bagging trains multiple instances of the same base learner (commonly decision trees) on different bootstrap samples of the training data—random samples drawn with replacement, each the same size as the original dataset. Because each bootstrap sample omits roughly 36.8% of the original observations on average, each base learner sees a slightly different view of the data, and their predictions are aggregated (averaging for regression, majority voting for classification) to reduce variance.

$$\hat{y}(x) = \frac{1}{M}\sum_{m=1}^{M} f_m(x)$$

where $f_m$ is the $m$-th base learner trained on bootstrap sample $m$, and $M$ is the number of learners in the ensemble.

**Key Points**

- Reduces **variance** without substantially increasing bias, because averaging predictions from base learners trained on different resamples cancels out learner-specific noise, provided the base learners are unstable/high-variance (e.g., unpruned decision trees).
- Base learners are trained **independently and in parallel**, making bagging naturally parallelizable and computationally efficient to train relative to boosting.
- **Out-of-bag (OOB) error**: Since each bootstrap sample excludes roughly a third of the training data, those excluded ("out-of-bag") samples can be used as an internal validation set for each learner, providing an unbiased performance estimate without a separate holdout set.
- Bagging does not typically help—and can even slightly hurt—performance for already low-variance, high-bias base learners such as linear regression.

#### Random Forest as an Extension

Random Forest extends bagging by adding a second source of randomness: at each split in each tree, only a random subset of features (typically $\sqrt{p}$ for classification or $p/3$ for regression, where $p$ is the total feature count) is considered as split candidates. This decorrelates the trees further, since without feature subsampling, trees trained on similar bootstrap samples with a small number of dominant sensor features would tend to make highly correlated splits, weakening the variance-reduction benefit of averaging.

In predictive maintenance, Random Forest is commonly applied to fault classification from extracted vibration/sensor features (e.g., statistical time-domain and frequency-domain features from bearing vibration signals), and to feature importance ranking for identifying which sensor channels or engineered features are most predictive of failure.

### Boosting

#### Core Mechanism

Boosting trains base learners (typically shallow decision trees, called "weak learners" or "stumps") sequentially, where each new learner focuses on the residual errors—or reweighted misclassified samples—of the ensemble built so far. Unlike bagging, boosting explicitly reduces bias by iteratively refining the model's fit to hard-to-predict cases.

**AdaBoost (Adaptive Boosting)**: Reweights training samples after each round—increasing weights on misclassified samples and decreasing weights on correctly classified ones—so subsequent weak learners focus more on the previously hard cases. Final prediction is a weighted vote of all weak learners, weighted by each learner's individual accuracy.

$$F(x) = \sum_{m=1}^{M} \alpha_m f_m(x), \quad \alpha_m = \frac{1}{2}\ln\left(\frac{1 - \epsilon_m}{\epsilon_m}\right)$$

where $\epsilon_m$ is the weighted error rate of the $m$-th weak learner.

**Gradient Boosting**: Generalizes boosting as gradient descent in function space. Each new learner is trained to predict the negative gradient (residual, for squared-error loss) of the loss function with respect to the current ensemble's predictions, and is added to the ensemble with a shrinkage/learning rate $\eta$ to control overfitting.

$$F_m(x) = F_{m-1}(x) + \eta \cdot h_m(x)$$

where $h_m$ is fit to approximate $-\frac{\partial L(y, F_{m-1}(x))}{\partial F_{m-1}(x)}$.

**Key Points**

- Reduces **bias** by sequentially targeting the ensemble's current errors, at the cost of increased variance and higher risk of overfitting if the number of boosting rounds or learning rate is not controlled.
- Base learners are trained **sequentially**, making boosting inherently less parallelizable than bagging (though modern implementations parallelize within-tree operations like split-finding).
- More sensitive to noisy labels/outliers than bagging, since boosting increasingly focuses weight on hard-to-fit samples, which may simply be noise rather than genuine signal.
- Requires careful regularization (learning rate, tree depth, number of estimators, early stopping on a validation set) to avoid overfitting, unlike bagging which is comparatively robust to the number of base learners.

#### Modern Gradient Boosting Implementations

- **XGBoost**: Adds L1/L2 regularization on leaf weights, a second-order (Newton) approximation of the loss function for faster and more accurate splits, and built-in handling of missing values—widely used as a strong tabular-data baseline in PdM feature-based classification and RUL regression tasks.
- **LightGBM**: Uses histogram-based split-finding and leaf-wise (rather than level-wise) tree growth for substantially faster training on large datasets, along with Gradient-based One-Side Sampling (GOSS) and Exclusive Feature Bundling (EFB) to reduce computation on high-dimensional sparse sensor feature sets.
- **CatBoost**: Specializes in handling categorical features natively (relevant for PdM metadata such as machine type, operating mode, or maintenance history categories) using ordered target statistics to reduce target leakage, and applies symmetric tree structures for faster inference.

### Comparison Table

| Aspect | Bagging | Boosting |
| --- | --- | --- |
| Training scheme | Parallel, independent | Sequential, dependent |
| Primary effect | Reduces variance | Reduces bias |
| Base learner strength | Strong/unstable learners (deep trees) | Weak learners (shallow trees/stumps) |
| Overfitting risk | Low, robust to more estimators | Higher, requires regularization |
| Sensitivity to noise/outliers | Lower | Higher |
| Parallelizability | High | Lower (sequential dependency) |
| Representative algorithms | Random Forest, Bagged Trees | AdaBoost, Gradient Boosting, XGBoost, LightGBM, CatBoost |

### Application in Predictive Maintenance

- **Fault classification**: Random Forest and XGBoost are standard baselines for classifying fault types (e.g., bearing inner-race vs. outer-race vs. ball defect) from extracted vibration or acoustic features, often outperforming single decision trees while remaining more interpretable than deep learning approaches.
- **RUL regression**: Gradient boosted trees (XGBoost, LightGBM) are frequently used as strong tabular baselines against which deep sequence models (LSTM, Transformer-based) are benchmarked on datasets like C-MAPSS, particularly when engineered health-indicator features rather than raw sequences are available.
- **Imbalanced fault data**: Boosting's sequential focus on misclassified samples can help with the class imbalance common in PdM (failures are rare events relative to normal operation), though this must be paired with techniques like class weighting or SMOTE, since boosting alone can also overfit to noisy minority-class samples.
- **Feature importance for sensor selection**: Both Random Forest and gradient boosting models provide feature importance scores (split-count-based, gain-based, or permutation-based), commonly used to identify which sensor channels or engineered statistical features are most diagnostic of degradation, informing sensor placement and data acquisition design.

### Mermaid: Bagging vs. Boosting Training Flow

```mermaid
flowchart TD
    subgraph Bagging
    A1[Training Data] --> B1[Bootstrap Sample 1]
    A1 --> B2[Bootstrap Sample 2]
    A1 --> B3[Bootstrap Sample M]
    B1 --> C1[Learner 1]
    B2 --> C2[Learner 2]
    B3 --> C3[Learner M]
    C1 --> D1[Average / Majority Vote]
    C2 --> D1
    C3 --> D1
    end

    subgraph Boosting
    A2[Training Data] --> E1[Learner 1]
    E1 --> F1[Compute Residuals / Reweight]
    F1 --> E2[Learner 2]
    E2 --> F2[Compute Residuals / Reweight]
    F2 --> E3[Learner M]
    E1 --> G1[Weighted Sum]
    E2 --> G1
    E3 --> G1
    end
```

### Example

```python
from sklearn.ensemble import RandomForestClassifier, GradientBoostingClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score

# X: extracted vibration features (RMS, kurtosis, spectral energy, etc.)
# y: fault class labels (0 = healthy, 1 = inner race, 2 = outer race, 3 = ball defect)
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

bagging_model = RandomForestClassifier(
    n_estimators=200,
    max_features="sqrt",
    oob_score=True,
    random_state=42
)
bagging_model.fit(X_train, y_train)
print("OOB accuracy:", bagging_model.oob_score_)

boosting_model = GradientBoostingClassifier(
    n_estimators=200,
    learning_rate=0.05,
    max_depth=3,
    subsample=0.8,
    random_state=42
)
boosting_model.fit(X_train, y_train)

for name, model in [("Random Forest", bagging_model), ("Gradient Boosting", boosting_model)]:
    preds = model.predict(X_test)
    print(f"{name} test accuracy: {accuracy_score(y_test, preds):.4f}")
```

### Common Pitfalls

- Applying bagging to already stable, low-variance base learners (e.g., linear models)—the variance reduction bagging provides has little to work with, and the added computational cost yields minimal benefit.
- Using too high a learning rate or too many boosting rounds without early stopping on a validation set, leading to overfitting on noisy PdM sensor data.
- Treating Random Forest feature importances as causally meaningful for root-cause analysis without corroboration—split-count/gain-based importances can be biased toward high-cardinality or highly correlated features [Inference — permutation importance or SHAP values are generally more reliable, though still correlational rather than causal].
- Ignoring class imbalance when boosting on rare-failure PdM datasets, since sequential residual-focusing can overfit to a small number of noisy minority-class points if not paired with appropriate class weighting or resampling.

**Related Topics**

- Random Forest for Fault Classification
- XGBoost/LightGBM/CatBoost Hyperparameter Tuning
- Handling Class Imbalance in Fault Detection
- Stacking and Model Blending
- Feature Importance and SHAP Interpretability for PdM Models
- Cross-Validation Strategies for Time-Series Sensor Data
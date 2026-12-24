## Ensemble Methods and Boosting


### Overview

Ensemble methods combine predictions from multiple individual models to produce a single, typically more accurate and more robust prediction than any constituent model alone. The core insight is that a well-chosen combination of diverse, imperfect models can systematically outperform even the best individual model, because different models' errors tend not to be perfectly correlated — averaging or combining them cancels out some of each model's individual mistakes. Ensemble methods fall into two broad families with different mechanisms: **bagging**, which reduces variance by averaging independently-trained models, and **boosting**, which reduces bias by sequentially training models to correct their predecessors' errors. Both are widely used in robotics for tabular sensor-data regression/classification, and gradient-boosted trees in particular are a common choice for structured sensor calibration and fault-detection tasks.

### Why Ensembles Work: The Bias-Variance Connection

```mermaid
flowchart LR
    A[Bagging] -->|Reduces| B["Variance
    (averages independent
    high-variance models)"]
    C[Boosting] -->|Reduces| D["Bias
    (sequentially corrects
    residual errors)"]
    B --> E[Lower total
    expected error]
    D --> E
```

**Key Points**

- Bagging and boosting target different terms of the bias-variance decomposition: bagging is most effective when combining models that individually have low bias but high variance (e.g., deep, unpruned decision trees); boosting is most effective when combining models that individually have high bias but low variance (e.g., very shallow "weak learner" trees)
- This distinction explains why bagging typically uses fully-grown, largely unconstrained base learners while boosting typically uses deliberately weak, shallow base learners — each family's base-learner choice is matched to the error type it is designed to address

### Bagging (Bootstrap Aggregating)

Bagging trains multiple instances of the same model type independently, each on a different **bootstrap sample** (a random sample of the training set drawn with replacement, same size as the original), then averages (regression) or majority-votes (classification) their predictions.

```mermaid
flowchart TD
    A["Original training set
    (n examples)"] --> B["Bootstrap sample 1
    (n examples, with replacement)"]
    A --> C["Bootstrap sample 2"]
    A --> D["Bootstrap sample 3
    ... (B total samples)"]
    B --> E["Train model 1"]
    C --> F["Train model 2"]
    D --> G["Train model B"]
    E --> H["Average / majority vote
    across all B models"]
    F --> H
    G --> H
```

**Mathematical intuition:** For $B$ independently trained models each with variance $\sigma^2$, the variance of their average is:

$$\text{Var}\left(\frac{1}{B}\sum_{b=1}^{B} \hat{f}_b(x)\right) = \frac{\sigma^2}{B}$$

*if the models were fully independent* — in practice, bootstrap samples overlap substantially (each bootstrap sample contains roughly 63.2% of unique original data points), so the models are correlated rather than independent, and the true variance reduction is more modest than this idealized formula, though still substantial.

**Key Points**

- Because bagging averages many high-variance, low-bias models, the ensemble's bias is approximately equal to any individual model's bias (averaging doesn't reduce bias), while variance is substantially reduced — this is precisely why bagging works best with base learners like deep decision trees, which individually have low bias (can fit complex relationships) but high variance (sensitive to the specific training sample)
- **Out-of-bag (OOB) evaluation:** since each bootstrap sample excludes roughly 37% of the original training data on average, each training point can be evaluated using only the subset of ensemble models that did not include it in their bootstrap sample — this provides a built-in validation estimate without requiring a separate held-out set, a distinctive practical advantage of bagging-based methods

### Random Forests

Random forests extend bagging specifically for decision trees, adding an additional source of randomness: at each split during tree construction, only a random subset of features (rather than all available features) is considered as candidates for the split.

```python
import numpy as np

class SimpleRandomForest:
    def __init__(self, n_trees=100, max_features='sqrt', max_depth=None):
        self.n_trees = n_trees
        self.max_features = max_features
        self.max_depth = max_depth
        self.trees = []

    def fit(self, X, y):
        n, d = X.shape
        n_feat = int(np.sqrt(d)) if self.max_features == 'sqrt' else d
        rng = np.random.default_rng(0)

        for _ in range(self.n_trees):
            boot_idx = rng.choice(n, n, replace=True)
            X_boot, y_boot = X[boot_idx], y[boot_idx]
            feat_idx = rng.choice(d, n_feat, replace=False)
            # tree.fit(X_boot[:, feat_idx], y_boot)  # delegated to a tree implementation
            self.trees.append((feat_idx, "trained_tree_placeholder"))

    def predict(self, X):
        # Average predictions across all trees (regression) or majority vote (classification)
        pass
```

**Key Points**

- The random feature-subset restriction at each split **decorrelates** the individual trees beyond what bootstrap sampling alone achieves — without it, if one feature is strongly predictive, most bootstrap-trained trees would tend to split on that same feature near the root, making the trees highly correlated with each other and limiting the variance-reduction benefit of averaging
- A common default for $n_{feat}$ (features considered per split) is $\sqrt{d}$ for classification and $d/3$ for regression, though this remains a tunable hyperparameter rather than a fixed rule
- Random forests provide a natural **feature importance** measure — typically computed from the average reduction in split-criterion impurity (Gini or variance reduction) attributable to each feature across all trees — useful in robotics for identifying which sensor channels or derived features actually drive a model's predictions

### Boosting

Boosting trains models **sequentially**, where each new model is trained to specifically correct the errors of the ensemble built so far, rather than being trained independently.

```mermaid
flowchart TD
    A["Initialize: simple
    base prediction"] --> B["Train weak learner 1
    on original data"]
    B --> C["Compute residual errors
    of current ensemble"]
    C --> D["Train weak learner 2
    to predict those residuals"]
    D --> E["Add to ensemble
    (weighted)"]
    E --> F["Compute new residual
    errors"]
    F --> G["Train weak learner 3
    on new residuals"]
    G --> H["... repeat for M
    total learners"]
```

#### AdaBoost (Adaptive Boosting)

The original influential boosting algorithm for classification, which iteratively re-weights training examples, increasing the weight of examples the current ensemble misclassifies, so subsequent weak learners focus more on the currently-hard examples.

$$F_M(x) = \sum_{m=1}^{M} \alpha_m h_m(x)$$

where $h_m(x)$ is the $m$-th weak learner (classically a shallow "decision stump") and $\alpha_m$ is its weight in the final ensemble, computed from that learner's weighted training error.

#### Gradient Boosting

Generalizes boosting to arbitrary differentiable loss functions by fitting each successive weak learner to the **negative gradient** of the loss function with respect to the current ensemble's predictions — effectively, each new learner fits the residual errors of the ensemble so far (exactly the residual, for squared-error loss).

$$F_m(x) = F_{m-1}(x) + \nu \cdot h_m(x)$$

where $h_m(x)$ is trained to approximate $-\frac{\partial L(y, F_{m-1}(x))}{\partial F_{m-1}(x)}$, and $\nu \in (0,1]$ is the **learning rate** (shrinkage), controlling how much each new learner contributes to the ensemble.

```python
import numpy as np

class SimpleGradientBoostingRegressor:
    def __init__(self, n_estimators=100, learning_rate=0.1, max_depth=3):
        self.n_estimators = n_estimators
        self.learning_rate = learning_rate
        self.max_depth = max_depth
        self.trees = []
        self.init_prediction = None

    def fit(self, X, y):
        self.init_prediction = np.mean(y)
        current_pred = np.full(len(y), self.init_prediction)

        for _ in range(self.n_estimators):
            residuals = y - current_pred  # negative gradient for squared-error loss
            # tree = DecisionTreeRegressor(max_depth=self.max_depth).fit(X, residuals)
            # self.trees.append(tree)
            # current_pred += self.learning_rate * tree.predict(X)
            pass  # tree-fitting delegated to a decision tree implementation

    def predict(self, X):
        pred = np.full(len(X), self.init_prediction)
        for tree in self.trees:
            pred += self.learning_rate * tree.predict(X)
        return pred
```

**Key Points**

- The learning rate $\nu$ and number of estimators $M$ jointly control model complexity and are typically tuned together: a smaller $\nu$ generally requires a larger $M$ to reach comparable training fit, but tends to produce better-generalizing models (a form of implicit regularization), analogous to the tradeoff between step size and iteration count in gradient descent
- Because each new tree explicitly targets the current ensemble's residual errors, gradient boosting systematically reduces bias with each additional stage — this is the mechanistic reason boosting is described as primarily a bias-reduction technique, in contrast to bagging's variance-reduction mechanism
- Boosting's sequential nature (each stage depends on the previous stage's output) makes it inherently harder to parallelize across estimators than bagging, where each base model can be trained fully independently and simultaneously

### Modern Gradient Boosting Implementations

| Library | Notable characteristics |
| --- | --- |
| XGBoost | Regularized objective (L1/L2 on leaf weights), efficient handling of missing values, widely adopted |
| LightGBM | Histogram-based split finding, leaf-wise (rather than level-wise) tree growth, generally faster on large datasets |
| CatBoost | Specialized handling of categorical features without manual encoding, ordered boosting to reduce target leakage |

[Inference] These implementations differ primarily in engineering optimizations (speed, memory efficiency, categorical feature handling) rather than the fundamental gradient boosting algorithm itself; the appropriate choice among them for a given robotics tabular-data task is generally driven by dataset characteristics (presence of categorical features, dataset size) and available tooling/infrastructure rather than a universal ranking of one over the others.

### AdaBoost vs. Gradient Boosting vs. Random Forest

| Property | Random Forest (bagging) | AdaBoost | Gradient Boosting |
| --- | --- | --- | --- |
| Training | Parallel, independent | Sequential | Sequential |
| Primary error reduced | Variance | Bias (and some variance via reweighting) | Bias |
| Base learner | Typically deep trees | Typically shallow "stumps" | Typically shallow trees |
| Sensitivity to noisy labels/outliers | Lower (averaging dilutes individual errors) | Higher (misclassified/hard points get increasing weight) | Moderate (depends on loss function robustness) |
| Overfitting risk with more estimators | Generally decreases or plateaus | Can increase with too many rounds | Can increase without adequate regularization/early stopping |

**Key Points**

- Random forests are comparatively robust to adding more trees — performance typically plateaus rather than degrading as $B$ increases, since averaging more independent estimates cannot increase variance — whereas both boosting variants can begin overfitting if run for too many stages without appropriate regularization (shrinkage, early stopping, tree depth limits)
- AdaBoost's example-reweighting mechanism makes it comparatively sensitive to mislabeled or outlier training examples, since a persistently misclassified point's weight grows each round, potentially causing later weak learners to over-focus on what may be a labeling error rather than genuine signal — this is a notable practical difference from gradient boosting with a more outlier-robust loss function (e.g., Huber loss for regression)

### Stacking

A distinct ensemble strategy: train several different model types (not necessarily the same base learner) on the full training set, then train a separate **meta-model** to combine their predictions, typically using cross-validated out-of-fold predictions from the base models as the meta-model's training input to avoid overfitting the combination step to the base models' own training data.

```mermaid
flowchart TD
    A["Training data"] --> B["Base model 1
    (e.g., random forest)"]
    A --> C["Base model 2
    (e.g., gradient boosting)"]
    A --> D["Base model 3
    (e.g., neural network)"]
    B --> E["Out-of-fold predictions
    from each base model"]
    C --> E
    D --> E
    E --> F["Meta-model:
    learns how to combine
    base model predictions"]
    F --> G["Final ensemble
    prediction"]
```

Unlike bagging and boosting, which combine many instances of typically the same base learner type, stacking explicitly leverages **model diversity** across different algorithm families, on the premise that different model types make systematically different kinds of errors, which a learned combination can exploit more effectively than a fixed averaging or voting rule.

### Robotics Applications

**Key Points**

- **Sensor calibration and fault detection:** gradient-boosted trees are frequently used for tabular sensor calibration curves and fault-classification tasks (e.g., classifying motor/bearing fault modes from vibration feature vectors) due to their strong out-of-box accuracy on structured, moderate-sized tabular datasets with comparatively little feature preprocessing required
- **Terrain classification from extracted features:** random forests are commonly applied to hand-engineered or extracted terrain features (texture statistics, vibration signatures) where their relative robustness to noisy or irrelevant features and built-in feature-importance ranking aid both accuracy and interpretability
- **Combining heterogeneous sensor-derived predictions:** stacking's ability to combine fundamentally different model types is applicable when a robotics system has multiple independent estimators for the same quantity (e.g., a vision-based and an IMU-based state estimate) that a learned meta-model could combine more effectively than a fixed weighted average

### Common Pitfalls

- **Using boosting on noisy/mislabeled data without robust loss functions or regularization:** boosting's sequential focus on hard-to-fit examples can cause it to progressively overfit to noise or mislabeled points if left unregularized, particularly pronounced in AdaBoost's explicit reweighting scheme
- **Assuming more trees/estimators is free with random forests:** while random forests are robust to overfitting from adding more trees, computational cost still scales linearly with tree count — there is a practical (not statistical) point of diminishing returns
- **Ignoring the learning rate/estimator count tradeoff in gradient boosting:** using a large learning rate with many estimators, or failing to tune these jointly, is a common source of both underperformance and overfitting; validation-based early stopping (monitoring validation loss across boosting rounds and halting when it stops improving) is standard practice
- **Applying stacking's meta-model training on the base models' own training predictions rather than out-of-fold predictions:** this causes the meta-model to overfit to the base models' idiosyncratic in-sample behavior rather than learning a combination rule that generalizes to new data, defeating much of the purpose of the stacking approach

**Related Topics**

- Decision trees and their role as ensemble base learners
- Bias-variance tradeoff and regularization foundations
- Model evaluation and cross-validation for ensemble hyperparameter tuning
- Feature importance and interpretability methods
- Anomaly and fault detection using ensemble classifiers
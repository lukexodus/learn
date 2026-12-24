## Decision Trees and Random Forests for Fault Classification

### Overview

Decision trees and random forests are among the most widely deployed classical machine learning methods for fault classification in predictive maintenance, valued for their interpretability, minimal preprocessing requirements, and strong out-of-the-box performance on the tabular, engineered feature sets produced by the earlier stages of this domain — the time-domain, frequency-domain, and multi-sensor features introduced under Feature Engineering for Multivariate Sensor Data and refined through Automated Feature Selection Methods. Unlike the RUL regression framing central to NASA CMAPSS Turbofan Degradation Dataset, this item addresses the **discrete fault classification** task exemplified by the Case Western Reserve Bearing Dataset: given a feature vector, predict which of several fault categories (or healthy) an observation belongs to.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Engineered Feature Vector per Window/Cut] --> B[Decision Tree / Random Forest Classifier]
    B --> C[Predicted Fault Class]
    B --> D[Feature Importance Ranking]
    D --> E[Feedback to Automated Feature Selection Methods]
    C --> F[Maintenance Decision / Alarm Triggering]
```

### Decision Tree Fundamentals

A decision tree recursively partitions the feature space into regions associated with a single predicted class, built by greedily selecting, at each node, the feature and threshold that best separates the classes present in that node's data.

```mermaid
flowchart TD
    A["Root node: all training samples"] --> B{"Feature X1 <= threshold?"}
    B -->|Yes| C{"Feature X4 <= threshold?"}
    B -->|No| D["Leaf: Outer Race Fault"]
    C -->|Yes| E["Leaf: Normal"]
    C -->|No| F{"Feature X2 <= threshold?"}
    F -->|Yes| G["Leaf: Inner Race Fault"]
    F -->|No| H["Leaf: Ball Fault"]
```

#### Splitting Criteria

The choice of feature and threshold at each node is determined by minimizing an impurity measure across the resulting child nodes. For classification, the two standard impurity measures are:

**Gini impurity**, measuring the probability of misclassifying a randomly chosen sample if labeled according to the node's class distribution:

$$G(t) = 1 - \sum_{k=1}^{K} p_k(t)^2$$

where $p_k(t)$ is the proportion of class $k$ samples at node $t$, and $K$ is the number of fault classes (e.g., $K=10$ for the standard Case Western Reserve Bearing Dataset severity-graded fault scheme).

**Entropy** (used in information-gain-based splitting):

$$H(t) = -\sum_{k=1}^{K} p_k(t) \log_2 p_k(t)$$

Information gain from a candidate split is the reduction in weighted child-node entropy relative to the parent node:

$$\text{Gain} = H(\text{parent}) - \sum_{c \in \{\text{children}\}} \frac{N_c}{N_{\text{parent}}} H(c)$$

Gini impurity and entropy-based information gain typically produce similar trees in practice, with Gini being marginally faster to compute since it avoids logarithms, making it the more common default in standard implementations.

#### Stopping Criteria and Pruning

Unconstrained tree growth continues until every leaf is pure (contains samples of a single class), which reliably overfits training data, particularly given the noisy, overlapping feature distributions typical of vibration-based fault features near class boundaries (a concern directly connecting to the distributional overlap discussed under Data Distribution Analysis for Sensor Streams). Standard controls include:

- **Maximum depth**: limits the number of sequential splits, directly trading off model complexity against overfitting risk.
- **Minimum samples per leaf / per split**: prevents splits that would create leaves supported by very few training samples, which are unreliable given the sampling noise inherent in short feature-extraction windows.
- **Cost-complexity pruning**: grows a full tree, then prunes back branches whose removal does not substantially increase training-set impurity, balanced against a complexity penalty — a regularization approach conceptually parallel to the LASSO penalty introduced under Automated Feature Selection Methods, but applied to tree structure rather than feature coefficients.

```mermaid
flowchart TD
    A[Grow full, unconstrained tree] --> B[Compute cost-complexity measure per subtree]
    B --> C{"Removing subtree increases error by less than complexity penalty α?"}
    C -->|Yes| D[Prune subtree to a leaf]
    C -->|No| E[Retain subtree]
    D --> F[Repeat until no further pruning reduces cost-complexity]
```

### Random Forests

A single decision tree, while interpretable, is high-variance: small changes in the training data can produce substantially different tree structures. Random forests address this by training an ensemble of many decision trees on bootstrap-resampled subsets of the training data (bagging), with each tree additionally restricted to considering only a random subset of features at each split, and aggregating predictions via majority vote across all trees:

$$\hat{y} = \text{mode}\left\{ T_1(x), T_2(x), \dots, T_M(x) \right\}$$

where $T_m(x)$ is the predicted class from the $m$-th tree and $M$ is the number of trees in the forest.

```mermaid
flowchart TD
    A[Full training set] --> B["Bootstrap sample 1"]
    A --> C["Bootstrap sample 2"]
    A --> D["Bootstrap sample M"]
    B --> E["Tree 1 (random feature subset per split)"]
    C --> F["Tree 2 (random feature subset per split)"]
    D --> G["Tree M (random feature subset per split)"]
    E --> H[Majority Vote]
    F --> H
    G --> H
    H --> I[Final Predicted Fault Class]
```

**Key Points**

- The random feature subset per split (typically $\sqrt{d}$ features out of $d$ total for classification, a common default) decorrelates individual trees, since without this restriction trees trained on similar bootstrap samples would tend to select the same dominant features at the top splits, undermining the variance-reduction benefit of ensembling.
- Random forests are substantially more robust to the noisy, overlapping feature distributions typical of vibration- or acoustic-derived fault features than a single decision tree, at the cost of the direct visual interpretability that a single small tree offers.
- Out-of-bag (OOB) error estimation — evaluating each tree only on the roughly one-third of training samples excluded from its bootstrap sample — provides a built-in validation estimate without requiring a separate held-out validation set, though this internal estimate must still respect the same unit/cutter-level separation principle introduced under Identifying Data Leakage Risks in PdM Datasets if samples from the same physical unit appear across multiple bootstrap draws.

### Feature Importance from Trees and Forests

As introduced under Automated Feature Selection Methods, tree-based models provide feature importance as a natural byproduct of training:

**Mean Decrease in Impurity (Gini importance)**: sums the impurity reduction attributable to each feature across all nodes and trees where it was used as a split variable, weighted by the number of samples reaching that node:

$$\text{Importance}(x_j) = \frac{1}{M}\sum_{m=1}^{M} \sum_{\text{nodes split on } x_j \text{ in tree } m} \frac{N_{\text{node}}}{N_{\text{total}}} \Delta G$$

**Permutation importance**: measures the drop in model accuracy when a single feature's values are randomly shuffled across the validation set, breaking its relationship with the target while preserving its marginal distribution — generally preferred over Gini importance when candidate features have differing cardinality or scale, since Gini importance is known to be biased toward high-cardinality or high-variance features.

This feature-importance output creates a direct feedback loop into Automated Feature Selection Methods: a random forest trained on an initial broad feature set can itself serve as the embedded-method feature selector, with low-importance features dropped before a final, leaner model (potentially of a different type) is trained on the reduced set.

### Handling Class Imbalance

Fault classification datasets are frequently imbalanced — healthy/normal operation observations vastly outnumber any specific fault class, a structural pattern already noted for the Case Western Reserve Bearing Dataset's windowing step. Standard tree-based remedies include:

- **Class weighting**: inversely weighting the impurity contribution of each class by its inverse frequency, so splits are not dominated purely by improving accuracy on the majority (normal) class.
- **Balanced bootstrap sampling**: drawing each tree's bootstrap sample with equal representation across classes rather than proportional to the original class frequencies.
- **Reporting balanced metrics**: accuracy alone is a misleading metric under class imbalance (a trivial "always predict normal" classifier can achieve high raw accuracy); balanced accuracy, per-class recall, and the confusion matrix are the standard complementary metrics for fault classification specifically.

```mermaid
flowchart TD
    A["Imbalanced fault dataset (e.g. 90% Normal, 10% split across 9 fault classes)"] --> B{"Class weighting or balanced bootstrap applied?"}
    B -->|No| C["Model biased toward predicting majority (Normal) class"]
    B -->|Yes| D["Model gives proportional attention to minority fault classes"]
    D --> E["Evaluate with balanced accuracy / per-class recall, not raw accuracy alone"]
```

### Worked Example: Random Forest Fault Classifier on CWRU-Style Features

**Example**

Given a labeled feature dataset derived from the Case Western Reserve Bearing Dataset's ten-class fault scheme (Normal plus nine ball/inner-race/outer-race fault-severity combinations), with time-domain and frequency-domain features extracted per 2048-sample window:

1. Split the dataset by underlying recording/load-condition group (not by individual window) to avoid the windowing-related leakage risk noted under Case Western Reserve Bearing Dataset.
2. Train a random forest with class-weighted impurity to account for any residual class imbalance in the windowed dataset, using a moderate number of trees (commonly 100–500) and $\sqrt{d}$ features per split as a standard default.
3. Evaluate out-of-bag error as an internal sanity check, then confirm against a genuinely held-out load condition (e.g., train on 0–2 HP, test on 3 HP) to assess cross-condition generalization, per the same principle introduced under Case Western Reserve Bearing Dataset.
4. Extract permutation feature importance to identify which time-domain or frequency-domain features (e.g., kurtosis, specific spectral band energy) are most discriminative across the ten fault classes.
5. Use the importance ranking to prune the feature set for a final, leaner deployed model, feeding directly into a refined Automated Feature Selection Methods pass.

**Output**

A trained random forest fault classifier with reported balanced accuracy and per-class recall on both a within-condition and cross-condition held-out set, plus a ranked feature importance list identifying the physically interpretable features (e.g., a specific frequency band's energy) most responsible for fault discrimination — directly useful both as a deployed classifier and as a diagnostic aid for domain engineers reviewing the model's reasoning.

### Comparative Guidance: Decision Tree vs. Random Forest

| Property | Single Decision Tree | Random Forest |
| --- | --- | --- |
| Interpretability | High (visualizable, traceable decision path) | Lower (ensemble, though feature importance is still available) |
| Variance / Overfitting Risk | High without careful pruning | Substantially reduced via bagging + feature randomization |
| Training Cost | Low | Higher (proportional to number of trees), but parallelizable |
| Robustness to Noisy Features | Lower | Higher |
| Built-in Validation | None (requires separate validation) | Out-of-bag error estimate available |
| Typical CM Use | Quick interpretable baseline, rule extraction | Production-grade fault classifier, feature importance ranking |

### Common Pitfalls

- **Growing unconstrained single decision trees without pruning**: an unpruned tree on noisy sensor-derived features will near-perfectly fit training data while generalizing poorly, particularly given the class-boundary overlap typical of fault-severity gradations (e.g., distinguishing 0.007-inch from 0.014-inch fault diameters).
- **Reporting Gini/impurity-based feature importance without cross-checking against permutation importance**: as noted under Automated Feature Selection Methods, impurity-based importance can be biased toward high-cardinality continuous features over lower-cardinality ones, potentially misleading downstream feature selection decisions if used uncritically.
- **Evaluating with raw accuracy on an imbalanced fault dataset**: as with any imbalanced classification problem, raw accuracy can mask poor minority-class (specific fault type) performance; balanced accuracy and confusion-matrix inspection are necessary for a trustworthy evaluation.
- **Allowing windowed samples from the same recording or physical unit to leak across train/test via random splitting**: this is the fault-classification-specific instance of the unit-level leakage principle established under Identifying Data Leakage Risks in PdM Datasets and reiterated under Case Western Reserve Bearing Dataset — random forests' internal OOB estimate does not protect against this, since bootstrap resampling still draws from the same contaminated pool if the original split was not unit-aware.

**Related Topics**

- Case Western Reserve Bearing Dataset
- Automated Feature Selection Methods
- Identifying Data Leakage Risks in PdM Datasets
- Support Vector Machines for Fault Classification
- Gradient Boosting Methods (XGBoost, LightGBM) for Fault Classification
- Data Distribution Analysis for Sensor Streams
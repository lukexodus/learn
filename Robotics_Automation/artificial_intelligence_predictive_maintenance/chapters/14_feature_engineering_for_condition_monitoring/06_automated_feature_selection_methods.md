## Automated Feature Selection Methods


### Overview

Automated feature selection identifies the subset of extracted features (from a candidate pool that may number in the hundreds after time-domain, frequency-domain, and time-frequency extraction) that is most relevant to degradation tracking or fault discrimination, while discarding redundant, irrelevant, or noise-dominated features. Unlike Dimensionality Reduction Techniques, which transform the feature space into new derived axes (principal components, latent embeddings), feature selection retains a subset of the *original* features unchanged, preserving direct physical interpretability — a distinction that matters when engineers or regulators need to trace an alarm back to a specific, named measurement (e.g., "spectral kurtosis in the 2–4 kHz band" rather than "latent dimension 2").

### Role in the Pipeline

```mermaid
flowchart LR
    A[Raw Multi-Sensor Signals] --> B[Feature Extraction: hundreds of candidate features]
    B --> C[Automated Feature Selection]
    C --> D[Reduced, Interpretable Feature Subset]
    D --> E[Health Indicator Construction]
    D --> F[RUL Prediction Models]
    D --> G[Fault Classification]
```

### Taxonomy of Feature Selection Methods

```mermaid
flowchart TD
    FS[Feature Selection Methods] --> F1[Filter Methods]
    FS --> F2[Wrapper Methods]
    FS --> F3[Embedded Methods]
    FS --> F4["CM-Specific Criteria (Monotonicity/Trendability)"]
    F1 --> A1["Correlation / Mutual Information"]
    F1 --> A2["ANOVA F-test / Chi-square"]
    F1 --> A3["Variance Threshold"]
    F2 --> B1["Recursive Feature Elimination (RFE)"]
    F2 --> B2["Sequential Forward/Backward Selection"]
    F2 --> B3["Genetic Algorithm-based Search"]
    F3 --> C1["LASSO (L1-regularized regression)"]
    F3 --> C2["Tree-based Feature Importance (RF, GBM)"]
    F4 --> D1["Monotonicity Score Ranking"]
    F4 --> D2["Trendability / Prognosability Ranking"]
```

### Filter Methods

Filter methods rank or score each feature independently of any downstream model, using a statistical criterion, and are computationally cheap — suitable as a first-pass screen over hundreds of candidate features before applying more expensive wrapper or embedded methods.

#### Correlation-Based Filtering

For regression-style targets (e.g., known RUL or cycle count), the Pearson correlation coefficient between each feature $x_j$ and the target $y$ (or against operational time, when explicit degradation labels are unavailable) is computed:

$$r_j = \frac{\sum_i (x_{ij} - \bar{x}_j)(y_i - \bar{y})}{\sqrt{\sum_i (x_{ij}-\bar{x}_j)^2}\sqrt{\sum_i(y_i-\bar{y})^2}}$$

Features with $|r_j|$ below a threshold are discarded. A complementary step removes **redundant** features by computing pairwise correlation among the surviving candidates and dropping one of any pair exceeding a redundancy threshold (commonly $|r| > 0.9$–$0.95$), following the minimum-redundancy-maximum-relevance (mRMR) principle.

#### Mutual Information

Mutual information $I(X_j; Y)$ captures both linear and nonlinear dependence between a feature and the target, making it more robust than Pearson correlation when the feature-target relationship is nonlinear (common when a feature saturates or has threshold-like behavior late in degradation):

$$I(X_j; Y) = \sum_{x,y} p(x,y) \log \frac{p(x,y)}{p(x)p(y)}$$

#### Variance Threshold

A trivial but standard first pass: features with near-zero variance across the dataset (e.g., a sensor channel that is constant or stuck) are removed before any relevance scoring, since they carry no discriminative information regardless of correlation with the target.

### Wrapper Methods

Wrapper methods evaluate feature subsets by training and validating an actual downstream model (e.g., a regressor for RUL or a classifier for fault type), searching the subset space guided by model performance. They are more computationally expensive than filters but account for feature interactions that univariate filters miss.

#### Recursive Feature Elimination (RFE)

RFE trains a model (commonly linear regression, SVM, or a tree ensemble), ranks features by an importance criterion derived from that model (e.g., coefficient magnitude or feature importance score), removes the least important feature(s), and repeats until a target feature count is reached or performance degrades beyond a tolerance.

```mermaid
flowchart TD
    A[Train model on full feature set] --> B[Rank features by model-derived importance]
    B --> C[Remove lowest-ranked feature]
    C --> D{Stopping criterion met?}
    D -->|No| A
    D -->|Yes| E[Final feature subset]
```

#### Sequential Forward / Backward Selection

- **Sequential Forward Selection (SFS)**: starts with an empty set, greedily adds the feature that most improves model performance at each step.
- **Sequential Backward Selection (SBS)**: starts with the full feature set, greedily removes the feature whose removal least degrades (or most improves) performance.

Both are greedy and can converge to suboptimal subsets due to feature interaction effects not captured by a single-step greedy choice, but remain computationally tractable compared to exhaustive subset search.

#### Genetic Algorithm-Based Search

For larger candidate pools where the subset search space is combinatorially large ($2^d$ possible subsets for $d$ candidate features), a genetic algorithm encodes each candidate subset as a binary chromosome, evaluates fitness via downstream model performance (or a composite monotonicity/trendability/prognosability score, connecting back to the Health Indicator Construction evaluation metrics), and evolves the population via selection, crossover, and mutation across generations.

### Embedded Methods

Embedded methods perform feature selection as an intrinsic part of model training, rather than as a separate preprocessing stage.

#### LASSO (L1-Regularized Regression)

LASSO adds an L1 penalty to the regression objective, which drives the coefficients of irrelevant features exactly to zero:

$$\min_{\beta} \left\| y - X\beta \right\|_2^2 + \lambda \|\beta\|_1$$

The regularization strength $\lambda$ controls sparsity: larger $\lambda$ zeroes out more coefficients. Features with nonzero $\beta_j$ after fitting constitute the selected subset. Elastic Net (combining L1 and L2 penalties) is commonly preferred over pure LASSO when candidate features are highly correlated, since LASSO tends to arbitrarily select one feature from a correlated group while zeroing the rest.

#### Tree-Based Feature Importance

Random Forests and Gradient Boosting Machines (GBM) provide feature importance scores as a natural byproduct of training, computed via mean decrease in impurity (Gini importance) or mean decrease in accuracy under permutation:

$$\text{Importance}(x_j) = \frac{1}{T}\sum_{t=1}^{T} \sum_{\text{nodes split on } x_j} \Delta \text{impurity}$$

where $T$ is the number of trees. Permutation importance is generally preferred over impurity-based importance when candidate features have differing cardinality or scale, since impurity-based importance is biased toward high-cardinality or high-variance features. [Inference: the degree of this bias and whether it materially affects feature ranking depends on the specific dataset's feature cardinality distribution, and should be checked empirically.]

### Condition-Monitoring-Specific Selection Criteria

Beyond generic statistical/ML selection criteria, condition monitoring applications commonly rank and filter features using the same **monotonicity**, **trendability**, and **prognosability** metrics introduced under Health Indicator Construction, since a feature's raw correlation with a label is less relevant than its consistency as a degradation trend across the full asset lifecycle and across multiple units of a fleet:

$$M = \frac{1}{N-1}\left| \sum_{i=1}^{N-1} \text{sign}(x_{i+1} - x_i) \right|, \qquad T = \left|\text{corr}(x_i, t_i)\right|$$

A composite selection score combining these metrics (often a weighted sum, with weights tuned via genetic algorithm or grid search) is used to rank candidate features specifically for degradation-tracking suitability, independent of whether the feature would score highly under a generic mutual-information or RFE criterion trained on a different, potentially unrelated target.

### Comparative Guidance

| Method Class | Computational Cost | Captures Feature Interactions | Model-Dependent | Typical CM Use Case |
| --- | --- | --- | --- | --- |
| Filter (correlation, MI) | Low | No | No | Fast first-pass screening of hundreds of candidates |
| Wrapper (RFE, SFS/SBS) | Medium-High | Partial | Yes | Refining filtered subset for a specific downstream model |
| Embedded (LASSO, tree importance) | Medium | Yes | Yes | Joint selection + model training in one step |
| Genetic Algorithm | High | Yes | Optional | Large candidate pools, custom CM fitness (monotonicity/trendability) |
| Monotonicity/Trendability Ranking | Low | No | No | HI-oriented feature screening specific to degradation tracking |

### Worked Example: Hybrid Filter + Embedded Selection for Bearing Fault Features

**Example**

Given 60 candidate vibration and temperature features extracted per window:

1. Apply a variance threshold to remove near-constant features (e.g., a temperature channel with negligible variation), reducing to 54 candidates.
2. Compute pairwise Pearson correlation among the remaining 54; drop one feature from each pair with $|r| > 0.95$ (mRMR redundancy filtering), reducing to 38 candidates.
3. Compute monotonicity and trendability scores for each of the 38 features against cycle count; retain the top 15 by composite $M \times T$ score.
4. Fit a LASSO regression with the 15 candidates against a proxy RUL label (e.g., linear degradation from first-to-last cycle); features with nonzero coefficients after cross-validated $\lambda$ tuning form the final subset.

**Output**

A final subset (e.g., 6–8 features) retained from the original 60, each individually named and traceable to a specific sensor/statistic, suitable as direct input to Health Indicator Construction or a downstream RUL regressor.

### Common Pitfalls

- **Selecting features against a proxy label without validating against true failure data**: when explicit RUL labels are unavailable, proxy targets (e.g., linear time-to-failure assumption) can bias selection toward features that merely correlate with elapsed time rather than actual degradation severity.
- **Ignoring multicollinearity in wrapper/embedded methods**: RFE and tree-based importance can distribute importance across correlated features unpredictably, understating the true relevance of a feature if a correlated duplicate is also present in the candidate pool.
- **Fleet-level overfitting**: features selected using a single unit's run-to-failure data may not generalize across a fleet with manufacturing or operating-condition variance; feature selection validation should span multiple units, following the same prognosability principle applied to Health Indicator Construction.
- **Discarding physically meaningful features on statistical grounds alone**: a domain-known fault-sensitive feature with borderline statistical score is sometimes worth retaining for interpretability and regulatory traceability even if a purely automated criterion would drop it. [Inference: this trade-off between automated statistical selection and domain-driven retention is a judgment call that depends on the specific application's interpretability requirements.]

**Related Topics**

- Health Indicator Construction (monotonicity/trendability/prognosability metrics)
- Dimensionality Reduction Techniques
- Feature Extraction: Time-Domain, Frequency-Domain, and Time-Frequency Methods
- Remaining Useful Life (RUL) Estimation Models
- Run-to-Failure Dataset Construction and Censoring Handling
- Multi-Sensor Data Fusion Architectures
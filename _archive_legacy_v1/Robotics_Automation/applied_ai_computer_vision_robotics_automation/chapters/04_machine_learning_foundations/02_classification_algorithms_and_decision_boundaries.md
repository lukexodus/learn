## Classification Algorithms and Decision Boundaries


### Overview

Classification is the supervised learning task of assigning discrete categorical labels to inputs, in contrast to regression's continuous-valued outputs. A classifier partitions the input feature space into regions associated with each class; the boundaries between these regions are the **decision boundaries**. In robotics, classification underlies terrain type recognition, object/obstacle detection, gesture and activity recognition, fault/anomaly detection, and gait-phase or contact-state classification. Understanding decision boundary geometry — linear versus nonlinear, and the assumptions each algorithm makes about class separability — is central to selecting an appropriate classifier and diagnosing its failure modes.

### The Classification Problem

Given training data $\mathcal{D} = \{(x^{(i)}, y^{(i)})\}_{i=1}^n$ where $y^{(i)} \in \{1, \dots, K\}$ is a discrete class label, a classifier learns a decision function $f_\theta(x)$ that predicts the class of a new input. Most classifiers operate by either:

1. Directly learning a decision boundary that separates classes in feature space, or
2. Learning $p(y \mid x)$, the posterior probability of each class given the input, then classifying via $\hat{y} = \arg\max_k p(y=k \mid x)$

```mermaid
flowchart LR
    A["Input features x"] --> B{Classifier type}
    B -->|Discriminative| C["Learn decision boundary
    or P(y|x) directly"]
    B -->|Generative| D["Learn P(x|y) and P(y),
    apply Bayes' theorem"]
    C --> E["Predicted class y_hat"]
    D --> E
```

**Key Points**

- **Discriminative models** (logistic regression, SVMs, most neural networks) learn the boundary or conditional probability directly from data without modeling how the inputs themselves are distributed
- **Generative models** (Naive Bayes, Gaussian discriminant analysis) model the full joint distribution $p(x,y) = p(x\mid y)p(y)$ and derive classification decisions via Bayes' theorem — this additionally enables generating synthetic samples from the learned distribution, which discriminative models cannot do directly
- The choice between them involves a practical trade-off: [Inference] generative models often require stronger distributional assumptions and can perform worse when those assumptions are violated, but tend to need less training data to reach reasonable performance, while discriminative models typically achieve higher accuracy given sufficient data but provide comparatively weaker performance guarantees when data is scarce

### Logistic Regression

Despite its name, logistic regression is a classification algorithm producing a **linear decision boundary**. For binary classification, it models the class probability via the sigmoid (logistic) function applied to a linear combination of features:

$$p(y=1 \mid x) = \sigma(\theta^Tx) = \frac{1}{1 + e^{-\theta^Tx}}$$

The decision boundary is the set of points where $p(y=1\mid x) = 0.5$, i.e., where $\theta^Tx = 0$ — a hyperplane in feature space.

**Loss function — binary cross-entropy (log loss):**

$$J(\theta) = -\frac{1}{n}\sum_{i=1}^{n}\left[y^{(i)}\log p^{(i)} + (1-y^{(i)})\log(1-p^{(i)})\right]$$

```python
import numpy as np

def sigmoid(z):
    return 1 / (1 + np.exp(-z))

def logistic_regression_gradient_descent(X, y, alpha=0.1, iterations=1000):
    X_aug = np.hstack([np.ones((X.shape[0], 1)), X])
    n, d = X_aug.shape
    theta = np.zeros(d)

    for _ in range(iterations):
        p = sigmoid(X_aug @ theta)
        gradient = (1 / n) * X_aug.T @ (p - y)
        theta -= alpha * gradient

    return theta

def predict(X, theta, threshold=0.5):
    X_aug = np.hstack([np.ones((X.shape[0], 1)), X])
    return (sigmoid(X_aug @ theta) >= threshold).astype(int)
```

**Key Points**

- Unlike linear regression, logistic regression has no closed-form solution — the log-loss objective is optimized iteratively (gradient descent, Newton's method, or L-BFGS)
- For multi-class problems, **softmax regression** generalizes logistic regression: $p(y=k\mid x) = \dfrac{e^{\theta_k^Tx}}{\sum_j e^{\theta_j^Tx}}$, producing $K$ linear decision boundaries partitioning the feature space into $K$ regions
- The decision threshold (default 0.5) can be adjusted to trade off false positives against false negatives — relevant in robotics safety contexts, e.g., an obstacle-detection classifier might use a lower threshold to bias toward over-detection rather than missed detections

### Decision Boundary Geometry: Linear vs. Nonlinear

```mermaid
flowchart TD
    A[Linearly separable data] --> B[Linear classifier
    sufficient: logistic regression,
    linear SVM]
    C[Non-linearly separable data] --> D{Approach}
    D --> E[Kernel trick:
    map to higher-dimensional space
    where linear separation exists]
    D --> F[Inherently nonlinear model:
    decision trees, k-NN, neural networks]
```

**Key Points**

- A classifier's decision boundary shape is determined by its underlying functional form: linear models (logistic regression, linear SVM, linear discriminant analysis) always produce boundaries that are hyperplanes (straight lines in 2D, flat planes in 3D), regardless of how the data is actually distributed
- When true class boundaries are nonlinear, a linear classifier systematically underfits — no choice of linear boundary parameters can correctly separate the classes, and this is a structural limitation rather than an optimization failure
- Nonlinear decision boundaries are achieved either by using an inherently nonlinear model class, or by transforming the input features (polynomial features, kernel methods) so that a linear boundary in the transformed space corresponds to a nonlinear boundary in the original space

### Support Vector Machines (SVM)

SVMs find the linear decision boundary that maximizes the **margin** — the distance between the boundary and the nearest training points of each class (the **support vectors**).

$$\min_{\theta, b} \frac{1}{2}\|\theta\|^2 \quad \text{subject to} \quad y^{(i)}(\theta^Tx^{(i)} + b) \ge 1 \;\; \forall i$$

For non-separable data, a soft-margin formulation introduces slack variables $\xi_i$ and a penalty parameter $C$:

$$\min_{\theta,b,\xi} \frac{1}{2}\|\theta\|^2 + C\sum_i \xi_i \quad \text{subject to} \quad y^{(i)}(\theta^Tx^{(i)}+b) \ge 1-\xi_i, \;\; \xi_i \ge 0$$

**The kernel trick:** Nonlinear decision boundaries are achieved by implicitly mapping inputs into a higher-dimensional feature space via a kernel function $K(x^{(i)}, x^{(j)})$, without ever explicitly computing the (potentially infinite-dimensional) mapping.

| Kernel | Formula | Effect |
| --- | --- | --- |
| Linear | $x_i^Tx_j$ | Standard linear boundary |
| Polynomial | $(x_i^Tx_j + c)^p$ | Polynomial-degree curved boundaries |
| Radial Basis Function (RBF) | $\exp(-\gamma\|x_i-x_j\|^2)$ | Highly flexible, locally-adaptive boundaries |

**Key Points**

- The **margin maximization** objective is what distinguishes SVMs from simply finding *any* separating hyperplane (as logistic regression implicitly does) — a maximum-margin boundary tends to generalize better, since it is maximally distant from training points of both classes, reducing sensitivity to small perturbations near the boundary
- Only the support vectors (points lying on or within the margin) determine the final decision boundary; all other training points could be removed without changing the learned boundary — this is a distinctive sparsity property of the SVM formulation
- The RBF kernel's $\gamma$ parameter controls boundary flexibility: large $\gamma$ produces highly localized, wiggly boundaries prone to overfitting; small $\gamma$ produces smoother, more linear-like boundaries — analogous to the bias-variance tradeoff governed by model complexity in regression

### k-Nearest Neighbors (k-NN)

A non-parametric classifier with no explicit training phase: classification of a new point is determined by a majority vote among its $k$ nearest training points (by a distance metric, typically Euclidean).

$$\hat{y}(x) = \text{mode}\left(\{y^{(i)} : x^{(i)} \in N_k(x)\}\right)$$

where $N_k(x)$ is the set of $k$ nearest training points to $x$.

**Key Points**

- k-NN's decision boundary is implicitly nonlinear and piecewise, determined entirely by the local density and arrangement of training points — it makes no global assumption about boundary shape, unlike logistic regression or linear SVM
- Small $k$ (e.g., $k=1$) produces highly irregular, overfit-prone boundaries sensitive to individual noisy training points; large $k$ produces smoother boundaries but risks including points from the "wrong" class region in the neighborhood, underfitting near true class boundaries — $k$ directly parameterizes a bias-variance tradeoff
- k-NN's prediction cost scales with training set size (naively $O(n)$ per query, though spatial data structures like k-d trees reduce this in lower dimensions), making it comparatively expensive for real-time robotics inference relative to a parametric model whose prediction cost is fixed regardless of training set size

### Decision Trees

Recursively partition the feature space into axis-aligned regions by splitting on individual feature thresholds, chosen to maximize class purity within each resulting region.

**Common split criteria:**

$$\text{Gini impurity: } G = 1 - \sum_{k=1}^{K} p_k^2$$



$$\text{Entropy: } H = -\sum_{k=1}^{K} p_k \log_2 p_k$$

where $p_k$ is the proportion of class $k$ samples in a given node.

```mermaid
flowchart TD
    A["Root: all training data"] --> B{"feature_1 < threshold?"}
    B -->|Yes| C{"feature_2 < threshold?"}
    B -->|No| D["Leaf: Class A"]
    C -->|Yes| E["Leaf: Class B"]
    C -->|No| F["Leaf: Class A"]
```

**Key Points**

- Decision tree decision boundaries are always axis-aligned rectangular regions, since each split thresholds a single feature — this is a structural limitation distinct from SVM or neural network boundaries, which can be oriented at arbitrary angles
- Unconstrained decision trees (grown until every leaf is pure) tend to overfit severely; pruning, maximum depth limits, and minimum-samples-per-leaf constraints are standard regularization techniques
- Random forests and gradient-boosted trees (ensembles of many trees) smooth out the blocky, axis-aligned artifacts of a single tree's boundary by averaging or combining many trees, generally improving both accuracy and boundary smoothness relative to a single decision tree

### Neural Network Classifiers

A feedforward neural network with nonlinear activation functions can approximate arbitrarily complex decision boundaries, per the universal approximation theorem, given sufficient network capacity.

$$f_\theta(x) = \text{softmax}\left(W_L\, \sigma(W_{L-1}\, \sigma(\cdots \sigma(W_1 x + b_1)\cdots) + b_{L-1}) + b_L\right)$$

**Key Points**

- The nonlinear activation functions ($\text{ReLU}, \tanh$, etc.) between layers are essential to nonlinear boundary formation — a network with only linear activations, regardless of depth, collapses mathematically to a single linear transformation, producing only linear decision boundaries
- Decision boundary flexibility scales with network depth and width, but so does overfitting risk without adequate regularization (dropout, weight decay, data augmentation) or sufficient training data
- In robotics perception, classification neural networks (e.g., convolutional networks for object/terrain classification from images) implicitly learn a decision boundary in a high-dimensional, learned feature space rather than directly in raw pixel space — the network's earlier layers effectively transform the input into a representation where classes become more linearly separable before the final classification layer

### Naive Bayes (Generative Classifier)

Models $p(x\mid y)$ under a conditional independence assumption between features given the class, then applies Bayes' theorem:

$$p(y=k \mid x) \propto p(y=k) \prod_{j=1}^{d} p(x_j \mid y=k)$$

**Key Points**

- The "naive" independence assumption — that features are conditionally independent given the class — is frequently violated in real data, yet Naive Bayes often performs surprisingly well in practice even under this violation, particularly for high-dimensional, sparse feature spaces
- Naive Bayes trains extremely efficiently (closed-form parameter estimation, single pass through data) and requires comparatively little training data relative to discriminative alternatives, making it a reasonable baseline classifier even when its independence assumption is known to be approximate

### Evaluation Metrics for Classification

| Metric | Formula | Use case |
| --- | --- | --- |
| Accuracy | $(TP+TN)/(TP+TN+FP+FN)$ | Balanced classes |
| Precision | $TP/(TP+FP)$ | Cost of false positives matters |
| Recall (sensitivity) | $TP/(TP+FN)$ | Cost of false negatives matters (e.g., missed obstacle) |
| F1 score | $2 \cdot \dfrac{\text{Precision}\cdot\text{Recall}}{\text{Precision}+\text{Recall}}$ | Balance of precision and recall |
| Confusion matrix | Full breakdown of predictions vs. true labels | Diagnosing specific error patterns |

**Key Points**

- Accuracy is a misleading metric under class imbalance: a classifier that always predicts the majority class can achieve high accuracy while having zero recall for the minority class — a real risk in robotics anomaly/fault detection, where the fault class is typically rare
- In safety-critical robotics classification (e.g., obstacle detection), recall is often prioritized over precision, since a false negative (missed obstacle) is typically far more costly than a false positive (unnecessary caution) — this asymmetry should directly inform threshold selection and metric choice, not just overall accuracy

### Common Pitfalls

- **Using a linear classifier on inherently nonlinear class structure:** applying logistic regression or linear SVM to data with a genuinely nonlinear boundary produces systematic underfitting regardless of how much training data or optimization effort is applied — this is a model-class mismatch, not a fixable optimization issue
- **Class imbalance skewing both training and evaluation:** training on heavily imbalanced data without correction (class weighting, resampling) biases the learned decision boundary toward the majority class; evaluating with accuracy alone on imbalanced data similarly obscures poor minority-class performance
- **Overfitting flexible boundaries to noisy or limited data:** highly flexible classifiers (deep decision trees, small-$k$ k-NN, high-$\gamma$ RBF-SVM, large unregularized neural networks) can produce decision boundaries that fit training noise rather than true class structure, degrading generalization
- **Ignoring feature scaling for distance- and margin-based classifiers:** k-NN and SVM decision boundaries are directly sensitive to feature scale, since both rely on distance or dot-product computations — unscaled features with different units/ranges can cause one feature to dominate the distance calculation irrespective of its actual predictive relevance

**Related Topics**

- Neural networks and deep learning architectures for classification
- Ensemble methods: random forests and gradient boosting
- Feature engineering and dimensionality reduction for classification
- Anomaly and fault detection formulated as classification
- Convolutional neural networks for image-based robotics perception
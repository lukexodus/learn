## Supervised Learning and Regression Models


### Overview

Supervised learning trains a model to map inputs to outputs using a dataset of labeled examples, where each training instance pairs an input with its correct output. Regression is the subclass of supervised learning where the output is continuous-valued (e.g., predicting a joint torque, a distance, a calibration correction) as opposed to classification, where the output is categorical. In robotics, supervised regression underlies system identification (learning dynamics models), sensor calibration, learned control policies, and perception tasks that output continuous quantities such as depth or pose. This topic establishes the mathematical and practical foundation that more specialized robotics learning techniques build upon.

### The Supervised Learning Problem

Given a training set $\mathcal{D} = \{(x^{(i)}, y^{(i)})\}_{i=1}^{n}$, where $x^{(i)} \in \mathbb{R}^d$ is an input feature vector and $y^{(i)} \in \mathbb{R}$ is a continuous target, supervised regression seeks a function $f_\theta(x)$, parameterized by $\theta$, that generalizes well to unseen inputs — not merely one that fits the training data.

```mermaid
flowchart LR
    A[Training data:
    input-output pairs] --> B[Choose model class
    f_theta with parameters theta]
    B --> C[Define loss function
    measuring prediction error]
    C --> D[Optimize theta to
    minimize loss on training data]
    D --> E[Evaluate generalization
    on held-out test data]
    E -->|Poor generalization| F[Adjust model complexity,
    regularization, or data]
    F --> B
```

**Key Points**

- The central challenge of supervised learning is **generalization**: a model achieving near-zero training error is not necessarily useful if it fails to predict accurately on new, unseen inputs — this gap between training and test performance is the practical concern that dominates most modeling decisions
- Regression differs from classification primarily in the output space (continuous vs. discrete/categorical) and correspondingly in loss function choice, though many underlying model architectures (linear models, neural networks) apply to both with only the final output layer and loss function changed

### Linear Regression

The simplest regression model assumes a linear relationship between input features and output:

$$f_\theta(x) = \theta^T x = \theta_0 + \theta_1 x_1 + \theta_2 x_2 + \dots + \theta_d x_d$$

**Loss function — Mean Squared Error (MSE):**

$$J(\theta) = \frac{1}{n}\sum_{i=1}^{n}\left(f_\theta(x^{(i)}) - y^{(i)}\right)^2$$

**Closed-form solution (Normal Equation):** For linear regression under squared-error loss, the optimal parameters have a direct analytical solution:

$$\theta^* = (X^T X)^{-1} X^T y$$

where $X$ is the design matrix with each row a training input (augmented with a constant 1 for the bias term), and $y$ is the vector of targets.

```python
import numpy as np

def fit_linear_regression(X, y):
    X_aug = np.hstack([np.ones((X.shape[0], 1)), X])  # add bias column
    theta = np.linalg.inv(X_aug.T @ X_aug) @ X_aug.T @ y
    return theta

def predict(X, theta):
    X_aug = np.hstack([np.ones((X.shape[0], 1)), X])
    return X_aug @ theta

# Example: calibrating a force sensor's raw ADC reading to true force (N)
X_train = np.array([[120], [340], [560], [780], [1000]])  # raw ADC values
y_train = np.array([0.5, 2.1, 3.8, 5.3, 6.9])              # true force (N)

theta = fit_linear_regression(X_train, y_train)
print(f"theta = {theta}")
print(f"Prediction for ADC=450: {predict(np.array([[450]]), theta)[0]:.3f} N")
```

**Key Points**

- The normal equation requires $X^TX$ to be invertible, which fails when features are perfectly collinear or when there are more features than training examples ($d > n$); in these cases, regularization (below) or pseudoinverse-based solutions are used instead
- The normal equation's computational cost, $O(d^3)$ for the matrix inversion, becomes impractical for very high-dimensional feature spaces, making iterative optimization (gradient descent) the standard approach for large-scale or high-dimensional regression rather than the closed-form solution

### Gradient Descent Optimization

For models without a closed-form solution (nonlinear models, high-dimensional linear models), parameters are optimized iteratively via gradient descent:

$$\theta \leftarrow \theta - \alpha \nabla_\theta J(\theta)$$

where $\alpha$ is the learning rate. For MSE loss under a linear model, the gradient has the closed form:

$$\nabla_\theta J(\theta) = \frac{2}{n} X^T(X\theta - y)$$

```python
def gradient_descent(X, y, alpha=0.01, iterations=1000):
    X_aug = np.hstack([np.ones((X.shape[0], 1)), X])
    n, d = X_aug.shape
    theta = np.zeros(d)

    for _ in range(iterations):
        gradient = (2 / n) * X_aug.T @ (X_aug @ theta - y)
        theta -= alpha * gradient

    return theta
```

**Key Points**

- The learning rate $\alpha$ critically affects convergence: too large causes divergence or oscillation, too small causes impractically slow convergence — learning rate scheduling (decaying $\alpha$ over iterations) is a common mitigation
- **Stochastic Gradient Descent (SGD)** computes the gradient from a single example or small mini-batch rather than the full dataset per update, trading gradient accuracy for substantially lower per-step computational cost — this is the standard approach for large training sets and is foundational to neural network training
- Feature scaling (normalizing inputs to comparable ranges) materially affects gradient descent's convergence speed, since features on very different scales produce loss surfaces with very different curvature along each parameter dimension, causing slow, zigzagging convergence if left unscaled

### Polynomial and Basis Function Regression

Linear regression can model nonlinear relationships by applying a nonlinear transformation to the input features before the linear model:

$$f_\theta(x) = \theta_0 + \theta_1\phi_1(x) + \theta_2\phi_2(x) + \dots$$

For polynomial regression, $\phi_k(x) = x^k$:

$$f_\theta(x) = \theta_0 + \theta_1 x + \theta_2 x^2 + \dots + \theta_p x^p$$

**Key Points**

- The model remains *linear in the parameters* $\theta$ even though it is nonlinear in $x$ — this is why the normal equation and standard linear regression machinery still apply directly, simply with an expanded feature vector $\phi(x)$ in place of raw $x$
- Higher polynomial degree $p$ increases model flexibility but also increases overfitting risk — a sufficiently high-degree polynomial can fit training data exactly while oscillating wildly between training points, generalizing poorly to new inputs

### Bias-Variance Tradeoff

A central concept explaining why more flexible models are not always better:

$$\mathbb{E}[(y - f_\theta(x))^2] = \underbrace{\text{Bias}[f_\theta(x)]^2}_{\text{systematic error}} + \underbrace{\text{Var}[f_\theta(x)]}_{\text{sensitivity to training data}} + \underbrace{\sigma^2}_{\text{irreducible noise}}$$

```mermaid
flowchart LR
    A[Underfitting:
    high bias, low variance] -->|Increase model complexity| B[Well-fit:
    balanced bias and variance]
    B -->|Increase model complexity further| C[Overfitting:
    low bias, high variance]
```

| Regime | Training error | Test error | Cause |
| --- | --- | --- | --- |
| Underfitting | High | High | Model too simple to capture the true relationship |
| Well-fit | Low | Low | Model complexity matches data's underlying structure |
| Overfitting | Very low | High | Model fits noise/idiosyncrasies specific to the training set |

**Key Points**

- Bias measures how far a model's *average* prediction (over many hypothetical training sets) is from the true value; variance measures how much predictions *fluctuate* across different training sets drawn from the same distribution — these two error sources trade off against each other as model complexity changes
- A widening gap between training and validation/test error during training is the standard diagnostic signal for overfitting; monitoring this gap (not just training loss alone) is essential practice for any supervised learning workflow

### Regularization

Regularization constrains model complexity to reduce overfitting by penalizing large parameter values in the loss function.

**Ridge regression (L2 regularization):**

$$J(\theta) = \frac{1}{n}\sum_i (f_\theta(x^{(i)}) - y^{(i)})^2 + \lambda \sum_j \theta_j^2$$

**Lasso regression (L1 regularization):**

$$J(\theta) = \frac{1}{n}\sum_i (f_\theta(x^{(i)}) - y^{(i)})^2 + \lambda \sum_j |\theta_j|$$

Ridge regression retains a closed-form solution:

$$\theta^* = (X^TX + \lambda I)^{-1}X^Ty$$

**Key Points**

- L2 (ridge) regularization shrinks all coefficients smoothly toward zero without typically forcing any to exactly zero; L1 (lasso) regularization tends to produce sparse solutions, driving some coefficients to exactly zero — this makes lasso useful for implicit feature selection, identifying which input features are actually relevant
- The regularization strength $\lambda$ is a hyperparameter typically selected via cross-validation rather than fit directly from training data, since increasing $\lambda$ always reduces training-set fit — it must be tuned against held-out validation performance to find the value that best balances bias and variance
- Adding $\lambda I$ to $X^TX$ in the ridge formula also resolves the invertibility problem the plain normal equation can face, since $X^TX + \lambda I$ is guaranteed positive definite (hence invertible) for any $\lambda > 0$

### Nonlinear Regression Models

Beyond linear and polynomial models, several model classes handle more complex nonlinear input-output relationships common in robotics system identification:

| Model | Characteristics | Typical robotics use |
| --- | --- | --- |
| Decision tree regression | Piecewise-constant predictions via recursive splitting | Interpretable models, feature importance analysis |
| Random forest regression | Ensemble of decision trees, averaged predictions | Robust nonlinear regression with reduced overfitting vs. single trees |
| Gradient boosted trees | Sequential ensemble correcting prior trees' residual errors | High-accuracy tabular regression (e.g., sensor calibration curves) |
| Gaussian process regression | Nonparametric, provides predictive uncertainty estimates | Dynamics modeling where uncertainty quantification matters (e.g., model-based RL) |
| Neural networks | Composable nonlinear function approximators | Learned dynamics models, end-to-end perception-to-control mappings |
| Support Vector Regression (SVR) | Margin-based regression, kernel trick for nonlinearity | Moderate-sized datasets with nonlinear structure |

**Key Points**

- Gaussian process regression is particularly relevant to robotics because it naturally outputs a predictive *distribution* (mean and variance) rather than a single point estimate, directly usable within downstream Bayesian filtering or planning-under-uncertainty pipelines rather than requiring a separate uncertainty quantification step
- [Inference] Tree-based ensemble methods (random forests, gradient boosting) are frequently favored for tabular sensor-calibration-style regression problems in robotics specifically because they require comparatively little hyperparameter tuning and feature preprocessing (no feature scaling needed, robust to outliers) relative to neural networks or SVR, though neural networks typically outperform them on very large datasets or when learning directly from raw high-dimensional sensor input (images, point clouds)

### Model Evaluation Metrics

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Mean Squared Error (MSE) | $\frac{1}{n}\sum(y_i - \hat{y}_i)^2$ | Penalizes large errors heavily (quadratic) |
| Root MSE (RMSE) | $\sqrt{\text{MSE}}$ | Same units as target variable |
| Mean Absolute Error (MAE) | $\frac{1}{n}\sum|y_i - \hat{y}_i|$ | Less sensitive to outliers than MSE |
| $R^2$ (coefficient of determination) | $1 - \frac{\sum(y_i-\hat{y}_i)^2}{\sum(y_i-\bar{y})^2}$ | Fraction of target variance explained by the model |

**Key Points**

- $R^2 = 1$ indicates a perfect fit; $R^2 = 0$ indicates the model performs no better than predicting the mean $\bar{y}$ for every input; negative $R^2$ values are possible and indicate the model performs *worse* than the naive mean-prediction baseline
- RMSE's quadratic penalty means it is disproportionately sensitive to a small number of large prediction errors (outliers) relative to MAE, which weights all errors linearly — the appropriate metric choice depends on whether large occasional errors are especially costly in the application (e.g., a large calibration error might be far more consequential than several small ones in a safety-relevant sensor pipeline)

### Cross-Validation

$k$-fold cross-validation estimates generalization performance by partitioning data into $k$ subsets, training on $k-1$ folds and validating on the held-out fold, rotating through all $k$ folds.

```mermaid
flowchart TD
    A[Full dataset] --> B[Split into k folds]
    B --> C["Fold 1: train on folds 2-k,
    validate on fold 1"]
    B --> D["Fold 2: train on folds 1,3-k,
    validate on fold 2"]
    B --> E["... repeat for all k folds"]
    C --> F[Average validation
    performance across folds]
    D --> F
    E --> F
```

Cross-validation provides a more reliable estimate of generalization performance than a single train/test split, since it averages over multiple different held-out subsets, reducing the variance of the performance estimate attributable to any one particular data split.

### Common Pitfalls

- **Data leakage between training and test sets:** any preprocessing step (feature scaling, imputation) fit on the full dataset before splitting leaks test-set statistical information into the training process, producing an overoptimistic performance estimate that will not hold on genuinely new data
- **Extrapolation beyond the training data's range:** regression models, particularly polynomial and tree-based models, can behave unpredictably or produce nonsensical predictions for inputs outside the range seen during training — a real risk in robotics when deployed sensor readings occasionally exceed calibration-time ranges
- **Ignoring feature correlation structure (multicollinearity):** highly correlated input features can cause unstable, high-variance coefficient estimates in linear regression, even when the model's overall predictive accuracy remains reasonable — this particularly affects interpretability of individual coefficients
- **Selecting model complexity based on training error alone:** since training error decreases monotonically with model complexity, using it as the sole model-selection criterion will always favor progressively more complex (and eventually overfit) models; validation or cross-validation performance is required to select appropriately

**Related Topics**

- Neural networks and deep learning fundamentals
- Gaussian processes for uncertainty-aware dynamics modeling
- Feature engineering and dimensionality reduction
- Classification models and decision boundaries
- System identification for robot dynamics modeling
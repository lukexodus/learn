## Bias Variance Tradeoff and Regularization


### Overview

The bias-variance tradeoff decomposes a model's expected prediction error into distinct, interpretable sources, explaining why increasing model flexibility does not monotonically improve performance and why the "best" model complexity depends on the specific dataset and problem. Regularization is the primary practical tool for managing this tradeoff, deliberately constraining model flexibility to reduce variance at the cost of some added bias. Together these concepts underlie model-selection decisions across every technique covered elsewhere in this curriculum — regression, classification, clustering, and the deep learning architectures used in robotics perception and control.

### The Bias-Variance Decomposition

For a regression problem with true underlying function $f(x)$ and noisy observations $y = f(x) + \epsilon$ where $\epsilon$ has variance $\sigma^2$, the expected squared prediction error of a model $\hat{f}(x)$ (trained on a randomly drawn training set) decomposes as:

$$\mathbb{E}\left[(y - \hat{f}(x))^2\right] = \underbrace{\left(\mathbb{E}[\hat{f}(x)] - f(x)\right)^2}_{\text{Bias}^2} + \underbrace{\mathbb{E}\left[(\hat{f}(x) - \mathbb{E}[\hat{f}(x)])^2\right]}_{\text{Variance}} + \underbrace{\sigma^2}_{\text{Irreducible error}}$$

| Term | Definition | Interpretation |
| --- | --- | --- |
| Bias | $\mathbb{E}[\hat{f}(x)] - f(x)$ | Systematic error: how far the model's *average* prediction (across many hypothetical training sets) is from the truth |
| Variance | $\mathbb{E}[(\hat{f}(x) - \mathbb{E}[\hat{f}(x)])^2]$ | Sensitivity: how much predictions fluctuate across different training sets drawn from the same distribution |
| Irreducible error | $\sigma^2$ | Noise inherent to the data-generating process, unreducible by any model |

**Key Points**

- The expectation in this decomposition is taken over hypothetical repeated draws of the training set from the same underlying distribution — bias and variance are properties of the *model-fitting procedure*, not of any single trained model instance, though in practice they are estimated via techniques like cross-validation or bootstrap resampling on the single available dataset
- The irreducible error term $\sigma^2$ sets a hard floor on achievable performance regardless of model choice — a model with zero bias and zero variance still cannot achieve lower expected error than $\sigma^2$, since this term reflects genuine randomness in the data-generating process itself (e.g., sensor noise that no model can predict away)
- This decomposition is exact for squared-error loss under the stated assumptions; analogous but less algebraically clean decompositions exist for other loss functions (e.g., 0-1 loss in classification), though the qualitative bias-variance intuition transfers broadly across loss functions

### High Bias vs. High Variance Regimes

```mermaid
flowchart LR
    A[Simple model:
    e.g. linear fit to
    nonlinear data] --> B["High bias:
    systematically wrong,
    underfits"]
    C[Complex model:
    e.g. high-degree polynomial,
    deep unregularized network] --> D["High variance:
    fits training noise,
    overfits"]
    B --> E["Both regimes: poor
    generalization to new data,
    for different reasons"]
    D --> E
```

**High bias (underfitting) symptoms:**

- Training error is high
- Validation/test error is similarly high, close to training error
- The model is too simple to capture the true relationship in the data, regardless of how much training data is provided

**High variance (overfitting) symptoms:**

- Training error is low, often near zero
- Validation/test error is substantially higher than training error
- The model is fitting noise or idiosyncrasies specific to the particular training sample rather than the genuine underlying pattern

**Key Points**

- These two regimes have different practical remedies: high bias is addressed by increasing model capacity, adding features, or reducing regularization; high variance is addressed by simplifying the model, increasing regularization, or collecting more training data — applying the wrong remedy (e.g., adding model complexity to an already-overfitting model) worsens the actual problem
- The training-vs-validation error gap is the primary diagnostic signal distinguishing the two regimes; examining training error in isolation cannot distinguish between them, since a high-bias model and a well-fit model can both show similar training error patterns without the validation comparison

### Model Complexity and the Tradeoff Curve



```
Model complexity vs. error (svg_diagram)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Model complexity vs. error (svg_diagram)</text>
<line x1="60" y1="270" x2="600" y2="270" stroke="black" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="40" stroke="black" stroke-width="1.5" />
<text x="330" y="300" font-size="13" text-anchor="middle">Model Complexity</text>
<text x="25" y="150" font-size="13" text-anchor="middle" transform="rotate(-90 25 150)">Error</text>

<path d="M 80 60 C 200 100, 300 200, 580 250" fill="none" stroke="#4C78A8" stroke-width="2.5" />
<text x="480" y="240" font-size="12" fill="#4C78A8">Bias^2</text>

<path d="M 80 250 C 250 245, 350 150, 580 60" fill="none" stroke="#F58518" stroke-width="2.5" />
<text x="470" y="90" font-size="12" fill="#F58518">Variance</text>

<path d="M 80 130 C 200 90, 280 80, 330 90 C 400 105, 480 150, 580 200" fill="none" stroke="#54A24B" stroke-width="3" />
<text x="360" y="70" font-size="12" fill="#54A24B" font-weight="bold">Total Expected Error</text>

<circle cx="330" cy="90" r="5" fill="#B23A48" />
<text x="330" y="115" font-size="11" fill="#B23A48" text-anchor="middle">Optimal complexity</text>
</svg>

The diagram illustrates the canonical shape of the tradeoff: bias² decreases monotonically as complexity increases (a more flexible model can better approximate the true function), variance increases monotonically (a more flexible model is more sensitive to the specific training sample), and total expected error — their sum plus the constant irreducible error — traces a U-shaped curve with a minimum at some intermediate complexity.

**Key Points**

- The optimal model complexity is the point minimizing *total* expected error, which is generally neither the simplest nor the most flexible available model — this is why model selection (via cross-validation, discussed elsewhere) rather than simply choosing the most expressive available model is a necessary step in most machine learning workflows
- [Inference] The exact shape and location of the minimum on this curve is data- and problem-dependent — the qualitative U-shape is a general property of the decomposition, but the specific complexity level at which the minimum occurs cannot be determined analytically for most real models and must be estimated empirically via validation performance

### Regularization: Managing the Tradeoff

Regularization deliberately constrains model flexibility, trading a controlled increase in bias for a (hopefully larger) reduction in variance, with the goal of reducing total expected error.

#### L2 Regularization (Ridge)

Adds a penalty proportional to the squared magnitude of parameters:

$$J(\theta) = \text{Loss}(\theta) + \lambda \sum_j \theta_j^2$$

**Key Points**

- L2 regularization shrinks all parameters smoothly toward zero, proportionally more for larger parameter values, without typically forcing any parameter to exactly zero — this tends to produce models that use all available features but with dampened, less extreme individual coefficient magnitudes
- For linear regression, L2 regularization retains a closed-form solution ($\theta^* = (X^TX+\lambda I)^{-1}X^Ty$) and additionally resolves potential non-invertibility of $X^TX$, since $X^TX + \lambda I$ is guaranteed positive definite for any $\lambda > 0$

#### L1 Regularization (Lasso)

Adds a penalty proportional to the absolute magnitude of parameters:

$$J(\theta) = \text{Loss}(\theta) + \lambda \sum_j |\theta_j|$$

**Key Points**

- L1 regularization tends to drive some parameters to exactly zero, producing sparse solutions — this differs geometrically from L2's smooth shrinkage and arises from the non-differentiable corner of the L1 penalty at zero, which creates an incentive for the optimizer to land exactly on zero for less-informative parameters
- This sparsity property makes L1 regularization useful for implicit feature selection: parameters driven to exactly zero indicate features the model has effectively determined are not useful, which L2 regularization's smooth shrinkage does not directly provide

#### Elastic Net

Combines both penalties:

$$J(\theta) = \text{Loss}(\theta) + \lambda_1\sum_j|\theta_j| + \lambda_2\sum_j\theta_j^2$$

Elastic Net is used when some sparsity is desired but L1 alone tends to behave erratically among groups of highly correlated features (arbitrarily selecting one from a correlated group rather than shrinking them together), a known limitation that the added L2 term helps stabilize.

### Regularization in Neural Networks

Neural networks, being highly flexible function approximators, are particularly prone to overfitting without explicit regularization, and use several techniques beyond direct weight penalties:

| Technique | Mechanism |
| --- | --- |
| Weight decay | L2 penalty on network weights, applied during gradient-based optimization |
| Dropout | Randomly disables a fraction of neurons during each training step, preventing co-adaptation |
| Early stopping | Halts training when validation error begins increasing, even if training error continues decreasing |
| Data augmentation | Synthetically expands the effective training set (e.g., image rotations/crops) to reduce effective variance |
| Batch normalization | Normalizes layer activations, which has an incidental regularizing effect alongside its primary optimization benefits |

```mermaid
flowchart TD
    A["Training progresses
    over epochs"] --> B["Training error:
    continues decreasing"]
    A --> C["Validation error:
    decreases, then
    begins increasing"]
    C --> D["Early stopping point:
    halt training here,
    before overfitting worsens"]
```

**Key Points**

- Dropout's regularizing effect is often understood as approximating an ensemble of many smaller sub-networks (each training iteration effectively trains a different random subset of the full network), whose averaged predictions at inference time tend to generalize better than any single, fully-connected network trained without this mechanism
- Early stopping is a form of implicit regularization distinct from an explicit penalty term — it constrains the *effective* complexity a model reaches during training by limiting how long the optimization is allowed to continue fitting increasingly fine-grained (and eventually overfit) patterns in the training data

### Regularization Strength Selection

The regularization hyperparameter ($\lambda$, dropout rate, etc.) directly controls the position on the bias-variance tradeoff curve and must be tuned rather than fixed a priori.

```mermaid
flowchart LR
    A["Lambda too small
    (or zero)"] --> B["Insufficient regularization:
    high variance,
    overfitting persists"]
    C["Lambda too large"] --> D["Excessive regularization:
    high bias,
    underfitting introduced"]
    E["Lambda well-tuned"] --> F["Balanced bias-variance,
    minimized validation error"]
```

**Key Points**

- Because increasing regularization strength always reduces (or leaves unchanged) training-set fit, $\lambda$ cannot be selected by minimizing training error — this would trivially select $\lambda = 0$ — and must instead be selected via validation or cross-validation performance, as covered under model evaluation techniques
- A regularization strength that is too large can push a model from an appropriately-fit or even overfit regime into a genuinely underfit one, so regularization tuning is a two-sided search (both increasing and decreasing from a starting point), not simply "more regularization is always safer"

### Robotics-Relevant Examples

**Key Points**

- **Sensor calibration models:** a high-degree polynomial fit to calibration data (e.g., mapping raw ADC values to physical units) can achieve near-zero training error while oscillating wildly between calibration points — a clear high-variance/overfitting failure mode that regularization (or simply reducing polynomial degree) directly addresses
- **Learned dynamics models for model-based control:** an overly flexible learned dynamics model (e.g., an unregularized neural network trained on a limited number of physical trials) risks producing a model that fits observed trajectories well but generalizes poorly to control inputs or state regions not well-represented in the training trials — a particularly consequential failure mode when the learned model is used for downstream planning or control, since the model's errors propagate into the resulting actions
- **Limited training data from physical trials:** because collecting robotics training data often requires real physical experiments (slow, potentially risky, resource-intensive) rather than abundant, cheaply-obtained data, robotics learning problems are frequently in a data-limited regime where variance-related overfitting concerns are especially prominent, making regularization and careful model-complexity selection particularly important relative to domains with abundant, cheaply-collected training data

### Common Pitfalls

- **Assuming more model complexity is always better given enough data:** while more training data does generally reduce variance for a fixed model complexity, an insufficiently regularized, highly flexible model can still overfit even with substantial data if the model's capacity to memorize noise outpaces the rate at which additional data constrains it
- **Tuning regularization strength using training error:** as noted above, this trivially favors no regularization at all, since regularization by construction increases training loss relative to the unregularized objective — validation performance is the necessary criterion
- **Treating bias and variance as independently controllable without tradeoff:** most practical levers (model complexity, regularization strength, feature count) move bias and variance in opposite directions simultaneously; a change presented as "purely reducing variance" or "purely reducing bias" without acknowledging the corresponding tradeoff is typically an incomplete description of its actual effect
- **Applying uniform regularization strength across parameters with meaningfully different scales or roles:** particularly in linear models, if features are not comparably scaled before applying L1/L2 regularization, the penalty is applied unevenly relative to each feature's actual contribution, effectively regularizing large-scale features more aggressively than small-scale ones regardless of their true predictive relevance

**Related Topics**

- Model evaluation and cross-validation techniques
- Supervised learning and regression model foundations
- Neural network training and optimization techniques
- Learned dynamics models for model-based robot control
- Feature engineering and dimensionality reduction
## Statistical Estimation and Inference


### Population vs. Sample and the Estimation Problem

Statistical inference addresses how to draw conclusions about an unknown **population parameter** $\theta$ (e.g., true sensor noise variance, true model weights) using a finite **sample** of observed data $D = \{x_1, \ldots, x_n\}$. An **estimator** $\hat\theta(D)$ is a function of the sample used to approximate $\theta$; since $D$ is random, $\hat\theta$ is itself a random variable with its own distribution — the **sampling distribution**.

**Key Points**

- An estimator is a rule, not a single number; its quality is evaluated by properties of its distribution across hypothetical repeated sampling, not by its value on one particular dataset.
- Distinguishing an **estimator** (the procedure) from an **estimate** (the specific numerical output on observed data) is important for precise reasoning about statistical guarantees.

### Properties of Estimators

**Key Points**

- **Bias**: $\text{Bias}(\hat\theta) = E[\hat\theta] - \theta$. An estimator is **unbiased** if $E[\hat\theta] = \theta$ for all true $\theta$. The sample mean $\bar{x} = \frac{1}{n}\sum x_i$ is an unbiased estimator of the population mean.
- **Variance**: $\text{Var}(\hat\theta)$ measures how much the estimator fluctuates across different samples of the same size — lower variance means more consistent estimates.
- **Bias-variance tradeoff**: Mean Squared Error decomposes as $\text{MSE}(\hat\theta) = \text{Bias}(\hat\theta)^2 + \text{Var}(\hat\theta)$. A biased estimator with sufficiently lower variance can outperform an unbiased one on MSE — the same tradeoff that motivates regularization in machine learning (e.g., ridge regression deliberately introduces bias to reduce variance).
- **Consistency**: an estimator is consistent if $\hat\theta \to \theta$ in probability as $n \to \infty$ — larger samples yield more reliable estimates.
- **Efficiency**: among unbiased estimators, the one with the lowest variance is most efficient. The **Cramér-Rao lower bound** gives a theoretical floor on the variance achievable by any unbiased estimator, based on the Fisher information of the model.

**Example**

For the sample variance, the naive estimator $\frac{1}{n}\sum(x_i - \bar{x})^2$ is biased (it underestimates true variance); dividing by $n-1$ instead — **Bessel's correction** — produces an unbiased estimator: $s^2 = \frac{1}{n-1}\sum(x_i-\bar x)^2$. This correction accounts for the degree of freedom consumed by estimating $\bar x$ from the same data.

### Maximum Likelihood Estimation (MLE)

MLE selects the parameter value that makes the observed data most probable under the assumed model:

$$\hat\theta_{MLE} = \arg\max_\theta \, p(D|\theta) = \arg\max_\theta \prod_{i=1}^n p(x_i|\theta)$$

In practice, the **log-likelihood** is maximized instead, since it converts the product into a sum (avoiding numerical underflow) without changing the location of the maximum:

$$\hat\theta_{MLE} = \arg\max_\theta \sum_{i=1}^n \log p(x_i|\theta)$$

**Key Points**

- MLE is derived purely from the likelihood of the data, with no explicit prior belief about $\theta$.
- Under standard regularity conditions, MLE is asymptotically unbiased, consistent, and asymptotically efficient (achieving the Cramér-Rao bound) as $n \to \infty$, though it can be biased for finite samples (as in the sample-variance example above).
- Training a neural network by minimizing cross-entropy loss is equivalent to performing MLE under a categorical/Bernoulli likelihood model; minimizing mean squared error corresponds to MLE under a Gaussian noise assumption on the targets.
- MLE can overfit on small datasets since it has no mechanism to penalize implausible or extreme parameter values — this motivates MAP estimation and regularization.

### Maximum A Posteriori (MAP) Estimation

MAP incorporates a prior $p(\theta)$ over the parameter, combining it with the likelihood via Bayes' rule:

$$\hat\theta_{MAP} = \arg\max_\theta \, p(\theta|D) = \arg\max_\theta \, p(D|\theta)p(\theta)$$

**Key Points**

- A Gaussian prior on model weights, combined with MAP estimation, is mathematically equivalent to L2 (ridge) regularization; a Laplacian prior yields L1 (lasso) regularization — connecting Bayesian estimation directly to standard regularization techniques in machine learning.
- As the amount of data grows, the influence of the prior diminishes and MAP converges toward the MLE solution (the likelihood dominates).
- MAP produces a single point estimate of $\theta$, unlike full Bayesian inference, which retains the entire posterior distribution.

### Full Bayesian Inference

Rather than collapsing to a point estimate, full Bayesian inference retains the entire posterior distribution $p(\theta|D)$, propagating parameter uncertainty into downstream predictions:

$$p(x_{new}|D) = \int p(x_{new}|\theta)\,p(\theta|D)\,d\theta$$

**Key Points**

- This integral (marginalizing over parameter uncertainty) is often analytically intractable for complex models, motivating approximate inference techniques: variational inference (approximating the posterior with a simpler tractable distribution) and Markov Chain Monte Carlo (sampling from the posterior).
- Full Bayesian treatment is valuable in robotics and safety-critical AI because it yields calibrated uncertainty estimates (e.g., "how confident is the model in this obstacle classification"), not just a single best guess — Bayesian Neural Networks and Gaussian Processes are common practical instantiations.
- [Unverified] The practical benefit of full Bayesian inference over MAP/MLE point estimates depends on the downstream task's sensitivity to calibrated uncertainty; for many large-scale deep learning applications, the computational overhead is a significant deterrent relative to observed accuracy gains.

### Confidence Intervals and Hypothesis Testing

**Key Points**

- A **confidence interval (CI)** provides a range likely to contain the true parameter with a specified long-run frequency (e.g., a 95% CI means that if the sampling procedure were repeated many times, approximately 95% of constructed intervals would contain the true parameter — it is not a statement about the probability the true value lies in one specific computed interval).
- **Hypothesis testing** formalizes decisions between a null hypothesis $H_0$ (e.g., "this new controller has no effect on tracking error") and an alternative $H_1$, using a **test statistic** and a **p-value** — the probability of observing data as extreme as, or more extreme than, what was observed, assuming $H_0$ is true.
- **Type I error** (false positive): rejecting $H_0$ when it is true, controlled by significance level $\alpha$ (commonly 0.05). **Type II error** (false negative): failing to reject $H_0$ when it is false; **statistical power** ($1-\beta$) is the probability of correctly rejecting a false $H_0$.
- A low p-value indicates the observed data would be unlikely under $H_0$, but a p-value is not the probability that $H_0$ is true, and statistical significance does not by itself establish practical or causal significance — [Inference] common misinterpretations of p-values are a persistent source of methodological error across empirical fields, including ML benchmarking.

### Estimation in Practice: Regression as Inference

**Key Points**

- **Ordinary Least Squares (OLS)** regression, $\hat\beta = \arg\min_\beta \|y - X\beta\|^2$, is the MLE solution under the assumption of Gaussian-distributed, homoscedastic (constant-variance) errors — connecting a purely algebraic optimization problem to a probabilistic estimation framework.
- **Ridge regression** ($\ell_2$-penalized) and **Lasso** ($\ell_1$-penalized) are MAP estimates under Gaussian and Laplacian priors on $\beta$, respectively, each trading estimator bias for reduced variance and, in Lasso's case, inducing sparsity in the estimated coefficients.
- Residual analysis (checking that model residuals resemble the assumed noise distribution) is a practical diagnostic for whether the underlying estimation assumptions hold.

### Estimation Under Sequential/Streaming Data

**Key Points**

- **Recursive estimation** updates parameter estimates incrementally as new data arrives, without reprocessing the full dataset — essential in real-time robotics where sensor data streams continuously.
- The **Kalman filter** is a recursive, closed-form Bayesian estimator for linear-Gaussian systems, computing the MAP (equivalently, the posterior mean) state estimate at each timestep by combining a prediction step with a measurement update, weighted according to relative uncertainty (the Kalman gain).
- For nonlinear systems, the Extended Kalman Filter linearizes locally via a first-order Taylor expansion (using the Jacobian), while particle filters use sequential Monte Carlo sampling to represent non-Gaussian, multimodal posteriors — a common requirement in robot localization with ambiguous sensor readings.

### Diagram: Estimation Approaches Compared

```mermaid
flowchart TD
    A["Observed data D"] --> B["Likelihood p(D given theta)"]
    B --> C["MLE: maximize p(D given theta)"]
    B --> D["Add prior p(theta)"]
    D --> E["MAP: maximize p(D given theta) * p(theta)"]
    D --> F["Full Bayesian: keep entire posterior p(theta given D)"]
    C --> G["Point estimate, no uncertainty"]
    E --> H["Point estimate, prior acts as regularizer"]
    F --> I["Distribution over theta, propagate uncertainty to predictions"]
```

### Diagram: Bias-Variance Tradeoff (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Bias-Variance Tradeoff (svg_diagram)</text>
<line x1="60" y1="270" x2="460" y2="270" stroke="#999" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#999" stroke-width="1.5" />
<text x="260" y="295" text-anchor="middle" font-size="12" fill="#555">Model complexity</text>
<text x="30" y="160" text-anchor="middle" font-size="12" fill="#555" transform="rotate(-90 30 160)">Error</text>
<path d="M 70 80 Q 260 260 450 260" fill="none" stroke="#2166ac" stroke-width="2.5" />
<text x="380" y="245" font-size="12" fill="#2166ac">Bias^2 (decreasing)</text>
<path d="M 70 260 Q 260 260 450 80" fill="none" stroke="#b2182b" stroke-width="2.5" />
<text x="330" y="100" font-size="12" fill="#b2182b">Variance (increasing)</text>
<path d="M 70 180 Q 260 90 450 190" fill="none" stroke="#2b8a3e" stroke-width="3" />
<text x="330" y="150" font-size="12" fill="#2b8a3e">Total error (MSE)</text>
<line x1="260" y1="270" x2="260" y2="95" stroke="#666" stroke-width="1" stroke-dasharray="3,3" />
<text x="200" y="60" font-size="11" fill="#666">Optimal complexity</text>
</svg>

### Computational Considerations

- Closed-form MLE solutions exist only for a limited set of distribution/model combinations (e.g., Gaussian mean/variance, linear regression under Gaussian noise); most modern ML estimation relies on iterative numerical optimization (gradient descent variants) applied to the negative log-likelihood.
- Numerical stability in likelihood computation requires working in log-space; failing to do so is a common source of underflow/overflow bugs when implementing custom probabilistic models.
- [Unverified] The choice between MAP point estimation and full Bayesian/variational approaches in production robotics systems typically reflects a practical latency-versus-calibration tradeoff rather than a universal best practice.

**Related Topics**

- Kalman filters, Extended Kalman Filters, and particle filters as recursive Bayesian estimators
- Regularization (L1/L2) as MAP estimation under specific priors
- Bootstrap and resampling methods for estimating sampling distributions
- Variational inference and the evidence lower bound (ELBO)
- Cramér-Rao bound and Fisher information
- Hypothesis testing pitfalls and multiple comparisons correction
- Bayesian Neural Networks and predictive uncertainty
- Cross-validation as an empirical estimator of generalization error
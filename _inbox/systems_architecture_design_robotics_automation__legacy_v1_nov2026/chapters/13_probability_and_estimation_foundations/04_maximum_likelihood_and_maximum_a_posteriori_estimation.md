## Maximum Likelihood and Maximum A Posteriori Estimation


### Overview

Maximum Likelihood Estimation (MLE) and Maximum A Posteriori (MAP) estimation are the two most widely used *point estimation* methods for inferring unknown parameters or hidden states from noisy data. MLE chooses the parameter value that makes the observed data most probable. MAP additionally weights that choice by a prior distribution, so it is the mode of the Bayesian posterior. In robotics and automation, both methods underlie sensor calibration, system identification, scan matching, visual odometry, pose-graph SLAM, bundle adjustment, and learning-based perception.

**Key Points**

- MLE: $\hat{\theta}_{\text{ML}} = \arg\max_\theta \, p(D \mid \theta)$. It uses data only.
- MAP: $\hat{\theta}_{\text{MAP}} = \arg\max_\theta \, p(\theta \mid D)$. It uses data plus a prior.
- Under Gaussian noise, both reduce to (weighted, regularized) nonlinear least squares, which is the computational core of modern state estimators.
- MAP with a uniform (flat) prior is identical to MLE.
- Both return a single point estimate, not a full posterior. Uncertainty must be recovered separately (e.g., via the Fisher information or the Hessian at the optimum).

### Prerequisites

**Bayes' rule** relates the posterior over parameters $\theta$ given data $D$ to the likelihood and prior:

$$p(\theta \mid D) = \frac{p(D \mid \theta)\,p(\theta)}{p(D)} \propto p(D \mid \theta)\,p(\theta)$$

The **likelihood** $p(D \mid \theta)$, viewed as a function of $\theta$ with $D$ fixed, is written $\mathcal{L}(\theta; D)$. It is *not* a probability distribution over $\theta$ and need not integrate to 1.

For **i.i.d.** observations $z_1, \dots, z_N$:

$$\mathcal{L}(\theta) = \prod_{i=1}^{N} p(z_i \mid \theta)$$

### Maximum Likelihood Estimation

#### Definition

$$\hat{\theta}_{\text{ML}} = \arg\max_\theta \, \mathcal{L}(\theta) = \arg\max_\theta \, \ell(\theta), \qquad \ell(\theta) = \sum_{i=1}^{N} \log p(z_i \mid \theta)$$

Because $\log$ is monotonic, maximizing the log-likelihood $\ell(\theta)$ gives the same maximizer, while converting products to sums (better numerical stability, simpler derivatives). Equivalently, one minimizes the **negative log-likelihood (NLL)**:

$$\hat{\theta}_{\text{ML}} = \arg\min_\theta \left[-\ell(\theta)\right]$$

The stationarity condition uses the **score function**:

$$s(\theta) = \nabla_\theta \, \ell(\theta) = 0$$

#### Example 1: Gaussian Mean and Variance

For $z_i \sim \mathcal{N}(\mu, \sigma^2)$:

$$\ell(\mu, \sigma^2) = -\frac{N}{2}\log(2\pi\sigma^2) - \frac{1}{2\sigma^2}\sum_{i=1}^{N}(z_i - \mu)^2$$

Setting the partial derivatives to zero:

$$\hat{\mu}_{\text{ML}} = \frac{1}{N}\sum_{i=1}^{N} z_i, \qquad \hat{\sigma}^2_{\text{ML}} = \frac{1}{N}\sum_{i=1}^{N}(z_i - \hat{\mu}_{\text{ML}})^2$$

Note that $\hat{\sigma}^2_{\text{ML}}$ is **biased** (its expectation is $\frac{N-1}{N}\sigma^2$). The unbiased sample variance divides by $N-1$. The bias vanishes as $N \to \infty$.

**Example**

Ten stationary range readings (meters): 2.02, 1.98, 2.05, 1.97, 2.01, 2.03, 1.99, 2.00, 2.04, 1.96.

- $\hat{\mu}_{\text{ML}} = 2.005$ m
- $\hat{\sigma}^2_{\text{ML}} \approx 0.00085$ m², so $\hat{\sigma} \approx 0.029$ m

These estimates can be directly plugged into a sensor noise model (e.g., the measurement covariance $R$ of a Kalman filter).

#### Example 2: Bernoulli (Grasp Success Rate)

With $k$ successes in $N$ trials:

$$\ell(p) = k\log p + (N-k)\log(1-p) \;\Rightarrow\; \hat{p}_{\text{ML}} = \frac{k}{N}$$

With very few trials (e.g., 3 of 3 successes), $\hat{p}_{\text{ML}} = 1$, which is an overconfident conclusion. This is the classic weakness that MAP addresses.

#### Asymptotic Properties

Under regularity conditions (identifiable model, smooth likelihood, true parameter in the interior of the parameter space):

| Property | Meaning |
| --- | --- |
| Consistency | $\hat{\theta}_{\text{ML}} \to \theta_0$ in probability as $N \to \infty$ |
| Asymptotic normality | $\sqrt{N}(\hat{\theta}_{\text{ML}} - \theta_0) \to \mathcal{N}(0, I_1(\theta_0)^{-1})$ |
| Asymptotic efficiency | Attains the Cramér–Rao lower bound in the limit |
| Invariance | The MLE of $g(\theta)$ is $g(\hat{\theta}_{\text{ML}})$ |

Finite-sample behavior can differ substantially; these results are asymptotic.

**Fisher information** quantifies how much data informs the parameter:

$$I(\theta) = -\mathbb{E}\left[\nabla^2_\theta \, \ell(\theta)\right] = \mathbb{E}\left[s(\theta)\,s(\theta)^\top\right]$$

An approximate covariance of the estimate is $\text{Cov}(\hat{\theta}) \approx I(\hat{\theta})^{-1}$. In practice, the *observed* information (the negative Hessian of $\ell$ at the optimum) is commonly substituted.

### Maximum A Posteriori Estimation

#### Definition

$$\hat{\theta}_{\text{MAP}} = \arg\max_\theta \, p(\theta \mid D) = \arg\max_\theta \left[\log p(D \mid \theta) + \log p(\theta)\right]$$

The evidence $p(D)$ does not depend on $\theta$ and drops out. The objective is the log-likelihood plus a **log-prior** term that acts as a regularizer.

$$\hat{\theta}_{\text{MAP}} = \arg\min_\theta \left[\underbrace{-\log p(D \mid \theta)}_{\text{data fit}} \;\underbrace{-\;\log p(\theta)}_{\text{regularization}}\right]$$

#### Example 1: Beta–Bernoulli

Prior $p \sim \text{Beta}(\alpha, \beta)$; after $k$ successes in $N$ trials the posterior is $\text{Beta}(\alpha + k, \beta + N - k)$, whose mode is:

$$\hat{p}_{\text{MAP}} = \frac{k + \alpha - 1}{N + \alpha + \beta - 2}, \qquad (\alpha + k > 1,\; \beta + N - k > 1)$$

**Example**

Three successes in three trials with prior $\text{Beta}(2, 2)$ (mild belief that the rate is near 0.5):

$$\hat{p}_{\text{ML}} = 1.0, \qquad \hat{p}_{\text{MAP}} = \frac{3 + 2 - 1}{3 + 2 + 2 - 2} = \frac{4}{5} = 0.8$$

MAP tempers the overconfident ML result. The prior behaves like $\alpha - 1$ "pseudo-successes" and $\beta - 1$ "pseudo-failures".

#### Example 2: Gaussian–Gaussian (Scalar Fusion)

Prior $x \sim \mathcal{N}(\mu_0, \sigma_0^2)$ and measurements $z_i = x + v_i$, $v_i \sim \mathcal{N}(0, \sigma_z^2)$. The MAP estimate (which equals the posterior mean here) is:

$$\hat{x}_{\text{MAP}} = \frac{\dfrac{\mu_0}{\sigma_0^2} + \dfrac{N\bar{z}}{\sigma_z^2}}{\dfrac{1}{\sigma_0^2} + \dfrac{N}{\sigma_z^2}}$$

This is a precision-weighted average of prior mean and data mean. As $N \to \infty$, the data dominate and $\hat{x}_{\text{MAP}} \to \bar{z}$, recovering the MLE. As $\sigma_0^2 \to \infty$ (uninformative prior), MAP also converges to the MLE.

#### MAP vs. Posterior Mean

| Estimator | Definition | Optimal For |
| --- | --- | --- |
| MAP | Mode of the posterior | 0–1 loss |
| Posterior mean (MMSE) | $\mathbb{E}[\theta \mid D]$ | Squared-error loss |
| Posterior median | Median of the posterior | Absolute-error loss |

For symmetric unimodal posteriors (e.g., Gaussian), all three coincide. For skewed or multimodal posteriors they differ, and the MAP can sit at a location of low probability *mass*.

**Parameterization caveat**: unlike MLE, MAP is **not invariant** to reparameterization, because the prior density transforms with a Jacobian. The MAP of $\theta$ generally differs from the transformed MAP of $g(\theta)$.

### Connection to Least Squares and Regularization

For a measurement model $z_i = h_i(x) + v_i$ with $v_i \sim \mathcal{N}(0, \Sigma_i)$:

$$\hat{x}_{\text{ML}} = \arg\min_x \sum_{i=1}^{N} \left\| z_i - h_i(x) \right\|^2_{\Sigma_i^{-1}}$$

where $\|e\|^2_{\Sigma^{-1}} = e^\top \Sigma^{-1} e$ is the squared Mahalanobis norm. Adding a Gaussian prior $x \sim \mathcal{N}(x_0, P_0)$:

$$\hat{x}_{\text{MAP}} = \arg\min_x \left[\sum_{i=1}^{N} \left\| z_i - h_i(x) \right\|^2_{\Sigma_i^{-1}} + \left\| x - x_0 \right\|^2_{P_0^{-1}}\right]$$

| Prior on $\theta$ | Regularizer in MAP | Common Name |
| --- | --- | --- |
| Gaussian $\mathcal{N}(0, \tau^2 I)$ | $\frac{1}{2\tau^2}\|\theta\|_2^2$ | L2 / ridge / weight decay |
| Laplace | $\frac{1}{b}\|\theta\|_1$ | L1 / lasso (promotes sparsity) |
| Uniform (bounded) | 0 inside bounds, $\infty$ outside | Constrained MLE |
| Gaussian $\mathcal{N}(x_0, P_0)$ | $\frac{1}{2}\|x - x_0\|^2_{P_0^{-1}}$ | Prior factor / Tikhonov to $x_0$ |

For linear-Gaussian problems, the closed form is the **weighted (regularized) normal equations**:

$$\hat{x}_{\text{MAP}} = \left(H^\top R^{-1} H + P_0^{-1}\right)^{-1}\left(H^\top R^{-1} z + P_0^{-1} x_0\right)$$

This is exactly the batch form of the Kalman filter update and the information-filter formulation. Setting $P_0^{-1} = 0$ recovers weighted least squares (the MLE).

### Solving the Optimization

Closed-form solutions exist only for simple models. Otherwise, iterative optimization is used.

| Method | Update Idea | Notes |
| --- | --- | --- |
| Gradient ascent / descent | $\theta \leftarrow \theta - \alpha \nabla J$ | Simple; slow convergence; scales to large models |
| Newton | $\theta \leftarrow \theta - H^{-1}\nabla J$ | Quadratic convergence near optimum; needs Hessian |
| Gauss–Newton | Approximates $H \approx J^\top W J$ for least squares | Standard for SLAM and bundle adjustment |
| Levenberg–Marquardt | Damped Gauss–Newton: $(J^\top W J + \lambda I)\,\delta = -J^\top W r$ | Robust when far from optimum |
| Expectation–Maximization (EM) | Alternates expected sufficient statistics and maximization | For latent-variable models |
| Stochastic gradient methods | Mini-batch gradient estimates | Deep learning based perception |

**Gauss–Newton step** for a residual vector $r(x)$ with Jacobian $J = \partial r / \partial x$ and weight $W = \Sigma^{-1}$:

$$\left(J^\top W J\right)\delta x = -J^\top W r, \qquad x \leftarrow x \boxplus \delta x$$

For states on manifolds (rotations, poses), the update $\boxplus$ is applied on the manifold rather than by vector addition.

```mermaid
flowchart TD
    A["Model: p(z | x) and prior p(x)"] --> B["Build objective<br/>J(x) = -log p(z|x) - log p(x)"]
    B --> C["Initial guess x0"]
    C --> D["Linearize residuals<br/>compute J, r"]
    D --> E["Solve normal equations<br/>for step dx"]
    E --> F["Update x = x + dx"]
    F --> G{"Converged?<br/>|dx| or cost change small"}
    G -->|"No"| D
    G -->|"Yes"| H["Estimate x_hat"]
    H --> I["Covariance ~ (J^T W J)^-1"]
```

### Implementation Examples

#### MLE of Gaussian Sensor Noise

```python
import numpy as np

readings = np.array([2.02, 1.98, 2.05, 1.97, 2.01, 2.03, 1.99, 2.00, 2.04, 1.96])

mu_ml = readings.mean()
var_ml = readings.var(ddof=0)      # ML (biased) estimate
var_unbiased = readings.var(ddof=1)

print(f"mu_ML = {mu_ml:.4f}")
print(f"var_ML = {var_ml:.6f}, var_unbiased = {var_unbiased:.6f}")
```

#### MAP Estimation with a Gaussian Prior (Closed Form)

```python
import numpy as np

def map_gaussian_mean(z, sigma_z, mu0, sigma0):
    """MAP (= posterior mean) for a scalar with Gaussian prior and Gaussian noise."""
    n = len(z)
    prec_prior = 1.0 / sigma0**2
    prec_data = n / sigma_z**2
    return (prec_prior * mu0 + prec_data * np.mean(z)) / (prec_prior + prec_data)

z = np.array([4.8, 4.9, 4.7])
print("MLE:", z.mean())
print("MAP:", map_gaussian_mean(z, sigma_z=0.2, mu0=5.0, sigma0=0.5))
```

#### Nonlinear MLE / MAP: Circle Fit to Range-Bearing Landmarks

```python
import numpy as np
from scipy.optimize import least_squares

# Estimate 2D robot position from noisy ranges to known landmarks.
landmarks = np.array([[0.0, 0.0], [10.0, 0.0], [0.0, 10.0]])
true_pos = np.array([4.0, 3.0])
rng = np.random.default_rng(0)
sigma_r = 0.1
ranges = np.linalg.norm(landmarks - true_pos, axis=1) + rng.normal(0, sigma_r, 3)

def residuals_ml(x):
    pred = np.linalg.norm(landmarks - x, axis=1)
    return (ranges - pred) / sigma_r          # whitened residuals

# Optional Gaussian prior from odometry
x_prior, P_prior_std = np.array([4.5, 2.5]), 0.5

def residuals_map(x):
    prior_res = (x - x_prior) / P_prior_std   # whitened prior residual
    return np.concatenate([residuals_ml(x), prior_res])

x0 = np.array([5.0, 5.0])
ml = least_squares(residuals_ml, x0, method="lm")
mp = least_squares(residuals_map, x0, method="lm")

print("MLE:", ml.x)
print("MAP:", mp.x)

# Approximate covariance from Gauss-Newton Hessian: (J^T J)^-1 (residuals are whitened)
J = mp.jac
cov = np.linalg.inv(J.T @ J)
print("MAP covariance:\n", cov)
```

Whitening each residual by its standard deviation makes the sum of squares equal to the Mahalanobis cost, so the optimizer directly maximizes the (log-)likelihood or posterior.

### Applications in Robotics and Automation

- **Sensor calibration**: MLE of noise variances, biases, and scale factors from recorded static or reference data.
- **System identification**: MLE of dynamic parameters (mass, friction, motor constants) from input–output data.
- **Scan matching / ICP**: MLE of relative pose under a Gaussian correspondence noise model.
- **Bundle adjustment and visual odometry**: minimization of reprojection error is an MLE (or MAP with priors) over poses and landmarks.
- **Pose-graph SLAM and factor graphs**: the trajectory MAP estimate solves a sparse nonlinear least-squares problem, where each factor is a likelihood or prior term.
- **Fixed-lag smoothing and moving-horizon estimation**: MAP over a sliding window of states with a prior summarizing marginalized history.
- **Learning-based perception**: cross-entropy training is MLE; adding weight decay makes it MAP with a Gaussian prior.
- **Fault detection**: generalized likelihood ratio tests use MLE of fault parameters under competing hypotheses.

```mermaid
flowchart LR
    S["Sensor measurements z"] --> F1["Likelihood factors"]
    P["Prior / previous estimate"] --> F2["Prior factors"]
    M["Motion model + odometry"] --> F3["Process factors"]
    F1 --> O["Sum of weighted<br/>squared residuals"]
    F2 --> O
    F3 --> O
    O --> Opt["Nonlinear least squares<br/>(GN / LM / iSAM)"]
    Opt --> X["MAP trajectory + map"]
    Opt --> C["Uncertainty from Hessian"]
```

### Comparison: MLE vs. MAP

| Aspect | MLE | MAP |
| --- | --- | --- |
| Objective | $\log p(D \mid \theta)$ | $\log p(D \mid \theta) + \log p(\theta)$ |
| Uses prior knowledge | No | Yes |
| Small-sample behavior | High variance; can overfit or give extreme values (0 or 1) | Regularized; stabilized by the prior |
| Large-sample behavior | Consistent, asymptotically efficient | Converges to MLE as data dominate the prior |
| Reparameterization invariance | Yes | No |
| Identifiability problems | Ill-posed if the likelihood is flat | Prior can make the problem well-posed |
| Output | Point estimate | Point estimate (mode), not a full posterior |
| Typical robotics form | Weighted least squares | Regularized / prior-augmented least squares |

### Uncertainty of the Estimate

A point estimate alone is insufficient for safe autonomy. Common ways to attach uncertainty:

- **Laplace approximation**: approximate the posterior around the MAP as $\mathcal{N}\left(\hat{\theta}_{\text{MAP}}, H^{-1}\right)$, where $H = -\nabla^2 \log p(\theta \mid D)\big|_{\hat{\theta}}$.
- **Cramér–Rao bound**: $\text{Cov}(\hat{\theta}) \succeq I(\theta)^{-1}$ for unbiased estimators, giving a lower bound on achievable covariance.
- **Bootstrap**: resample data and re-estimate to obtain an empirical distribution of $\hat{\theta}$.
- **Full Bayesian inference** (MCMC or variational inference): needed when the posterior is skewed or multimodal, where the mode and local curvature can be misleading.

### Practical Considerations

**Model choice**

- The estimate is only as valid as the assumed noise model. A Gaussian likelihood is sensitive to outliers (e.g., LiDAR multipath returns, wrong feature matches). Robust losses (Huber, Cauchy, Tukey, Student-t) correspond to heavier-tailed likelihoods and are standard remedies.
- Data association errors act as gross outliers; robust kernels or switchable constraints help but do not eliminate the problem.

**Local optima and initialization**

- Nonlinear objectives are typically non-convex. Gauss–Newton and LM converge to a local optimum that depends on the initial guess. Good initialization (odometry, a coarse global method, RANSAC) is critical. Convergence behavior varies by problem.

**Observability and identifiability**

- If parameters are not identifiable from the data (e.g., unobservable gauge freedoms in SLAM or scale in monocular vision), the Hessian is singular. Priors or gauge-fixing constraints are required for a unique MAP solution.

**Prior specification**

- Choose priors from physical knowledge (parameter bounds, manufacturer specifications) or previous estimates.
- Overly tight priors bias the result; overly loose priors give little benefit. Sensitivity analysis over the prior is recommended.
- A prior that assigns zero density to the true value cannot be overridden by data.

**Numerical stability**

- Work with log-likelihoods. Use whitened residuals or Cholesky/QR factorizations instead of explicitly forming and inverting normal-equation matrices when the problem is ill-conditioned.

**Time-varying (online) settings**

- Recursive MAP under linear-Gaussian assumptions is the Kalman filter. Under nonlinearity, iterated or extended variants approximate the same MAP objective. Sliding-window optimization trades compute for accuracy.

### Common Pitfalls

- **Treating the likelihood as a probability of the parameter**: $\mathcal{L}(\theta)$ is not a density over $\theta$.
- **Using the biased ML variance with very few samples** when an unbiased estimate is needed.
- **Assuming MAP is invariant under reparameterization**: it is not.
- **Ignoring correlated noise**: the product form of the likelihood assumes conditional independence; correlated errors yield overconfident covariance.
- **Reusing data to build the prior and the likelihood**: double counting inflates confidence.
- **Trusting the local covariance at a poor local optimum**: the Hessian-based covariance describes only the neighborhood of the found solution.
- **Assuming a flat prior is "uninformative"**: a uniform prior on one parameterization is informative on another.

### Conclusion

MLE and MAP estimation turn the probabilistic modeling of sensors and dynamics into concrete optimization problems. MLE fits parameters to data alone and is consistent and asymptotically efficient, whereas MAP adds prior knowledge that regularizes small-sample and ill-posed problems while converging to the MLE as evidence accumulates. Under Gaussian assumptions both become (regularized) weighted least squares, which explains why Gauss–Newton and Levenberg–Marquardt solvers dominate practical estimation in robotics. Effective use requires careful noise modeling, robust handling of outliers, good initialization, and an explicit treatment of estimate uncertainty. Performance and convergence behavior depend on the specific model, data, and implementation.

**Related Topics**

- Bayes' Rule and Bayesian Inference
- Kalman Filter, Information Filter, and Extended/Unscented Variants
- Nonlinear Least Squares (Gauss–Newton, Levenberg–Marquardt)
- Factor Graphs and Pose-Graph SLAM Optimization
- Expectation–Maximization and Latent-Variable Models
- Robust Estimation (M-estimators, RANSAC)
- Cramér–Rao Bound and Fisher Information
- Laplace Approximation, Variational Inference, and MCMC
- Observability and Identifiability Analysis
- Sensor Calibration and System Identification
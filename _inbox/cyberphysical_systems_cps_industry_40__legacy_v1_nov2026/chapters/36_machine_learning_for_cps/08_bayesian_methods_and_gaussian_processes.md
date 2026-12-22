## Bayesian Methods and Gaussian Processes


### Introduction

**Bayesian methods** treat unknown quantities (model parameters, latent states, future observations) as random variables and update beliefs about them with data through Bayes' rule. **Gaussian Processes (GPs)** are a nonparametric Bayesian approach that places a prior directly over functions, so that predictions come with principled uncertainty estimates.

Bayes' rule for parameters $\theta$ and data $\mathcal D$:

$$p(\theta\mid\mathcal D)=\frac{p(\mathcal D\mid\theta)\,p(\theta)}{p(\mathcal D)},\qquad p(\mathcal D)=\int p(\mathcal D\mid\theta)\,p(\theta)\,d\theta$$

where $p(\theta)$ is the **prior**, $p(\mathcal D\mid\theta)$ the **likelihood**, $p(\theta\mid\mathcal D)$ the **posterior**, and $p(\mathcal D)$ the **marginal likelihood (evidence)**. Predictions average over the posterior instead of using a single point estimate:

$$p(y_*\mid x_*,\mathcal D)=\int p(y_*\mid x_*,\theta)\,p(\theta\mid\mathcal D)\,d\theta$$

In Cyber-Physical Systems (CPS) and Industry 4.0, uncertainty is central: sensors are noisy, labeled faults are scarce, physical parameters drift, and decisions (maintenance, setpoint changes, shutdowns) carry asymmetric costs. Bayesian methods provide calibrated uncertainty, a natural way to inject physical prior knowledge, and principled sequential updating as data arrives.

| CPS Application | Task | Typical Bayesian Method |
| --- | --- | --- |
| Soft sensors and surrogate models of simulators | Regression with uncertainty | GP regression, sparse GPs |
| Digital-twin calibration | Parameter inference | Bayesian calibration (Kennedy–O'Hagan), MCMC, variational inference |
| Process parameter optimization (recipes, tuning controllers) | Sample-efficient optimization | Bayesian optimization with a GP surrogate |
| Remaining Useful Life (RUL) estimation | Degradation modeling with uncertainty | GP degradation models, Bayesian state-space and particle filters |
| State estimation and sensor fusion | Filtering | Kalman filter (Bayesian recursive estimation), particle filters |
| Fault diagnosis with little data | Classification | Bayesian logistic regression, GP classification, Bayesian networks |
| Anomaly detection | Novelty scoring | GP predictive variance, Bayesian mixture models |
| Reliability and failure-rate estimation | Small-sample inference | Conjugate Bayesian models (Gamma–Poisson, Beta–Binomial) |
| Hierarchical fleet modeling | Sharing strength across machines | Hierarchical (multilevel) Bayesian models |
| Safe exploration in learning-based control | Constraint-aware learning | GP-based safe Bayesian optimization, GP model predictive control |

**Key Points**

- Bayesian inference returns a distribution, not a point value, which supports risk-aware decisions through expected-cost minimization.
- GPs give closed-form predictive means and variances for regression with Gaussian noise, but exact inference costs $O(n^3)$ time and $O(n^2)$ memory, so sparse approximations are needed beyond a few thousand points.
- The kernel (covariance function) encodes assumptions such as smoothness, periodicity, and length scale, so kernel design is the main modeling decision.
- Posterior uncertainty is only as trustworthy as the model: misspecified priors, kernels, or likelihoods can give confident but wrong predictions. Calibration must be checked empirically on held-out data.
- Sensor data is grouped and time-ordered, so validation must be group-aware or time-aware, even for Bayesian models.
- Bounded stationary kernels revert to the prior mean away from the data, so GPs do not extrapolate trends unless the mean function or kernel encodes them.

---

### Bayesian Modeling Workflow for CPS

```mermaid
flowchart LR
    A["Define decision, loss, and quantities of interest"] --> B["Specify generative model: likelihood and priors"]
    B --> C["Prior predictive checks"]
    C --> D["Inference: closed form, MCMC, or variational"]
    D --> E["Diagnostics: convergence, effective sample size"]
    E --> F["Posterior predictive checks and calibration on held-out groups"]
    F --> G{"Model adequate?"}
    G -->|"No"| B
    G -->|"Yes"| H["Decision: expected-loss minimization"]
    H --> I["Deployment: edge or cloud"]
    I --> J["Sequential updating and drift monitoring"]
    J --> D
```

---

### Foundations of Bayesian Inference

#### Frequentist vs. Bayesian Estimation

| Aspect | Maximum Likelihood / Frequentist | Bayesian |
| --- | --- | --- |
| Parameters | Fixed unknown constants | Random variables with distributions |
| Output | Point estimate and confidence interval | Full posterior distribution |
| Prior knowledge | Not formally included (regularization is related) | Encoded in the prior |
| Interval meaning | Coverage over repeated experiments | Probability statement given data and model |
| Small data | Estimates can be unstable | Priors regularize |
| Computation | Optimization | Integration or sampling |

**MAP estimation** maximizes the posterior, $\hat\theta_{MAP}=\arg\max_\theta[\log p(\mathcal D\mid\theta)+\log p(\theta)]$. A Gaussian prior gives L2 (ridge) regularization and a Laplace prior gives L1 (lasso) regularization, which links Bayesian and regularized estimation.

#### Conjugate Priors

A prior is **conjugate** to a likelihood when the posterior stays in the same family, which gives closed-form updates.

| Likelihood | Conjugate Prior | Posterior Update | CPS Use |
| --- | --- | --- | --- |
| Bernoulli / Binomial | Beta$(a,b)$ | Beta$(a+k,\,b+n-k)$ | Defect rate, probability of fault per cycle |
| Poisson | Gamma$(a,b)$ | Gamma$(a+\sum x_i,\,b+n)$ | Failure or alarm counts per period |
| Exponential | Gamma | Gamma | Time between failures |
| Gaussian (known variance) | Gaussian | Gaussian with precision-weighted mean | Sensor offset estimation |
| Gaussian (unknown variance) | Normal–Inverse-Gamma | Same family | Process mean and variance |
| Multinomial | Dirichlet | Dirichlet | Distribution over machine states or fault types |

**Example (small-sample defect rate).** With a Beta$(1,19)$ prior (prior mean 5%) and 2 defects in 40 inspected units, the posterior is Beta$(3,57)$, whose mean is $3/60=5\%$. With more data the likelihood dominates the prior. Because the posterior is a full distribution, the probability that the defect rate exceeds a tolerance can be computed directly.

#### Posterior Summaries and Decisions

- **Credible interval**: a central or highest-density interval containing a stated posterior probability mass (for example 90%).
- **Posterior predictive distribution**: distribution of future observations given data, including parameter uncertainty and observation noise.
- **Bayes decision rule**: choose action $a$ minimizing posterior expected loss $E_{\theta\mid\mathcal D}[L(a,\theta)]$. For a missed-fault cost $c_{FN}$ and a false-alarm cost $c_{FP}$, flag a fault when the posterior fault probability $p$ exceeds:

$$t^{*}=\frac{c_{FP}}{c_{FP}+c_{FN}}$$

- **Bayes factors and model comparison**: compare models through marginal likelihoods $p(\mathcal D\mid M)$. These are sensitive to prior choices, so cross-validated predictive scores (LOO-CV, WAIC) are common complements.

#### Bayesian Linear Regression

For $y=w^\top\phi(x)+\varepsilon$, $\varepsilon\sim\mathcal N(0,\sigma^2)$, and prior $w\sim\mathcal N(0,\tau^2I)$, the posterior is Gaussian:

$$p(w\mid\mathcal D)=\mathcal N(m_N,S_N),\quad S_N=\Big(\tfrac{1}{\tau^2}I+\tfrac{1}{\sigma^2}\Phi^\top\Phi\Big)^{-1},\quad m_N=\tfrac{1}{\sigma^2}S_N\Phi^\top y$$

and the predictive distribution at $x_*$ is $\mathcal N\big(m_N^\top\phi_*,\ \sigma^2+\phi_*^\top S_N\phi_*\big)$. The second term in the variance is the **epistemic** (parameter) uncertainty, which shrinks with more data, and $\sigma^2$ is the **aleatoric** (observation noise) component, which does not. This is equivalent to a GP with a linear kernel.

#### Epistemic vs. Aleatoric Uncertainty

| Type | Source | Reducible with more data? | CPS Example |
| --- | --- | --- | --- |
| Epistemic | Limited data, model ignorance | Yes | Few measurements at an unseen operating point |
| Aleatoric | Inherent randomness, sensor noise | No | Measurement noise on a thermocouple |

Separating them guides action: high epistemic uncertainty suggests collecting data or deferring to a human, and high aleatoric uncertainty suggests tolerating or filtering the noise.

---

### Approximate Bayesian Inference

Most non-conjugate models have no closed-form posterior.

| Method | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Laplace approximation | Gaussian centered at the MAP with covariance from the inverse Hessian | Fast, simple | Poor for skewed or multimodal posteriors |
| MCMC (Metropolis–Hastings, Gibbs) | Samples from the posterior via a Markov chain | Asymptotically exact | Slow mixing in high dimension |
| Hamiltonian Monte Carlo (HMC) and NUTS | Gradient-guided proposals | Efficient in moderate dimension | Needs differentiable models, tuning handled by NUTS |
| Sequential Monte Carlo / particle filters | Weighted particles propagated through time | Online, nonlinear state-space | Particle degeneracy, curse of dimensionality |
| Variational inference (VI) | Optimize a tractable $q(\theta)$ to minimize $\text{KL}(q\,\Vert\,p)$ | Scales to large data | Underestimates posterior variance (mode-seeking), bias from the chosen family |
| Stochastic-gradient VI, amortized VI | Minibatch ELBO optimization, inference networks | Large-scale and deep models | Approximation quality varies |
| Expectation propagation (EP) | Moment matching of local factors | Accurate for some GP classification models | Convergence not guaranteed |
| Approximate Bayesian Computation (ABC) | Simulate and accept parameters whose simulations match data | Likelihood-free, works with simulators | Needs summary statistics, can be costly |
| Deep ensembles, MC dropout, SWAG | Practical uncertainty for neural networks | Easy to deploy | Approximate, often under-dispersed |

The **evidence lower bound (ELBO)** used in VI:

$$\log p(\mathcal D)\ \ge\ E_{q(\theta)}[\log p(\mathcal D\mid\theta)]-\text{KL}\big(q(\theta)\,\Vert\,p(\theta)\big)$$

**MCMC diagnostics** (all important before trusting results): trace plots, the potential scale reduction factor $\hat R$ (values near 1 across several chains), effective sample size (ESS), divergence counts in HMC, and energy diagnostics. Exact thresholds are conventions, and the documentation of the chosen library gives current guidance.

**Probabilistic programming tools** include PyMC, Stan (CmdStanPy, brms), NumPyro, Pyro, TensorFlow Probability, and Turing.jl. APIs and defaults change between versions, so check the installed version's documentation.

---

### Gaussian Processes

#### Definition

A **Gaussian process** is a collection of random variables, any finite subset of which has a joint Gaussian distribution. It is fully specified by a mean function $m(x)$ and a covariance (kernel) function $k(x,x')$:

$$f(x)\sim\mathcal{GP}\big(m(x),\,k(x,x')\big)$$

For inputs $X=\{x_1,\dots,x_n\}$, the function values are $f\sim\mathcal N(m(X),K)$ with $K_{ij}=k(x_i,x_j)$. Equivalent views include: an infinite-dimensional Bayesian linear model, a distribution over functions, and the limit of infinitely wide neural networks under suitable priors.

#### GP Regression

With observations $y=f(X)+\varepsilon$, $\varepsilon\sim\mathcal N(0,\sigma_n^2I)$ and a zero-mean prior, the posterior predictive at test inputs $X_*$ is Gaussian:

$$\mu_*=K_{*}^\top\big(K+\sigma_n^2I\big)^{-1}y$$



$$\Sigma_*=K_{**}-K_{*}^\top\big(K+\sigma_n^2I\big)^{-1}K_{*}$$

where $K_*=k(X,X_*)$ and $K_{**}=k(X_*,X_*)$. The variance of a noisy future observation adds $\sigma_n^2$ to the diagonal of $\Sigma_*$. The mean is a weighted sum of kernels centered on the training points (the same form as kernel ridge regression), and the covariance is the extra ingredient that expresses uncertainty.

Numerically, compute through the **Cholesky factorization** $K+\sigma_n^2I=LL^\top$ and solve triangular systems instead of explicit inversion. Add a small "jitter" to the diagonal for stability.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-labelledby="gpt gpd">
<title id="gpt">GP Regression: Posterior Mean and Uncertainty Band (svg_diagram)</title>
<desc id="gpd">A smooth posterior mean curve passing near five observed points, with a shaded uncertainty band that is narrow near the data and widens away from the data.</desc>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">GP Regression: Posterior Mean and Uncertainty Band (svg_diagram)</text>
<line x1="60" y1="330" x2="720" y2="330" stroke="#333333" stroke-width="2" />
<line x1="60" y1="330" x2="60" y2="50" stroke="#333333" stroke-width="2" />
<text x="390" y="362" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Input x (for example operating condition)</text>
<text x="20" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222" transform="rotate(-90 20 190)">Output f(x)</text>
<path d="M60,200 C100,190 140,150 190,140 C240,130 270,185 320,205 C370,225 400,150 450,120 C500,95 540,140 590,160 C640,175 680,170 720,165 L720,285 C680,290 640,300 590,285 C540,265 500,225 450,200 C400,225 370,300 320,295 C270,290 240,225 190,215 C140,230 100,265 60,280 Z" fill="#1f77b4" fill-opacity="0.18" stroke="none" />
<path d="M60,240 C100,228 140,182 190,178 C240,172 270,240 320,250 C370,262 400,185 450,160 C500,160 540,200 590,222 C640,238 680,232 720,225" fill="none" stroke="#1f77b4" stroke-width="3" />
<circle cx="190" cy="178" r="6" fill="#d62728" />
<circle cx="320" cy="250" r="6" fill="#d62728" />
<circle cx="450" cy="160" r="6" fill="#d62728" />
<circle cx="140" cy="190" r="6" fill="#d62728" />
<circle cx="590" cy="222" r="6" fill="#d62728" />
<text x="575" y="80" font-family="sans-serif" font-size="13" fill="#1f77b4">Posterior mean</text>
<text x="575" y="100" font-family="sans-serif" font-size="13" fill="#5a8fc0">Shaded: credible band</text>
<text x="575" y="120" font-family="sans-serif" font-size="13" fill="#d62728">Red dots: observations</text>
<text x="60" y="50" font-family="sans-serif" font-size="12" fill="#444444">Band is narrow near data and widens away from it (illustrative schematic)</text>
</svg>

#### Marginal Likelihood and Hyperparameter Learning

Kernel hyperparameters $\theta$ (length scales, signal variance, noise variance) are commonly fit by maximizing the **log marginal likelihood**:

$$\log p(y\mid X,\theta)=-\tfrac12y^\top(K_\theta+\sigma_n^2I)^{-1}y-\tfrac12\log\big|K_\theta+\sigma_n^2I\big|-\tfrac n2\log2\pi$$

The three terms are a data-fit term, a complexity penalty (the log-determinant), and a constant. This built-in Occam's razor makes GPs resistant to overfitting, but the objective is nonconvex, so use several restarts. With few data points, hyperparameters can be poorly identified, and a fully Bayesian treatment (priors on hyperparameters with MCMC) or informative priors (for example on the length scale and noise) can stabilize results. This is **type-II maximum likelihood** (empirical Bayes), and it ignores hyperparameter uncertainty.

#### Kernels (Covariance Functions)

The kernel states what "similar inputs give similar outputs" means. Validity requires the Gram matrix to be symmetric positive semi-definite.

| Kernel | Formula | Properties | CPS Use |
| --- | --- | --- | --- |
| Squared exponential (RBF) | $\sigma_f^2\exp\!\big(-\tfrac{\lVert x-x'\rVert^2}{2\ell^2}\big)$ | Infinitely differentiable, very smooth | Smooth physical responses, surrogate models |
| Matérn ($\nu=3/2,\,5/2$) | $\sigma_f^2\big(1+\tfrac{\sqrt5 r}{\ell}+\tfrac{5r^2}{3\ell^2}\big)e^{-\sqrt5 r/\ell}$ for $\nu=5/2$, $r=\lVert x-x'\rVert$ | Finite smoothness, less over-smooth | Noisy real-world signals, a common default |
| Rational quadratic | $\sigma_f^2\big(1+\tfrac{r^2}{2\alpha\ell^2}\big)^{-\alpha}$ | Mixture of length scales | Multi-scale behavior |
| Periodic | $\sigma_f^2\exp\!\big(-\tfrac{2\sin^2(\pi r/p)}{\ell^2}\big)$ | Exactly periodic with period $p$ | Daily or per-revolution cycles |
| Locally periodic | Periodic × RBF | Slowly changing periodic pattern | Drifting cycles |
| Linear | $\sigma_b^2+\sigma_v^2\,(x-c)(x'-c)$ | Bayesian linear regression | Trends |
| White noise | $\sigma_n^2\delta_{xx'}$ | Independent noise | Measurement noise term |
| ARD (automatic relevance determination) | Separate length scale $\ell_d$ per input dimension | Large $\ell_d$ means feature $d$ is irrelevant | Input relevance screening |

**Kernel composition.** Sums model additive effects (for example trend + seasonality + noise), and products model interactions or modulation (for example periodic × RBF for a drifting cycle). Kernels over different inputs can be combined (one kernel for process variables, another for time).

**Stationarity.** Kernels that depend only on $x-x'$ are stationary. Industrial data with regime changes often needs non-stationary structure, handled by input warping, change-point kernels, or separate GPs per regime.

**Mean functions.** A GP with a zero mean reverts to zero far from data. Use a parametric mean (linear trend, physics-based baseline) so that the GP models only the residual. This is the standard remedy for extrapolation: the physics model supplies the trend and the GP captures the discrepancy.

#### Computational Complexity

| Operation | Exact GP Cost |
| --- | --- |
| Training (Cholesky) | $O(n^3)$ time, $O(n^2)$ memory |
| Predictive mean | $O(n)$ per test point after precomputation |
| Predictive variance | $O(n^2)$ per test point (or $O(n)$ with cached factors in some forms) |
| Hyperparameter gradient step | $O(n^3)$ per iteration |

Exact GPs are practical up to roughly a few thousand to ten thousand points on CPUs, and larger with GPU or structured methods [Inference: depends on hardware and implementation].

#### Scalable GP Approximations

| Approach | Idea | Notes |
| --- | --- | --- |
| Inducing-point sparse GPs (FITC, VFE/SVGP) | Summarize data through $m\ll n$ pseudo-inputs, cost $O(nm^2)$ | Variational versions (VFE, SVGP) have principled bounds and support minibatches |
| Kronecker / structured kernels | Exploit grid-structured inputs | Exact and fast for grid data |
| KISS-GP / structured kernel interpolation | Interpolate on a grid with fast matrix algebra | Fast for low-dimensional inputs |
| Random Fourier features | Explicit finite basis approximating a stationary kernel | Turns the GP into Bayesian linear regression |
| Local GPs / mixture of experts | Separate GPs per region | Handles non-stationarity and large $n$ |
| Conjugate-gradient and Lanczos methods (GPyTorch) | Iterative solvers with GPU matrix products | Avoids Cholesky |
| State-space (Kalman) formulation of 1-D GPs | Exact inference in $O(n)$ for Matérn-type kernels in time | Ideal for time series |

The sparse-GP variance can be underestimated in some approximations (for example FITC), so verify calibration against an exact GP on a subset when possible.

#### Noise Models and Extensions

- **Heteroscedastic GPs**: input-dependent noise $\sigma_n^2(x)$, important when sensor noise varies with operating conditions.
- **Student-$t$ likelihood**: robustness to outliers and sensor spikes, at the cost of non-conjugate inference.
- **Multi-output GPs**: coregionalization (linear model of coregionalization) and multi-task kernels share information across related outputs (for example several quality variables or sensors).
- **Input noise and uncertain inputs**: propagate input uncertainty through the GP using moment matching or sampling.
- **Derivative observations**: GPs can condition on gradient information, since derivatives of a GP are also GPs.
- **Physics-informed GPs**: encode linear differential equations in the kernel (the kernel is derived from the governing operator) or constrain predictions with known boundary conditions.
- **Deep kernel learning and deep GPs**: learn feature maps with neural networks before applying a GP kernel. This increases flexibility but reduces the clean uncertainty interpretation, so verify calibration.

#### GP Classification

For binary labels, a latent function $f$ is passed through a link such as the logistic or probit function: $p(y=1\mid f)=\sigma(f)$. The posterior over $f$ is non-Gaussian, so inference uses Laplace approximation, expectation propagation, or variational methods. GP classifiers provide probabilistic outputs that reflect distance from training data (probabilities return toward the prior far from data), which is a useful property for novelty-aware fault diagnosis, but cost is $O(n^3)$ like regression.

---

### Bayesian Optimization with Gaussian Processes

Bayesian optimization (BO) finds the optimum of an expensive black-box function (a process recipe, controller gains, a simulation-based design) with few evaluations.

**Loop**

1. Fit a GP to the evaluations so far.
2. Maximize an **acquisition function** $\alpha(x)$ that balances exploration and exploitation.
3. Evaluate the true function at the chosen point and update the GP.

| Acquisition | Idea | Notes |
| --- | --- | --- |
| Probability of Improvement (PI) | Probability of exceeding the current best | Tends to over-exploit |
| Expected Improvement (EI) | Expected amount of improvement | Common default |
| Upper/Lower Confidence Bound (UCB/LCB) | $\mu(x)+\beta\sigma(x)$ | Explicit exploration parameter $\beta$ |
| Thompson sampling | Sample a function from the posterior and optimize it | Natural for batch evaluation |
| Knowledge Gradient, Entropy Search, Max-value Entropy Search | Information-theoretic criteria | Costlier, strong for noisy evaluations |
| Batch and parallel variants (qEI, local penalization) | Choose several points at once | Needed when experiments run in parallel |

For minimization with posterior mean $\mu$, std $\sigma$, and incumbent best $f^{+}$, expected improvement is:

$$\text{EI}(x)=(f^{+}-\mu-\xi)\,\Phi(z)+\sigma\,\phi(z),\qquad z=\frac{f^{+}-\mu-\xi}{\sigma}$$

with $\Phi,\phi$ the standard normal CDF and PDF and $\xi\ge0$ an exploration margin.

**Industrial extensions**

- **Constrained BO**: model constraint functions (quality limits, safety margins) with additional GPs and use constrained acquisition functions.
- **Safe BO**: explore only points with high confidence of satisfying safety constraints (SafeOpt-style methods rely on assumptions such as smoothness bounds, which must be validated).
- **Multi-objective BO**: approximate Pareto fronts (for example quality vs. energy vs. throughput).
- **Multi-fidelity BO**: combine cheap simulations with expensive physical experiments.
- **High-dimensional BO**: use random embeddings, trust regions, or additive structure, because plain GP-BO degrades beyond roughly tens of dimensions [Inference: widely reported, problem-dependent].
- **Noisy and heteroscedastic evaluations**: use noise-aware acquisition and replicated measurements.
- **Mixed and categorical variables**: specialized kernels or tree-based surrogates.

```mermaid
flowchart TD
    A["Initial design: Latin hypercube or Sobol points"] --> B["Run experiment or simulation"]
    B --> C["Fit GP surrogate: objective and constraints"]
    C --> D["Maximize acquisition function"]
    D --> E["Safety and feasibility check"]
    E --> F["Next experiment"]
    F --> B
    C --> G{"Budget exhausted or converged?"}
    G -->|"Yes"| H["Recommend best feasible setting with uncertainty"]
    G -->|"No"| D
```

---

### Bayesian State Estimation and Time-Series Models

#### Recursive Bayesian Estimation

For a state-space model $x_t\sim p(x_t\mid x_{t-1})$, $y_t\sim p(y_t\mid x_t)$, the filtering distribution follows two steps:

$$\text{Predict: } p(x_t\mid y_{1:t-1})=\int p(x_t\mid x_{t-1})\,p(x_{t-1}\mid y_{1:t-1})\,dx_{t-1}$$



$$\text{Update: } p(x_t\mid y_{1:t})\propto p(y_t\mid x_t)\,p(x_t\mid y_{1:t-1})$$

| Filter | Model Assumptions | Notes |
| --- | --- | --- |
| Kalman filter | Linear dynamics, Gaussian noise | Exact, $O(d^3)$ per step, runs on edge devices |
| Extended Kalman filter (EKF) | Smooth nonlinearities, linearized | Can diverge with strong nonlinearity |
| Unscented Kalman filter (UKF) | Sigma-point propagation | Often more accurate than EKF without Jacobians |
| Particle filter | Arbitrary nonlinearity and noise | Needs many particles in high dimensions |
| Rao–Blackwellized particle filter | Analytical marginalization of a linear-Gaussian part | Reduces variance |
| Smoothers (RTS, particle smoothers) | Use future data too | Offline analysis, parameter learning |

The Kalman filter is the Bayesian estimator for linear-Gaussian systems, and a 1-D GP with a Matérn-type kernel is equivalent to a linear stochastic differential equation, which makes GP regression on time series solvable with a Kalman smoother in linear time.

#### Bayesian Structural Time Series and Degradation Models

- **Bayesian structural time series** decompose a series into trend, seasonality, and regression components with posterior inference.
- **GP degradation models** fit health indicators over time with kernels such as Matérn plus linear or exponential trends, and extrapolate to a failure threshold, which yields a distribution over crossing time (RUL distribution).
- **Wiener and gamma degradation processes** with Bayesian parameter updating handle monotone wear, with the gamma process guaranteeing monotone increments.
- **Hierarchical degradation models** share priors across units of the same type, so a new machine with little data borrows strength from the fleet.

RUL is the distribution of the first-passage time to a failure threshold, so a point estimate without a credible interval is hard to act on. Sample trajectories from the posterior and record threshold crossing times to estimate that distribution. Extrapolation uncertainty from the kernel and mean function dominates RUL uncertainty, so test the choice on run-to-failure histories when available.

---

### Hierarchical (Multilevel) Bayesian Models

CPS data is naturally grouped (sensors within machines, machines within lines, lines within plants). A hierarchical model gives each group its own parameters drawn from a shared population distribution:

$$y_{ij}\sim\mathcal N(\mu_j,\sigma^2),\qquad \mu_j\sim\mathcal N(\mu_0,\tau^2),\qquad \mu_0,\tau,\sigma\sim\text{hyperpriors}$$

The data decide how much groups are **partially pooled**: with little data, a machine's estimate shrinks toward the fleet mean, and with much data it follows its own measurements. This sits between **complete pooling** (one model for all machines, which ignores differences) and **no pooling** (separate models, which overfit small groups).

| Strategy | Behavior | Risk |
| --- | --- | --- |
| Complete pooling | One shared parameter set | Misses machine-specific behavior |
| No pooling | Independent per-machine fits | High variance for machines with little data |
| Partial pooling (hierarchical) | Shrinkage toward population | Needs correct group structure, sampler tuning |

Hierarchical GPs and multi-task GPs extend the same idea to functions, which is useful for transferring knowledge to a new machine from a fleet while still adapting to its own signature.

---

### Bayesian Networks and Probabilistic Graphical Models

A **Bayesian network** is a directed acyclic graph where each node has a conditional probability distribution given its parents, and the joint distribution factorizes:

$$p(x_1,\dots,x_n)=\prod_{i=1}^{n}p\big(x_i\mid\text{pa}(x_i)\big)$$

CPS uses include:

- **Fault diagnosis and root-cause analysis**: nodes for components, sensors, and symptoms. Observing symptoms updates the posterior over faults (diagnostic reasoning), and domain experts can specify structure and priors when data is scarce.
- **Reliability and risk modeling**: fault-tree and bow-tie analyses can be translated into Bayesian networks, which handle dependencies and evidence updating better than static fault trees.
- **Dynamic Bayesian networks (DBNs)**: temporal extensions generalizing HMMs and Kalman filters.
- **Causal reasoning**: structure learning from data is difficult and assumption-heavy, and a learned or expert-specified DAG does not guarantee causal validity without further assumptions or interventions [Inference].

Exact inference (variable elimination, junction tree) is exponential in treewidth in general, so large networks use approximate inference (loopy belief propagation, sampling).

---

### Bayesian Deep Learning and Uncertainty for Neural Models

| Approach | Description | Caveat |
| --- | --- | --- |
| Bayesian neural networks (BNNs) | Distributions over weights, approximated via VI or MCMC | Expensive, approximation quality varies |
| Deep ensembles | Several independently trained networks | Strong practical baseline, often under-dispersed under shift |
| MC dropout | Dropout at inference, averaging predictions | Approximation properties depend on setup |
| Last-layer Laplace / Bayesian last layer | Bayesian treatment of final layer only | Cheap, captures part of the uncertainty |
| Evidential / prior networks | Network outputs distribution parameters | Calibration claims need validation |
| Deep kernel learning | Neural feature extractor plus GP | Feature collapse can hurt uncertainty |
| Neural processes | Learn a distribution over functions from data sets | Underfit in some regimes |

For CPS, a GP or Bayesian linear model on engineered features is often more reliable with small data. Neural uncertainty methods become attractive when raw signals or images are the input and data is plentiful. In all cases, test uncertainty quality under distribution shift, not only in-distribution.

---

### Evaluating Uncertainty: Calibration and Scoring

A predictive distribution is good only if it is both accurate and honest about its uncertainty.

| Metric | Description |
| --- | --- |
| Negative log predictive density (NLPD) | $-\log p(y_*\mid x_*,\mathcal D)$, rewards sharp and correct distributions, strongly penalizes overconfidence |
| Continuous Ranked Probability Score (CRPS) | Compares the full predictive CDF with the observation, robust to heavy tails |
| Prediction-interval coverage (PICP) | Fraction of observations inside nominal central intervals (for example 90%) |
| Mean interval width (sharpness) | Narrower is better provided coverage holds |
| Calibration curve (quantile reliability) | Empirical vs. nominal quantile frequencies |
| Standardized residuals | $z=(y-\mu)/\sigma$ should look standard normal for a calibrated Gaussian model |
| Expected Calibration Error (classification) | Gap between confidence and accuracy over bins |
| Brier score, log loss | Probabilistic classification quality |
| Selective prediction / rejection curves | Error rate as low-confidence samples are rejected |

Evaluate on **held-out groups (machines, batches) and later time periods**, since overlapping windows from one recording make in-sample coverage look excellent. Poor coverage on new machines suggests missing hierarchical structure or shortcuts. Recalibrate with conformal prediction or recalibration maps when needed, remembering that exchangeability assumptions may fail for time series and shifting data.

---

### Practical Implementation

#### Example: Conjugate Bayesian Update for Defect Rate and a Cost-Based Decision

```python
import numpy as np
from scipy import stats

# Prior: mean defect rate 5%, weak confidence (equivalent to 20 prior inspections)
a0, b0 = 1.0, 19.0
inspected, defects = 40, 2

a1, b1 = a0 + defects, b0 + inspected - defects
post = stats.beta(a1, b1)

lo, hi = post.interval(0.90)
tol = 0.08
print("posterior mean: %.3f" % post.mean())
print("90%% credible interval: (%.3f, %.3f)" % (lo, hi))
print("P(rate > %.2f) = %.3f" % (tol, post.sf(tol)))

# Decision: stop the line if P(rate > tol) exceeds t*
c_fn, c_fp = 9.0, 1.0           # cost of missing a bad lot vs. a false stop
t_star = c_fp / (c_fp + c_fn)
print("stop line:", post.sf(tol) > t_star)
```

**Output**

With these inputs the posterior is Beta(3, 57), so the posterior mean is 0.05. The probability of exceeding the tolerance is small, and the decision depends on the chosen costs. The code illustrates how a full posterior supports probability statements and cost-based decisions that a point estimate cannot.

#### Example: GP Regression with a Composite Kernel and Calibration Check

The code builds a synthetic soft-sensor problem with batch-level structure, fits an exact GP with an ARD Matérn kernel plus a noise term, and evaluates NLPD and interval coverage on held-out batches.

```python
import numpy as np
from scipy.stats import norm
from sklearn.gaussian_process import GaussianProcessRegressor
from sklearn.gaussian_process.kernels import ConstantKernel as C, Matern, WhiteKernel
from sklearn.model_selection import GroupShuffleSplit
from sklearn.preprocessing import StandardScaler

rng = np.random.default_rng(0)
rows = []
for b in range(30):
    n = 60
    off = rng.normal(0, 1.0)
    temp = rng.normal(180, 5, n) + off
    pres = rng.normal(2.0, 0.2, n)
    speed = rng.normal(1500, 50, n)
    q = (0.04 * temp + 3.0 * pres + 0.0004 * (temp - 180) ** 2
         + rng.normal(0, 0.3, n))
    rows.append(np.column_stack([temp, pres, speed, q, np.full(n, b)]))
D = np.vstack(rows)
X, y, groups = D[:, :3], D[:, 3], D[:, 4]

gss = GroupShuffleSplit(n_splits=1, test_size=0.3, random_state=0)
tr, te = next(gss.split(X, y, groups))

sx, sy = StandardScaler().fit(X[tr]), StandardScaler().fit(y[tr, None])
Xtr, Xte = sx.transform(X[tr]), sx.transform(X[te])
ytr = sy.transform(y[tr, None]).ravel()

# Subsample for an exact GP (O(n^3))
idx = rng.choice(len(tr), size=600, replace=False)

kernel = (C(1.0, (1e-2, 1e2))
          * Matern(length_scale=[1.0, 1.0, 1.0], length_scale_bounds=(1e-2, 1e2), nu=2.5)
          + WhiteKernel(noise_level=0.1, noise_level_bounds=(1e-4, 1e0)))
gp = GaussianProcessRegressor(kernel=kernel, normalize_y=False,
                              n_restarts_optimizer=5, random_state=0)
gp.fit(Xtr[idx], ytr[idx])
print("learned kernel:", gp.kernel_)

mu, std = gp.predict(Xte, return_std=True)       # std includes the WhiteKernel noise
mu_o = sy.inverse_transform(mu[:, None]).ravel()
std_o = std * sy.scale_[0]
yte = y[te]

nlpd = -norm.logpdf(yte, loc=mu_o, scale=std_o).mean()
cover90 = np.mean(np.abs(yte - mu_o) <= 1.645 * std_o)
rmse = np.sqrt(np.mean((yte - mu_o) ** 2))
print("held-out-batch RMSE=%.3f  NLPD=%.3f  90%% coverage=%.3f" % (rmse, nlpd, cover90))
```

**Output**

Exact values depend on the seed and library versions. The learned ARD length scales should be short for `temp` and `pres` (the informative inputs) and long for `speed` (which does not enter the generating function), and the noise level should approach the injected noise ($\sigma=0.3$ in original units). Coverage on held-out batches is often below the nominal 90% when batch-level offsets are not modeled, which illustrates why group-aware evaluation matters. Adding batch-level structure (a hierarchical or multi-task formulation) typically repairs this.

#### Example: Bayesian Optimization of a Process Parameter

```python
import numpy as np
from scipy.stats import norm
from sklearn.gaussian_process import GaussianProcessRegressor
from sklearn.gaussian_process.kernels import ConstantKernel as C, Matern, WhiteKernel

rng = np.random.default_rng(1)

def run_process(x):                          # expensive experiment (noisy), minimize
    return (x - 0.65) ** 2 * 10 + 0.3 * np.sin(8 * x) + rng.normal(0, 0.05)

grid = np.linspace(0, 1, 500).reshape(-1, 1)
X_obs = rng.uniform(0, 1, size=(4, 1))
y_obs = np.array([run_process(x[0]) for x in X_obs])

kernel = C(1.0) * Matern(length_scale=0.2, nu=2.5) + WhiteKernel(1e-2)
for it in range(15):
    gp = GaussianProcessRegressor(kernel=kernel, normalize_y=True,
                                  n_restarts_optimizer=3, random_state=0).fit(X_obs, y_obs)
    mu, sd = gp.predict(grid, return_std=True)
    best = y_obs.min()
    xi = 0.01
    z = (best - mu - xi) / np.maximum(sd, 1e-9)
    ei = (best - mu - xi) * norm.cdf(z) + sd * norm.pdf(z)
    x_next = grid[np.argmax(ei)]
    X_obs = np.vstack([X_obs, x_next])
    y_obs = np.append(y_obs, run_process(x_next[0]))

print("best observed setting: %.3f  value: %.3f" % (X_obs[np.argmin(y_obs)][0], y_obs.min()))
```

**Output**

The search typically concentrates evaluations near the optimum region around 0.65 within a modest number of runs, though the exact trajectory depends on the seed. With noisy evaluations, the best observed value is optimistically biased, so recommend the setting with the best posterior mean (and check its uncertainty) rather than only the best raw measurement. Production BO should add feasibility and safety constraints, which this minimal sketch omits.

#### Example: Probabilistic Programming for a Hierarchical Model (PyMC)

```python
import numpy as np
import pymc as pm
import arviz as az

rng = np.random.default_rng(2)
n_machines, n_per = 12, 15
true_mu = rng.normal(50, 3, n_machines)
machine = np.repeat(np.arange(n_machines), n_per)
y = rng.normal(true_mu[machine], 2.0)

with pm.Model() as model:
    mu0 = pm.Normal("mu0", 50, 10)               # fleet mean
    tau = pm.HalfNormal("tau", 5)                # between-machine spread
    sigma = pm.HalfNormal("sigma", 5)            # within-machine noise
    mu = pm.Normal("mu", mu0, tau, shape=n_machines)
    pm.Normal("obs", mu[machine], sigma, observed=y)
    idata = pm.sample(1000, tune=1000, chains=4, target_accept=0.9, random_seed=0)

print(az.summary(idata, var_names=["mu0", "tau", "sigma"]))
# Check r_hat close to 1, adequate ess, and no divergences before trusting the posterior.
```

**Output**

The summary reports posterior means, intervals, $\hat R$, and effective sample sizes. Per-machine posterior means are shrunk toward the fleet mean, with stronger shrinkage for machines that have fewer observations. PyMC and ArviZ APIs evolve, so check the installed versions.

#### Example: Scalable GP with Inducing Points (GPyTorch Sketch)

```python
import torch, gpytorch

class SVGPModel(gpytorch.models.ApproximateGP):
    def __init__(self, inducing_points):
        var_dist = gpytorch.variational.CholeskyVariationalDistribution(inducing_points.size(0))
        strategy = gpytorch.variational.VariationalStrategy(
            self, inducing_points, var_dist, learn_inducing_locations=True)
        super().__init__(strategy)
        self.mean_module = gpytorch.means.ConstantMean()
        self.covar_module = gpytorch.kernels.ScaleKernel(
            gpytorch.kernels.MaternKernel(nu=2.5, ard_num_dims=inducing_points.size(1)))

    def forward(self, x):
        return gpytorch.distributions.MultivariateNormal(
            self.mean_module(x), self.covar_module(x))

# Training: maximize the ELBO with minibatches
# likelihood = gpytorch.likelihoods.GaussianLikelihood()
# mll = gpytorch.mlls.VariationalELBO(likelihood, model, num_data=n_train)
# loop: loss = -mll(model(x_batch), y_batch); loss.backward(); optimizer.step()
```

The inducing points initialize from a subset or k-means centers of the training inputs, and the number $m$ trades accuracy for cost. Library APIs change between versions, so verify against the current GPyTorch documentation.

---

### Choosing a Method

```mermaid
flowchart TD
    A["Need uncertainty-aware predictions?"] -->|"Yes"| B{"Problem type"}
    B -->|"Small-sample rates or counts"| C["Conjugate Bayesian models"]
    B -->|"Regression, n up to a few thousand"| D["Exact GP with Matern or composite kernel"]
    B -->|"Regression, large n"| E["Sparse GP (SVGP), state-space GP, or Bayesian linear model on features"]
    B -->|"Sequential state estimation"| F["Kalman filter, UKF, or particle filter"]
    B -->|"Expensive experiments to optimize"| G["Bayesian optimization with GP surrogate"]
    B -->|"Many related machines, uneven data"| H["Hierarchical Bayesian or multi-task GP"]
    B -->|"Diagnosis from expert structure"| I["Bayesian network or dynamic Bayesian network"]
    B -->|"Raw signals or images, large data"| J["Deep ensembles, last-layer Laplace, or Bayesian neural network"]
    D --> K["Trend or physics mean if extrapolation is needed"]
    E --> K
```

| Criterion | Guidance |
| --- | --- |
| Data size | Exact GP for small data, sparse or structured approximations for large data |
| Extrapolation | Add parametric mean or physics model, since stationary kernels revert to the prior |
| Non-Gaussian noise or outliers | Student-$t$ likelihood or robust preprocessing |
| Latency on edge devices | Precompute Cholesky factors, use sparse GPs or random features, or use Kalman filters |
| Interpretability | ARD length scales, additive kernels, posterior effect plots |
| Need for full posterior over parameters | MCMC or VI with a probabilistic programming framework |

---

### CPS-Specific Design Considerations

| Consideration | Guidance |
| --- | --- |
| Prior elicitation | Use engineering knowledge (physical limits, typical ranges, manufacturer specifications) for informative but weak priors, and run **prior predictive checks** to see whether simulated data are plausible |
| Sensor noise models | Calibrate noise from sensor datasheets or repeated measurements, and consider heteroscedastic and heavy-tailed noise |
| Operating conditions | Include speed, load, and recipe as inputs or as hierarchy levels, otherwise regime changes inflate apparent uncertainty or mimic faults |
| Non-stationarity | Use change-point kernels, regime-specific GPs, sliding-window updates, or state-space models with time-varying parameters |
| Sequential updating | Bayesian updates naturally absorb streaming data. Conjugate and Kalman updates are cheap, while GP updates can use rank-one Cholesky updates and forgetting schemes |
| Digital twin calibration | Distinguish parameter uncertainty from model discrepancy (a GP discrepancy term) and observation noise, since confounding between them can make parameters unidentifiable |
| Label scarcity | Priors, hierarchical sharing, active learning with uncertainty sampling, and transfer between machines |
| Safety-critical use | Use uncertainty to trigger fallbacks and human review, but do not treat model-based confidence as a guarantee. Under distribution shift, uncertainty estimates can be miscalibrated |
| Multi-rate and irregular sampling | GPs and state-space models handle irregular timestamps directly |
| Missing data | Bayesian models marginalize missing values naturally when the missingness mechanism is ignorable, which must be checked |

---

### Deployment and Operations

```mermaid
flowchart LR
    A["Sensors and PLCs"] --> B["Edge gateway: causal preprocessing and features"]
    B --> C["Posterior predictive inference: edge, fog, or cloud"]
    C --> D["Mean, interval, and probability outputs"]
    D --> E["Decision layer: expected-cost rule, alarm, setpoint advice"]
    C --> F["Log inputs, predictions, uncertainties, model version"]
    F --> G["Monitoring: coverage, NLPD, drift, posterior shifts"]
    G --> H{"Recalibrate or refit?"}
    H -->|"Yes"| I["Offline refit and validation on held-out groups"]
    H -->|"No"| C
    I --> J["Model registry: priors, hyperparameters, posterior artifacts"]
    J --> C
```

**Key considerations**

- **Inference cost at the edge**: for a GP with $n$ stored points, predictive mean costs $O(n)$ and variance $O(n^2)$ per query when using cached Cholesky factors. Sparse GPs ($m$ inducing points), random features, or Bayesian linear models reduce this to $O(m)$ or $O(m^2)$.
- **Store the whole artifact**: scaler parameters, kernel hyperparameters, training inputs or inducing points, Cholesky factors or posterior weights, noise level, and calibration maps.
- **Numerical stability**: jitter on the kernel diagonal, double precision for Cholesky, and checks for ill-conditioned Gram matrices (duplicate or near-duplicate inputs from overlapping windows are a common cause).
- **Online updating**: rank-one Cholesky updates add a point in $O(n^2)$, but memory grows with $n$, so use windowing, point selection, or sparse online GPs. Unbounded adaptation can absorb slow faults into the normal model, so keep a frozen reference.
- **Monitoring**: track rolling interval coverage, NLPD, standardized-residual statistics, input drift (PSI, KS, or MMD), and posterior predictive variance (rising variance flags unfamiliar operating regions). Compare against a simple baseline continuously.
- **Retraining policy**: refit on schedule or drift triggers, version priors and data windows, and log interventions so alarms and maintenance actions do not silently change the data distribution.
- **Reproducibility**: record random seeds, sampler settings, library versions, and convergence diagnostics for MCMC-based models.
- **Latency budget**: total delay equals window length plus feature computation plus inference plus communication. MCMC is typically an offline step, with online inference using stored posterior summaries or samples.
- **Security**: sensor spoofing can drive inputs toward regions where the model is overconfident. Add integrity checks and redundancy for consequential decisions.

---

### Common Pitfalls

1. **Treating posterior uncertainty as ground truth** when the model, kernel, or likelihood is misspecified.
2. **Using overlapping windows as independent observations**, which makes posteriors overconfident and creates near-singular Gram matrices.
3. **Random splits on grouped data**, hiding poor generalization to new machines.
4. **Maximizing the marginal likelihood from a single start** and accepting a poor local optimum, or an implausibly small length scale and noise level from tiny datasets.
5. **Ignoring non-stationarity**, so a single global length scale fits neither smooth nor rapidly varying regimes.
6. **Expecting GP extrapolation of trends** with a zero-mean stationary kernel.
7. **Skipping MCMC diagnostics** ($\hat R$, ESS, divergences) and reporting unconverged posteriors.
8. **Overly informative or inappropriate priors** that dominate sparse data, or flat priors that produce unidentifiable parameters. Use prior predictive checks and sensitivity analysis.
9. **Variational approximations that understate uncertainty**, treated as exact posteriors.
10. **Forgetting observation noise** when interpreting prediction intervals (confusing the interval for the latent function with the interval for a new measurement).
11. **Exact GPs on large datasets** without approximation, or sparse approximations without verifying calibration.
12. **Acquisition-function over-exploitation or unsafe exploration** in BO on real equipment, without constraints and operator oversight.
13. **Confounding calibration parameters with model discrepancy** in digital-twin calibration.
14. **Assuming stationarity of the data-generating process** with no drift monitoring or refit plan.

---

### Best Practices Checklist

1. Define the decision and loss first, then choose outputs (intervals, probabilities, posterior samples) that feed the decision directly.
2. Start with simple Bayesian baselines (conjugate models, Bayesian linear regression) before moving to GPs or MCMC-based models.
3. Choose kernels from physical reasoning (smoothness, periodicity, trend), use ARD to screen inputs, and combine kernels additively or multiplicatively with justification.
4. Use a physics-based or parametric mean function when extrapolation or long-range behavior matters.
5. Perform prior predictive checks, then posterior predictive checks, and run sensitivity analysis on priors.
6. Fit hyperparameters with multiple restarts, or place priors on them, and inspect the learned values for plausibility.
7. Evaluate with proper scoring rules (NLPD, CRPS) and interval coverage on held-out groups and later time periods.
8. Use hierarchical models or multi-task GPs when many related machines have uneven data.
9. Apply sparse, structured, or state-space approximations when $n$ grows, and verify calibration against an exact reference on a subset.
10. For Bayesian optimization, add constraints, noise handling, and safe-exploration measures, and recommend settings using posterior means with uncertainty.
11. Check MCMC convergence diagnostics and record seeds, versions, and settings.
12. Monitor coverage, NLPD, drift, and predictive variance in production, with defined recalibration and retraining triggers, and keep humans in the loop for high-stakes decisions.

**Conclusion**

Bayesian methods and Gaussian processes give CPS practitioners a coherent way to combine physical prior knowledge with sparse, noisy, grouped data and to carry uncertainty all the way to decisions. Conjugate models and Kalman filters provide cheap, exact building blocks for the edge, hierarchical models share strength across fleets of machines, GPs deliver flexible nonparametric regression with calibrated intervals and drive sample-efficient Bayesian optimization of processes, and probabilistic programming and variational methods extend the approach to richer models. The reliability of the uncertainty depends on kernel and prior choices, convergence of inference, group-aware validation, and ongoing calibration monitoring under drift. Applied with these safeguards, Bayesian modeling turns scarce industrial data into risk-aware predictions, maintenance schedules, and experiment plans.

**Related Topics**

- Kalman, extended Kalman, unscented, and particle filtering for CPS state estimation
- Bayesian optimization with constraints, safe exploration, and multi-objective formulations
- Sparse and scalable Gaussian processes (SVGP, KISS-GP, state-space GPs)
- Multi-output and multi-task Gaussian processes and coregionalization
- Hierarchical Bayesian modeling and partial pooling across machine fleets
- Bayesian networks and dynamic Bayesian networks for diagnosis and reliability
- Degradation modeling and RUL distributions (Wiener, gamma, GP processes)
- Conformal prediction and recalibration of predictive intervals
- Bayesian neural networks, deep ensembles, and uncertainty under distribution shift
- Physics-informed Gaussian processes and Bayesian digital-twin calibration
- Support vector machines and kernel methods
- Active learning and uncertainty-driven data collection
## Sensitivity and Uncertainty Analysis


### Overview

Uncertainty analysis (UA) quantifies how uncertainty in model inputs, parameters, and structure propagates to uncertainty in outputs. Sensitivity analysis (SA) apportions the output variation to its sources, identifying which inputs matter most. Together they answer two questions that every trade study and design optimization must face: *how much confidence can be placed in a predicted performance value*, and *which inputs deserve further measurement, tighter tolerances, or design attention*.

In Systems Architecture & Design for robotics and automation, typical applications include propagating payload, friction, and sensor-noise uncertainty through a manipulator torque model; assessing how latency variation affects stopping distance; ranking the parameters that drive energy per task in a mobile robot; and testing whether an MCDA ranking or a Pareto-optimal design survives plausible changes in weights and model coefficients.

**Key Points**

- UA is a *forward* problem (inputs to output distribution); SA is an *attribution* problem (output variance to inputs). They are usually performed together on the same set of model runs.
- Local methods examine behavior near a nominal point; global methods examine the whole input range and capture nonlinearity and interactions.
- Results are conditional on the assumed input distributions and the validity of the model. Poorly justified input distributions produce confident but unreliable conclusions.
- Sensitivity results are most useful when they change a decision: fixing unimportant inputs, prioritizing data collection, or revealing that a ranking is fragile.

---

### Workflow

```mermaid
flowchart TD
    A["Define question, output metrics, and decision context"] --> B["Identify uncertain inputs and classify uncertainty"]
    B --> C["Assign distributions or ranges with rationale"]
    C --> D["Screen: low-cost sensitivity to reduce input count"]
    D --> E["Sample inputs (Monte Carlo, LHS, Sobol)"]
    E --> F["Run model or surrogate"]
    F --> G["Uncertainty analysis: output distribution, percentiles, exceedance"]
    F --> H["Global sensitivity: indices and rankings"]
    G --> I{"Decision robust?"}
    H --> I
    I -- "No" --> J["Reduce uncertainty, add margin, or change design"]
    J --> B
    I -- "Yes" --> K["Document assumptions, results, and residual risk"]
```

---

### Classifying Uncertainty

| Type | Description | Reducible? | Typical treatment |
| --- | --- | --- | --- |
| Aleatory (irreducible) | Inherent randomness: sensor noise, floor friction variation, part-to-part tolerance | No | Probability distributions |
| Epistemic (reducible) | Lack of knowledge: unmeasured parameter, unknown payload distribution | Yes, with data | Intervals, subjective or Bayesian distributions, evidence theory |
| Model-form (structural) | The model omits or misrepresents physics | Partly | Model comparison, discrepancy terms, multi-model ensembles |
| Numerical | Discretization, solver tolerance, finite sample size | Yes | Convergence studies, confidence intervals on estimators |
| Scenario / operational | Unknown future conditions, use patterns | Not by measurement | Scenario analysis |

The distinction guides treatment. Aleatory variability is propagated with probability distributions. Epistemic uncertainty is often better represented with intervals or with distributions that are updated as data arrive, and analyses commonly keep the two separate (for example, nested or two-loop sampling) so that reducible uncertainty is visible.

---

### Characterizing Inputs

Each uncertain input needs a range or distribution with a documented source.

| Evidence available | Reasonable representation |
| --- | --- |
| Measured samples | Fit a distribution; check goodness of fit; consider empirical (bootstrap) sampling |
| Manufacturer tolerance | Uniform within limits, or truncated normal if the process is centered; state the assumption |
| Bounds only | Uniform over the interval (maximum entropy given bounds) or interval analysis |
| Bounds and mode from expert judgment | Triangular or PERT distribution |
| Mean and standard deviation only | Normal (maximum entropy given those moments), with awareness of tail assumptions |
| Positive, skewed quantity | Lognormal |

**Correlation** among inputs must be considered. Treating correlated inputs as independent can misstate output spread substantially. Correlations can be imposed with copulas or by sampling in a transformed space (for example, Cholesky factorization of a covariance matrix for Gaussian inputs).

$$\mathbf{x} = \boldsymbol{\mu} + \mathbf{L}\mathbf{z}, \qquad \mathbf{L}\mathbf{L}^{T} = \boldsymbol{\Sigma}, \quad \mathbf{z} \sim \mathcal{N}(\mathbf{0}, \mathbf{I})$$

Truncate distributions at physically meaningful bounds (for example, non-negative mass).

---

### Uncertainty Propagation Methods

Given a model $Y = f(\mathbf{X})$ with random input vector $\mathbf{X}$, propagation estimates the distribution of $Y$.

| Method | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Interval analysis | Propagate lower and upper bounds | No distribution needed; rigorous bounds | Can be very conservative (dependency problem); no probabilities |
| Worst-case / corner analysis | Evaluate at extreme input combinations | Simple; suits monotonic models | Misses interior extrema; $2^n$ corners for $n$ inputs |
| First-order second-moment (FOSM) / Taylor | Linearize $f$ about the mean | Cheap; gives variance contributions | Inaccurate for strong nonlinearity or large variance |
| Monte Carlo (MC) | Sample inputs, evaluate model, summarize outputs | General; dimension-independent convergence rate | Slow convergence; many evaluations for tails |
| Latin Hypercube Sampling (LHS) | Stratified MC | Lower variance than plain MC for the same sample size in many problems | Improvement is problem-dependent |
| Quasi-Monte Carlo (Sobol, Halton) | Low-discrepancy sequences | Faster convergence for smooth integrands | Degrades in high dimensions for some sequences |
| Polynomial chaos expansion (PCE) | Represent output as orthogonal polynomials of inputs | Efficient for smooth models; indices come almost free | Coefficient count grows quickly with dimension and order |
| Surrogate-assisted MC | Fit a surrogate, then run MC on it | Makes expensive models tractable | Accuracy limited by surrogate; validate |
| Importance sampling / subset simulation | Concentrate samples in rare-event regions | Efficient for small failure probabilities | Requires care in choosing the proposal |

#### First-Order Variance Propagation

For a scalar output with independent inputs, linearizing about the mean $\boldsymbol{\mu}$:

$$\mathrm{Var}(Y) \approx \sum_{i=1}^{n} \left(\frac{\partial f}{\partial x_i}\Big|_{\boldsymbol{\mu}}\right)^{2} \sigma_i^{2}$$

With correlated inputs, the full covariance form is $\nabla f^{T}\,\boldsymbol{\Sigma}\,\nabla f$.

**Example**

Stopping distance $d = v\,L + \dfrac{v^{2}}{2a}$ with $v = 2\ \text{m/s}$, $L = 0.30\ \text{s}$, $a = 2\ \text{m/s}^2$, and standard deviations $\sigma_v = 0.1\ \text{m/s}$, $\sigma_L = 0.05\ \text{s}$, $\sigma_a = 0.2\ \text{m/s}^2$ (illustrative). Nominal distance:

$$d = 2(0.30) + \frac{4}{4} = 0.60 + 1.00 = 1.60\ \text{m}$$

Partial derivatives:

$$\frac{\partial d}{\partial v} = L + \frac{v}{a} = 0.30 + 1.00 = 1.30, \quad
\frac{\partial d}{\partial L} = v = 2.00, \quad
\frac{\partial d}{\partial a} = -\frac{v^{2}}{2a^{2}} = -\frac{4}{8} = -0.50$$

Variance contributions:

- $v$: $(1.30)^2 (0.1)^2 = 1.69 \times 0.01 = 0.0169$
- $L$: $(2.00)^2 (0.05)^2 = 4 \times 0.0025 = 0.0100$
- $a$: $(0.50)^2 (0.2)^2 = 0.25 \times 0.04 = 0.0100$

Total $\mathrm{Var}(d) \approx 0.0369$, so $\sigma_d \approx 0.192\ \text{m}$. Speed contributes about 46% of the variance, and latency and deceleration about 27% each, under these assumed inputs. FOSM is only an approximation here because the model is nonlinear in $v$ and $a$.

---

### Monte Carlo Uncertainty Analysis

Monte Carlo estimates output statistics from $N$ samples $y_k = f(\mathbf{x}_k)$.

$$\hat{\mu}_Y = \frac{1}{N}\sum_{k=1}^{N} y_k, \qquad
\mathrm{SE}(\hat{\mu}_Y) = \frac{s_Y}{\sqrt{N}}$$

The standard error decreases as $1/\sqrt{N}$ regardless of input dimension. A quantile at probability $p$ is estimated from the sorted sample, and tail quantiles (for example the 99th percentile) need many more samples than the mean. Confidence intervals on quantiles can be obtained by bootstrap resampling.

For an exceedance (failure) probability estimated by the fraction of samples violating a requirement, $\hat{P}_f = m/N$:

$$\mathrm{SE}(\hat{P}_f) = \sqrt{\frac{\hat{P}_f\,(1-\hat{P}_f)}{N}}$$

Estimating very small probabilities by crude MC needs on the order of $100/P_f$ samples for a relative error near 10% [Inference: this is a rule of thumb derived from the standard error formula]. Importance sampling or subset simulation is used when that is impractical.

```python
import numpy as np
from scipy.stats import qmc, norm

rng = np.random.default_rng(seed=0)
N = 20000

# Uncertain inputs (illustrative distributions)
v = rng.normal(2.0, 0.10, N)                       # m/s
L = np.clip(rng.normal(0.30, 0.05, N), 0.05, None) # s, truncated at physical minimum
a = np.clip(rng.normal(2.0, 0.20, N), 0.5, None)   # m/s^2

d = v * L + v**2 / (2 * a)

print("mean:", d.mean().round(3), " std:", d.std(ddof=1).round(3))
print("95th percentile:", np.percentile(d, 95).round(3))
d_allowed = 2.0
p_exceed = (d > d_allowed).mean()
se = np.sqrt(p_exceed * (1 - p_exceed) / N)
print("P(d > 2.0 m):", p_exceed.round(4), "+/-", se.round(4))

# Bootstrap CI on the 95th percentile
boot = [np.percentile(rng.choice(d, size=N, replace=True), 95) for _ in range(500)]
print("95th pct 95% CI:", np.percentile(boot, [2.5, 97.5]).round(3))
```

Clipping alters the input distributions slightly; a truncated distribution is the more principled choice when bounds matter.

---

### Sensitivity Analysis Methods

#### Local Sensitivity

Local methods use derivatives at a nominal point $\mathbf{x}_0$.

$$S_i^{abs} = \frac{\partial f}{\partial x_i}\Big|_{\mathbf{x}_0}, \qquad
S_i^{norm} = \frac{\partial f}{\partial x_i}\Big|_{\mathbf{x}_0} \cdot \frac{x_{i,0}}{f(\mathbf{x}_0)}$$

The normalized form is dimensionless and approximates the percent change in output per percent change in input. Derivatives are obtained by finite differences, automatic differentiation, or adjoint methods. Local sensitivity is inexpensive but valid only near the nominal point and cannot detect interactions or behavior over large input ranges.

#### One-at-a-Time (OAT) Variation

Vary each input across its range while holding others at nominal values, and record the output change. OAT is easy to explain and produces tornado charts, but it misses interactions and explores a vanishing fraction of the input space as dimension grows.

#### Morris Elementary Effects (Screening)

The Morris method uses randomized OAT trajectories through a grid to estimate, for each input, the mean $\mu^{*}$ of absolute elementary effects and their standard deviation $\sigma$:

$$EE_i = \frac{f(x_1,\dots,x_i+\Delta,\dots,x_n) - f(\mathbf{x})}{\Delta}$$

A large $\mu^{*}$ indicates a strong influence; a large $\sigma$ relative to $\mu^{*}$ indicates nonlinearity or interactions. Cost is roughly $r(n+1)$ model runs for $r$ trajectories, which makes it suitable for screening dozens of inputs before a more expensive analysis. It ranks inputs qualitatively and does not give variance fractions.

#### Regression-Based Methods

Fit a linear model of the output on standardized inputs. The **standardized regression coefficients** (SRC) $\beta_i \sigma_i / \sigma_Y$ measure linear influence, and their squares sum to the coefficient of determination $R^2$:

$$\sum_i \mathrm{SRC}_i^{2} \approx R^{2} \quad \text{(independent inputs)}$$

If $R^2$ is low, the response is substantially nonlinear or interactive and SRC rankings are unreliable. For monotonic but nonlinear responses, rank-transform the data (rank regression, Spearman or partial rank correlation coefficients).

#### Variance-Based (Sobol) Indices

For independent inputs, the variance of the output decomposes into contributions from each input and their interactions (the ANOVA or Hoeffding decomposition).

**First-order index** (main effect):

$$S_i = \frac{\mathrm{Var}_{X_i}\!\big(E_{X_{\sim i}}[Y \mid X_i]\big)}{\mathrm{Var}(Y)}$$

**Total-effect index** (main effect plus all interactions involving $X_i$):

$$S_{T_i} = 1 - \frac{\mathrm{Var}_{X_{\sim i}}\!\big(E_{X_i}[Y \mid X_{\sim i}]\big)}{\mathrm{Var}(Y)} = \frac{E_{X_{\sim i}}\!\big[\mathrm{Var}_{X_i}(Y \mid X_{\sim i})\big]}{\mathrm{Var}(Y)}$$

Interpretation:

| Pattern | Meaning |
| --- | --- |
| $S_{T_i}$ near 0 | Input is non-influential; candidate to fix at a nominal value |
| $S_i \approx S_{T_i}$, large | Input acts mainly on its own (additive) |
| $S_{T_i} \gg S_i$ | Input acts mainly through interactions |
| $\sum_i S_i \approx 1$ | Model is nearly additive |
| $\sum_i S_i \ll 1$ | Strong interactions present |

Estimators (Saltelli, Jansen) require about $N(n+2)$ model evaluations for all first-order and total indices, where $N$ is the base sample size (often thousands). This is why surrogates are common when the model is expensive. Sobol indices assume independent inputs; with correlated inputs, alternatives such as Shapley effects are used.

```python
import numpy as np
from SALib.sample import saltelli
from SALib.analyze import sobol

problem = {
    "num_vars": 3,
    "names": ["v", "L", "a"],
    "bounds": [[1.8, 2.2],      # m/s
               [0.15, 0.45],    # s
               [1.6, 2.4]],     # m/s^2
}

def stopping_distance(X):
    v, L, a = X[:, 0], X[:, 1], X[:, 2]
    return v * L + v**2 / (2 * a)

X = saltelli.sample(problem, 1024, calc_second_order=False)
Y = stopping_distance(X)
Si = sobol.analyze(problem, Y, calc_second_order=False)

for name, s1, st in zip(problem["names"], Si["S1"], Si["ST"]):
    print(f"{name}: S1={s1:.3f}  ST={st:.3f}")
```

This assumes the `SALib` package; function names and defaults differ between versions (newer releases favor `SALib.sample.sobol`), so check the installed version's documentation. The bounds use uniform distributions here, which changes the indices relative to the normal-input example above.

#### Other Global Methods

| Method | Idea | Notes |
| --- | --- | --- |
| FAST / eFAST | Fourier-based variance decomposition using periodic sampling | Efficient first-order and total indices; less common for interactions beyond total effect |
| Delta moment-independent (Borgonovo) | Measures the shift of the entire output distribution when an input is fixed | Not restricted to variance; useful for skewed outputs |
| HSIC-based measures | Dependence measures between inputs and outputs | Good for screening with limited samples |
| Shapley effects | Game-theoretic attribution of variance | Handles correlated inputs; higher cost |
| Derivative-based global sensitivity (DGSM) | Averaged squared derivatives over input space | Provides upper bounds on total indices under conditions |

---

### Method Selection Guide

| Situation | Suggested approach |
| --- | --- |
| Many inputs (tens or more), cheap or moderate model | Morris screening, then Sobol on the reduced set |
| Expensive model | Build a surrogate (Gaussian process, PCE), validate it, then run MC and Sobol on the surrogate |
| Near-linear, monotonic response | Regression (SRC or rank-based) |
| Suspected interactions | Variance-based total-effect indices |
| Correlated inputs | Shapley effects or transformed-input approaches |
| Skewed or heavy-tailed output | Moment-independent measures and quantile-based analysis |
| Rare failure events | Importance sampling, subset simulation, or reliability methods (FORM/SORM) |
| Bounds only, no probabilities | Interval analysis or scenario enumeration |

---

### Sensitivity in Trade Studies and MCDA

Decision-level sensitivity checks whether a *choice* survives uncertainty, distinct from whether an output value does.

- **Weight sensitivity**: vary criterion weights and find the switch point at which the top-ranked alternative changes. When weight $w_k$ becomes $w_k'$ and the others rescale proportionally:

$$w_j' = w_j \cdot \frac{1 - w_k'}{1 - w_k}, \qquad j \ne k$$

- **Score sensitivity**: perturb uncertain performance estimates by their assessed error.
- **Monte Carlo rank acceptability**: draw weights from a distribution centered on nominal values and report the probability that each alternative ranks first (and the full rank-probability distribution).
- **Pareto robustness**: check whether front membership is stable under parameter perturbation, and identify designs that remain non-dominated across scenarios.
- **Cross-method agreement**: compare rankings from two or more MCDA methods.

```python
import numpy as np

rng = np.random.default_rng(seed=0)

def rank_acceptability(scores, base_w, n_draws=10000, concentration=50):
    """scores: (m, n) benefit-oriented normalized scores.
    Returns (m, m) matrix: P(alternative i has rank r)."""
    S = np.asarray(scores, dtype=float)
    m = S.shape[0]
    counts = np.zeros((m, m))
    for _ in range(n_draws):
        w = rng.dirichlet(np.asarray(base_w) * concentration)
        order = np.argsort(-(S @ w))          # best first
        for rank, alt in enumerate(order):
            counts[alt, rank] += 1
    return counts / n_draws
```

The Dirichlet `concentration` controls how tightly weights cluster around nominal values and should reflect genuine stakeholder disagreement.

---

### Robust and Reliability-Based Design

Uncertainty analysis feeds design formulations that account for variability directly.

**Robust design** seeks designs whose performance is insensitive to variation, commonly by optimizing a mean and a spread measure:

$$\min_{\mathbf{x}} \; \mu_f(\mathbf{x}) + \kappa\,\sigma_f(\mathbf{x})$$

where $\kappa \ge 0$ expresses the degree of risk aversion.

**Reliability-based design** constrains the probability of violating a requirement:

$$P\big(g(\mathbf{x}, \boldsymbol{\xi}) > 0\big) \le \alpha$$

with $\boldsymbol{\xi}$ the random input vector and $\alpha$ the allowed failure probability. Approximation methods such as FORM and SORM linearize or quadratically approximate the limit state at the most probable failure point, and are fast but can be inaccurate for strongly nonlinear or multimodal limit states.

**Example**

A manipulator joint requires $\tau_{out} \ge \tau_{req} = m_p g L$. If payload mass $m_p$ is uncertain by $\pm 20\%$, required torque varies proportionally, so a design with under 20% torque margin at the nominal payload violates the requirement at the upper payload bound. The margin can be set from the payload's upper percentile (for example the 95th) rather than from the nominal value, and the reliability level $\alpha$ documented.

---

### Model-Form Uncertainty and Validation

Input uncertainty is not the only source of error. Two further steps keep results honest:

1. **Validation**: compare model predictions with independent test data, over the range of use, and quantify the discrepancy. Uncertainty bands computed for inputs alone do not include this discrepancy.
2. **Model-form treatment**: add a discrepancy term $\delta(\mathbf{x})$ calibrated to validation data, compare alternative model structures, or use multi-model ensembles.

Bayesian calibration updates input distributions using observed data:

$$p(\boldsymbol{\theta} \mid \mathcal{D}) \propto p(\mathcal{D} \mid \boldsymbol{\theta})\, p(\boldsymbol{\theta})$$

Calibrated parameters are valid only within the range of the calibration data, and calibrating on a wrong model can absorb structural error into the parameters.

---

### Value of Information

Sensitivity results guide where to spend effort reducing uncertainty. The expected value of perfect information (EVPI) bounds the worth of resolving uncertainty completely:

$$EVPI = E\!\left[\max_i v(A_i, \mathbf{s})\right] - \max_i E\!\left[v(A_i, \mathbf{s})\right]$$

where $v(A_i,\mathbf{s})$ is the value of alternative $A_i$ in uncertain state $\mathbf{s}$. Inputs with high sensitivity indices *and* high epistemic (reducible) uncertainty are the best candidates for additional testing, tighter tolerances, or better sensors. Inputs with high sensitivity but irreducible variability call for design margin or robustness instead.

---

### Presenting Results

| Output | Purpose |
| --- | --- |
| Histogram or kernel density of outputs | Shape and spread of the output distribution |
| Empirical CDF / exceedance curve | Read probabilities of meeting or violating a threshold |
| Percentile table (5th, 50th, 95th) with confidence intervals | Communicate ranges with sampling error |
| Tornado chart | Rank inputs by influence on one output |
| Bar chart of $S_i$ and $S_{T_i}$ | Show main versus interaction effects |
| Scatter plots of output against each input | Reveal nonlinearity, thresholds, and clusters |
| Rank-acceptability plot | Show robustness of an MCDA ranking |
| Convergence plot of a statistic against $N$ | Demonstrate sufficient sample size |

Report the assumed input distributions, sample sizes, random seeds, and estimator confidence intervals alongside the results.

---

### Practical Guidelines

1. **Define the decision first.** Choose output metrics and thresholds that matter to the decision, not every available output.
2. **Screen before spending.** Use cheap screening (Morris or OAT) to cut the input set, then apply expensive methods to the influential inputs.
3. **Document each input distribution** with its source and rationale, and record where experts disagreed.
4. **Check convergence.** Increase $N$ or compute bootstrap confidence intervals on indices and quantiles until conclusions are stable.
5. **Validate surrogates** with hold-out data before using them for UA or SA.
6. **Keep aleatory and epistemic uncertainty distinguishable** when the distinction affects what action to take.
7. **Test the decision, not just the number.** Confirm that the recommended design or ranking remains preferred across plausible input variation.
8. **Record seeds, model versions, and settings** so that results are reproducible.

---

### Common Pitfalls

- **Unjustified input distributions**: choosing narrow or convenient distributions makes results look more certain than the evidence supports.
- **Ignoring correlation**: independence assumptions can understate or overstate output spread.
- **Reading one-at-a-time results as global**: OAT misses interactions and can rank inputs incorrectly for nonlinear models.
- **Applying Sobol indices to correlated inputs** without adjustment, which makes the standard decomposition and its interpretation invalid.
- **Insufficient samples for tails**: estimating extreme percentiles or small probabilities with sample sizes suited only to the mean.
- **Unvalidated surrogates**: propagating uncertainty through a surrogate that has large errors in relevant regions.
- **Confusing sensitivity with importance to the decision**: an input can have high variance influence yet not change which alternative wins, and the reverse.
- **Omitting model-form error**: reporting only input-driven uncertainty when validation data show a larger discrepancy.
- **Extrapolating beyond the validated range**: ranges wider than those used for model validation produce unreliable indices.
- **Reporting spurious precision**: quoting indices to several decimals without confidence intervals.
- **Fixing "unimportant" inputs based on a poor screening result**: verify using total-effect indices before fixing an input.
- **Unrecorded setup**: missing seeds and bounds make analyses unreproducible.

---

### Documentation Template

1. Decision context, output metrics, and thresholds.
2. Uncertain inputs with type (aleatory, epistemic), distribution or range, correlations, and source.
3. Model description, fidelity, validity range, and validation evidence.
4. Propagation method, sampling scheme, sample size, and seeds.
5. Uncertainty results: summary statistics, percentiles, exceedance probabilities, and confidence intervals.
6. Sensitivity method, indices, and convergence evidence.
7. Decision-level checks (weight, score, and Pareto robustness).
8. Recommended actions (fix inputs, collect data, add margin, change design) and residual risks.
9. Conditions that would trigger repeating the analysis.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Multi Objective Optimization and Pareto Fronts
- Design Space Exploration
- Surrogate Modeling and Polynomial Chaos
- Robust and Reliability-Based Design Optimization
- Bayesian Calibration and Model Validation
- Monte Carlo Methods and Variance Reduction
- Value of Information and Decision Trees
- Tolerance Analysis and Statistical Tolerancing
- Simulation-Based Verification and Validation
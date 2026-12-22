## Random Variables and Distributions


### Overview

Robots operate under uncertainty: sensors are noisy, actuators are imprecise, environments are partially observable, and models are approximate. A **random variable** (RV) is the mathematical device for representing an uncertain quantity, such as a range reading, a wheel-slip ratio, the heading of a vehicle, or the presence of an obstacle. A **probability distribution** describes how likely each value of the random variable is. These two concepts underlie state estimation (Kalman filters, particle filters, factor graphs), sensor modeling, data association, perception, and risk-aware planning.

Formally, a probability space is a triple $(\Omega, \mathcal{F}, P)$: a sample space $\Omega$, a $\sigma$-algebra of events $\mathcal{F}$, and a probability measure $P$ satisfying $P(\Omega)=1$, $P(A)\ge 0$, and countable additivity for disjoint events. A random variable is a measurable function $X:\Omega\to\mathbb{R}^n$ that assigns a numerical value to each outcome.

**Key Points**

- A random variable maps outcomes to values; its distribution characterizes the probability of those values.
- Discrete RVs use a probability mass function (PMF); continuous RVs use a probability density function (PDF), which is not itself a probability and can exceed 1.
- The cumulative distribution function (CDF) is defined for both types and fully characterizes the distribution.
- Expectation, variance, and covariance summarize a distribution; the covariance matrix generalizes variance to vectors.
- The Gaussian distribution dominates robotics because it is closed under linear transformations, marginalization, and conditioning, and is fully described by a mean and covariance.
- Non-Gaussian, multimodal, and manifold-valued distributions require other representations (mixtures, particles, directional distributions).
- Independence, conditional independence, and correlation are distinct concepts; uncorrelated does not imply independent (except for jointly Gaussian variables).

---

### Discrete Random Variables

A discrete RV takes values in a countable set. Its **probability mass function** is

$$p_X(x) = P(X = x), \qquad \sum_x p_X(x) = 1, \quad p_X(x)\ge 0$$

The CDF is $F_X(x)=P(X\le x)=\sum_{x_i\le x}p_X(x_i)$.

| Distribution | PMF | Mean | Variance | Robotics Use |
| --- | --- | --- | --- | --- |
| Bernoulli($p$) | $p^x(1-p)^{1-x}$, $x\in\{0,1\}$ | $p$ | $p(1-p)$ | Cell occupied/free, detection success |
| Binomial($n,p$) | $\binom{n}{k}p^k(1-p)^{n-k}$ | $np$ | $np(1-p)$ | Number of successful grasps in $n$ trials |
| Categorical($\mathbf{p}$) | $p_k$ | (category-dependent) | (category-dependent) | Semantic class, discrete mode/state |
| Poisson($\lambda$) | $\frac{\lambda^k e^{-\lambda}}{k!}$ | $\lambda$ | $\lambda$ | Event counts (feature detections per frame, clutter false alarms) |
| Geometric($p$) | $(1-p)^{k-1}p$ | $1/p$ | $(1-p)/p^2$ | Trials until first success |
| Uniform (discrete) | $1/N$ | $(N+1)/2$ (on $1..N$) | $(N^2-1)/12$ | No prior preference over $N$ hypotheses |

---

### Continuous Random Variables

A continuous RV has a **probability density function** $f_X$ with

$$P(a\le X\le b)=\int_a^b f_X(x)\,dx, \qquad f_X(x)\ge 0, \quad \int_{-\infty}^{\infty} f_X(x)\,dx = 1$$

The CDF and PDF are related by $F_X(x)=\int_{-\infty}^{x} f_X(u)\,du$ and $f_X(x)=\frac{dF_X}{dx}$ where the derivative exists. The probability of any single point is zero; only intervals (or regions) have nonzero probability.

| Distribution | PDF | Mean | Variance | Robotics Use |
| --- | --- | --- | --- | --- |
| Uniform($a,b$) | $\frac{1}{b-a}$ on $[a,b]$ | $\frac{a+b}{2}$ | $\frac{(b-a)^2}{12}$ | Random initialization, quantization noise, random sensor dropout position |
| Gaussian $\mathcal{N}(\mu,\sigma^2)$ | $\frac{1}{\sqrt{2\pi\sigma^2}}\exp\!\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$ | $\mu$ | $\sigma^2$ | Sensor noise, process noise, state estimates |
| Exponential($\lambda$) | $\lambda e^{-\lambda x}$, $x\ge0$ | $1/\lambda$ | $1/\lambda^2$ | Time to failure, inter-arrival times, unexpected-obstacle readings in beam models |
| Laplace($\mu,b$) | $\frac{1}{2b}e^{-|x-\mu|/b}$ | $\mu$ | $2b^2$ | Heavy-tailed noise, robust (L1) estimation |
| Student-$t$($\nu$) | Heavy-tailed bell shape | $\mu$ ($\nu>1$) | $\sigma^2\frac{\nu}{\nu-2}$ ($\nu>2$) | Outlier-robust filtering |
| Gamma($k,\theta$) | $\frac{x^{k-1}e^{-x/\theta}}{\Gamma(k)\theta^k}$ | $k\theta$ | $k\theta^2$ | Positive quantities, precision priors |
| Beta($\alpha,\beta$) | $\frac{x^{\alpha-1}(1-x)^{\beta-1}}{B(\alpha,\beta)}$ on $[0,1]$ | $\frac{\alpha}{\alpha+\beta}$ | $\frac{\alpha\beta}{(\alpha+\beta)^2(\alpha+\beta+1)}$ | Uncertain probability (e.g., occupancy probability) |
| Chi-squared($k$) | Sum of $k$ squared standard normals | $k$ | $2k$ | Mahalanobis gating, consistency tests (NEES/NIS) |
| Rayleigh($\sigma$) | $\frac{x}{\sigma^2}e^{-x^2/(2\sigma^2)}$ | $\sigma\sqrt{\pi/2}$ | $\frac{4-\pi}{2}\sigma^2$ | Magnitude of 2D Gaussian error (radial position error) |

---

### Expectation, Variance, and Higher Moments

**Expectation (mean):**

$$\mathbb{E}[X]=\sum_x x\,p_X(x) \quad\text{(discrete)}, \qquad \mathbb{E}[X]=\int x\,f_X(x)\,dx \quad\text{(continuous)}$$

For a function $g$, the **law of the unconscious statistician** gives $\mathbb{E}[g(X)]=\int g(x)f_X(x)\,dx$ without needing the distribution of $g(X)$.

**Linearity:** $\mathbb{E}[aX+bY+c]=a\mathbb{E}[X]+b\mathbb{E}[Y]+c$ always holds, with no independence assumption.

**Variance:**

$$\operatorname{Var}(X)=\mathbb{E}\big[(X-\mathbb{E}[X])^2\big]=\mathbb{E}[X^2]-\mathbb{E}[X]^2, \qquad \operatorname{Var}(aX+b)=a^2\operatorname{Var}(X)$$

**Covariance and correlation:**

$$\operatorname{Cov}(X,Y)=\mathbb{E}[(X-\mu_X)(Y-\mu_Y)], \qquad \rho_{XY}=\frac{\operatorname{Cov}(X,Y)}{\sigma_X\sigma_Y}\in[-1,1]$$

For independent $X$ and $Y$, $\operatorname{Var}(X+Y)=\operatorname{Var}(X)+\operatorname{Var}(Y)$. In general, $\operatorname{Var}(X+Y)=\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y)$.

**Higher moments:** skewness $\mathbb{E}[((X-\mu)/\sigma)^3]$ measures asymmetry; kurtosis $\mathbb{E}[((X-\mu)/\sigma)^4]$ measures tail heaviness (a Gaussian has kurtosis 3). These help detect non-Gaussian sensor noise.

**Other summaries:** the median minimizes expected absolute error, the mode maximizes the density (MAP estimate in a Bayesian setting), and the mean minimizes expected squared error (MMSE estimate).

---

### Multivariate Random Variables

A random vector $\mathbf{X}=(X_1,\dots,X_n)^\top$ has a joint density $f_{\mathbf{X}}(\mathbf{x})$, mean vector $\boldsymbol{\mu}=\mathbb{E}[\mathbf{X}]$, and covariance matrix

$$\Sigma=\mathbb{E}\big[(\mathbf{X}-\boldsymbol{\mu})(\mathbf{X}-\boldsymbol{\mu})^\top\big], \qquad \Sigma_{ij}=\operatorname{Cov}(X_i,X_j)$$

The covariance matrix is symmetric and positive semi-definite. Diagonal entries are variances; off-diagonal entries capture linear coupling (for example, correlated $x$ and $y$ position error along a diagonal corridor).

**Marginalization** (integrating out variables) and **conditioning** (fixing observed variables):

$$f_X(x)=\int f_{X,Y}(x,y)\,dy, \qquad f_{X|Y}(x|y)=\frac{f_{X,Y}(x,y)}{f_Y(y)}$$

**Independence:** $X\perp Y$ iff $f_{X,Y}(x,y)=f_X(x)f_Y(y)$. **Conditional independence:** $X\perp Y\mid Z$ iff $f_{X,Y|Z}=f_{X|Z}f_{Y|Z}$. The latter is the structural assumption in Markov models, hidden Markov models, and Bayes filters (measurements are conditionally independent given the state).

**Affine transformation of moments:** for $\mathbf{Y}=A\mathbf{X}+\mathbf{b}$,

$$\mathbb{E}[\mathbf{Y}]=A\boldsymbol{\mu}+\mathbf{b}, \qquad \operatorname{Cov}(\mathbf{Y})=A\Sigma A^\top$$

This holds for any distribution with finite second moments, and it is the foundation of covariance propagation in the Extended Kalman Filter, where $A$ is a Jacobian.

---

### The Multivariate Gaussian

$$\mathcal{N}(\mathbf{x};\boldsymbol{\mu},\Sigma)=\frac{1}{(2\pi)^{n/2}|\Sigma|^{1/2}}\exp\!\left(-\tfrac12(\mathbf{x}-\boldsymbol{\mu})^\top\Sigma^{-1}(\mathbf{x}-\boldsymbol{\mu})\right)$$

The exponent is half the squared **Mahalanobis distance** $d_M^2=(\mathbf{x}-\boldsymbol{\mu})^\top\Sigma^{-1}(\mathbf{x}-\boldsymbol{\mu})$. Level sets of the density are ellipsoids whose axes are the eigenvectors of $\Sigma$, with semi-axis lengths proportional to $\sqrt{\lambda_i}$.

#### Properties Exploited in Robotics

1. **Closure under affine maps:** if $\mathbf{X}\sim\mathcal{N}(\boldsymbol{\mu},\Sigma)$ then $A\mathbf{X}+\mathbf{b}\sim\mathcal{N}(A\boldsymbol{\mu}+\mathbf{b},A\Sigma A^\top)$.
2. **Closure under marginalization:** sub-vectors are Gaussian with the corresponding sub-blocks of $\boldsymbol{\mu}$ and $\Sigma$.
3. **Closure under conditioning:** for the partitioned vector $\begin{bmatrix}\mathbf{x}_a\\ \mathbf{x}_b\end{bmatrix}\sim\mathcal{N}\!\left(\begin{bmatrix}\boldsymbol{\mu}_a\\ \boldsymbol{\mu}_b\end{bmatrix},\begin{bmatrix}\Sigma_{aa}&\Sigma_{ab}\\ \Sigma_{ba}&\Sigma_{bb}\end{bmatrix}\right)$,

$$\mathbf{x}_a\mid\mathbf{x}_b\sim\mathcal{N}\!\Big(\boldsymbol{\mu}_a+\Sigma_{ab}\Sigma_{bb}^{-1}(\mathbf{x}_b-\boldsymbol{\mu}_b),\ \ \Sigma_{aa}-\Sigma_{ab}\Sigma_{bb}^{-1}\Sigma_{ba}\Big)$$

The conditional covariance is the Schur complement, and it does not depend on the observed value. This is exactly the Kalman measurement update.

4. **Product of Gaussians is proportional to a Gaussian:** fusing two independent estimates of the same quantity gives the information-form sum

$$\Sigma^{-1}=\Sigma_1^{-1}+\Sigma_2^{-1}, \qquad \Sigma^{-1}\boldsymbol{\mu}=\Sigma_1^{-1}\boldsymbol{\mu}_1+\Sigma_2^{-1}\boldsymbol{\mu}_2$$

5. **Sum of independent Gaussians is Gaussian:** means add and covariances add.
6. **Uncorrelated jointly Gaussian variables are independent.** This does not generalize to arbitrary distributions.
7. **Maximum entropy:** among all distributions with a given mean and covariance, the Gaussian has the highest differential entropy $h=\tfrac12\ln\big((2\pi e)^n|\Sigma|\big)$.

#### Information (Canonical) Form

$$\Lambda=\Sigma^{-1}, \qquad \boldsymbol{\eta}=\Sigma^{-1}\boldsymbol{\mu}$$

Fusion is additive in this form ($\Lambda\leftarrow\Lambda_1+\Lambda_2$, $\boldsymbol{\eta}\leftarrow\boldsymbol{\eta}_1+\boldsymbol{\eta}_2$), which is why information filters and factor graphs use it: sparse $\Lambda$ reflects conditional independence structure (zero entries in $\Lambda$ indicate conditional independence given all other variables).

#### Confidence Regions

For an $n$-dimensional Gaussian, $d_M^2\sim\chi^2_n$. The ellipsoid $\{\mathbf{x}: d_M^2\le\gamma\}$ with $\gamma=\chi^2_{n,p}$ (the $p$-quantile) contains probability mass $p$.

| $n$ (dimension) | 90% | 95% | 99% |
| --- | --- | --- | --- |
| 1 | 2.71 | 3.84 | 6.63 |
| 2 | 4.61 | 5.99 | 9.21 |
| 3 | 6.25 | 7.81 | 11.34 |
| 6 | 10.64 | 12.59 | 16.81 |

The familiar "1-2-3 sigma" percentages (68%, 95%, 99.7%) apply only to the 1D case; the corresponding 2D ellipse at 1σ contains roughly 39% of the mass.

---

### Transformations of Random Variables

#### Change of Variables (Invertible Case)

If $\mathbf{Y}=g(\mathbf{X})$ with $g$ a differentiable bijection:

$$f_{\mathbf{Y}}(\mathbf{y})=f_{\mathbf{X}}\big(g^{-1}(\mathbf{y})\big)\,\left|\det\frac{\partial g^{-1}}{\partial\mathbf{y}}\right|$$

Example: the polar-to-Cartesian conversion of a range-bearing measurement, $x=r\cos\phi$, $y=r\sin\phi$, has Jacobian determinant $r$, so a Gaussian in $(r,\phi)$ becomes a non-Gaussian, "banana-shaped" density in $(x,y)$ when the bearing uncertainty is large relative to the range.

#### Linearization (First-Order Propagation)

For a smooth nonlinear $g$ and $\mathbf{X}\sim\mathcal{N}(\boldsymbol{\mu},\Sigma)$:

$$\mathbf{Y}\approx g(\boldsymbol{\mu})+G(\mathbf{X}-\boldsymbol{\mu}), \quad G=\left.\frac{\partial g}{\partial\mathbf{x}}\right|_{\boldsymbol{\mu}}\ \Rightarrow\ \mathbf{Y}\approx\mathcal{N}\big(g(\boldsymbol{\mu}),G\Sigma G^\top\big)$$

Accuracy degrades with strong nonlinearity or large $\Sigma$; the first-order mean ignores curvature bias.

#### Unscented Transform

Deterministically choose $2n+1$ sigma points capturing the mean and covariance:

$$\mathcal{X}_0=\boldsymbol{\mu},\quad \mathcal{X}_i=\boldsymbol{\mu}+\big(\sqrt{(n+\lambda)\Sigma}\big)_i,\quad \mathcal{X}_{i+n}=\boldsymbol{\mu}-\big(\sqrt{(n+\lambda)\Sigma}\big)_i$$

Propagate each through $g$, then recompute weighted mean and covariance. It captures the mean and covariance correctly to at least second order for Gaussian inputs without requiring Jacobians.

#### Monte Carlo Propagation

Draw samples $\mathbf{x}^{(k)}\sim f_{\mathbf{X}}$, compute $\mathbf{y}^{(k)}=g(\mathbf{x}^{(k)})$, and estimate statistics empirically. Convergence is $O(1/\sqrt{N})$ regardless of dimension. This is the reference method for validating analytical approximations.

---

### Mixtures and Multimodal Distributions

A single Gaussian cannot represent ambiguity such as "the robot is in one of two similar corridors." A **Gaussian mixture model** (GMM) is

$$p(\mathbf{x})=\sum_{k=1}^{K}w_k\,\mathcal{N}(\mathbf{x};\boldsymbol{\mu}_k,\Sigma_k), \qquad w_k\ge0,\ \sum_k w_k=1$$

The overall mean and covariance of a mixture are

$$\bar{\boldsymbol{\mu}}=\sum_k w_k\boldsymbol{\mu}_k, \qquad \bar\Sigma=\sum_k w_k\big(\Sigma_k+(\boldsymbol{\mu}_k-\bar{\boldsymbol{\mu}})(\boldsymbol{\mu}_k-\bar{\boldsymbol{\mu}})^\top\big)$$

Note that the mean of a bimodal distribution may lie in a region of near-zero probability, so it can be a poor point estimate. Mixtures are fit with Expectation-Maximization (EM), and are used in multi-hypothesis tracking, sensor measurement models (Gaussian plus uniform plus exponential in the beam model), and global localization.

**Particle representation:** $p(\mathbf{x})\approx\sum_{i=1}^{N}w_i\,\delta(\mathbf{x}-\mathbf{x}^{(i)})$, with weights summing to one. This can represent arbitrary distributions at the cost of sample count growing with dimension.

---

### Distributions on Non-Euclidean Spaces

Angles and rotations do not live in $\mathbb{R}^n$, so a plain Gaussian on an angle is problematic due to wrap-around at $\pm\pi$.

| Distribution | Domain | Note |
| --- | --- | --- |
| von Mises | Circle $S^1$ | $f(\theta)=\frac{e^{\kappa\cos(\theta-\mu)}}{2\pi I_0(\kappa)}$; circular analogue of a Gaussian (approximately Gaussian for large $\kappa$, with $\kappa\approx1/\sigma^2$) |
| Wrapped normal | Circle | Gaussian summed over $2\pi$ shifts |
| von Mises-Fisher | Sphere $S^2$ | Direction vectors (bearing, gravity direction) |
| Bingham | Unit quaternions | Respects $q\equiv-q$ |
| Matrix Fisher | $SO(3)$ | Global attitude uncertainty |
| Tangent-space (concentrated) Gaussian | Lie groups $SO(3)$, $SE(3)$ | Gaussian on the Lie algebra mapped through $\exp$; standard for small uncertainty |

**Angle differences:** compute residuals with wrapping, for example $\Delta\theta=\operatorname{atan2}(\sin(\theta_1-\theta_2),\cos(\theta_1-\theta_2))$, before applying Gaussian statistics. The arithmetic mean of angles is wrong; use the circular mean $\operatorname{atan2}\big(\sum\sin\theta_i,\sum\cos\theta_i\big)$.

---

### Illustration: Gaussian PDF and Confidence Intervals

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" role="img" aria-label="Gaussian PDF with sigma intervals (svg_diagram)">
<title>Gaussian PDF with Sigma Intervals (svg_diagram)</title>
<rect x="0" y="0" width="560" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="280" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">Gaussian PDF and Sigma Intervals (svg_diagram)</text>
<line x1="50" y1="240" x2="510" y2="240" stroke="#333" stroke-width="1.5" />
<line x1="280" y1="240" x2="280" y2="50" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />
<path d="M 50 238 C 120 238, 160 220, 200 170 C 230 130, 250 70, 280 62 C 310 70, 330 130, 360 170 C 400 220, 440 238, 510 238" fill="#dbe9f6" fill-opacity="0.8" stroke="#1f77b4" stroke-width="2.5" />
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<text x="280" y="258">mu</text>
<text x="200" y="258">mu - sigma</text>
<text x="360" y="258">mu + sigma</text>
<text x="120" y="258">mu - 2 sigma</text>
<text x="440" y="258">mu + 2 sigma</text>
<text x="280" y="285" fill="#333">Approx. 68% within 1 sigma, 95% within 2 sigma, 99.7% within 3 sigma (1D case; schematic, not to scale)</text>
<text x="280" y="50" fill="#1f77b4">f(x)</text>
</g>
</svg>

---

### Probabilistic Modeling Pipeline in a Robot

```mermaid
flowchart LR
    W[World State x<br/>random variable] --> S[Sensor Model<br/>p of z given x]
    W --> A[Motion Model<br/>p of x_t given x_t-1, u_t]
    S --> F[Estimator<br/>Bayes filter / factor graph]
    A --> F
    P0[Prior p of x_0] --> F
    F --> B[Belief<br/>Gaussian / mixture / particles]
    B --> G[Gating & Data Association<br/>Mahalanobis, chi-square]
    B --> Q[Planner<br/>expected cost, chance constraints]
    G --> F
```

Design guidance:

- Choose the representation that matches the true uncertainty shape: Gaussian (unimodal, near-linear), mixture (few modes), particles (arbitrary, low dimension).
- Treat covariances as first-class data: store, propagate, and log them with the estimates.
- Validate noise models empirically from logged data (histograms, Q-Q plots, autocorrelation) rather than assuming Gaussian white noise.

---

### Implementation Examples

#### Example: Sampling and Empirical Statistics (Python)

```python
import numpy as np

rng = np.random.default_rng(42)

mu = np.array([1.0, 2.0])
Sigma = np.array([[0.25, 0.15],
                  [0.15, 0.36]])

samples = rng.multivariate_normal(mu, Sigma, size=100_000)

print("Empirical mean:", np.round(samples.mean(axis=0), 3))
print("Empirical cov:\n", np.round(np.cov(samples.T), 3))
print("Correlation:", round(np.corrcoef(samples.T)[0, 1], 3))
```

**Output** (approximate; values vary with seed):



```
Empirical mean: [1.    2.   ]
Empirical cov:
 [[0.25  0.15 ]
 [0.15  0.36 ]]
Correlation: 0.5
```

The analytic correlation is $0.15/\sqrt{0.25\cdot0.36}=0.5$.

#### Example: Affine Propagation and Nonlinear Propagation (Range-Bearing to Cartesian)

```python
def polar_to_xy(r, phi):
    return np.array([r * np.cos(phi), r * np.sin(phi)])

r0, phi0 = 10.0, np.deg2rad(30)
Sigma_polar = np.diag([0.1**2, np.deg2rad(5.0)**2])

# First-order (Jacobian) propagation
J = np.array([[np.cos(phi0), -r0 * np.sin(phi0)],
              [np.sin(phi0),  r0 * np.cos(phi0)]])
Sigma_xy_lin = J @ Sigma_polar @ J.T

# Monte Carlo reference
pts = rng.multivariate_normal([r0, phi0], Sigma_polar, size=200_000)
xy = np.column_stack([pts[:, 0] * np.cos(pts[:, 1]),
                      pts[:, 0] * np.sin(pts[:, 1])])
Sigma_xy_mc = np.cov(xy.T)
mean_xy_mc = xy.mean(axis=0)

print("Linearized mean:", np.round(polar_to_xy(r0, phi0), 3))
print("Monte Carlo mean:", np.round(mean_xy_mc, 3))
print("Linearized cov:\n", np.round(Sigma_xy_lin, 4))
print("Monte Carlo cov:\n", np.round(Sigma_xy_mc, 4))
```

The Monte Carlo mean is slightly shorter than the nominal position (the mean of $\cos\phi$ under noise is less than $\cos\phi_0$), illustrating the bias that first-order propagation ignores. The bias grows with bearing variance and range.

#### Example: Gaussian Conditioning (Kalman Update in Disguise)

```python
def condition_gaussian(mu, Sigma, idx_a, idx_b, x_b):
    """Return the mean/cov of x_a given x_b = x_b."""
    mu_a, mu_b = mu[idx_a], mu[idx_b]
    S_aa = Sigma[np.ix_(idx_a, idx_a)]
    S_ab = Sigma[np.ix_(idx_a, idx_b)]
    S_bb = Sigma[np.ix_(idx_b, idx_b)]
    K = S_ab @ np.linalg.inv(S_bb)
    mu_c = mu_a + K @ (x_b - mu_b)
    S_c = S_aa - K @ S_ab.T
    return mu_c, S_c

# State [position, velocity]; observe position = 1.4
mu = np.array([1.0, 0.5])
Sigma = np.array([[0.5, 0.2],
                  [0.2, 0.4]])
mu_c, S_c = condition_gaussian(mu, Sigma, [1], [0], np.array([1.4]))
print("Velocity | position=1.4:", mu_c, S_c)
```

**Output:**



```
Velocity | position=1.4: [0.66] [[0.32]]
```

Observing position also updates the velocity estimate because the two are correlated: $0.5 + (0.2/0.5)(1.4-1.0)=0.66$, and the variance shrinks from $0.4$ to $0.4-0.2^2/0.5=0.32$.

#### Example: Mahalanobis Gating with Chi-Square Threshold

```python
from scipy.stats import chi2

def mahalanobis_sq(x, mu, Sigma):
    d = x - mu
    return float(d @ np.linalg.solve(Sigma, d))

mu_pred = np.array([0.0, 0.0])
S = np.array([[0.04, 0.0],
              [0.0, 0.09]])

for z in [np.array([0.3, 0.2]), np.array([1.0, 1.0])]:
    d2 = mahalanobis_sq(z, mu_pred, S)
    gate = chi2.ppf(0.99, df=2)
    print(f"d2={d2:.2f}, gate={gate:.2f}, {'accept' if d2 < gate else 'reject'}")
```

**Output:**



```
d2=3.30, gate=9.21, accept
d2=136.11, gate=9.21, reject
```

#### Example: Fitting a Gaussian Mixture

```python
from sklearn.mixture import GaussianMixture

data = np.vstack([
    rng.normal([0, 0], 0.3, size=(500, 2)),
    rng.normal([3, 3], 0.5, size=(500, 2)),
])

gmm = GaussianMixture(n_components=2, covariance_type="full", random_state=0).fit(data)
print("Weights:", np.round(gmm.weights_, 2))
print("Means:\n", np.round(gmm.means_, 2))
print("Overall mean:", np.round(data.mean(axis=0), 2))
```

The overall mean sits between the two clusters, in a region of low density, demonstrating why the mean can be an unrepresentative summary of a multimodal belief.

#### Example: Circular Statistics

```python
angles = np.deg2rad([350, 355, 5, 10])
naive_mean = np.rad2deg(angles.mean())
circ_mean = np.rad2deg(np.arctan2(np.sin(angles).sum(), np.cos(angles).sum()))
print("Naive mean:", round(naive_mean, 1), " Circular mean:", round(circ_mean, 1))
```

**Output:**



```
Naive mean: 180.0  Circular mean: 0.0
```

---

### Central Limit Theorem and Its Limits

If $X_1,\dots,X_n$ are i.i.d. with mean $\mu$ and finite variance $\sigma^2$, then

$$\frac{\sqrt{n}\,(\bar{X}_n-\mu)}{\sigma}\xrightarrow{d}\mathcal{N}(0,1)$$

This justifies Gaussian noise models when the noise is the aggregate of many small independent effects (thermal noise, quantization, many small mechanical perturbations). It fails for heavy-tailed sources (infinite variance), for strongly correlated noise, for bounded noise with few contributing terms, and for non-additive effects such as multiplicative scale error or outliers from data association mistakes.

The **law of large numbers** states that sample averages converge to the expectation; it justifies Monte Carlo and particle methods.

---

### Estimating Distribution Parameters

| Method | Objective | Result for Gaussian |
| --- | --- | --- |
| Maximum Likelihood (MLE) | $\arg\max_\theta \prod_i p(x_i\mid\theta)$ | $\hat\mu=\bar x$, $\hat\sigma^2=\frac1n\sum(x_i-\bar x)^2$ (biased) |
| Unbiased sample variance | Bessel's correction | $s^2=\frac{1}{n-1}\sum(x_i-\bar x)^2$ |
| Maximum a Posteriori (MAP) | $\arg\max_\theta p(\theta\mid x)$ | Prior-regularized estimate |
| Bayesian posterior | Full $p(\theta\mid x)$ | Conjugate updates (e.g., Gaussian-Gaussian, Beta-Bernoulli) |
| Method of moments | Match sample and theoretical moments | Same as MLE for the mean |

**Conjugate example (Beta-Bernoulli):** with prior Beta($\alpha,\beta$) on a success probability and $s$ successes in $n$ trials, the posterior is Beta($\alpha+s,\beta+n-s$). This is the principled version of counting hits and misses for an occupancy cell or grasp success rate.

**Allan variance** is commonly used to characterize inertial sensor noise (white noise, bias instability, random walk) because the assumption of stationary white noise fails for gyroscope and accelerometer biases.

---

### Sensor and Process Noise Models

| Noise Type | Model | Where Encountered |
| --- | --- | --- |
| Additive white Gaussian | $z=h(x)+v,\ v\sim\mathcal{N}(0,R)$ | Range sensors, encoders (approximation) |
| Random walk (Wiener process) | $\dot b = w,\ w\sim\mathcal{N}(0,\sigma_w^2)$ | IMU bias drift |
| Multiplicative | $z=(1+\epsilon)\,h(x)$ | Scale factor errors, wheel radius error |
| Quantization | Uniform, variance $\Delta^2/12$ | ADC and encoder resolution |
| Outliers/mixture | $\alpha\,\mathcal{N}+(1-\alpha)\,\text{Uniform}$ | Lidar returns, GNSS multipath, feature mismatches |
| Colored/correlated | Autocorrelated (e.g., Gauss-Markov) | GNSS errors, tracking drift |
| Poisson | Event counts | Photon noise in cameras, clutter counts |

Discrete-time conversion note: continuous-time white noise with power spectral density $q$ becomes discrete noise with variance $q/\Delta t$ (for a sampled measurement) or $q\Delta t$ (for an integrated process), so a naive unit-carrying transfer of variance values between sampling rates is a frequent source of tuning errors.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Interpreting a PDF value as a probability | Values above 1 seem "impossible" | Integrate over a region to get probability |
| Assuming uncorrelated implies independent | Missed nonlinear dependence | Only true in general for jointly Gaussian variables |
| Ignoring correlations (diagonal covariance shortcut) | Overconfident or inconsistent estimates | Keep full covariance or justify block structure |
| Non-positive-definite covariance | Numerical failure, negative variances | Symmetrize, add jitter, use Cholesky/square-root forms |
| Averaging angles arithmetically | Wrong headings near $\pm\pi$ | Use circular statistics or manifold means |
| Applying 1D sigma rules in multiple dimensions | Wrong confidence levels | Use chi-square quantiles |
| Treating heavy-tailed noise as Gaussian | Outliers dominate the estimate | Use robust losses, Student-$t$, or mixture likelihoods |
| Assuming independent measurements when noise is correlated | Overconfident fusion | Model correlation or inflate covariance |
| Using the mean of a multimodal belief | Estimate in a low-probability region | Report modes or the full mixture |
| Confusing covariance with information matrix | Inverted weighting in fusion | Track form explicitly; convert with inversion |
| Using unit-inconsistent variances | Wrong gating and weighting | Keep SI units and consistent scaling |
| Using biased sample variance for small samples | Underestimated noise | Apply Bessel's correction where appropriate |

---

### Verification Checklist

1. **Normalization:** numerically integrate PDFs (or sum PMFs) to confirm they equal 1.
2. **Symmetry and definiteness:** check $\Sigma=\Sigma^\top$ and all eigenvalues $\ge0$.
3. **Monte Carlo comparison:** compare analytical propagation with sampling on representative operating points.
4. **Residual analysis:** plot histograms and Q-Q plots of sensor residuals to test Gaussianity; check autocorrelation for whiteness.
5. **Consistency metrics:** average NEES should match state dimension; NIS should match measurement dimension.
6. **Units and scale audit:** verify variance units are squared units of the variable.
7. **Angle wrapping tests:** test residuals near $\pm\pi$.

---

**Conclusion**

Random variables and their distributions provide the language in which robotic uncertainty is expressed and manipulated. Discrete distributions describe categorical and binary phenomena such as occupancy and detection; continuous distributions describe measurements and states, with the Gaussian playing a central role because of its closure under affine maps, marginalization, and conditioning. Moments (mean, variance, covariance) summarize distributions compactly, while mixtures, particles, and directional distributions handle multimodality and non-Euclidean domains. Propagation through nonlinear functions uses linearization, the unscented transform, or Monte Carlo, each with different accuracy and cost. Reliable systems validate noise assumptions against data, keep full covariances, and select representations that match the true shape of uncertainty. Behavior of numerical routines and approximations depends on the implementation and operating regime, so verification against sampling is recommended.

**Next Steps**

- Bayes' rule, priors, likelihoods, and posterior inference
- Conditional probability, Markov assumption, and graphical models
- Kalman filter derivation from Gaussian conditioning
- Extended and unscented Kalman filters
- Particle filters and importance sampling
- Maximum likelihood, MAP estimation, and nonlinear least squares
- Information theory: entropy, KL divergence, mutual information
- Sensor noise characterization (Allan variance, calibration)
- Robust estimation: M-estimators, Student-$t$ noise, outlier rejection
- Directional statistics and uncertainty on manifolds
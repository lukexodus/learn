## Uncertainty Propagation


### Overview

**Uncertainty propagation** is the problem of determining how uncertainty in inputs (sensor readings, model parameters, initial conditions, control noise) transforms into uncertainty in outputs (estimated pose, predicted trajectory, computed quantity, decision variable). Formally, given a random vector $X$ with known distribution (or known moments) and a function $Y = g(X)$, the goal is to characterize the distribution or moments of $Y$. In robotics and automation, this appears in dead-reckoning covariance growth, sensor-to-world coordinate transforms, Kalman-type prediction steps, kinematic error analysis of manipulators, tolerance analysis, calibration, and risk-aware planning.

**Key Points**

- For a **linear** map $Y = AX + b$, the mean and covariance propagate exactly: $\mu_Y = A\mu_X + b$ and $\Sigma_Y = A\Sigma_X A^\top$.
- For **nonlinear** maps, exact propagation is generally intractable, and practical methods approximate it: first-order (Jacobian) linearization, second-order expansion, the unscented transform, Monte Carlo sampling, and polynomial chaos.
- Gaussianity is preserved only under linear maps. A nonlinear transformation of a Gaussian is generally non-Gaussian.
- Uncertainty typically **grows** through prediction (integration of noisy motion) and **shrinks** through measurement updates.
- Correlations between variables must be tracked explicitly. Ignoring cross-covariances leads to inconsistent (usually overconfident) estimates.

### Problem Formulation

Given $X \in \mathbb{R}^n$ with mean $\mu_X$ and covariance $\Sigma_X$, and a deterministic function $g: \mathbb{R}^n \to \mathbb{R}^m$:

$$Y = g(X)$$

The exact density of $Y$ for an invertible, differentiable $g$ follows the **change-of-variables formula**:

$$p_Y(y) = p_X\left(g^{-1}(y)\right)\,\left|\det \frac{\partial g^{-1}}{\partial y}\right|$$

For non-invertible or non-square $g$ (e.g., projection from 3D to 2D), no such closed form exists in general, and one falls back on moment approximation or sampling.

The quantities of interest are usually:

| Quantity | Definition |
| --- | --- |
| Mean | $\mu_Y = \mathbb{E}[g(X)]$ |
| Covariance | $\Sigma_Y = \mathbb{E}\left[(Y-\mu_Y)(Y-\mu_Y)^\top\right]$ |
| Cross-covariance | $\Sigma_{XY} = \mathbb{E}\left[(X-\mu_X)(Y-\mu_Y)^\top\right]$ |
| Tail probability | $P(Y \in \mathcal{R})$ for a region $\mathcal{R}$ (safety, collision) |
| Bounds | Worst-case set of $Y$ over a bounded set of $X$ |

### Types of Uncertainty

| Type | Description | Typical Treatment |
| --- | --- | --- |
| **Aleatoric** | Irreducible randomness (sensor noise, disturbance) | Probability distributions, covariance |
| **Epistemic** | Lack of knowledge (uncalibrated parameter, model error) | Bayesian priors, intervals, ensembles |
| **Parametric** | Uncertain constants in a model (mass, friction) | Distributions or bounded sets on parameters |
| **Structural / model-form** | The model itself is wrong or incomplete | Model discrepancy terms, robust design |
| **Numerical** | Truncation, discretization, rounding | Error analysis |

Probabilistic methods assume the distribution is known. **Set-based** methods (interval arithmetic, zonotopes, ellipsoids) only assume bounds and give guaranteed enclosures, at the cost of conservatism.

### Linear Propagation (Exact)

For $Y = AX + b$:

$$\mu_Y = A\mu_X + b, \qquad \Sigma_Y = A\,\Sigma_X\,A^\top$$

For a sum of independent variables $Z = X_1 + X_2$: $\Sigma_Z = \Sigma_1 + \Sigma_2$. For a general sum of correlated variables:

$$\Sigma_Z = \Sigma_1 + \Sigma_2 + \Sigma_{12} + \Sigma_{12}^\top$$

**Example: Scalar Error Combination**

For a quantity $y = a x_1 + b x_2$ with independent errors:

$$\sigma_y^2 = a^2\sigma_1^2 + b^2\sigma_2^2$$

Random errors combine in quadrature (root-sum-square), not by direct addition.

**Example: Multi-Step Linear Prediction**

For $x_{k+1} = A x_k + w_k$, $w_k \sim \mathcal{N}(0, Q)$:

$$P_{k+1} = A P_k A^\top + Q$$

This is exactly the covariance prediction step of the Kalman filter. If $A$ is stable (eigenvalues inside the unit circle), $P_k$ converges to the solution of the discrete Lyapunov equation $P_\infty = AP_\infty A^\top + Q$. If $A$ has eigenvalues on or outside the unit circle (integrators, random walks), $P_k$ grows without bound in open loop.

**Example: Coordinate Frame Transform**

A point measured in the sensor frame, $p_s$ with covariance $\Sigma_s$, maps to the world frame via $p_w = R\,p_s + t$. If $R$ is known exactly and $t$ is independent:

$$\Sigma_w = R\,\Sigma_s\,R^\top + \Sigma_t$$

Rotation preserves the eigenvalues of the covariance but reorients the uncertainty ellipsoid.

### First-Order Propagation (Jacobian Linearization)

Expand $g$ about the mean, $g(x) \approx g(\mu_X) + J\,(x - \mu_X)$ with $J = \left.\dfrac{\partial g}{\partial x}\right|_{\mu_X}$:

$$\mu_Y \approx g(\mu_X), \qquad \Sigma_Y \approx J\,\Sigma_X\,J^\top$$

This is the **delta method** in statistics and the basis of the Extended Kalman Filter (EKF) covariance update:

$$P_{k+1} \approx F_k P_k F_k^\top + G_k Q_k G_k^\top$$

where $F_k = \partial f/\partial x$ and $G_k = \partial f/\partial w$ are Jacobians of the motion model with respect to state and noise.

**Example: Polar-to-Cartesian Conversion (Range–Bearing Sensor)**

A sensor reports range $r$ and bearing $\phi$ with independent noise $\sigma_r^2, \sigma_\phi^2$. The Cartesian point is $x = r\cos\phi$, $y = r\sin\phi$:

$$J = \begin{bmatrix} \cos\phi & -r\sin\phi \\ \sin\phi & r\cos\phi \end{bmatrix}, \qquad \Sigma_{xy} = J \begin{bmatrix} \sigma_r^2 & 0 \\ 0 & \sigma_\phi^2 \end{bmatrix} J^\top$$

The resulting ellipse is elongated tangentially with a size that grows with range, as $r\sigma_\phi$ increases linearly with distance. For large $\sigma_\phi$ or large $r$, the true distribution is curved ("banana-shaped") and the Gaussian approximation degrades.

**Example: Differential-Drive Odometry**

For pose $(x, y, \theta)$ updated with wheel-based increments $\Delta s$ (distance) and $\Delta\theta$ (heading change):

$$\begin{aligned} x_{k+1} &= x_k + \Delta s\cos\left(\theta_k + \tfrac{\Delta\theta}{2}\right) \\ y_{k+1} &= y_k + \Delta s\sin\left(\theta_k + \tfrac{\Delta\theta}{2}\right) \\ \theta_{k+1} &= \theta_k + \Delta\theta \end{aligned}$$



$$F_k = \begin{bmatrix} 1 & 0 & -\Delta s\sin\left(\theta_k + \tfrac{\Delta\theta}{2}\right) \\ 0 & 1 & \Delta s\cos\left(\theta_k + \tfrac{\Delta\theta}{2}\right) \\ 0 & 0 & 1 \end{bmatrix}$$



$$P_{k+1} = F_k P_k F_k^\top + G_k\,\text{diag}(\sigma_{\Delta s}^2, \sigma_{\Delta\theta}^2)\,G_k^\top$$

Heading uncertainty is coupled into position through the $-\Delta s\sin(\cdot)$ and $\Delta s\cos(\cdot)$ terms, so lateral position error grows faster than linearly with distance travelled.

**Example: Manipulator End-Effector Error**

For joint angles $q$ with covariance $\Sigma_q$ and forward kinematics $x = \text{FK}(q)$, the end-effector covariance is $\Sigma_x \approx J(q)\,\Sigma_q\,J(q)^\top$. Near singular configurations $J$ becomes rank-deficient, so uncertainty is amplified in some directions for the inverse map (and $J^{-1}$ blows up), even though forward propagation remains finite.

**Limitations of first-order propagation**

- Accurate only when $g$ is approximately linear over the spread of $X$, so it degrades for large covariance or strong curvature.
- Ignores the bias in the mean, since $\mathbb{E}[g(X)] \ne g(\mathbb{E}[X])$ for nonlinear $g$.
- Requires derivatives (analytic, automatic, or finite differences).
- Can produce overconfident covariances, so filters often compensate by inflating noise terms.

### Second-Order Propagation

Including the Hessian gives a mean correction. For scalar output component $g_i$ with Hessian $H_i = \nabla^2 g_i(\mu_X)$:

$$\mu_{Y,i} \approx g_i(\mu_X) + \frac{1}{2}\,\text{tr}\left(H_i\,\Sigma_X\right)$$

The second-order EKF uses such terms. Covariance corrections are more complex (they involve fourth-order moments; under a Gaussian assumption these reduce to combinations of $\Sigma_X$). The improved accuracy costs Hessian computation and is rarely used in real-time robotics.

**Example**

For $y = x^2$ with $x \sim \mathcal{N}(\mu, \sigma^2)$: first-order gives $\mathbb{E}[y] \approx \mu^2$, but the exact value is $\mu^2 + \sigma^2$. The second-order term ($\tfrac{1}{2}\cdot 2\cdot\sigma^2 = \sigma^2$) recovers it exactly.

### Unscented Transform (Sigma-Point Propagation)

The **unscented transform (UT)** propagates a small deterministic set of *sigma points* chosen to match the mean and covariance of $X$, through the true nonlinearity, then recovers output statistics from the transformed points. It requires no Jacobians.

For $X \in \mathbb{R}^n$, with $\sqrt{\cdot}$ denoting a matrix square root (e.g., Cholesky factor $L$ with $LL^\top = (n+\lambda)\Sigma_X$):

$$\mathcal{X}_0 = \mu_X, \qquad \mathcal{X}_i = \mu_X + \left[\sqrt{(n+\lambda)\Sigma_X}\right]_i, \qquad \mathcal{X}_{i+n} = \mu_X - \left[\sqrt{(n+\lambda)\Sigma_X}\right]_i$$



$$\lambda = \alpha^2(n+\kappa) - n$$

Weights (mean $W^m$, covariance $W^c$):

$$W_0^m = \frac{\lambda}{n+\lambda}, \qquad W_0^c = \frac{\lambda}{n+\lambda} + (1 - \alpha^2 + \beta), \qquad W_i^m = W_i^c = \frac{1}{2(n+\lambda)}$$

Propagate $\mathcal{Y}_i = g(\mathcal{X}_i)$, then:

$$\mu_Y \approx \sum_{i=0}^{2n} W_i^m\,\mathcal{Y}_i, \qquad \Sigma_Y \approx \sum_{i=0}^{2n} W_i^c\,(\mathcal{Y}_i - \mu_Y)(\mathcal{Y}_i - \mu_Y)^\top$$

Commonly cited defaults are $\alpha$ small (e.g., $10^{-3}$ to $1$), $\beta = 2$ (optimal for Gaussian priors), and $\kappa = 0$ or $3-n$; these are tuning conventions, and suitable values vary by problem.

The UT matches the mean and covariance accurately to at least the second order for any nonlinearity and captures higher-order terms for Gaussian inputs, generally outperforming first-order linearization at comparable cost ($2n+1$ function evaluations). It is the basis of the Unscented Kalman Filter.

### Monte Carlo Propagation

Sampling-based propagation makes minimal assumptions:

1. Draw $N$ samples $x^{(i)} \sim p_X$.
2. Compute $y^{(i)} = g(x^{(i)})$ for each sample.
3. Estimate statistics from the output samples:

$$\hat{\mu}_Y = \frac{1}{N}\sum_i y^{(i)}, \qquad \hat{\Sigma}_Y = \frac{1}{N-1}\sum_i \left(y^{(i)} - \hat{\mu}_Y\right)\left(y^{(i)} - \hat{\mu}_Y\right)^\top$$

Advantages: handles arbitrary nonlinearity, non-Gaussian inputs, black-box simulators, and multimodal outputs. The estimation error scales as $O(1/\sqrt{N})$ independent of dimension. Drawbacks: computational cost, and rare events (small failure probabilities) need very large $N$ or variance-reduction methods such as importance sampling.

### Other Propagation Methods

| Method | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Gaussian quadrature / cubature | Deterministic integration nodes (e.g., cubature Kalman rule) | Accurate for smooth low-dimensional problems | Node count grows with dimension |
| Polynomial chaos expansion (PCE) | Expand output in orthogonal polynomials of input random variables | Efficient for smooth models with few uncertain parameters; gives sensitivities | Cost grows quickly with dimension; poor for discontinuities |
| Gaussian mixtures | Represent non-Gaussian distributions as weighted sum of Gaussians, propagate each | Captures multimodality, strong nonlinearity | Component splitting and pruning required |
| Interval arithmetic | Propagate $[x_{\min}, x_{\max}]$ through operations | Guaranteed bounds | Wrapping effect, dependency problem, conservative |
| Zonotopes / ellipsoids / reachable sets | Set-based propagation for bounded disturbances | Formal safety guarantees | Conservatism grows over time |
| Covariance intersection | Fuse estimates with unknown cross-correlation | Consistent under unknown correlation | Conservative (larger covariance than the optimum) |
| Sensitivity analysis / adjoint methods | Compute output derivatives with respect to parameters | Cheap gradient for many inputs | Local; needs model derivatives |
| Lie-group propagation | Represent uncertainty in the tangent space of a manifold | Correct treatment of rotations and poses | More complex bookkeeping |

#### Uncertainty on Manifolds (Poses and Rotations)

Rotations in $SO(3)$ and poses in $SE(3)$ are not vector spaces, so adding Gaussian noise directly to matrix entries or Euler angles is incorrect. Instead, a perturbation $\xi \in \mathbb{R}^6$ (or $\mathbb{R}^3$) is defined in the tangent space and applied through the exponential map:

$$T = \exp\left(\xi^\wedge\right)\bar{T}, \qquad \xi \sim \mathcal{N}(0, \Sigma)$$

Composition of uncertain poses uses the **adjoint** of the transform to move covariance between frames:

$$T = T_1 T_2 \;\Rightarrow\; \Sigma_T \approx \Sigma_1 + \text{Ad}(T_1)\,\Sigma_2\,\text{Ad}(T_1)^\top \quad \text{(left-perturbation convention, first order, independent)}$$

The exact form depends on the perturbation convention (left vs. right) and on whether higher-order terms are included. The convention must be used consistently throughout a system.

### Propagation Through Dynamics

#### Discrete-Time Systems

For $x_{k+1} = f(x_k, u_k) + w_k$, uncertainty propagates by repeating the map:

$$\Sigma_{k+1} \approx F_k\,\Sigma_k\,F_k^\top + Q_k$$

For a horizon of $K$ steps, the accumulated covariance is a sum of noise contributions each mapped through the state-transition product $\Phi(K,j) = F_{K-1}\cdots F_j$:

$$\Sigma_K = \Phi(K,0)\,\Sigma_0\,\Phi(K,0)^\top + \sum_{j=0}^{K-1}\Phi(K,j+1)\,Q_j\,\Phi(K,j+1)^\top$$

#### Continuous-Time Systems

For $\dot{x} = f(x) + L w$, the covariance of the linearized system satisfies the **Lyapunov differential equation**:

$$\dot{P}(t) = F(t)\,P(t) + P(t)\,F(t)^\top + L\,Q_c\,L^\top$$

For general nonlinear stochastic differential equations, the exact density evolves under the **Fokker–Planck equation**, which is rarely solvable in closed form. Practical approximations use moment closure, sigma points, or Monte Carlo simulation of the SDE (e.g., Euler–Maruyama).

#### Closed-Loop Effects

A feedback controller changes the effective dynamics, so the covariance of the closed-loop system, $P = (A - BK)P(A-BK)^\top + Q$, can remain bounded even when the open-loop system diverges. Uncertainty propagation should therefore be performed on the closed-loop model when evaluating tracking error or safety margins.

```mermaid
flowchart TD
    IN["Input uncertainty<br/>mean, covariance, or distribution"] --> Q1{"Is g linear?"}
    Q1 -->|"Yes"| L["Exact: mu_Y = A mu + b<br/>Sigma_Y = A Sigma A^T"]
    Q1 -->|"No"| Q2{"Mild nonlinearity<br/>and small uncertainty?"}
    Q2 -->|"Yes"| FO["First-order (Jacobian)<br/>EKF-style"]
    Q2 -->|"No"| Q3{"Gaussian approx.<br/>acceptable and dim. low-moderate?"}
    Q3 -->|"Yes"| UT["Unscented transform<br/>or cubature"]
    Q3 -->|"No"| Q4{"Need guaranteed bounds?"}
    Q4 -->|"Yes"| SET["Set-based:<br/>intervals, zonotopes, reachability"]
    Q4 -->|"No"| MC["Monte Carlo / particles /<br/>Gaussian mixtures / PCE"]
```

### Correlations and Consistency

**Cross-covariances**: when two quantities depend on a common uncertain source (same map, same robot pose, same bias), they are correlated. The joint covariance for a stacked vector $[X_1; X_2]$ is:

$$\Sigma = \begin{bmatrix} \Sigma_{11} & \Sigma_{12} \\ \Sigma_{12}^\top & \Sigma_{22} \end{bmatrix}$$

Dropping the off-diagonal blocks and treating $X_1, X_2$ as independent can seriously understate or overstate uncertainty of derived quantities such as $X_1 - X_2$:

$$\text{Var}(X_1 - X_2) = \sigma_1^2 + \sigma_2^2 - 2\,\text{Cov}(X_1, X_2)$$

For highly correlated estimates, the relative quantity is much more certain than either absolute quantity. This is why SLAM maintains the full joint covariance (or information matrix) over the robot and landmarks.

**Consistency**: an estimator is *consistent* if its reported covariance is not smaller than the true error covariance. Common checks:

| Metric | Definition | Expected behavior |
| --- | --- | --- |
| NEES | $\epsilon_k = (x_k - \hat{x}_k)^\top P_k^{-1}(x_k - \hat{x}_k)$ | Average $\approx n$ (chi-square with $n$ degrees of freedom) |
| NIS | $\nu_k^\top S_k^{-1}\nu_k$ | Average $\approx m$ (measurement dimension) |
| Coverage | Fraction of truth inside the $k\sigma$ ellipse | Near nominal (e.g., about 39% for a 1$\sigma$ 2D ellipse, about 86% for 2$\sigma$, about 99% for 3$\sigma$) |

NEES requires ground truth and is typically evaluated in simulation or with reference-grade sensors.

**Uncertainty ellipses**: the $k$-sigma ellipsoid is $\{x : (x-\mu)^\top\Sigma^{-1}(x-\mu) \le c\}$ where $c$ is a chi-square quantile for the chosen confidence level and dimension. Its axes are the eigenvectors of $\Sigma$, with semi-axis lengths $\sqrt{c\,\lambda_i}$.

### Implementation Examples

#### First-Order Propagation with Automatic Differentiation

```python
import numpy as np

def polar_to_xy(u):
    r, phi = u
    return np.array([r * np.cos(phi), r * np.sin(phi)])

def numerical_jacobian(g, x, eps=1e-6):
    x = np.asarray(x, dtype=float)
    y0 = g(x)
    J = np.zeros((len(y0), len(x)))
    for i in range(len(x)):
        dx = np.zeros_like(x); dx[i] = eps
        J[:, i] = (g(x + dx) - g(x - dx)) / (2 * eps)   # central difference
    return J

mu = np.array([10.0, np.deg2rad(30)])
Sigma = np.diag([0.1**2, np.deg2rad(2.0)**2])

J = numerical_jacobian(polar_to_xy, mu)
mu_y = polar_to_xy(mu)
Sigma_y = J @ Sigma @ J.T
print("mean:", mu_y)
print("cov :\n", Sigma_y)
```

#### Unscented Transform

```python
import numpy as np

def unscented_transform(g, mu, Sigma, alpha=1e-1, beta=2.0, kappa=0.0):
    n = len(mu)
    lam = alpha**2 * (n + kappa) - n
    L = np.linalg.cholesky((n + lam) * Sigma)

    sigma_pts = [mu] + [mu + L[:, i] for i in range(n)] + [mu - L[:, i] for i in range(n)]
    sigma_pts = np.array(sigma_pts)

    Wm = np.full(2 * n + 1, 1.0 / (2 * (n + lam)))
    Wc = Wm.copy()
    Wm[0] = lam / (n + lam)
    Wc[0] = lam / (n + lam) + (1 - alpha**2 + beta)

    Y = np.array([g(p) for p in sigma_pts])
    mu_y = Wm @ Y
    d = Y - mu_y
    Sigma_y = (Wc[:, None] * d).T @ d
    return mu_y, Sigma_y

mu_ut, Sigma_ut = unscented_transform(polar_to_xy, mu, Sigma)
print("UT mean:", mu_ut)
print("UT cov :\n", Sigma_ut)
```

Angular quantities in sigma-point methods require wrapping (e.g., using a circular mean for output angles), which this basic version omits.

#### Monte Carlo Propagation and Comparison

```python
import numpy as np

rng = np.random.default_rng(0)
N = 200_000
samples = rng.multivariate_normal(mu, Sigma, size=N)
Y = np.array([polar_to_xy(s) for s in samples])

mu_mc = Y.mean(axis=0)
Sigma_mc = np.cov(Y.T)
print("MC mean:", mu_mc)
print("MC cov :\n", Sigma_mc)
```

Comparing the three covariance estimates (first-order, UT, Monte Carlo) on the same problem shows how the first-order mean $g(\mu_X)$ differs slightly from the sampled mean when the bearing noise is large, because of the curvature of $\cos$ and $\sin$.

#### Dead-Reckoning Covariance Growth

```python
import numpy as np

def propagate_pose(x, P, ds, dth, sig_ds, sig_dth):
    th = x[2] + dth / 2.0
    x_new = np.array([x[0] + ds * np.cos(th),
                      x[1] + ds * np.sin(th),
                      x[2] + dth])
    F = np.array([[1, 0, -ds * np.sin(th)],
                  [0, 1,  ds * np.cos(th)],
                  [0, 0, 1]])
    G = np.array([[np.cos(th), -0.5 * ds * np.sin(th)],
                  [np.sin(th),  0.5 * ds * np.cos(th)],
                  [0,           1]])
    Qn = np.diag([sig_ds**2, sig_dth**2])
    P_new = F @ P @ F.T + G @ Qn @ G.T
    return x_new, P_new

x, P = np.zeros(3), np.diag([1e-4, 1e-4, 1e-4])
for k in range(200):
    x, P = propagate_pose(x, P, ds=0.05, dth=0.002, sig_ds=0.005, sig_dth=0.002)
print("pose:", x)
print("position std (m):", np.sqrt(np.diag(P)[:2]), " heading std (rad):", np.sqrt(P[2, 2]))
```

### Architecture and Design Guidance

```mermaid
flowchart LR
    SENS["Sensor + noise models<br/>(R, bias, scale)"] --> PROP["Propagation engine"]
    MOT["Motion/process model<br/>(f, Q)"] --> PROP
    PAR["Parameter uncertainty<br/>(calibration covariance)"] --> PROP
    PROP -->|"Jacobians / sigma points / samples"| STATE["State + covariance<br/>(mean, P, cross-covariances)"]
    STATE --> CONS["Consistency monitor<br/>NEES, NIS, coverage"]
    STATE --> USE["Consumers:<br/>planner, controller, safety monitor"]
    CONS -->|"Inconsistent"| TUNE["Retune noise / model / method"]
    TUNE --> PROP
```

- **Choose the method by the nonlinearity and risk**: Jacobian propagation for gentle nonlinearity and real-time constraints, sigma points or sampling for strong nonlinearity, set-based methods when guarantees are required.
- **Carry full covariance and cross-covariances** across module boundaries; publish them with each estimate (e.g., 6x6 pose covariance) and document the parameterization (frame, perturbation convention, units, ordering).
- **Represent rotations properly** (tangent-space errors, not raw Euler-angle covariance) to avoid singularities and inconsistent frames.
- **Budget noise realistically**: include calibration error, time-synchronization error, and quantization, not just sensor white noise.
- **Validate** propagation against Monte Carlo simulation as a reference before trusting a fast approximation.
- **Propagate into decisions**: convert covariance to risk metrics (chance constraints, inflated obstacle margins, confidence ellipses in planning) rather than only reporting it.
- **Guard numerics**: keep covariances symmetric and positive semi-definite (symmetrize, Joseph form, square-root or UD factorization), and floor tiny eigenvalues.

### Practical Considerations

**Linearization validity**

- A quick check is whether the input standard deviation is small relative to the scale over which the Jacobian changes. Comparing first-order results against a UT or Monte Carlo run on representative operating points exposes problems early. Angular uncertainty above roughly a few degrees (problem-dependent) commonly invalidates small-angle approximations.

**Non-Gaussian outputs**

- Reporting only mean and covariance can hide skew, heavy tails, or multimodality. For safety-critical use, examine percentiles or tail probabilities from sampling rather than relying on Gaussian $k\sigma$ bounds.

**Unknown correlations**

- In decentralized fusion, cross-correlations between estimates are often unknown. Covariance intersection or split covariance intersection guarantees consistency without them, at the cost of conservatism.

**Parameter versus state uncertainty**

- Systematic parameter errors (e.g., wheel radius, extrinsic calibration) are constant or slowly varying, so they produce *correlated* errors over time rather than white noise. Treating them as white noise underestimates accumulated error; augment the state with the parameter, or propagate its covariance through sensitivity matrices.

**Non-differentiable and discontinuous functions**

- Saturations, contacts, mode switches, and `argmax`-type operations break Jacobian and polynomial-chaos assumptions. Sampling, mixtures, or hybrid-system reasoning is typically needed.

**Computational cost**

- Jacobian propagation costs about $O(n^3)$ per matrix product for dense covariance; the UT costs $2n+1$ model evaluations; Monte Carlo cost is $N$ evaluations. Actual runtime depends on implementation and model complexity.

**Conservatism versus accuracy**

- Overconfident estimates cause unsafe decisions, while overly conservative ones cause poor performance or infeasible plans. Tune toward slight conservatism where failures are costly, and quantify the trade-off.

### Common Pitfalls

- **Applying $\Sigma_Y = J\Sigma_X J^\top$ far from the linearization point** or with large input uncertainty.
- **Assuming $\mathbb{E}[g(X)] = g(\mathbb{E}[X])$** for nonlinear $g$, which ignores bias.
- **Ignoring cross-correlations**, or reusing the same information twice (double counting).
- **Adding covariances of correlated errors** as if they were independent.
- **Covariance on Euler angles or matrix entries** rather than on a manifold tangent space.
- **Mixing frames or perturbation conventions** (left versus right, body versus world) when transforming covariances.
- **Unit and ordering mismatches** in stacked covariance matrices (e.g., mixing radians and degrees, position-then-orientation versus orientation-then-position).
- **Treating systematic errors as random noise**, which underestimates long-horizon drift.
- **Forgetting that Gaussianity is not preserved** by nonlinear maps, so $k\sigma$ coverage percentages may not hold.
- **Losing positive definiteness** through repeated numerical updates.
- **Using too few Monte Carlo samples** to resolve tails, or unseeded and correlated random streams in parallel code.

### Conclusion

Uncertainty propagation carries knowledge of input errors through models to the quantities a robot or automated system actually uses. Linear maps propagate mean and covariance exactly, and first-order (Jacobian) propagation extends this to smooth nonlinearities, forming the core of EKF-style prediction and error budgeting. When curvature or large uncertainty violates linearization, the unscented transform, cubature, Gaussian mixtures, polynomial chaos, or Monte Carlo sampling provide better fidelity, and set-based methods supply guaranteed bounds. Correct treatment of cross-correlations, manifold-valued states, systematic versus random error, and consistency monitoring is what makes propagated uncertainty trustworthy. The appropriate method depends on nonlinearity, dimensionality, real-time budget, and the consequences of misjudging risk, and should be validated empirically against reference simulations.

**Related Topics**

- Extended and Unscented Kalman Filters
- Monte Carlo Methods and Importance Sampling
- Covariance Intersection and Decentralized Fusion
- Lie Groups and Uncertainty on Manifolds (SO(3), SE(3))
- Filter Consistency Testing (NEES/NIS)
- Polynomial Chaos and Surrogate Modeling
- Reachability Analysis and Set-Based Verification
- Chance-Constrained and Risk-Aware Planning
- Sensitivity Analysis and Error Budgeting
- Stochastic Differential Equations and the Fokker–Planck Equation
## Nonlinear Least Squares


### Overview

Nonlinear Least Squares (NLS) is the problem of finding parameters $\mathbf{x} \in \mathbb{R}^n$ that minimize the sum of squared residuals of a model that is nonlinear in those parameters:

$$\min_{\mathbf{x}} \; F(\mathbf{x}) = \frac{1}{2}\sum_{i=1}^{m} r_i(\mathbf{x})^2 = \frac{1}{2}\lVert \mathbf{r}(\mathbf{x}) \rVert_2^2$$

where $\mathbf{r}: \mathbb{R}^n \to \mathbb{R}^m$ is the residual vector, typically $r_i(\mathbf{x}) = y_i - f(\mathbf{u}_i; \mathbf{x})$, with measurements $y_i$, inputs $\mathbf{u}_i$, and model $f$. Usually $m \ge n$ (overdetermined).

NLS is the workhorse of robotics estimation and calibration. Typical applications:

- **Kinematic calibration:** estimating link lengths, joint offsets, and tool frames from measured end-effector poses.
- **Hand-eye calibration:** solving $\mathbf{AX} = \mathbf{XB}$ for the camera-to-flange transform.
- **Camera calibration and bundle adjustment:** minimizing reprojection error over intrinsics, extrinsics, and 3D points.
- **Pose-graph SLAM and factor-graph smoothing:** minimizing relative-pose and measurement residuals over trajectories.
- **Point-cloud registration (ICP variants):** minimizing point-to-point or point-to-plane distances over an SE(3) pose.
- **System identification:** fitting dynamic parameters (inertia, friction) to logged trajectories.
- **Numerical inverse kinematics:** minimizing pose error as a function of joint angles.

**Key Points**

- The objective is nonconvex in general, so solutions are local minima and depend on the initial guess.
- Special structure (sum of squares) allows the Hessian to be approximated from first derivatives only.
- Gauss-Newton, Levenberg-Marquardt, and Dogleg are the dominant algorithm families.
- Robust loss functions extend NLS to data containing outliers.

---

### Mathematical Foundations

#### Gradient and Hessian

Let $J(\mathbf{x}) \in \mathbb{R}^{m \times n}$ be the Jacobian of the residuals, with entries $J_{ij} = \partial r_i / \partial x_j$. Then:

$$\nabla F(\mathbf{x}) = J(\mathbf{x})^\top \mathbf{r}(\mathbf{x})$$



$$\nabla^2 F(\mathbf{x}) = J(\mathbf{x})^\top J(\mathbf{x}) + \sum_{i=1}^{m} r_i(\mathbf{x}) \, \nabla^2 r_i(\mathbf{x})$$

The Hessian has two parts: a first-order term $J^\top J$ and a second-order term $S(\mathbf{x}) = \sum_i r_i \nabla^2 r_i$. The second-order term is small when residuals are small at the solution (near-zero-residual problems) or when the model is nearly linear. This motivates dropping it.

#### First-Order Optimality

A stationary point satisfies:

$$J(\mathbf{x}^*)^\top \mathbf{r}(\mathbf{x}^*) = \mathbf{0}$$

The residual vector at a stationary point is orthogonal to the column space of the Jacobian. A second-order sufficient condition requires $\nabla^2 F(\mathbf{x}^*) \succ 0$.

#### Linear Least Squares as a Special Case

If $\mathbf{r}(\mathbf{x}) = A\mathbf{x} - \mathbf{b}$, then $J = A$ is constant and the minimizer solves the normal equations $A^\top A \mathbf{x} = A^\top \mathbf{b}$ in one step. NLS algorithms repeatedly solve a linearized version of this problem.

---

### Core Algorithms

#### Gauss-Newton (GN)

Linearize the residual around the current iterate:

$$\mathbf{r}(\mathbf{x}_k + \boldsymbol{\delta}) \approx \mathbf{r}_k + J_k \boldsymbol{\delta}$$

Minimizing the squared norm of the linearization gives the normal equations for the step:

$$J_k^\top J_k \, \boldsymbol{\delta}_k = -J_k^\top \mathbf{r}_k$$



$$\mathbf{x}_{k+1} = \mathbf{x}_k + \alpha_k \boldsymbol{\delta}_k$$

where $\alpha_k \in (0, 1]$ is a step length, optionally chosen by line search.

**Properties**

- Converges quadratically near the solution when the second-order term $S(\mathbf{x}^*)$ vanishes; converges linearly when $S$ is small relative to $J^\top J$; may diverge when $S$ is large.
- Requires $J_k$ to have full column rank for $J_k^\top J_k$ to be invertible. Rank deficiency (gauge freedoms, unobservable parameters) causes singular or ill-conditioned systems.
- The GN step is a descent direction whenever $J_k$ has full column rank and $\nabla F \neq 0$.

#### Levenberg-Marquardt (LM)

LM regularizes the GN system with a damping term:

$$\left(J_k^\top J_k + \lambda_k D_k\right)\boldsymbol{\delta}_k = -J_k^\top \mathbf{r}_k$$

where $\lambda_k > 0$ is the damping parameter and $D_k$ is either the identity $I$ (original Levenberg) or $\mathrm{diag}(J_k^\top J_k)$ (Marquardt scaling, which makes the step invariant to parameter scaling).

- Large $\lambda$: the step approaches a short gradient-descent step, $\boldsymbol{\delta} \approx -\frac{1}{\lambda} J^\top \mathbf{r}$.
- Small $\lambda$: the step approaches the Gauss-Newton step.

**Gain-ratio damping update.** Compute the ratio of actual to predicted reduction:

$$\rho_k = \frac{F(\mathbf{x}_k) - F(\mathbf{x}_k + \boldsymbol{\delta}_k)}{L(\mathbf{0}) - L(\boldsymbol{\delta}_k)}, \quad L(\boldsymbol{\delta}) = \tfrac{1}{2}\lVert \mathbf{r}_k + J_k\boldsymbol{\delta}\rVert^2$$

- If $\rho_k > 0$: accept the step and decrease $\lambda$ (for example, $\lambda \leftarrow \lambda / 3$ or Nielsen's update).
- If $\rho_k \le 0$: reject the step, increase $\lambda$ (for example, $\lambda \leftarrow 2\lambda$), and re-solve.

LM is equivalent to a trust-region method in which $\lambda$ is the Lagrange multiplier of the trust-region constraint $\lVert D\boldsymbol{\delta}\rVert \le \Delta$.

#### Powell's Dogleg

Dogleg is a trust-region method that combines two candidate steps within a radius $\Delta$:

- The **steepest-descent (Cauchy) step** $\boldsymbol{\delta}_{sd} = -\alpha \, J^\top \mathbf{r}$ with $\alpha = \lVert J^\top \mathbf{r}\rVert^2 / \lVert J J^\top \mathbf{r}\rVert^2$.
- The **Gauss-Newton step** $\boldsymbol{\delta}_{gn}$.

If $\lVert\boldsymbol{\delta}_{gn}\rVert \le \Delta$, take it. Otherwise follow the path from the origin to $\boldsymbol{\delta}_{sd}$, then toward $\boldsymbol{\delta}_{gn}$, stopping at the trust-region boundary. Dogleg requires only one factorization per accepted step on rejection (rejected steps change $\Delta$ but not the linear system), whereas LM must refactor for every new $\lambda$. This is why Dogleg is favored in some large-scale solvers (for example, g2o and GTSAM offer it).

#### Comparison of Methods

| Method | Step Control | Cost per Rejected Step | Robust to Rank Deficiency | Typical Use |
| --- | --- | --- | --- | --- |
| Gauss-Newton | None (or line search) | Refactor if line search | No | Well-conditioned, good initial guess |
| Levenberg-Marquardt | Damping $\lambda$ | Refactor $J^\top J + \lambda D$ | Yes (damping regularizes) | General-purpose default |
| Dogleg | Trust radius $\Delta$ | Reuse factorization | Partially | Large sparse problems |
| Full Newton | Line search / trust region | Requires second derivatives | N/A | Large residuals, cheap Hessians |

**Key Points**

- LM is the safest general default; GN is fastest when it works.
- Full Newton or quasi-Newton corrections to $S(\mathbf{x})$ (for example, the structured methods of Dennis-Gay-Welsch) help on large-residual problems.

---

### Solving the Linearized System

Each iteration solves an overdetermined linear least-squares problem. The numerical method matters.

#### Normal Equations with Cholesky

Form $H = J^\top J$ and solve $H\boldsymbol{\delta} = -\mathbf{g}$ by Cholesky ($LL^\top$) factorization. It is fast, and it exploits sparsity in large problems, but it squares the condition number: $\kappa(J^\top J) = \kappa(J)^2$.

#### QR Factorization

Factor $J = QR$ and solve $R\boldsymbol{\delta} = -Q^\top \mathbf{r}$. The conditioning is $\kappa(J)$ rather than $\kappa(J)^2$, making it more accurate, at greater cost.

#### SVD

Compute $J = U\Sigma V^\top$ and use the pseudo-inverse, truncating small singular values. This is the most robust approach for rank-deficient problems and yields a minimum-norm step, but it is the most expensive.

#### Sparse and Structured Solvers

Large robotics problems have sparse Jacobians. Common structures:

- **Schur complement** (bundle adjustment): eliminate the many 3D-point variables to obtain a reduced camera system.
- **Sparse Cholesky** with fill-reducing ordering such as AMD or COLAMD (pose-graph SLAM).
- **Preconditioned conjugate gradient (PCG)** for very large problems where factorization is too costly (inexact Gauss-Newton or Newton-CG).

---

### Handling Manifolds and Rotations

Robotics parameters often live on manifolds such as $SO(3)$ and $SE(3)$, not in $\mathbb{R}^n$. Naive Euler-angle or quaternion parameterization causes singularities or constraint violations. The standard approach is **retraction-based updates** with a local, minimal parameterization:

$$\mathbf{T}_{k+1} = \mathbf{T}_k \boxplus \boldsymbol{\delta} = \mathbf{T}_k \cdot \exp\!\left(\boldsymbol{\delta}^\wedge\right)$$

where $\boldsymbol{\delta} \in \mathbb{R}^6$ is a tangent-space perturbation (a twist) and $\exp$ is the Lie group exponential map. Jacobians are computed with respect to $\boldsymbol{\delta}$ at $\boldsymbol{\delta} = \mathbf{0}$. The solver treats the problem as unconstrained in the tangent space, and the retraction keeps the variable on the manifold.

**Key Points**

- Use a *local parameterization* (Ceres) or *manifold* (GTSAM, g2o `oplusImpl`) rather than optimizing raw quaternions.
- The perturbation can be applied on the right (body frame) or left (world frame); pick one and keep the Jacobians consistent.
- Over-parameterized representations (a unit quaternion has 4 numbers for 3 DOF) need the manifold update to avoid a singular $J^\top J$.

---

### Robust Loss Functions

Squared error is sensitive to outliers. Robust NLS minimizes:

$$\min_{\mathbf{x}} \; \frac{1}{2}\sum_{i=1}^{m} \rho\!\left(\lVert \mathbf{r}_i(\mathbf{x}) \rVert^2\right)$$

with a robust kernel $\rho$. Common choices, with $s = \lVert\mathbf{r}_i\rVert^2$ and scale parameter $a$:

| Loss | $\rho(s)$ | Behavior |
| --- | --- | --- |
| Trivial (L2) | $s$ | Standard least squares |
| Huber | $s$ if $s \le a^2$; else $2a\sqrt{s} - a^2$ | Quadratic near zero, linear tails |
| Soft L1 | $2a^2(\sqrt{1 + s/a^2} - 1)$ | Smooth approximation of L1 |
| Cauchy | $a^2 \log(1 + s/a^2)$ | Strongly down-weights outliers |
| Arctan | $a \arctan(s/a)$ | Bounded influence |

#### Iteratively Reweighted Least Squares (IRLS)

Robust problems are commonly solved by reweighting. At each iteration, compute weights $w_i = \rho'(s_i)$ and solve the weighted linearized problem:

$$\left(J^\top W J\right)\boldsymbol{\delta} = -J^\top W \mathbf{r}, \quad W = \mathrm{diag}(w_i)$$

Solvers such as Ceres implement a corrected variant that also accounts for $\rho''$ to preserve the quality of the second-order approximation.

**Key Points**

- Robust kernels are nonconvex (Cauchy, Arctan), which increases local-minimum risk. Graduated non-convexity (GNC) is a common mitigation.
- Choose the scale $a$ from the expected inlier noise level (for example, a multiple of the residual standard deviation).

---

### Weighting, Covariance, and Statistical Interpretation

If measurements have covariance $\Sigma_i$, whiten the residuals so that the problem represents maximum-likelihood estimation under Gaussian noise:

$$\min_{\mathbf{x}} \sum_i \mathbf{r}_i^\top \Sigma_i^{-1} \mathbf{r}_i = \sum_i \lVert L_i^\top \mathbf{r}_i \rVert^2, \quad \Sigma_i^{-1} = L_i L_i^\top$$

At the solution, the parameter covariance can be approximated by the inverse of the Gauss-Newton Hessian:

$$\mathrm{Cov}(\hat{\mathbf{x}}) \approx \left(J^\top \Sigma^{-1} J\right)^{-1}$$

(with $\sigma^2 = \lVert\mathbf{r}\rVert^2/(m-n)$ scaling if the noise variance is unknown and residuals are unweighted). This first-order approximation is valid near the solution for small noise; accuracy degrades with strong nonlinearity. Use the covariance to assess parameter observability and report calibration uncertainty. A very large or infinite variance for a parameter direction indicates unobservability.

---

### Derivatives: Computing the Jacobian

| Method | Accuracy | Cost | Notes |
| --- | --- | --- | --- |
| Analytic (hand-derived) | Exact | Lowest at runtime | Error-prone; needs verification |
| Automatic differentiation (AD) | Exact (to machine precision) | Moderate | Forward mode is efficient when $n$ is small; Ceres `AutoDiffCostFunction` uses forward-mode dual numbers |
| Numeric (finite differences) | Approximate | $n$ or $2n$ extra evaluations | Step-size sensitive; forward difference $\approx \sqrt{\epsilon_{mach}}$ relative step |
| Symbolic | Exact | Compile-time | Can be large; useful for code generation |

**Key Points**

- Always validate analytic Jacobians against finite differences (a "gradient check") during development.
- Prefer AD or analytic Jacobians for production; numeric differentiation slows convergence and can limit attainable accuracy.

---

### Convergence Criteria and Diagnostics

Typical termination tests (thresholds are application dependent):

- **Gradient tolerance:** $\lVert J^\top \mathbf{r}\rVert_\infty < \epsilon_g$
- **Step tolerance:** $\lVert\boldsymbol{\delta}\rVert < \epsilon_x(\lVert\mathbf{x}\rVert + \epsilon_x)$
- **Function tolerance:** $|\Delta F| / F < \epsilon_f$
- **Maximum iterations** or wall-clock limit

Diagnostics worth monitoring:

- Cost per iteration (should be monotonically non-increasing in LM/trust-region methods).
- Damping $\lambda$ or trust radius $\Delta$ trends (persistently large $\lambda$ suggests a poor model, bad Jacobians, or a bad initial guess).
- Singular values or condition number of $J$.
- Residual distribution: histogram, per-measurement residual, and outlier count.

---

### Worked Example: Fitting a Nonlinear Model

Fit an exponential-decay model $f(t; a, b, c) = a\,e^{-bt} + c$ to noisy data using Levenberg-Marquardt from `scipy`.

**Example**

```python
import numpy as np
from scipy.optimize import least_squares

# Synthetic data
rng = np.random.default_rng(0)
a_true, b_true, c_true = 2.5, 1.3, 0.5
t = np.linspace(0, 4, 50)
y = a_true * np.exp(-b_true * t) + c_true + 0.05 * rng.standard_normal(t.size)

# Residual function: r_i = f(t_i; x) - y_i
def residuals(x, t, y):
    a, b, c = x
    return a * np.exp(-b * t) + c - y

# Analytic Jacobian, shape (m, n)
def jacobian(x, t, y):
    a, b, c = x
    e = np.exp(-b * t)
    return np.column_stack([e, -a * t * e, np.ones_like(t)])

x0 = np.array([1.0, 1.0, 0.0])

res = least_squares(residuals, x0, jac=jacobian, args=(t, y), method="lm")

print("Estimate:", res.x)
print("Cost (0.5*||r||^2):", res.cost)
print("Iterations (nfev):", res.nfev)

# Parameter covariance estimate: sigma^2 * (J^T J)^{-1}
J = res.jac
dof = t.size - x0.size
sigma2 = 2 * res.cost / dof
cov = sigma2 * np.linalg.inv(J.T @ J)
print("Std. errors:", np.sqrt(np.diag(cov)))
```

**Output**

Values depend on the random seed and library version; a representative result is close to the true parameters, for example:

```text
Estimate: [2.49  1.31  0.50]
Cost (0.5*||r||^2): 0.06
Std. errors: [0.03  0.04  0.01]
```

[Inference] Exact numbers will differ across environments; the estimate should land near $(2.5, 1.3, 0.5)$ given the noise level.

#### Robust Variant with Outliers

```python
# Inject outliers, then use a robust loss
y_out = y.copy()
y_out[[5, 20, 33]] += 3.0

res_l2 = least_squares(residuals, x0, args=(t, y_out), method="trf")
res_rb = least_squares(residuals, x0, args=(t, y_out), method="trf",
                       loss="soft_l1", f_scale=0.1)

print("L2 fit    :", res_l2.x)
print("Robust fit:", res_rb.x)
```

**Note:** `method="lm"` in `scipy.optimize.least_squares` (a MINPACK wrapper) supports only the plain squared loss and does not accept bounds; use `trf` or `dogbox` for robust losses and bounds.

---

### Worked Example: Robotics Calibration (Planar 2-Link Arm)

Estimate link lengths $l_1, l_2$ and joint-1 offset $\theta_0$ from measured end-effector positions. The forward kinematics are:

$$\begin{aligned}
p_x &= l_1 \cos(q_1 + \theta_0) + l_2 \cos(q_1 + \theta_0 + q_2) \\
p_y &= l_1 \sin(q_1 + \theta_0) + l_2 \sin(q_1 + \theta_0 + q_2)
\end{aligned}$$

**Example**

```python
import numpy as np
from scipy.optimize import least_squares

def fk(params, q):
    l1, l2, th0 = params
    a = q[:, 0] + th0
    b = a + q[:, 1]
    return np.column_stack([l1*np.cos(a) + l2*np.cos(b),
                            l1*np.sin(a) + l2*np.sin(b)])

rng = np.random.default_rng(1)
true = np.array([0.42, 0.31, 0.04])          # meters, meters, radians
q = rng.uniform([-1.5, -2.0], [1.5, 2.0], size=(80, 2))
meas = fk(true, q) + 0.001 * rng.standard_normal((80, 2))

def resid(params):
    return (fk(params, q) - meas).ravel()

x0 = np.array([0.40, 0.30, 0.0])              # nominal CAD values
sol = least_squares(resid, x0, x_scale="jac")
print("Calibrated:", sol.x)
```

The solver recovers parameters close to the true values, since the sampled poses excite all parameters. If poses were restricted (for example, $q_2$ fixed), some parameters would become unobservable and $J^\top J$ would become nearly singular, which the covariance estimate would reveal.

---

### Solver Architecture for Robotics Systems

```mermaid
flowchart TD
    A[Sensor data and priors] --> B[Residual / factor definitions]
    B --> C[Linearize: compute r and J at x_k]
    C --> D{Robust kernel?}
    D -- yes --> E[Reweight residuals and Jacobian]
    D -- no --> F[Assemble normal equations]
    E --> F
    F --> G[Solve for step: Cholesky / QR / PCG]
    G --> H[Apply LM damping or trust region]
    H --> I[Retract on manifold: x_k plus step]
    I --> J{Cost decreased?}
    J -- no --> K[Increase damping / shrink radius]
    K --> G
    J -- yes --> L{Converged?}
    L -- no --> C
    L -- yes --> M[Output estimate and covariance]
```

The loop separates model definition (residuals and Jacobians) from the solver core (linear algebra and step control), which is how libraries such as Ceres, g2o, and GTSAM are organized.

---

### Software Ecosystem

| Library | Language | Strengths |
| --- | --- | --- |
| `scipy.optimize.least_squares` | Python | Simple API; `lm`, `trf`, `dogbox`; bounds; robust losses |
| Ceres Solver | C++ | Auto-diff, manifolds, robust loss, sparse and Schur solvers; used in calibration and SfM |
| g2o | C++ | Graph-based optimization for SLAM and bundle adjustment |
| GTSAM | C++/Python | Factor graphs, Lie-group-aware, incremental solving (iSAM2) |
| Eigen `unsupported/LevenbergMarquardt` | C++ | Lightweight embedded LM |
| MATLAB `lsqnonlin` / `lsqcurvefit` | MATLAB | Trust-region-reflective and LM |
| PyTorch / JAX | Python | AD-driven custom NLS and differentiable pipelines |

Library APIs and defaults change between versions; consult the documentation for the version you deploy.

---

### Practical Design Guidance

- **Initialization:** Nonconvexity makes initial guesses critical. Use a closed-form or linear solution (DLT, Kabsch/Umeyama for rigid alignment, linear hand-eye methods) to seed the nonlinear refinement.
- **Scaling:** Parameters with very different magnitudes (meters vs. radians) hurt conditioning. Use Marquardt scaling or explicit parameter scaling (`x_scale`).
- **Gauge freedom:** Problems like SLAM and bundle adjustment are invariant to a global transform (and scale in monocular cases). Fix a pose with a prior or use damping to prevent singular systems.
- **Observability:** Design excitation trajectories so all parameters are observable. Check the singular values of $J$.
- **Real-time constraints:** Limit iterations, warm-start from the previous solution, use sparse solvers, and consider incremental or fixed-lag smoothing.
- **Validation:** Hold out data, inspect residual plots, and compare parameter covariance against repeatability requirements.
- **Numerical precision:** Use double precision for optimization; single precision can stall convergence due to loss of accuracy in $J^\top J$.
- **Behavior variance:** Convergence behavior, iteration counts, and timings depend on problem conditioning, initialization, solver settings, and library version, and may vary across systems.

---

### Common Pitfalls

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Cost does not decrease | Wrong Jacobian sign or error | Gradient check against finite differences |
| Converges to a poor local minimum | Bad initial guess | Better initialization; multi-start; GNC |
| Singular or indefinite $J^\top J$ | Rank deficiency, unobservable parameters | Fix gauge, add priors, use LM or SVD |
| Very slow convergence | Poor scaling or large-residual problem | Rescale parameters; use structured Newton |
| Estimates dominated by a few points | Outliers | Robust loss; outlier rejection (RANSAC) |
| Rotations drift off the manifold | Additive update on quaternion/matrix | Use retraction on the manifold |
| Overconfident covariance | Ignoring correlated noise or model error | Model correlations; inflate covariance; validate |

---

### Conclusion

Nonlinear least squares exploits the sum-of-squares structure to approximate the Hessian with $J^\top J$, giving fast, derivative-only iterations. Gauss-Newton provides the core step, Levenberg-Marquardt and Dogleg add globalization through damping or trust regions, manifold retractions handle rotations and poses, and robust kernels handle outliers. Success in robotics depends as much on problem formulation (residual design, weighting, parameterization, initialization, observability) as on the solver.

**Related Topics**

- Trust-region methods and the Cauchy point
- Lie groups $SO(3)$/$SE(3)$ and on-manifold optimization
- Factor graphs, pose-graph SLAM, and bundle adjustment
- Sparse linear algebra: Schur complement, Cholesky ordering, PCG
- Robust estimation: M-estimators, RANSAC, graduated non-convexity
- Automatic differentiation for Jacobian generation
- Extended and iterated Kalman filters as recursive Gauss-Newton
- Hand-eye and kinematic calibration methods
- Observability analysis and optimal excitation trajectories
- Constrained nonlinear least squares (bounds, SQP, augmented Lagrangian)
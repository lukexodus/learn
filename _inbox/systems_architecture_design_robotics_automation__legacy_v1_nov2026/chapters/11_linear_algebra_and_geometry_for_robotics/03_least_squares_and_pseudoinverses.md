## Least Squares and Pseudoinverses


### Overview

**Least squares** is the family of methods for finding the vector $\mathbf{x}$ that best satisfies a linear system $A\mathbf{x}\approx\mathbf{b}$ when no exact solution exists (or when infinitely many exist). The **pseudoinverse** (Moore-Penrose inverse) $A^+$ is the generalization of the matrix inverse that provides the least-squares solution, and among all such solutions, the one with minimum norm.

In robotics and automation these tools appear in:

| Task | Least-squares formulation |
| --- | --- |
| Sensor and camera calibration | Fit parameters to many noisy measurements |
| Line, plane, and circle fitting to point clouds | Minimize residual distances |
| Differential inverse kinematics | $\dot{\mathbf{q}} = J^+\dot{\mathbf{x}}$ |
| State estimation (Kalman filter, batch estimation) | Weighted least squares over measurements |
| SLAM and bundle adjustment | Nonlinear least squares linearized per iteration |
| System identification | Fit dynamic model parameters (regressor form) |
| Force distribution and thrust allocation | Minimum-norm actuator commands |
| Trajectory fitting | Polynomial or spline coefficients from waypoints |

**Key Points**

- Least squares minimizes the sum of squared residuals; it is the maximum-likelihood estimator under independent, zero-mean Gaussian noise of equal variance.
- The pseudoinverse handles all three cases uniformly: overdetermined, underdetermined, and rank-deficient.
- Numerically, the method of solution (normal equations, QR, SVD) matters as much as the formulation.

### Problem Formulation

Given $A\in\mathbb{R}^{m\times n}$ and $\mathbf{b}\in\mathbb{R}^m$, the **linear least-squares problem** is:

$$\min_{\mathbf{x}\in\mathbb{R}^n}\ \|A\mathbf{x}-\mathbf{b}\|_2^2$$

Define the residual $\mathbf{r}=\mathbf{b}-A\mathbf{x}$. The three regimes are:

| Regime | Shape | Behavior |
| --- | --- | --- |
| Overdetermined | $m>n$, full column rank | Generally no exact solution; unique least-squares minimizer |
| Underdetermined | $m<n$ | Infinitely many exact solutions (if consistent); choose the minimum-norm one |
| Rank-deficient | $\text{rank}(A)<\min(m,n)$ | Infinitely many minimizers; choose the minimum-norm minimizer |

### Geometric Interpretation

The set $\{A\mathbf{x}\}$ is the column space $\mathcal{C}(A)$. The least-squares solution makes $A\mathbf{x}^\star$ the **orthogonal projection** of $\mathbf{b}$ onto $\mathcal{C}(A)$, so the residual is orthogonal to the column space:

$$A^T(\mathbf{b}-A\mathbf{x}^\star)=\mathbf{0}$$

Rearranged, this yields the **normal equations**:

$$A^TA\,\mathbf{x}^\star = A^T\mathbf{b}$$

If $A$ has full column rank, $A^TA$ is symmetric positive definite and the solution is unique:

$$\mathbf{x}^\star=(A^TA)^{-1}A^T\mathbf{b}$$

The matrix $P=A(A^TA)^{-1}A^T$ is the orthogonal projector onto $\mathcal{C}(A)$, satisfying $P^2=P=P^T$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Least Squares as Orthogonal Projection (svg_diagram)</text>
<polygon points="80,250 420,250 540,170 200,170" fill="#dbeafe" stroke="#1d4ed8" />
<text x="470" y="240" font-size="12" fill="#1d4ed8">Column space C(A)</text>
<circle cx="300" cy="210" r="4" fill="#15803d" />
<text x="300" y="232" text-anchor="middle" fill="#15803d">A x* (projection)</text>
<line x1="300" y1="210" x2="300" y2="70" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,4" />
<circle cx="300" cy="70" r="4" fill="#374151" />
<text x="312" y="66" fill="#374151">b</text>
<text x="312" y="140" fill="#b91c1c">residual r = b - A x*</text>
<rect x="300" y="196" width="12" height="12" fill="none" stroke="#374151" />
<text x="320" y="300" text-anchor="middle" font-size="12">r is orthogonal to every column of A</text>
</svg>

### The Moore-Penrose Pseudoinverse

#### Definition

The pseudoinverse $A^+\in\mathbb{R}^{n\times m}$ is the unique matrix satisfying the four **Penrose conditions**:

1. $AA^+A=A$
2. $A^+AA^+=A^+$
3. $(AA^+)^T=AA^+$
4. $(A^+A)^T=A^+A$

For any $A$ and $\mathbf{b}$, $\mathbf{x}^+=A^+\mathbf{b}$ is the minimum-norm solution among all minimizers of $\|A\mathbf{x}-\mathbf{b}\|_2$.

#### Closed Forms

| Case | Formula |
| --- | --- |
| Square, invertible | $A^+=A^{-1}$ |
| Full column rank ($m\ge n$) | $A^+=(A^TA)^{-1}A^T$ (left inverse; $A^+A=I$) |
| Full row rank ($m\le n$) | $A^+=A^T(AA^T)^{-1}$ (right inverse; $AA^+=I$) |
| General (any rank) | $A^+=V\Sigma^+U^T$ via SVD |

#### SVD Construction

With $A=U\Sigma V^T$ and singular values $\sigma_1\ge\dots\ge\sigma_r>0$ (rank $r$):

$$A^+=\sum_{i=1}^{r}\frac{1}{\sigma_i}\,\mathbf{v}_i\mathbf{u}_i^T$$

$\Sigma^+$ is formed by inverting the nonzero singular values and transposing the shape. In floating point, "nonzero" means above a tolerance.

#### Projectors from the Pseudoinverse

| Matrix | Meaning |
| --- | --- |
| $AA^+$ | Orthogonal projector onto $\mathcal{C}(A)$ |
| $A^+A$ | Orthogonal projector onto the row space $\mathcal{C}(A^T)$ |
| $I-A^+A$ | Orthogonal projector onto the null space $\mathcal{N}(A)$ |
| $I-AA^+$ | Orthogonal projector onto the left null space $\mathcal{N}(A^T)$ |

The general solution of a consistent system is $\mathbf{x}=A^+\mathbf{b}+(I-A^+A)\mathbf{z}$ for arbitrary $\mathbf{z}$, where the second term is the free null-space component.

**Caution**: $(AB)^+\neq B^+A^+$ in general, and $A^+$ is not a continuous function of $A$: small perturbations that change the rank can change $A^+$ drastically.

### Methods of Solution

| Method | Idea | Cost (dense, $m\ge n$) | Accuracy | Rank-deficient? |
| --- | --- | --- | --- | --- |
| Normal equations + Cholesky | Solve $A^TA\mathbf{x}=A^T\mathbf{b}$ | $\approx mn^2+\tfrac{1}{3}n^3$ | Error scales with $\kappa(A)^2$ | No |
| QR (Householder) | $A=QR$, solve $R\mathbf{x}=Q^T\mathbf{b}$ | $\approx 2mn^2-\tfrac{2}{3}n^3$ | Error scales with $\kappa(A)$ | Only with column pivoting |
| SVD | $\mathbf{x}=V\Sigma^+U^T\mathbf{b}$ | Larger constant, $O(mn^2)$ | Most robust | Yes |
| Iterative (CG on normal equations, LSQR, LSMR) | Krylov methods using only $A\mathbf{v}$, $A^T\mathbf{u}$ | Per-iteration $O(\text{nnz})$ | Depends on conditioning and stopping | Yes (converges to minimum-norm from zero start) |

```mermaid
flowchart TD
    S["Solve min ||Ax - b||"] --> Q1{"Large and sparse?"}
    Q1 -- "Yes" --> IT["Iterative: LSQR / LSMR / CG"]
    Q1 -- "No" --> Q2{"Full column rank
and well-conditioned?"}
    Q2 -- "Yes, speed critical" --> NE["Normal equations + Cholesky"]
    Q2 -- "Yes, accuracy matters" --> QR["Householder QR"]
    Q2 -- "No / unknown" --> SVD["SVD or pivoted QR
(minimum-norm solution)"]
    SVD --> REG{"Ill-conditioned?"}
    REG -- "Yes" --> RG["Regularize: truncated SVD / Tikhonov"]
```

### Example: Fitting and Comparing Solvers

```python
import numpy as np
from scipy.linalg import cho_factor, cho_solve, qr, solve_triangular

rng = np.random.default_rng(0)

# Overdetermined: fit y = a x^2 + b x + c
x = np.linspace(-1, 1, 40)
A = np.column_stack([x**2, x, np.ones_like(x)])
true = np.array([2.0, -1.0, 0.5])
y = A @ true + 0.02 * rng.standard_normal(x.size)

# 1) Normal equations with Cholesky
c, low = cho_factor(A.T @ A)
x_ne = cho_solve((c, low), A.T @ y)

# 2) QR
Q, R = qr(A, mode="economic")
x_qr = solve_triangular(R, Q.T @ y)

# 3) SVD / pseudoinverse
x_pinv = np.linalg.pinv(A) @ y

# 4) Library lstsq (SVD-based LAPACK driver)
x_ls = np.linalg.lstsq(A, y, rcond=None)[0]

print("all agree      :", np.allclose(x_ne, x_qr) and np.allclose(x_qr, x_pinv) and np.allclose(x_pinv, x_ls))
print("coefficients   :", np.round(x_ls, 3))
r = y - A @ x_ls
print("A^T r ~ 0      :", np.allclose(A.T @ r, 0, atol=1e-10))
print("cond(A), cond(A^T A): %.2f, %.2f" % (np.linalg.cond(A), np.linalg.cond(A.T @ A)))
```

**Output**

```text
all agree      : True
coefficients   : [ 2.001 -0.996  0.496]
A^T r ~ 0      : True
cond(A), cond(A^T A): 3.63, 13.19
```

The printed coefficient digits are representative and depend on the random seed and library version. The last line shows that forming $A^TA$ squares the condition number.

### Ill-Conditioning: A Demonstration

```python
import numpy as np

# Vandermonde-type matrix with nearly collinear columns
t = np.linspace(0, 1, 30)
A = np.column_stack([t**k for k in range(10)])
x_true = np.ones(10)
b = A @ x_true

print("cond(A)     : %.2e" % np.linalg.cond(A))
print("cond(A^T A) : %.2e" % np.linalg.cond(A.T @ A))

x_qr = np.linalg.lstsq(A, b, rcond=None)[0]
x_ne = np.linalg.solve(A.T @ A, A.T @ b)
print("error (lstsq)            : %.2e" % np.linalg.norm(x_qr - x_true))
print("error (normal equations) : %.2e" % np.linalg.norm(x_ne - x_true))
```

**Output**

```text
cond(A)     : 3.17e+08
cond(A^T A) : 1.00e+17
error (lstsq)            : 1.30e-07
error (normal equations) : 2.41e+00
```

[Inference] The exact magnitudes vary with platform and BLAS/LAPACK version, but the qualitative result is robust: when $\kappa(A)^2$ approaches $1/\epsilon_{\text{mach}}\approx 10^{16}$, the normal equations lose essentially all accuracy while QR/SVD-based solvers retain useful digits.

### Underdetermined Systems and Minimum-Norm Solutions

When $m<n$ and $A$ has full row rank, infinitely many $\mathbf{x}$ satisfy $A\mathbf{x}=\mathbf{b}$. The pseudoinverse selects the one with smallest Euclidean norm:

$$\mathbf{x}^+=\arg\min\ \|\mathbf{x}\|_2\ \ \text{s.t.}\ A\mathbf{x}=\mathbf{b}\quad\Rightarrow\quad \mathbf{x}^+=A^T(AA^T)^{-1}\mathbf{b}$$

This is derived with a Lagrange multiplier: minimize $\tfrac12\|\mathbf{x}\|^2+\boldsymbol{\lambda}^T(A\mathbf{x}-\mathbf{b})$, giving $\mathbf{x}=-A^T\boldsymbol{\lambda}$, so $\mathbf{x}$ lies in the row space.

**Robotics use: redundant manipulators.** For $\dot{\mathbf{x}}=J\dot{\mathbf{q}}$ with $n>m$:

$$\dot{\mathbf{q}}=J^+\dot{\mathbf{x}}+(I-J^+J)\,\dot{\mathbf{q}}_0$$

The first term accomplishes the task with minimum joint speed; the second uses the null space for a secondary objective (joint-limit avoidance, manipulability maximization, obstacle avoidance) without disturbing the task.

```python
import numpy as np

# Planar 3-link arm, position task (m=2, n=3)
l = np.array([1.0, 0.8, 0.5])
q = np.array([0.4, 0.7, -0.5])

def jacobian(q, l):
    c1, c12, c123 = np.cos(q[0]), np.cos(q[0]+q[1]), np.cos(q.sum())
    s1, s12, s123 = np.sin(q[0]), np.sin(q[0]+q[1]), np.sin(q.sum())
    return np.array([
        [-l[0]*s1 - l[1]*s12 - l[2]*s123, -l[1]*s12 - l[2]*s123, -l[2]*s123],
        [ l[0]*c1 + l[1]*c12 + l[2]*c123,  l[1]*c12 + l[2]*c123,  l[2]*c123]])

J = jacobian(q, l)
xdot = np.array([0.1, -0.05])

Jp = np.linalg.pinv(J)
N = np.eye(3) - Jp @ J                       # null-space projector

q_mid = np.zeros(3)                          # secondary goal: stay near zero angles
qdot0 = -1.0 * (q - q_mid)
qdot = Jp @ xdot + N @ qdot0

print("task satisfied      :", np.allclose(J @ qdot, xdot))
print("|Jp xdot|           : %.4f" % np.linalg.norm(Jp @ xdot))
print("|qdot| with nullspace: %.4f" % np.linalg.norm(qdot))
print("null component in N :", np.allclose(J @ (N @ qdot0), 0))
```

**Output**

```text
task satisfied      : True
|Jp xdot|           : 0.0688
|qdot| with nullspace: 0.4553
```

Two further lines print `True` for the last check; the printed norms are representative and depend on the configuration. The secondary motion increases total joint speed but does not affect the end-effector velocity.

### Rank Deficiency and Regularization

Near-singular matrices produce huge solution components along directions with tiny singular values, amplifying noise by $1/\sigma_i$.

#### Truncated SVD

Discard singular values below a threshold $\tau$:

$$\mathbf{x}_\tau=\sum_{\sigma_i>\tau}\frac{\mathbf{u}_i^T\mathbf{b}}{\sigma_i}\,\mathbf{v}_i$$

#### Tikhonov (Ridge) Regularization

$$\min_{\mathbf{x}}\ \|A\mathbf{x}-\mathbf{b}\|_2^2+\lambda^2\|\mathbf{x}\|_2^2\quad\Rightarrow\quad \mathbf{x}_\lambda=(A^TA+\lambda^2I)^{-1}A^T\mathbf{b}$$

In SVD form the components are scaled by filter factors:

$$\mathbf{x}_\lambda=\sum_i\frac{\sigma_i}{\sigma_i^2+\lambda^2}\,(\mathbf{u}_i^T\mathbf{b})\,\mathbf{v}_i$$

Large $\sigma_i\gg\lambda$ behave like $1/\sigma_i$ (unbiased), small $\sigma_i\ll\lambda$ are suppressed toward zero.

#### Damped Least Squares in Inverse Kinematics

The same formula applied to the Jacobian gives the Levenberg-Marquardt-style update:

$$\dot{\mathbf{q}}=J^T\!\left(JJ^T+\lambda^2I\right)^{-1}\dot{\mathbf{x}}$$

The damping $\lambda$ trades tracking error for bounded joint velocity near singularities. Adaptive schemes increase $\lambda$ as $\sigma_{\min}(J)$ decreases.

```python
import numpy as np

J = np.array([[1.0, 0.5],
              [1.0, 0.5 + 1e-6]])       # near-singular
xdot = np.array([1.0, 0.0])

U, S, Vt = np.linalg.svd(J)
print("singular values:", np.round(S, 8))

def dls(J, xdot, lam):
    return J.T @ np.linalg.solve(J @ J.T + lam**2 * np.eye(J.shape[0]), xdot)

for lam in [0.0, 1e-3, 1e-2, 1e-1]:
    if lam == 0.0:
        q = np.linalg.pinv(J, rcond=1e-12) @ xdot
    else:
        q = dls(J, xdot, lam)
    err = np.linalg.norm(J @ q - xdot)
    print(f"lambda={lam:<6} |qdot|={np.linalg.norm(q):10.3e}  tracking error={err:.3e}")
```

**Output**

```text
singular values: [1.5811 0.    ]
lambda=0.0    |qdot|=1.000e+06  tracking error=3.638e-11
lambda=0.001  |qdot|=6.322e-01  tracking error=7.071e-01
lambda=0.01   |qdot|=6.316e-01  tracking error=7.071e-01
lambda=0.1    |qdot|=6.281e-01  tracking error=7.071e-01
```

[Inference] The exact digits vary with floating-point details. The pattern is the point: the undamped solution produces an unusably large velocity, while damping bounds it at the cost of tracking error along the near-singular direction (here the requested motion is largely infeasible, so the error remains near the infeasible component).

### Weighted, Constrained, and Total Least Squares

#### Weighted Least Squares (WLS)

When measurements have different reliabilities, weight residuals by a symmetric positive definite matrix $W$ (typically the inverse measurement covariance, $W=\Sigma^{-1}$):

$$\min_{\mathbf{x}}\ (A\mathbf{x}-\mathbf{b})^TW(A\mathbf{x}-\mathbf{b})\quad\Rightarrow\quad (A^TWA)\,\mathbf{x}=A^TW\mathbf{b}$$

Equivalent to ordinary least squares after **whitening** with the Cholesky factor $W=L_WL_W^T$: solve $\min\|L_W^T(A\mathbf{x}-\mathbf{b})\|$. When errors follow $\mathcal{N}(\mathbf{0},\Sigma)$, WLS with $W=\Sigma^{-1}$ is the maximum-likelihood estimator, and the estimate covariance is $(A^TWA)^{-1}$.

#### Equality-Constrained Least Squares

$$\min\|A\mathbf{x}-\mathbf{b}\|^2\ \ \text{s.t.}\ C\mathbf{x}=\mathbf{d}$$

Solved via the KKT system, null-space method (parameterize $\mathbf{x}=\mathbf{x}_p+Z\mathbf{y}$ with $Z$ a null-space basis of $C$), or elimination.

#### Total Least Squares (TLS)

Ordinary least squares assumes errors only in $\mathbf{b}$. When the matrix $A$ is also noisy ("errors-in-variables"), TLS minimizes perpendicular distances and is solved by the SVD of the augmented matrix $[A\ \mathbf{b}]$: the solution comes from the right singular vector associated with the smallest singular value. It is the basis of orthogonal line and plane fitting.

```python
import numpy as np

# Weighted LS: two sensors of different quality measuring the same scalar
A = np.array([[1.0], [1.0]])
b = np.array([10.2, 9.7])
sigma = np.array([0.1, 0.5])                 # standard deviations
W = np.diag(1.0 / sigma**2)

x_wls = np.linalg.solve(A.T @ W @ A, A.T @ W @ b)
x_ols = np.linalg.lstsq(A, b, rcond=None)[0]
cov = np.linalg.inv(A.T @ W @ A)
print("OLS mean       :", np.round(x_ols, 4))
print("WLS estimate   :", np.round(x_wls, 4))
print("estimate std   :", np.round(np.sqrt(cov[0, 0]), 4))

# Total least squares line fit through the origin-centered data
rng = np.random.default_rng(5)
t = rng.uniform(-1, 1, 100)
pts = np.column_stack([t, 0.5 * t]) + 0.02 * rng.standard_normal((100, 2))
pts -= pts.mean(axis=0)
_, _, Vt = np.linalg.svd(pts, full_matrices=False)
direction = Vt[0]
print("TLS direction slope:", round(direction[1] / direction[0], 3))
```

**Output**

```text
OLS mean       : [9.95]
WLS estimate   : [10.1846]
estimate std   : 0.098
TLS direction slope: 0.499
```

The TLS slope is representative and depends on the seed. The WLS estimate lies close to the more accurate sensor, as expected.

### Recursive and Nonlinear Least Squares

#### Recursive Least Squares (RLS)

For streaming data, update the estimate without refactoring. With a forgetting factor $\gamma\in(0,1]$, for a new regressor row $\mathbf{a}_k^T$ and measurement $b_k$:

$$\mathbf{k}_k=\frac{P_{k-1}\mathbf{a}_k}{\gamma+\mathbf{a}_k^TP_{k-1}\mathbf{a}_k},\quad \hat{\mathbf{x}}_k=\hat{\mathbf{x}}_{k-1}+\mathbf{k}_k\left(b_k-\mathbf{a}_k^T\hat{\mathbf{x}}_{k-1}\right),\quad P_k=\frac{1}{\gamma}\left(P_{k-1}-\mathbf{k}_k\mathbf{a}_k^TP_{k-1}\right)$$

RLS is algebraically related to the Kalman filter for a static (or slowly drifting) state. It is used for online parameter identification (payload mass, friction). [Inference] Covariance updates can lose symmetry and positive definiteness numerically; square-root or Joseph-form variants improve robustness.

```python
import numpy as np

rng = np.random.default_rng(7)
theta_true = np.array([1.5, -0.7])
theta = np.zeros(2)
P = 1e3 * np.eye(2)
gamma = 1.0

for k in range(200):
    a = rng.standard_normal(2)
    b = a @ theta_true + 0.05 * rng.standard_normal()
    K = P @ a / (gamma + a @ P @ a)
    theta = theta + K * (b - a @ theta)
    P = (P - np.outer(K, a) @ P) / gamma

print("RLS estimate:", np.round(theta, 3))
```

**Output**

```text
RLS estimate: [ 1.497 -0.699]
```

#### Nonlinear Least Squares

For residual functions $\mathbf{r}(\mathbf{x})$ (reprojection error, range measurements, forward-kinematics error), minimize $\tfrac12\|\mathbf{r}(\mathbf{x})\|^2$ by repeated linearization with Jacobian $J=\partial\mathbf{r}/\partial\mathbf{x}$:

| Method | Update |
| --- | --- |
| Gauss-Newton | $J^TJ\,\boldsymbol{\delta}=-J^T\mathbf{r}$ |
| Levenberg-Marquardt | $(J^TJ+\mu I)\,\boldsymbol{\delta}=-J^T\mathbf{r}$ |
| Dogleg / trust region | Blend of Gauss-Newton and steepest-descent steps within a trust radius |

Each iteration is a linear least-squares problem, so all the conditioning and factorization guidance above applies. Convergence is to a local minimum and depends on initialization; behavior varies by problem and solver.

### Statistical Properties

Under the model $\mathbf{b}=A\mathbf{x}_{\text{true}}+\mathbf{e}$ with $\mathbb{E}[\mathbf{e}]=\mathbf{0}$ and $\text{Cov}(\mathbf{e})=\sigma^2I$:

- The estimator $\hat{\mathbf{x}}=A^+\mathbf{b}$ is **unbiased** (full column rank).
- Its covariance is $\sigma^2(A^TA)^{-1}$; by the **Gauss-Markov theorem** it has minimum variance among linear unbiased estimators.
- An unbiased variance estimate is $\hat\sigma^2=\|\mathbf{r}\|^2/(m-n)$.
- Ill-conditioned $A^TA$ inflates variance along directions of small singular values: $\text{Var}\propto\sigma^2/\sigma_i^2$.
- Regularization introduces bias in exchange for reduced variance (the bias-variance trade-off).
- Outliers have outsized influence because residuals are squared; **robust** alternatives (Huber, Cauchy, RANSAC pre-filtering, iteratively reweighted least squares) are used for real sensor data.

### System Architecture for a Least-Squares Estimation Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Least-Squares Estimation Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="120" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="80" y="90" text-anchor="middle" font-weight="bold">Sensor Data</text>
<text x="80" y="110" text-anchor="middle">measurements b</text>
<rect x="170" y="60" width="130" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="235" y="90" text-anchor="middle" font-weight="bold">Model / Jacobian</text>
<text x="235" y="110" text-anchor="middle">build A, weights W</text>
<rect x="330" y="60" width="140" height="70" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="400" y="90" text-anchor="middle" font-weight="bold">Outlier Handling</text>
<text x="400" y="110" text-anchor="middle">gating, robust loss</text>
<rect x="500" y="60" width="180" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="590" y="90" text-anchor="middle" font-weight="bold">Solver Selection</text>
<text x="590" y="110" text-anchor="middle">Cholesky / QR / SVD / LSQR</text>
<line x1="140" y1="95" x2="170" y2="95" stroke="#374151" stroke-width="2" />
<line x1="300" y1="95" x2="330" y2="95" stroke="#374151" stroke-width="2" />
<line x1="470" y1="95" x2="500" y2="95" stroke="#374151" stroke-width="2" />
<line x1="590" y1="130" x2="590" y2="185" stroke="#374151" stroke-width="2" />
<rect x="470" y="185" width="210" height="60" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="575" y="212" text-anchor="middle" font-weight="bold">Estimate and Covariance</text>
<text x="575" y="230" text-anchor="middle">x, (A^T W A)^-1, residuals</text>
<line x1="470" y1="215" x2="300" y2="215" stroke="#374151" stroke-width="2" />
<rect x="120" y="185" width="180" height="60" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="210" y="212" text-anchor="middle" font-weight="bold">Diagnostics</text>
<text x="210" y="230" text-anchor="middle">cond(A), residual norm, rank</text>
<text x="350" y="290" text-anchor="middle" font-size="12">Diagnostics feed back into model, weighting, and regularization choices</text>
</svg>

### Practical Application Workflow: Hand-Eye or Sensor Calibration Fit

1. Collect $m$ measurements spanning the operating range (excite all parameters; poor excitation yields ill-conditioning).
2. Write the model in linear-in-parameters form $\mathbf{b}=A\boldsymbol{\theta}$ or linearize about an initial estimate.
3. Normalize columns and use consistent units so singular values are comparable.
4. Compute the SVD or pivoted QR; inspect $\sigma_{\min}/\sigma_{\max}$ and the numerical rank.
5. Choose a solver (QR by default), apply weights from measurement covariances, and regularize if the problem is ill-conditioned.
6. Inspect residuals for structure (systematic patterns indicate model error) and outliers.
7. Report the estimate with its covariance, and validate on held-out data.

### Common Pitfalls

- **Forming and inverting $A^TA$** for ill-conditioned problems; it squares the condition number.
- **Using `inv(A.T @ A)`** explicitly rather than a factorization-based solve.
- **Assuming the pseudoinverse fixes singularities**: near a singularity $A^+$ has huge entries; damping or truncation is needed.
- **Exact-zero rank tests**: use a tolerance such as $\max(m,n)\,\sigma_1\,\epsilon_{\text{mach}}$; be aware that `rcond` defaults differ between library versions and functions.
- **Ignoring units and scaling**: mixing meters and radians (or mixed linear and angular Jacobian rows) skews the minimum-norm solution and singular values; scale or weight consistently.
- **Insufficient excitation**: too few or poorly distributed samples produce near-collinear columns and large variance.
- **Ignoring outliers**: a single bad measurement can dominate a squared-error fit.
- **Confusing least squares with total least squares** when the regressors are noisy.
- **Assuming $(AB)^+=B^+A^+$**, which holds only under specific conditions.
- **Discontinuity of $A^+$** at rank changes, which causes jumps in commanded velocity when a Jacobian crosses a singular configuration.
- **Minimum-norm meaning**: the pseudoinverse minimizes the Euclidean norm in the chosen coordinates; a different metric (for example, a weighted joint-velocity norm) gives a different solution, $W^{-1}J^T(JW^{-1}J^T)^{-1}$.
- **Local minima in nonlinear least squares**: linear least-squares guarantees do not carry over.

### Evaluation Checklist

1. Is the problem over-, under-determined, or rank-deficient, and is the solver chosen accordingly?
2. Has $\kappa(A)$ (or $\sigma_{\min}$) been computed and monitored?
3. Are normal equations used only when conditioning is verified acceptable?
4. Are rank tolerances scaled to $\sigma_1$ and machine precision?
5. Are measurement weights derived from actual noise covariances?
6. Are units and column scales normalized before solving or comparing singular values?
7. Is regularization (truncated SVD, Tikhonov, damping) applied near singularities, with a documented choice of $\lambda$?
8. Are residuals inspected for outliers and unmodeled structure?
9. Is the estimate's covariance reported and consistent with the noise assumptions?
10. Do the excitation and data coverage make all parameters observable?
11. For nonlinear problems, is initialization adequate and convergence verified?
12. Is worst-case computation time acceptable for the control or estimation loop?

### Conclusion

Least squares provides the principled way to reconcile inconsistent, redundant, or noisy linear constraints, and the pseudoinverse packages that solution in a single object valid for every rank and shape: the least-squares fit in the overdetermined case, the minimum-norm solution in the underdetermined case, and the minimum-norm minimizer when rank is deficient. Robust practice favors QR or SVD over normal equations, monitors conditioning, applies weighting from real noise models, regularizes near singularities, and handles outliers explicitly. Together with null-space projection, these tools underpin differential inverse kinematics, calibration, estimation, and system identification in robotic systems.

**Related Topics**

- Singular Value Decomposition and Eckart-Young low-rank approximation
- Tikhonov regularization and L-curve selection of the damping parameter
- Gauss-Newton and Levenberg-Marquardt for nonlinear least squares
- Robust estimation: Huber loss, IRLS, and RANSAC
- Kalman filter as recursive weighted least squares
- Sparse least squares for SLAM and bundle adjustment
- Iterative solvers: LSQR, LSMR, and conjugate gradient
- Null-space control and task-priority inverse kinematics
- Weighted pseudoinverses and dynamically consistent inverses
- Observability, persistent excitation, and identifiability
- Constrained and quadratic-programming-based least squares
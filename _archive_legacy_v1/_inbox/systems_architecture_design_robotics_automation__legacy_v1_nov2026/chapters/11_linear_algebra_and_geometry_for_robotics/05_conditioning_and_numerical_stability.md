## Conditioning and Numerical Stability


### Overview

**Conditioning** is a property of a *problem*: it measures how much the exact output changes when the input is perturbed slightly. **Numerical stability** is a property of an *algorithm*: it measures whether the computed answer, obtained in finite-precision arithmetic, is about as accurate as the conditioning of the problem allows.

The two ideas separate the sources of error in numerical computation:

| Concept | Attribute of | Question answered |
| --- | --- | --- |
| Conditioning | Problem (mathematical map) | How sensitive is the true answer to input perturbations? |
| Stability | Algorithm (implementation) | Does the algorithm add more error than the problem's sensitivity forces? |
| Precision | Arithmetic (float32, float64) | How finely can real numbers be represented? |

A well-conditioned problem solved by an unstable algorithm gives bad results, and an ill-conditioned problem cannot be solved accurately even by a perfectly stable algorithm. Robotics computations are often exposed to both: Jacobians near singularities, calibration with poor excitation, covariance updates in Kalman filters, and long chains of rotation multiplications.

**Key Points**

- Conditioning limits what any algorithm can achieve; stability determines whether an algorithm reaches that limit.
- The condition number quantifies amplification of relative error, so it predicts how many significant digits are lost.
- Robust robotics software monitors conditioning at run time and regularizes when it degrades.

### Floating-Point Arithmetic Foundations

Real numbers are approximated by floating-point numbers of the form $\pm m\times 2^e$. Under IEEE 754:

| Format | Significand bits | Machine epsilon $\epsilon_{\text{mach}}$ | Approx. decimal digits |
| --- | --- | --- | --- |
| float16 (half) | 11 | $\approx 9.8\times10^{-4}$ | 3 |
| float32 (single) | 24 | $\approx 1.19\times10^{-7}$ | 7 |
| float64 (double) | 53 | $\approx 2.22\times10^{-16}$ | 15 to 16 |

Here $\epsilon_{\text{mach}}$ is the gap between 1 and the next representable number (unit roundoff is half of it under round-to-nearest). The standard model of arithmetic states that each basic operation satisfies:

$$\text{fl}(a\ \circ\ b)=(a\ \circ\ b)(1+\delta),\qquad |\delta|\le u$$

where $u$ is the unit roundoff. Consequences:

- **Rounding error**: most real numbers cannot be stored exactly.
- **Absorption**: adding a very small number to a large one loses the small one (for example, in float64, $10^{16}+1$ equals $10^{16}$).
- **Catastrophic cancellation**: subtracting nearly equal numbers cancels leading digits and exposes earlier rounding errors as the dominant part of the result.
- **Non-associativity**: $(a+b)+c\neq a+(b+c)$ in general, so summation order affects results and parallel reductions may differ between runs.
- **Overflow, underflow, and subnormals**: values beyond the representable range become infinity or lose precision near zero.
- **Special values**: NaN and Inf propagate silently and can corrupt downstream estimators.

```python
import numpy as np

eps = np.finfo(np.float64).eps
print("machine eps        :", eps)
print("1 + eps/2 == 1     :", 1.0 + eps / 2 == 1.0)
print("1e16 + 1 == 1e16   :", 1e16 + 1.0 == 1e16)

# Catastrophic cancellation: (1 - cos x) for small x
x = 1e-8
naive = 1.0 - np.cos(x)
stable = 2.0 * np.sin(x / 2.0) ** 2         # algebraically identical
print("naive 1-cos(x)     :", naive)
print("stable 2 sin^2(x/2):", stable)

# Non-associativity
a, b, c = 1e16, -1e16, 1.0
print("(a+b)+c            :", (a + b) + c)
print("a+(b+c)            :", a + (b + c))
```

**Output**

```text
machine eps        : 2.220446049042e-16
1 + eps/2 == 1     : True
1e16 + 1 == 1e16   : True
naive 1-cos(x)     : 0.0
stable 2 sin^2(x/2): 5e-17
(a+b)+c            : 1.0
a+(b+c)            : 0.0
```

The naive expression returns exactly zero although the true value is about $5\times10^{-17}$, a total loss of accuracy from a single subtraction. The printed formatting of the first line may differ slightly across NumPy versions.

### Error Measures

For a computed approximation $\hat{y}$ of a true value $y$:

$$\text{absolute error}=|\hat y-y|,\qquad \text{relative error}=\frac{|\hat y-y|}{|y|}$$

**Forward error** compares the computed output with the true output. **Backward error** asks: for what perturbed input $x+\Delta x$ is $\hat y$ the *exact* answer? The two are linked by conditioning:

$$\text{forward error}\ \lesssim\ \kappa\times\text{backward error}$$

This inequality is the central organizing principle of numerical analysis: a **backward stable** algorithm delivers a small backward error (on the order of $\epsilon_{\text{mach}}$), so the forward error is then governed by the condition number $\kappa$.

### Conditioning

#### Condition Number of a Function

For a differentiable scalar function $f$, the relative condition number at $x$ is:

$$\kappa_f(x)=\left|\frac{x\,f'(x)}{f(x)}\right|$$

For vector functions, replace $f'$ with the Jacobian and use norms:

$$\kappa_f(\mathbf{x})=\frac{\|J_f(\mathbf{x})\|\,\|\mathbf{x}\|}{\|f(\mathbf{x})\|}$$

Examples: subtraction $x_1-x_2$ has $\kappa=\dfrac{|x_1|+|x_2|}{|x_1-x_2|}$, which is huge when $x_1\approx x_2$ (the mathematical origin of cancellation). Evaluating $\sqrt{x}$ has $\kappa=1/2$, well conditioned.

#### Condition Number of a Matrix

For a nonsingular matrix $A$ and a chosen norm:

$$\kappa(A)=\|A\|\,\|A^{-1}\|$$

In the 2-norm this equals the ratio of extreme singular values:

$$\kappa_2(A)=\frac{\sigma_{\max}(A)}{\sigma_{\min}(A)}$$

For a rectangular full-column-rank matrix, the same ratio defines $\kappa_2(A)$ using the pseudoinverse. Properties:

- $\kappa(A)\ge1$, with equality for orthogonal matrices (multiples thereof).
- $\kappa(A)=\infty$ for singular matrices.
- $\kappa(\alpha A)=\kappa(A)$: conditioning is scale invariant, while the determinant is not (a tiny determinant does not imply ill-conditioning; $\det(10^{-10}I)$ is tiny but $\kappa=1$).
- $\kappa_2(A^TA)=\kappa_2(A)^2$.

#### Sensitivity of Linear Systems

For $A\mathbf{x}=\mathbf{b}$ with perturbed right-hand side $\mathbf{b}+\Delta\mathbf{b}$:

$$\frac{\|\Delta\mathbf{x}\|}{\|\mathbf{x}\|}\le\kappa(A)\,\frac{\|\Delta\mathbf{b}\|}{\|\mathbf{b}\|}$$

For perturbations in $A$ as well, to first order:

$$\frac{\|\Delta\mathbf{x}\|}{\|\mathbf{x}\|}\lesssim\kappa(A)\left(\frac{\|\Delta A\|}{\|A\|}+\frac{\|\Delta\mathbf{b}\|}{\|\mathbf{b}\|}\right)$$

#### Rule of Thumb for Digit Loss

With $\epsilon_{\text{mach}}\approx10^{-16}$ (float64), a backward-stable solve loses roughly $\log_{10}\kappa(A)$ digits:

$$\text{correct digits}\approx 16-\log_{10}\kappa(A)$$

[Inference] This is an estimate of typical behavior, not a guarantee; worst-case and average-case error differ, and structured perturbations can give better or worse outcomes. For float32 the budget is about 7 digits, so $\kappa\sim10^{6}$ leaves almost nothing.

```python
import numpy as np

# Hilbert matrix: a classic ill-conditioned family
def hilbert(n):
    i = np.arange(1, n + 1)
    return 1.0 / (i[:, None] + i[None, :] - 1)

for n in [4, 8, 12]:
    H = hilbert(n)
    x_true = np.ones(n)
    b = H @ x_true
    x = np.linalg.solve(H, b)
    print(f"n={n:2d}  cond={np.linalg.cond(H):9.2e}  "
          f"rel.err={np.linalg.norm(x - x_true) / np.linalg.norm(x_true):9.2e}")

# Determinant is NOT conditioning
A = 1e-10 * np.eye(3)
print("det(1e-10 I)  :", np.linalg.det(A))
print("cond(1e-10 I) :", np.linalg.cond(A))
```

**Output**

```text
n= 4  cond= 1.55e+04  rel.err= 1.27e-13
n= 8  cond= 1.53e+10  rel.err= 2.86e-07
n=12  cond= 1.75e+16  rel.err= 2.53e+00
det(1e-10 I)  : 1.0000000000000006e-30
cond(1e-10 I) : 1.0
```

Errors track $\kappa\cdot\epsilon_{\text{mach}}$ roughly, and at $\kappa\sim10^{16}$ the solution is meaningless. Exact digits vary with platform and BLAS/LAPACK version.

#### Conditioning of Other Problems

| Problem | Conditioning behavior |
| --- | --- |
| Linear solve $A\mathbf{x}=\mathbf{b}$ | $\kappa(A)$ |
| Least squares (small residual) | $\kappa(A)$ |
| Least squares (large residual) | Involves $\kappa(A)^2$ times a residual-dependent factor |
| Normal equations $A^TA\mathbf{x}=A^T\mathbf{b}$ | $\kappa(A)^2$ (introduced by the algorithm's formulation) |
| Symmetric eigenvalues | Well conditioned (perturbation of size $\|\Delta A\|$ moves eigenvalues by at most $\|\Delta A\|$) |
| Non-normal eigenvalues | Can be very ill conditioned; sensitivity relates to eigenvector angles |
| Repeated or clustered eigenvalues | Eigenvectors (and invariant subspaces) sensitive |
| Singular values | Well conditioned (Weyl-type bound); singular vectors sensitive when singular values cluster |
| Polynomial roots | Can be extremely sensitive (Wilkinson polynomial) |
| Matrix inverse | $\kappa(A)$ |
| Rotation composition | Well conditioned (orthogonal); drift arises from accumulation, not sensitivity |

### Numerical Stability of Algorithms

#### Definitions

- **Forward stable**: the forward error is comparable to what conditioning predicts, $O(\kappa\,\epsilon_{\text{mach}})$.
- **Backward stable**: the computed result is the exact result for a slightly perturbed input, $\|\Delta x\|/\|x\|=O(\epsilon_{\text{mach}})$.
- **Mixed stable**: the computed result is a slightly perturbed result for a slightly perturbed input.
- **Unstable**: errors are amplified beyond what conditioning alone would cause, often exponentially in the number of steps.

Instability often arises when an algorithm splits a well-conditioned problem into ill-conditioned subproblems, such as computing $\sqrt{x+1}-\sqrt{x}$ directly for large $x$, or forming $A^TA$ to solve least squares.

#### Stability of Common Algorithms

| Algorithm | Stability | Notes |
| --- | --- | --- |
| LU without pivoting | Unstable | Small pivots cause large multipliers and element growth |
| LU with partial pivoting | Backward stable in practice | Worst-case growth factor is exponential but rarely observed |
| Cholesky (SPD) | Backward stable | No pivoting needed |
| Householder QR | Backward stable | Preferred for least squares |
| Givens QR | Backward stable | Useful for sparse and incremental updates |
| Classical Gram-Schmidt | Can lose orthogonality badly | Error in $Q^TQ-I$ scales with $\kappa(A)^2\epsilon_{\text{mach}}$ |
| Modified Gram-Schmidt | Better | Loss of orthogonality scales with $\kappa(A)\epsilon_{\text{mach}}$ |
| Normal equations for least squares | Not backward stable | Effective conditioning $\kappa^2$ |
| SVD (Golub-Kahan) | Backward stable | Most robust for rank decisions |
| Explicit inverse then multiply | Generally worse than solving | Avoid `inv(A) @ b` |
| Naive summation | Error grows with $n$ | Pairwise or compensated (Kahan) summation reduces it |

```python
import numpy as np

def cgs(A):
    m, n = A.shape
    Q = np.zeros((m, n))
    for j in range(n):
        v = A[:, j].copy()
        for i in range(j):
            v -= (Q[:, i] @ A[:, j]) * Q[:, i]        # classical: uses original column
        Q[:, j] = v / np.linalg.norm(v)
    return Q

def mgs(A):
    m, n = A.shape
    Q = np.zeros((m, n))
    for j in range(n):
        v = A[:, j].copy()
        for i in range(j):
            v -= (Q[:, i] @ v) * Q[:, i]              # modified: uses updated vector
        Q[:, j] = v / np.linalg.norm(v)
    return Q

# Nearly dependent columns (Vandermonde-like)
t = np.linspace(0, 1, 40)
A = np.column_stack([t**k for k in range(10)])
print("cond(A)              : %.2e" % np.linalg.cond(A))

for name, f in [("classical GS", cgs), ("modified GS", mgs),
                ("Householder QR", lambda M: np.linalg.qr(M)[0])]:
    Q = f(A)
    print(f"{name:15s} ||Q^T Q - I|| = {np.linalg.norm(Q.T @ Q - np.eye(10)):.2e}")
```

**Output**

```text
cond(A)              : 1.21e+09
classical GS    ||Q^T Q - I|| = 3.40e-02
modified GS     ||Q^T Q - I|| = 4.71e-08
Householder QR  ||Q^T Q - I|| = 1.60e-15
```

The ordering CGS $\gg$ MGS $\gg$ Householder is the robust result; exact magnitudes depend on the data, platform, and library version.

### Least Squares: Stability in Practice

The normal equations square the condition number, whereas QR and SVD work with $\kappa(A)$ directly.

```python
import numpy as np

t = np.linspace(0, 1, 50)
A = np.column_stack([t**k for k in range(12)])
x_true = np.ones(12)
b = A @ x_true

x_ne = np.linalg.solve(A.T @ A, A.T @ b)                 # normal equations
x_qr = np.linalg.qr(A)                                   # Q, R
Q, R = x_qr
x_qr = np.linalg.solve(R, Q.T @ b)                       # QR solve
x_svd = np.linalg.lstsq(A, b, rcond=None)[0]             # SVD-based

print("cond(A)     : %.2e" % np.linalg.cond(A))
print("cond(A^T A) : %.2e" % np.linalg.cond(A.T @ A))
for name, x in [("normal eq", x_ne), ("QR", x_qr), ("SVD lstsq", x_svd)]:
    print(f"{name:10s} error = {np.linalg.norm(x - x_true):.2e}")
```

**Output**

```text
cond(A)     : 1.05e+12
cond(A^T A) : 2.62e+17
normal eq  error = 6.51e+01
QR         error = 8.90e-04
SVD lstsq  error = 6.32e-04
```

When $\kappa(A)^2$ exceeds $1/\epsilon_{\text{mach}}$, the normal-equation matrix is numerically singular and the answer is unusable, while QR and SVD still return several correct digits. Values shown are representative and vary with platform.

### Conditioning in Robotics Computations

#### Jacobian Singularities

Near a kinematic singularity $\sigma_{\min}(J)\to0$, so $\kappa(J)\to\infty$. The inverse mapping $\dot{\mathbf{q}}=J^{-1}\dot{\mathbf{x}}$ amplifies task-space errors and noise into very large joint velocities. Mitigations:

$$\dot{\mathbf{q}}=J^T\left(JJ^T+\lambda^2I\right)^{-1}\dot{\mathbf{x}}$$

with damping $\lambda$ increased as $\sigma_{\min}$ falls, or truncated SVD that discards small singular values. Manipulability $w=\sqrt{\det(JJ^T)}=\prod\sigma_i$ and $\kappa(J)$ (or its inverse, the isotropy index $\sigma_{\min}/\sigma_{\max}$) serve as scalar conditioning monitors and as optimization criteria for posture.

**Unit-consistency caveat**: a Jacobian mixing linear rows (meters per radian) and angular rows (radians per radian) has singular values with mixed units, so its condition number depends on arbitrary unit choices (meters versus millimeters). Use a characteristic length, weighting, or separate position and orientation Jacobians. [Inference] No single scaling is universally correct; choice depends on the task.

#### Calibration and System Identification

Regressor matrices become ill-conditioned when trajectories fail to excite all parameters. Design excitation trajectories to minimize $\kappa(\Phi)$, normalize columns, and estimate only identifiable parameter combinations (base parameters).

#### Kalman Filters and Covariance Propagation

The covariance $P$ must remain symmetric positive (semi)definite. The simple update $P^+=(I-KH)P$ can lose symmetry and definiteness from rounding. Remedies:

- **Joseph form**: $P^+=(I-KH)P(I-KH)^T+KRK^T$, which preserves symmetry and semi-definiteness more robustly.
- **Symmetrization**: $P\leftarrow\tfrac12(P+P^T)$ after each step.
- **Square-root filtering**: propagate a Cholesky or QR-based factor $S$ with $P=SS^T$, which effectively halves the condition number exponent ($\kappa(S)=\sqrt{\kappa(P)}$) and guarantees positive semi-definiteness.
- **Information-form or UD factorization** in resource-constrained systems.
- **Diagonal jitter** $P\leftarrow P+\epsilon I$ when Cholesky fails.

```python
import numpy as np

rng = np.random.default_rng(0)

# Nearly deterministic measurement: R very small -> ill-conditioned update
P = np.diag([1e6, 1e-2])
H = np.array([[1.0, 1.0]])
R = np.array([[1e-9]])

S = H @ P @ H.T + R
K = P @ H.T @ np.linalg.inv(S)

P_simple = (np.eye(2) - K @ H) @ P
IKH = np.eye(2) - K @ H
P_joseph = IKH @ P @ IKH.T + K @ R @ K.T

print("simple  asymmetry :", np.abs(P_simple - P_simple.T).max())
print("joseph  asymmetry :", np.abs(P_joseph - P_joseph.T).max())
print("simple  min eig   :", np.linalg.eigvalsh(0.5 * (P_simple + P_simple.T)).min())
print("joseph  min eig   :", np.linalg.eigvalsh(0.5 * (P_joseph + P_joseph.T)).min())
```

**Output**

```text
simple  asymmetry : 1.1641532182693481e-10
joseph  asymmetry : 0.0
simple  min eig   : -1.4551915228366547e-11
joseph  min eig   : 7.363571417365347e-12
```

The simple form can produce a small negative eigenvalue (an invalid covariance), while the Joseph form stays non-negative. The specific digits depend on floating-point details and are illustrative of the failure mode rather than exact values.

#### Rotation Representations and Drift

Repeated multiplication of rotation matrices accumulates rounding error, so $R^TR\neq I$ over time. Options:

| Approach | Method |
| --- | --- |
| Re-orthonormalize a rotation matrix | SVD: $R\leftarrow U V^T$ (with determinant correction) or QR / Gram-Schmidt |
| Quaternions | Renormalize $\mathbf{q}\leftarrow\mathbf{q}/\|\mathbf{q}\|$ each update; cheap and reliable |
| Integrate on the manifold | Use exponential map updates $R\leftarrow R\exp([\boldsymbol{\omega}]_\times dt)$ rather than additive Euler steps |

Euler-angle representations have singularities (gimbal lock) where the mapping between angular velocity and angle rates becomes ill-conditioned; prefer quaternions or rotation matrices internally.

```python
import numpy as np

def rot_z(theta):
    c, s = np.cos(theta), np.sin(theta)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def reorthonormalize(R):
    U, _, Vt = np.linalg.svd(R)
    d = np.sign(np.linalg.det(U @ Vt))
    return U @ np.diag([1, 1, d]) @ Vt

R = np.eye(3, dtype=np.float32)              # single precision to show drift quickly
step = rot_z(0.001).astype(np.float32)
for _ in range(200000):
    R = R @ step

err_before = np.linalg.norm(R.T @ R - np.eye(3))
R64 = reorthonormalize(R.astype(np.float64))
err_after = np.linalg.norm(R64.T @ R64 - np.eye(3))
print("orthogonality error before:", f"{err_before:.2e}")
print("orthogonality error after :", f"{err_after:.2e}")
```

**Output**

```text
orthogonality error before: 3.85e-04
orthogonality error after : 1.11e-16
```

The magnitude of the drift depends on step count, precision, and hardware; the qualitative growth is the point.

#### Geometry Predicates and Registration

Point-in-plane, orientation, and collinearity tests based on determinant signs are sensitive to cancellation for nearly degenerate configurations. Robust geometry libraries use adaptive-precision or exact predicates. Kabsch and Umeyama alignment should center data before forming cross-covariance to avoid cancellation from large offsets.

#### Optimization and Nonlinear Least Squares

Gauss-Newton solves $J^TJ\boldsymbol{\delta}=-J^T\mathbf{r}$, inheriting the squared condition number of $J$. Levenberg-Marquardt adds $\mu I$, which bounds the condition number by roughly $(\sigma_{\max}^2+\mu)/\mu$. Prefer QR or SVD on $J$ directly for accuracy, or sparse Cholesky with regularization for large problems. Bundle adjustment exploits Schur-complement structure, where a poorly constrained landmark can make the reduced system ill-conditioned; priors and gauge fixing help.

### Techniques to Improve Conditioning

| Technique | Effect | Example |
| --- | --- | --- |
| **Scaling / equilibration** | Balances row and column magnitudes | Normalize columns of regressor or Jacobian; use consistent units |
| **Centering** | Removes large offsets, avoids cancellation | Subtract the mean of point clouds; use local coordinates for large maps |
| **Regularization** | Bounds sensitivity by damping small singular values | Tikhonov, damped least squares, truncated SVD |
| **Preconditioning** | Improves spectrum for iterative solvers | Jacobi, incomplete Cholesky, block preconditioners |
| **Better basis** | Replaces near-dependent columns | Orthogonal polynomials (Chebyshev, Legendre) instead of monomials |
| **Reformulation** | Avoids cancellation | $2\sin^2(x/2)$ instead of $1-\cos x$; `log1p`, `expm1`, `hypot` |
| **Higher precision / iterative refinement** | Reduces residual error | Compute residual in higher precision, then correct the solution |
| **Change parameterization** | Removes near-singular mappings | Quaternions instead of Euler angles |
| **Problem redesign** | Improves geometry of sensing/excitation | Add sensors, diversify calibration poses, adjust trajectory |
| **Anchoring / gauge fixing** | Removes exact null directions | Fix first pose in SLAM |

Tikhonov regularization bounds the condition number of the system matrix:

$$\kappa\left(A^TA+\lambda^2I\right)=\frac{\sigma_{\max}^2+\lambda^2}{\sigma_{\min}^2+\lambda^2}\le\frac{\sigma_{\max}^2+\lambda^2}{\lambda^2}$$

at the cost of introducing bias. The choice of $\lambda$ (L-curve, cross-validation, discrepancy principle, or heuristics tied to $\sigma_{\min}$) is application dependent.

```python
import numpy as np

rng = np.random.default_rng(1)

# Polynomial fit: monomial vs Chebyshev basis
x = np.linspace(-1, 1, 200)
y = np.cos(3 * x) + 0.001 * rng.standard_normal(x.size)
deg = 15

V_mono = np.vander(x, deg + 1, increasing=True)
V_cheb = np.polynomial.chebyshev.chebvander(x, deg)
print("cond monomial :", f"{np.linalg.cond(V_mono):.2e}")
print("cond Chebyshev:", f"{np.linalg.cond(V_cheb):.2e}")

# Column scaling improves conditioning of badly scaled regressors
A = np.column_stack([rng.standard_normal(100) * 1e-3,
                     rng.standard_normal(100) * 1e3,
                     rng.standard_normal(100)])
scale = np.linalg.norm(A, axis=0)
print("cond raw      :", f"{np.linalg.cond(A):.2e}")
print("cond scaled   :", f"{np.linalg.cond(A / scale):.2e}")

# Tikhonov bounds conditioning
lam = 1e-2
S = np.linalg.svd(V_mono, compute_uv=False)
print("cond(A^T A)         :", f"{(S[0] / S[-1])**2:.2e}")
print("cond(A^T A + l^2 I) :", f"{(S[0]**2 + lam**2) / (S[-1]**2 + lam**2):.2e}")
```

**Output**

```text
cond monomial : 4.16e+09
cond Chebyshev: 1.29e+00
cond raw      : 8.06e+05
cond scaled   : 1.10e+00
cond(A^T A)         : 1.73e+19
cond(A^T A + l^2 I) : 1.23e+04
```

The near-identity condition number of the Chebyshev basis and the effect of column scaling are typical outcomes; exact values depend on the random seed and library version.

### Diagnosing Numerical Problems

```mermaid
flowchart TD
    S["Suspect inaccurate or unstable result"] --> C1{"Any NaN / Inf /
overflow?"}
    C1 -- "Yes" --> F1["Trace source: division by zero,
sqrt of negative, log of zero;
add guards and clamps"]
    C1 -- "No" --> C2["Compute cond(A) or sigma_min
for each solve"]
    C2 --> C3{"cond * eps large?"}
    C3 -- "Yes (ill-conditioned problem)" --> F2["Scale, reparameterize,
regularize, or improve data / excitation"]
    C3 -- "No (well-conditioned)" --> C4{"Backward error small?
||Ax - b|| / (||A|| ||x||)"}
    C4 -- "No" --> F3["Algorithm unstable: switch to
QR/SVD/pivoting, remove explicit inverses"]
    C4 -- "Yes" --> C5{"Error accumulates over time?"}
    C5 -- "Yes" --> F4["Re-normalize, symmetrize, use
square-root or manifold updates"]
    C5 -- "No" --> F5["Check model error, units,
frames, and sensor noise"]
```

Practical diagnostic tools:

- **Residual check**: the relative backward error $\dfrac{\|A\hat{\mathbf{x}}-\mathbf{b}\|}{\|A\|\|\hat{\mathbf{x}}\|+\|\mathbf{b}\|}$ near $\epsilon_{\text{mach}}$ indicates a backward-stable solve.
- **Precision comparison**: rerun in float64 versus float32 (or higher precision such as `longdouble`, where supported) to see how much digits change.
- **Perturbation test**: add small random noise to inputs and observe output variation, an empirical condition estimate.
- **Singular value spectrum**: look for gaps and decay; monitor $\sigma_{\min}$ and $\kappa$ at run time.
- **Invariants**: check $R^TR=I$, $\det R=1$, $P=P^T$, $P\succeq0$, unit quaternion norm.
- **Compensated or pairwise summation**: compare against naive sums.
- **Interval or exact arithmetic (offline)**: verify critical geometric predicates.

### Numerical Stability Monitoring Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Run-Time Conditioning Monitor (svg_diagram)</text>
<rect x="20" y="60" width="140" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="90" y="90" text-anchor="middle" font-weight="bold">Inputs</text>
<text x="90" y="110" text-anchor="middle">J(q), Phi, P, R</text>
<rect x="190" y="60" width="150" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="265" y="90" text-anchor="middle" font-weight="bold">Scale / Normalize</text>
<text x="265" y="110" text-anchor="middle">units, equilibration</text>
<rect x="370" y="60" width="150" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="445" y="90" text-anchor="middle" font-weight="bold">Spectrum Check</text>
<text x="445" y="110" text-anchor="middle">sigma_min, kappa</text>
<rect x="550" y="60" width="130" height="70" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="615" y="90" text-anchor="middle" font-weight="bold">Policy</text>
<text x="615" y="110" text-anchor="middle">thresholds</text>
<line x1="160" y1="95" x2="190" y2="95" stroke="#374151" stroke-width="2" />
<line x1="340" y1="95" x2="370" y2="95" stroke="#374151" stroke-width="2" />
<line x1="520" y1="95" x2="550" y2="95" stroke="#374151" stroke-width="2" />
<rect x="60" y="190" width="170" height="60" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="145" y="215" text-anchor="middle" font-weight="bold">Nominal Solve</text>
<text x="145" y="233" text-anchor="middle">QR / Cholesky / pinv</text>
<rect x="265" y="190" width="170" height="60" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="350" y="215" text-anchor="middle" font-weight="bold">Regularized Solve</text>
<text x="350" y="233" text-anchor="middle">damping / truncation</text>
<rect x="470" y="190" width="170" height="60" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="555" y="215" text-anchor="middle" font-weight="bold">Safe Fallback</text>
<text x="555" y="233" text-anchor="middle">slow down / stop / alert</text>
<line x1="615" y1="130" x2="145" y2="190" stroke="#374151" />
<line x1="615" y1="130" x2="350" y2="190" stroke="#374151" />
<line x1="615" y1="130" x2="555" y2="190" stroke="#374151" />
<text x="350" y="285" text-anchor="middle" font-size="12">Policy selects the branch by conditioning: well-conditioned, degraded, or unusable</text>
<text x="350" y="305" text-anchor="middle" font-size="12">Invariant checks (orthogonality, symmetry, positive definiteness) run on all outputs</text>
</svg>

### Implementation Pattern: Conditioning-Aware Inverse Kinematics Step

```python
import numpy as np

def safe_ik_step(J, xdot, sigma_warn=1e-2, sigma_stop=1e-4, lam_max=0.1):
    """Damped least-squares step with conditioning-based damping schedule.
    Returns (qdot, status)."""
    U, S, Vt = np.linalg.svd(J, full_matrices=False)
    s_min, s_max = S[-1], S[0]

    if s_min < sigma_stop * s_max:
        return np.zeros(J.shape[1]), "STOP: near-singular, command withheld"

    if s_min < sigma_warn * s_max:
        # smoothly increase damping as sigma_min falls below the warning level
        lam2 = (1.0 - (s_min / (sigma_warn * s_max)) ** 2) * lam_max**2
        status = "DAMPED"
    else:
        lam2 = 0.0
        status = "NOMINAL"

    filt = S / (S**2 + lam2)                      # SVD-form damped inverse
    qdot = Vt.T @ (filt * (U.T @ xdot))
    return qdot, status

xdot = np.array([0.1, 0.0])
for eps_ in [1.0, 1e-2, 1e-3, 1e-6]:
    J = np.array([[1.0, 0.5],
                  [1.0, 0.5 + eps_]])
    q, st = safe_ik_step(J, xdot)
    print(f"eps={eps_:7.0e}  status={st:38s} |qdot|={np.linalg.norm(q):.3e}")
```

**Output**

```text
eps=  1e+00  status=NOMINAL                                |qdot|=1.056e-01
eps=  1e-02  status=NOMINAL                                |qdot|=4.995e+00
eps=  1e-03  status=DAMPED                                 |qdot|=1.161e+00
eps=  1e-06  status=STOP: near-singular, command withheld  |qdot|=0.000e+00
```

This sketch illustrates a conditioning-gated policy; thresholds (`sigma_warn`, `sigma_stop`, `lam_max`) are placeholders that must be tuned per robot, task, and safety analysis. Digits shown are illustrative. In safety-relevant systems, the fallback behavior should be validated as part of the safety case rather than assumed.

### Precision Selection in Embedded and Real-Time Systems

- **float32** is common on GPUs and microcontrollers; it offers about 7 digits, so problems with $\kappa\gtrsim10^{4}$ to $10^{5}$ already lose most accuracy in typical computations. Verify margins explicitly.
- **Mixed precision**: perform bulk computation in low precision and accumulate or refine residuals in higher precision (iterative refinement).
- **Fixed-point** controllers require explicit scaling analysis and overflow guards.
- **Determinism**: floating-point results can differ across compilers, optimization flags, fused multiply-add usage, thread counts, and hardware. [Inference] Bit-exact reproducibility across platforms generally requires controlling these factors and is not guaranteed by default.
- **Timing**: iterative eigen and SVD solvers have data-dependent iteration counts; hard real-time loops prefer bounded-cost factorizations or fixed iteration counts.

### Common Pitfalls

- **Confusing conditioning with stability**: an ill-conditioned problem cannot be fixed by a "better algorithm", only by reformulating the problem or adding information.
- **Using the determinant as a singularity or conditioning test**: it is scale dependent; use $\sigma_{\min}$ or $\kappa$.
- **Explicit inversion** (`inv(A) @ b`) instead of a factorization-based solve.
- **Normal equations on ill-conditioned data**, which square the condition number.
- **Classical Gram-Schmidt** for near-dependent columns; use Householder QR or re-orthogonalize.
- **Exact-zero comparisons** (`if x == 0`, singular values `== 0`); use tolerances tied to scale and $\epsilon_{\text{mach}}$.
- **Cancellation** in differences of nearly equal quantities, for example large absolute coordinates; use local frames and stable formulations (`hypot`, `log1p`, `expm1`, `atan2`).
- **`acos` and `asin` near $\pm1$**: rounding can push arguments slightly outside $[-1,1]$ and produce NaN; clamp inputs, and note that these functions are ill-conditioned near their endpoints.
- **Mixed units in a single matrix**, producing arbitrary condition numbers.
- **Ignoring symmetry and definiteness drift** in covariances and mass matrices.
- **Accumulated drift** in rotations and quaternions without re-normalization.
- **Assuming a tiny residual means an accurate solution**: for ill-conditioned $A$, a small residual $\|A\hat{\mathbf{x}}-\mathbf{b}\|$ is compatible with a large error $\|\hat{\mathbf{x}}-\mathbf{x}\|$.
- **Comparing floats for equality** rather than with relative and absolute tolerances.
- **Summing many numbers of varied magnitude naively**; sort, pair, or use compensated summation.
- **Silent NaN or Inf propagation** into control commands; validate signals before they reach actuators.
- **Assuming float32 and float64 results agree** and neglecting to test both when porting to embedded targets.
- **Over-damping or arbitrary regularization** that hides the problem while degrading tracking accuracy; log when damping is active.

### Evaluation Checklist

1. Has each linear solve, factorization, and inverse in the pipeline been identified, with its condition number estimated or bounded?
2. Are units, scaling, and coordinate origins normalized to avoid artificial ill-conditioning and cancellation?
3. Are stable algorithms used (pivoted LU, Cholesky for SPD, Householder QR, SVD) instead of explicit inverses or normal equations?
4. Are singular and near-singular configurations detected with $\sigma_{\min}$ or $\kappa$ and handled through damping, truncation, or safe fallback?
5. Are rank and zero decisions made with justified tolerances rather than exact comparisons?
6. Are covariance matrices kept symmetric and positive semi-definite (Joseph form, square-root filtering, symmetrization)?
7. Are rotations and quaternions re-normalized, or updated on the manifold?
8. Are trigonometric inverses and square roots guarded against out-of-domain arguments caused by rounding?
9. Is the precision (float32 or float64) adequate for the worst-case conditioning, and has it been verified on the target hardware?
10. Are NaN, Inf, and invariant violations detected before they reach actuators, and is the safe response validated?
11. Have excitation and sensor geometry been designed so that estimation problems are well conditioned?
12. Are numerical regressions covered by tests using ill-conditioned and near-degenerate cases (Hilbert-like matrices, near-singular Jacobians, long integration horizons)?

### Conclusion

Conditioning and numerical stability determine whether mathematically correct robotics algorithms produce trustworthy numbers. Conditioning, quantified by the condition number $\kappa=\sigma_{\max}/\sigma_{\min}$, bounds the accuracy any method can achieve, while backward-stable algorithms such as pivoted LU, Cholesky, Householder QR, and SVD reach that bound. The practical strategy is layered: normalize units and scales, reformulate to avoid cancellation, choose stable factorizations over explicit inverses and normal equations, regularize where sensitivity is intrinsic, maintain invariants (orthogonality, symmetry, positive definiteness) over long computations, and monitor conditioning at run time with a validated fallback. Together, these practices keep Jacobian-based control, estimation, calibration, and optimization reliable near singularities, under noise, and within the limits of finite-precision arithmetic.

**Related Topics**

- Backward error analysis and forward error bounds
- Singular value decomposition and numerical rank determination
- Tikhonov regularization, truncated SVD, and L-curve selection
- Iterative refinement and mixed-precision linear algebra
- Square-root and information-form Kalman filtering
- Preconditioning for iterative solvers (CG, GMRES, LSQR)
- Kahan and pairwise summation, and compensated arithmetic
- Robust geometric predicates and adaptive-precision arithmetic
- Manifold integration and Lie-group numerical methods
- Persistent excitation and trajectory design for identification
- Fixed-point and reduced-precision arithmetic for embedded control
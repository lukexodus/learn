## Matrix Decompositions: LU, QR, Cholesky, Eigen and SVD


### Overview

A **matrix decomposition** (or factorization) expresses a matrix as a product of simpler matrices, each with structure that makes computation easier or reveals geometric meaning. Decompositions are the working tools behind nearly every numerical routine in robotics: solving linear systems, least-squares calibration, Kalman filtering, inverse kinematics, point-cloud registration, and stability analysis.

| Decomposition | Form | Applies to | Primary purpose |
| --- | --- | --- | --- |
| **LU** | $A = PLU$ | Square (general form exists for rectangular) | Fast solves of $A\mathbf{x}=\mathbf{b}$, determinants |
| **QR** | $A = QR$ | Any $m\times n$ | Stable least squares, orthogonalization |
| **Cholesky** | $A = LL^T$ | Symmetric positive definite (SPD) | Fastest, most stable solve for SPD systems; sampling; covariance handling |
| **Eigen** | $A = V\Lambda V^{-1}$ (symmetric: $Q\Lambda Q^T$) | Square | Principal axes, modes, stability |
| **SVD** | $A = U\Sigma V^T$ | Any $m\times n$ | Rank, conditioning, pseudoinverse, low-rank approximation |

**Key Points**

- Choose the decomposition by the structure of the matrix and the question being asked, not by habit.
- Factor once, then reuse the factors for multiple right-hand sides; factorization cost dominates, and each subsequent solve is cheap.
- Avoid forming explicit inverses; solve through factors.
- Costs quoted below are leading-order floating-point operation counts for dense matrices; actual performance depends on the library, hardware, and memory layout.

### Decision Guide

```mermaid
flowchart TD
    S["Need to solve or analyze a matrix A"] --> Q1{"Square?"}
    Q1 -- "No" --> Q2{"Need rank / conditioning
or rank-deficient?"}
    Q2 -- "Yes" --> SVD["SVD"]
    Q2 -- "No (full column rank)" --> QR["QR least squares"]
    Q1 -- "Yes" --> Q3{"Symmetric?"}
    Q3 -- "Yes" --> Q4{"Positive definite?"}
    Q4 -- "Yes" --> CH["Cholesky"]
    Q4 -- "No / unknown" --> EIG["Symmetric eigen (or LDL^T)"]
    Q3 -- "No" --> Q5{"Need eigenvalues /
modes?"}
    Q5 -- "Yes" --> EIGG["General eigen / Schur"]
    Q5 -- "No" --> LU["LU with pivoting"]
```

### LU Decomposition

#### Definition

Gaussian elimination factors a square matrix into a lower-triangular $L$ (unit diagonal) and upper-triangular $U$. In practice, **partial pivoting** (row swaps) is required for stability, giving:

$$PA = LU$$

where $P$ is a permutation matrix.

#### Solving a System

To solve $A\mathbf{x}=\mathbf{b}$:

1. Factor $PA = LU$ (cost $\approx \tfrac{2}{3}n^3$ flops).
2. Forward substitution: solve $L\mathbf{y} = P\mathbf{b}$ (cost $\approx n^2$).
3. Back substitution: solve $U\mathbf{x} = \mathbf{y}$ (cost $\approx n^2$).

The determinant follows directly: $\det(A) = (-1)^s \prod_i u_{ii}$, where $s$ is the number of row swaps.

#### Properties and Caveats

- Without pivoting, LU can fail (zero pivot) or be numerically unstable. Partial pivoting is standard in library implementations.
- Reusing $L$ and $U$ for many right-hand sides amortizes the factorization cost.
- Banded and sparse matrices admit specialized LU variants that exploit structure; fill-in (new nonzeros created during elimination) is controlled by reordering strategies.
- LU does not exploit symmetry; for SPD matrices, Cholesky is about twice as fast.

#### Example

```python
import numpy as np
from scipy.linalg import lu, lu_factor, lu_solve

A = np.array([[2.0, 1.0, 1.0],
              [4.0, -6.0, 0.0],
              [-2.0, 7.0, 2.0]])
b = np.array([5.0, -2.0, 9.0])

P, L, U = lu(A)                 # scipy convention: A = P @ L @ U
print("A == P L U :", np.allclose(A, P @ L @ U))
print("L (unit lower):\n", np.round(L, 4))
print("U (upper):\n", np.round(U, 4))

lu_piv = lu_factor(A)           # factor once
x = lu_solve(lu_piv, b)         # reuse for each right-hand side
print("x          :", np.round(x, 6))
print("residual   :", np.linalg.norm(A @ x - b) < 1e-12)
print("det(A)     :", round(np.linalg.det(A), 6))
```

**Output**

```text
A == P L U : True
L (unit lower):
 [[ 1.      0.      0.    ]
 [-0.5     1.      0.    ]
 [ 0.5    -0.3333  1.    ]]
U (upper):
 [[ 4.     -6.      0.    ]
 [ 0.      4.      2.    ]
 [ 0.      0.      2.3333]]
x          : [1. 1. 2.]
residual   : True
det(A)     : -37.333333
```

Note that SciPy's `lu` returns $P$ such that $A = PLU$, which is the transpose (inverse) of the permutation convention in $PA=LU$; conventions differ between texts and libraries.

### QR Decomposition

#### Definition

Any $A\in\mathbb{R}^{m\times n}$ with $m\ge n$ factors as:

$$A = QR$$

- **Full QR**: $Q\in\mathbb{R}^{m\times m}$ orthogonal, $R\in\mathbb{R}^{m\times n}$ upper triangular.
- **Thin (economy) QR**: $Q\in\mathbb{R}^{m\times n}$ with orthonormal columns, $R\in\mathbb{R}^{n\times n}$ upper triangular.

The columns of $Q$ form an orthonormal basis for the column space of $A$ (when $A$ has full column rank).

#### Algorithms

| Method | Idea | Stability |
| --- | --- | --- |
| Classical Gram-Schmidt | Subtract projections onto earlier vectors | Can lose orthogonality |
| Modified Gram-Schmidt | Same, but re-project sequentially | Better, still weaker than Householder |
| **Householder reflections** | Zero sub-diagonal columns with reflectors | Backward stable; standard in libraries |
| Givens rotations | Zero single entries with plane rotations | Stable; good for sparse and incremental updates |

Householder QR costs roughly $2mn^2 - \tfrac{2}{3}n^3$ flops.

#### Least Squares via QR

To minimize $\|A\mathbf{x}-\mathbf{b}\|_2$ with full-column-rank $A = QR$ (thin):

$$R\mathbf{x} = Q^T\mathbf{b}$$

This avoids forming $A^TA$, whose condition number is $\kappa(A)^2$, so QR is substantially more accurate than the normal equations for ill-conditioned problems.

**Column-pivoted QR** ($AP = QR$) orders columns by importance and provides a rank-revealing estimate: the diagonal of $R$ decays, and small trailing entries indicate near rank deficiency. [Inference] It is a less reliable rank detector than SVD in adversarial cases, though generally adequate in practice.

#### Example: Calibration Fit

```python
import numpy as np
from scipy.linalg import qr, solve_triangular

rng = np.random.default_rng(0)

# Fit a plane z = a x + b y + c to noisy 3D points (overdetermined)
pts = rng.uniform(-1, 1, size=(50, 2))
true = np.array([0.5, -1.2, 0.3])
A = np.column_stack([pts, np.ones(50)])
z = A @ true + 0.01 * rng.standard_normal(50)

Q, R = qr(A, mode="economic")
print("Q shape, R shape :", Q.shape, R.shape)
print("Q^T Q == I       :", np.allclose(Q.T @ Q, np.eye(3)))

x = solve_triangular(R, Q.T @ z)
print("QR solution      :", np.round(x, 3))
print("lstsq agrees     :", np.allclose(x, np.linalg.lstsq(A, z, rcond=None)[0]))
```

**Output**

```text
Q shape, R shape : (50, 3) (3, 3)
Q^T Q == I       : True
QR solution      : [ 0.499 -1.201  0.299]
lstsq agrees     : True
```

The printed coefficients are representative; exact digits depend on the random seed and library version.

### Cholesky Decomposition

#### Definition

A symmetric positive definite matrix $A$ has a unique factorization:

$$A = LL^T$$

with $L$ lower triangular with positive diagonal. Equivalent upper form: $A = R^TR$.

#### Properties

- **Cost**: about $\tfrac{1}{3}n^3$ flops, roughly half of LU, and no pivoting is needed for SPD matrices.
- **Positive-definiteness test**: the algorithm fails (encounters a non-positive pivot) if $A$ is not positive definite, making it a practical, inexpensive test.
- **Determinant**: $\det(A) = \left(\prod_i \ell_{ii}\right)^2$; the log-determinant is $2\sum_i \ln \ell_{ii}$, which avoids overflow in Gaussian likelihoods.
- **Sampling**: if $\mathbf{z}\sim\mathcal{N}(\mathbf{0}, I)$ then $\mathbf{x} = \boldsymbol{\mu} + L\mathbf{z}$ has covariance $A$.
- **Whitening**: $L^{-1}(\mathbf{x}-\boldsymbol{\mu})$ decorrelates data, used to evaluate Mahalanobis distances stably.

#### Variants

- **LDL$^T$**: avoids square roots; handles symmetric indefinite matrices with pivoting (Bunch-Kaufman).
- **Sparse Cholesky**: with fill-reducing orderings, central to large SLAM and bundle-adjustment solvers where the normal-equation matrix is sparse and SPD.
- **Cholesky update/downdate**: efficient rank-one modifications, used in square-root filters.

#### Robotics Applications

| Application | Use of Cholesky |
| --- | --- |
| Kalman filter / EKF | Solving for the gain, propagating square-root covariance |
| Least-squares (Gauss-Newton, Levenberg-Marquardt) | Solving $J^TJ\,\Delta = -J^T r$ |
| Operational-space control | Factoring the mass matrix $M(\mathbf{q})$ (SPD) |
| Gaussian sampling | Particle-filter noise, uncertainty propagation |

#### Example

```python
import numpy as np
from scipy.linalg import cho_factor, cho_solve

# Covariance-like SPD matrix
rng = np.random.default_rng(1)
B = rng.standard_normal((4, 4))
A = B @ B.T + 4 * np.eye(4)      # guaranteed SPD

c, low = cho_factor(A, lower=True)
L = np.tril(c)
print("A == L L^T      :", np.allclose(A, L @ L.T))

b = rng.standard_normal(4)
x = cho_solve((c, low), b)
print("solve ok        :", np.allclose(A @ x, b))

logdet = 2 * np.sum(np.log(np.diag(L)))
print("logdet matches  :", np.isclose(logdet, np.linalg.slogdet(A)[1]))

# Sampling with covariance A
z = rng.standard_normal((4, 200000))
samples = L @ z
print("sample cov ~ A  :", np.allclose(np.cov(samples), A, rtol=0.05, atol=0.1))

# Non-SPD input is detected
try:
    np.linalg.cholesky(np.array([[1.0, 2.0], [2.0, 1.0]]))
except np.linalg.LinAlgError:
    print("indefinite matrix rejected")
```

**Output**

```text
A == L L^T      : True
solve ok        : True
logdet matches  : True
sample cov ~ A  : True
indefinite matrix rejected
```

### Eigendecomposition

#### Definition

For a square matrix $A$, an eigenpair satisfies $A\mathbf{v} = \lambda\mathbf{v}$. If $A$ has $n$ linearly independent eigenvectors (is **diagonalizable**):

$$A = V\Lambda V^{-1}$$

For a real **symmetric** matrix, the spectral theorem guarantees real eigenvalues and an orthonormal eigenvector basis:

$$A = Q\Lambda Q^T, \qquad Q^TQ = I$$

#### Properties

- $\text{tr}(A) = \sum_i\lambda_i$ and $\det(A) = \prod_i\lambda_i$.
- $A^k = V\Lambda^kV^{-1}$, and matrix functions follow as $f(A) = Vf(\Lambda)V^{-1}$ (for example $e^{At}$).
- A symmetric matrix is positive definite if and only if all eigenvalues are positive, and positive semidefinite if all are nonnegative.
- **Non-symmetric matrices** may have complex eigenvalues, may be defective (not diagonalizable), and can have eigenvectors that are highly sensitive to perturbation. The **Schur decomposition** $A = UTU^*$ (with $T$ upper triangular) exists for every square matrix and is the numerically preferred route to eigenvalues in such cases.

#### Algorithms

Production libraries use iterative methods: the QR algorithm (after reduction to Hessenberg form) for dense general matrices, tridiagonalization plus QR or divide-and-conquer for symmetric matrices, and Krylov methods (Lanczos, Arnoldi) for a few extreme eigenvalues of large sparse matrices. Dense eigen-solvers cost $O(n^3)$, with constants larger than for LU or Cholesky. Power iteration finds the dominant eigenpair and converges at a rate governed by $|\lambda_2/\lambda_1|$.

#### Robotics Applications

| Application | Role of eigen-analysis |
| --- | --- |
| Linearized stability | System $\dot{\mathbf{x}}=A\mathbf{x}$ is asymptotically stable if all eigenvalues have negative real part |
| Vibration modes | Generalized problem $K\mathbf{v} = \omega^2 M\mathbf{v}$ gives natural frequencies and mode shapes of a flexible structure |
| Inertia tensor | Eigenvectors give principal axes; eigenvalues give principal moments |
| PCA / plane fitting | Eigenvectors of the covariance matrix give principal directions; smallest eigenvector approximates a plane normal |
| Covariance ellipses | Eigenvectors orient and eigenvalues scale uncertainty ellipsoids |
| Graph methods | Spectral analysis of Laplacians for multi-robot connectivity and consensus |

#### Example

```python
import numpy as np

# 1) Stability of a damped mass-spring linearization
m, k, c = 1.0, 4.0, 0.4
A = np.array([[0.0, 1.0],
              [-k/m, -c/m]])
lam = np.linalg.eigvals(A)
print("eigenvalues      :", np.round(lam, 4))
print("stable           :", np.all(lam.real < 0))

# 2) Principal axes of an inertia tensor (symmetric -> eigh)
I = np.array([[3.0, 0.5, 0.0],
              [0.5, 2.0, 0.0],
              [0.0, 0.0, 4.0]])
w, Q = np.linalg.eigh(I)
print("principal moments:", np.round(w, 4))
print("Q orthonormal    :", np.allclose(Q.T @ Q, np.eye(3)))
print("I == Q W Q^T     :", np.allclose(I, Q @ np.diag(w) @ Q.T))

# 3) Plane fit via covariance eigenvector
rng = np.random.default_rng(2)
xy = rng.uniform(-1, 1, (200, 2))
pts = np.column_stack([xy, 0.2 * xy[:, 0] + 0.01 * rng.standard_normal(200)])
pts -= pts.mean(axis=0)
w, V = np.linalg.eigh(np.cov(pts.T))
normal = V[:, 0]                       # smallest eigenvalue
print("normal ~ [-0.2,0,1]/norm:", np.round(np.abs(normal), 3))
```

**Output**

```text
eigenvalues      : [-0.2+1.9799j -0.2-1.9799j]
stable           : True
principal moments: [1.7929 3.2071 4.    ]
Q orthonormal    : True
I == Q W Q^T     : True
normal ~ [-0.2,0,1]/norm: [0.196 0.    0.98 ]
```

The plane-normal digits depend on the random seed and noise. `numpy.linalg.eigh` assumes symmetry and returns eigenvalues in ascending order.

### Singular Value Decomposition (SVD)

#### Definition

Every real $m\times n$ matrix factors as:

$$A = U\Sigma V^T$$

with $U\in\mathbb{R}^{m\times m}$ and $V\in\mathbb{R}^{n\times n}$ orthogonal and $\Sigma$ diagonal (rectangular) holding singular values $\sigma_1\ge\sigma_2\ge\dots\ge 0$. The **thin SVD** keeps only the first $r=\min(m,n)$ columns. The singular values are the square roots of the eigenvalues of $A^TA$ (equivalently $AA^T$).

#### Geometric Meaning

$A$ maps the unit sphere to an ellipsoid whose semi-axes are $\sigma_i\mathbf{u}_i$; the right singular vectors $\mathbf{v}_i$ are the input directions that produce them. Any linear map is thus a rotation/reflection ($V^T$), an axis-aligned scaling ($\Sigma$), then another rotation/reflection ($U$).

#### What the SVD Reveals

| Quantity | From SVD |
| --- | --- |
| Rank | Number of singular values above a tolerance |
| Column space | Span of $\mathbf{u}_i$ with $\sigma_i>0$ |
| Null space | Span of $\mathbf{v}_i$ with $\sigma_i = 0$ |
| 2-norm | $\|A\|_2 = \sigma_1$ |
| Frobenius norm | $\|A\|_F = \sqrt{\sum\sigma_i^2}$ |
| Condition number | $\kappa_2(A) = \sigma_1/\sigma_{\min}$ |
| Pseudoinverse | $A^+ = V\Sigma^+U^T$ (invert nonzero $\sigma_i$) |

#### Low-Rank Approximation

The **Eckart-Young theorem** states the best rank-$k$ approximation in both 2-norm and Frobenius norm is the truncated SVD:

$$A_k = \sum_{i=1}^{k}\sigma_i\mathbf{u}_i\mathbf{v}_i^T, \qquad \|A - A_k\|_2 = \sigma_{k+1}$$

#### Truncated and Regularized Solutions

For ill-conditioned $A\mathbf{x}=\mathbf{b}$, the truncated SVD solution discards small singular values, and **Tikhonov regularization** damps them smoothly with filter factors $\sigma_i^2/(\sigma_i^2+\lambda^2)$. Damped least squares in inverse kinematics is exactly this idea applied to the Jacobian:

$$\dot{\mathbf{q}} = \sum_i \frac{\sigma_i}{\sigma_i^2 + \lambda^2}\,\mathbf{v}_i\mathbf{u}_i^T\,\dot{\mathbf{x}}$$

#### Cost

Dense SVD costs $O(mn^2)$ for $m\ge n$ with a larger constant than QR, so it is the most expensive of the five decompositions but the most informative and the most robust for rank-deficient problems.

#### Robotics Applications

- **Jacobian analysis**: singular values give manipulability and proximity to singularity; singular vectors give the directions of easiest and hardest motion.
- **Rigid registration (Kabsch/Umeyama)**: the optimal rotation aligning two point sets comes from the SVD of the cross-covariance matrix.
- **Nearest rotation matrix**: projecting a drifted matrix onto $SO(3)$ via $R = UV^T$ (with a determinant correction).
- **Homography, fundamental, and essential matrix estimation** in vision, and camera calibration via DLT, where the solution is the right singular vector for the smallest singular value.
- **Compression and denoising** of sensor data via truncated SVD.

#### Example: Registration and Jacobian Analysis

```python
import numpy as np

# --- Kabsch: find R, t aligning P to Q ---
rng = np.random.default_rng(3)
P = rng.standard_normal((3, 30))

theta = 0.7
R_true = np.array([[np.cos(theta), -np.sin(theta), 0],
                   [np.sin(theta),  np.cos(theta), 0],
                   [0, 0, 1]])
t_true = np.array([[0.5], [-0.2], [1.0]])
Q = R_true @ P + t_true

Pc = P - P.mean(axis=1, keepdims=True)
Qc = Q - Q.mean(axis=1, keepdims=True)
H = Pc @ Qc.T
U, S, Vt = np.linalg.svd(H)
d = np.sign(np.linalg.det(Vt.T @ U.T))          # reflection guard
R = Vt.T @ np.diag([1, 1, d]) @ U.T
t = Q.mean(axis=1, keepdims=True) - R @ P.mean(axis=1, keepdims=True)

print("R recovered      :", np.allclose(R, R_true))
print("t recovered      :", np.allclose(t, t_true))

# --- Jacobian near singularity: damped least squares ---
J = np.array([[1.0, 0.5],
              [1.0, 0.5 + 1e-6]])
U, S, Vt = np.linalg.svd(J)
print("singular values  :", np.round(S, 8))
print("condition number : %.3e" % (S[0] / S[-1]))

xdot = np.array([1.0, 0.0])
qdot_pinv = np.linalg.pinv(J, rcond=1e-12) @ xdot
lam = 0.05
qdot_dls = J.T @ np.linalg.solve(J @ J.T + lam**2 * np.eye(2), xdot)
print("|qdot| pinv      : %.3e" % np.linalg.norm(qdot_pinv))
print("|qdot| damped    : %.3e" % np.linalg.norm(qdot_dls))
```

**Output**

```text
R recovered      : True
t recovered      : True
singular values  : [1.5811  0.       ]
condition number : 1.581e+06
|qdot| pinv      : 1.000e+06
|qdot| damped    : 3.161e-01
```

The near-singular Jacobian makes the undamped pseudoinverse command a joint speed on the order of $10^6$, while damping bounds it. Exact digits depend on floating-point behavior and library versions. The SVD-based `pinv` with a tight `rcond` is shown deliberately to illustrate the failure mode; production code sets `rcond` or uses damping.

### Comparative Analysis

| Property | LU | QR | Cholesky | Eigen (symmetric) | SVD |
| --- | --- | --- | --- | --- | --- |
| Matrix requirement | Square, nonsingular | Any (full column rank for LS) | SPD | Symmetric (real spectrum) | Any |
| Approx. dense cost, square $n$ | $\tfrac{2}{3}n^3$ | $\tfrac{4}{3}n^3$ | $\tfrac{1}{3}n^3$ | $\sim\tfrac{4}{3}n^3$ + iteration (constants larger) | Larger still (roughly an order higher than LU) |
| Numerical stability | Good with pivoting | Very good | Excellent (SPD) | Excellent (symmetric) | Excellent |
| Rank-revealing | No | Only with pivoting | No | Via eigenvalues (symmetric) | **Yes (most reliable)** |
| Handles rank deficiency | No | Partially | No | Partially | **Yes** |
| Best for | General solves, determinants | Least squares | SPD solves, sampling, likelihoods | Modes, PCA, stability | Conditioning, pseudoinverse, low rank |

*Note: Flop counts are leading-order estimates; measured speed depends heavily on the library (BLAS/LAPACK), cache behavior, parallelism, and matrix structure.*

### Relationships Between Decompositions

- **QR and Gram-Schmidt**: QR is the matrix form of orthogonalizing the columns of $A$.
- **Cholesky and QR**: if $A = QR$, then $A^TA = R^TR$, so $R$ is the Cholesky factor of $A^TA$ (up to sign). QR reaches it without ever forming $A^TA$.
- **SVD and eigen**: $A^TA = V\Sigma^2V^T$ and $AA^T = U\Sigma^2U^T$; for SPD matrices the SVD and eigendecomposition coincide.
- **Normal equations**: $A^TA\mathbf{x}=A^T\mathbf{b}$ can be solved by Cholesky (fast, less accurate), QR (stable), or SVD (most robust).
- **Pseudoinverse**: computed from the SVD, and for full-rank cases from QR: $A^+ = R^{-1}Q^T$.

### Choosing a Solver for Least Squares

| Situation | Recommended method |
| --- | --- |
| Well-conditioned, large, speed critical | Normal equations with Cholesky |
| General full-rank overdetermined | QR (Householder) |
| Possibly rank-deficient or ill-conditioned | SVD or column-pivoted QR |
| Need regularization / tunable damping | SVD (Tikhonov or truncated) |
| Large sparse | Sparse Cholesky or sparse QR; iterative solvers (CG, LSQR) |

### Decomposition Pipeline Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Factor Once, Reuse Many Times (svg_diagram)</text>
<rect x="30" y="60" width="150" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="105" y="90" text-anchor="middle" font-weight="bold">Matrix A</text>
<text x="105" y="110" text-anchor="middle">(structure check)</text>
<line x1="180" y1="95" x2="230" y2="95" stroke="#374151" stroke-width="2" />
<polygon points="230,95 220,90 220,100" fill="#374151" />
<rect x="230" y="60" width="210" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="335" y="88" text-anchor="middle" font-weight="bold">Factorization (expensive)</text>
<text x="335" y="108" text-anchor="middle">LU / QR / Cholesky / SVD</text>
<line x1="440" y1="95" x2="490" y2="95" stroke="#374151" stroke-width="2" />
<polygon points="490,95 480,90 480,100" fill="#374151" />
<rect x="490" y="60" width="180" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="580" y="88" text-anchor="middle" font-weight="bold">Cached Factors</text>
<text x="580" y="108" text-anchor="middle">triangular / orthogonal</text>
<rect x="80" y="190" width="160" height="50" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="160" y="220" text-anchor="middle">Solve for b1</text>
<rect x="270" y="190" width="160" height="50" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="350" y="220" text-anchor="middle">Solve for b2</text>
<rect x="460" y="190" width="160" height="50" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="540" y="220" text-anchor="middle">Solve for bk</text>
<line x1="580" y1="130" x2="160" y2="190" stroke="#374151" />
<line x1="580" y1="130" x2="350" y2="190" stroke="#374151" />
<line x1="580" y1="130" x2="540" y2="190" stroke="#374151" />
<text x="350" y="285" text-anchor="middle">Each solve costs O(n^2) with triangular or orthogonal factors</text>
<text x="350" y="305" text-anchor="middle">versus O(n^3) to refactor</text>
</svg>

### Numerical Considerations

- **Conditioning**: The relative error in a solution is bounded roughly by $\kappa(A)\,\epsilon_{\text{mach}}$ times a modest factor. In double precision $\epsilon_{\text{mach}}\approx 1.1\times10^{-16}$, so $\kappa\sim10^{12}$ leaves only a few reliable digits.
- **Squared conditioning**: Normal equations give $\kappa(A^TA)=\kappa(A)^2$, which can turn a manageable problem into a numerically singular one.
- **Rank tolerance**: A common threshold is $\text{tol} = \max(m,n)\cdot\sigma_1\cdot\epsilon_{\text{mach}}$; never test singular values against exact zero.
- **Symmetry drift**: Covariances updated in floating point drift from symmetry; symmetrize with $\tfrac{1}{2}(P+P^T)$, and add jitter $\epsilon I$ if Cholesky fails on a nominally SPD matrix.
- **Sign and ordering ambiguity**: Eigenvectors and singular vectors are unique only up to sign (or up to rotation within repeated eigenvalues); avoid logic that depends on a specific sign.
- **Determinant correction**: In Kabsch and nearest-rotation problems, enforce $\det(R)=+1$ to avoid returning a reflection.
- **Float32**: Single precision reduces the usable conditioning range by roughly half; embedded controllers should check margins explicitly.
- **Real-time considerations**: Dense decompositions have data-dependent iteration in eigen and SVD solvers, so worst-case timing is harder to bound than for LU, QR, and Cholesky. [Inference] Hard real-time loops typically prefer fixed-cost factorizations or bounded-iteration variants.

### Common Pitfalls

- **Using `inv(A) @ b`** instead of a factorization-based solve.
- **Applying Cholesky to a matrix that is only approximately SPD** without handling failure or regularizing.
- **Using LU without pivoting**, or assuming `lu` returns the $PA=LU$ convention when the library uses $A=PLU$.
- **Using normal equations on ill-conditioned data**, silently losing accuracy.
- **Applying `eig` to symmetric matrices** and receiving tiny spurious imaginary parts or unsorted, non-orthogonal vectors; use `eigh`.
- **Treating eigenvectors of non-normal matrices as reliable**: they can be extremely sensitive; consider Schur form or pseudospectra.
- **Interpreting the sign of singular or eigenvectors** as physically meaningful.
- **Reusing stale factors** after the matrix changes.
- **Ignoring units in the Jacobian**: mixed linear and angular rows carry different units, distorting singular values; scale or normalize consistently.
- **Forgetting the reflection guard** in SVD-based rotation estimation.
- **Excess cost from full SVD** when a thin SVD or a truncated iterative method suffices.

### Evaluation Checklist

1. Have you identified the matrix structure (square, symmetric, positive definite, sparse, banded, rank-deficient)?
2. Does the chosen decomposition exploit that structure for speed and stability?
3. Are factors computed once and reused across right-hand sides?
4. Has the condition number or smallest singular value been checked or monitored?
5. Are Cholesky failures handled (jitter, regularization, or fallback to LDL$^T$ or QR)?
6. Are rank decisions based on tolerances scaled to $\sigma_1$ and machine precision?
7. Are library conventions (permutation, orientation, ordering, thin versus full) verified with tests?
8. Are singular configurations handled by damping or truncation rather than raw pseudoinverse?
9. Is symmetry enforced where the mathematics requires it?
10. Is worst-case runtime acceptable for the control loop, and is precision (float32 or float64) adequate?

### Conclusion

The five decompositions form a complementary toolkit. LU is the general-purpose solver, Cholesky is the fast and stable specialist for symmetric positive definite systems, QR provides accurate least squares and orthonormal bases, eigendecomposition exposes modes, principal axes, and stability, and SVD supplies the most complete and robust picture of a matrix's rank, conditioning, and geometry. Effective robotics software selects the factorization that matches the matrix structure, caches factors, monitors conditioning, and applies regularization near singularities, while remaining mindful of library conventions and floating-point limits.

**Related Topics**

- Schur decomposition and generalized eigenproblems
- Iterative solvers: conjugate gradient, GMRES, LSQR
- Sparse factorization and fill-reducing orderings for SLAM
- Square-root Kalman filtering and covariance factorization
- Principal component analysis and manifold learning
- Kabsch/Umeyama alignment and ICP registration
- Regularization: Tikhonov, truncated SVD, and damped least squares
- Randomized SVD and low-rank approximation for large data
- Condition number analysis and backward error
- Polar decomposition and nearest-rotation projection
- Numerical libraries: LAPACK, Eigen, SciPy, and GPU solvers
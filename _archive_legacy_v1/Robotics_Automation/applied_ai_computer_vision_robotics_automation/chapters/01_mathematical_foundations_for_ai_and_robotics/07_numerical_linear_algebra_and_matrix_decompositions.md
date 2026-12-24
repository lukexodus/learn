## Numerical Linear Algebra and Matrix Decompositions


### Why Numerical Linear Algebra Differs from Symbolic Linear Algebra

Symbolic linear algebra assumes exact arithmetic; numerical linear algebra addresses how matrix computations behave under finite-precision floating-point arithmetic, where rounding error, ill-conditioning, and computational cost determine whether an algorithm is practically usable at scale.

**Key Points**

- Floating-point numbers have finite precision (e.g., IEEE 754 double precision gives roughly 15-16 significant decimal digits); every arithmetic operation can introduce a small rounding error that may accumulate over many operations.
- An algorithm that is mathematically correct can still be **numerically unstable** — producing large output errors from small input perturbations or rounding errors — motivating the use of specialized, well-tested decomposition-based algorithms rather than naive formula implementations.
- **Condition number** $\kappa(A) = \|A\|\|A^{-1}\|$ quantifies how sensitive the solution of $Ax=b$ is to small perturbations in $A$ or $b$; a large $\kappa(A)$ (ill-conditioned matrix) means small input errors can produce large output errors, regardless of which algorithm is used.

### Why Explicit Matrix Inversion Is Avoided

**Key Points**

- Solving $Ax=b$ by explicitly computing $A^{-1}$ and then $x = A^{-1}b$ is both more computationally expensive ($O(n^3)$ for inversion, versus a similarly-scaled but smaller-constant cost for direct solving) and less numerically accurate than solving the linear system directly via matrix factorization.
- Explicit inversion also amplifies rounding error unnecessarily when the underlying goal is only to solve one or a few systems, not to reuse $A^{-1}$ repeatedly.
- Practical numerical libraries (LAPACK, Eigen, cuSOLVER) provide solvers that factor $A$ once and use the factorization to solve for $x$, avoiding forming $A^{-1}$ explicitly — the standard practice in production robotics and ML codebases (e.g., solving normal equations in least-squares fitting, or linear systems in physics simulation).

### LU Decomposition

Factors a square matrix as $A = LU$, where $L$ is lower triangular (with unit diagonal) and $U$ is upper triangular.

**Key Points**

- Once factored, $Ax=b$ becomes two cheap triangular solves: $Ly=b$ (forward substitution), then $Ux=y$ (back substitution), each $O(n^2)$ instead of $O(n^3)$ for the factorization itself, making repeated solves with the same $A$ but different $b$ efficient.
- **Partial pivoting** (row-swapping to place the largest available magnitude on the diagonal at each step) is standard practice to maintain numerical stability, since LU without pivoting can fail or become highly inaccurate on matrices where small pivot elements amplify rounding error.
- The determinant follows directly from the factorization: $\det(A) = \det(L)\det(U)$, and since both are triangular, each determinant is just the product of diagonal entries.

### Cholesky Decomposition

For a **symmetric positive definite** matrix $A$, Cholesky decomposition factors $A = LL^T$, where $L$ is lower triangular.

**Key Points**

- Roughly twice as computationally efficient as general LU decomposition, and does not require pivoting for numerical stability when $A$ is genuinely positive definite — exploiting the guaranteed structure of PD matrices.
- Directly applicable to covariance matrices (always PSD, and PD when non-degenerate), Gaussian Process kernel matrices, and the normal equations $A^TA$ arising in least-squares problems — all common in robotics state estimation and machine learning.
- Failure of Cholesky decomposition (encountering a negative or zero value where a square root is required) is itself a practical diagnostic that a matrix expected to be positive definite is not — often signaling a bug (e.g., a malformed covariance matrix) or genuine numerical singularity.

### QR Decomposition

Factors any $m \times n$ matrix ($m \geq n$) as $A = QR$, where $Q$ has orthonormal columns ($Q^TQ=I$) and $R$ is upper triangular.

**Key Points**

- Standard computation methods include **Gram-Schmidt orthogonalization** (conceptually simple but numerically less stable in its classical form), **Householder reflections** (the numerically robust standard used in production libraries), and **Givens rotations** (efficient for sparse or structured matrices).
- QR decomposition is the standard tool for solving **linear least-squares problems** $\min_x \|Ax-b\|^2$ without forming the normal equations $A^TAx = A^Tb$ explicitly — forming $A^TA$ squares the condition number ($\kappa(A^TA) = \kappa(A)^2$), so QR-based solving is meaningfully more numerically stable for ill-conditioned or high-dimensional least-squares problems (e.g., large-scale bundle adjustment, sensor calibration fitting).
- Because $Q$ is orthogonal, $Q^{-1}=Q^T$, so inverting the $Q$ factor is essentially free — a property exploited across numerical solvers.

### Eigendecomposition (Numerical Perspective)

**Key Points**

- Direct computation via the characteristic polynomial $\det(A-\lambda I)=0$ is numerically unreliable for $n>4$, since polynomial root-finding is highly sensitive to coefficient rounding error; production solvers instead use iterative algorithms.
- The **QR algorithm** iteratively applies QR decomposition and matrix reconstruction ($A_k = Q_kR_k$, $A_{k+1}=R_kQ_k$) until convergence to a triangular (or block-triangular) form revealing the eigenvalues on the diagonal — the standard general-purpose eigenvalue algorithm.
- The **Jacobi eigenvalue algorithm** iteratively applies rotations to zero out off-diagonal entries and is well-suited to symmetric matrices, offering high accuracy at the cost of more iterations for larger matrices.
- **Power iteration** repeatedly multiplies a vector by $A$ and normalizes, converging to the eigenvector associated with the largest-magnitude eigenvalue — simple and useful when only the dominant eigenvalue/eigenvector is needed (e.g., PageRank-style computations), but converges slowly when the two largest eigenvalues are close in magnitude.

### Singular Value Decomposition (SVD)

Factors any $m \times n$ matrix as $A = U\Sigma V^T$, where $U \in \mathbb{R}^{m \times m}$ and $V \in \mathbb{R}^{n \times n}$ are orthogonal, and $\Sigma$ is diagonal with non-negative singular values $\sigma_1 \geq \sigma_2 \geq \ldots \geq 0$.

**Key Points**

- SVD exists for **every** matrix, regardless of shape or rank, making it the most generally applicable of the standard decompositions — at higher computational cost than LU, Cholesky, or QR.
- The **rank** of $A$ equals the number of nonzero singular values; near-zero (but not exactly zero) singular values in floating-point computation are a practical signal of numerical near-rank-deficiency, relevant when diagnosing degenerate configurations (e.g., a nearly singular Jacobian near a robot kinematic singularity).
- The **Moore-Penrose pseudoinverse** $A^+ = V\Sigma^+U^T$ (where $\Sigma^+$ inverts nonzero singular values and leaves zeros as zero) provides a least-squares solution to $Ax=b$ even when $A$ is non-square or singular — the standard tool for resolving redundant or under-determined robot inverse kinematics.
- **Low-rank approximation**: truncating the SVD to the top $k$ singular values/vectors gives the best rank-$k$ approximation of $A$ in both Frobenius and spectral norm (Eckart-Young theorem) — the mathematical basis for PCA-based dimensionality reduction and lossy image/data compression.
- SVD-based camera calibration (decomposing a projection matrix) and the 8-point algorithm for estimating the fundamental matrix in stereo vision both rely directly on this decomposition.

### Choosing a Decomposition: Practical Guidance

**Key Points**

- General square, well-conditioned linear system → **LU decomposition** with partial pivoting.
- Symmetric positive definite system (e.g., covariance-based computations, normal equations) → **Cholesky decomposition** for speed and stability.
- Least-squares fitting, especially with potential ill-conditioning → **QR decomposition**, avoiding the normal equations.
- Need singular values, rank, pseudoinverse, or best low-rank approximation → **SVD**, at higher computational cost.
- Need all eigenvalues/eigenvectors of a general or symmetric matrix → **QR algorithm** (general) or **Jacobi/symmetric eigensolvers** (`eigh`-style routines, exploiting symmetry for speed and guaranteed real eigenvalues).

### Diagram: Decomposition Selection Guide

```mermaid
flowchart TD
    A["Need to solve/analyze matrix A"] --> B{"Square and well-conditioned?"}
    B -->|Yes, general| C["LU decomposition"]
    B -->|Yes, symmetric positive definite| D["Cholesky decomposition"]
    A --> E{"Least-squares fitting (overdetermined)?"}
    E -->|Yes| F["QR decomposition"]
    A --> G{"Need rank, pseudoinverse, or low-rank approx?"}
    G -->|Yes| H["SVD"]
    A --> I{"Need eigenvalues/eigenvectors?"}
    I -->|Symmetric| J["Symmetric eigensolver (Jacobi / eigh)"]
    I -->|General| K["QR algorithm"]
```

### Diagram: Matrix Factorization Structures (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<text x="250" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Matrix Factorization Structures (svg_diagram)</text>
<text x="80" y="50" text-anchor="middle" font-size="12" fill="#333">A = LU</text>
<rect x="40" y="60" width="60" height="60" fill="#eaf2fb" stroke="#2166ac" />
<path d="M 40 60 L 100 120 L 40 120 Z" fill="#c9dcf2" stroke="#2166ac" />
<text x="70" y="140" text-anchor="middle" font-size="10" fill="#2166ac">L (lower)</text>
<rect x="110" y="60" width="60" height="60" fill="#eaf2fb" stroke="#2166ac" />
<path d="M 110 60 L 170 60 L 110 120 Z" fill="#c9dcf2" stroke="#2166ac" />
<text x="140" y="140" text-anchor="middle" font-size="10" fill="#2166ac">U (upper)</text>
<text x="240" y="50" text-anchor="middle" font-size="12" fill="#333">A = QR</text>
<rect x="200" y="60" width="60" height="60" fill="#eafbea" stroke="#2b8a3e" />
<text x="230" y="95" text-anchor="middle" font-size="10" fill="#2b8a3e">Q (orthog.)</text>
<rect x="270" y="60" width="60" height="60" fill="#eafbea" stroke="#2b8a3e" />
<path d="M 270 60 L 330 60 L 270 120 Z" fill="#c8ecc9" stroke="#2b8a3e" />
<text x="300" y="140" text-anchor="middle" font-size="10" fill="#2b8a3e">R (upper)</text>
<text x="420" y="50" text-anchor="middle" font-size="12" fill="#333">A = U Sigma V^T</text>
<rect x="360" y="60" width="45" height="60" fill="#fbeaea" stroke="#b2182b" />
<text x="382" y="95" text-anchor="middle" font-size="9" fill="#b2182b">U</text>
<rect x="410" y="60" width="30" height="60" fill="#fde6c9" stroke="#c07a00" />
<line x1="415" y1="65" x2="435" y2="115" stroke="#c07a00" stroke-width="0" />
<text x="425" y="95" text-anchor="middle" font-size="9" fill="#c07a00">S</text>
<rect x="445" y="60" width="45" height="60" fill="#fbeaea" stroke="#b2182b" />
<text x="467" y="95" text-anchor="middle" font-size="9" fill="#b2182b">V^T</text>
<text x="250" y="200" text-anchor="middle" font-size="11" fill="#666">Triangular structures enable O(n^2) substitution solves after O(n^3) factorization</text>
</svg>

### Computational Considerations

- Never implement matrix inversion or eigenvalue computation from a naive formula (e.g., cofactor expansion for determinants/inverses) in performance- or precision-sensitive code; use vetted libraries (LAPACK-backed NumPy/SciPy, Eigen, cuSOLVER) that implement pivoted, stability-tested algorithms.
- Sparse variants of these decompositions (sparse Cholesky, sparse QR) are essential for large-scale SLAM pose graphs and bundle adjustment problems, where the underlying Jacobian/information matrix has structural sparsity that dense algorithms would waste enormous computation ignoring.
- [Unverified] The practical crossover point at which sparse-specific solvers outperform dense solvers depends on matrix size, sparsity pattern, and hardware, and is typically determined empirically rather than by a fixed rule of thumb.

**Related Topics**

- Eigendecomposition and its role in PCA and stability analysis
- Least-squares estimation and the normal equations
- Sparse matrix solvers for large-scale SLAM and bundle adjustment
- Condition numbers and numerical stability analysis
- Iterative solvers (conjugate gradient, GMRES) for very large systems
- Moore-Penrose pseudoinverse and redundant robot inverse kinematics
- PCA and low-rank approximation via truncated SVD
- Camera calibration and the 8-point algorithm in stereo vision
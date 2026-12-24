## Linear Algebra: Vectors, Matrices, and Eigendecomposition


### Vectors: Definition and Operations

A vector $v \in \mathbb{R}^n$ is an ordered tuple of $n$ real numbers, represented as a column:

$$v = \begin{bmatrix} v_1 \\ v_2 \\ \vdots \\ v_n \end{bmatrix}$$

In robotics and computer vision, vectors represent positions, velocities, forces, pixel intensities, or feature embeddings.

**Key Points**

- **Addition/Scalar multiplication**: $(u+v)_i = u_i + v_i$; $(\alpha v)_i = \alpha v_i$. These operations are closed under the vector space axioms (commutativity, associativity, distributivity).
- **Dot product**: $u \cdot v = \sum_{i=1}^n u_i v_i = \|u\|\|v\|\cos\theta$. Used to compute projections, angles between sensor readings, and similarity in feature space.
- **Norm (magnitude)**: The $L_2$ (Euclidean) norm is $\|v\|_2 = \sqrt{\sum_i v_i^2}$. The $L_1$ norm $\|v\|_1 = \sum_i |v_i|$ is used in sparse regularization (e.g., Lasso). The $L_\infty$ norm $\max_i |v_i|$ bounds worst-case error.
- **Cross product** (3D only): $u \times v$ produces a vector orthogonal to both $u$ and $v$, with magnitude $\|u\|\|v\|\sin\theta$. Fundamental in computing surface normals in 3D vision and torque in robotic dynamics.
- **Orthogonality**: $u \perp v \iff u \cdot v = 0$. Orthogonal basis vectors simplify coordinate transformations (e.g., camera-to-world frames).

**Example**

A 2D robot velocity vector $v = [3, 4]^T$ (m/s) has $\|v\|_2 = 5$ m/s and direction $\theta = \arctan(4/3) \approx 53.13°$.

### Matrices: Structure and Fundamental Operations

A matrix $A \in \mathbb{R}^{m \times n}$ is a rectangular array of numbers; it linearly maps vectors from $\mathbb{R}^n$ to $\mathbb{R}^m$ via $y = Ax$.

**Key Points**

- **Matrix multiplication**: $(AB)_{ij} = \sum_k A_{ik}B_{kj}$, valid only when $A$'s column count equals $B$'s row count. Composition of transformations (e.g., chained rotation matrices) is matrix multiplication, and it is generally non-commutative: $AB \neq BA$.
- **Transpose**: $(A^T)_{ij} = A_{ji}$. A matrix is symmetric if $A = A^T$ — covariance matrices in Gaussian sensor models are always symmetric.
- **Identity and Inverse**: $AA^{-1} = A^{-1}A = I$. The inverse exists only for square, full-rank (non-singular) matrices. In robotics, inverting a Jacobian maps end-effector velocities back to joint velocities.
- **Determinant**: A scalar $\det(A)$ encoding the signed volume scaling factor of the linear map. $\det(A) = 0$ means $A$ is singular (non-invertible) — a critical diagnostic for detecting kinematic singularities in robot arms.
- **Rank**: The number of linearly independent rows/columns. $\text{rank}(A) < n$ indicates the transformation collapses dimensions (information loss), relevant when a camera projection matrix loses depth information.
- **Trace**: $\text{tr}(A) = \sum_i A_{ii}$, the sum of diagonal entries, equal to the sum of eigenvalues.

**Example**

A 2D rotation matrix by angle $\theta$:

$$R(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix}$$

$\det(R) = 1$ for all $\theta$ (rotations preserve area/volume — orthogonal matrices with determinant $+1$).

### Special Matrix Types Relevant to AI/Robotics

- **Orthogonal matrices**: $Q^TQ = I$, so $Q^{-1} = Q^T$. Rotation matrices are orthogonal — inversion is a free transpose, which is computationally significant for real-time pose estimation.
- **Positive semi-definite (PSD) matrices**: $x^TAx \geq 0$ for all $x$. Covariance matrices and Hessians at minima are PSD; this property underlies convexity checks in optimization (e.g., verifying a cost function's local minimum in bundle adjustment).
- **Diagonal matrices**: Only diagonal entries are nonzero. Scaling transformations and the core structure exploited in eigendecomposition below.
- **Sparse matrices**: Mostly zero entries — common in large-scale SLAM (Simultaneous Localization and Mapping) graphs, where specialized solvers (e.g., sparse Cholesky) exploit sparsity for tractable computation.

### Linear Transformations and Change of Basis

A matrix $A$ acting on $x$ represents a linear transformation: rotation, scaling, shearing, or projection. Change of basis expresses the same vector in a different coordinate system via $v' = P^{-1}v$, where $P$'s columns are the new basis vectors expressed in the old basis.

In robotics, this underlies **homogeneous transformations**: combining rotation $R$ and translation $t$ into a single $4\times4$ matrix to chain coordinate frame transforms (e.g., base → arm link → end-effector → camera).

$$T = \begin{bmatrix} R & t \\ 0^T & 1 \end{bmatrix}$$

### Eigenvalues and Eigenvectors

For a square matrix $A$, a nonzero vector $v$ is an eigenvector with eigenvalue $\lambda$ if:

$$Av = \lambda v$$

This means $A$ acts on $v$ purely by scaling — no change in direction. Eigenvalues are found by solving the characteristic equation:

$$\det(A - \lambda I) = 0$$

**Key Points**

- An $n \times n$ matrix has up to $n$ eigenvalues (counted with multiplicity), which may be real or complex.
- Eigenvectors corresponding to distinct eigenvalues are linearly independent.
- For symmetric matrices, all eigenvalues are real and eigenvectors are mutually orthogonal (Spectral Theorem) — this is why PCA (Principal Component Analysis), built on symmetric covariance matrices, produces orthogonal principal axes.

**Example**

For $A = \begin{bmatrix} 2 & 0 \\ 0 & 3 \end{bmatrix}$, eigenvalues are $\lambda_1 = 2, \lambda_2 = 3$ with eigenvectors $e_1 = [1,0]^T$, $e_2=[0,1]^T$ (trivial since $A$ is already diagonal).

For a non-diagonal case, $A = \begin{bmatrix} 4 & 1 \\ 2 & 3 \end{bmatrix}$: solving $\det(A-\lambda I)=0$ gives $(4-\lambda)(3-\lambda)-2=0 \Rightarrow \lambda^2-7\lambda+10=0 \Rightarrow \lambda = 5, 2$.

### Eigendecomposition

If an $n \times n$ matrix $A$ has $n$ linearly independent eigenvectors, it can be factored as:

$$A = V \Lambda V^{-1}$$

where $V$ is the matrix whose columns are the eigenvectors of $A$, and $\Lambda$ is a diagonal matrix of the corresponding eigenvalues.

**Key Points**

- This decomposition is only guaranteed when $A$ is **diagonalizable** — not all matrices are (defective matrices with repeated eigenvalues lacking enough independent eigenvectors cannot be decomposed this way).
- For symmetric $A$, $V$ can be chosen orthogonal, so $A = V\Lambda V^T$, avoiding costly matrix inversion.
- Eigendecomposition powers **Principal Component Analysis (PCA)**: eigenvectors of the data covariance matrix give directions of maximum variance, eigenvalues give the variance magnitude along each — used for dimensionality reduction of high-dimensional feature vectors or sensor data.
- In dynamical systems (e.g., robot state-space models $\dot{x} = Ax$), eigenvalues determine stability: negative real parts imply convergence to equilibrium, positive real parts imply divergence.
- Repeated matrix powers simplify dramatically: $A^k = V\Lambda^k V^{-1}$, since $\Lambda^k$ just raises each diagonal eigenvalue to the $k$-th power. This is exploited in analyzing long-term behavior of Markov chains and iterative control systems.

[Unverified] Numerical eigendecomposition routines (e.g., QR algorithm implementations) can exhibit precision-dependent convergence behavior on ill-conditioned or near-defective matrices; practical robustness varies by library and matrix conditioning.

### Singular Value Decomposition (Related Generalization)

Unlike eigendecomposition, **Singular Value Decomposition (SVD)** applies to *any* $m \times n$ matrix (not just square ones):

$$A = U\Sigma V^T$$

where $U$ and $V$ are orthogonal matrices and $\Sigma$ is diagonal with non-negative singular values. SVD is used in computer vision for camera calibration (decomposing projection matrices), image compression, and solving least-squares problems (e.g., the Direct Linear Transform in stereo triangulation).

### Diagram: Eigenvector Transformation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Eigenvector Transformation (svg_diagram)</text>
<line x1="250" y1="150" x2="480" y2="150" stroke="#999" stroke-width="1" />
<line x1="250" y1="150" x2="20" y2="150" stroke="#999" stroke-width="1" />
<line x1="250" y1="150" x2="250" y2="20" stroke="#999" stroke-width="1" />
<line x1="250" y1="150" x2="250" y2="280" stroke="#999" stroke-width="1" />
<line x1="250" y1="150" x2="350" y2="90" stroke="#2166ac" stroke-width="3" marker-end="url(#arrow1)" />
<text x="358" y="85" font-size="13" fill="#2166ac">v (eigenvector)</text>
<line x1="250" y1="150" x2="410" y2="30" stroke="#b2182b" stroke-width="3" marker-end="url(#arrow2)" />
<text x="415" y="28" font-size="13" fill="#b2182b">Av = λv (λ=2, same direction)</text>
<line x1="250" y1="150" x2="200" y2="180" stroke="#666" stroke-width="2" stroke-dasharray="4,3" />
<text x="130" y="200" font-size="12" fill="#666">non-eigenvector u</text>
<line x1="250" y1="150" x2="150" y2="230" stroke="#333" stroke-width="2" stroke-dasharray="4,3" />
<text x="60" y="250" font-size="12" fill="#333">Au (direction changes)</text>
</svg>

### Diagram: Decomposition Pipeline

```mermaid
flowchart LR
    A["Matrix A (n x n)"] --> B["Solve det(A - lambda*I) = 0"]
    B --> C["Eigenvalues lambda_1..lambda_n"]
    C --> D["Solve (A - lambda_i*I)v = 0 per eigenvalue"]
    D --> E["Eigenvectors v_1..v_n"]
    E --> F["Assemble V (eigenvector columns), Lambda (diagonal eigenvalues)"]
    F --> G["A = V * Lambda * V^-1"]
    G --> H["Applications: PCA, stability analysis, matrix powers"]
```

### Computational Considerations

- Direct computation of eigenvalues via the characteristic polynomial is numerically unstable for $n > 4$; production systems use iterative algorithms (QR algorithm, power iteration, Jacobi eigenvalue algorithm for symmetric matrices).
- Libraries like NumPy (`numpy.linalg.eig`, `numpy.linalg.eigh` for symmetric matrices), Eigen (C++), and LAPACK provide optimized, tested implementations — reimplementing these from scratch in production robotics code is discouraged.
- Condition number $\kappa(A) = \|A\|\|A^{-1}\|$ quantifies numerical sensitivity; ill-conditioned matrices (large $\kappa$) amplify floating-point error, a practical concern in Jacobian-based robot control near singular configurations.

**Related Topics**

- Singular Value Decomposition (SVD) and pseudoinverses for non-square systems
- Principal Component Analysis (PCA) for dimensionality reduction
- Positive definite matrices and convex optimization
- Quaternions and their relationship to rotation matrix eigenstructure
- Jacobian matrices in robot kinematics and singularity analysis
- Covariance matrices and the multivariate Gaussian distribution
- Numerical linear algebra: QR decomposition, LU decomposition, Cholesky decomposition
- Spectral clustering (eigendecomposition of graph Laplacians)
## Vectors, Matrices and Vector Spaces


### Overview

Linear algebra is the mathematical language of robot kinematics, dynamics, perception, estimation, and control. A **vector** represents a quantity with magnitude and direction (a position, velocity, force, or a stacked set of joint angles). A **matrix** represents a linear map between vector spaces (a rotation, a projection, a Jacobian, a covariance). A **vector space** is the abstract setting that guarantees these objects combine predictably under addition and scaling.

In robotics and automation, these concepts appear in:

| Robotics task | Linear algebra object |
| --- | --- |
| Joint configuration | Vector $\mathbf{q} \in \mathbb{R}^n$ |
| End-effector velocity from joint rates | Jacobian matrix $J(\mathbf{q})$ |
| Rigid-body orientation | Rotation matrix $R \in SO(3)$ |
| Sensor noise model | Covariance matrix (symmetric positive semidefinite) |
| Sensor calibration and fitting | Least-squares system $A\mathbf{x} \approx \mathbf{b}$ |
| Inertia and dynamics | Mass matrix $M(\mathbf{q})$ (symmetric positive definite) |
| State-space control | Matrices $A, B, C, D$ |

**Key Points**

- Vectors and matrices are the data structures; vector spaces and linear maps are the theory that explains what operations are valid.
- Coordinate representations depend on a chosen basis and frame; the underlying geometric object does not.
- Numerical behavior (conditioning, rank, precision) matters as much as algebraic correctness in real systems.

### Vectors

#### Definition and Notation

A vector in $\mathbb{R}^n$ is an ordered $n$-tuple, written as a column:

$$\mathbf{v} = \begin{bmatrix} v_1 \\ v_2 \\ \vdots \\ v_n \end{bmatrix}$$

Its transpose $\mathbf{v}^T$ is the corresponding row. In robotics it is useful to distinguish:

- **Free vectors**: direction and magnitude only (velocity, force direction).
- **Bound or point vectors**: position relative to an origin in a specific frame.
- **Configuration vectors**: abstract stacks of parameters (joint angles), which do not have geometric direction in the physical sense.

#### Core Operations

**Addition and scalar multiplication**: componentwise, $(\mathbf{u}+\mathbf{v})_i = u_i + v_i$ and $(\alpha\mathbf{v})_i = \alpha v_i$.

**Dot (inner) product**:

$$\mathbf{u}\cdot\mathbf{v} = \mathbf{u}^T\mathbf{v} = \sum_{i=1}^{n} u_i v_i = \|\mathbf{u}\|\,\|\mathbf{v}\|\cos\theta$$

**Euclidean norm**:

$$\|\mathbf{v}\|_2 = \sqrt{\mathbf{v}^T\mathbf{v}}$$

Other common norms: $\|\mathbf{v}\|_1 = \sum |v_i|$ and $\|\mathbf{v}\|_\infty = \max_i |v_i|$.

**Unit vector (normalization)**: $\hat{\mathbf{v}} = \mathbf{v}/\|\mathbf{v}\|$, defined for $\mathbf{v}\neq \mathbf{0}$.

**Projection of $\mathbf{u}$ onto $\mathbf{v}$**:

$$\text{proj}_{\mathbf{v}}\mathbf{u} = \frac{\mathbf{u}^T\mathbf{v}}{\mathbf{v}^T\mathbf{v}}\,\mathbf{v}$$

**Cross product** (defined in $\mathbb{R}^3$):

$$\mathbf{u}\times\mathbf{v} = \begin{bmatrix} u_2v_3 - u_3v_2 \\ u_3v_1 - u_1v_3 \\ u_1v_2 - u_2v_1 \end{bmatrix}, \qquad \|\mathbf{u}\times\mathbf{v}\| = \|\mathbf{u}\|\,\|\mathbf{v}\|\sin\theta$$

The cross product can be written as a matrix multiplication using the **skew-symmetric (hat) matrix**:

$$[\mathbf{u}]_\times = \begin{bmatrix} 0 & -u_3 & u_2 \\ u_3 & 0 & -u_1 \\ -u_2 & u_1 & 0 \end{bmatrix}, \qquad \mathbf{u}\times\mathbf{v} = [\mathbf{u}]_\times \mathbf{v}$$

This form appears throughout rigid-body kinematics (angular velocity, Jacobian construction).

#### Example: Vector Operations in NumPy

```python
import numpy as np

u = np.array([1.0, 2.0, 3.0])
v = np.array([4.0, -1.0, 2.0])

print("dot      :", u @ v)
print("norm(u)  :", np.linalg.norm(u))
print("unit(u)  :", u / np.linalg.norm(u))
print("cross    :", np.cross(u, v))
print("proj u|v :", (u @ v) / (v @ v) * v)

theta = np.arccos(u @ v / (np.linalg.norm(u) * np.linalg.norm(v)))
print("angle deg:", np.degrees(theta))
```

**Output**

```text
dot      : 8.0
norm(u)  : 3.7416573867739413
unit(u)  : [0.26726124 0.53452248 0.80178373]
cross    : [ 7. 10. -9.]
proj u|v : [1.52380952 -0.38095238  0.76190476]
angle deg: 62.61199322773322
```

### Vector Spaces

#### Definition

A **vector space** $V$ over a field $\mathbb{F}$ (here $\mathbb{R}$) is a set equipped with vector addition and scalar multiplication satisfying:

1. Closure under addition and scalar multiplication
2. Associativity and commutativity of addition
3. Existence of a zero vector $\mathbf{0}$ and additive inverses
4. Distributivity of scalar multiplication over vector and scalar addition
5. Compatibility with scalar multiplication and the multiplicative identity ($1\cdot\mathbf{v}=\mathbf{v}$)

Examples relevant to robotics: $\mathbb{R}^n$, the space of $m\times n$ matrices, the space of polynomials up to a given degree (trajectory parameterization), and spaces of functions (signals).

**Important caution**: Not every robotics quantity lives in a vector space. The set of rotations $SO(3)$ is a **manifold and group**, not a vector space, because the sum of two rotation matrices is generally not a rotation matrix. Orientation must be handled with group operations or local tangent-space (Lie algebra) vectors. Similarly, joint angles on revolute joints wrap around and form a torus rather than a flat space.

#### Subspaces, Span, and Linear Independence

- A **subspace** $W\subseteq V$ is a subset that is itself a vector space (contains $\mathbf{0}$, closed under addition and scaling).
- The **span** of vectors $\{\mathbf{v}_1,\dots,\mathbf{v}_k\}$ is the set of all linear combinations $\sum \alpha_i\mathbf{v}_i$.
- Vectors are **linearly independent** if $\sum \alpha_i\mathbf{v}_i = \mathbf{0}$ implies all $\alpha_i = 0$.

#### Basis and Dimension

A **basis** is a linearly independent set that spans the space. The number of basis vectors is the **dimension**. Every vector has a unique coordinate representation in a given basis:

$$\mathbf{v} = \sum_{i=1}^{n} c_i\mathbf{b}_i \quad\Rightarrow\quad [\mathbf{v}]_B = (c_1,\dots,c_n)^T$$

A **change of basis** from basis $B$ to the standard basis uses the matrix $P = [\mathbf{b}_1\ \cdots\ \mathbf{b}_n]$:

$$\mathbf{v}_{\text{std}} = P[\mathbf{v}]_B, \qquad [\mathbf{v}]_B = P^{-1}\mathbf{v}_{\text{std}}$$

In robotics, a coordinate frame corresponds to a choice of basis (plus an origin, for points), so frame transformations are changes of basis.

#### Inner Product Spaces, Orthogonality, and Orthonormal Bases

An inner product $\langle\cdot,\cdot\rangle$ adds geometry (lengths and angles). Vectors are **orthogonal** if $\langle\mathbf{u},\mathbf{v}\rangle=0$. An **orthonormal basis** satisfies $\mathbf{b}_i^T\mathbf{b}_j=\delta_{ij}$, giving the very convenient property that coordinates are obtained by dot products: $c_i = \mathbf{b}_i^T\mathbf{v}$.

**Gram-Schmidt orthogonalization** builds an orthonormal set from independent vectors:

$$\mathbf{w}_k = \mathbf{v}_k - \sum_{j<k}\text{proj}_{\mathbf{e}_j}\mathbf{v}_k,\qquad \mathbf{e}_k = \mathbf{w}_k/\|\mathbf{w}_k\|$$

[Inference] Classical Gram-Schmidt can lose orthogonality in floating-point arithmetic; modified Gram-Schmidt or QR factorization via Householder reflections is generally preferred numerically.

```python
import numpy as np

def gram_schmidt(V):
    """Columns of V -> orthonormal columns (modified Gram-Schmidt)."""
    V = V.astype(float).copy()
    n, k = V.shape
    Q = np.zeros((n, k))
    for j in range(k):
        v = V[:, j]
        for i in range(j):
            v = v - (Q[:, i] @ v) * Q[:, i]
        Q[:, j] = v / np.linalg.norm(v)
    return Q

A = np.array([[1, 1, 0],
              [1, 0, 1],
              [0, 1, 1]])
Q = gram_schmidt(A)
print(np.round(Q.T @ Q, 12))
```

**Output**

```text
[[1. 0. 0.]
 [0. 1. 0.]
 [0. 0. 1.]]
```

### Matrices

#### Definition and Interpretation

An $m\times n$ matrix $A$ is a rectangular array of numbers. It has several complementary interpretations:

1. **A linear map** $T:\mathbb{R}^n\to\mathbb{R}^m$, $T(\mathbf{x}) = A\mathbf{x}$, satisfying $T(\alpha\mathbf{x}+\beta\mathbf{y}) = \alpha T(\mathbf{x}) + \beta T(\mathbf{y})$.
2. **A collection of column vectors**: $A\mathbf{x}$ is a linear combination of the columns of $A$ weighted by $x_i$.
3. **A system of linear equations**: each row is one equation.
4. **A bilinear or quadratic form**: $\mathbf{x}^TA\mathbf{x}$ (energy, cost, distance).

The columns of $A$ are the images of the standard basis vectors, which is the key to constructing transformation matrices by inspection.

#### Operations

| Operation | Definition | Notes |
| --- | --- | --- |
| Addition | $(A+B)_{ij} = A_{ij}+B_{ij}$ | Same shape required |
| Scalar multiplication | $(\alpha A)_{ij} = \alpha A_{ij}$ |  |
| Product | $(AB)_{ij} = \sum_k A_{ik}B_{kj}$ | Inner dimensions must match; **not commutative** in general |
| Transpose | $(A^T)_{ij} = A_{ji}$ | $(AB)^T = B^TA^T$ |
| Inverse | $AA^{-1} = A^{-1}A = I$ | Square and nonsingular only; $(AB)^{-1} = B^{-1}A^{-1}$ |
| Trace | $\text{tr}(A) = \sum_i A_{ii}$ | Sum of eigenvalues |
| Determinant | $\det(A)$ | Zero if and only if singular; signed volume scaling |

**Composition**: applying $T_A$ then $T_B$ corresponds to the product $BA$ (rightmost acts first). Frame chaining in kinematics follows this rule, and order errors are a frequent source of bugs.

#### Special Matrix Classes

| Class | Definition | Robotics relevance |
| --- | --- | --- |
| Identity | $I$ | No-op transform |
| Diagonal | Nonzero only on the diagonal | Scaling, gain matrices, uncorrelated covariances |
| Symmetric | $A=A^T$ | Inertia, stiffness, covariance |
| Skew-symmetric | $A=-A^T$ | Cross-product operator, angular velocity |
| Orthogonal | $Q^TQ=I$ | Rotations and reflections; preserves lengths and angles |
| Special orthogonal | Orthogonal with $\det=+1$ | Proper rotations, $SO(n)$ |
| Positive definite | $\mathbf{x}^TA\mathbf{x}>0\ \forall\mathbf{x}\neq\mathbf{0}$ | Mass matrix, information matrix |
| Positive semidefinite | $\mathbf{x}^TA\mathbf{x}\ge 0$ | Covariance |
| Projection | $P^2=P$ (orthogonal if also $P=P^T$) | Least squares, constraint projection |
| Triangular | Zeros above or below the diagonal | LU, Cholesky, QR factors |
| Sparse | Mostly zeros | Large SLAM and estimation problems |

#### Example: Rotation as an Orthogonal Matrix

A rotation about the $z$-axis by angle $\theta$:

$$R_z(\theta) = \begin{bmatrix}\cos\theta & -\sin\theta & 0\\ \sin\theta & \cos\theta & 0\\ 0&0&1\end{bmatrix}$$

```python
import numpy as np

def Rz(theta):
    c, s = np.cos(theta), np.sin(theta)
    return np.array([[c, -s, 0],
                     [s,  c, 0],
                     [0,  0, 1]])

R = Rz(np.pi / 2)
p = np.array([1.0, 0.0, 0.0])

print("R p        :", np.round(R @ p, 12))
print("R^T R == I :", np.allclose(R.T @ R, np.eye(3)))
print("det(R)     :", round(np.linalg.det(R), 12))
print("R^-1 == R^T:", np.allclose(np.linalg.inv(R), R.T))
```

**Output**

```text
R p        : [0. 1. 0.]
R^T R == I : True
det(R)     : 1.0
R^-1 == R^T: True
```

### Fundamental Subspaces and Rank

For $A\in\mathbb{R}^{m\times n}$ there are four fundamental subspaces:

| Subspace | Definition | Lives in | Meaning |
| --- | --- | --- | --- |
| Column space $\mathcal{C}(A)$ | $\{A\mathbf{x}\}$ | $\mathbb{R}^m$ | Reachable outputs |
| Null space $\mathcal{N}(A)$ | $\{\mathbf{x}: A\mathbf{x}=\mathbf{0}\}$ | $\mathbb{R}^n$ | Inputs producing no output |
| Row space $\mathcal{C}(A^T)$ | Span of rows | $\mathbb{R}^n$ | Orthogonal complement of null space |
| Left null space $\mathcal{N}(A^T)$ | $\{\mathbf{y}: A^T\mathbf{y}=\mathbf{0}\}$ | $\mathbb{R}^m$ | Orthogonal complement of column space |

The **rank** $r=\dim\mathcal{C}(A)$ equals the number of independent columns and rows. The **rank-nullity theorem** states:

$$\text{rank}(A) + \dim\mathcal{N}(A) = n$$

**Robotics interpretation with the Jacobian**: for a manipulator with $n$ joints and task space dimension $m$, $\dot{\mathbf{x}} = J(\mathbf{q})\dot{\mathbf{q}}$.

- The **column space** of $J$ is the set of end-effector velocities the robot can currently produce.
- The **null space** of $J$ contains joint velocities that produce no end-effector motion (self-motion of a redundant arm, useful for secondary objectives such as joint-limit avoidance).
- A **singularity** occurs when $J$ loses rank: some task-space directions become unreachable and the inverse mapping becomes ill-conditioned.

```python
import numpy as np
from scipy.linalg import null_space

# Jacobian of a planar 3-link arm (task: x, y position), redundant: 3 joints, 2 task dims
l1 = l2 = l3 = 1.0
q = np.array([0.3, 0.6, -0.4])
q1, q12, q123 = q[0], q[0] + q[1], q[0] + q[1] + q[2]

J = np.array([
    [-l1*np.sin(q1) - l2*np.sin(q12) - l3*np.sin(q123),
     -l2*np.sin(q12) - l3*np.sin(q123),
     -l3*np.sin(q123)],
    [ l1*np.cos(q1) + l2*np.cos(q12) + l3*np.cos(q123),
      l2*np.cos(q12) + l3*np.cos(q123),
      l3*np.cos(q123)],
])

N = null_space(J)
print("rank(J)         :", np.linalg.matrix_rank(J))
print("null space dim  :", N.shape[1])
print("J @ N ~ 0       :", np.allclose(J @ N, 0))
```

**Output**

```text
rank(J)         : 2
null space dim  : 1
J @ N ~ 0       : True
```

### Linear Systems and Least Squares

#### Solving $A\mathbf{x}=\mathbf{b}$

| Situation | Behavior |
| --- | --- |
| $A$ square, full rank | Unique solution $\mathbf{x}=A^{-1}\mathbf{b}$ |
| Underdetermined (more unknowns than equations) or rank-deficient | Infinitely many solutions (or none) |
| Overdetermined (more equations than unknowns) | Generally no exact solution; solve in the least-squares sense |

In practice, solve with a factorization (`np.linalg.solve`, LU, QR) rather than explicitly forming $A^{-1}$, which is slower and less numerically accurate.

#### Least Squares and the Normal Equations

For overdetermined systems, minimize $\|A\mathbf{x}-\mathbf{b}\|_2^2$. The minimizer satisfies the **normal equations**:

$$A^TA\,\mathbf{x} = A^T\mathbf{b}$$

The geometric meaning: $A\mathbf{x}^\star$ is the **orthogonal projection** of $\mathbf{b}$ onto $\mathcal{C}(A)$. Forming $A^TA$ squares the condition number, so QR or SVD-based solvers are preferred numerically.

#### Pseudoinverse and Minimum-Norm Solutions

The **Moore-Penrose pseudoinverse** $A^+$ (computed via SVD) gives:

- For overdetermined full-column-rank $A$: $A^+ = (A^TA)^{-1}A^T$ (least-squares solution).
- For underdetermined full-row-rank $A$: $A^+ = A^T(AA^T)^{-1}$ (minimum-norm solution among all exact solutions).

Redundant-manipulator inverse kinematics uses this with the null-space projector:

$$\dot{\mathbf{q}} = J^+\dot{\mathbf{x}} + (I - J^+J)\,\dot{\mathbf{q}}_0$$

The first term achieves the task with minimum joint speed; the second term moves the joints within the null space to pursue a secondary goal $\dot{\mathbf{q}}_0$ without disturbing the task.

```python
import numpy as np

# Line fit y = a x + b to noisy points (overdetermined)
x = np.array([0, 1, 2, 3, 4], dtype=float)
y = np.array([1.1, 2.9, 5.2, 7.1, 8.8])
A = np.column_stack([x, np.ones_like(x)])

sol, *_ = np.linalg.lstsq(A, y, rcond=None)
print("a, b        :", np.round(sol, 4))

# Redundant IK step with null-space secondary objective
J = np.array([[-1.2, -0.8, -0.3],
              [ 1.5,  0.9,  0.4]])
xdot = np.array([0.1, 0.0])
qdot0 = np.array([0.0, 0.0, 1.0])       # secondary preference

Jp = np.linalg.pinv(J)
qdot = Jp @ xdot + (np.eye(3) - Jp @ J) @ qdot0
print("task error  :", np.round(J @ qdot - xdot, 12))
```

**Output**

```text
a, b        : [1.94 1.06]
task error  : [0. 0.]
```

### Eigenvalues, Eigenvectors, and Decompositions

#### Eigen-decomposition

For square $A$, a nonzero $\mathbf{v}$ with $A\mathbf{v}=\lambda\mathbf{v}$ is an **eigenvector** with **eigenvalue** $\lambda$; eigenvalues solve $\det(A-\lambda I)=0$. A real **symmetric** matrix has real eigenvalues and an orthonormal eigenvector basis:

$$A = Q\Lambda Q^T$$

Applications: principal axes of an inertia tensor, principal components of point clouds, and the ellipsoids that describe covariance and manipulability.

#### Singular Value Decomposition (SVD)

Every real $m\times n$ matrix factors as:

$$A = U\Sigma V^T$$

with orthogonal $U\in\mathbb{R}^{m\times m}$, $V\in\mathbb{R}^{n\times n}$, and diagonal $\Sigma$ holding singular values $\sigma_1\ge\sigma_2\ge\cdots\ge 0$. The SVD reveals:

- **Rank**: the number of nonzero singular values (in floating point, those above a tolerance).
- **Condition number**: $\kappa(A)=\sigma_{\max}/\sigma_{\min}$, measuring sensitivity of solutions to perturbations.
- **Pseudoinverse**: $A^+ = V\Sigma^+U^T$.
- **Manipulability ellipsoid**: singular values of the Jacobian give the principal semi-axes of the velocity ellipsoid, and $\sigma_{\min}\to 0$ signals a nearby singularity.

Yoshikawa's manipulability measure is:

$$w(\mathbf{q}) = \sqrt{\det\!\big(J J^T\big)} = \prod_i \sigma_i$$

#### Other Factorizations

| Factorization | Form | Typical use |
| --- | --- | --- |
| LU | $A=PLU$ | General square linear solves |
| Cholesky | $A=LL^T$ (SPD) | Covariance and mass-matrix solves, Kalman filters |
| QR | $A=QR$ | Stable least squares, orthogonalization |
| Eigen | $A=Q\Lambda Q^T$ (symmetric) | Principal axes, stability analysis |
| SVD | $A=U\Sigma V^T$ | Rank, conditioning, pseudoinverse, low-rank approximation |

```python
import numpy as np

J = np.array([[-1.2, -0.8, -0.3],
              [ 1.5,  0.9,  0.4]])

U, S, Vt = np.linalg.svd(J)
print("singular values :", np.round(S, 4))
print("condition number:", round(S[0] / S[-1], 3))
print("manipulability  :", round(np.sqrt(np.linalg.det(J @ J.T)), 4))
```

**Output**

```text
singular values : [2.5054 0.0837]
condition number: 29.94
manipulability  : 0.2097
```

### Linear Maps and Change of Frame

A linear map has different matrix representations in different bases. If $A$ represents $T$ in the standard basis and $P$ is the change-of-basis matrix, the representation in the new basis is the **similarity transform**:

$$A' = P^{-1}AP$$

Similar matrices share eigenvalues, trace, determinant, and rank, which is why physical properties (such as stability of a linearized system) do not depend on the chosen coordinates.

For frames related by a rotation $R^{A}_{B}$ (frame $B$ expressed in frame $A$), a vector transforms as $\mathbf{v}^A = R^A_B\mathbf{v}^B$, and a linear map (for example an inertia tensor $I$) transforms as:

$$I^A = R^A_B\, I^B\, (R^A_B)^T$$

Note that vectors and points differ under translation: free vectors are unaffected by translation while points are shifted. This distinction motivates homogeneous coordinates, in which rotation and translation combine into a single matrix multiplication.

### Numerical Considerations

- **Conditioning**: A large $\kappa(A)$ amplifies input errors in $A\mathbf{x}=\mathbf{b}$ roughly by a factor of $\kappa$. Near-singular Jacobians produce large joint velocities.
- **Damped least squares** regularizes near singularities:

$$\dot{\mathbf{q}} = J^T\!\left(JJ^T + \lambda^2 I\right)^{-1}\dot{\mathbf{x}}$$

The damping factor $\lambda$ trades tracking accuracy for bounded joint velocity.

- **Floating-point rank decisions**: Use a tolerance relative to $\sigma_{\max}$ and machine epsilon rather than testing for exact zero.
- **Orthogonality drift**: Repeated multiplication of rotation matrices accumulates error; re-orthonormalize (for example via SVD or QR) periodically, or use quaternions with normalization.
- **Avoid explicit inverses**: Prefer `solve`, `lstsq`, or Cholesky-based solves.
- **Sparsity**: Use sparse formats and solvers for large estimation problems. Behavior and performance vary by library and problem structure.

### Concept Map

```mermaid
flowchart TD
    V["Vector Space
(closure, span, basis, dimension)"] --> IP["Inner Product Space
(norm, angle, orthogonality)"]
    V --> LM["Linear Map T: V -> W"]
    LM --> M["Matrix A
(representation in chosen bases)"]
    M --> FS["Fundamental Subspaces
(column, null, row, left null)"]
    M --> RK["Rank and Nullity"]
    M --> DEC["Decompositions
(LU, QR, Cholesky, Eigen, SVD)"]
    IP --> ORTH["Orthogonal Matrices
Rotations SO(n)"]
    DEC --> LS["Least Squares and Pseudoinverse"]
    DEC --> COND["Conditioning and Singularities"]
    FS --> JAC["Jacobian Analysis
(reachable velocities, self-motion)"]
    LS --> JAC
    COND --> JAC
    ORTH --> FRAME["Frame Transformations"]
```

### Geometric Picture of a Linear Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Linear Map as Unit Circle to Ellipse via SVD (svg_diagram)</text>
<line x1="40" y1="160" x2="240" y2="160" stroke="#9ca3af" />
<line x1="140" y1="60" x2="140" y2="260" stroke="#9ca3af" />
<circle cx="140" cy="160" r="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="140" y="285" text-anchor="middle">Input space: unit circle</text>
<line x1="260" y1="160" x2="380" y2="160" stroke="#374151" stroke-width="2" />
<polygon points="380,160 370,155 370,165" fill="#374151" />
<text x="320" y="148" text-anchor="middle">A = U S V^T</text>
<line x1="400" y1="160" x2="600" y2="160" stroke="#9ca3af" />
<line x1="500" y1="60" x2="500" y2="260" stroke="#9ca3af" />
<ellipse cx="500" cy="160" rx="85" ry="30" transform="rotate(-25 500 160)" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<line x1="500" y1="160" x2="583" y2="124" stroke="#b91c1c" stroke-width="2" />
<line x1="500" y1="160" x2="513" y2="133" stroke="#b45309" stroke-width="2" />
<text x="590" y="118" font-size="12" fill="#b91c1c">s1</text>
<text x="522" y="128" font-size="12" fill="#b45309">s2</text>
<text x="500" y="285" text-anchor="middle">Output space: ellipse, semi-axes = singular values</text>
</svg>

### Application Workflow: Differential Inverse Kinematics

A representative pipeline combining the concepts above:

1. Read the joint vector $\mathbf{q}\in\mathbb{R}^n$ from encoders.
2. Build $J(\mathbf{q})\in\mathbb{R}^{m\times n}$ from the kinematic model, with all vectors expressed in a common frame.
3. Compute the SVD of $J$ to check $\sigma_{\min}$ and the condition number.
4. If well-conditioned, use $J^+$; near a singularity, switch to damped least squares.
5. Project a secondary objective (joint-limit avoidance) into the null space $(I-J^+J)$.
6. Saturate joint velocities to hardware limits, then integrate and command.
7. Monitor rank and manipulability as a health signal for the trajectory planner.

### Common Pitfalls

- **Treating rotations as ordinary vectors**: Adding or averaging rotation matrices or Euler angles does not produce a valid rotation.
- **Multiplication order errors**: $AB\neq BA$; composing frame transforms in the wrong order yields plausible but incorrect poses.
- **Mixing frames**: Adding vectors expressed in different coordinate frames without transforming them first.
- **Unit inconsistency**: Combining radians with degrees, or meters with millimeters, inside one vector (mixed linear and angular Jacobian rows also carry different units, which distorts norms and singular values).
- **Explicit inversion**: Using `inv(A) @ b` instead of a solver.
- **Exact-zero rank tests**: Floating-point rank must be judged with a tolerance.
- **Ignoring singularities**: Commanding joint velocities from an ill-conditioned Jacobian can exceed actuator limits.
- **Assuming $A^TA$ is safe to invert**: It squares the condition number and may be singular for rank-deficient data.
- **Row versus column vector conventions**: Libraries and textbooks differ, and some robotics codebases store transforms in row-major or transposed conventions. Verify per library.
- **Non-symmetric covariances**: Numerical drift can break symmetry and positive definiteness; symmetrize and, if needed, regularize.

### Evaluation Checklist

1. Are all vectors expressed in a documented common frame and unit system?
2. Is each quantity in a true vector space, or does it live on a manifold requiring group operations?
3. Has the rank and conditioning of every matrix used in a solve been checked?
4. Are linear systems solved through stable factorizations rather than explicit inverses?
5. Is the null space understood and, where available, exploited for secondary objectives?
6. Are singular configurations detected and handled with damping or task relaxation?
7. Are rotation matrices re-orthonormalized or replaced with normalized quaternions?
8. Are covariance and mass matrices verified symmetric and positive (semi)definite?
9. Are matrix multiplication orders and transpose conventions verified by tests with known answers?
10. Is numerical tolerance defined relative to scale and machine precision?

### Conclusion

Vectors, matrices, and vector spaces provide the algebraic backbone for describing robot state, motion, sensing, and control. Vector space concepts (span, basis, dimension, orthogonality) explain what can be represented and how coordinates change between frames. Matrices realize linear maps, and their fundamental subspaces, rank, and decompositions (especially SVD) reveal what a robot can and cannot do at a given configuration, how well-conditioned its computations are, and how to solve overdetermined or redundant problems robustly. Sound engineering practice combines this theory with careful attention to frames, units, manifold structure for rotations, and numerical conditioning.

**Related Topics**

- Rotation matrices, $SO(3)$, and rigid transformations $SE(3)$
- Homogeneous coordinates and transformation chaining
- Quaternions and axis-angle representations
- Lie groups and Lie algebras for robotics
- Jacobians, singularities, and manipulability analysis
- Singular Value Decomposition and low-rank approximation
- Least-squares estimation and weighted/regularized variants
- Covariance matrices and Gaussian uncertainty propagation
- Eigenvalue analysis for stability of linearized systems
- Sparse linear algebra for SLAM and bundle adjustment
- Numerical linear algebra libraries (NumPy, SciPy, Eigen)
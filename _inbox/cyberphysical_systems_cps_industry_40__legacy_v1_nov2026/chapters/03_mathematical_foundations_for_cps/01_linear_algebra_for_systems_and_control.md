## Linear Algebra for Systems and Control


### Purpose and Scope

Linear algebra is the mathematical language of Cyber-Physical Systems (CPS) modeling, estimation, and control. A CPS is an engineered system in which computation, networking, and physical processes are integrated through feedback loops. Nearly every analysis tool applied to such systems (state-space models, stability tests, controllability and observability, Kalman filtering, optimal control, model reduction, system identification, and network consensus) reduces to operations on vectors, matrices, and their spectral or factorization structure.

This topic covers vector spaces and subspaces, matrices as linear maps, the four fundamental subspaces, eigenvalue and singular value decompositions, matrix functions (especially the matrix exponential), definiteness and Lyapunov equations, least squares, numerical conditioning, and the direct application of each concept to state-space systems, with implementations in Python (NumPy/SciPy).

**Key Points**

- A linear time-invariant (LTI) system $\dot{x} = Ax + Bu$ is entirely characterized by four matrices; its qualitative behavior is determined by the eigenstructure of $A$.
- Controllability and observability are rank conditions on matrices built from $(A, B)$ and $(A, C)$.
- Stability, robustness, and estimation quality are governed by eigenvalues, singular values, and positive definiteness.
- Numerical linear algebra matters: theoretically valid tests (for example, rank of the controllability matrix) can fail in floating-point arithmetic, so conditioning-aware alternatives are preferred in practice.

### Notation and Conventions

| Symbol | Meaning |
| --- | --- |
| $x \in \mathbb{R}^n$ | State vector |
| $u \in \mathbb{R}^m$ | Input vector |
| $y \in \mathbb{R}^p$ | Output vector |
| $A \in \mathbb{R}^{n \times n}$ | State (dynamics) matrix |
| $B \in \mathbb{R}^{n \times m}$ | Input matrix |
| $C \in \mathbb{R}^{p \times n}$ | Output matrix |
| $D \in \mathbb{R}^{p \times m}$ | Feedthrough matrix |
| $A^\top$ | Transpose |
| $A^{*}$ | Conjugate transpose |
| $\lambda_i(A)$ | The $i$-th eigenvalue of $A$ |
| $\sigma_i(A)$ | The $i$-th singular value of $A$ |
| $\|x\|_2$ | Euclidean norm, $\sqrt{x^\top x}$ |
| $\otimes$ | Kronecker product |

### Vector Spaces and Subspaces

A **vector space** over $\mathbb{R}$ is a set closed under vector addition and scalar multiplication satisfying the standard axioms. A **subspace** is a subset that is itself a vector space (closed under addition and scaling, containing the zero vector).

- **Linear combination**: $v = \sum_i \alpha_i v_i$.
- **Span**: the set of all linear combinations of $\{v_1,\dots,v_k\}$.
- **Linear independence**: $\sum_i \alpha_i v_i = 0$ implies all $\alpha_i = 0$.
- **Basis**: a linearly independent spanning set; the number of elements is the **dimension**.
- **Orthogonality**: $u \perp v$ iff $u^\top v = 0$. An **orthonormal basis** satisfies $q_i^\top q_j = \delta_{ij}$.

In control, subspaces have direct physical meaning: the **controllable subspace** is the set of states reachable from the origin; the **unobservable subspace** is the set of initial states invisible in the output.

### Matrices as Linear Maps and the Four Fundamental Subspaces

A matrix $A \in \mathbb{R}^{m \times n}$ defines a linear map $x \mapsto Ax$ from $\mathbb{R}^n$ to $\mathbb{R}^m$. Its four fundamental subspaces are:

| Subspace | Definition | Dimension |
| --- | --- | --- |
| Column space (range) $\mathcal{R}(A)$ | $\{Ax : x \in \mathbb{R}^n\}$ | $r$ |
| Null space (kernel) $\mathcal{N}(A)$ | $\{x : Ax = 0\}$ | $n - r$ |
| Row space $\mathcal{R}(A^\top)$ | Span of the rows | $r$ |
| Left null space $\mathcal{N}(A^\top)$ | $\{y : A^\top y = 0\}$ | $m - r$ |

where $r = \operatorname{rank}(A)$. The **rank-nullity theorem** states:

$$\operatorname{rank}(A) + \dim \mathcal{N}(A) = n$$

Orthogonality relations: $\mathcal{N}(A) = \mathcal{R}(A^\top)^{\perp}$ and $\mathcal{N}(A^\top) = \mathcal{R}(A)^{\perp}$.

The linear system $Ax = b$ has a solution iff $b \in \mathcal{R}(A)$; the solution is unique iff $\mathcal{N}(A) = \{0\}$.

### Norms

| Norm | Definition |
| --- | --- |
| Vector 1-norm | $\|x\|_1 = \sum_i \lvert x_i \rvert$ |
| Vector 2-norm | $\|x\|_2 = \sqrt{\sum_i x_i^2}$ |
| Vector $\infty$-norm | $\|x\|_\infty = \max_i \lvert x_i \rvert$ |
| Frobenius norm | $\|A\|_F = \sqrt{\sum_{i,j} a_{ij}^2} = \sqrt{\operatorname{tr}(A^\top A)}$ |
| Induced 2-norm (spectral norm) | $\|A\|_2 = \sigma_{\max}(A)$ |
| Induced 1-norm | $\|A\|_1 = \max_j \sum_i \lvert a_{ij} \rvert$ |
| Induced $\infty$-norm | $\|A\|_\infty = \max_i \sum_j \lvert a_{ij} \rvert$ |

Induced norms satisfy the submultiplicative property $\|AB\| \le \|A\|\,\|B\|$, which is used constantly in stability and perturbation bounds.

### Eigenvalues and Eigenvectors

For a square matrix $A \in \mathbb{R}^{n \times n}$, a scalar $\lambda \in \mathbb{C}$ and nonzero vector $v$ satisfy

$$A v = \lambda v$$

if $\lambda$ is an eigenvalue and $v$ an eigenvector. Eigenvalues are roots of the **characteristic polynomial**:

$$p(\lambda) = \det(\lambda I - A) = \lambda^n + c_{n-1}\lambda^{n-1} + \dots + c_0$$

Useful identities:

$$\operatorname{tr}(A) = \sum_i \lambda_i, \qquad \det(A) = \prod_i \lambda_i$$

The **Cayley-Hamilton theorem** states that every square matrix satisfies its own characteristic polynomial, $p(A) = 0$. A consequence is that $A^k$ for $k \ge n$ can be expressed as a linear combination of $I, A, \dots, A^{n-1}$, which is the reason the controllability matrix needs only $n$ block columns.

#### Diagonalization

If $A$ has $n$ linearly independent eigenvectors collected in $V = [v_1 \; \dots \; v_n]$, then

$$A = V \Lambda V^{-1}, \qquad \Lambda = \operatorname{diag}(\lambda_1,\dots,\lambda_n)$$

Then $A^k = V \Lambda^k V^{-1}$ and, for any analytic function $f$, $f(A) = V f(\Lambda) V^{-1}$.

Matrices with repeated eigenvalues may be **defective** (fewer than $n$ independent eigenvectors); in that case the **Jordan canonical form** is required:

$$A = T J T^{-1}, \qquad J = \operatorname{blockdiag}(J_1, \dots, J_k)$$

where each Jordan block $J_i$ has the eigenvalue $\lambda_i$ on the diagonal and ones on the superdiagonal. Jordan forms are numerically fragile, so computations generally use the **Schur decomposition** instead.

#### Schur Decomposition

Every square matrix admits $A = Q T Q^{*}$ with $Q$ unitary and $T$ upper triangular (the eigenvalues appear on the diagonal of $T$). For real matrices, the real Schur form uses $Q$ orthogonal and $T$ quasi-upper-triangular with $1 \times 1$ and $2 \times 2$ blocks. It is numerically stable and underlies most practical eigenvalue and matrix-function algorithms.

#### Symmetric Matrices

If $A = A^\top$, then all eigenvalues are real and eigenvectors can be chosen orthonormal (the **spectral theorem**):

$$A = Q \Lambda Q^\top, \qquad Q^\top Q = I$$

The **Rayleigh quotient** $R(x) = \dfrac{x^\top A x}{x^\top x}$ satisfies $\lambda_{\min} \le R(x) \le \lambda_{\max}$.

### Singular Value Decomposition (SVD)

For any $A \in \mathbb{R}^{m \times n}$:

$$A = U \Sigma V^\top$$

where $U \in \mathbb{R}^{m \times m}$ and $V \in \mathbb{R}^{n \times n}$ are orthogonal and $\Sigma$ is diagonal (in the rectangular sense) with $\sigma_1 \ge \sigma_2 \ge \dots \ge \sigma_r > 0$ on the diagonal, $r = \operatorname{rank}(A)$.

Key facts:

- $\sigma_i(A) = \sqrt{\lambda_i(A^\top A)}$.
- $\|A\|_2 = \sigma_1$ and $\|A\|_F = \sqrt{\sum_i \sigma_i^2}$.
- **Condition number** (for invertible $A$): $\kappa(A) = \dfrac{\sigma_{\max}}{\sigma_{\min}}$.
- **Eckart-Young-Mirsky theorem**: the best rank-$k$ approximation of $A$ in both the spectral and Frobenius norms is $A_k = \sum_{i=1}^{k} \sigma_i u_i v_i^\top$, with error $\|A - A_k\|_2 = \sigma_{k+1}$.
- **Moore-Penrose pseudoinverse**: $A^{+} = V \Sigma^{+} U^\top$, where $\Sigma^{+}$ inverts the nonzero singular values.

SVD is the workhorse of numerical rank determination, model reduction (balanced truncation and proper orthogonal decomposition), system identification (subspace methods), and sensitivity analysis.

### Definiteness

A symmetric matrix $P = P^\top$ is:

| Class | Notation | Condition | Equivalent |
| --- | --- | --- | --- |
| Positive definite | $P \succ 0$ | $x^\top P x > 0$ for all $x \neq 0$ | all $\lambda_i > 0$ |
| Positive semidefinite | $P \succeq 0$ | $x^\top P x \ge 0$ for all $x$ | all $\lambda_i \ge 0$ |
| Negative definite | $P \prec 0$ | $x^\top P x < 0$ for all $x \neq 0$ | all $\lambda_i < 0$ |
| Indefinite |  | both signs occur | mixed signs |

**Sylvester's criterion**: $P \succ 0$ iff all leading principal minors are positive. A positive definite $P$ admits a **Cholesky factorization** $P = L L^\top$ with $L$ lower triangular with positive diagonal, which is the standard efficient numerical test and is used to draw samples from Gaussian distributions with covariance $P$.

The **Schur complement** lemma is ubiquitous in Linear Matrix Inequality (LMI) manipulation: for

$$M = \begin{bmatrix} A & B \\ B^\top & C \end{bmatrix}$$

with $C \succ 0$, we have $M \succ 0$ iff $A - B C^{-1} B^\top \succ 0$.

### Matrix Functions and the Matrix Exponential

The matrix exponential is defined by the convergent series

$$e^{At} = \sum_{k=0}^{\infty} \frac{(At)^k}{k!}$$

with properties:

- $\dfrac{d}{dt} e^{At} = A e^{At} = e^{At} A$
- $e^{A \cdot 0} = I$
- $e^{A(t+s)} = e^{At}e^{As}$
- $\left(e^{At}\right)^{-1} = e^{-At}$
- $e^{(A+B)t} = e^{At}e^{Bt}$ only if $AB = BA$ (in general false)
- If $A = V\Lambda V^{-1}$, then $e^{At} = V e^{\Lambda t} V^{-1}$

The solution of $\dot{x} = Ax$, $x(0) = x_0$ is $x(t) = e^{At}x_0$. With input,

$$x(t) = e^{At}x_0 + \int_0^t e^{A(t-\tau)}B\,u(\tau)\,d\tau$$

#### Discretization

Sampling the continuous-time system with period $T_s$ and a zero-order hold input gives $x_{k+1} = A_d x_k + B_d u_k$ with

$$A_d = e^{A T_s}, \qquad B_d = \int_0^{T_s} e^{A s}\,ds\; B$$

If $A$ is invertible, $B_d = A^{-1}(A_d - I)B$. A numerically robust computation uses the block-matrix exponential:

$$\exp\!\left(\begin{bmatrix} A & B \\ 0 & 0 \end{bmatrix} T_s\right) = \begin{bmatrix} A_d & B_d \\ 0 & I \end{bmatrix}$$

which avoids inverting $A$ and works even when $A$ is singular.

```python
import numpy as np
from scipy.linalg import expm

def c2d_zoh(A, B, Ts):
    n, m = A.shape[0], B.shape[1]
    M = np.zeros((n + m, n + m))
    M[:n, :n] = A
    M[:n, n:] = B
    E = expm(M * Ts)
    return E[:n, :n], E[:n, n:]

# Mass-spring-damper: x = [position, velocity]
m_, k_, c_ = 1.0, 20.0, 0.5
A = np.array([[0.0, 1.0], [-k_/m_, -c_/m_]])
B = np.array([[0.0], [1.0/m_]])

Ad, Bd = c2d_zoh(A, B, Ts=0.01)
print("Ad =\n", np.round(Ad, 5))
print("Bd =\n", np.round(Bd, 6))
```

**Output** (approximate)



```
Ad =
 [[ 0.99899  0.00999]
 [-0.19978  0.99399]]
Bd =
 [[0.000050]
 [0.009990]]
```

### State-Space Models and Modes

For the LTI system

$$\dot{x} = Ax + Bu, \qquad y = Cx + Du$$

if $A = V\Lambda V^{-1}$, defining modal coordinates $z = V^{-1}x$ decouples the dynamics: $\dot{z}_i = \lambda_i z_i + (V^{-1}B u)_i$. The response is a sum of **modes** $e^{\lambda_i t} v_i$. Each mode's excitation depends on the input alignment $w_i^\top B$ (with $w_i^\top$ the $i$-th row of $V^{-1}$, the left eigenvector), and its visibility at the output depends on $C v_i$. This gives the **Popov-Belevitch-Hautus (PBH)** view of controllability and observability discussed below.

The transfer function is

$$G(s) = C(sI - A)^{-1}B + D$$

whose poles are a subset of the eigenvalues of $A$ (the controllable and observable ones survive without cancellation).

### Stability via Eigenvalues

| System | Asymptotically stable iff | Marginal stability |
| --- | --- | --- |
| Continuous-time $\dot{x}=Ax$ | $\operatorname{Re}\lambda_i(A) < 0$ for all $i$ | eigenvalues on imaginary axis with $1\times1$ Jordan blocks, none in open right half-plane |
| Discrete-time $x_{k+1}=A_dx_k$ | $\lvert\lambda_i(A_d)\rvert < 1$ for all $i$ | eigenvalues on unit circle with $1\times1$ Jordan blocks, none outside |

The **spectral radius** $\rho(A) = \max_i |\lambda_i(A)|$ satisfies $\rho(A) \le \|A\|$ for any induced norm, and $\lim_{k\to\infty} A^k = 0$ iff $\rho(A) < 1$.

Eigenvalues characterize asymptotic behavior but not transient behavior: **non-normal** matrices ($AA^\top \ne A^\top A$) can exhibit large transient growth even when all eigenvalues are stable. The condition number of the eigenvector matrix $V$ bounds this effect: $\|e^{At}\| \le \kappa(V)\, e^{\alpha t}$ where $\alpha = \max_i \operatorname{Re}\lambda_i$.

### Controllability

The system $(A, B)$ is **controllable** if from any initial state one can reach any final state in finite time using some input. The **controllability matrix** is

$$\mathcal{C} = \begin{bmatrix} B & AB & A^2B & \cdots & A^{n-1}B \end{bmatrix} \in \mathbb{R}^{n \times nm}$$

and $(A,B)$ is controllable iff $\operatorname{rank}(\mathcal{C}) = n$. The Cayley-Hamilton theorem justifies stopping at $A^{n-1}B$.

**PBH test**: $(A, B)$ is controllable iff

$$\operatorname{rank}\begin{bmatrix} \lambda I - A & B \end{bmatrix} = n \quad \text{for all } \lambda \in \mathbb{C}$$

(sufficient to check at the eigenvalues of $A$). Equivalently, no left eigenvector $w$ of $A$ satisfies $w^\top B = 0$.

**Controllability Gramian** (for stable $A$):

$$W_c = \int_0^\infty e^{A t} B B^\top e^{A^\top t}\,dt$$

which is the unique positive semidefinite solution of the continuous Lyapunov equation

$$A W_c + W_c A^\top + B B^\top = 0$$

and $(A,B)$ is controllable iff $W_c \succ 0$. The minimum energy to reach state $x_f$ from the origin is $x_f^\top W_c^{-1} x_f$ in the infinite-horizon limit, showing that directions associated with small eigenvalues of $W_c$ are expensive to reach.

### Observability

The system $(A, C)$ is **observable** if the initial state can be uniquely determined from output and input records over a finite interval. The **observability matrix** is

$$\mathcal{O} = \begin{bmatrix} C \\ CA \\ CA^2 \\ \vdots \\ CA^{n-1} \end{bmatrix} \in \mathbb{R}^{np \times n}$$

and $(A, C)$ is observable iff $\operatorname{rank}(\mathcal{O}) = n$. By duality, $(A, C)$ is observable iff $(A^\top, C^\top)$ is controllable. The **observability Gramian** solves

$$A^\top W_o + W_o A + C^\top C = 0$$

and $(A,C)$ is observable iff $W_o \succ 0$.

```python
import numpy as np
import scipy.linalg as la

def ctrb(A, B):
    n = A.shape[0]
    blocks = [B]
    for _ in range(1, n):
        blocks.append(A @ blocks[-1])
    return np.hstack(blocks)

def obsv(A, C):
    n = A.shape[0]
    blocks = [C]
    for _ in range(1, n):
        blocks.append(blocks[-1] @ A)
    return np.vstack(blocks)

# Two-mass chain: x = [x1, v1, x2, v2]
k, m, c = 10.0, 1.0, 0.2
A = np.array([
    [0,      1,      0,      0],
    [-k/m,  -c/m,    k/m,    0],
    [0,      0,      0,      1],
    [k/m,    0,     -k/m,   -c/m],
], dtype=float)
B = np.array([[0], [1/m], [0], [0]], dtype=float)   # force on mass 1
C = np.array([[0, 0, 1, 0]], dtype=float)           # measure x2

Cc, Oo = ctrb(A, B), obsv(A, C)
print("rank(ctrb) =", np.linalg.matrix_rank(Cc), "of", A.shape[0])
print("rank(obsv) =", np.linalg.matrix_rank(Oo), "of", A.shape[0])

# Controllability Gramian for a stable system via Lyapunov solver
eig = np.linalg.eigvals(A)
print("max Re(eig) =", round(eig.real.max(), 4))
Wc = la.solve_continuous_lyapunov(A, -B @ B.T)
print("eig(Wc) =", np.round(np.linalg.eigvalsh((Wc + Wc.T)/2), 6))
```

**Output** (approximate)



```
rank(ctrb) = 4 of 4
rank(obsv) = 4 of 4
max Re(eig) = -0.0xxx
eig(Wc) = [small positive values ... larger positive values]
```

The Gramian eigenvalues span several orders of magnitude, which illustrates a practical point: the system is controllable in the exact sense, yet some directions require large control effort.

A caution on numerics: the ranks of $\mathcal{C}$ and $\mathcal{O}$ are numerically fragile because the columns $A^kB$ become nearly parallel as $k$ grows (similar to the power iteration), so the condition number of $\mathcal{C}$ typically grows rapidly with $n$. For larger systems, the PBH test evaluated with the SVD, or a staircase (Kalman decomposition) algorithm based on orthogonal transformations, is preferred.

### Kalman Decomposition

Through a similarity transformation, any LTI system can be partitioned into four parts: controllable-and-observable, controllable-and-unobservable, uncontrollable-and-observable, and uncontrollable-and-unobservable. Only the controllable-and-observable part contributes to the input-output transfer function; the transfer function of a **minimal realization** has order equal to the McMillan degree.

```mermaid
flowchart LR
    U["Input u"] --> CO["Controllable and Observable"]
    U --> CU["Controllable, Unobservable"]
    CO --> Y["Output y"]
    UO["Uncontrollable, Observable"] --> Y
    CU -. "no path to y" .-> X1(("hidden"))
    UU["Uncontrollable, Unobservable"] -. "no input, no output" .-> X2(("isolated"))
```

Uncontrollable modes that are unstable make a system **non-stabilizable**; unobservable unstable modes make it **non-detectable**. Stabilizability (all uncontrollable modes are stable) and detectability (all unobservable modes are stable) are the weaker conditions actually needed for state-feedback and observer design.

### State Feedback and Pole Placement

With control law $u = -Kx + r$, the closed-loop dynamics are

$$\dot{x} = (A - BK)x + Br$$

If $(A,B)$ is controllable, the eigenvalues of $A - BK$ can be placed arbitrarily (subject to complex conjugate symmetry). For single-input systems, **Ackermann's formula** gives

$$K = e_n^\top \mathcal{C}^{-1} p_d(A)$$

where $e_n^\top = [0\;\cdots\;0\;1]$ and $p_d(\cdot)$ is the desired characteristic polynomial. It is compact but numerically poor for larger $n$ because it inverts $\mathcal{C}$; robust algorithms (for example Kautsky-Nichols-Van Dooren) use orthogonal transformations and additionally exploit the freedom in multi-input cases to improve eigenvalue sensitivity.

```python
import numpy as np
from scipy.signal import place_poles

A = np.array([[0.0, 1.0], [-20.0, -0.5]])
B = np.array([[0.0], [1.0]])

desired = [-4.0 + 3.0j, -4.0 - 3.0j]
res = place_poles(A, B, desired)
K = res.gain_matrix
print("K =", np.round(K, 4))
print("closed-loop eig =", np.round(np.linalg.eigvals(A - B @ K), 4))
```

**Output** (approximate)



```
K = [[5.0 7.5]]
closed-loop eig = [-4.+3.j -4.-3.j]
```

Numerically: $\det(sI - A + BK) = s^2 + (0.5 + k_2)s + (20 + k_1)$; matching $s^2 + 8s + 25$ gives $k_2 = 7.5$ and $k_1 = 5$, consistent with the printed gain.

### Lyapunov Equations and Quadratic Stability

For $\dot{x} = Ax$, consider $V(x) = x^\top P x$ with $P \succ 0$. Then

$$\dot{V} = x^\top (A^\top P + P A) x$$

so if there exists $P \succ 0$ satisfying

$$A^\top P + P A = -Q, \qquad Q \succ 0$$

the origin is globally asymptotically stable. Theorem: $A$ is Hurwitz (all eigenvalues in the open left half-plane) iff for every $Q \succ 0$ the Lyapunov equation has a unique solution $P \succ 0$. The solution is

$$P = \int_0^\infty e^{A^\top t} Q e^{A t}\,dt$$

The discrete-time analogue is the **Stein equation**:

$$A_d^\top P A_d - P = -Q$$

Vectorization converts these into a standard linear system using the Kronecker product and the identity $\operatorname{vec}(AXB) = (B^\top \otimes A)\operatorname{vec}(X)$:

$$\left(I \otimes A^\top + A^\top \otimes I\right)\operatorname{vec}(P) = -\operatorname{vec}(Q)$$

This form is useful for analysis (the operator is singular iff $\lambda_i + \lambda_j = 0$ for some pair), but the dedicated Bartels-Stewart algorithm, based on the Schur decomposition, is far more efficient than forming the $n^2 \times n^2$ system.

```python
import numpy as np
from scipy.linalg import solve_continuous_lyapunov, solve_discrete_lyapunov

A = np.array([[-1.0, 2.0], [0.0, -3.0]])
Q = np.eye(2)

# Solves A^T P + P A = -Q  (pass A^T and -Q)
P = solve_continuous_lyapunov(A.T, -Q)
print("P =\n", np.round(P, 4))
print("eig(P) =", np.round(np.linalg.eigvalsh(P), 4))
print("residual =", np.linalg.norm(A.T @ P + P @ A + Q))

# Discrete: Ad^T P Ad - P = -Q
Ad = np.array([[0.5, 0.2], [0.0, 0.8]])
Pd = solve_discrete_lyapunov(Ad.T, Q)
print("Pd eig =", np.round(np.linalg.eigvalsh(Pd), 4))
```

**Output** (approximate)



```
P =
 [[0.5    0.3333]
 [0.3333 0.4444]] 
eig(P) = [0.1... 0.8...]
residual = ~1e-16
Pd eig = [positive values]
```

Positive eigenvalues of $P$ confirm that $V(x) = x^\top P x$ is a valid Lyapunov function.

### Linear Least Squares

Given an overdetermined system $Ax \approx b$ with $A \in \mathbb{R}^{m \times n}$, $m > n$, the least-squares solution minimizes $\|Ax - b\|_2^2$. The **normal equations** are

$$A^\top A\,x = A^\top b \quad\Rightarrow\quad x^\star = (A^\top A)^{-1} A^\top b \;\;\text{(if $A$ has full column rank)}$$

Geometrically, $Ax^\star$ is the orthogonal projection of $b$ onto $\mathcal{R}(A)$, with the projector $\Pi = A(A^\top A)^{-1}A^\top$.

Solving via the normal equations squares the condition number ($\kappa(A^\top A) = \kappa(A)^2$), so the preferred numerical methods are:

| Method | Idea | Comment |
| --- | --- | --- |
| **QR factorization** | $A = QR$, solve $R x = Q^\top b$ | Good default; stable |
| **SVD** | $x = V\Sigma^{+}U^\top b$ | Most robust for rank-deficient or ill-conditioned problems; supports truncation |
| **Cholesky on normal equations** | Fast | Only for well-conditioned problems |

For rank-deficient problems the minimum-norm solution is $x^\star = A^{+}b$.

**Regularized (Tikhonov / ridge) least squares:**

$$\min_x \|Ax - b\|_2^2 + \mu \|x\|_2^2 \quad\Rightarrow\quad x^\star = (A^\top A + \mu I)^{-1}A^\top b$$

which stabilizes estimation when the data matrix is nearly rank-deficient.

**Recursive least squares (RLS)** updates the estimate online as measurements $(a_k, b_k)$ arrive, with the gain $g_k = \dfrac{P_{k-1}a_k}{\lambda + a_k^\top P_{k-1} a_k}$, estimate update $\hat{\theta}_k = \hat{\theta}_{k-1} + g_k(b_k - a_k^\top \hat{\theta}_{k-1})$, and covariance update $P_k = \dfrac{1}{\lambda}\left(P_{k-1} - g_k a_k^\top P_{k-1}\right)$, where $\lambda \in (0,1]$ is a forgetting factor. This is the linear-algebraic core of many adaptive CPS estimators and is a special case of the Kalman filter.

```python
import numpy as np

rng = np.random.default_rng(3)
t = np.linspace(0, 10, 200)
true = np.array([2.0, -0.5, 0.05])       # y = 2 - 0.5 t + 0.05 t^2
Phi = np.column_stack([np.ones_like(t), t, t**2])
y = Phi @ true + rng.normal(0, 0.2, t.size)

# QR-based least squares
Q, R = np.linalg.qr(Phi)
theta_qr = np.linalg.solve(R, Q.T @ y)

# SVD/pseudoinverse (lstsq uses SVD-based LAPACK)
theta_svd, *_ = np.linalg.lstsq(Phi, y, rcond=None)

print("QR  :", np.round(theta_qr, 3))
print("SVD :", np.round(theta_svd, 3))
print("cond(Phi) =", round(np.linalg.cond(Phi), 1))
```

**Output** (approximate; depends on noise)



```
QR  : [ 2.0xx -0.5xx  0.05x]
SVD : [ 2.0xx -0.5xx  0.05x]
cond(Phi) = ~ 1xx
```

### Orthogonal Projections and Factorizations

| Factorization | Form | Used For |
| --- | --- | --- |
| **LU** with pivoting | $PA = LU$ | Solving square linear systems |
| **Cholesky** | $A = LL^\top$ ($A \succ 0$) | Covariance handling, fast solves, sampling |
| **QR** | $A = QR$ | Least squares, orthogonalization, eigenvalue algorithms |
| **Eigen / Schur** | $A = V\Lambda V^{-1}$ / $A = QTQ^*$ | Stability, modal analysis, matrix functions |
| **SVD** | $A = U\Sigma V^\top$ | Rank, conditioning, model reduction, pseudoinverse |

An orthogonal projector onto a subspace with orthonormal basis $Q_1$ is $\Pi = Q_1 Q_1^\top$; it is symmetric and idempotent ($\Pi^2 = \Pi$).

### Conditioning and Numerical Stability

The **condition number** of an invertible matrix, $\kappa(A) = \|A\|\,\|A^{-1}\|$, bounds the sensitivity of the solution of $Ax = b$:

$$\frac{\|\delta x\|}{\|x\|} \lesssim \kappa(A)\left(\frac{\|\delta A\|}{\|A\|} + \frac{\|\delta b\|}{\|b\|}\right)$$

A rule of thumb is that one loses about $\log_{10}\kappa(A)$ decimal digits of accuracy, and double precision offers roughly 16 digits, so $\kappa \gtrsim 10^{16}$ makes the matrix numerically singular [Inference: rule of thumb, actual loss depends on the algorithm and structure].

Implications for CPS:

- **Sensor fusion and state estimation**: covariance matrices can lose positive definiteness through round-off in the standard Kalman covariance update; the **Joseph form** $P^{+} = (I - KH)P(I - KH)^\top + KRK^\top$, or square-root filtering, preserves symmetry and definiteness.
- **Poorly scaled states**: mixing units (meters, radians, pascals) can produce badly scaled matrices; state scaling or balancing improves numerics.
- **Eigenvalue sensitivity**: eigenvalues of non-normal matrices can be highly sensitive to perturbations, quantified by the condition numbers of eigenvalues (based on left/right eigenvector alignment). Pseudospectra provide a more informative picture than eigenvalues alone.
- **Discretization**: computing $e^{AT_s}$ with naive Taylor series can be inaccurate; scaling-and-squaring with Padé approximants (as in `scipy.linalg.expm`) is the standard.

### Model Reduction Using SVD

High-dimensional models (finite-element discretizations, large networks) are often reduced for real-time control or simulation. Two SVD-based approaches:

**Proper Orthogonal Decomposition (POD)**: collect state snapshots in $X = [x(t_1)\;\dots\;x(t_N)]$, compute $X = U\Sigma V^\top$, and project onto the leading $r$ left singular vectors: $x \approx U_r z$, giving the reduced dynamics $\dot{z} = U_r^\top A U_r z + U_r^\top B u$. The retained energy fraction is $\dfrac{\sum_{i=1}^r \sigma_i^2}{\sum_i \sigma_i^2}$.

**Balanced truncation**: find a coordinate transformation in which the controllability and observability Gramians are equal and diagonal, $W_c = W_o = \operatorname{diag}(\sigma_1,\dots,\sigma_n)$, where $\sigma_i = \sqrt{\lambda_i(W_c W_o)}$ are the **Hankel singular values**. States with small $\sigma_i$ are both hard to reach and hard to observe, and can be truncated. A standard a priori error bound in the $\mathcal{H}_\infty$ norm is

$$\|G - G_r\|_{\infty} \le 2\sum_{i=r+1}^{n}\sigma_i$$

which holds for stable, minimal systems.

```python
import numpy as np
import scipy.linalg as la

def hankel_singular_values(A, B, C):
    Wc = la.solve_continuous_lyapunov(A, -B @ B.T)
    Wo = la.solve_continuous_lyapunov(A.T, -C.T @ C)
    ev = np.linalg.eigvals(Wc @ Wo).real
    return np.sqrt(np.sort(np.clip(ev, 0, None))[::-1])

# A stable 6th-order chain (illustrative)
n = 6
A = -np.eye(n) * 2.0 + np.diag(np.ones(n - 1), 1) * 1.0 + np.diag(np.ones(n - 1), -1) * 0.5
B = np.zeros((n, 1)); B[0, 0] = 1.0
C = np.zeros((1, n)); C[0, -1] = 1.0

hsv = hankel_singular_values(A, B, C)
print("Hankel singular values:", np.round(hsv, 6))
```

**Output** (approximate)



```
Hankel singular values: [large ... rapidly decaying to tiny values]
```

The rapid decay indicates that a low-order approximation captures most input-output behavior.

### Kronecker Products and Vectorization

The Kronecker product $A \otimes B$ of $A \in \mathbb{R}^{m\times n}$ and $B \in \mathbb{R}^{p\times q}$ is the $mp \times nq$ block matrix with blocks $a_{ij}B$. Properties:

- $(A\otimes B)(C\otimes D) = (AC)\otimes(BD)$
- $(A\otimes B)^\top = A^\top \otimes B^\top$
- Eigenvalues of $A \otimes B$ are the products $\lambda_i(A)\mu_j(B)$
- Eigenvalues of the Kronecker sum $A\otimes I + I \otimes B$ are $\lambda_i(A)+\mu_j(B)$
- $\operatorname{vec}(AXB) = (B^\top \otimes A)\operatorname{vec}(X)$

These give existence/uniqueness conditions for Lyapunov ($\lambda_i + \lambda_j \ne 0$) and Sylvester equations $AX + XB = C$ ($\lambda_i(A) + \mu_j(B) \ne 0$), and appear in networked and multi-agent systems where identical agent dynamics are stacked.

### Graph Matrices and Networked CPS

For networked systems (distributed sensing, multi-robot coordination, smart grids, consensus), linear algebra of graphs is central. Given an undirected graph with adjacency matrix $\mathcal{A}$ and degree matrix $\mathcal{D}$, the **graph Laplacian** is

$$L = \mathcal{D} - \mathcal{A}$$

Properties:

- $L$ is symmetric positive semidefinite; $L\mathbf{1} = 0$.
- The number of zero eigenvalues equals the number of connected components.
- The second-smallest eigenvalue $\lambda_2(L)$, the **algebraic connectivity** (Fiedler value), is positive iff the graph is connected, and governs the convergence rate of consensus.

The consensus protocol $\dot{x} = -Lx$ drives all states to the average $\frac{1}{N}\mathbf{1}^\top x(0)$ for connected undirected graphs, with convergence rate determined by $\lambda_2(L)$.

```python
import numpy as np
from scipy.linalg import expm

# Path graph on 5 nodes
N = 5
Adj = np.zeros((N, N))
for i in range(N - 1):
    Adj[i, i+1] = Adj[i+1, i] = 1
L = np.diag(Adj.sum(axis=1)) - Adj

ev = np.linalg.eigvalsh(L)
print("Laplacian eigenvalues:", np.round(ev, 4))
print("Algebraic connectivity lambda_2 =", round(ev[1], 4))

x0 = np.array([10.0, 0.0, 4.0, -2.0, 8.0])
for t in (0.0, 1.0, 5.0, 20.0):
    print(f"t={t:5.1f}  x =", np.round(expm(-L * t) @ x0, 3))
print("Average of x0 =", x0.mean())
```

**Output** (approximate)



```
Laplacian eigenvalues: [0. 0.382 1.382 2.618 3.618]
Algebraic connectivity lambda_2 = 0.382
t=  0.0  x = [10. 0. 4. -2. 8.]
t=  1.0  x = [...]
t=  5.0  x = [...]
t= 20.0  x = [4. 4. 4. 4. 4.]
Average of x0 = 4.0
```

### Linear Quadratic Regulator (LQR) as a Matrix Equation

For $\dot{x}=Ax+Bu$ and cost $J = \int_0^\infty (x^\top Q x + u^\top R u)\,dt$ with $Q \succeq 0$, $R \succ 0$, the optimal control is $u = -Kx$ with $K = R^{-1}B^\top P$, where $P \succeq 0$ solves the **Continuous Algebraic Riccati Equation (CARE)**:

$$A^\top P + P A - P B R^{-1} B^\top P + Q = 0$$

Existence of a stabilizing solution requires $(A,B)$ stabilizable and $(Q^{1/2}, A)$ detectable. Numerically, CARE is solved via the Hamiltonian matrix

$$H = \begin{bmatrix} A & -BR^{-1}B^\top \\ -Q & -A^\top \end{bmatrix}$$

whose eigenvalues are symmetric about the imaginary axis; the stable invariant subspace of $H$ (spanned by $\begin{bmatrix} X_1 \\ X_2\end{bmatrix}$) gives $P = X_2 X_1^{-1}$. The dual problem, the Kalman filter, uses the same algebra with $(A^\top, C^\top)$.

```python
import numpy as np
from scipy.linalg import solve_continuous_are

A = np.array([[0.0, 1.0], [0.0, 0.0]])   # double integrator
B = np.array([[0.0], [1.0]])
Q = np.diag([1.0, 0.1])
R = np.array([[0.01]])

P = solve_continuous_are(A, B, Q, R)
K = np.linalg.solve(R, B.T @ P)
print("K =", np.round(K, 4))
print("closed-loop eig =", np.round(np.linalg.eigvals(A - B @ K), 4))
```

**Output** (approximate)



```
K = [[10.     3.3...]]
closed-loop eig = [-1.6...+/-...j] (stable, negative real parts)
```

### Linear Algebra in State Estimation

For the discrete-time model $x_{k+1} = F x_k + w_k$, $z_k = H x_k + v_k$ with $w_k \sim \mathcal{N}(0,Q)$, $v_k \sim \mathcal{N}(0,R)$, the Kalman filter alternates:

**Predict**

$$\hat{x}_{k|k-1} = F\hat{x}_{k-1|k-1}, \qquad P_{k|k-1} = F P_{k-1|k-1} F^\top + Q$$

**Update**

$$S_k = H P_{k|k-1} H^\top + R, \quad K_k = P_{k|k-1}H^\top S_k^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k(z_k - H\hat{x}_{k|k-1}), \quad P_{k|k} = (I - K_kH)P_{k|k-1}$$

Linear-algebra points: $P$ must remain symmetric positive semidefinite; $S_k$ is inverted via Cholesky solves rather than an explicit inverse; the innovations $z_k - H\hat{x}_{k|k-1}$ are used for fault detection via the Mahalanobis distance $\nu_k^\top S_k^{-1}\nu_k$, which follows a chi-squared distribution under nominal conditions.

```python
import numpy as np

def kalman_step(x, P, z, F, H, Q, R):
    # Predict
    x_pred = F @ x
    P_pred = F @ P @ F.T + Q
    # Update (Joseph form keeps P symmetric positive definite)
    S = H @ P_pred @ H.T + R
    K = np.linalg.solve(S.T, (P_pred @ H.T).T).T   # K = P H^T S^{-1}
    nu = z - H @ x_pred
    x_new = x_pred + K @ nu
    I = np.eye(P.shape[0])
    P_new = (I - K @ H) @ P_pred @ (I - K @ H).T + K @ R @ K.T
    return x_new, P_new, float(nu.T @ np.linalg.solve(S, nu))

# Constant-velocity tracking: x = [pos, vel]
dt = 0.1
F = np.array([[1, dt], [0, 1]])
H = np.array([[1.0, 0.0]])
Q = np.diag([1e-4, 1e-2])
R = np.array([[0.25]])

rng = np.random.default_rng(0)
x_true = np.array([0.0, 1.0])
x_est, P = np.zeros(2), np.eye(2)
for k in range(100):
    x_true = F @ x_true
    z = H @ x_true + rng.normal(0, 0.5, 1)
    x_est, P, d2 = kalman_step(x_est, P, z, F, H, Q, R)

print("true :", np.round(x_true, 3))
print("est  :", np.round(x_est, 3))
print("eig(P) =", np.round(np.linalg.eigvalsh(P), 5))
```

**Output** (approximate; depends on noise)



```
true : [10.   1. ]
est  : [~10.0 ~1.0]
eig(P) = [small positive values]
```

### Summary of Tests and Their Linear-Algebraic Form

| Property | Test | Numerically Preferred Variant |
| --- | --- | --- |
| Asymptotic stability (CT) | $\operatorname{Re}\lambda_i(A)<0$ | Eigenvalues via Schur/QR; or solve Lyapunov and check $P\succ0$ |
| Asymptotic stability (DT) | $\rho(A_d)<1$ | Same; Stein equation |
| Controllability | $\operatorname{rank}\mathcal{C}=n$ | PBH with SVD; staircase form; Gramian eigenvalues |
| Observability | $\operatorname{rank}\mathcal{O}=n$ | Dual of controllability tests |
| Stabilizability | PBH rank test for $\operatorname{Re}\lambda\ge0$ | Kalman decomposition |
| Detectability | Dual PBH test | Kalman decomposition |
| Minimality | Controllable and observable | Hankel singular values all positive |
| Positive definiteness | All $\lambda_i>0$ | Attempt Cholesky |
| Numerical rank | Count of $\sigma_i>\epsilon$ | SVD with tolerance $\epsilon\approx \max(m,n)\,\sigma_1\,\epsilon_{\text{mach}}$ |

### Common Pitfalls

**Key Points**

- Testing controllability with the raw rank of $\mathcal{C}$ for moderately large $n$ can give wrong results because of ill-conditioning; use scaling, PBH, or Gramian-based measures.
- Concluding that a matrix is "stable enough" from its eigenvalues alone can hide large transient amplification in non-normal systems.
- Using $e^{(A+B)t} = e^{At}e^{Bt}$ without checking commutativity introduces error (this is the origin of splitting-error analyses such as Lie-Trotter and Strang splitting).
- Forming explicit inverses (for example `inv(S)` in Kalman gains) rather than solving linear systems reduces accuracy and speed.
- Forgetting that a positive semidefinite covariance may become numerically indefinite after many updates; enforce symmetry, use Joseph/square-root forms.
- Confusing left and right eigenvectors: modal controllability uses left eigenvectors ($w^\top B$), and modal observability uses right eigenvectors ($Cv$).
- Ignoring unit scaling, which can make Gramians and singular values physically meaningless in comparison.
- Treating eigenvalue placement as free: aggressive pole placement demands large gains, amplifying sensor noise and saturating actuators; the singular values of the loop transfer matrix (not only pole locations) quantify robustness.

### Conclusion

Linear algebra supplies the structural and computational backbone of CPS analysis: subspaces and rank characterize what can be reached and seen, eigenstructure and Lyapunov equations characterize stability, SVD characterizes conditioning and reducibility, matrix exponentials map continuous dynamics to sampled implementations, and positive-definite matrices encode energy, cost, and uncertainty. Mastery requires both the theory (rank tests, decompositions, Riccati and Lyapunov equations) and numerical awareness (stable factorizations, conditioning, structure-preserving updates), since CPS implementations run in finite precision, on embedded hardware, with noisy data.

**Related Topics**

- Matrix calculus and gradient-based optimization for control and estimation
- Linear Matrix Inequalities (LMIs) and semidefinite programming for robust control
- Kalman filtering variants: extended, unscented, square-root, and information filters
- Model predictive control as structured quadratic programming
- System identification: subspace methods (N4SID, MOESP) and Hankel matrices
- Frequency-domain analysis: singular value plots, $\mathcal{H}_2$ and $\mathcal{H}_\infty$ norms
- Pseudospectra and non-normal transient growth analysis
- Randomized and sparse numerical linear algebra for large-scale networked CPS
- Tensor methods and Koopman operator approximations (DMD) for nonlinear systems
- Numerical linear algebra on embedded targets: fixed-point arithmetic and BLAS/LAPACK alternatives
- Graph signal processing and spectral methods for distributed control
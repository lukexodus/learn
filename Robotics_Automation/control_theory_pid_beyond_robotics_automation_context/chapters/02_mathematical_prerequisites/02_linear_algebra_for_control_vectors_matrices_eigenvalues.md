## Linear Algebra for Control (Vectors, Matrices, Eigenvalues)


### Why Linear Algebra Underlies Control Theory

State-space representations, introduced under state variables and state-space thinking, express dynamical systems as $\dot{x} = Ax + Bu$, $y = Cx + Du$ — a formulation entirely built from vectors and matrices. Linear algebra provides the computational and structural tools (eigenvalues, matrix exponentials, rank, determinants) required to analyze stability, compute responses, and design controllers for these systems, particularly once systems grow beyond a single input/output into MIMO (multi-input, multi-output) form.

### Vectors and Vector Spaces

**Key Points**

A **vector** $x \in \mathbb{R}^n$ is an ordered collection of $n$ real numbers, geometrically an arrow in $n$-dimensional space and, in control, most commonly the **state vector** holding a system's state variables.

$$x = \begin{bmatrix} x_1 \\ x_2 \\ \vdots \\ x_n \end{bmatrix}$$

**Key vector operations**:

- **Addition**: $x + y$, component-wise
- **Scalar multiplication**: $ax$, scales magnitude, direction preserved (or reversed if $a<0$)
- **Dot (inner) product**: $x \cdot y = x^T y = \sum_i x_i y_i$, producing a scalar; used to compute quantities like the quadratic cost $x^T Q x$ central to LQR design
- **Norm (magnitude)**: $\|x\| = \sqrt{x^T x}$, the Euclidean length; used to quantify the "size" of a state deviation or error vector in performance metrics and stability proofs

**Linear independence**: A set of vectors $\{v_1, \ldots, v_k\}$ is linearly independent if no vector in the set can be written as a linear combination of the others. This concept underlies the definition of **controllability** and **observability**, where the rank of specific matrices built from $A$, $B$, or $A$, $C$ determines whether the full state space is "reachable" or "observable."

### Matrices

**Key Points**

A **matrix** $A \in \mathbb{R}^{n \times m}$ is a rectangular array of numbers, representing a linear transformation that maps vectors from one space to another: $y = Ax$ maps $x \in \mathbb{R}^m$ to $y \in \mathbb{R}^n$.

**Core matrix operations relevant to control**:

| Operation | Notation | Control-theory relevance |
| --- | --- | --- |
| Matrix multiplication | $AB$ | Combining transformations; series/cascade system combination |
| Transpose | $A^T$ | Used in observability duality, quadratic forms $x^TQx$ |
| Inverse | $A^{-1}$ | Solving $Ax=b$; exists only if $A$ is square and non-singular |
| Determinant | $\det(A)$ | Zero determinant signals singularity; roots of $\det(sI-A)=0$ give system poles |
| Rank | $\text{rank}(A)$ | Determines controllability/observability (full rank required) |
| Trace | $\text{tr}(A)$ | Sum of diagonal elements; equals sum of eigenvalues |

**Matrix inversion and solving linear systems**: Given $Ax = b$, if $A$ is square and invertible, $x = A^{-1}b$. This operation appears directly whenever a static system of equations must be solved — for instance, computing steady-state operating points, or solving for feedback gains in pole-placement design.

### Eigenvalues and Eigenvectors

**Key Points**

For a square matrix $A \in \mathbb{R}^{n \times n}$, a scalar $\lambda$ and nonzero vector $v$ are an **eigenvalue-eigenvector pair** if:

$$Av = \lambda v$$

Geometrically: $v$ is a special direction in which the linear transformation $A$ acts as pure scaling (by factor $\lambda$), with no rotation.

**Computing eigenvalues**: Eigenvalues are the roots of the **characteristic polynomial**:

$$\det(A - \lambda I) = 0$$

This is exactly the same characteristic equation derived from the differential-equation perspective when covering differential equations for dynamic systems — the eigenvalues of the state matrix $A$ are identical to the roots of the system's characteristic equation and to the poles of its transfer function. This triple equivalence (ODE roots = state matrix eigenvalues = transfer function poles) is one of the most important unifying facts in linear systems theory.

### Eigenvalues and System Stability

**Key Points**

For the LTI state-space system $\dot{x} = Ax$ (unforced), the state evolves as:

$$x(t) = e^{At}x(0)$$

Decomposing $A$ via its eigenvalues $\lambda_i$ (assuming $A$ is diagonalizable), the solution can be written as a sum of modes:

$$x(t) = \sum_{i=1}^{n} c_i \, e^{\lambda_i t} \, v_i$$

where $v_i$ are the eigenvectors and $c_i$ are constants determined by the initial condition $x(0)$. This directly parallels the modal decomposition referenced under superposition and linearity properties. The stability of each mode depends entirely on the real part of its corresponding eigenvalue:

| $\text{Re}(\lambda_i)$ | Mode behavior |
| --- | --- |
| $< 0$ | Decays to zero — stable mode |
| $= 0$ | Sustained (marginal) — neither grows nor decays |
| $> 0$ | Grows unbounded — unstable mode |

The overall system $\dot{x}=Ax$ is asymptotically stable if and only if **all** eigenvalues of $A$ have strictly negative real parts — this is the state-space equivalent of the "poles in the left-half s-plane" stability criterion.

### Visualizing Eigenvalue Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Eigenvalue Locations and Stability (svg_diagram)</text>
<line x1="60" y1="140" x2="660" y2="140" stroke="black" />
<line x1="360" y1="50" x2="360" y2="230" stroke="black" />
<rect x="60" y="50" width="300" height="180" fill="#ddd" opacity="0.4" />
<text x="210" y="220" font-size="11" text-anchor="middle">Stable region (Re(λ) &lt; 0)</text>
<text x="510" y="220" font-size="11" text-anchor="middle">Unstable region (Re(λ) &gt; 0)</text>
<text x="665" y="145" font-size="11">Re</text>
<text x="365" y="55" font-size="11">Im</text>
<circle cx="180" cy="140" r="5" fill="black" />
<text x="180" y="160" font-size="9" text-anchor="middle">λ1 (real, stable)</text>
<circle cx="260" cy="90" r="5" fill="black" />
<circle cx="260" cy="190" r="5" fill="black" />
<line x1="260" y1="90" x2="260" y2="190" stroke="black" stroke-dasharray="2,2" />
<text x="260" y="205" font-size="9" text-anchor="middle">complex pair (stable)</text>
<circle cx="480" cy="140" r="5" fill="red" />
<text x="480" y="160" font-size="9" text-anchor="middle" fill="red">λ2 (real, unstable)</text>
<circle cx="420" cy="90" r="5" fill="red" />
<circle cx="420" cy="190" r="5" fill="red" />
<line x1="420" y1="90" x2="420" y2="190" stroke="red" stroke-dasharray="2,2" />
<text x="420" y="205" font-size="9" text-anchor="middle" fill="red">complex pair (unstable)</text>
</svg>

### Worked Example: Eigenvalues of the Mass-Spring-Damper State Matrix

**Example**

Recall the state matrix from the mass-spring-damper system (covered under state variables and state-space thinking):

$$A = \begin{bmatrix} 0 & 1 \\ -k/m & -b/m \end{bmatrix}$$

Compute eigenvalues via $\det(A - \lambda I) = 0$:

$$\det\begin{bmatrix} -\lambda & 1 \\ -k/m & -b/m - \lambda \end{bmatrix} = \lambda\left(\lambda + \frac{b}{m}\right) + \frac{k}{m} = \lambda^2 + \frac{b}{m}\lambda + \frac{k}{m} = 0$$

Multiplying through by $m$: $m\lambda^2 + b\lambda + k = 0$ — identical to the characteristic equation derived directly from the differential equation, confirming the eigenvalue/characteristic-root equivalence stated above.

### The Matrix Exponential

**Key Points**

The **matrix exponential** $e^{At}$ generalizes the scalar exponential to matrices via its Taylor series:

$$e^{At} = I + At + \frac{(At)^2}{2!} + \frac{(At)^3}{3!} + \cdots = \sum_{k=0}^{\infty} \frac{(At)^k}{k!}$$

It serves as the **state transition matrix** for time-invariant systems, satisfying $x(t) = e^{At}x(0)$ for the unforced system, and appears directly in the discretization formulas (e.g., zero-order hold, $A_d = e^{AT_s}$) covered under continuous-time vs. discrete-time systems.

### Matrix Rank and Structural Properties

**Key Points**

- **Controllability matrix**: $\mathcal{C} = [B \ \ AB \ \ A^2B \ \cdots \ A^{n-1}B]$. The system is controllable if and only if $\text{rank}(\mathcal{C}) = n$ (full rank) — meaning every state can be driven to any desired value using the available inputs.
- **Observability matrix**: $\mathcal{O} = [C; \ CA; \ CA^2; \ \cdots; \ CA^{n-1}]$ (stacked rows). The system is observable if and only if $\text{rank}(\mathcal{O}) = n$ — meaning the full state can be reconstructed from output measurements.

Both of these structural properties, essential for designing state feedback controllers and observers/Kalman filters, are defined and computed purely through matrix rank — a direct application of linear algebra to control-theoretic questions.

### Positive Definiteness and Quadratic Forms

**Key Points**

A symmetric matrix $Q$ is **positive definite** if $x^TQx > 0$ for all nonzero $x$. This concept is central to **Lyapunov stability theory** (a candidate Lyapunov function $V(x) = x^TPx$ must be positive definite) and to **LQR optimal control** (the cost function $J = \int (x^TQx + u^TRu)\,dt$ requires $Q$ and $R$ to be positive (semi-)definite for a well-posed optimization problem).

### Relevance to PID and Beyond

While a single-loop scalar PID controller can be designed and tuned using only classical transfer-function algebra, essentially every technique that extends beyond basic PID — state feedback and pole placement, the Linear Quadratic Regulator, Kalman filtering, and Model Predictive Control — is expressed and computed entirely in the language of vectors, matrices, and eigenvalues introduced here. Eigenvalue analysis of the closed-loop state matrix $A - BK$ (under state feedback $u = -Kx$) is the direct generalization of classical pole-placement design to the MIMO, state-space setting.

**Related Topics**

- Matrix exponential and state transition matrices
- Controllability and observability (Kalman rank conditions)
- Eigenvalue-based pole placement and state feedback design
- Positive definite matrices and Lyapunov functions
- Linear Quadratic Regulator (LQR) cost functions
- Diagonalization and modal decomposition
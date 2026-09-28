## Linear Quadratic Regulator (LQR)


### Definition and Core Concept

The Linear Quadratic Regulator (LQR) is an optimal state-feedback control design technique that computes the gain matrix $K$ minimizing a quadratic performance index (introduced in performance indices and cost functionals) for a linear time-invariant plant, producing the control law $u=-Kx$ that optimally balances state-deviation penalty against control-effort penalty according to the chosen weighting matrices. Unlike pole placement via state feedback (a related, direct-specification technique where the designer chooses closed-loop pole locations explicitly), LQR instead asks the designer to specify a cost functional — via the weighting matrices $Q$ and $R$ — and computes the gain $K$ that is mathematically optimal with respect to that cost, with the resulting closed-loop pole locations emerging as a consequence of the optimization rather than being chosen directly.

For the plant $\dot{x}=Ax+Bu$ and the infinite-horizon quadratic cost:

$$J = \int_0^\infty \big(x^TQx+u^TRu\big)\,dt$$

(with $Q\succeq0$ symmetric positive semi-definite, $R\succ0$ symmetric positive definite), the LQR problem is to find $u(t)$ minimizing $J$ subject to the plant dynamics. The solution is the linear state-feedback law:

$$u(t) = -Kx(t), \quad K = R^{-1}B^TP$$

where $P$ is the unique symmetric positive semi-definite solution to the **algebraic Riccati equation (ARE)**.

### Key Points

- The gain $K$ is derived from the solution $P$ of the algebraic Riccati equation:

$$A^TP+PA-PBR^{-1}B^TP+Q = 0$$

This is a nonlinear matrix equation in $P$; for the infinite-horizon LQR problem, it admits a unique symmetric positive semi-definite solution (among potentially multiple solutions of the equation) under standard assumptions, and this specific solution is the one that yields a **stabilizing** feedback gain.

- **Existence and uniqueness conditions**: a unique stabilizing solution $P\succeq0$ to the ARE exists provided $(A,B)$ is **stabilizable** (a weaker condition than full controllability, sufficient here since the optimization only needs to be able to stabilize, not arbitrarily place, unstable modes) and $(A,Q^{1/2})$ (or more generally, a matrix square-root/factorization of $Q$) is **detectable** — this detectability condition ensures that any state combinations penalized by $Q$ that are not directly observable through this factorization are nonetheless naturally stable, so the optimal cost remains well-defined and finite.
- The LQR solution is guaranteed to produce a **stable** closed-loop system ($A-BK$ has all eigenvalues in the open left-half-plane) under the stabilizability/detectability conditions above — this built-in stability guarantee is a significant practical advantage over direct pole placement, where an engineer manually choosing pole locations could inadvertently select a poor or even unstable design if the choices are not carefully validated; LQR's optimization structure inherently prevents this.
- LQR exhibits well-known **guaranteed robustness margins** for the specific case of full-state feedback (not preserved automatically when combined with an observer, per the LQG-versus-LQR robustness distinction, a related caveat): the classical result establishes at least $60°$ of phase margin and infinite gain margin (specifically, gain increases are tolerated without bound, and gain reductions are tolerated down to $50\%$, i.e., $-6\ \text{dB}$) at the plant input, for single-input systems with the specific quadratic cost structure above. [Inference: this classical guaranteed-margin result is specific to full-state feedback LQR with this particular cost structure; when state estimates from an observer are used instead of the true state (as in LQG), these guaranteed margins are not automatically preserved and can be arbitrarily degraded — a well-documented limitation addressed by loop transfer recovery (LTR) techniques, a related but more advanced topic.]

### Solving the Algebraic Riccati Equation

The ARE is a matrix quadratic equation with no simple closed-form solution in general (except for very low-order or specially structured systems); standard practical approaches include:

**Eigenvector/eigenspace method (Hamiltonian matrix approach)**: constructing the $2n\times2n$ Hamiltonian matrix

$$H = \begin{bmatrix}A & -BR^{-1}B^T\\-Q&-A^T\end{bmatrix}$$

whose eigenvalues occur in symmetric pairs $\{\lambda_i,-\lambda_i\}$ about the imaginary axis (a structural property of Hamiltonian matrices); the stable eigenvalues (those with negative real part) and their corresponding eigenvectors are used to construct $P$ via a specific linear-algebraic relationship between the eigenvector subspace and the graph of $P$. [Inference: the precise algebraic steps connecting the stable eigenspace of $H$ to the matrix $P$ involve partitioning the eigenvector matrix into blocks and solving a linear system, a well-established but detailed numerical-linear-algebra procedure beyond a brief summary.]

**Iterative numerical methods**: since the ARE does not generally admit closed-form solutions, standard control-design software implements robust numerical algorithms (typically variants of the Schur-based method operating on the Hamiltonian matrix above, which is more numerically stable than direct eigenvector computation) as a built-in function taking $(A,B,Q,R)$ and returning $P$ and $K$ directly — in nearly all practical engineering contexts, the ARE is solved computationally rather than by hand.

### LQR Design Loop (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">LQR Design Procedure (svg_diagram)</text>

<rect x="40" y="70" width="180" height="60" fill="#e6f0ff" stroke="black" />
<text x="130" y="95" text-anchor="middle">Plant (A, B)</text>
<text x="130" y="113" text-anchor="middle">Stabilizable?</text>
<rect x="40" y="180" width="180" height="60" fill="#fff2cc" stroke="black" />
<text x="130" y="205" text-anchor="middle">Choose Q, R</text>
<text x="130" y="223" text-anchor="middle">(Bryson's rule / iteration)</text>
<rect x="320" y="125" width="200" height="60" fill="#ffe6e6" stroke="black" />
<text x="420" y="150" text-anchor="middle">Solve Algebraic</text>
<text x="420" y="168" text-anchor="middle">Riccati Equation for P</text>
<line x1="220" y1="100" x2="320" y2="145" stroke="black" marker-end="url(#arrow9)" />
<line x1="220" y1="210" x2="320" y2="165" stroke="black" marker-end="url(#arrow9)" />
<rect x="580" y="125" width="180" height="60" fill="#e6ffe6" stroke="black" />
<text x="670" y="150" text-anchor="middle">K = R^-1 B^T P</text>
<line x1="520" y1="155" x2="580" y2="155" stroke="black" marker-end="url(#arrow9)" />
<rect x="320" y="250" width="200" height="60" fill="#f4f4f4" stroke="black" />
<text x="420" y="275" text-anchor="middle">Simulate closed-loop</text>
<text x="420" y="293" text-anchor="middle">response, inspect</text>
<line x1="670" y1="185" x2="670" y2="280" stroke="black" />
<line x1="670" y1="280" x2="520" y2="280" stroke="black" marker-end="url(#arrow9)" />
<line x1="320" y1="280" x2="130" y2="240" stroke="black" stroke-dasharray="4,3" marker-end="url(#arrow9)" />
<text x="200" y="330" font-size="12">iterate Q, R if unsatisfactory</text>
</svg>

### Worked Example: LQR Design for a Second-Order System

Using the familiar plant:

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad B=\begin{bmatrix}0\\1\end{bmatrix}$$

**Choose weights** (illustrative, simple diagonal choice): $Q=\begin{bmatrix}10&0\\0&1\end{bmatrix}$, $R=1$.

**Set up the ARE** with $P=\begin{bmatrix}p_{11}&p_{12}\\p_{12}&p_{22}\end{bmatrix}$ (symmetric):

$$A^TP+PA-PBR^{-1}B^TP+Q=0$$

Since $R^{-1}=1$ and $B=\begin{bmatrix}0\\1\end{bmatrix}$, $BR^{-1}B^T=\begin{bmatrix}0&0\\0&1\end{bmatrix}$, so $PBR^{-1}B^TP = \begin{bmatrix}p_{12}^2&p_{12}p_{22}\\p_{12}p_{22}&p_{22}^2\end{bmatrix}$.

Computing $A^TP = \begin{bmatrix}0&-2\\1&-3\end{bmatrix}\begin{bmatrix}p_{11}&p_{12}\\p_{12}&p_{22}\end{bmatrix} = \begin{bmatrix}-2p_{12}&-2p_{22}\\p_{11}-3p_{12}&p_{12}-3p_{22}\end{bmatrix}$ and $PA = (A^TP)^T = \begin{bmatrix}-2p_{12}&p_{11}-3p_{12}\\-2p_{22}&p_{12}-3p_{22}\end{bmatrix}$.

Summing $A^TP+PA$ and assembling the three independent scalar ARE equations (from the (1,1), (1,2), (2,2) entries, using symmetry):

$$(1,1):\ -4p_{12}-p_{12}^2+10=0$$



$$(1,2):\ p_{11}-3p_{12}-2p_{22}-p_{12}p_{22}=0$$



$$(2,2):\ 2p_{12}-6p_{22}-p_{22}^2+1=0$$

**Solving the (1,1) equation** (a standalone scalar quadratic in $p_{12}$):

$$p_{12}^2+4p_{12}-10=0 \implies p_{12} = \dfrac{-4+\sqrt{16+40}}{2} = \dfrac{-4+7.483}{2} \approx 1.742$$

(taking the positive root, required for $P\succeq0$).

**Solving the (2,2) equation** using $p_{12}\approx1.742$:

$$p_{22}^2+6p_{22}-2(1.742)-1=0 \implies p_{22}^2+6p_{22}-4.483=0$$



$$p_{22} = \dfrac{-6+\sqrt{36+17.93}}{2} = \dfrac{-6+7.348}{2} \approx 0.674$$

**Solving the (1,2) equation** for $p_{11}$:

$$p_{11} = 3p_{12}+2p_{22}+p_{12}p_{22} = 3(1.742)+2(0.674)+(1.742)(0.674) \approx 5.226+1.348+1.174 \approx 7.748$$

**Compute the gain**: $K=R^{-1}B^TP = \begin{bmatrix}0&1\end{bmatrix}\begin{bmatrix}7.748&1.742\\1.742&0.674\end{bmatrix} = \begin{bmatrix}1.742&0.674\end{bmatrix}$

$$K \approx \begin{bmatrix}1.742 & 0.674\end{bmatrix}$$

This gain is notably smaller (less aggressive) than the $K=\begin{bmatrix}18&6\end{bmatrix}$ obtained via direct pole placement in the earlier Ackermann's-formula worked example, since the $Q,R$ weighting chosen here reflects a much less aggressive state-penalty-to-control-effort ratio than the pole locations $(-4,-5)$ chosen directly in that example — this contrast illustrates that LQR's resulting closed-loop poles are a *consequence* of the chosen cost weights rather than a direct design input, and different weight choices would yield correspondingly different (potentially faster or slower) closed-loop pole locations. [Inference: the precise resulting closed-loop pole locations for this $K$ would require computing the eigenvalues of $A-BK$ explicitly, which is a direct follow-on calculation not carried out numerically in this summary but procedurally identical to the verification step in the earlier pole-placement worked examples.]

### LQR vs. Direct Pole Placement

| Aspect | LQR | Direct Pole Placement (Ackermann's Formula) |
| --- | --- | --- |
| Design input | Weighting matrices $Q$, $R$ | Explicit desired closed-loop pole locations |
| Resulting poles | Emerge from optimization; not directly specified | Exactly the poles chosen by the designer |
| Stability guarantee | Automatic (given stabilizability/detectability) | Not automatic — poor pole choices can produce undesirable or, if made carelessly, even destabilizing behavior for the intended model (though the closed-loop is always as designed for the nominal model) |
| Robustness | Guaranteed margins (60° phase, -6dB/infinite gain) for full-state feedback | No inherent robustness guarantee; depends entirely on the chosen pole locations |
| MIMO applicability | Directly applicable, with well-defined unique optimal solution for given weights | Non-unique gain for MIMO; requires additional criteria to resolve |
| Tuning process | Iterative adjustment of $Q$, $R$ until time-domain response is satisfactory | Direct specification, but requires translating time-domain specs into specific pole locations |

### Related Topics

- Performance indices and cost functionals (the quadratic cost underlying LQR)
- Algebraic Riccati equation solution methods (Hamiltonian matrix / Schur-based methods)
- Pole placement via state feedback and Ackermann's formula (the direct-specification alternative)
- Controllability, observability, stabilizability, and detectability (existence conditions for the ARE solution)
- Linear Quadratic Gaussian (LQG) control and the loss of guaranteed robustness margins with observer-based feedback
- Integral action in state-space controllers, combined with LQR for zero steady-state error
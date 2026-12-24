## Ackermann's Formula


### Definition and Core Concept

Ackermann's formula is a closed-form matrix expression for computing the state-feedback gain vector $K$ that places the closed-loop poles of a single-input LTI system at arbitrary, pre-specified locations, without requiring an explicit intermediate transformation of the system into controllable canonical form. It provides a direct, algorithmic path from a state-space model $(A,B)$ and a desired characteristic polynomial to the unique gain vector $K$ satisfying the pole-placement objective, and is the standard computational tool underlying pole placement via state feedback (covered as a separate, related topic focused on the broader design methodology).

The formula is:

$$K = \begin{bmatrix}0 & 0 & \cdots & 0 & 1\end{bmatrix}\mathcal{C}^{-1}\,\alpha_d(A)$$

where $\mathcal{C} = \begin{bmatrix}B & AB & A^2B & \cdots & A^{n-1}B\end{bmatrix}$ is the controllability matrix, and $\alpha_d(A)$ is the desired closed-loop characteristic polynomial $\alpha_d(s) = s^n+\alpha_{n-1}s^{n-1}+\cdots+\alpha_1s+\alpha_0$ evaluated as a matrix polynomial with $A$ substituted for $s$ (and the constant term scaled by the identity matrix $I$).

### Key Points

- Ackermann's formula applies strictly to **single-input** systems ($B$ is a column vector, $m=1$); for multi-input systems, the formula does not directly generalize in closed form because the gain matrix $K$ is non-unique for a given desired pole set, and alternative MIMO pole-placement algorithms (which resolve the additional design freedom via other criteria) are required instead.
- The formula requires $\mathcal{C}^{-1}$ to exist, which holds if and only if $(A,B)$ is **controllable** — this is precisely the same necessary-and-sufficient condition established in the general pole-placement-via-state-feedback theory, and Ackermann's formula makes this requirement explicit and computationally unavoidable: an uncontrollable system produces a singular $\mathcal{C}$, and the formula simply cannot be evaluated.
- The result of Ackermann's formula is mathematically identical (not merely similar) to the gain obtained via the manual controllable-canonical-form transformation method: both compute the unique $K$ (for SISO systems) that achieves the desired closed-loop characteristic polynomial — Ackermann's formula is best understood as a closed-form shortcut that bypasses the need to explicitly construct the similarity transformation to canonical form, rather than a fundamentally different design principle.
- The **Cayley-Hamilton theorem** — which states that every square matrix satisfies its own characteristic equation, $p_A(A) = 0$ where $p_A(s)$ is $A$'s characteristic polynomial — underlies why $\alpha_d(A)$ is a meaningful and well-defined quantity to construct here; the formula's derivation relies on properties of matrix polynomials evaluated at $A$ that stem directly from this theorem.

### Derivation Outline

The formula can be derived by first solving the pole-placement problem in **controllable canonical form**, where (as shown in the pole-placement-via-state-feedback content) the gains follow directly from coefficient matching: $k_i=\alpha_i-a_i$. Transforming this result back to the original (non-canonical) coordinate system via the similarity transformation $T$ that relates the original $(A,B)$ to its controllable canonical form $(\bar{A},\bar{B})$, and algebraically simplifying the resulting expression for $K=\bar{K}T^{-1}$, yields the compact closed form above — the derivation is an algebraic consequence of combining canonical-form coefficient matching with the controllability-matrix-based transformation, rather than an independent result. [Inference: the full algebraic derivation involves several intermediate matrix identities (relating $T$, $\mathcal{C}$, and the canonical-form controllability matrix) that are more involved than can be fully reproduced without more space; the summary above describes the derivation's logical structure and starting/ending points rather than every algebraic step.]

### Step-by-Step Application Procedure

**Step 1 — Verify controllability.** Construct $\mathcal{C}=[B\ AB\ \cdots\ A^{n-1}B]$ and confirm $\det(\mathcal{C}) \ne 0$ (equivalently, full rank). If singular, Ackermann's formula cannot be applied — arbitrary pole placement is not achievable for this $(A,B)$ pair.

**Step 2 — Determine the desired characteristic polynomial** $\alpha_d(s)$ from the desired closed-loop pole locations (typically derived from time-domain specifications: damping ratio, natural frequency, settling time, as in classical pole placement).

**Step 3 — Compute the matrix polynomial $\alpha_d(A)$** by substituting $A$ for $s$ in $\alpha_d(s)$, computing the required matrix powers $A^2, A^3, \ldots, A^n$ and summing with the appropriate coefficients, including $\alpha_0 I$ for the constant term.

**Step 4 — Invert the controllability matrix** $\mathcal{C}^{-1}$.

**Step 5 — Assemble the result.** Multiply the row vector $\begin{bmatrix}0&\cdots&0&1\end{bmatrix}$ (a $1\times n$ selector picking out the last row) by $\mathcal{C}^{-1}$, then by $\alpha_d(A)$, to obtain $K$ as a $1\times n$ row vector.

### Ackermann's Formula Computation Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Ackermann's Formula: Computation Flow (svg_diagram)</text>

<rect x="40" y="70" width="160" height="60" fill="#e6f0ff" stroke="black" />
<text x="120" y="95" text-anchor="middle">A, B</text>
<text x="120" y="113" text-anchor="middle">(state-space model)</text>
<rect x="40" y="180" width="160" height="60" fill="#e6f0ff" stroke="black" />
<text x="120" y="200" text-anchor="middle">Desired poles</text>
<text x="120" y="218" text-anchor="middle">alpha_d(s)</text>
<rect x="260" y="70" width="180" height="60" fill="#fff2cc" stroke="black" />
<text x="350" y="95" text-anchor="middle">Controllability matrix</text>
<text x="350" y="113" text-anchor="middle">C = [B AB ... A^(n-1)B]</text>
<line x1="200" y1="100" x2="260" y2="100" stroke="black" marker-end="url(#arrow5)" />
<rect x="260" y="180" width="180" height="60" fill="#fff2cc" stroke="black" />
<text x="350" y="200" text-anchor="middle">Matrix polynomial</text>
<text x="350" y="218" text-anchor="middle">alpha_d(A)</text>
<line x1="200" y1="210" x2="260" y2="210" stroke="black" marker-end="url(#arrow5)" />
<line x1="120" y1="130" x2="120" y2="160" stroke="black" />
<line x1="120" y1="160" x2="350" y2="160" stroke="black" />
<line x1="350" y1="160" x2="350" y2="180" stroke="black" marker-end="url(#arrow5)" />
<rect x="500" y="70" width="160" height="60" fill="#ffe6e6" stroke="black" />
<text x="580" y="95" text-anchor="middle">Invert: C^-1</text>
<line x1="440" y1="100" x2="500" y2="100" stroke="black" marker-end="url(#arrow5)" />
<rect x="720" y="130" width="160" height="60" fill="#e6ffe6" stroke="black" />
<text x="800" y="150" text-anchor="middle">K = [0...0 1]</text>
<text x="800" y="168" text-anchor="middle">x C^-1 x alpha_d(A)</text>
<line x1="660" y1="100" x2="800" y2="100" stroke="black" />
<line x1="800" y1="100" x2="800" y2="130" stroke="black" marker-end="url(#arrow5)" />
<line x1="440" y1="210" x2="800" y2="210" stroke="black" />
<line x1="800" y1="210" x2="800" y2="190" stroke="black" marker-end="url(#arrow5)" />
</svg>

### Worked Example: Third-Order System

Given:

$$A = \begin{bmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ -6 & -11 & -6 \end{bmatrix}, \quad B = \begin{bmatrix}0\\0\\1\end{bmatrix}$$

(this is already in controllable canonical form, corresponding to open-loop poles at $s=-1,-2,-3$, matching the transfer function example used in the state-space canonical forms content).

**Desired closed-loop poles**: $s=-4,-4,-6$ (faster response with a repeated pole for critical-damping-like behavior at the dominant pair).

**Step 1 — Desired polynomial.**

$$\alpha_d(s) = (s+4)^2(s+6) = (s^2+8s+16)(s+6) = s^3+14s^2+64s+96$$

So $\alpha_0=96$, $\alpha_1=64$, $\alpha_2=14$.

**Step 2 — Since the system is already in controllable canonical form**, the direct coefficient-matching shortcut applies (a special case where Ackermann's formula and canonical-form matching coincide most transparently): with $a_0=6,a_1=11,a_2=6$ (the original characteristic polynomial coefficients, visible directly in the bottom row of $A$):

$$k_0 = \alpha_0-a_0 = 96-6=90$$



$$k_1 = \alpha_1-a_1 = 64-11=53$$



$$k_2 = \alpha_2-a_2 = 14-6=8$$



$$K = \begin{bmatrix}90 & 53 & 8\end{bmatrix}$$

**Verification via Ackermann's formula directly** (illustrating the general procedure even though this example permits the shortcut): computing $\mathcal{C}=[B\ AB\ A^2B]$ for this canonical-form $A,B$ yields $\mathcal{C}=\begin{bmatrix}0&0&1\\0&1&-6\\1&-6&25\end{bmatrix}$ [Inference: this specific matrix is the result of carrying out $AB$ and $A^2B$ for the given canonical-form matrices; the general pattern for controllable canonical form controllability matrices is a specific structured (anti-triangular-like) form but is stated here as the computed result rather than re-derived symbolically]. Applying the full formula $K=\begin{bmatrix}0&0&1\end{bmatrix}\mathcal{C}^{-1}\alpha_d(A)$ would reproduce the identical $K=\begin{bmatrix}90&53&8\end{bmatrix}$ obtained above via the coefficient-matching shortcut, confirming the equivalence of the two methods for a system already in controllable canonical form.

### Numerical and Implementation Considerations

- **Ill-conditioning for widely separated poles**: if the desired closed-loop poles are placed very far from the open-loop poles, or if $n$ is large, the controllability matrix $\mathcal{C}$ can become poorly conditioned (near-singular in a numerical sense even though formally invertible), leading to large numerical errors in $K$ when computed via direct matrix inversion — this is a well-documented practical limitation of Ackermann's formula for higher-order systems, and is a primary reason more numerically robust pole-placement algorithms (which avoid explicit computation of high powers of $A$ and direct matrix inversion) are used in professional control-design software for systems beyond low order. [Inference: the specific system order or condition-number threshold at which this numerical concern becomes significant depends on the specific numerical precision and algorithm implementation used, not a fixed universal cutoff.]
- **Software implementation**: most control-systems software provides Ackermann's formula (or an equivalent, more numerically robust pole-placement routine) as a single built-in function taking $(A,B,\text{desired poles})$ and returning $K$ directly, since the matrix algebra, while conceptually straightforward, is tedious and error-prone to perform by hand for systems beyond second or third order.
- **Sensitivity to pole selection**: because the formula produces the unique gain satisfying an exact pole placement, poorly chosen desired pole locations (e.g., placing poles at nearly-repeated or numerically close locations, or disregarding the resulting control-effort magnitude) do not trigger any built-in warning from the formula itself — engineering judgment about reasonable pole locations (per the response-speed/control-effort trade-offs discussed in the broader pole-placement topic) must be applied before invoking the formula, not derived from it.

### Ackermann's Formula vs. Canonical-Form Coefficient Matching

| Aspect | Ackermann's Formula | Canonical-Form Coefficient Matching |
| --- | --- | --- |
| Requires explicit transformation to canonical form | No | Yes (unless already in that form) |
| Applicable input structure | SISO only | SISO only (as presented; canonical forms generalize differently for MIMO) |
| Computational steps | Matrix powers, one matrix inversion, one multiplication chain | Similarity transformation computation, then simple coefficient subtraction |
| Numerical robustness for high order | Can degrade due to matrix powers and inversion | Also subject to transformation-matrix conditioning, comparable practical limitations |
| Result | Identical unique $K$ | Identical unique $K$ |

### Related Topics

- Pole placement via state feedback (the broader design methodology this formula implements)
- Controllability and observability (the necessary-and-sufficient condition for the formula's applicability)
- State-space representation and canonical forms (controllable canonical form basis)
- Cayley-Hamilton theorem and matrix polynomial evaluation
- MIMO pole-placement algorithms (generalization beyond Ackermann's SISO-only formula)
- Linear Quadratic Regulator (LQR) as a numerically robust, optimization-based alternative
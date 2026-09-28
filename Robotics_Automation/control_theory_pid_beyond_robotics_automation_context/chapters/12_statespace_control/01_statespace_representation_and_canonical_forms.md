## State-Space Representation and Canonical Forms


### Definition and Core Concept

State-space representation is a time-domain mathematical model of a dynamic system expressed as a set of first-order differential (or difference, for discrete-time) equations relating an internal **state vector** to system inputs and outputs, rather than the single higher-order differential equation or transfer function used in classical control. For a continuous-time linear time-invariant (LTI) system, the standard state-space form is:

$$\dot{x}(t) = Ax(t) + Bu(t)$$



$$y(t) = Cx(t) + Du(t)$$

where $x(t) \in \mathbb{R}^n$ is the state vector, $u(t) \in \mathbb{R}^m$ is the input vector, $y(t) \in \mathbb{R}^p$ is the output vector, $A$ ($n\times n$) is the state (system) matrix, $B$ ($n\times m$) is the input matrix, $C$ ($p\times n$) is the output matrix, and $D$ ($p\times m$) is the feedthrough (direct transmission) matrix. This formulation naturally extends to multi-input, multi-output (MIMO) systems, unlike the classical transfer-function approach, which is intrinsically single-input/single-output (SISO) per transfer function.

### Key Points

- The state vector $x(t)$ represents the minimum set of internal variables whose values at time $t_0$, together with the input for $t \ge t_0$, fully determine the system's future behavior — the state captures all "memory" of the system's past.
- A given transfer function $G(s)$ does not correspond to a unique state-space realization: infinitely many $(A,B,C,D)$ quadruples produce the same input-output transfer function, related to one another by similarity transformations $\bar{x} = Tx$ for any invertible matrix $T$, which yields $\bar{A}=T^{-1}AT$, $\bar{B}=T^{-1}B$, $\bar{C}=CT$, $\bar{D}=D$ — this non-uniqueness is precisely what motivates the use of standardized **canonical forms**, which impose a specific, structured, and easily-derivable choice of $T$.
- The relationship between a transfer function $G(s) = C(sI-A)^{-1}B+D$ and its state-space realization is one-directional in general: any $(A,B,C,D)$ produces a unique $G(s)$, but going from $G(s)$ back to a *minimal* (lowest possible order) state-space realization requires the system to be both controllable and observable — a non-minimal realization can always be found trivially, but canonical forms specifically provide minimal realizations when derived directly from a proper, coprime-factored transfer function.
- The order of the state-space model $n$ (the dimension of $x$) corresponds to the number of independent energy-storage elements or, equivalently for a transfer function derived model, the degree of the characteristic polynomial (denominator) of $G(s)$ — assuming pole-zero cancellations have been eliminated first.

### Controllable Canonical Form

Also called the phase-variable form or controller canonical form, this form is derived directly from the coefficients of a transfer function $G(s) = \dfrac{b_{n-1}s^{n-1}+\cdots+b_1s+b_0}{s^n+a_{n-1}s^{n-1}+\cdots+a_1s+a_0}$ (proper, denominator monic) by direct coefficient placement:

$$A = \begin{bmatrix} 0 & 1 & 0 & \cdots & 0 \\ 0 & 0 & 1 & \cdots & 0 \\ \vdots & & & \ddots & \vdots \\ 0 & 0 & 0 & \cdots & 1 \\ -a_0 & -a_1 & -a_2 & \cdots & -a_{n-1} \end{bmatrix}, \quad B = \begin{bmatrix} 0\\0\\\vdots\\0\\1 \end{bmatrix}$$



$$C = \begin{bmatrix} b_0 & b_1 & \cdots & b_{n-1} \end{bmatrix}, \quad D = 0 \ (\text{for strictly proper } G(s))$$

This form is guaranteed **controllable by construction** regardless of the specific coefficient values, which makes it the natural starting point for state-feedback pole-placement design (a topic covered separately), since the controllability requirement is automatically satisfied.

### Observable Canonical Form

The dual (transpose-related) structure to controllable canonical form, guaranteed **observable by construction**:

$$A = \begin{bmatrix} 0 & 0 & \cdots & 0 & -a_0 \\ 1 & 0 & \cdots & 0 & -a_1 \\ 0 & 1 & \cdots & 0 & -a_2 \\ \vdots & & \ddots & & \vdots \\ 0 & 0 & \cdots & 1 & -a_{n-1} \end{bmatrix}, \quad B = \begin{bmatrix} b_0\\b_1\\\vdots\\b_{n-1} \end{bmatrix}$$



$$C = \begin{bmatrix} 0 & 0 & \cdots & 0 & 1 \end{bmatrix}, \quad D = 0$$

Note the precise duality: the observable canonical form's $A$ matrix is the transpose of the controllable canonical form's $A$ matrix, and its $B$ and $C$ are (up to transpose) swapped relative to the controllable form — a direct manifestation of the general controllability/observability duality principle in linear systems theory.

### Diagonal (Modal) Canonical Form

When $G(s)$ has $n$ distinct real poles $-p_1, -p_2, \ldots, -p_n$, a partial-fraction expansion $G(s) = \sum_{i=1}^n \dfrac{r_i}{s+p_i}$ (with residues $r_i$) yields a diagonal state matrix:

$$A = \text{diag}(-p_1, -p_2, \ldots, -p_n), \quad B = \begin{bmatrix}1\\1\\\vdots\\1\end{bmatrix}, \quad C = \begin{bmatrix}r_1 & r_2 & \cdots & r_n\end{bmatrix}$$

This form's principal advantage is that the $n$ state equations are **fully decoupled** — each state variable evolves independently as a simple first-order system $\dot{x}_i = -p_ix_i+u$, which makes stability assessment trivial (poles are the diagonal entries themselves) and simplifies certain analytical and simulation tasks. For complex-conjugate pole pairs, a real-valued block-diagonal (Jordan-like, using $2\times2$ rotation-style blocks) variant is used instead of a fully diagonal complex matrix, to keep all entries real. For repeated poles, true diagonalization is not possible and a **Jordan canonical form** (with 1's on the superdiagonal within each Jordan block, rather than a fully diagonal matrix) must be used instead.

### Canonical Form Structures (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">State-Space Canonical Forms: A-Matrix Structure (svg_diagram)</text>


<text x="160" y="60" text-anchor="middle" font-weight="bold">Controllable</text>

<rect x="60" y="70" width="200" height="140" fill="none" stroke="black" />

<line x1="60" y1="105" x2="260" y2="105" stroke="#ccc" />

<line x1="60" y1="140" x2="260" y2="140" stroke="#ccc" />

<line x1="60" y1="175" x2="260" y2="175" stroke="#ccc" />

<text x="90" y="95" font-size="11">0 1 0 0</text>

<text x="90" y="130" font-size="11">0 0 1 0</text>

<text x="90" y="165" font-size="11">0 0 0 1</text>

<text x="70" y="198" font-size="11" fill="`#cc3300`">-a0 -a1 -a2 -a3</text>



<text x="450" y="60" text-anchor="middle" font-weight="bold">Observable</text>

<rect x="350" y="70" width="200" height="140" fill="none" stroke="black" />

<text x="365" y="95" font-size="11">0 0 0 -a0</text>

<text x="365" y="130" font-size="11">1 0 0 -a1</text>

<text x="365" y="165" font-size="11">0 1 0 -a2</text>

<text x="365" y="198" font-size="11">0 0 1 -a3</text>

<text x="480" y="95" font-size="11" fill="`#cc3300`">↑</text>

<text x="480" y="198" font-size="11" fill="`#cc3300`">↑</text>



<text x="740" y="60" text-anchor="middle" font-weight="bold">Diagonal (Modal)</text>

<rect x="640" y="70" width="200" height="140" fill="none" stroke="black" />

<text x="670" y="95" font-size="11" fill="`#009933`">-p1</text>

<text x="710" y="130" font-size="11" fill="`#009933`">-p2</text>

<text x="745" y="165" font-size="11" fill="`#009933`">-p3</text>

<text x="780" y="198" font-size="11" fill="`#009933`">-p4</text>

<text x="660" y="230" font-size="11">(off-diagonal entries = 0)</text>

</svg>

### Worked Example: Deriving Controllable Canonical Form

Given the transfer function:

$$G(s) = \dfrac{3s+5}{s^3+6s^2+11s+6}$$

Here $n=3$, with denominator coefficients $a_0=6$, $a_1=11$, $a_2=6$, and numerator coefficients $b_0=5$, $b_1=3$, $b_2=0$ (since the numerator is only first-order, $b_2=0$).

**Controllable canonical form:**

$$A = \begin{bmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ -6 & -11 & -6 \end{bmatrix}, \quad B = \begin{bmatrix}0\\0\\1\end{bmatrix}, \quad C = \begin{bmatrix}5 & 3 & 0\end{bmatrix}, \quad D = 0$$

**Verification** (recovering the transfer function): $G(s) = C(sI-A)^{-1}B$. The characteristic polynomial is $\det(sI-A) = s^3+6s^2+11s+6$, matching the original denominator by construction — this direct coefficient correspondence is precisely why the controllable canonical form can be written down "by inspection" from a transfer function without needing to perform an actual matrix inversion to confirm the characteristic polynomial. [Inference: full verification that the numerator also matches requires carrying out the $(sI-A)^{-1}B$ computation and multiplying by $C$ explicitly; the coefficient-placement construction guarantees this by the standard derivation, but is stated here as a construction rule rather than re-derived from first principles in this example.]

### Canonical Form Comparison and Selection Guidance

| Canonical Form | Guaranteed Property | Typical Use Case |
| --- | --- | --- |
| Controllable | Controllability | State-feedback pole-placement design (Ackermann's formula assumes or transforms to this form) |
| Observable | Observability | Observer (state estimator) design |
| Diagonal (Modal) | Neither guaranteed automatically (depends on realization), but decoupled dynamics | Analytical insight, simulation, decoupled modal analysis; controllability/observability must be separately checked per mode |
| Jordan | Same as diagonal, for repeated eigenvalues | Same as diagonal form, when poles are repeated |

### Practical Considerations

- **Numerical conditioning**: transforming between canonical forms and a physically-derived (first-principles) state-space model via similarity transformation $T$ can be numerically ill-conditioned if $T$ is near-singular, particularly for higher-order systems or systems with widely separated pole magnitudes — this is a known practical concern favoring, in some implementations, direct physically-motivated state variables over forced canonical-form conversion for high-order or numerically sensitive systems. [Inference: the specific numerical conditioning threshold at which this becomes problematic is implementation- and system-specific, not a fixed universal bound.]
- **Physical interpretability**: canonical-form state variables (particularly controllable and observable forms) generally do **not** correspond to physically measurable quantities (unlike, e.g., a physically-derived state vector of position and velocity for a mechanical system) — this is an accepted trade-off for the structural guarantees (controllability/observability by construction) the canonical forms provide.
- **MIMO extension**: canonical forms extend to multi-input or multi-output systems but require more elaborate structures (e.g., controllable canonical form generalizes to a block/multivariable version tied to controllability indices), which is a more advanced topic beyond the single-input/single-output forms presented here. [Inference: MIMO canonical form construction details depend on the specific controllability/observability index structure of the given multivariable system.]

### Related Topics

- Controllability and observability (Kalman rank tests, Gramians)
- State-feedback pole placement (Ackermann's formula) using controllable canonical form
- Observer (state estimator) design using observable canonical form
- Similarity transformations and eigenvalue invariance
- Transfer function to state-space and state-space to transfer function conversion
- Minimal realization theory
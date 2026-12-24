## Controllability and Observability


### Definition and Core Concept

Controllability and observability are two fundamental structural properties of a state-space system that determine, respectively, whether the system's internal state can be driven to an arbitrary value using the available inputs, and whether the internal state can be uniquely determined from the available outputs. These properties are prerequisites for many state-space design techniques: controllability is required for arbitrary state-feedback pole placement, and observability is required for the design of a state observer (estimator) that reconstructs unmeasured states from output measurements.

For a continuous-time LTI system $\dot{x}=Ax+Bu$, $y=Cx+Du$ with state dimension $n$:

- The system (or the pair $(A,B)$) is **controllable** if, for any initial state $x(0)$ and any desired final state $x_f$, there exists a finite time $T$ and an input $u(t)$ for $t\in[0,T]$ that drives $x(T)=x_f$.
- The system (or the pair $(A,C)$) is **observable** if the initial state $x(0)$ can be uniquely determined from knowledge of the output $y(t)$ and input $u(t)$ over some finite time interval $[0,T]$.

### Key Points

- Controllability and observability are **duals** of one another: the pair $(A,B)$ is controllable if and only if the pair $(A^T,B^T)$ is observable, and $(A,C)$ is observable if and only if $(A^T,C^T)$ is controllable — this duality means every controllability test and design technique has a directly corresponding observability counterpart, obtained by transposing the relevant matrices.
- Controllability and observability are properties of the **state-space realization**, not solely of the input-output transfer function — a given transfer function can have controllable-and-observable, controllable-but-unobservable, uncontrollable-but-observable, or neither realizations depending on the chosen state variables, though a **minimal realization** (lowest possible state dimension for a given transfer function) is always both controllable and observable.
- Loss of controllability or observability in a physically-derived model is frequently associated with **pole-zero cancellation** in the corresponding transfer function: an uncontrollable or unobservable mode does not appear in the input-output transfer function at all, because its pole is cancelled by a zero — this means transfer-function analysis alone can silently hide unstable internal dynamics that are neither controllable nor observable, a critical safety consideration distinct from purely mathematical bookkeeping.
- Controllability answers "can I influence this state with the input?" and observability answers "can I deduce this state from the output?" — these are independent yes/no properties per state or mode, and a system can be controllable without being observable, observable without being controllable, both, or neither.

### Controllability: Kalman Rank Test

The standard algebraic test for controllability constructs the **controllability matrix**:

$$\mathcal{C} = \begin{bmatrix} B & AB & A^2B & \cdots & A^{n-1}B \end{bmatrix}$$

($n \times nm$ for $m$ inputs). The pair $(A,B)$ is controllable if and only if:

$$\text{rank}(\mathcal{C}) = n$$

i.e., the controllability matrix has full row rank equal to the state dimension. This is a necessary and sufficient condition, valid for both SISO and MIMO systems, and is the most commonly used practical test due to its direct computability.

### Observability: Kalman Rank Test

By duality, the **observability matrix** is constructed as:

$$\mathcal{O} = \begin{bmatrix} C \\ CA \\ CA^2 \\ \vdots \\ CA^{n-1} \end{bmatrix}$$

($np \times n$ for $p$ outputs). The pair $(A,C)$ is observable if and only if:

$$\text{rank}(\mathcal{O}) = n$$

i.e., the observability matrix has full column rank equal to the state dimension.

### Controllability/Observability Matrix Construction (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Controllability and Observability Matrices (svg_diagram)</text>

<text x="230" y="60" text-anchor="middle" font-weight="bold">Controllability Matrix C</text>

<rect x="80" y="80" width="300" height="120" fill="none" stroke="black" />

<line x1="155" y1="80" x2="155" y2="200" stroke="#ccc" />

<line x1="230" y1="80" x2="230" y2="200" stroke="#ccc" />

<line x1="305" y1="80" x2="305" y2="200" stroke="#ccc" />

<text x="117" y="145" text-anchor="middle">B</text>

<text x="192" y="145" text-anchor="middle">AB</text>

<text x="267" y="145" text-anchor="middle">A²B</text>

<text x="342" y="145" text-anchor="middle">...</text>

<text x="230" y="220" text-anchor="middle" font-size="12">rank = n required (full row rank)</text>

<text x="680" y="60" text-anchor="middle" font-weight="bold">Observability Matrix O</text>

<rect x="580" y="80" width="200" height="220" fill="none" stroke="black" />

<line x1="580" y1="135" x2="780" y2="135" stroke="#ccc" />

<line x1="580" y1="190" x2="780" y2="190" stroke="#ccc" />

<line x1="580" y1="245" x2="780" y2="245" stroke="#ccc" />

<text x="680" y="112" text-anchor="middle">C</text>

<text x="680" y="167" text-anchor="middle">CA</text>

<text x="680" y="222" text-anchor="middle">CA²</text>

<text x="680" y="277" text-anchor="middle">...</text>

<text x="680" y="320" text-anchor="middle" font-size="12">rank = n required (full column rank)</text>

<text x="450" y="370" text-anchor="middle" font-size="13" font-style="italic">Duality: O(A,C) = C(A^T, C^T)^T</text>

</svg>

### Worked Example: Controllability Test

Given:

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ 1 \end{bmatrix}$$

**Compute $AB$:**

$$AB = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}\begin{bmatrix}0\\1\end{bmatrix} = \begin{bmatrix}1\\-3\end{bmatrix}$$

**Form the controllability matrix:**

$$\mathcal{C} = \begin{bmatrix} B & AB \end{bmatrix} = \begin{bmatrix} 0 & 1 \\ 1 & -3 \end{bmatrix}$$

**Check rank.** $\det(\mathcal{C}) = (0)(-3)-(1)(1) = -1 \ne 0$, so $\text{rank}(\mathcal{C})=2=n$. The system is **controllable**.

### Worked Example: Observability Test

Given the same $A$, with:

$$C = \begin{bmatrix} 1 & 0 \end{bmatrix}$$

**Compute $CA$:**

$$CA = \begin{bmatrix}1 & 0\end{bmatrix}\begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix} = \begin{bmatrix}0 & 1\end{bmatrix}$$

**Form the observability matrix:**

$$\mathcal{O} = \begin{bmatrix} C \\ CA \end{bmatrix} = \begin{bmatrix} 1 & 0 \\ 0 & 1 \end{bmatrix}$$

**Check rank.** $\det(\mathcal{O}) = (1)(1)-(0)(0) = 1 \ne 0$, so $\text{rank}(\mathcal{O})=2=n$. The system is **observable**.

### Worked Example: Loss of Controllability via Pole-Zero Cancellation

Consider the transfer function $G(s) = \dfrac{s+2}{(s+2)(s+3)} = \dfrac{1}{s+3}$ after cancellation. If this system is realized in its *un-cancelled*, second-order form (e.g., via controllable canonical form applied to the un-simplified numerator/denominator), the resulting $(A,B,C)$ will be controllable by construction (a property of controllable canonical form) but will be **unobservable**, since the pole at $s=-2$ does not appear in the reduced transfer function and therefore cannot be seen at the output — the internal mode at $s=-2$ is present in the state dynamics but invisible from $y(t)$. [Inference: the specific controllable-yet-unobservable realization depends on which canonical form or physical modeling choice is used to construct the un-cancelled second-order state-space model; a different realization choice could instead produce an observable-but-uncontrollable version of the same cancellation, since pole-zero cancellation only guarantees that at least one of the two properties fails for that mode in a non-minimal realization, not which one.]

### Popov-Belevitch-Hautus (PBH) Test

An alternative controllability/observability test, often more informative for identifying *which specific mode* is uncontrollable or unobservable (rather than only a binary yes/no for the whole system):

**PBH controllability test**: $(A,B)$ is controllable if and only if:

$$\text{rank}\begin{bmatrix} \lambda I - A & B \end{bmatrix} = n \quad \text{for every eigenvalue } \lambda \text{ of } A$$

**PBH observability test**: $(A,C)$ is observable if and only if:

$$\text{rank}\begin{bmatrix} \lambda I - A \\ C \end{bmatrix} = n \quad \text{for every eigenvalue } \lambda \text{ of } A$$

If the rank condition fails only at a specific eigenvalue $\lambda_i$, that specific mode (corresponding to $\lambda_i$) is the uncontrollable or unobservable one, while other modes remain controllable/observable — this **modal** controllability/observability information is not directly visible from the single aggregate rank test of the Kalman matrix, which only reports overall controllability/observability of the full system.

### Stabilizability and Detectability (Relaxed Conditions)

For practical control design, the full controllability/observability requirement is sometimes stronger than necessary:

- **Stabilizability**: a weaker condition than controllability, requiring only that any *uncontrollable* modes are already stable (negative real part) — suficient for state-feedback stabilization (though not for placing poles of the uncontrollable modes, since they cannot be moved).
- **Detectability**: the observability dual of stabilizability, requiring only that any *unobservable* modes are already stable — sufficient for observer design to produce a stable estimation error, even though the unobservable modes' actual values cannot be reconstructed.

These relaxed conditions are the actually-required conditions for many practical results (e.g., the existence of a stabilizing LQR/LQG solution), rather than the stricter full controllability/observability, which is why they are commonly checked as a first, less restrictive test.

### Controllability vs. Observability Summary

| Aspect | Controllability | Observability |
| --- | --- | --- |
| Question answered | Can the input drive the state anywhere? | Can the state be deduced from the output? |
| Matrix | $\mathcal{C}=[B\ AB\ \cdots\ A^{n-1}B]$ | $\mathcal{O}=[C;CA;\cdots;CA^{n-1}]^T$ (stacked) |
| Rank condition | Full row rank ($n$) | Full column rank ($n$) |
| Relaxed version | Stabilizability | Detectability |
| Required for | State-feedback pole placement | Observer (estimator) design |
| Dual relationship | $(A,B)$ controllable $\iff (A^T,B^T)$ observable | $(A,C)$ observable $\iff (A^T,C^T)$ controllable |

### Related Topics

- State-space representation and canonical forms (controllable/observable canonical forms)
- State-feedback pole placement (Ackermann's formula) and the controllability requirement
- Luenberger observer design and the observability requirement
- Minimal realization theory and pole-zero cancellation
- Linear Quadratic Regulator (LQR) and stabilizability
- Kalman filtering and detectability
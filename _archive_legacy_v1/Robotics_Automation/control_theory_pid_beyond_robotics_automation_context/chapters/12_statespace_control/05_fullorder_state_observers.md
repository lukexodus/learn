## Full-Order State Observers


### Definition and Core Concept

A full-order state observer (also called a Luenberger observer) is a dynamic system that reconstructs an estimate $\hat{x}(t)$ of the complete internal state vector $x(t)$ of a plant, using only the plant's measured input $u(t)$ and output $y(t)$, when the full state itself is not directly measurable. It is termed "full-order" because the observer's own state dimension matches the plant's state dimension $n$ exactly (as opposed to a reduced-order observer, a related topic, which estimates only the unmeasured portion of the state). Full-order observers are the standard companion to state-feedback pole placement (a related topic) in situations where the assumption of full-state measurement does not hold in practice.

The observer is itself a simulated copy of the plant's dynamics, driven additionally by a correction term proportional to the discrepancy between the actual measured output and the observer's own predicted output:

$$\dot{\hat{x}}(t) = A\hat{x}(t)+Bu(t)+L\big(y(t)-C\hat{x}(t)\big)$$

where $\hat{x}(t)$ is the state estimate and $L$ ($n\times p$ for $p$ outputs) is the **observer gain matrix**, the design parameter chosen to shape how quickly and how the estimation error converges to zero.

### Key Points

- Defining the **estimation error** $e(t) = x(t)-\hat{x}(t)$, subtracting the observer equation from the true plant state equation yields the error dynamics:

$$\dot{e}(t) = (A-LC)e(t)$$

This is the central result of observer theory: the estimation error decays according to the eigenvalues of $A-LC$, completely independent of the input $u(t)$ and independent of the actual state trajectory $x(t)$ — the observer gain $L$ can therefore be designed using exactly the same pole-placement machinery (Ackermann's formula or canonical-form coefficient matching) used for state-feedback design, applied to the dual problem.

- **Observability of $(A,C)$ is necessary and sufficient** for arbitrary placement of the error-dynamics eigenvalues (i.e., arbitrary observer pole placement) — this is the precise dual of the controllability requirement for state-feedback pole placement, and follows directly from the controllability/observability duality: designing $L$ for $A-LC$ is mathematically equivalent to designing a state-feedback gain for the dual pair $(A^T,C^T)$, i.e., $L^T$ plays the role of the feedback gain in that dual problem.
- **Observer poles are conventionally chosen faster (further into the left-half-plane) than the closed-loop state-feedback poles** — a common rule of thumb is 2 to 6 times faster — so that the estimation error decays to negligible levels much more quickly than the state-feedback dynamics evolve, ensuring the controller effectively "sees" an accurate state estimate throughout the dominant transient response rather than lagging behind it. [Inference: the specific multiplier (2x to 6x, or any other ratio) is a widely used design heuristic rather than a rigorously derived optimal value; the appropriate ratio in a given design depends on noise levels, actuator bandwidth, and the specific performance trade-offs the designer is willing to accept.]
- The **separation principle** establishes that, for LTI systems, the state-feedback gain $K$ and the observer gain $L$ can be designed **completely independently** of one another, and when the estimated state $\hat{x}$ (rather than the true state $x$) is used in the feedback law $u=-K\hat{x}$, the poles of the combined observer-plus-controller closed-loop system are exactly the union of the state-feedback poles (eigenvalues of $A-BK$) and the observer poles (eigenvalues of $A-LC$) — no additional coupling or cross-term poles are introduced, a non-obvious and highly convenient consequence of the linear structure.

### Observer Design via Duality

Because $A-LC$ governs the error dynamics and $(A-LC)^T = A^T-C^TL^T$, designing $L$ to place the eigenvalues of $A-LC$ is identical to designing a state-feedback-style gain $L^T$ for the dual pair $(A^T,C^T)$ to place the eigenvalues of $A^T-C^TL^T$ at the same desired locations (eigenvalues of a matrix and its transpose are identical). This means **Ackermann's formula can be applied directly** to the dual problem:

$$L^T = \begin{bmatrix}0&0&\cdots&0&1\end{bmatrix}\mathcal{O}_d^{-1}\alpha_o(A^T)$$

where $\mathcal{O}_d = [C^T\ A^TC^T\ \cdots\ (A^T)^{n-1}C^T]$ is the controllability matrix of the dual pair (equivalently, related to the observability matrix $\mathcal{O}$ of the original pair), and $\alpha_o(s)$ is the desired observer characteristic polynomial. Transposing the result gives $L$.

### Full-Order Observer Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Full-Order Luenberger Observer (svg_diagram)</text>


<rect x="60" y="80" width="180" height="70" fill="#e6f0ff" stroke="black" />
<text x="150" y="110" text-anchor="middle">Plant</text>
<text x="150" y="128" text-anchor="middle">x_dot = Ax + Bu</text>
<text x="150" y="144" text-anchor="middle">y = Cx</text>

<text x="40" y="115" font-size="12">u(t)</text>

<line x1="20" y1="115" x2="60" y2="115" stroke="black" marker-end="url(#arrow6)" />

<line x1="20" y1="115" x2="20" y2="330" stroke="black" />

<line x1="20" y1="330" x2="380" y2="330" stroke="black" marker-end="url(#arrow6)" />



<text x="290" y="105" font-size="12">y(t)</text>

<line x1="240" y1="115" x2="330" y2="115" stroke="black" marker-end="url(#arrow6)" />


<circle cx="450" cy="115" r="18" fill="white" stroke="black" />
<text x="450" y="120" text-anchor="middle" font-size="12">+/-</text>
<line x1="330" y1="115" x2="432" y2="115" stroke="black" marker-end="url(#arrow6)" />

<rect x="380" y="280" width="220" height="90" fill="#fff2cc" stroke="black" />
<text x="490" y="305" text-anchor="middle">Observer</text>
<text x="490" y="323" text-anchor="middle">x_hat_dot = A x_hat + Bu</text>
<text x="490" y="341" text-anchor="middle">+ L(y - C x_hat)</text>
<text x="490" y="359" text-anchor="middle">y_hat = C x_hat</text>

<line x1="600" y1="325" x2="700" y2="325" stroke="black" />
<line x1="700" y1="325" x2="700" y2="130" stroke="black" />
<line x1="700" y1="130" x2="468" y2="130" stroke="black" marker-end="url(#arrow6)" />
<text x="620" y="200" font-size="12">C x_hat</text>

<line x1="450" y1="133" x2="450" y2="260" stroke="black" />
<line x1="450" y1="260" x2="380" y2="260" stroke="black" />
<line x1="380" y1="260" x2="380" y2="290" stroke="black" marker-end="url(#arrow6)" />
<text x="290" y="255" font-size="12">L(y - C x_hat)</text>

<rect x="700" y="380" width="140" height="50" fill="#e6ffe6" stroke="black" />
<text x="770" y="410" text-anchor="middle">x_hat(t)</text>
<line x1="490" y1="370" x2="490" y2="405" stroke="black" />
<line x1="490" y1="405" x2="700" y2="405" stroke="black" marker-end="url(#arrow6)" />
</svg>

### Worked Example: Observer Gain Design

Given the plant from the controllability/observability content:

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad C = \begin{bmatrix}1 & 0\end{bmatrix}$$

(previously confirmed observable). Design an observer to place error-dynamics poles at $s=-10, -12$ (fast relative to the state-feedback poles at $-4,-5$ designed in the earlier pole-placement-via-state-feedback example, consistent with the "observer faster than controller" guideline).

**Desired observer characteristic polynomial:**

$$\alpha_o(s) = (s+10)(s+12) = s^2+22s+120$$

**Dual system setup:** $A^T = \begin{bmatrix}0&-2\\1&-3\end{bmatrix}$, $C^T=\begin{bmatrix}1\\0\end{bmatrix}$ — note $C^T$ plays the role of "$B$" in the dual controllability matrix.

**Dual controllability matrix:**

$$A^TC^T = \begin{bmatrix}0&-2\\1&-3\end{bmatrix}\begin{bmatrix}1\\0\end{bmatrix} = \begin{bmatrix}0\\1\end{bmatrix}$$



$$\mathcal{C}_{dual} = \begin{bmatrix}C^T & A^TC^T\end{bmatrix} = \begin{bmatrix}1&0\\0&1\end{bmatrix}$$

(the identity matrix here, since $C=\begin{bmatrix}1&0\end{bmatrix}$ was chosen to directly measure the first canonical-form-like state — this simplifies the arithmetic but the procedure is general).

$$\mathcal{C}_{dual}^{-1} = \begin{bmatrix}1&0\\0&1\end{bmatrix}$$

**Compute $\alpha_o(A^T)$:**

$$(A^T)^2 = \begin{bmatrix}0&-2\\1&-3\end{bmatrix}\begin{bmatrix}0&-2\\1&-3\end{bmatrix} = \begin{bmatrix}-2&6\\-3&7\end{bmatrix}$$



$$\alpha_o(A^T) = (A^T)^2+22A^T+120I = \begin{bmatrix}-2&6\\-3&7\end{bmatrix}+\begin{bmatrix}0&-44\\22&-66\end{bmatrix}+\begin{bmatrix}120&0\\0&120\end{bmatrix} = \begin{bmatrix}118&-38\\19&61\end{bmatrix}$$

**Apply Ackermann's formula to the dual problem:**

$$L^T = \begin{bmatrix}0&1\end{bmatrix}\mathcal{C}_{dual}^{-1}\alpha_o(A^T) = \begin{bmatrix}0&1\end{bmatrix}\begin{bmatrix}118&-38\\19&61\end{bmatrix} = \begin{bmatrix}19&61\end{bmatrix}$$



$$L = \begin{bmatrix}19\\61\end{bmatrix}$$

**Verification**: $A-LC = \begin{bmatrix}0&1\\-2&-3\end{bmatrix}-\begin{bmatrix}19\\61\end{bmatrix}\begin{bmatrix}1&0\end{bmatrix} = \begin{bmatrix}0-19&1\\-2-61&-3\end{bmatrix} = \begin{bmatrix}-19&1\\-63&-3\end{bmatrix}$

Characteristic polynomial: $\det(sI-(A-LC)) = (s+19)(s+3)-(1)(-63)\cdot(-1)$... evaluating directly: $\det\begin{bmatrix}s+19&-1\\63&s+3\end{bmatrix} = (s+19)(s+3)+63 = s^2+22s+57+63 = s^2+22s+120$, matching $\alpha_o(s)$ exactly — confirming $L=\begin{bmatrix}19\\61\end{bmatrix}$ correctly places the observer error-dynamics poles at $-10$ and $-12$.

### The Separation Principle and Combined Controller-Observer Structure

When the observer's estimate $\hat{x}$ is used in place of the true state in the feedback law $u=-K\hat{x}$, the combined closed-loop system (plant plus observer plus feedback) has state dimension $2n$ (the plant states plus the observer states, or equivalently, the plant states plus the error states). Expressed in terms of $x$ and $e=x-\hat{x}$:

$$\begin{bmatrix}\dot{x}\\\dot{e}\end{bmatrix} = \begin{bmatrix}A-BK & BK\\0&A-LC\end{bmatrix}\begin{bmatrix}x\\e\end{bmatrix}$$

The block-triangular structure of this combined system matrix is the key result: its eigenvalues are exactly the eigenvalues of the two diagonal blocks, $A-BK$ and $A-LC$, computed **completely independently** — this is the separation principle in its explicit matrix form, confirming that observer design (choice of $L$) and controller design (choice of $K$) do not interact and can be performed as two entirely separate design tasks for LTI systems.

### Practical Considerations

- **Noise sensitivity trade-off**: while faster observer poles reduce estimation-error settling time, they also increase the observer's gain $L$, which amplifies the effect of measurement noise present in $y(t)$ on the state estimate $\hat{x}$ — this is directly analogous to the actuator-effort-versus-response-speed trade-off in state-feedback pole placement, and is the primary reason observer poles are not simply pushed arbitrarily fast without limit. [Inference: the specific noise amplification versus speed trade-off depends on the actual measurement noise characteristics of the given sensor, which the basic Luenberger observer design (as presented) does not explicitly account for — the Kalman filter, a related topic, addresses this trade-off in an optimal statistical framework.]
- **Initial condition mismatch**: the observer's initial state estimate $\hat{x}(0)$ is generally not equal to the true (usually unknown) initial state $x(0)$; the error-dynamics result $\dot{e}=(A-LC)e$ guarantees this initial mismatch decays according to the designed observer poles, but a transient estimation error is unavoidable immediately following observer startup.
- **Discrete-time implementation**: for digital control implementations, a discrete-time observer (predictor or current estimator form) is used instead, with its own discrete-time pole-placement design following an analogous procedure in the z-plane; this is a related but distinct topic from the continuous-time formulation presented here.

### Full-Order vs. Reduced-Order Observers

| Aspect | Full-Order Observer | Reduced-Order Observer |
| --- | --- | --- |
| Estimated states | All $n$ states (including directly measured ones) | Only the $n-p$ unmeasured states |
| Observer dimension | $n$ | $n-p$ (for $p$ independent output measurements) |
| Design complexity | Simpler conceptually (mirrors plant structure exactly) | Requires partitioning states into measured/unmeasured and a modified design procedure |
| Typical use case | General-purpose, most common default choice | Preferred when measurement noise on already-measured states should not be reintroduced via re-estimation |

### Related Topics

- Controllability and observability (the dual necessary/sufficient condition for observer pole placement)
- Pole placement via state feedback and Ackermann's formula (the dual design technique)
- Separation principle (independence of observer and controller design)
- Reduced-order observer design
- Kalman filtering (optimal, noise-aware observer design)
- Discrete-time observer design for digital control implementations
## Pole Placement via State Feedback


### Definition and Core Concept

Pole placement via state feedback is a state-space design technique in which a full-state feedback control law $u(t) = -Kx(t)$ (or $u(t)=-Kx(t)+r(t)$ for reference tracking) is designed so that the closed-loop system matrix $A-BK$ has eigenvalues at arbitrary, pre-selected locations, provided the pair $(A,B)$ is controllable. This directly generalizes the classical (transfer-function/root-locus) pole placement technique covered elsewhere: rather than being limited to the pole locations reachable by a single scalar gain or a low-order compensator on the root locus, state feedback with $n$ independent gain entries in $K$ (for an $n^{th}$-order system) can place all $n$ closed-loop poles simultaneously and independently, at any desired locations, as long as controllability holds.

Substituting the feedback law into the state equation:

$$\dot{x} = Ax+Bu = Ax+B(-Kx+r) = (A-BK)x+Br$$

The closed-loop characteristic polynomial becomes $\det(sI-(A-BK))$, and the pole-placement design problem is to choose the gain vector (or matrix, for MIMO) $K$ such that this characteristic polynomial equals a desired target polynomial $\alpha_d(s) = s^n+\alpha_{n-1}s^{n-1}+\cdots+\alpha_1s+\alpha_0$, whose roots are the desired closed-loop pole locations.

### Key Points

- **Controllability of $(A,B)$ is necessary and sufficient** for arbitrary pole placement: if $(A,B)$ is controllable, a gain $K$ exists that places the $n$ closed-loop poles at *any* desired set of locations (subject only to the standard real-coefficient constraint that complex poles occur in conjugate pairs); if $(A,B)$ is uncontrollable, the uncontrollable modes' eigenvalues cannot be altered by any choice of $K$ — they remain fixed regardless of the feedback gain.
- Full-state feedback assumes **all state variables are directly measurable**, which is frequently unrealistic in practice; when only a subset of states can be measured, an **observer** is used to estimate the remaining states, and the observer's estimate is fed back instead — the separation principle (a related topic) establishes that observer and state-feedback gain design can be performed independently under LTI assumptions.
- For **SISO** systems, the gain vector $K$ that places poles at a desired location is unique, given a desired set of $n$ closed-loop pole locations. For **MIMO** systems (multiple inputs), $K$ is generally **not unique** — additional design freedom exists in how the placement is distributed across the multiple input channels, which is often exploited for secondary objectives (e.g., minimizing control effort or achieving robustness).
- Pole placement via state feedback does not by itself account for reference tracking, disturbance rejection to a specific input class, or steady-state error — an additional reference-gain scaling term or integral-action augmentation (a related, separate topic) is typically layered on top of the basic pole-placement law to achieve zero steady-state error to a step reference.

### Direct Coefficient-Matching Method (via Controllable Canonical Form)

When $(A,B)$ is expressed in **controllable canonical form**, pole placement becomes a matter of direct coefficient comparison. With:

$$A = \begin{bmatrix} 0 & 1 & \cdots & 0 \\ \vdots & & \ddots & \vdots \\ 0 & 0 & \cdots & 1 \\ -a_0 & -a_1 & \cdots & -a_{n-1} \end{bmatrix}, \quad B = \begin{bmatrix}0\\\vdots\\0\\1\end{bmatrix}$$

and $K = \begin{bmatrix}k_0 & k_1 & \cdots & k_{n-1}\end{bmatrix}$, the closed-loop matrix $A-BK$ has its bottom row modified to $\begin{bmatrix}-(a_0+k_0) & -(a_1+k_1) & \cdots & -(a_{n-1}+k_{n-1})\end{bmatrix}$, giving the closed-loop characteristic polynomial:

$$s^n + (a_{n-1}+k_{n-1})s^{n-1}+\cdots+(a_1+k_1)s+(a_0+k_0)$$

Setting this equal term-by-term to the desired polynomial $\alpha_d(s)$ yields the gains directly:

$$k_i = \alpha_i - a_i, \quad i = 0,1,\ldots,n-1$$

If the original system is **not** already in controllable canonical form, it must first be transformed via a similarity transformation $T$ (computed from the controllability matrices of the original and canonical-form representations), the gain computed in the transformed coordinates, then transformed back: $K = \bar{K}T^{-1}$ (or equivalent, depending on transform direction convention).

### Ackermann's Formula

A closed-form expression that computes the state-feedback gain $K$ directly, without an explicit intermediate transformation to controllable canonical form, applicable to SISO systems:

$$K = \begin{bmatrix}0 & 0 & \cdots & 0 & 1\end{bmatrix}\mathcal{C}^{-1}\alpha_d(A)$$

where $\mathcal{C}=[B\ AB\ \cdots\ A^{n-1}B]$ is the controllability matrix (invertible if and only if the system is controllable — this is precisely why controllability is the necessary and sufficient condition), and $\alpha_d(A)$ is the desired characteristic polynomial evaluated as a **matrix polynomial** (substituting $A$ for $s$, with the constant term $\alpha_0$ multiplied by the identity matrix $I$):

$$\alpha_d(A) = A^n+\alpha_{n-1}A^{n-1}+\cdots+\alpha_1A+\alpha_0I$$

Ackermann's formula is a standard, widely implemented closed-form (e.g., as a single function call in most control-design software) alternative to the manual canonical-form transformation method, producing the identical unique gain vector for SISO systems.

### Pole Placement Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">State-Feedback Pole Placement (svg_diagram)</text>


<rect x="40" y="150" width="100" height="50" fill="#f4f4f4" stroke="black" />
<text x="90" y="180" text-anchor="middle">r(t)</text>

<circle cx="220" cy="175" r="20" fill="white" stroke="black" />
<text x="220" y="180" text-anchor="middle">+/-</text>
<line x1="140" y1="175" x2="200" y2="175" stroke="black" marker-end="url(#arrow4)" />

<rect x="320" y="150" width="180" height="50" fill="#e6f0ff" stroke="black" />
<text x="410" y="172" text-anchor="middle">x_dot = Ax + Bu</text>
<text x="410" y="190" text-anchor="middle">y = Cx</text>
<line x1="240" y1="175" x2="320" y2="175" stroke="black" marker-end="url(#arrow4)" />
<text x="270" y="165" font-size="12">u</text>

<rect x="600" y="150" width="100" height="50" fill="#e6ffe6" stroke="black" />
<text x="650" y="180" text-anchor="middle">y(t)</text>
<line x1="500" y1="175" x2="600" y2="175" stroke="black" marker-end="url(#arrow4)" />

<rect x="380" y="270" width="60" height="40" fill="#fff2cc" stroke="black" />
<text x="410" y="295" text-anchor="middle">K</text>
<line x1="410" y1="200" x2="410" y2="270" stroke="black" stroke-dasharray="4,3" />
<text x="420" y="240" font-size="12">x (full state)</text>
<line x1="380" y1="290" x2="220" y2="290" stroke="black" />
<line x1="220" y1="290" x2="220" y2="195" stroke="black" marker-end="url(#arrow4)" />
<text x="230" y="270" font-size="12">-Kx</text>
</svg>

### Worked Example: Ackermann's Formula

Given:

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ 1 \end{bmatrix}$$

(the same controllable pair verified in the controllability/observability content), design $K$ to place closed-loop poles at $s=-4$ and $s=-5$ (i.e., faster, more damped than the open-loop poles at $s=-1,-2$).

**Step 1 — Desired characteristic polynomial.**

$$\alpha_d(s) = (s+4)(s+5) = s^2+9s+20$$

**Step 2 — Compute $\alpha_d(A)$.**

$$A^2 = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}\begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix} = \begin{bmatrix} -2 & -3 \\ 6 & 7 \end{bmatrix}$$



$$\alpha_d(A) = A^2+9A+20I = \begin{bmatrix}-2&-3\\6&7\end{bmatrix}+\begin{bmatrix}0&9\\-18&-27\end{bmatrix}+\begin{bmatrix}20&0\\0&20\end{bmatrix} = \begin{bmatrix}18&6\\-12&0\end{bmatrix}$$

**Step 3 — Controllability matrix and its inverse.** From the earlier worked example, $\mathcal{C}=\begin{bmatrix}0&1\\1&-3\end{bmatrix}$, $\det(\mathcal{C})=-1$.

$$\mathcal{C}^{-1} = \dfrac{1}{-1}\begin{bmatrix}-3&-1\\-1&0\end{bmatrix} = \begin{bmatrix}3&1\\1&0\end{bmatrix}$$

**Step 4 — Apply Ackermann's formula.**

$$K = \begin{bmatrix}0&1\end{bmatrix}\mathcal{C}^{-1}\alpha_d(A) = \begin{bmatrix}0&1\end{bmatrix}\begin{bmatrix}3&1\\1&0\end{bmatrix}\begin{bmatrix}18&6\\-12&0\end{bmatrix}$$



$$\begin{bmatrix}0&1\end{bmatrix}\begin{bmatrix}3&1\\1&0\end{bmatrix} = \begin{bmatrix}1&0\end{bmatrix}$$



$$K = \begin{bmatrix}1&0\end{bmatrix}\begin{bmatrix}18&6\\-12&0\end{bmatrix} = \begin{bmatrix}18&6\end{bmatrix}$$

**Verification**: $A-BK = \begin{bmatrix}0&1\\-2&-3\end{bmatrix}-\begin{bmatrix}0\\1\end{bmatrix}\begin{bmatrix}18&6\end{bmatrix} = \begin{bmatrix}0&1\\-2-18&-3-6\end{bmatrix} = \begin{bmatrix}0&1\\-20&-9\end{bmatrix}$

Characteristic polynomial: $\det(sI-(A-BK)) = s^2+9s+20$, matching $\alpha_d(s)$ exactly — confirming $K=\begin{bmatrix}18&6\end{bmatrix}$ correctly places the closed-loop poles at $-4$ and $-5$.

### Practical and Design Considerations

- **Reference tracking gain**: for a step reference command $r$ to produce zero steady-state error at the output (rather than merely stabilizing around zero), an additional feedforward reference gain $N$ is typically introduced, $u=-Kx+Nr$, computed so that the DC gain from $r$ to $y$ equals 1; this does not by itself provide the same robustness to model uncertainty as integral action, which is why integral-augmented state feedback is often preferred when robust zero steady-state error is required. [Inference: the specific choice between simple feedforward scaling ($N$) and integral-augmented state feedback depends on the required robustness to plant parameter variation, a design trade-off rather than a fixed rule.]
- **Pole location trade-offs**: placing closed-loop poles arbitrarily far into the left-half-plane (for very fast response) generally requires very large gain entries in $K$, which translates to large control effort/actuator demand and increased sensitivity to sensor noise and unmodeled high-frequency dynamics — practical pole placement balances desired speed of response against these realizability constraints, similar in spirit to the bandwidth/robustness trade-offs seen in frequency-domain loop shaping.
- **MIMO non-uniqueness exploitation**: for multi-input systems, the extra design freedom in choosing among the many valid $K$ matrices achieving the same pole locations is commonly resolved via optimization-based methods (e.g., minimizing a control-effort-weighted norm of $K$, or robust pole-placement formulations) rather than an arbitrary or ad hoc choice. [Inference: the specific optimization criterion used to resolve MIMO non-uniqueness is application-dependent and not fixed by the pole-placement technique itself.]

### Related Topics

- Controllability and observability (the necessary/sufficient condition for arbitrary pole placement)
- State-space representation and canonical forms (controllable canonical form basis for direct coefficient matching)
- Luenberger observer design and the separation principle
- Integral action augmentation for zero steady-state error in state-feedback systems
- Linear Quadratic Regulator (LQR) as an optimization-based alternative to direct pole placement
- Reference tracking and feedforward gain design in state-feedback systems
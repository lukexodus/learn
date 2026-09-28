## Integral Action in State-Space Controllers


### Definition and Core Concept

Integral action in state-space controllers is a design augmentation that introduces an additional integrator state tracking the accumulated error between a reference command and the measured output, so that the closed-loop system achieves zero steady-state error to step reference inputs and step disturbances, even in the presence of modeling uncertainty or parameter variation. Basic pole-placement-via-state-feedback (a related topic), using $u=-Kx+Nr$ with a simple feedforward reference-scaling gain $N$, achieves the desired closed-loop pole locations, but the zero-steady-state-error property it provides depends on exact knowledge of the plant model used to compute $N$ — any mismatch between the assumed and actual plant parameters produces a persistent, non-zero steady-state error. Integral action removes this dependency by adding a state whose dynamics inherently drive the tracking error to zero, in the same spirit as the integral term in a classical PID controller, but implemented within the full state-space feedback structure.

### Key Points

- The augmented state-space model introduces a new state $x_I(t)$, defined by its own dynamics:

$$\dot{x}_I(t) = r(t) - y(t) = r(t) - Cx(t)$$

This state accumulates the tracking error over time, exactly analogous to the integral term $\int e\,dt$ in classical PID control — if a steady state exists, $\dot{x}_I=0$ requires $y=r$ exactly, which is the mechanism by which zero steady-state error is guaranteed.

- The augmented system, combining the original state $x$ (dimension $n$) with the new integral state $x_I$ (dimension $p$, matching the number of tracked outputs), has the augmented state-space form:

$$\begin{bmatrix}\dot{x}\\\dot{x}_I\end{bmatrix} = \begin{bmatrix}A&0\\-C&0\end{bmatrix}\begin{bmatrix}x\\x_I\end{bmatrix}+\begin{bmatrix}B\\0\end{bmatrix}u+\begin{bmatrix}0\\I\end{bmatrix}r$$

Pole placement (via Ackermann's formula or any other pole-placement technique) is then applied to this **augmented** $(n+p)$-dimensional system, treating $x_I$ as an ordinary additional state, to design an augmented gain $\begin{bmatrix}K & -K_I\end{bmatrix}$ such that the control law becomes:

$$u = -Kx + K_Ix_I$$

- **Controllability of the augmented system is required** for this pole-placement approach to work, and is not automatically guaranteed merely because the original $(A,B)$ pair is controllable: a well-known sufficient condition is that the augmented system remains controllable provided the original plant has **no transmission zero at $s=0$** (i.e., the plant does not itself block DC/zero-frequency signal transmission) — if the plant has a zero at the origin, integral action of this form cannot be combined with arbitrary pole placement for the augmented system, since the newly added integrator state becomes uncontrollable at $s=0$ in that specific case. [Inference: this is the standard sufficient condition cited in state-space integral-control design; the precise necessary-and-sufficient condition for augmented-system controllability in more general or degenerate cases can require additional structural analysis of the plant's transmission zeros beyond this single sufficient condition.]
- Unlike the basic feedforward-gain approach ($u=-Kx+Nr$), integral action provides **robustness to plant parameter uncertainty**: because the zero-steady-state-error property follows from the *structure* of the augmented dynamics (the integral state's equilibrium condition $r=Cx$) rather than from exact cancellation via a precisely computed gain $N$, moderate mismatches between the design model and the actual plant do not reintroduce steady-state error, provided the augmented closed-loop system remains stable — this parallels the classical result that integral action in PID control provides zero steady-state error robustly, independent of exact plant gain knowledge.

### Augmented System Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">State-Space Integral Action Structure (svg_diagram)</text>


<rect x="40" y="150" width="90" height="50" fill="#f4f4f4" stroke="black" />
<text x="85" y="180" text-anchor="middle">r(t)</text>

<circle cx="200" cy="175" r="18" fill="white" stroke="black" />
<text x="200" y="180" text-anchor="middle" font-size="12">+/-</text>
<line x1="130" y1="175" x2="182" y2="175" stroke="black" marker-end="url(#arrow8)" />

<rect x="260" y="150" width="120" height="50" fill="#fff2cc" stroke="black" />
<text x="320" y="172" text-anchor="middle">Integrator</text>
<text x="320" y="190" text-anchor="middle">x_I_dot = r - y</text>
<line x1="218" y1="175" x2="260" y2="175" stroke="black" marker-end="url(#arrow8)" />

<rect x="420" y="150" width="80" height="50" fill="#ffe6e6" stroke="black" />
<text x="460" y="180" text-anchor="middle">K_I</text>
<line x1="380" y1="175" x2="420" y2="175" stroke="black" marker-end="url(#arrow8)" />

<circle cx="560" cy="175" r="18" fill="white" stroke="black" />
<text x="560" y="180" text-anchor="middle" font-size="12">+</text>
<line x1="500" y1="175" x2="542" y2="175" stroke="black" marker-end="url(#arrow8)" />

<rect x="640" y="150" width="160" height="50" fill="#e6f0ff" stroke="black" />
<text x="720" y="172" text-anchor="middle">Plant</text>
<text x="720" y="190" text-anchor="middle">x_dot = Ax + Bu</text>
<line x1="578" y1="175" x2="640" y2="175" stroke="black" marker-end="url(#arrow8)" />
<text x="605" y="165" font-size="12">u</text>

<line x1="720" y1="200" x2="720" y2="300" stroke="black" />
<line x1="720" y1="300" x2="200" y2="300" stroke="black" marker-end="url(#arrow8)" />
<line x1="200" y1="300" x2="200" y2="193" stroke="black" marker-end="url(#arrow8)" />
<text x="450" y="315" font-size="12">y(t) = Cx</text>

<rect x="640" y="270" width="100" height="50" fill="#f4f4f4" stroke="black" />
<text x="690" y="300" text-anchor="middle">-K</text>
<line x1="720" y1="200" x2="720" y2="245" stroke="black" stroke-dasharray="3,3" />
<line x1="690" y1="245" x2="690" y2="270" stroke="black" stroke-dasharray="3,3" marker-end="url(#arrow8)" />
<line x1="640" y1="295" x2="560" y2="295" stroke="black" />
<line x1="560" y1="295" x2="560" y2="193" stroke="black" marker-end="url(#arrow8)" />
</svg>

### Worked Example: Augmenting a System with Integral Action

Given the plant (used throughout this chapter's worked examples):

$$A = \begin{bmatrix} 0 & 1 \\ -2 & -3 \end{bmatrix}, \quad B=\begin{bmatrix}0\\1\end{bmatrix}, \quad C=\begin{bmatrix}1&0\end{bmatrix}$$

**Step 1 — Confirm no transmission zero at $s=0$.** The transfer function is $G(s)=C(sI-A)^{-1}B$. Computing $(sI-A)^{-1} = \dfrac{1}{s^2+3s+2}\begin{bmatrix}s+3&1\\-2&s\end{bmatrix}$, so $G(s) = \dfrac{1}{s^2+3s+2}\begin{bmatrix}1&0\end{bmatrix}\begin{bmatrix}s+3&1\\-2&s\end{bmatrix}\begin{bmatrix}0\\1\end{bmatrix} = \dfrac{1}{s^2+3s+2}$. Evaluating at $s=0$: $G(0)=1/2 \ne 0$, confirming no transmission zero at the origin, so the augmented system's controllability is not blocked by this condition. [Inference: this confirms only the specific sufficient condition stated above is not violated; full verification would additionally require checking the augmented controllability matrix's rank directly, which is the definitive test.]

**Step 2 — Form the augmented system** ($p=1$, since $C$ is a single row):

$$A_{aug} = \begin{bmatrix}0&1&0\\-2&-3&0\\-1&0&0\end{bmatrix}, \quad B_{aug}=\begin{bmatrix}0\\1\\0\end{bmatrix}$$

(the third row/column corresponds to the integral state $x_I$, with $-C=\begin{bmatrix}-1&0\end{bmatrix}$ appearing in the bottom-left block).

**Step 3 — Design the augmented gain** $\begin{bmatrix}K&-K_I\end{bmatrix}$ to place the three closed-loop poles of this augmented (now third-order) system at desired locations, e.g., $s=-4,-5,-3$ (three poles required for the augmented third-order system, one more than the original second-order plant), using Ackermann's formula applied to $(A_{aug},B_{aug})$ exactly as in the standard pole-placement procedure. [Inference: carrying out the full numeric Ackermann's-formula computation for this specific third-order augmented system, while procedurally identical to the earlier second-order worked examples in this chapter, involves a $3\times3$ controllability matrix inversion and cubic matrix-polynomial evaluation not reproduced numerically here; the procedure is exactly as described in the Ackermann's formula content, applied to $A_{aug}, B_{aug}$ in place of the original $A,B$.]

**Resulting control law**: $u = -Kx+K_Ix_I$, where $x_I$ continuously integrates $r-y$, guaranteeing that at any steady state, $y=r$ exactly — regardless of small errors in the assumed values of $A$ and $B$ used during the gain design, as long as the actual closed-loop system (with the true, possibly slightly different plant) remains stable.

### Discrete-Time Formulation

For digital implementation, the integral state is instead defined as a **summation** (discrete-time integrator) rather than a continuous integral:

$$x_I[k+1] = x_I[k] + T_s\big(r[k]-y[k]\big)$$

(or, in the simpler unscaled convention, $x_I[k+1]=x_I[k]+(r[k]-y[k])$, with the sample period $T_s$ absorbed into the gain $K_I$ instead) where $T_s$ is the sample period. The augmented discrete-time state-space model and subsequent discrete-time pole-placement design (a related topic in its own right) follow directly analogous structure to the continuous-time case above, replacing the continuous integrator dynamics with this discrete accumulation.

### Integral Windup in State-Space Integral Action

Just as in classical PID control, the integral state $x_I$ in a state-space integral-action controller can **wind up** if the control input $u$ saturates (hits an actuator limit) for an extended period: the integral state continues accumulating error even though the actual control action cannot increase further, leading to large overshoot and slow recovery once the reference or disturbance condition changes. Standard anti-windup remedies (clamping the integrator, back-calculation schemes limiting the integral state's growth rate in proportion to the saturation extent) are applied to $x_I$ in the state-space formulation in direct analogy to their classical PID counterparts, since the underlying accumulation-based windup mechanism is structurally identical.

### Comparison: Feedforward Gain vs. Integral Action for Zero Steady-State Error

| Aspect | Feedforward Gain $N$ (u = -Kx + Nr) | Integral Action (Augmented State) |
| --- | --- | --- |
| Mechanism | Precomputed scaling to match DC gain from $r$ to $y$ | Additional integrator state driven by tracking error |
| Robustness to plant model mismatch | Poor — steady-state error reappears if actual plant differs from design model | Good — zero steady-state error preserved despite moderate model mismatch, as long as stability holds |
| Additional state dimension | None (same order as original plant) | Increases system order by $p$ (number of tracked outputs) |
| Controllability requirement | Standard $(A,B)$ controllability | Augmented-system controllability (no transmission zero at $s=0$, as a sufficient condition) |
| Windup concern | Not applicable (no accumulating state) | Present — requires anti-windup treatment, as in classical PID |

### Related Topics

- Pole placement via state feedback and Ackermann's formula (applied to the augmented system)
- Controllability and observability (augmented-system controllability requirement)
- Anti-windup techniques (shared mechanism with classical PID integral windup)
- Transmission zeros and their effect on controllability/observability of augmented systems
- Discrete-time state-space control design
- Linear Quadratic Regulator (LQR) with integral action (an optimization-based alternative achieving the same augmented-system structure)
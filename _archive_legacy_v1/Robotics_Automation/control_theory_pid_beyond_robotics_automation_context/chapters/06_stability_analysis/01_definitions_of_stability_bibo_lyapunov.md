## Definitions of Stability (BIBO, Lyapunov)

### Purpose and Context

Stability has been referenced informally and applied throughout nearly every previous topic — pole locations in the left half-plane, damping ratios, margins, resonance — but has not yet been formally defined. This topic establishes the two standard formal definitions of stability used in control theory: **BIBO (Bounded-Input Bounded-Output) stability**, the practical, transfer-function-based notion applicable to LTI systems, and **Lyapunov stability**, the more general, state-space-based framework required for nonlinear systems (such as the robotic manipulator dynamics derived earlier) where transfer-function-based analysis does not directly apply.

### BIBO Stability: Definition

A system is **BIBO stable** if every bounded input produces a bounded output:

$$|u(t)| \leq M_u < \infty \ \text{ for all } t \implies |y(t)| \leq M_y < \infty \ \text{ for all } t$$

for some finite constants $M_u$, $M_y$. This is an **input-output** definition — it says nothing directly about internal states, only about the relationship between what goes in and what comes out.

### BIBO Stability Criterion for LTI Systems

For a linear time-invariant system with impulse response $g(t)$, BIBO stability holds if and only if the impulse response is **absolutely integrable**:

$$\int_0^\infty |g(t)|\, dt < \infty$$

**The standard, directly applicable test**: for a system described by a rational transfer function $G(s)$, BIBO stability holds if and only if **all poles of $G(s)$ have strictly negative real parts** (i.e., lie in the open left half of the s-plane).

$$\text{BIBO stable} \iff \text{Re}(p_i) < 0 \text{ for every pole } p_i \text{ of } G(s)$$

This is precisely the criterion that has been used **implicitly** throughout every previous topic in this curriculum whenever "stable" or "unstable" was mentioned in connection with pole locations (e.g., the inverted pendulum's positive eigenvalue, the second-order damping regime table, the Nyquist and Routh-Hurwitz criteria) — this topic makes that implicit assumption formally explicit and precise.

### Marginal Stability: The Boundary Case

A special case requiring explicit mention: if $G(s)$ has one or more poles **exactly on** the imaginary axis (Re$(p_i)=0$), with no repeated poles at that location, and all other poles strictly in the left half-plane, the system is termed **marginally stable**. Marginally stable systems produce **bounded but non-decaying** output for bounded input at specific frequencies (e.g., sustained oscillation for a pure imaginary pole pair) — technically **not BIBO stable** in the strict sense, since a resonant sinusoidal input at exactly the pole's natural frequency can, in principle, produce unbounded output (unbounded growth via resonant excitation of an undamped mode).

| Pole configuration | Classification | BIBO stable? |
| --- | --- | --- |
| All poles strictly in LHP | Stable | Yes |
| Any pole in RHP | Unstable | No |
| Simple (non-repeated) pole(s) on imaginary axis, rest in LHP | Marginally stable | No (strictly) |
| Repeated pole(s) on imaginary axis | Unstable | No |

**[Inference]** The distinction between "marginally stable" (a common informal/practical classification) and formally "not BIBO stable" is a frequent point of confusion in introductory treatments — while a marginally stable system is often loosely called "stable" in casual engineering discussion (since its output does not grow unbounded for typical inputs), it fails the strict formal BIBO definition, and this distinction matters precisely in edge cases like the resonant-input scenario described above.

### Diagram: BIBO Stability Test Procedure

```mermaid
flowchart TD
    A[Transfer function G of s] --> B[Find all poles: roots of denominator]
    B --> C{All poles strictly Re less than 0?}
    C -- Yes --> D[BIBO stable]
    C -- No --> E{Any pole with Re greater than 0?}
    E -- Yes --> F[Unstable]
    E -- No, only simple poles on imaginary axis --> G[Marginally stable, not strictly BIBO stable]
```

### Limitation of BIBO Stability: Why Lyapunov Stability Is Needed

BIBO stability is defined purely in terms of the **transfer function** — an input-output relationship that implicitly assumes zero initial conditions and, critically, **does not directly apply to nonlinear systems**, since nonlinear systems generally have no single well-defined transfer function (as established in the linearization and manipulator dynamics topics, where behavior depends on the specific operating point/trajectory, not a fixed $G(s)$).

**Lyapunov stability** provides a fully general, state-space-based framework applicable to both linear and nonlinear systems, defined directly in terms of trajectory behavior near an equilibrium point rather than input-output boundedness.

### Lyapunov Stability: Formal Definitions

For a nonlinear system $\dot{\mathbf{x}} = f(\mathbf{x})$ with equilibrium point $\mathbf{x}_e$ (satisfying $f(\mathbf{x}_e)=0$), define $\|\cdot\|$ as a standard vector norm measuring distance from equilibrium.

**Stable (in the sense of Lyapunov)**: for every $\epsilon>0$, there exists a $\delta>0$ such that:

$$\|\mathbf{x}(0)-\mathbf{x}_e\| < \delta \implies \|\mathbf{x}(t)-\mathbf{x}_e\| < \epsilon \ \text{ for all } t\geq0$$

In plain terms: trajectories starting sufficiently close to the equilibrium **remain** arbitrarily close to it for all future time — they need not converge back to $\mathbf{x}_e$, only stay bounded near it.

**Asymptotically stable**: Lyapunov stable, **and additionally**:

$$\|\mathbf{x}(0)-\mathbf{x}_e\| < \delta \implies \lim_{t\to\infty}\|\mathbf{x}(t)-\mathbf{x}_e\| = 0$$

Trajectories not only stay close but **converge back** to the equilibrium over time — this is the stronger, and generally more practically desired, notion of stability.

**Unstable**: neither of the above conditions holds — trajectories starting arbitrarily close to $\mathbf{x}_e$ can diverge away from it.

**Globally asymptotically stable**: asymptotic stability holds for **any** initial condition (not just those sufficiently close to $\mathbf{x}_e$) — a considerably stronger condition than local asymptotic stability, and often much harder to establish for genuinely nonlinear systems.

### Diagram: Lyapunov Stability Trajectory Behavior (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220">
<text x="60" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Lyapunov Stability Trajectory Types (svg_diagram)</text>
<circle cx="100" cy="120" r="3" fill="black" />
<text x="80" y="145" font-size="11">x_e</text>
<circle cx="100" cy="120" r="30" fill="none" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<circle cx="100" cy="120" r="50" fill="none" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="60" y="95" font-size="9" fill="gray">delta</text>
<text x="45" y="65" font-size="9" fill="gray">epsilon</text>
<path d="M110,105 Q130,95 140,110 Q150,125 130,130 Q115,133 118,115" stroke="blue" stroke-width="2" fill="none" />
<text x="130" y="150" font-size="9" fill="blue">Lyapunov stable (bounded, not converging)</text>
<circle cx="280" cy="120" r="3" fill="black" />
<text x="260" y="145" font-size="11">x_e</text>
<path d="M320,80 Q300,100 295,115 Q290,125 285,122" stroke="green" stroke-width="2" fill="none" />
<text x="300" y="65" font-size="9" fill="green">asymptotically stable (converges)</text>
<circle cx="440" cy="120" r="3" fill="black" />
<text x="420" y="145" font-size="11">x_e</text>
<path d="M445,115 Q460,90 480,60" stroke="red" stroke-width="2" fill="none" />
<text x="420" y="50" font-size="9" fill="red">unstable (diverges)</text>
</svg>

### Lyapunov's Direct (Second) Method

Directly verifying the $\epsilon$-$\delta$ trajectory conditions above is often impractical for a general nonlinear system, since it would seemingly require solving $\dot{\mathbf{x}}=f(\mathbf{x})$ explicitly. **Lyapunov's direct method** (also called the second method) sidesteps this by constructing a scalar "energy-like" function $V(\mathbf{x})$ and checking its properties **without solving the differential equation at all**:

A function $V(\mathbf{x})$ is a valid **Lyapunov function candidate** if:

1. $V(\mathbf{x}_e) = 0$
2. $V(\mathbf{x}) > 0$ for all $\mathbf{x}\neq\mathbf{x}_e$ in some neighborhood (positive definite)

**Stability conclusions from $\dot V(\mathbf{x}) = \nabla V\cdot f(\mathbf{x})$** (the rate of change of $V$ along system trajectories, computed via the chain rule without needing to solve for $\mathbf{x}(t)$ explicitly):

| Condition on $\dot V$ | Conclusion |
| --- | --- |
| $\dot V(\mathbf{x}) \leq 0$ (negative semi-definite) near $\mathbf{x}_e$ | Lyapunov stable |
| $\dot V(\mathbf{x}) < 0$ (negative definite) for all $\mathbf{x}\neq\mathbf{x}_e$ near $\mathbf{x}_e$ | Asymptotically stable |
| $\dot V(\mathbf{x}) < 0$ globally, and $V$ is radially unbounded | Globally asymptotically stable |

**[Inference]** The physical intuition behind this method is that $V(\mathbf{x})$ typically represents a generalized "energy" of the system relative to equilibrium; if this energy is always decreasing ($\dot V<0$) as the system evolves, the state must be converging toward the equilibrium (the point of minimum energy) — a natural and physically motivated generalization of the intuitive notion that a damped physical system loses energy over time and settles toward rest.

### Worked Example: Lyapunov Analysis of the Damped Pendulum

Recall the pendulum equation (established previously, hanging-down equilibrium at $\theta=0$, $\dot\theta=0$): $J\ddot\theta+b\dot\theta+mg\ell\sin\theta=0$ (unforced, $\tau=0$).

**Candidate Lyapunov function** — total mechanical energy (kinetic + potential, referenced to the equilibrium):

$$V(\theta,\dot\theta) = \frac{1}{2}J\dot\theta^2 + mg\ell(1-\cos\theta)$$

This satisfies $V(0,0)=0$ and $V>0$ elsewhere nearby (positive definite, as required).

**Computing $\dot V$**:

$$\dot V = J\dot\theta\ddot\theta + mg\ell\sin\theta\,\dot\theta = \dot\theta\left(J\ddot\theta+mg\ell\sin\theta\right)$$

Substituting the equation of motion ($J\ddot\theta = -b\dot\theta-mg\ell\sin\theta$):

$$\dot V = \dot\theta\left(-b\dot\theta-mg\ell\sin\theta+mg\ell\sin\theta\right) = -b\dot\theta^2$$

Since $b>0$ (physical damping), $\dot V=-b\dot\theta^2\leq0$ always (negative semi-definite, zero only when $\dot\theta=0$) — this directly confirms **Lyapunov stability** of the hanging-down equilibrium without ever solving the nonlinear differential equation explicitly. (A more refined argument, invoking LaSalle's invariance principle — a standard extension beyond the scope of this basic definitional treatment — is typically needed to formally upgrade this to the stronger asymptotic stability conclusion, since $\dot V=0$ whenever $\dot\theta=0$ regardless of $\theta$, not only at the equilibrium itself.)

### Relationship Between BIBO and Lyapunov Stability for Linear Systems

For **linear** time-invariant systems specifically, BIBO stability and (global) asymptotic Lyapunov stability of the origin are **equivalent** — both reduce to the identical condition that all system poles/eigenvalues have strictly negative real parts. **[Inference]** This equivalence is precisely why the pole-location-based stability tests used casually throughout earlier topics (second-order damping regimes, Routh-Hurwitz, Nyquist, root locus) can be understood as applications of *either* framework simultaneously for LTI systems — the two definitions only meaningfully diverge, and Lyapunov's more general machinery becomes strictly necessary, once nonlinearity (as in the pendulum or manipulator dynamics) is introduced.

### Common Pitfalls

- **Applying BIBO/pole-location stability tests directly to nonlinear systems**: a nonlinear system generally has no single transfer function, so pole-location-based BIBO reasoning does not directly apply without first linearizing (and then only locally, near the specific linearization point).
- **Confusing Lyapunov stability with asymptotic stability**: Lyapunov stability alone only guarantees boundedness near equilibrium, not convergence — a system can be Lyapunov stable without ever actually returning to equilibrium (e.g., a frictionless pendulum, $b=0$, which oscillates indefinitely near but never converges to $\theta=0$).
- **Assuming any valid-looking scalar function works as a Lyapunov function**: $V(\mathbf{x})$ must specifically satisfy positive definiteness (and, for asymptotic stability, $\dot V$ must be negative definite) — an arbitrary function without these properties gives no valid stability conclusion, and failure to find a valid $V$ does **not** prove instability (Lyapunov's method gives sufficient, not necessary, conditions when a candidate fails).
- **Overlooking the marginal stability edge case**: treating any bounded-oscillation behavior as unconditionally "stable" without recognizing that strict BIBO stability requires decaying (not merely bounded) response to arbitrary bounded inputs.

**Related Topics**

- Routh-Hurwitz stability criterion (algebraic LTI pole-location test)
- Nyquist plots and criterion (frequency-domain LTI stability test)
- Linearization of nonlinear models (bridge between nonlinear Lyapunov analysis and linear BIBO analysis)
- Newtonian mechanics for robotic systems (source of the pendulum energy function used here)
- Deriving equations of motion for robotic manipulators (nonlinear systems requiring Lyapunov-based analysis)
- LaSalle's invariance principle (extension for asymptotic stability conclusions)
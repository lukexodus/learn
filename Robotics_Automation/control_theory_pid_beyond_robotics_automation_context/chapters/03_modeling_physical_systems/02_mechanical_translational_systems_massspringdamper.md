## Mechanical Translational Systems (Mass-Spring-Damper)

### Purpose and Context

The mass-spring-damper system is the canonical second-order mechanical model in control theory, serving the same pedagogical role for translational systems that the RLC circuit serves for electrical systems. Its transfer function structure — a second-order denominator — is directly analogous to the standard second-order form used to characterize damping ratio, natural frequency, overshoot, and settling time across nearly all control system analysis, regardless of the underlying physical domain.

### System Description and Free-Body Diagram

Consider a mass $m$ connected to a fixed wall via a spring (stiffness $k$) and a damper (viscous friction coefficient $b$), with an external applied force $f(t)$ and displacement $x(t)$ measured from the equilibrium position.

Three forces act on the mass:

- **Spring force** (Hooke's Law, restoring): $F_k = -kx$
- **Damping force** (opposes velocity): $F_b = -b\dot{x}$
- **Applied external force**: $f(t)$

### Deriving the Equation of Motion

Applying Newton's second law ($\sum F = m\ddot x$) to the free body diagram:

$$m\ddot{x}(t) = f(t) - kx(t) - b\dot{x}(t)$$

Rearranged into standard form:

$$m\ddot{x}(t) + b\dot{x}(t) + kx(t) = f(t)$$

This is a linear, constant-coefficient, second-order ordinary differential equation — linear because the spring is assumed ideal (Hookean, $F \propto x$) and the damper ideal (viscous, $F \propto \dot x$). **[Inference]** Real physical springs and dampers exhibit nonlinearities (spring hardening/softening, Coulomb friction, damper saturation) at large displacements or velocities; the linear model is an idealization valid within a bounded operating range, which is standard practice for introductory transfer function derivation.

### Transfer Function Derivation

Taking the Laplace transform of the EOM under zero initial conditions ($x(0) = 0$, $\dot x(0) = 0$):

$$ms^2X(s) + bsX(s) + kX(s) = F(s)$$



$$X(s)\left(ms^2 + bs + k\right) = F(s)$$



$$\boxed{\frac{X(s)}{F(s)} = \frac{1}{ms^2 + bs + k}}$$

This is the open-loop transfer function relating applied force to displacement.

### Standard Second-Order Form Mapping

Dividing through by $m$ puts the transfer function into the canonical control-theory second-order form:

$$\frac{X(s)}{F(s)} = \frac{1/m}{s^2 + \frac{b}{m}s + \frac{k}{m}} = \frac{K\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}$$

Matching coefficients:

$$\omega_n = \sqrt{\frac{k}{m}}, \qquad 2\zeta\omega_n = \frac{b}{m} \implies \zeta = \frac{b}{2\sqrt{mk}}, \qquad K = \frac{1}{k}$$

| Parameter | Physical meaning | Formula |
| --- | --- | --- |
| $\omega_n$ (natural frequency) | Oscillation frequency with **no** damping | $\sqrt{k/m}$ |
| $\zeta$ (damping ratio) | Ratio of actual damping to critical damping | $b/(2\sqrt{mk})$ |
| $K$ (DC gain) | Steady-state displacement per unit force | $1/k$ |

This mapping is the single most important result in this topic: it directly connects physical component values ($m$, $b$, $k$) to control-relevant performance parameters ($\omega_n$, $\zeta$) that determine overshoot, rise time, and settling time via the standard second-order response formulas.

### Damping Regimes

The characteristic equation $ms^2 + bs + k = 0$ has roots:

$$s = \frac{-b \pm \sqrt{b^2 - 4mk}}{2m}$$

| Regime | Condition | Pole location | Response character |
| --- | --- | --- | --- |
| Underdamped | $\zeta < 1$ ($b^2 < 4mk$) | Complex conjugate pair, negative real part | Oscillatory, decaying |
| Critically damped | $\zeta = 1$ ($b^2 = 4mk$) | Repeated real pole | Fastest non-oscillatory return |
| Overdamped | $\zeta > 1$ ($b^2 > 4mk$) | Two distinct real poles | Slow, non-oscillatory |
| Undamped | $\zeta = 0$ ($b = 0$) | Pure imaginary conjugate pair | Sustained oscillation at $\omega_n$ |

### Worked Example: Step Response

Given $m = 1\ \text{kg}$, $b = 4\ \text{N·s/m}$, $k = 20\ \text{N/m}$, subjected to a unit step force $f(t) = u(t)$:

$$\omega_n = \sqrt{20} \approx 4.47\ \text{rad/s}, \qquad \zeta = \frac{4}{2\sqrt{20}} \approx 0.447$$

Since $\zeta < 1$, the system is underdamped. The transfer function:

$$\frac{X(s)}{F(s)} = \frac{1}{s^2+4s+20}$$

Using standard partial fraction expansion for a step-driven second-order system (see the standard $c(t)$ result for underdamped step response), the response settles to a final value of $X(\infty) = 1/k = 0.05\ \text{m}$ (by the final value theorem, confirming the DC gain), with damped oscillation frequency:

$$\omega_d = \omega_n\sqrt{1-\zeta^2} \approx 4.0\ \text{rad/s}$$

**Percent overshoot** (standard formula for underdamped second-order step response):

$$\%OS = e^{-\zeta\pi/\sqrt{1-\zeta^2}} \times 100\% \approx 20.5\%$$

### State-Space Representation

Defining state variables $x_1 = x$ (position), $x_2 = \dot x$ (velocity):

$$\dot{x}_1 = x_2$$



$$\dot{x}_2 = \frac{1}{m}\left(f - bx_2 - kx_1\right) = -\frac{k}{m}x_1 - \frac{b}{m}x_2 + \frac{1}{m}f$$

In matrix form:

$$\begin{bmatrix}\dot x_1\\ \dot x_2\end{bmatrix} = \begin{bmatrix}0 & 1\\ -k/m & -b/m\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix} + \begin{bmatrix}0\\1/m\end{bmatrix}f, \qquad y = \begin{bmatrix}1 & 0\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix}$$

This state-space form is the standard starting point for modern (state feedback, LQR, observer-based) control design, as opposed to the classical transfer-function approach shown above.

### Diagram: System Schematic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220">
<text x="200" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Mass-Spring-Damper System (svg_diagram)</text>
<line x1="30" y1="40" x2="30" y2="180" stroke="black" stroke-width="4" />
<line x1="10" y1="40" x2="30" y2="60" stroke="black" stroke-width="2" />
<line x1="10" y1="60" x2="30" y2="80" stroke="black" stroke-width="2" />
<line x1="10" y1="80" x2="30" y2="100" stroke="black" stroke-width="2" />
<line x1="10" y1="100" x2="30" y2="120" stroke="black" stroke-width="2" />
<line x1="10" y1="120" x2="30" y2="140" stroke="black" stroke-width="2" />
<line x1="10" y1="140" x2="30" y2="160" stroke="black" stroke-width="2" />
<path d="M30,70 L50,70 L55,55 L65,85 L75,55 L85,85 L95,55 L100,70 L120,70" stroke="black" stroke-width="2" fill="none" />
<text x="60" y="45" font-size="13" font-family="sans-serif">k</text>
<rect x="30" y="100" width="60" height="30" fill="none" stroke="black" stroke-width="2" />
<line x1="90" y1="100" x2="90" y2="130" stroke="black" stroke-width="2" />
<text x="60" y="125" font-size="13" font-family="sans-serif">b</text>
<rect x="130" y="60" width="80" height="80" fill="lightgray" stroke="black" stroke-width="2" />
<text x="160" y="105" font-size="16" font-family="sans-serif">m</text>
<line x1="210" y1="100" x2="270" y2="100" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<text x="220" y="90" font-size="13" font-family="sans-serif">f(t)</text>
<line x1="130" y1="170" x2="210" y2="170" stroke="black" stroke-width="1" stroke-dasharray="4" />
<text x="150" y="185" font-size="13" font-family="sans-serif">x(t)</text>
</svg>

### Electromechanical Analogy

The mass-spring-damper system is mathematically isomorphic to a series RLC circuit, which is why control engineers often transfer intuition freely between mechanical and electrical domains:

| Mechanical (translational) | Electrical (series RLC) |
| --- | --- |
| Mass $m$ | Inductance $L$ |
| Damping $b$ | Resistance $R$ |
| Spring stiffness $k$ | Inverse capacitance $1/C$ |
| Force $f(t)$ | Voltage $v(t)$ |
| Velocity $\dot x$ | Current $i(t)$ |

### Common Pitfalls

- **Sign errors in the free-body diagram**: spring and damper forces oppose displacement/velocity, so they enter with negative signs on the force-balance side (or equivalently positive signs when moved to the left with acceleration).
- **Confusing $\zeta$ formula direction**: a **larger** $b$ increases $\zeta$ (more damping), not less — a common transcription error.
- **Assuming small-signal validity holds globally**: the linear spring/damper model breaks down under large deflections; behavior may vary from the linear prediction outside the assumed operating range.

**Related Topics**

- Standard second-order system response (overshoot, settling time, rise time formulas)
- Electromechanical analogies (mechanical-electrical duality)
- Rotational mechanical systems (torsional spring-damper analog)
- State-space representation and controllability/observability
- Partial fraction expansion for system response
- PID control applied to second-order mechanical plants
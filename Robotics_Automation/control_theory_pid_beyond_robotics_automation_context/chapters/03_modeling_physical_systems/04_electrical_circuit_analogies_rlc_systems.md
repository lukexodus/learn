## Electrical Circuit Analogies (RLC Systems)

### Purpose and Context

The series RLC circuit is the electrical-domain counterpart to the mechanical mass-spring-damper and torsional spring-damper-inertia systems already established. Its recurring role in control theory education is to demonstrate that the same second-order mathematics governs wildly different physical domains — this cross-domain equivalence is precisely what allows control engineers to design a controller once (in the Laplace/transfer-function domain) and apply it regardless of whether the underlying plant is mechanical, electrical, hydraulic, or thermal.

### Circuit Description

Consider a series RLC circuit: a resistor $R$, inductor $L$, and capacitor $C$ connected in series, driven by a voltage source $v(t)$, with $i(t)$ the loop current and $v_C(t)$ the voltage across the capacitor as the output of interest.

### Governing Equations from Circuit Laws

**Kirchhoff's Voltage Law (KVL)** around the loop:

$$v(t) = v_R(t) + v_L(t) + v_C(t)$$

Using the constitutive relations for each element:

$$v_R = iR, \qquad v_L = L\frac{di}{dt}, \qquad v_C = \frac{1}{C}\int i\, dt$$



$$v(t) = Ri(t) + L\frac{di(t)}{dt} + \frac{1}{C}\int i(t)\,dt$$

Differentiating once to eliminate the integral, and substituting $i = C\dfrac{dv_C}{dt}$ (capacitor's defining relation), yields the standard second-order ODE in terms of $v_C$:

$$LC\ddot{v}_C(t) + RC\dot{v}_C(t) + v_C(t) = v(t)$$

### Transfer Function Derivation

Laplace transform under zero initial conditions ($v_C(0) = 0$, $i(0) = 0$):

$$LCs^2V_C(s) + RCsV_C(s) + V_C(s) = V(s)$$



$$\boxed{\frac{V_C(s)}{V(s)} = \frac{1}{LCs^2 + RCs + 1} = \frac{1/(LC)}{s^2 + \frac{R}{L}s + \frac{1}{LC}}}$$

### Standard Second-Order Form Mapping

Matching to $\dfrac{K\omega_n^2}{s^2+2\zeta\omega_n s+\omega_n^2}$:

$$\omega_n = \frac{1}{\sqrt{LC}}, \qquad 2\zeta\omega_n = \frac{R}{L} \implies \zeta = \frac{R}{2}\sqrt{\frac{C}{L}}, \qquad K = 1$$

| Parameter | Physical meaning | Formula |
| --- | --- | --- |
| $\omega_n$ | Resonant/natural frequency of the LC pair, undamped | $1/\sqrt{LC}$ |
| $\zeta$ | Damping ratio, set by resistance | $\frac{R}{2}\sqrt{C/L}$ |
| $K$ | DC gain (capacitor fully charges to input voltage) | $1$ |

### The Universal Mechanical-Electrical Analogy

This is the central organizing concept of the topic — every element in the RLC circuit has a direct one-to-one mechanical counterpart, established via matching differential equation structure (this is the **force-voltage analogy**, the standard convention in most control textbooks):

| Electrical (series RLC) | Mechanical (translational) | Mechanical (rotational) |
| --- | --- | --- |
| Voltage $v(t)$ | Force $f(t)$ | Torque $\tau(t)$ |
| Current $i(t)$ | Velocity $\dot x$ | Angular velocity $\dot\theta$ |
| Charge $q(t)$ | Displacement $x$ | Angular displacement $\theta$ |
| Inductance $L$ | Mass $m$ | Inertia $J$ |
| Resistance $R$ | Damping $b$ | Rotational damping $b_t$ |
| Elastance $1/C$ | Spring stiffness $k$ | Torsional stiffness $k_t$ |

The physical justification: inductors oppose *changes* in current (analogous to inertia opposing changes in velocity), resistors dissipate energy proportional to current (analogous to dampers dissipating energy proportional to velocity), and capacitors store energy as a function of accumulated charge (analogous to springs storing energy as a function of accumulated displacement).

**[Inference]** A less commonly taught but equally valid alternative is the **force-current analogy** (using a parallel RLC circuit instead of series), which maps voltage to velocity and current to force; the choice between the two conventions is a matter of textbook tradition rather than physical necessity, but the force-voltage (series) analogy shown here is by far the more prevalent convention in introductory control coursework.

### Damping Regimes (Direct Carryover from Mechanical Case)

Identical classification applies, substituting the electrical $\zeta$ formula:

| Regime | Condition | Circuit behavior |
| --- | --- | --- |
| Underdamped | $\zeta < 1$ | $v_C(t)$ oscillates while charging, ringing before settling |
| Critically damped | $\zeta = 1$ | Fastest charge to final value with no overshoot/ringing |
| Overdamped | $\zeta > 1$ | Slow, sluggish, non-oscillatory charging |

### Worked Example: Step Response of a Series RLC Circuit

Given $R = 2\ \Omega$, $L = 1\ \text{H}$, $C = 0.25\ \text{F}$, driven by a unit step voltage:

$$\omega_n = \frac{1}{\sqrt{(1)(0.25)}} = 2\ \text{rad/s}$$



$$\zeta = \frac{2}{2}\sqrt{\frac{0.25}{1}} = 0.5$$

Since $\zeta < 1$, the capacitor voltage response is underdamped:

$$\%OS = e^{-\zeta\pi/\sqrt{1-\zeta^2}}\times 100\% \approx 16.3\%$$



$$\omega_d = \omega_n\sqrt{1-\zeta^2} = 2\sqrt{0.75} \approx 1.73\ \text{rad/s}$$

The transfer function:

$$\frac{V_C(s)}{V(s)} = \frac{4}{s^2+2s+4}$$

By the final value theorem, $v_C(\infty) = 1$ (matches $K=1$), confirming the capacitor fully charges to the applied step voltage at steady state, as expected since no current flows through $R$ or $L$ once the transient decays (capacitor acts as an open circuit at DC).

### State-Space Representation

With $x_1 = v_C$, $x_2 = \dot v_C = i/C$:

$$\begin{bmatrix}\dot x_1\\\dot x_2\end{bmatrix} = \begin{bmatrix}0 & 1\\ -1/(LC) & -R/L\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix} + \begin{bmatrix}0\\1/(LC)\end{bmatrix}v(t)$$

Alternatively, using $i$ and $v_C$ directly as physically meaningful states (a common convention in circuit-based state-space modeling):

$$\begin{bmatrix}\dot i\\\dot v_C\end{bmatrix} = \begin{bmatrix}-R/L & -1/L\\ 1/C & 0\end{bmatrix}\begin{bmatrix}i\\v_C\end{bmatrix} + \begin{bmatrix}1/L\\0\end{bmatrix}v(t)$$

### Diagram: Series RLC Circuit (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 200">
<text x="150" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Series RLC Circuit (svg_diagram)</text>
<line x1="40" y1="60" x2="40" y2="140" stroke="black" stroke-width="2" />
<text x="10" y="105" font-size="13" font-family="sans-serif">v(t)</text>
<circle cx="40" cy="100" r="18" fill="none" stroke="black" stroke-width="2" />
<text x="33" y="105" font-size="12">+/-</text>
<line x1="40" y1="60" x2="120" y2="60" stroke="black" stroke-width="2" />
<rect x="120" y="50" width="60" height="20" fill="none" stroke="black" stroke-width="2" />
<text x="135" y="45" font-size="13" font-family="sans-serif">R</text>
<line x1="180" y1="60" x2="220" y2="60" stroke="black" stroke-width="2" />
<path d="M220,60 q10,-15 20,0 q10,-15 20,0 q10,-15 20,0" stroke="black" stroke-width="2" fill="none" />
<text x="245" y="45" font-size="13" font-family="sans-serif">L</text>
<line x1="280" y1="60" x2="330" y2="60" stroke="black" stroke-width="2" />
<line x1="330" y1="45" x2="330" y2="75" stroke="black" stroke-width="2" />
<line x1="345" y1="45" x2="345" y2="75" stroke="black" stroke-width="2" />
<text x="325" y="40" font-size="13" font-family="sans-serif">C</text>
<line x1="345" y1="60" x2="400" y2="60" stroke="black" stroke-width="2" />
<line x1="400" y1="60" x2="400" y2="140" stroke="black" stroke-width="2" />
<line x1="400" y1="140" x2="40" y2="140" stroke="black" stroke-width="2" />
<text x="355" y="100" font-size="13" font-family="sans-serif">+ v_C -</text>
<text x="200" y="90" font-size="13" font-family="sans-serif">i(t) →</text>
</svg>

### Diagram: Cross-Domain Equivalence Flow

```mermaid
flowchart TD
    A[Series RLC circuit: KVL] --> B[LC v_C_ddot + RC v_C_dot + v_C = v]
    C[Mass spring damper: Newton] --> D[m x_ddot + b x_dot + k x = f]
    E[Rotational inertia spring damper: Euler] --> F[J theta_ddot + bt theta_dot + kt theta = tau]
    B --> G[Identical second-order canonical form]
    D --> G
    F --> G
    G --> H[Same omega_n, zeta, K analysis applies to all three domains]
```

### Alternative Output: Current as Output

If the output of interest is loop current $i(t)$ rather than $v_C(t)$ (relevant for sensing/actuator circuits):

$$\frac{I(s)}{V(s)} = \frac{Cs}{LCs^2+RCs+1} = \frac{s/L}{s^2 + \frac{R}{L}s + \frac{1}{LC}}$$

Note this has a numerator zero at $s=0$, giving it high-pass-like characteristics — the circuit blocks DC current once the capacitor fully charges, consistent with the physical fact that no steady-state current flows through a charged capacitor branch.

### Common Pitfalls

- **Sign/direction errors in KVL loop equations**: consistent reference direction for $i(t)$ must be maintained across all three constitutive relations.
- **Confusing which analogy convention is in use** (force-voltage vs. force-current) when cross-referencing external material — the mapping direction (voltage↔force vs. voltage↔velocity) differs between the two, and mixing them mid-derivation produces incorrect analog components.
- **Forgetting the reference resistor's dissipative role**: unlike $L$ and $C$, which store energy, $R$ is the sole energy-dissipating (damping) element — misidentifying which component sets $\zeta$ is a frequent conceptual error for students new to the analogy.
- **[Unverified]** Real physical inductors and capacitors carry parasitic resistance and leakage not captured in the ideal $L$, $C$ model; the degree to which this affects a specific derived transfer function depends on component quality and operating frequency range.

**Related Topics**

- Mechanical translational systems (mass-spring-damper) — direct structural analog
- Mechanical rotational systems and moments of inertia — direct structural analog
- Standard second-order system response (overshoot, settling time formulas)
- Operational amplifier circuits as active analog controllers (PID implementation in hardware)
- Impedance-domain circuit analysis and frequency response
- State-space representation and canonical forms
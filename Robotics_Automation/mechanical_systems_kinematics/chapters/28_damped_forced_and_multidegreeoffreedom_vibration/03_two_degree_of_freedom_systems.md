## Two Degree of Freedom Systems


### Overview

A two degree of freedom (2-DOF) system requires exactly two independent coordinates to completely describe its configuration at any instant. Unlike single degree of freedom systems, which vibrate at a single natural frequency, 2-DOF systems possess **two natural frequencies**, each associated with a distinct **mode shape** describing the relative motion pattern of the system's masses at that frequency. The analysis of 2-DOF systems introduces the essential concepts of coupled equations of motion, the mass and stiffness matrices, and modal analysis, which form the conceptual bridge to general multi-degree-of-freedom vibration theory.

### Key Points

- A 2-DOF system has exactly **two natural frequencies** and **two corresponding mode shapes**.
- The equations of motion are generally **coupled**, meaning the motion of one mass influences the other through the connecting stiffness (and/or damping) elements.
- Natural frequencies are found by solving an **eigenvalue problem** derived from the mass and stiffness matrices.
- In free vibration, the system can vibrate purely in one mode shape only if given specific initial conditions matching that mode; otherwise, the general response is a superposition of both modes.

### The Physical Model: Two Masses Connected by Springs

Consider two masses $m_1$ and $m_2$, connected in series by springs $k_1$ (between $m_1$ and a fixed wall) and $k_2$ (between $m_1$ and $m_2$), with displacements $x_1$ and $x_2$ measured from their respective equilibrium positions.

### Diagram: Two-Mass, Two-Spring System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 220">
<text x="280" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Two Degree of Freedom Spring-Mass System (svg_diagram)</text>
<rect x="30" y="70" width="15" height="90" fill="#555" />
<g stroke="#333" stroke-width="1.5">
<line x1="30" y1="75" x2="20" y2="85" />
<line x1="30" y1="90" x2="20" y2="100" />
<line x1="30" y1="105" x2="20" y2="115" />
<line x1="30" y1="120" x2="20" y2="130" />
<line x1="30" y1="135" x2="20" y2="145" />
<line x1="30" y1="150" x2="20" y2="160" />
</g>

<polyline points="45,115 65,100 85,130 105,100 125,130 145,100 165,115" fill="none" stroke="black" stroke-width="2.5" />
<text x="105" y="90" font-size="13" text-anchor="middle">k1</text>

<rect x="165" y="85" width="80" height="60" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="205" y="120" font-size="14" text-anchor="middle" font-weight="bold">m1</text>

<polyline points="245,115 265,100 285,130 305,100 325,130 345,100 365,115" fill="none" stroke="black" stroke-width="2.5" />
<text x="305" y="90" font-size="13" text-anchor="middle">k2</text>

<rect x="365" y="85" width="80" height="60" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="405" y="120" font-size="14" text-anchor="middle" font-weight="bold">m2</text>

<line x1="30" y1="160" x2="460" y2="160" stroke="black" stroke-width="2" />

<line x1="205" y1="175" x2="255" y2="175" stroke="red" stroke-width="2" marker-end="url(#arrow8)" />
<text x="230" y="192" font-size="12" fill="red" text-anchor="middle">x1</text>
<line x1="405" y1="175" x2="455" y2="175" stroke="red" stroke-width="2" marker-end="url(#arrow8)" />
<text x="430" y="192" font-size="12" fill="red" text-anchor="middle">x2</text>
</svg>

### Equations of Motion

Applying Newton's second law to each mass individually:

**For mass $m_1$:** Forces are the restoring force from $k_1$ (proportional to $x_1$) and the force from $k_2$ (proportional to the relative displacement $x_2 - x_1$):

$$m_1\ddot{x}_1 = -k_1 x_1 + k_2(x_2 - x_1)$$



$$m_1\ddot{x}_1 + (k_1+k_2)x_1 - k_2 x_2 = 0$$

**For mass $m_2$:** Only the spring $k_2$ acts on it, resisting relative displacement:

$$m_2\ddot{x}_2 = -k_2(x_2 - x_1)$$



$$m_2\ddot{x}_2 + k_2 x_2 - k_2 x_1 = 0$$

These two equations are **coupled** through the $k_2$ terms — the motion of each mass directly depends on the displacement of the other.

### Matrix Form

The coupled equations can be written compactly in matrix form:

$$\begin{bmatrix} m_1 & 0 \\ 0 & m_2 \end{bmatrix}\begin{Bmatrix} \ddot{x}_1 \\ \ddot{x}_2 \end{Bmatrix} + \begin{bmatrix} k_1+k_2 & -k_2 \\ -k_2 & k_2 \end{bmatrix}\begin{Bmatrix} x_1 \\ x_2 \end{Bmatrix} = \begin{Bmatrix} 0 \\ 0 \end{Bmatrix}$$

or symbolically:

$$[M]\{\ddot{x}\} + [K]\{x\} = \{0\}$$

where $[M]$ is the **mass matrix** (diagonal for this system, since the masses are not directly coupled by inertia) and $[K]$ is the **stiffness matrix** (symmetric, with off-diagonal terms reflecting the coupling spring $k_2$).

### Finding Natural Frequencies: The Eigenvalue Problem

Assuming a synchronous harmonic solution of the form $\{x\} = \{X\}\sin(\omega t)$, where $\{X\} = \{X_1, X_2\}^T$ represents the amplitude ratios (mode shape), substitution into the matrix equation gives:

$$\left([K] - \omega^2[M]\right)\{X\} = \{0\}$$

For a **non-trivial solution** ($\{X\} \neq \{0\}$) to exist, the determinant of the coefficient matrix must vanish:

$$\det\left([K] - \omega^2[M]\right) = 0$$

This is the **characteristic equation** (or frequency equation), whose roots $\omega^2$ are the squared natural frequencies of the system.

### Explicit Characteristic Equation for the Two-Mass System

Expanding the determinant for the two-mass, two-spring system:

$$\det\begin{bmatrix} (k_1+k_2) - m_1\omega^2 & -k_2 \\ -k_2 & k_2 - m_2\omega^2 \end{bmatrix} = 0$$



$$\left[(k_1+k_2)-m_1\omega^2\right]\left[k_2-m_2\omega^2\right] - k_2^2 = 0$$

Expanding:

$$m_1 m_2 \omega^4 - \left[m_1 k_2 + m_2(k_1+k_2)\right]\omega^2 + k_1 k_2 = 0$$

This is a **quadratic equation in $\omega^2$**, yielding two positive roots $\omega_1^2$ and $\omega_2^2$ (the two natural frequencies squared) via the standard quadratic formula:

$$\omega^2 = \dfrac{\left[m_1 k_2 + m_2(k_1+k_2)\right] \pm \sqrt{\left[m_1 k_2 + m_2(k_1+k_2)\right]^2 - 4m_1 m_2 k_1 k_2}}{2m_1 m_2}$$

The two roots $\omega_1$ (lower, first mode) and $\omega_2$ (higher, second mode) are the system's two natural frequencies.

### Mode Shapes

For each natural frequency $\omega_i$, substituting back into $\left([K]-\omega_i^2[M]\right)\{X\}=\{0\}$ allows solving for the **relative amplitude ratio** (mode shape) at that frequency, typically expressed as $r_i = X_2/X_1$ (since the absolute amplitude remains undetermined in a linear eigenvalue problem — only the ratio between coordinates is fixed):

$$r_i = \dfrac{X_2}{X_1}\bigg|_{\omega=\omega_i} = \dfrac{(k_1+k_2)-m_1\omega_i^2}{k_2}$$

**First mode ($\omega_1$, lower frequency):** Typically, both masses move **in the same direction** (in phase), with $r_1 > 0$.

**Second mode ($\omega_2$, higher frequency):** Typically, the masses move **in opposite directions** (out of phase), with $r_2 < 0$.

This in-phase/out-of-phase pattern for the first and second modes is a general and physically intuitive characteristic of two-mass systems connected in series.

### Diagram: Mode Shape Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Mode Shapes of a Two-DOF System (svg_diagram)</text>

<text x="150" y="55" font-size="14" text-anchor="middle" font-weight="bold">Mode 1 (ω1, in-phase)</text>

<line x1="40" y1="100" x2="260" y2="100" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />

<circle cx="90" cy="100" r="12" fill="`#1a5fb4`" />

<text x="90" y="105" font-size="10" text-anchor="middle" fill="white">m1</text>

<circle cx="200" cy="100" r="12" fill="`#1a5fb4`" />

<text x="200" y="105" font-size="10" text-anchor="middle" fill="white">m2</text>

<line x1="90" y1="120" x2="90" y2="145" stroke="red" stroke-width="2" marker-end="url(#arrow9)" />

<line x1="200" y1="120" x2="200" y2="145" stroke="red" stroke-width="2" marker-end="url(#arrow9)" />

<text x="145" y="165" font-size="11" text-anchor="middle">Both masses move together, same direction</text>

<text x="450" y="55" font-size="14" text-anchor="middle" font-weight="bold">Mode 2 (ω2, out-of-phase)</text>

<line x1="340" y1="100" x2="560" y2="100" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />

<circle cx="390" cy="100" r="12" fill="`#c01c28`" />

<text x="390" y="105" font-size="10" text-anchor="middle" fill="white">m1</text>

<circle cx="500" cy="100" r="12" fill="`#c01c28`" />

<text x="500" y="105" font-size="10" text-anchor="middle" fill="white">m2</text>

<line x1="390" y1="120" x2="390" y2="145" stroke="green" stroke-width="2" marker-end="url(#arrow9)" />

<line x1="500" y1="120" x2="500" y2="95" stroke="green" stroke-width="2" marker-end="url(#arrow9r)" />

<text x="445" y="165" font-size="11" text-anchor="middle">Masses move in opposite directions</text>

</svg>

### General Free Vibration Response

The complete free vibration response of the system is a **linear superposition** of both modes, each vibrating at its own natural frequency:

$$x_1(t) = A_1\cos(\omega_1 t - \phi_1) + A_2\cos(\omega_2 t - \phi_2)$$



$$x_2(t) = r_1 A_1\cos(\omega_1 t - \phi_1) + r_2 A_2\cos(\omega_2 t - \phi_2)$$

The four constants ($A_1$, $A_2$, $\phi_1$, $\phi_2$) are determined from the four initial conditions of the system ($x_1(0)$, $x_2(0)$, $\dot{x}_1(0)$, $\dot{x}_2(0)$).

**Special case — pure mode excitation:** If the initial conditions are set to **exactly match one mode shape** (e.g., $x_1(0) = X_1$, $x_2(0) = r_1 X_1$, with zero initial velocity), the system vibrates purely in that single mode at its corresponding natural frequency, with the amplitude ratio between the masses remaining fixed at $r_1$ throughout the motion. Any other set of initial conditions excites **both** modes simultaneously, producing a more complex, generally non-periodic-looking (though still deterministic) combined response — often exhibiting a **beating** pattern when the two natural frequencies are close to each other.

### Diagram: 2-DOF Analysis Procedure

```mermaid
flowchart TD
    A[Define system: masses m1, m2 and springs k1, k2] --> B[Derive coupled equations of motion via Newton's Law or Lagrange]
    B --> C[Assemble Mass Matrix M and Stiffness Matrix K]
    C --> D[Form characteristic equation: det(K - omega^2*M) = 0]
    D --> E[Solve quadratic in omega^2 to get omega_1^2 and omega_2^2]
    E --> F[Substitute each omega_i back to find mode shape ratio r_i = X2/X1]
    F --> G[Construct general solution as superposition of both modes]
    G --> H[Apply four initial conditions: x1_0, x2_0, xdot1_0, xdot2_0]
    H --> I[Obtain complete time response x1(t), x2(t)]
```

### Worked Example

Consider a 2-DOF system with $m_1 = m_2 = 2\ \text{kg}$, $k_1 = 2000\ \text{N/m}$, $k_2 = 1000\ \text{N/m}$.

**Characteristic equation coefficients:**

$$m_1 m_2 = 4, \qquad m_1 k_2 + m_2(k_1+k_2) = 2(1000) + 2(3000) = 2000 + 6000 = 8000$$



$$k_1 k_2 = 2000 \times 1000 = 2{,}000{,}000$$

**Solving the quadratic** $4\omega^4 - 8000\omega^2 + 2{,}000{,}000 = 0$, or equivalently $\omega^4 - 2000\omega^2 + 500{,}000 = 0$:

$$\omega^2 = \dfrac{2000 \pm \sqrt{2000^2 - 4(500{,}000)}}{2} = \dfrac{2000 \pm \sqrt{4{,}000{,}000 - 2{,}000{,}000}}{2} = \dfrac{2000 \pm \sqrt{2{,}000{,}000}}{2}$$



$$\omega^2 = \dfrac{2000 \pm 1414.2}{2}$$



$$\omega_1^2 = \dfrac{2000-1414.2}{2} = 292.9 \quad \Rightarrow \quad \omega_1 = 17.11\ \text{rad/s}$$



$$\omega_2^2 = \dfrac{2000+1414.2}{2} = 1707.1 \quad \Rightarrow \quad \omega_2 = 41.32\ \text{rad/s}$$

**Mode shape ratios:**

$$r_1 = \dfrac{(k_1+k_2)-m_1\omega_1^2}{k_2} = \dfrac{3000 - 2(292.9)}{1000} = \dfrac{3000-585.8}{1000} = 2.414$$



$$r_2 = \dfrac{3000-2(1707.1)}{1000} = \dfrac{3000-3414.2}{1000} = -0.414$$

As expected, $r_1 > 0$ (first mode, in-phase motion, $m_2$ moving with larger amplitude than $m_1$) and $r_2 < 0$ (second mode, out-of-phase motion).

### Torsional Two-Degree-of-Freedom Systems

The identical mathematical framework applies to **torsional** 2-DOF systems, such as two rotating disks of mass moment of inertia $J_1$ and $J_2$ connected by shafts of torsional stiffness $k_{t1}$ and $k_{t2}$:

$$J_1\ddot{\theta}_1 + (k_{t1}+k_{t2})\theta_1 - k_{t2}\theta_2 = 0$$



$$J_2\ddot{\theta}_2 + k_{t2}\theta_2 - k_{t2}\theta_1 = 0$$

with mass matrix replaced by the inertia matrix ($J_1, J_2$) and stiffness matrix built from torsional stiffnesses ($k_{t1}, k_{t2}$), following an identical solution procedure to the translational case.

### Special Case: Undamped Vibration Absorber

A particularly important practical application of 2-DOF theory is the **dynamic vibration absorber**: a secondary mass-spring system ($m_2$, $k_2$) attached to a primary system ($m_1$, $k_1$) that is subjected to an external forcing frequency $\omega$. By tuning the absorber such that $k_2/m_2 = \omega^2$ (the absorber's own natural frequency matches the forcing frequency), the **steady-state amplitude of the primary mass $m_1$ can be reduced to exactly zero** at that specific forcing frequency, since the absorber mass oscillates in exactly the right phase to cancel the net force acting on $m_1$.

**[Inference]** This zero-amplitude result for the primary mass holds precisely only at the exact tuned forcing frequency in the idealized undamped case; the absorber introduces two new resonant peaks (since the combined system is now 2-DOF) on either side of the original resonance, meaning the absorber design must also consider the range of operating frequencies actually experienced, not just the single target frequency, and practical designs often add damping to the absorber to control these new peaks at some cost to the perfect cancellation at the tuned frequency.

### Comparison: SDOF vs. 2-DOF System Characteristics

| Characteristic | Single DOF | Two DOF |
| --- | --- | --- |
| Number of natural frequencies | 1 | 2 |
| Number of mode shapes | Not applicable (single mass moves as a unit) | 2 (each a relative amplitude pattern) |
| Equations of motion | Single, uncoupled | Coupled (generally) |
| General free response | Single sinusoid at $\omega_n$ | Superposition of two sinusoids at $\omega_1, \omega_2$ |
| Possible response pattern | Simple decaying/steady oscillation | Can exhibit beating if $\omega_1 \approx \omega_2$ |

### Conclusion

Two degree of freedom systems introduce the essential conceptual machinery — coupled equations of motion, mass and stiffness matrices, the eigenvalue problem, and mode shapes — that generalizes directly to systems with any number of degrees of freedom. The presence of two distinct natural frequencies, each with its own characteristic mode shape describing the relative motion of the system's masses, marks the fundamental qualitative difference from single degree of freedom behavior, and understanding this simplest multi-mode case provides the necessary foundation for analyzing more complex multi-degree-of-freedom systems, continuous structures, and practical applications such as dynamic vibration absorbers.

**Related Topics**

- Multi-degree-of-freedom systems and matrix eigenvalue methods
- Dynamic vibration absorbers and tuned mass damper design
- Modal analysis and orthogonality of mode shapes
- Torsional vibration of geared and multi-rotor shaft systems
- Forced vibration response of multi-degree-of-freedom systems
## Complex Numbers and the Complex Plane


### Why Complex Numbers Appear in Control Theory

Complex numbers arise naturally in control theory because the roots of a system's characteristic equation — introduced under differential equations for dynamic systems, and shown to be identical to the eigenvalues of the state matrix $A$ under linear algebra for control — are frequently complex rather than purely real, particularly for systems exhibiting oscillatory behavior. The entire apparatus of pole locations, stability regions, and frequency response analysis is built on the complex plane.

### Definition and Basic Form

A **complex number** $z$ is written as:

$$z = \sigma + j\omega$$

where $\sigma$ (the **real part**, $\text{Re}(z)$) and $\omega$ (the **imaginary part**, $\text{Im}(z)$) are real numbers, and $j = \sqrt{-1}$ is the imaginary unit (control and electrical engineering conventionally use $j$ rather than $i$, reserving $i$ for electrical current).

**Complex conjugate**: $\bar{z} = \sigma - j\omega$. For real-coefficient polynomials (which describe every physically realizable system), complex roots always occur in **conjugate pairs** $\sigma \pm j\omega$ — this is why the characteristic-equation table under differential equations for dynamic systems paired complex roots together.

### The Complex Plane

**Key Points**

The complex plane (also called the **s-plane** when representing Laplace-domain quantities) plots $\text{Re}(z)$ on the horizontal axis and $\text{Im}(z)$ on the vertical axis, allowing a complex number to be visualized as a point or vector.

$$z = \sigma + j\omega \quad \longleftrightarrow \quad \text{point } (\sigma, \omega)$$

### Rectangular vs. Polar Form

**Key Points**

Every complex number has two equivalent representations:

**Rectangular (Cartesian) form**: $z = \sigma + j\omega$

**Polar form**: $z = r e^{j\theta} = r(\cos\theta + j\sin\theta)$, where:

- **Magnitude**: $r = |z| = \sqrt{\sigma^2 + \omega^2}$
- **Phase (argument)**: $\theta = \angle z = \arctan\left(\dfrac{\omega}{\sigma}\right)$ (with quadrant correction)

The connection between the two forms is **Euler's formula**:

$$e^{j\theta} = \cos\theta + j\sin\theta$$

Polar form is the natural representation for **frequency response analysis**: evaluating a transfer function $G(s)$ at $s = j\omega$ (pure imaginary axis) produces a complex number whose magnitude $|G(j\omega)|$ and phase $\angle G(j\omega)$ directly become the Bode magnitude and phase plots.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320" font-family="sans-serif">
<text x="250" y="20" font-size="14" font-weight="bold" text-anchor="middle">Rectangular vs. Polar Representation (svg_diagram)</text>
<line x1="60" y1="270" x2="440" y2="270" stroke="black" />
<line x1="250" y1="60" x2="250" y2="290" stroke="black" />
<text x="450" y="274" font-size="11">Re</text>
<text x="255" y="65" font-size="11">Im</text>
<line x1="250" y1="270" x2="370" y2="150" stroke="black" stroke-width="2" marker-end="url(#cp)" />
<circle cx="370" cy="150" r="4" fill="black" />
<text x="380" y="145" font-size="11">z = σ + jω</text>
<line x1="250" y1="270" x2="370" y2="270" stroke="black" stroke-dasharray="3,2" />
<text x="300" y="286" font-size="10">σ = Re(z)</text>
<line x1="370" y1="270" x2="370" y2="150" stroke="black" stroke-dasharray="3,2" />
<text x="378" y="215" font-size="10">ω = Im(z)</text>
<path d="M 285 270 A 35 35 0 0 0 265 245" fill="none" stroke="black" />
<text x="290" y="250" font-size="10">θ</text>
<line x1="250" y1="270" x2="370" y2="150" stroke="black" stroke-width="1" stroke-dasharray="1,0" opacity="0" />
<text x="315" y="200" font-size="10">r = |z|</text>
</svg>

### Complex Arithmetic Relevant to Control

**Key Points**

- **Addition/Subtraction**: performed in rectangular form, component-wise: $(\sigma_1+j\omega_1) \pm (\sigma_2+j\omega_2) = (\sigma_1\pm\sigma_2) + j(\omega_1\pm\omega_2)$.
- **Multiplication**: easiest in polar form — magnitudes multiply, phases add: $r_1e^{j\theta_1} \cdot r_2e^{j\theta_2} = r_1r_2 e^{j(\theta_1+\theta_2)}$. This is precisely why cascading (series) transfer function blocks, $G_1(s)G_2(s)$, combines magnitudes multiplicatively and phases additively on a Bode plot — magnitudes in dB *add* (since $\log$ converts multiplication to addition) and phases add directly.
- **Division**: magnitudes divide, phases subtract: $\dfrac{r_1e^{j\theta_1}}{r_2e^{j\theta_2}} = \dfrac{r_1}{r_2}e^{j(\theta_1-\theta_2)}$.

### Complex Roots and Time-Domain Behavior

**Key Points**

When the characteristic equation of a linear ODE (covered under differential equations for dynamic systems) has a complex conjugate root pair $\lambda = \sigma \pm j\omega$, the corresponding natural-response mode combines exponential and sinusoidal behavior:

$$y(t) = Ce^{\sigma t}\cos(\omega t + \phi)$$

This single formula unifies several previously introduced concepts:

- $\sigma$ (the real part) controls the **envelope**: $\sigma < 0$ gives decaying oscillation, $\sigma > 0$ gives growing oscillation — directly matching the stability table given under linear algebra for control.
- $\omega$ (the imaginary part) is the **damped oscillation frequency** — the rate at which the response actually oscillates.

This is the exact mechanism by which the underdamped case of the mass-spring-damper example (covered under differential equations for dynamic systems, where $b^2 < 4mk$ produced complex roots) generates its characteristic decaying-oscillation step response.

### The s-Plane and Its Regions

**Key Points**

Building on the stability-region diagram introduced under linear algebra for control, the s-plane can be divided into regions with specific time-domain meaning for pole locations $s = \sigma + j\omega$:

| Location | Time-domain meaning |
| --- | --- |
| Left half-plane ($\sigma < 0$) | Stable, decaying response |
| Right half-plane ($\sigma > 0$) | Unstable, growing response |
| Imaginary axis ($\sigma = 0$) | Marginally stable — sustained oscillation (undamped) |
| Origin ($s = 0$) | Pure integration / constant (DC) mode |
| Far from origin (large $|s|$) | Fast dynamics (high natural frequency or rapid decay) |
| Close to origin (small $|s|$) | Slow dynamics |
| On the real axis ($\omega = 0$) | Purely exponential (non-oscillatory) response |
| Off the real axis ($\omega \neq 0$) | Oscillatory response, frequency set by $|\omega|$ |

### Relationship to Natural Frequency and Damping Ratio

**Key Points**

For a standard underdamped second-order system, complex conjugate poles are conventionally written as:

$$s = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$$

where $\omega_n$ is the **natural frequency** and $\zeta$ is the **damping ratio**. This places the poles at a distance $\omega_n$ from the origin, at an angle $\theta = \cos^{-1}(\zeta)$ from the negative real axis — a geometric relationship on the s-plane that is the basis for constant-$\zeta$ and constant-$\omega_n$ design lines used in **root locus** design, a technique for shaping closed-loop pole locations by adjusting controller gain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300" font-family="sans-serif">
<text x="250" y="20" font-size="14" font-weight="bold" text-anchor="middle">Complex Pole Pair: ωn and ζ Geometry (svg_diagram)</text>
<line x1="60" y1="260" x2="440" y2="260" stroke="black" />
<line x1="250" y1="40" x2="250" y2="280" stroke="black" />
<text x="450" y="264" font-size="11">Re</text>
<text x="255" y="45" font-size="11">Im</text>
<line x1="250" y1="260" x2="150" y2="170" stroke="black" stroke-width="2" />
<circle cx="150" cy="170" r="5" fill="black" />
<text x="115" y="160" font-size="10">s = -ζωn + jωn√(1-ζ²)</text>
<line x1="250" y1="260" x2="150" y2="350" stroke="black" stroke-width="2" opacity="0" />
<circle cx="150" cy="350" r="5" fill="black" opacity="0" />
<path d="M 220 260 A 40 40 0 0 0 190 218" fill="none" stroke="black" stroke-dasharray="2,2" />
<text x="205" y="235" font-size="10">θ = cos⁻¹(ζ)</text>

<text x="185" y="220" font-size="10">ωn (radius)</text>

</svg>

### Relevance to PID and Beyond

Complex numbers are the working medium for essentially all classical frequency-domain PID design and analysis: evaluating $G(s)$ or the PID transfer function $C(s) = K_p + K_i/s + K_ds$ at $s=j\omega$ produces the complex-valued frequency response used in Bode and Nyquist plots; the closed-loop pole locations resulting from a chosen $K_p, K_i, K_d$ combination are complex numbers whose position on the s-plane directly predicts overshoot, settling time, and oscillation frequency via the $\zeta$-$\omega_n$ geometry established here. Root locus design — plotting how closed-loop poles migrate through the complex plane as a gain is varied — depends entirely on this geometric and algebraic understanding of complex numbers.

**Related Topics**

- Euler's formula and polar/rectangular conversion
- s-plane pole-zero maps
- Damping ratio and natural frequency
- Root locus design technique
- Bode plot construction from complex frequency response
- Nyquist stability criterion
## Vibration Absorbers and Dynamic Dampers

### Overview

A vibration absorber (also called a dynamic vibration absorber or tuned mass damper) is a secondary mass-spring (and often damper) system attached to a primary vibrating structure for the purpose of reducing the primary structure's vibration amplitude at a specific problematic frequency. By converting a single degree of freedom (SDOF) primary system into an effective two degree of freedom (2-DOF) system, the absorber introduces a counteracting force that can dramatically reduce, or in the idealized undamped case entirely eliminate, the primary mass's response at the tuned frequency.

### Key Points

- The **undamped dynamic vibration absorber** can reduce the primary mass's steady-state amplitude to exactly zero at one specific tuned forcing frequency.
- Adding the absorber converts the original SDOF system into a 2-DOF system, introducing **two new resonant peaks** on either side of the original natural frequency.
- **Damped vibration absorbers** trade some of this peak cancellation for broader effectiveness across a range of frequencies, avoiding excessive amplitude at the new resonant peaks.
- Absorber design requires careful tuning of the secondary mass, stiffness, and (where used) damping to match the specific application's excitation characteristics.

### The Undamped Vibration Absorber Model

Consider a primary system consisting of mass $m_1$ and spring $k_1$, subjected to a harmonic disturbing force $F_0\sin(\omega t)$ at a known, problematic forcing frequency $\omega$. An absorber mass $m_2$ and spring $k_2$ are attached to $m_1$ (not to a separate fixed foundation), forming a 2-DOF system.

### Diagram: Vibration Absorber Configuration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Primary System with Tuned Vibration Absorber (svg_diagram)</text>
<rect x="30" y="140" width="15" height="90" fill="#555" />
<g stroke="#333" stroke-width="1.5">
<line x1="30" y1="145" x2="20" y2="155" />
<line x1="30" y1="160" x2="20" y2="170" />
<line x1="30" y1="175" x2="20" y2="185" />
<line x1="30" y1="190" x2="20" y2="200" />
<line x1="30" y1="205" x2="20" y2="215" />
</g>

<polyline points="45,185 65,170 85,200 105,170 125,200 145,170 165,185" fill="none" stroke="black" stroke-width="2.5" />
<text x="105" y="160" font-size="13" text-anchor="middle">k1</text>

<rect x="165" y="155" width="140" height="60" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="235" y="190" font-size="14" text-anchor="middle" font-weight="bold">m1 (primary)</text>

<line x1="305" y1="185" x2="360" y2="185" stroke="orange" stroke-width="3" marker-end="url(#arrow10)" />
<text x="330" y="170" font-size="12" fill="orange" text-anchor="middle">F0 sin(ωt)</text>

<line x1="30" y1="230" x2="310" y2="230" stroke="black" stroke-width="2" />

<polyline points="200,155 200,135 220,125 200,115 220,105 200,95 200,80" fill="none" stroke="black" stroke-width="2.5" />
<text x="235" y="115" font-size="13">k2</text>

<rect x="170" y="40" width="60" height="40" fill="#f9e79f" stroke="black" stroke-width="2" />
<text x="200" y="65" font-size="12" text-anchor="middle" font-weight="bold">m2</text>
</svg>

### Equations of Motion

$$m_1\ddot{x}_1 + (k_1+k_2)x_1 - k_2 x_2 = F_0\sin(\omega t)$$



$$m_2\ddot{x}_2 + k_2 x_2 - k_2 x_1 = 0$$

Assuming steady-state harmonic solutions $x_1 = X_1\sin(\omega t)$ and $x_2 = X_2\sin(\omega t)$, substitution and solution of the resulting algebraic system yields:

$$X_1 = \dfrac{(k_2 - m_2\omega^2)F_0}{\left[(k_1+k_2-m_1\omega^2)(k_2-m_2\omega^2)\right] - k_2^2}$$



$$X_2 = \dfrac{k_2 F_0}{\left[(k_1+k_2-m_1\omega^2)(k_2-m_2\omega^2)\right] - k_2^2}$$

### The Zero-Amplitude Tuning Condition

Examining the expression for $X_1$, the **numerator vanishes** (giving $X_1 = 0$) whenever:

$$k_2 - m_2\omega^2 = 0 \quad \Rightarrow \quad \omega^2 = \dfrac{k_2}{m_2}$$

This is the defining tuning condition for the undamped vibration absorber: **the absorber's own natural frequency must equal the forcing frequency to be cancelled**:

$$\omega_{absorber} = \sqrt{\dfrac{k_2}{m_2}} = \omega$$

Physically, when tuned this way, the absorber mass $m_2$ oscillates with exactly the amplitude and phase needed to apply a force through spring $k_2$ onto $m_1$ that **exactly cancels** the externally applied force $F_0\sin(\omega t)$ at every instant, leaving the primary mass $m_1$ perfectly stationary in the steady state.

### Absorber Mass Motion at the Tuned Condition

At the exact tuning condition, substituting $\omega^2 = k_2/m_2$ into the $X_2$ expression (with $X_1 = 0$ already established) gives, from the second equation of motion directly:

$$X_2 = -\dfrac{F_0}{k_2}$$

This means the absorber mass itself vibrates with an amplitude determined entirely by the ratio of the disturbing force amplitude to the absorber spring stiffness — the absorber essentially "absorbs" all the motion that would otherwise occur in the primary mass.

### Diagram: Absorber Tuning Concept

```mermaid
flowchart TD
    A[Identify problematic forcing frequency omega on primary system] --> B[Select absorber mass m2 based on space/mass constraints]
    B --> C[Compute required absorber stiffness: k2 = m2 * omega^2]
    C --> D[Attach absorber m2-k2 to primary mass m1]
    D --> E[At steady state, absorber force exactly cancels F0*sin(omega*t) on m1]
    E --> F[Primary mass m1 amplitude reduces to zero at tuned frequency]
    F --> G[Two new resonant peaks appear at omega1 and omega2, flanking original omega_n]
    G --> H{Is operating frequency range narrow and well-controlled?}
    H -- Yes --> I[Undamped absorber often sufficient]
    H -- No, frequency varies or passes through new peaks --> J[Add damping to absorber to limit new peak amplitudes]
```

### The Trade-off: New Resonant Peaks

While the undamped absorber achieves perfect cancellation at the single tuned frequency, attaching the absorber converts the system to 2-DOF, meaning it now has **two natural frequencies** ($\omega_1$ and $\omega_2$) rather than one. These two new resonant peaks flank the original single resonance and can produce **very large amplitudes** if the system is ever operated at or near either of them.

The frequency ratio $\beta = \omega/\omega_n$ (where $\omega_n = \sqrt{k_1/m_1}$, the original primary system's natural frequency) and the **mass ratio** $\mu = m_2/m_1$ govern the spacing between these two new peaks: a larger mass ratio $\mu$ produces greater separation between $\omega_1$ and $\omega_2$ (more favorable, since it moves the new peaks further from the operating frequency), but at the cost of requiring a physically larger and heavier absorber mass — an unavoidable design trade-off, since practical mass ratios are often constrained by space, weight, and cost.

**[Inference]** Typical practical mass ratios in vibration absorber design are often kept relatively small (commonly cited illustrative ranges are on the order of a few percent up to perhaps 20–25% of the primary mass) due to the added weight and cost of the absorber; however, the exact acceptable range is highly application-specific and depends on available space, allowable added mass, and how tightly controlled the excitation frequency is expected to remain in service.

### The Damped Vibration Absorber

To address the risk posed by the two new resonant peaks (particularly important when the excitation frequency is not perfectly constant, or must pass through a range of frequencies during startup/shutdown), a **damping element** $c_2$ is often added in parallel with the absorber spring $k_2$.

**Effect of adding damping to the absorber:**

- The two new resonant peaks are **reduced in height** (less severe amplitude amplification).
- The **perfect zero-amplitude cancellation** at the exact tuned frequency is **lost** — with damping present, $X_1$ can no longer be driven to exactly zero, only to a reduced (but non-zero) minimum.
- The response curve becomes **flatter and more broadband**, providing more modest but more robust vibration reduction across a wider range of operating frequencies, rather than perfect cancellation at only one exact frequency.

This creates a similar trade-off to that seen in general vibration isolation: damping smooths and controls resonant peaks but sacrifices the sharp, ideal performance achievable at a single frequency in the undamped case.

### Optimal Damped Absorber Design (Den Hartog's Approach)

For the case of an undamped primary system with a damped absorber, classical vibration theory (commonly attributed to J.P. Den Hartog's analysis) provides guidance for selecting an **optimal absorber damping ratio** that minimizes the maximum possible amplitude of the primary mass across the entire frequency range, rather than targeting a single frequency for perfect cancellation.

**[Unverified]** The specific closed-form expressions for optimal absorber tuning ratio and optimal damping ratio in the classical Den Hartog formulation depend on the mass ratio $\mu$ and involve specific algebraic relationships; given the complexity and multiple variants of these formulas found in different references, the exact optimal values for a given design should be verified against a specific, authoritative vibration textbook or design reference rather than relied upon from memory alone.

The **general principle**, however, is well established: for a given mass ratio $\mu$, there exists a specific combination of absorber tuning ratio (absorber natural frequency relative to primary natural frequency) and absorber damping ratio that minimizes the worst-case amplitude of the primary mass across all possible operating frequencies — trading perfect single-frequency cancellation for the best possible broadband performance.

### Diagram: Undamped vs. Damped Absorber Response (Conceptual, svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Primary Mass Response: With and Without Absorber Damping (svg_diagram)</text>
<line x1="70" y1="300" x2="560" y2="300" stroke="black" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="300" stroke="black" stroke-width="1.5" />
<text x="560" y="318" font-size="12" text-anchor="end">Forcing frequency ω</text>
<text x="55" y="45" font-size="12" text-anchor="end">X1</text>


<path d="M 90 280 C 150 200, 190 60, 220 50 C 250 60, 280 260, 310 298 C 340 260, 370 60, 400 50 C 430 60, 470 200, 530 280" fill="none" stroke="`#c01c28`" stroke-width="2.5" />

<text x="470" y="70" font-size="11" fill="`#c01c28`">Undamped absorber (sharp peaks, exact zero at tuned freq)</text>



<path d="M 90 285 C 180 220, 250 160, 310 175 C 370 160, 440 220, 530 285" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" stroke-dasharray="6,3" />

<text x="470" y="200" font-size="11" fill="`#1a5fb4`">Damped absorber (flatter, broader, no exact zero)</text>

<line x1="310" y1="40" x2="310" y2="300" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
<text x="310" y="315" font-size="11" text-anchor="middle">Tuned frequency</text>
</svg>

### Worked Example: Undamped Absorber Design

A machine (primary system) has mass $m_1 = 100\ \text{kg}$ and stiffness $k_1 = 400{,}000\ \text{N/m}$, and experiences a problematic forced vibration at $\omega = 63.25\ \text{rad/s}$ (coinciding with its own natural frequency, $\omega_n = \sqrt{400{,}000/100} = 63.25\ \text{rad/s}$ — i.e., the machine is operating at resonance, requiring an absorber).

An absorber with mass ratio $\mu = m_2/m_1 = 0.1$ (10%) is selected:

$$m_2 = 0.1 \times 100 = 10\ \text{kg}$$

**Required absorber stiffness** (tuned to cancel the forcing frequency):

$$k_2 = m_2\omega^2 = 10 \times (63.25)^2 = 10 \times 4000.6 = 40{,}006\ \text{N/m}$$

**Verification of absorber natural frequency:**

$$\omega_{absorber} = \sqrt{\dfrac{k_2}{m_2}} = \sqrt{\dfrac{40{,}006}{10}} = \sqrt{4000.6} = 63.25\ \text{rad/s} \checkmark$$

This matches the forcing frequency, confirming correct tuning. With this absorber in place, the primary mass $m_1$ would theoretically experience zero steady-state amplitude at exactly $\omega = 63.25\ \text{rad/s}$, at the cost of introducing two new resonant frequencies (one below and one above this value) that must be avoided during actual machine operation, particularly during any startup/shutdown frequency sweep through those new peaks.

### Applications of Vibration Absorbers

- **Rotating machinery**: Suppressing vibration at a fixed, known operating speed (e.g., a motor or generator running at constant RPM).
- **Tall structures and bridges**: Large tuned mass dampers are used to mitigate wind-induced or seismic vibration in buildings and pedestrian-induced vibration in bridges, tuned to the structure's dominant natural frequency.
- **Power transmission lines and cables**: Small tuned dampers (such as Stockbridge dampers) are used to reduce wind-induced oscillation (aeolian vibration) in overhead conductors.
- **Automotive and machinery components**: Small tuned absorbers are used to control specific troublesome vibration modes in engine mounts, exhaust systems, and other components with known problematic excitation frequencies.

**[Inference]** The specific design approach (undamped vs. damped, mass ratio selection) in each of these application areas depends heavily on whether the excitation frequency is precisely known and constant (favoring undamped, sharply-tuned absorbers) or variable/uncertain (favoring damped, broadband-optimized absorbers); large civil structure tuned mass dampers, in particular, typically incorporate significant damping due to the broadband and less predictable nature of wind and seismic excitation compared to a machine's fixed rotational speed.

### Limitations and Design Considerations

- **Narrow effective bandwidth (undamped case)**: The undamped absorber is only effective very close to its exact tuning frequency; if the actual excitation frequency drifts from the design value (e.g., due to motor speed variation), effectiveness degrades rapidly, and the system may even pass through one of the newly introduced resonant peaks.
- **Added mass and space**: The absorber represents pure added mass to the system, which may be undesirable in weight-sensitive applications (aerospace, portable equipment) or where space is constrained.
- **Sensitivity to mistuning**: Small errors in absorber mass or stiffness (due to manufacturing tolerance, temperature effects on stiffness, or wear over time) can shift the absorber's natural frequency away from the intended target, degrading performance — a practical consideration often addressed through adjustable or actively-tuned absorber designs in more sophisticated applications.

### Conclusion

Vibration absorbers exploit the coupled dynamics of a two degree of freedom system to counteract vibration at a specific, known forcing frequency, achieving theoretically perfect cancellation of primary mass motion in the idealized undamped case. This performance comes at the cost of introducing two new resonant frequencies flanking the original, which must be carefully considered in the overall operating frequency range of the system. Damped absorbers sacrifice the sharp, perfect cancellation of the undamped design in exchange for more robust, broadband vibration reduction, making the choice between undamped and damped absorber design fundamentally a trade-off between peak performance at a single known frequency versus robustness across a range of operating conditions.

**Related Topics**

- Two degree of freedom systems and coupled equations of motion
- Forced vibration and resonance in single degree of freedom systems
- Vibration isolation and transmissibility
- Tuned mass dampers in civil and structural engineering applications
- Multi-degree-of-freedom systems and modal analysis
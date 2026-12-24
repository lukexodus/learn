## Forced Vibration and Resonance


### Overview

Forced vibration occurs when a mechanical system is subjected to a continuous external excitation, causing it to oscillate at the frequency of that excitation rather than at its own natural frequency. When the excitation frequency approaches the system's natural frequency, the resulting amplitude can grow dramatically — a phenomenon known as **resonance**. Understanding forced vibration response, and particularly the conditions and consequences of resonance, is fundamental to mechanical design, since operating machinery near resonant conditions can lead to excessive vibration amplitude, fatigue failure, or catastrophic structural damage.

### Key Points

- Forced vibration response consists of a **transient** component (which decays due to damping) and a **steady-state** component (which persists at the forcing frequency).
- The steady-state amplitude and phase depend on the **frequency ratio** $r = \omega/\omega_n$ and the **damping ratio** $\zeta$.
- **Resonance** occurs near $r = 1$ (forcing frequency equal to natural frequency), where amplitude is maximized, especially for lightly damped systems.
- Damping plays a critical role in limiting resonant amplitude; without damping, resonance theoretically produces unbounded amplitude growth over time.

### The Forced Vibration Model

Consider a single degree of freedom (SDOF) system with mass $m$, damping coefficient $c$, and stiffness $k$, subjected to a harmonic external force $F(t) = F_0\sin(\omega t)$, where $F_0$ is the force amplitude and $\omega$ is the forcing (excitation) frequency:

$$m\ddot{x} + c\dot{x} + kx = F_0\sin(\omega t)$$

Dividing through by $m$ and introducing the standard parameters $\omega_n = \sqrt{k/m}$ and $\zeta = c/(2m\omega_n)$:

$$\ddot{x} + 2\zeta\omega_n\dot{x} + \omega_n^2 x = \dfrac{F_0}{m}\sin(\omega t)$$

### Diagram: Forced SDOF System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260">
<text x="260" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Forced Vibration of a Damped SDOF System (svg_diagram)</text>
<rect x="40" y="60" width="15" height="150" fill="#555" />
<polyline points="55,100 75,85 95,115 115,85 135,115 155,85 175,115 195,100" fill="none" stroke="black" stroke-width="2.5" />
<text x="120" y="75" font-size="13" text-anchor="middle">k</text>
<line x1="55" y1="170" x2="90" y2="170" stroke="black" stroke-width="2.5" />
<rect x="90" y="155" width="45" height="30" fill="none" stroke="black" stroke-width="2.5" />
<line x1="112" y1="150" x2="112" y2="190" stroke="black" stroke-width="2.5" />
<line x1="135" y1="170" x2="195" y2="170" stroke="black" stroke-width="2.5" />
<text x="115" y="205" font-size="13" text-anchor="middle">c</text>
<rect x="195" y="90" width="90" height="115" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="240" y="150" font-size="15" text-anchor="middle" font-weight="bold">m</text>
<line x1="40" y1="210" x2="380" y2="210" stroke="black" stroke-width="2" />

<line x1="380" y1="145" x2="440" y2="145" stroke="orange" stroke-width="3" marker-end="url(#arrow5)" />
<text x="410" y="130" font-size="12" fill="orange" text-anchor="middle">F0 sin(ωt)</text>
</svg>

### Complete Solution: Transient Plus Steady-State

The complete solution to the forced vibration equation is the sum of two parts:

$$x(t) = x_{transient}(t) + x_{steady-state}(t)$$

**Transient response** ($x_h$): The homogeneous solution to the unforced equation, identical in form to the free-vibration response (decaying exponential, oscillatory if underdamped), which decays to zero over time due to damping and depends on initial conditions.

**Steady-state response** ($x_p$): The particular solution, which persists indefinitely at the forcing frequency $\omega$ (not at $\omega_n$), and is independent of initial conditions.

For most practical engineering purposes — particularly machinery operating continuously — the **steady-state response** is of primary interest, since the transient component dies out after a few cycles (except in very lightly damped systems).

### Steady-State Response Derivation

Assuming a steady-state solution of the form:

$$x_p(t) = X\sin(\omega t - \phi)$$

Substituting into the equation of motion and solving for amplitude $X$ and phase angle $\phi$ yields:

$$X = \dfrac{F_0/k}{\sqrt{(1-r^2)^2 + (2\zeta r)^2}}$$



$$\phi = \tan^{-1}\left(\dfrac{2\zeta r}{1-r^2}\right)$$

where $r = \omega/\omega_n$ is the **frequency ratio**.

### The Magnification Factor

Defining the **static deflection** $\delta_{st} = F_0/k$ (the deflection that would occur if $F_0$ were applied statically), the **dynamic magnification factor** (or amplification factor) $M$ is defined as the ratio of dynamic to static amplitude:

$$M = \dfrac{X}{\delta_{st}} = \dfrac{1}{\sqrt{(1-r^2)^2 + (2\zeta r)^2}}$$

This dimensionless quantity is central to forced vibration analysis, describing how much the dynamic response amplitude exceeds (or falls short of) the static deflection, purely as a function of frequency ratio $r$ and damping ratio $\zeta$.

### Behavior of the Magnification Factor Across Frequency Ranges

**Low frequency region ($r \ll 1$):** $M \approx 1$, meaning the system responds almost statically, moving in phase with the applied force ($\phi \approx 0$).

**Resonance region ($r \approx 1$):** $M$ reaches its **maximum value**, and the response amplitude can become very large, particularly for small $\zeta$. At exactly $r = 1$:

$$M|_{r=1} = \dfrac{1}{2\zeta}$$



$$\phi|_{r=1} = 90°$$

This shows that for lightly damped systems (small $\zeta$), the magnification factor at resonance becomes very large, and in the theoretical limit of **zero damping**, $M \to \infty$ at exact resonance.

**High frequency region ($r \gg 1$):** $M \to 0$, meaning the mass essentially cannot respond fast enough to follow the rapidly oscillating force, and the response amplitude becomes very small, approaching a phase lag of $\phi \approx 180°$ (motion nearly out of phase with the force).

### Peak Magnification and the True Resonant Frequency

The frequency ratio at which $M$ reaches its **true maximum** (the peak of the magnification curve) is not exactly at $r = 1$, but slightly below it, at:

$$r_{peak} = \sqrt{1-2\zeta^2}$$

with corresponding peak magnification value:

$$M_{max} = \dfrac{1}{2\zeta\sqrt{1-\zeta^2}}$$

**[Inference]** For small damping ratios (typically $\zeta < 0.1$), the distinction between $r=1$ and $r_{peak}$ is numerically minor, and the approximation $M_{max} \approx 1/(2\zeta)$ at $r \approx 1$ is commonly used in practice; for larger damping ratios, the exact peak location and value should be used to avoid meaningful error.

### Diagram: Magnification Factor vs. Frequency Ratio (Conceptual, svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Magnification Factor vs. Frequency Ratio (svg_diagram)</text>
<line x1="70" y1="330" x2="560" y2="330" stroke="black" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="330" stroke="black" stroke-width="1.5" />
<text x="560" y="350" font-size="12" text-anchor="end">r = ω/ωn</text>
<text x="55" y="45" font-size="12" text-anchor="end">M</text>
<line x1="315" y1="40" x2="315" y2="330" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />
<text x="315" y="345" font-size="11" text-anchor="middle">r = 1</text>


<path d="M 70 300 C 200 280, 280 100, 315 55 C 350 100, 420 280, 560 320" fill="none" stroke="`#c01c28`" stroke-width="2.5" />

<text x="360" y="70" font-size="11" fill="`#c01c28`">ζ = 0.05 (low damping)</text>



<path d="M 70 300 C 200 285, 270 190, 315 160 C 360 190, 430 280, 560 320" fill="none" stroke="`#e5a50a`" stroke-width="2.5" />

<text x="400" y="200" font-size="11" fill="`#e5a50a`">ζ = 0.25 (moderate)</text>



<path d="M 70 300 C 200 290, 280 270, 315 260 C 360 270, 430 290, 560 320" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />

<text x="400" y="280" font-size="11" fill="`#1a5fb4`">ζ = 0.7 (high damping)</text>

<text x="70" y="315" font-size="11">M=1</text>

</svg>

### Phase Angle Behavior

The phase angle $\phi$ describes the lag between the applied force and the resulting displacement response:

- At $r \ll 1$: $\phi \approx 0°$ — displacement is nearly in phase with force (stiffness-dominated response).
- At $r = 1$ (resonance): $\phi = 90°$ — displacement lags force by exactly a quarter cycle, **regardless of damping ratio** (this is a distinctive and diagnostically useful feature of resonance).
- At $r \gg 1$: $\phi \to 180°$ — displacement is nearly out of phase with force (mass-dominated, inertia-controlled response).

The fact that phase lag equals exactly $90°$ at resonance, independent of $\zeta$, provides a practical experimental method for identifying the resonant frequency of a system: sweep the forcing frequency and identify the point where the response phase lag crosses $90°$.

### Role of Damping in Limiting Resonant Amplitude

Since $M_{max} \approx 1/(2\zeta)$ near resonance, damping ratio has a direct and dramatic effect on peak response amplitude:

| Damping Ratio $\zeta$ | Approximate $M_{max}$ |
| --- | --- |
| 0.01 | 50 |
| 0.05 | 10 |
| 0.10 | 5 |
| 0.20 | 2.5 |
| 0.50 | 1.15 |
| 0.707 | 1.0 (approx.) |

**[Inference]** At $\zeta = 1/\sqrt{2} \approx 0.707$, the magnification factor curve becomes monotonically decreasing with no resonant peak above the static value at all — this specific damping ratio is a recognized threshold in vibration isolation theory, beyond which no dynamic amplification occurs at any frequency.

This table illustrates why even a small amount of damping dramatically reduces resonant amplitude — increasing $\zeta$ from 0.01 to 0.10 reduces the theoretical peak magnification by a factor of 10, underscoring why damping (even modest amounts) is critical in machinery and structural design to avoid destructive resonant amplitudes.

### Diagram: Forced Vibration Response Determination Workflow

```mermaid
flowchart TD
    A[Define system: m, k, c and forcing F0*sin(omega*t)] --> B[Compute natural frequency omega_n = sqrt(k/m)]
    B --> C[Compute damping ratio zeta = c / (2*sqrt(k*m))]
    C --> D[Compute frequency ratio r = omega / omega_n]
    D --> E[Compute magnification factor M using r and zeta]
    E --> F[Compute steady-state amplitude X = (F0/k) * M]
    F --> G[Compute phase angle phi]
    G --> H{Is r close to 1?}
    H -- Yes --> I[Resonance condition: amplitude near maximum, phi approx 90 degrees]
    H -- No --> J[Off-resonance: amplitude governed by static or inertia-dominated regime]
```

### Worked Example

A machine of mass $m = 50\ \text{kg}$ is mounted on a support with stiffness $k = 200{,}000\ \text{N/m}$ and damping coefficient $c = 800\ \text{N·s/m}$. It is subjected to a harmonic force of amplitude $F_0 = 500\ \text{N}$ at forcing frequency $\omega = 60\ \text{rad/s}$.

**Natural frequency:**

$$\omega_n = \sqrt{\dfrac{200{,}000}{50}} = \sqrt{4000} = 63.25\ \text{rad/s}$$

**Damping ratio:**

$$\zeta = \dfrac{c}{2\sqrt{km}} = \dfrac{800}{2\sqrt{200{,}000 \times 50}} = \dfrac{800}{2\sqrt{10{,}000{,}000}} = \dfrac{800}{6324.6} = 0.1265$$

**Frequency ratio:**

$$r = \dfrac{\omega}{\omega_n} = \dfrac{60}{63.25} = 0.9486$$

**Magnification factor:**

$$M = \dfrac{1}{\sqrt{(1-0.9486^2)^2 + (2 \times 0.1265 \times 0.9486)^2}} = \dfrac{1}{\sqrt{(1-0.8998)^2 + (0.2400)^2}}$$



$$M = \dfrac{1}{\sqrt{(0.1002)^2 + (0.2400)^2}} = \dfrac{1}{\sqrt{0.01004 + 0.0576}} = \dfrac{1}{\sqrt{0.06764}} = \dfrac{1}{0.2601} = 3.845$$

**Static deflection:**

$$\delta_{st} = \dfrac{F_0}{k} = \dfrac{500}{200{,}000} = 0.0025\ \text{m} = 2.5\ \text{mm}$$

**Steady-state amplitude:**

$$X = M \times \delta_{st} = 3.845 \times 2.5 = 9.61\ \text{mm}$$

This example demonstrates a system operating close to resonance ($r = 0.9486$, near 1), resulting in a dynamic response nearly **4 times** the static deflection — illustrating why avoiding sustained operation near $r = 1$ is a key design consideration.

### Force Transmissibility

A related and practically important quantity is **transmissibility** ($T_r$), which describes the fraction of the applied force amplitude that is transmitted through the system to its supporting foundation — critical in vibration isolation design:

$$T_r = \dfrac{F_{transmitted}}{F_0} = \sqrt{\dfrac{1+(2\zeta r)^2}{(1-r^2)^2+(2\zeta r)^2}}$$

**Key isolation design insight:** Effective vibration isolation (where transmitted force is less than applied force, $T_r < 1$) is only achieved when $r > \sqrt{2}$ — that is, the forcing frequency must exceed the natural frequency by a factor of at least $\sqrt{2}$. Operating in the region $r < \sqrt{2}$ (including resonance) always results in amplification of transmitted force ($T_r > 1$), regardless of damping.

### Practical Consequences of Resonance

Sustained operation at or near resonance can produce:

- Excessive vibration amplitudes leading to accelerated **fatigue damage** and reduced component life.
- Increased **noise** generation from vibrating structures and components.
- Loosening of fasteners, bearing wear, and secondary component failures due to sustained high-amplitude cyclic loading.
- In severe, poorly damped cases, potential for structural failure if resonant amplitude is not limited by damping, nonlinear effects, or design avoidance of the resonant frequency range.

**[Inference]** Whether resonance leads to actual structural failure in a given application depends on the specific system's damping, material fatigue limits, operating duration near resonance, and structural design margins; resonance amplification alone does not guarantee failure, but represents a significantly elevated risk condition that engineering design generally seeks to avoid or mitigate.

### Design Strategies to Avoid or Mitigate Resonance

- **Frequency separation**: Design the system's natural frequency to be well away from expected operating (forcing) frequencies, typically with a safety margin (e.g., $\omega_n$ at least 20-30% away from $\omega$, though specific margins vary by application and standard).
- **Increase damping**: Adding damping elements directly reduces peak resonant amplitude, as shown by the inverse relationship $M_{max} \approx 1/(2\zeta)$.
- **Vibration isolators**: Use isolation mounts designed to operate in the $r > \sqrt{2}$ regime, reducing transmitted force/vibration to the supporting structure.
- **Dynamic vibration absorbers**: Add a secondary tuned mass-spring system to counteract vibration at a specific problematic frequency (addressed in more advanced multi-degree-of-freedom vibration topics).

### Conclusion

Forced vibration response is governed by the interplay between the forcing frequency, the system's natural frequency, and its damping ratio, captured concisely through the frequency ratio $r$ and the dimensionless magnification factor $M$. Resonance — occurring as $r$ approaches unity — represents the condition of maximum dynamic amplification, with response amplitude potentially reaching many times the static deflection in lightly damped systems. Because damping has such a direct and powerful effect on limiting resonant amplitude, and because frequency separation and isolation strategies can prevent resonant conditions from occurring at all, understanding the forced vibration response curve is essential to the safe and reliable design of virtually all rotating and reciprocating machinery, as well as structures subject to periodic loading.

**Related Topics**

- Damped free vibration and damping ratio determination
- Vibration isolation and transmissibility design
- Dynamic vibration absorbers and tuned mass dampers
- Rotating unbalance and base excitation as sources of forced vibration
- Multi-degree-of-freedom forced vibration and modal superposition
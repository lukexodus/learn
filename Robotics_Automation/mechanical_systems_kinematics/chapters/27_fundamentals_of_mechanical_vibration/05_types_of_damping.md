## Types of Damping


### Overview

Damping refers to any mechanism by which mechanical energy is dissipated from a vibrating system, causing oscillation amplitude to decrease over time. While viscous damping is the most mathematically convenient and widely used model in vibration analysis, real mechanical systems dissipate energy through several physically distinct mechanisms, each with a different mathematical relationship between the damping force and the system's motion. Understanding these different damping types is essential for accurately modeling real-world vibrating systems, since the choice of damping model significantly affects predicted amplitude decay, resonance behavior, and energy loss per cycle.

### Key Points

- **Viscous damping** produces a resisting force proportional to velocity and is the standard model in classical vibration theory due to its mathematical tractability.
- **Coulomb (dry friction) damping** produces a constant-magnitude resisting force independent of velocity magnitude, dependent only on velocity direction.
- **Structural (hysteretic) damping** arises from internal material friction and produces energy loss proportional to displacement amplitude rather than velocity.
- **Fluid damping** (including aerodynamic/hydrodynamic drag) can be linear (viscous-like) or nonlinear (velocity-squared), depending on flow regime.
- Each damping type produces a distinctly different amplitude decay pattern in free vibration, allowing identification from experimental decay traces.

### Viscous Damping

Viscous damping is the most commonly assumed damping mechanism in vibration analysis, in which the damping force is directly proportional to the instantaneous velocity of the vibrating mass:

$$F_d = c\dot{x}$$

where $c$ is the viscous damping coefficient (units: N·s/m), and the force always opposes the direction of velocity.

**Physical origin:** Viscous damping physically arises from motion through a fluid medium at low Reynolds number (laminar flow), such as a piston moving through oil in a dashpot, or from designed damping elements (shock absorbers, dampers) engineered to approximate this linear force-velocity relationship.

**Governing equation of motion (SDOF, free vibration):**

$$m\ddot{x} + c\dot{x} + kx = 0$$

**Amplitude decay characteristic:** For an underdamped viscous system, amplitude decays **exponentially** with time:

$$X(t) = X_0 e^{-\zeta\omega_n t}$$

This exponential envelope is the basis for the logarithmic decrement method of damping ratio determination, since the ratio of successive peak amplitudes remains constant throughout the decay.

**Why viscous damping dominates classical theory:** The linear force-velocity relationship results in a linear, constant-coefficient differential equation, which is exactly solvable in closed form — this mathematical convenience is the primary reason viscous damping is the default assumption in introductory and much of advanced vibration analysis, even when the true physical damping mechanism is not strictly viscous.

### Coulomb (Dry Friction) Damping

Coulomb damping arises from **dry sliding friction** between two contacting surfaces, such as at a sliding joint, guide rail, or unlubricated bearing surface. The friction force has **constant magnitude**, determined by the normal force and the coefficient of kinetic friction, and always acts **opposite to the direction of velocity**:

$$F_d = \mu N \, \text{sgn}(\dot{x})$$

where $\mu$ is the coefficient of kinetic friction, $N$ is the normal contact force, and $\text{sgn}(\dot{x})$ is the sign function (+1 or −1 depending on velocity direction).

**Governing equation of motion:** Because the friction force switches sign at each velocity reversal, the equation of motion must be written and solved piecewise for each half-cycle:

$$m\ddot{x} + kx = -\mu N \, \text{sgn}(\dot{x})$$

**Amplitude decay characteristic:** Unlike viscous damping's exponential decay, Coulomb damping produces a **linear** amplitude decay, with successive peak amplitudes decreasing by a **constant amount** (not a constant ratio) each half-cycle:

$$X_{i+1} = X_i - \dfrac{4\mu N}{k}$$

This linear decay continues until the amplitude becomes small enough that the spring restoring force can no longer overcome static friction, at which point the mass stops permanently — often not exactly at the equilibrium position, but within a **dead zone** of width $2\mu N/k$ around equilibrium.

**Distinctive feature:** The natural frequency of oscillation in Coulomb-damped free vibration remains **equal to the undamped natural frequency** ($\omega_n = \sqrt{k/m}$) throughout the decay — unlike viscous damping, where the damped frequency $\omega_d$ is always slightly less than $\omega_n$. This is a key diagnostic feature distinguishing Coulomb damping from viscous damping in experimental data.

### Structural (Hysteretic) Damping

Structural damping, also called hysteretic or solid damping, arises from **internal friction within the material itself** as it is cyclically strained — energy is dissipated through microscopic friction between crystal planes, grain boundaries, or internal molecular rearrangement, visible macroscopically as a **hysteresis loop** in the stress-strain (or force-displacement) curve.

**Key characteristic:** Unlike viscous damping (where dissipated energy per cycle depends on frequency), the energy dissipated per cycle in structural damping is found experimentally to be **proportional to the square of displacement amplitude but essentially independent of frequency**:

$$\Delta E = \pi h k X^2$$

where $h$ is the **structural damping coefficient** (also called the hysteretic damping constant), $k$ is stiffness, and $X$ is displacement amplitude.

**Equivalent viscous damping representation:** Because structural damping's frequency-independence does not fit naturally into the standard viscous damping framework (where energy loss per cycle scales with frequency), it is common practice to define an **equivalent viscous damping coefficient** $c_{eq}$ that dissipates the same energy per cycle at a given forcing frequency $\omega$:

$$c_{eq} = \dfrac{h k}{\omega}$$

This equivalence is typically applied in the context of **forced vibration analysis** (particularly at or near resonance, where the equivalence is most meaningful), allowing structural damping to be incorporated into standard SDOF forced-vibration formulas via the substitution $c \rightarrow c_{eq}$.

**[Inference]** The equivalent viscous damping approach for structural damping is an approximation strictly valid for steady-state harmonic response at a single frequency; applying it directly to free-vibration decay or broadband/transient response requires caution, since the underlying frequency-independence assumption does not translate cleanly outside the steady-state harmonic context.

### Fluid (Velocity-Squared) Damping

At higher velocities or in turbulent flow regimes, fluid resistance (aerodynamic or hydrodynamic drag) no longer follows the linear viscous relationship but instead becomes proportional to the **square of velocity**:

$$F_d = c_d \dot{x}^2 \, \text{sgn}(\dot{x})$$

where $c_d$ is a drag-related coefficient dependent on fluid density, drag coefficient, and reference area.

**Physical origin:** This behavior is characteristic of **turbulent flow** conditions (high Reynolds number), such as air resistance on a rapidly moving structure, or fluid drag on an object moving through water or air at speed — as opposed to the laminar-flow assumption underlying linear viscous damping.

**Amplitude decay characteristic:** Velocity-squared damping produces an amplitude decay that is neither purely exponential (as in viscous damping) nor purely linear (as in Coulomb damping), but follows an intermediate pattern where the amplitude decreases more rapidly at high amplitudes (high velocity) and more gradually as amplitude (and velocity) diminishes. **[Unverified]** The precise closed-form decay expression for velocity-squared damping is more mathematically involved than the viscous or Coulomb cases and is often addressed using energy-balance or equivalent-linearization techniques rather than an exact closed-form solution.

### Comparison Table: Damping Types

| Damping Type | Force Law | Energy Loss/Cycle | Amplitude Decay Pattern | Frequency Shift |
| --- | --- | --- | --- | --- |
| Viscous | $F_d = c\dot{x}$ | $\propto \omega X^2$ | Exponential (constant ratio) | $\omega_d < \omega_n$ |
| Coulomb (dry friction) | $F_d = \mu N \,\text{sgn}(\dot{x})$ | $\propto X$ (per cycle, roughly) | Linear (constant amount) | None ($\omega_d = \omega_n$) |
| Structural (hysteretic) | Equivalent $c_{eq} = hk/\omega$ | $\propto X^2$, independent of $\omega$ | Approximately exponential (via equivalent viscous model) | Approximately none (model-dependent) |
| Fluid (velocity-squared) | $F_d = c_d\dot{x}^2\text{sgn}(\dot{x})$ | Complex, amplitude-dependent | Faster than linear, slower than pure exponential at high amplitude | Amplitude-dependent |

### Diagram: Damping Type Identification from Decay Pattern

```mermaid
flowchart TD
    A[Observe free-decay amplitude envelope from test data] --> B{Decay pattern shape?}
    B -- Amplitude ratio between peaks is constant --> C[Viscous damping likely: exponential envelope]
    B -- Amplitude decreases by constant increment per cycle --> D[Coulomb dry-friction damping likely: linear envelope]
    B -- Motion stops abruptly within a dead band near equilibrium --> D
    B -- Decay independent of forcing frequency, energy loss scales with X^2 --> E[Structural/hysteretic damping likely]
    B -- Rapid decay at large amplitude, slower decay at small amplitude --> F[Velocity-squared fluid damping likely]
    C --> G[Check: does damped frequency omega_d differ slightly from omega_n?]
    D --> H[Check: does natural frequency remain constant throughout decay?]
```

### Diagram: Comparative Envelope Shapes (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340">
<text x="310" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Amplitude Envelope Shapes by Damping Type (svg_diagram)</text>

<line x1="60" y1="300" x2="580" y2="300" stroke="black" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="300" stroke="black" stroke-width="1.5" />
<text x="580" y="318" font-size="12" text-anchor="end">Cycle number</text>
<text x="45" y="55" font-size="12" text-anchor="end">Amplitude</text>


<path d="M 70 70 Q 200 110, 300 170 Q 400 220, 500 255 Q 540 268, 570 278" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />

<text x="500" y="248" font-size="11" fill="`#1a5fb4`">Viscous (exponential)</text>


<line x1="70" y1="70" x2="330" y2="290" stroke="#c01c28" stroke-width="2.5" />
<text x="200" y="200" font-size="11" fill="#c01c28">Coulomb (linear)</text>


<path d="M 70 90 Q 220 130, 330 175 Q 450 220, 560 245" fill="none" stroke="`#26a269`" stroke-width="2.5" stroke-dasharray="6,3" />

<text x="420" y="215" font-size="11" fill="`#26a269`">Structural (approx. exponential)</text>



<path d="M 70 60 Q 130 160, 200 220 Q 300 265, 400 280 Q 480 288, 560 292" fill="none" stroke="`#9141ac`" stroke-width="2.5" stroke-dasharray="2,4" />

<text x="380" y="270" font-size="11" fill="`#9141ac`">Velocity-squared (fast then slow)</text>

</svg>

### Worked Example: Distinguishing Damping Type from Decay Data

A free-vibration test on a mechanical system records the following successive peak amplitudes: $10.0, 8.5, 7.0, 5.5, 4.0\ \text{mm}$.

**Check for constant ratio (viscous):**

$$8.5/10.0 = 0.85, \quad 7.0/8.5 = 0.824, \quad 5.5/7.0 = 0.786, \quad 4.0/5.5 = 0.727$$

The ratio is **not constant** — it decreases progressively.

**Check for constant decrement (Coulomb):**

$$10.0 - 8.5 = 1.5, \quad 8.5 - 7.0 = 1.5, \quad 7.0 - 5.5 = 1.5, \quad 5.5 - 4.0 = 1.5$$

The decrement **is constant** at 1.5 mm per cycle, strongly indicating **Coulomb (dry friction) damping** rather than viscous damping, since a true viscous system would show a constant *ratio*, not a constant *difference*, between successive peaks.

### Combined and Real-World Damping

In practice, most real mechanical systems exhibit a **combination** of damping mechanisms simultaneously — for example, a machine may have viscous damping from a lubricated bearing, Coulomb damping from an unlubricated sliding guide, and structural damping inherent to the material of its frame, all acting together. **[Inference]** In such combined cases, engineers commonly characterize the overall system using an **equivalent viscous damping ratio**, determined experimentally (often via logarithmic decrement or half-power bandwidth methods applied to the dominant observed behavior), rather than attempting to separate and individually quantify each contributing mechanism, since isolating individual damping sources in a real assembled system is often impractical.

### Conclusion

While viscous damping remains the standard mathematical model in vibration theory due to its analytical tractability, real mechanical systems dissipate energy through multiple physically distinct mechanisms — Coulomb dry friction, internal structural hysteresis, and velocity-squared fluid drag among them — each producing a characteristically different amplitude decay pattern. Correctly identifying the dominant damping mechanism from experimental free-decay data (via the shape of the amplitude envelope) is essential for building an accurate vibration model, since applying the wrong damping assumption can lead to significant errors in predicted decay rate, resonance amplitude, and overall dynamic response.

**Related Topics**

- Damped free vibration and the underdamped, critically damped, and overdamped regimes
- Logarithmic decrement and its use in viscous damping ratio determination
- Equivalent viscous damping and the half-power bandwidth method
- Forced vibration response and resonance amplification with different damping models
- Energy dissipation and hysteresis loops in cyclic material loading
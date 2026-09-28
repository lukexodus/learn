## Cogging Torque and Torque Ripple

### Overview

Cogging torque and torque ripple are the two principal categories of unwanted torque variation in permanent magnet machines, both degrading smoothness of motion but arising from distinct physical mechanisms: cogging torque exists even with zero stator current, purely from magnetic geometry, while torque ripple arises from the interaction of commutation strategy and current waveform with the machine's back-EMF, as introduced under BLDC Motor Construction and Principles and Trapezoidal and Sinusoidal Commutation. This document develops both phenomena in detail, along with the principal mitigation techniques used in machine design and drive control.

### Cogging Torque: Physical Origin

**Key Points**

- Cogging torque arises from the tendency of the rotor's permanent magnets to align with positions of minimum magnetic reluctance in the stator structure — specifically, the rotor "prefers" angular positions where magnet flux passes through stator teeth rather than across slot openings, since slot openings represent a locally higher-reluctance air gap.
- This preference exists purely from magnetic energy minimization and requires no stator current whatsoever; a permanent-magnet motor exhibits cogging torque even fully de-energized, simply from manually rotating the shaft by hand (perceptible as a subtle "notchy" or "detent" feel).
- The number of cogging torque cycles per mechanical revolution is determined by the least common multiple relationship between the number of stator slots and the number of rotor poles — a higher LCM generally produces more, smaller-amplitude cogging cycles per revolution, and certain slot/pole combinations are deliberately chosen in machine design specifically to maximize this LCM and thereby minimize cogging amplitude.

### Cogging Torque: Mathematical Characterization

Cogging torque can be expressed as a Fourier series in mechanical rotor angle $\theta_m$:

$$T_{cog}(\theta_m) = \sum_{k=1}^{\infty} T_k \sin(k N_c \theta_m + \phi_k)$$

where $N_c$ is the number of cogging cycles per mechanical revolution (determined by the slot/pole LCM relationship above), and $T_k$, $\phi_k$ are the amplitude and phase of each harmonic term. In practice, the fundamental term ($k=1$) typically dominates the total cogging torque magnitude.

### Torque Ripple: Distinguishing from Cogging Torque

**Key Points**

- Torque ripple, as introduced under BLDC Motor Construction and Principles, arises from the mismatch between actual back-EMF waveform shape and the applied current waveform under load — it is current-dependent and vanishes (in principle) only if current and back-EMF are perfectly matched in shape and phase.
- Cogging torque is present with zero current and is purely a function of rotor position; torque ripple is present only when current flows and depends on both rotor position and the specific commutation/current waveform strategy in use.
- Total measured torque variation in an operating motor is the superposition of both effects: $T_{total}(\theta_m) = T_{cog}(\theta_m) + T_{ripple}(\theta_m, i)$, and distinguishing their relative contributions is a standard step in torque-quality diagnosis and mitigation design.

### Diagram: Cogging Torque vs. Current-Dependent Torque Ripple

```mermaid
flowchart TD
    A[Total Torque Variation] --> B[Cogging Torque]
    A --> C[Current-Dependent Torque Ripple]
    B --> D["Present at Zero Current<br/>Function of Rotor Position Only<br/>Cause: Slot/Magnet Reluctance Variation"]
    C --> E["Present Only Under Current<br/>Function of Position AND Current Waveform<br/>Cause: Back-EMF / Current Mismatch"]
    D --> F[Mitigated via Machine Design:<br/>Skewing, Slot/Pole Selection, Magnet Shaping]
    E --> G[Mitigated via Drive Control:<br/>Sinusoidal FOC, Harmonic Current Injection]
```

### Cogging Torque Mitigation: Machine Design Techniques

**Key Points**

- **Rotor or stator skewing**: magnets (or stator laminations) are angled slightly along the machine's axial length rather than running straight, so that at any instant different axial slices of the machine are at different relative slot/magnet positions — the cogging torque contributions from each slice partially cancel when summed axially, directly analogous in purpose to the induction motor rotor bar skewing discussed under Induction Motor Construction and Operation.
- **Slot/pole number selection**: choosing slot and pole counts with a high least-common-multiple relationship (e.g., fractional-slot winding configurations) increases the number of cogging cycles per revolution while reducing each cycle's amplitude, since a larger number of smaller-amplitude ripples generally has lower peak-to-peak cogging torque than a smaller number of larger-amplitude ones for comparable total magnetic energy variation.
- **Magnet pole-arc optimization**: adjusting the angular width of each magnet relative to the pole pitch (rather than using a full 180° electrical pole arc) can reduce the harmonic content driving cogging torque, at some trade-off against back-EMF magnitude and waveform shape.
- **Auxiliary/dummy slots or notches**: adding extra, unwound slots or notches to the stator or rotor specifically to disrupt the periodic reluctance pattern, reducing cogging amplitude at the cost of added manufacturing complexity and slightly reduced usable winding area.
- **Magnet segmentation and shaping**: shaping magnets with a sinusoidal or stepped pole-arc profile, rather than simple rectangular blocks, smooths the flux density transition at magnet edges, directly reducing the reluctance variation that produces cogging.

### Torque Ripple Mitigation: Drive Control Techniques

**Key Points**

- **Sinusoidal (FOC) commutation**: as established under Trapezoidal and Sinusoidal Commutation, matching sinusoidal current to sinusoidal back-EMF theoretically produces constant instantaneous torque, making this the primary control-level mitigation for commutation-related torque ripple.
- **Harmonic current injection**: deliberately adding calculated current harmonics (beyond the fundamental sinusoidal component) to compensate for known back-EMF waveform imperfections or residual cogging torque, effectively pre-distorting the current command to cancel the specific torque ripple harmonics measured or modeled for a given motor.
- **Iterative learning control (ILC) / repetitive control**: since cogging torque and much residual ripple are periodic and synchronized to rotor position, control algorithms that learn and compensate for the repeating error pattern over successive revolutions can progressively reduce steady-state ripple beyond what feedforward compensation alone achieves.
- **Current loop bandwidth and sensor resolution**: higher-bandwidth current control and higher-resolution position feedback (per Field-Oriented Control Basics) both improve the drive's ability to track rapidly varying reference currents needed for fine ripple compensation, particularly at higher rotor speeds where ripple frequency scales with electrical frequency.

### Measurement and Characterization

**Key Points**

- Cogging torque is typically measured with the motor de-energized, using a precision torque sensor and a controlled external rotation (or a static torque-angle measurement at fine angular increments) to map $T_{cog}(\theta_m)$ directly.
- Total torque ripple under load is measured with the motor energized and driven at controlled speed/current, using an in-line torque transducer or, less directly, inferred from measured speed ripple given known rotor inertia.
- Frequency-domain analysis (FFT) of either measurement isolates the dominant harmonic order(s) of the ripple, guiding whether machine-design mitigation (targeting cogging harmonics) or drive-control mitigation (targeting current-dependent harmonics) is the more effective intervention for a given application's dominant ripple source.

### Diagram: Cogging Torque vs. Mechanical Angle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 240">
<title>Cogging Torque Waveform vs Rotor Angle (svg_diagram)</title>
<line x1="40" y1="120" x2="480" y2="120" stroke="#333" stroke-width="1.5" />
<text x="180" y="230" font-size="12" fill="#333">Mechanical Angle (0-360 deg)</text>
<path d="M 40 120 C 60 70, 80 70, 100 120 C 120 170, 140 170, 160 120 C 180 70, 200 70, 220 120 C 240 170, 260 170, 280 120 C 300 70, 320 70, 340 120 C 360 170, 380 170, 400 120 C 420 70, 440 70, 460 120" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="330" y="55" font-size="11" fill="#c0392b">Cogging Torque (zero current)</text>
</svg>

### Trade-offs in Mitigation Strategy Selection

**Key Points**

- Skewing reduces cogging torque effectively but also slightly reduces achievable back-EMF magnitude and peak torque (since flux linkage integrated over a skewed geometry is marginally less ideal than an unskewed alignment), representing a direct trade-off between torque smoothness and torque density.
- Machine-design mitigations (skewing, slot/pole selection, magnet shaping) address the root physical cause and require no additional drive computation, but are fixed at manufacture and cannot be adjusted or tuned after the fact.
- Control-based mitigations (FOC, harmonic injection, ILC) are more flexible and can be tuned or adapted post-manufacture (including in response to measured, unit-specific ripple signatures), but require sufficient current-loop bandwidth, position feedback resolution, and computational capability, and cannot fully substitute for good machine design in applications with severe inherent cogging torque.
- The most torque-smooth designs (precision servo and robotics actuators) typically combine both approaches: a machine-level design already optimized for low cogging, further refined via sinusoidal FOC control with harmonic compensation tuned to that specific motor's residual ripple signature.

### Application Guidance

**Key Points**

- Applications tolerant of moderate torque ripple (fans, pumps, general-purpose drives) can accept standard machine designs with basic skewing and simple trapezoidal or sinusoidal drive without dedicated ripple compensation.
- Applications requiring smooth, precise motion (robotics joints, camera gimbals, precision positioning stages, direct-drive linear/rotary actuators) warrant investment in both low-cogging machine design and sinusoidal FOC control with harmonic compensation, given the compounding benefit of addressing both ripple sources simultaneously.
- Torque ripple specifications (often expressed as a percentage of rated torque, peak-to-peak) should be evaluated in the context of the specific application's sensitivity — a ripple percentage acceptable for a fan drive may be entirely unacceptable for a precision optical positioning system.

**Related Topics**

- BLDC Motor Construction and Principles
- Trapezoidal and Sinusoidal Commutation
- Permanent Magnet Synchronous Motors
- Field-Oriented Control Basics
- Induction Motor Construction and Operation
- Fractional-Slot Winding Design
- Iterative Learning Control for Motor Drives
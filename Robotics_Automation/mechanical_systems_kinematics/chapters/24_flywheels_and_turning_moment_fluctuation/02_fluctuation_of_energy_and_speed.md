## Fluctuation of Energy and Speed

### Overview

Fluctuation of energy and speed describes how the crankshaft's rotational speed rises and falls cyclically as the turning moment delivered by the engine alternately exceeds and falls short of the mean resisting torque over each cycle. This fluctuation is quantified through two related but distinct measures — the **fluctuation of energy** (the excess/deficit kinetic energy exchanged with the flywheel) and the **coefficient of fluctuation of speed** (the resulting variation in shaft angular velocity) — which together form the direct basis for flywheel sizing.

### Origin of Energy Fluctuation

**Key Points**

- The turning moment diagram (crankshaft torque versus crank angle) rarely equals the mean torque $T_{mean}$ at every instant; instead, it crosses above and below this mean value at various points throughout the cycle.
- When the instantaneous turning moment $T(\theta)$ **exceeds** $T_{mean}$, the engine delivers more torque than is needed to overcome the mean resistance — this surplus does positive work on the rotating system, and if the load itself is constant, this surplus energy causes the flywheel (and crankshaft) to **accelerate**.
- When $T(\theta)$ **falls short of** $T_{mean}$, a deficit exists, and the flywheel must supply the shortfall from its stored kinetic energy, causing the system to **decelerate**.
- The **area** between the turning moment curve and the mean-torque line, over any interval of crank angle, represents the net work done (or energy surplus/deficit) during that interval — this is the fundamental link between the turning moment diagram and the resulting speed fluctuation.

### Fluctuation of Energy

**Key Points**

- As the crank rotates through a full cycle, the cumulative net area (surplus minus deficit, integrated from an arbitrary starting point) rises and falls, reaching local maxima and minima at points where the turning moment curve crosses the mean-torque line.
- The **maximum fluctuation of energy**, denoted $\Delta E$, is defined as the difference between the **maximum** and **minimum** values of this cumulative energy curve over the complete cycle:



  $$\Delta E = E_{max} - E_{min}$$
- $\Delta E$ represents the total kinetic energy that must be absorbed and released by the flywheel over one cycle to keep the crankshaft's speed variation within acceptable limits — it is obtained directly by identifying, from the turning moment diagram, the crank angle at which cumulative energy is maximum and the crank angle at which it is minimum, and computing the algebraic difference of the areas between these two points.
- This quantity, $\Delta E$, is the single most important derived value from the turning moment diagram for the purpose of flywheel design, since it directly determines the required change in the flywheel's kinetic energy, and hence its required moment of inertia for a specified permissible speed variation.

### Relationship Between Energy Fluctuation and Speed Fluctuation

**Key Points**

The flywheel's kinetic energy at any instant is:

$$E = \frac{1}{2}I\omega^2$$

where $I$ is the flywheel's (and rotating system's) moment of inertia and $\omega$ is its instantaneous angular velocity. If the speed varies between a maximum $\omega_{max}$ and a minimum $\omega_{min}$, the corresponding change in kinetic energy is:

$$\Delta E = \frac{1}{2}I\left(\omega_{max}^2 - \omega_{min}^2\right) = \frac{1}{2}I(\omega_{max}+\omega_{min})(\omega_{max}-\omega_{min})$$

Since $(\omega_{max}+\omega_{min}) \approx 2\omega_{mean}$ for small speed variations, this simplifies to the standard approximate relation:

$$\Delta E \approx I\,\omega_{mean}^2\,C_s$$

where $C_s$ is the **coefficient of fluctuation of speed**, defined below. This relation is the central equation linking the energy fluctuation derived from the turning moment diagram to the flywheel's required moment of inertia.

### Coefficient of Fluctuation of Speed

**Key Points**

The coefficient of fluctuation of speed, $C_s$, is a dimensionless measure of the relative variation in shaft speed over a cycle:

$$C_s = \frac{\omega_{max} - \omega_{min}}{\omega_{mean}} = \frac{N_{max} - N_{min}}{N_{mean}}$$

(the ratio holds identically whether expressed in angular velocity $\omega$ or rotational speed $N$, since both are proportional).

- $C_s$ is typically expressed as a fraction (e.g., $C_s = 1/100$) or a percentage, and represents the maximum allowable relative speed swing for the intended application.
- Different applications call for very different permissible values of $C_s$: precision machinery (e.g., a punching press or textile machine requiring uniform output) demands a **small** $C_s$ (tight speed regulation), while a machine tolerant of speed variation can accept a **larger** $C_s$, directly influencing how large (and heavy) the required flywheel must be.
- **[Unverified]** Specific numerical ranges for $C_s$ commonly cited for particular machine types (e.g., pumps, compressors, punching presses, generators) vary across references and applications, and should be confirmed against the relevant design standard or the specific machine's operational requirement rather than treated as fixed universal figures.

### Coefficient of Fluctuation of Energy

**Key Points**

A related, separate measure — the **coefficient of fluctuation of energy**, $C_E$ — expresses the maximum fluctuation of energy as a fraction of the **work done per cycle**:

$$C_E = \frac{\Delta E}{\text{Work done per cycle}} = \frac{\Delta E}{T_{mean} \times \theta_{cycle}}$$

where $\theta_{cycle}$ is the total crank angle of one complete cycle (e.g., $2\pi$ for a two-stroke engine, $4\pi$ for a four-stroke engine). This coefficient characterizes how "peaky" or non-uniform the turning moment diagram is, independent of the actual flywheel or speed, and is primarily a property of the engine's torque characteristic itself rather than of the flywheel added to control it.

### Worked Example

**Example**

A turning moment diagram analysis shows that the maximum fluctuation of energy over one cycle is $\Delta E = 5400$ J. The engine's mean speed is $N_{mean} = 300$ rpm, and the design requires a coefficient of fluctuation of speed no greater than $C_s = 0.02$ (i.e., 2%).

**Step 1 — Mean angular velocity:**

$$\omega_{mean} = \frac{2\pi N_{mean}}{60} = \frac{2\pi \times 300}{60} = 31.42 \text{ rad/s}$$

**Step 2 — Required moment of inertia**, using $\Delta E \approx I\,\omega_{mean}^2\,C_s$:

$$I = \frac{\Delta E}{\omega_{mean}^2 \, C_s} = \frac{5400}{(31.42)^2 \times 0.02} = \frac{5400}{19.74} \approx 273.5 \text{ kg·m}^2$$

**Output**

To limit the speed fluctuation to within 2% of the mean speed given this engine's 5400 J energy fluctuation, the flywheel (plus associated rotating masses) must provide a moment of inertia of approximately **273.5 kg·m²** — this value would then inform the flywheel's physical dimensions (rim mass and mean radius) in a subsequent sizing step.

### Cumulative Energy Curve Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300">
<text x="70" y="20" font-size="14" font-weight="bold">Cumulative Energy Fluctuation Curve (svg_diagram)</text>
<line x1="40" y1="180" x2="490" y2="180" stroke="#999" stroke-width="1" />
<text x="495" y="185" font-size="10">theta</text>
<line x1="40" y1="40" x2="40" y2="260" stroke="#999" stroke-width="1" />
<text x="10" y="45" font-size="10">Cumul. E</text>

<path d="M 40,180 Q 90,140 130,150 T 220,90 T 300,200 T 400,120 T 480,180" fill="none" stroke="`#1f77b4`" stroke-width="2.5" />

<line x1="220" y1="90" x2="220" y2="180" stroke="#d62728" stroke-width="1" stroke-dasharray="3,2" />
<text x="225" y="85" font-size="9" fill="#d62728">E_max</text>
<line x1="300" y1="200" x2="300" y2="180" stroke="#2ca02c" stroke-width="1" stroke-dasharray="3,2" />
<text x="305" y="215" font-size="9" fill="#2ca02c">E_min</text>
<line x1="220" y1="90" x2="300" y2="200" stroke="#9467bd" stroke-width="1.5" stroke-dasharray="2,2" />
<text x="330" y="150" font-size="9" fill="#9467bd">Delta E = E_max - E_min</text>
</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Turning moment diagram: T vs theta] --> B[Compute mean torque T_mean = area under curve / cycle angle]
    B --> C[Find crank angles where T equals T_mean, curve crossing points]
    C --> D[Compute cumulative energy area between T curve and T_mean line]
    D --> E[Identify E_max and E_min from cumulative energy curve]
    E --> F[Delta E = E_max minus E_min: maximum fluctuation of energy]
    F --> G[Choose target coefficient of fluctuation of speed C_s for application]
    G --> H[Solve I = Delta E divided by omega_mean squared times C_s]
    H --> I[Required flywheel moment of inertia determined]
    D --> J[Coefficient of fluctuation of energy C_E = Delta E divided by work done per cycle]
```

### Practical Considerations

- **[Inference]** The approximation $\Delta E \approx I\,\omega_{mean}^2\,C_s$ relies on $C_s$ being small enough that $(\omega_{max}+\omega_{min}) \approx 2\omega_{mean}$ holds closely; for applications demanding unusually large permissible speed variation, the more exact relation $\Delta E = \tfrac{1}{2}I(\omega_{max}^2 - \omega_{min}^2)$ should be used directly rather than the simplified approximate form.
- The coefficient of fluctuation of speed $C_s$ is a **design choice** driven by the application's tolerance for speed variation, whereas the coefficient of fluctuation of energy $C_E$ is largely a **property of the engine's inherent torque characteristic** (shape of the turning moment diagram) — conflating these two distinct coefficients is a common source of error in flywheel calculations.
- $\Delta E$ must be correctly identified from the turning moment diagram as the difference between the **global maximum and global minimum** of the cumulative energy curve over the complete cycle, not merely the amplitude of a single local swing — using an incorrect (too-small) interval understates the true flywheel requirement.
- This fluctuation-of-energy framework applies identically whether the source of variable turning moment is a single-cylinder engine, a multi-cylinder engine, or any other machine (such as a punching press) with a similarly non-uniform torque-versus-angle characteristic — the underlying energy-balance principle is general, only the specific turning moment diagram shape differs by application.

### Next Steps

- Turning moment diagrams for engines (source data for energy fluctuation analysis)
- Flywheel design: moment of inertia to physical dimensions (rim mass and radius)
- Coefficient of fluctuation of speed: application-specific design targets
- Flywheels in punching presses and other non-engine applications
- Energy storage and release mechanics of rotating flywheels
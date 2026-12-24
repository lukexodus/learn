## Coefficient of Fluctuation of Speed

### Overview

The coefficient of fluctuation of speed is a dimensionless design parameter that quantifies, as a fraction of the mean shaft speed, the maximum permissible (or actual) swing between the highest and lowest speeds the crankshaft experiences over one working cycle. It is the primary target quantity that a flywheel is sized to satisfy, translating the abstract energy-fluctuation concept from the turning moment diagram into a concrete, application-relevant speed-regulation specification.

### Definition

**Key Points**

The coefficient of fluctuation of speed, denoted $C_s$ (also written $K_s$ in some references), is defined as:

$$C_s = \frac{\omega_{max} - \omega_{min}}{\omega_{mean}}$$

or, equivalently, using rotational speed in rpm:

$$C_s = \frac{N_{max} - N_{min}}{N_{mean}}$$

- $\omega_{max}$ and $\omega_{min}$ (or $N_{max}$, $N_{min}$) are the maximum and minimum instantaneous angular velocities (or speeds) the crankshaft attains during one complete cycle, corresponding to the points where the cumulative energy curve derived from the turning moment diagram reaches its maximum and minimum.
- $\omega_{mean}$ (or $N_{mean}$) is the mean speed, commonly approximated as the arithmetic mean of the maximum and minimum:



  $$\omega_{mean} \approx \frac{\omega_{max}+\omega_{min}}{2}$$
- $C_s$ is a **pure ratio** (dimensionless), typically expressed either as a fraction (e.g., $C_s = 1/100$) or as a percentage (e.g., 1%), making it directly comparable across engines of different absolute speed regardless of their specific rpm.

### Reciprocal Relation

**Key Points**

Because $C_s$ is often small in well-regulated machinery, it is common in design references to express the coefficient as $C_s = 1/m$, where $m$ is a whole number (often ranging roughly from 20 to 200 depending on application), so that:

$$m = \frac{1}{C_s} = \frac{\omega_{mean}}{\omega_{max}-\omega_{min}}$$

This reciprocal form is frequently seen in tabulated design guidance, where the required "coefficient" for a class of machine is quoted as a fraction such as $1/50$ rather than as the decimal $0.02$.

### Application-Dependent Selection of $C_s$

**Key Points**

- The permissible value of $C_s$ is not a universal constant — it is chosen based on how sensitive the driven machinery (or process) is to speed variation.
- Machinery requiring very consistent output (precision manufacturing processes, generators supplying a stable electrical frequency, textile spinning/weaving equipment) demands a **small** $C_s$, implying tight speed regulation and, correspondingly, a **larger** flywheel moment of inertia for a given energy fluctuation $\Delta E$.
- Machinery more tolerant of speed variation (certain types of pumps, some general-purpose drive applications) can accept a **larger** $C_s$, permitting a smaller, lighter, and less costly flywheel.
- **[Unverified]** Specific numerical values of $C_s$ commonly cited for particular machine categories (e.g., specific ranges for punching presses, electrical generators, or various engine types) differ across textbooks and design standards, and the exact figure appropriate for a given real machine should be confirmed against the relevant design code or the driven equipment's actual tolerance rather than assumed from memory.

### Relationship to Flywheel Moment of Inertia

**Key Points**

The coefficient of fluctuation of speed connects directly to the flywheel sizing equation derived from the maximum fluctuation of energy $\Delta E$:

$$\Delta E = \frac{1}{2}I\left(\omega_{max}^2-\omega_{min}^2\right) = \frac{1}{2}I(\omega_{max}+\omega_{min})(\omega_{max}-\omega_{min})$$

Substituting $(\omega_{max}+\omega_{min}) \approx 2\omega_{mean}$ and $(\omega_{max}-\omega_{min}) = C_s\,\omega_{mean}$:

$$\Delta E \approx I\,\omega_{mean}^2\,C_s$$

Rearranging for the required flywheel moment of inertia given a target $C_s$:

$$I = \frac{\Delta E}{\omega_{mean}^2\,C_s}$$

This equation shows the central design trade-off directly: for a **fixed** $\Delta E$ (determined solely by the engine's turning moment diagram, not the flywheel), specifying a **smaller** (tighter) $C_s$ requires a **proportionally larger** moment of inertia $I$ — smoother speed regulation always comes at the cost of a heavier, larger flywheel.

### Distinguishing $C_s$ from the Coefficient of Fluctuation of Energy

**Key Points**

- $C_s$ (coefficient of fluctuation of **speed**) is a chosen design target reflecting the driven machine's tolerance for speed variation.
- $C_E$ (coefficient of fluctuation of **energy**) is a separate quantity, defined as $\Delta E$ divided by the work done per cycle, and characterizes the inherent non-uniformity of the engine's own turning moment diagram, independent of any flywheel.
- These two coefficients serve different roles in the overall calculation: $C_E$ (from the engine) helps establish $\Delta E$, while $C_s$ (chosen for the application) is then used together with $\Delta E$ to compute the required $I$ — conflating the two, or using one where the other is intended, is a common calculation error.

### Worked Example

**Example**

An engine's turning moment diagram analysis gives a maximum fluctuation of energy $\Delta E = 4200$ J. The engine runs at a mean speed of $N_{mean} = 250$ rpm, and the application (a small generator set) requires speed regulation within $C_s = 1/80$.

**Step 1 — Mean angular velocity:**

$$\omega_{mean} = \frac{2\pi \times 250}{60} = 26.18 \text{ rad/s}$$

**Step 2 — Required moment of inertia:**

$$I = \frac{\Delta E}{\omega_{mean}^2\,C_s} = \frac{4200}{(26.18)^2 \times (1/80)} = \frac{4200}{685.4 \times 0.0125} = \frac{4200}{8.567} \approx 490.3 \text{ kg·m}^2$$

**Step 3 — Corresponding maximum and minimum speeds** (using $C_s = (N_{max}-N_{min})/N_{mean}$ and $N_{mean} \approx (N_{max}+N_{min})/2$):

$$N_{max} - N_{min} = C_s \times N_{mean} = \frac{1}{80}\times 250 = 3.125 \text{ rpm}$$



$$N_{max} \approx 250 + 1.5625 = 251.56 \text{ rpm}, \qquad N_{min} \approx 250 - 1.5625 = 248.44 \text{ rpm}$$

**Output**

To meet the specified $C_s = 1/80$ speed regulation requirement with this engine's 4200 J energy fluctuation, a flywheel (plus rotating system) moment of inertia of approximately **490.3 kg·m²** is required, corresponding to the crankshaft speed varying between roughly **248.4 rpm and 251.6 rpm** over each cycle.

### Speed Fluctuation Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<text x="90" y="20" font-size="14" font-weight="bold">Speed Fluctuation over One Cycle (svg_diagram)</text>
<line x1="40" y1="150" x2="460" y2="150" stroke="#999" stroke-width="1" />
<text x="465" y="155" font-size="10">theta</text>
<line x1="40" y1="50" x2="40" y2="220" stroke="#999" stroke-width="1" />
<text x="10" y="55" font-size="10">omega</text>

<path d="M 40,150 Q 100,90 160,100 T 280,180 T 400,110 T 460,150" fill="none" stroke="`#1f77b4`" stroke-width="2.5" />

<line x1="40" y1="100" x2="460" y2="100" stroke="#d62728" stroke-width="1" stroke-dasharray="3,2" />
<text x="30" y="95" font-size="9" fill="#d62728">omega_max</text>
<line x1="40" y1="180" x2="460" y2="180" stroke="#2ca02c" stroke-width="1" stroke-dasharray="3,2" />
<text x="30" y="195" font-size="9" fill="#2ca02c">omega_min</text>
<line x1="40" y1="140" x2="460" y2="140" stroke="#9467bd" stroke-width="1" stroke-dasharray="2,2" />
<text x="400" y="135" font-size="9" fill="#9467bd">omega_mean</text>
</svg>

### Design Flow

```mermaid
flowchart TD
    A[Determine Delta E from turning moment diagram analysis] --> B[Determine omega_mean from engine operating speed]
    B --> C[Select target C_s based on driven machine sensitivity to speed variation]
    C --> D[Compute required I = Delta E divided by omega_mean squared times C_s]
    D --> E[Translate I into flywheel physical dimensions: rim mass and mean radius]
    E --> F{Resulting flywheel size/weight acceptable?}
    F -->|No| G[Reconsider C_s target or engine design to reduce Delta E]
    F -->|Yes| H[Finalize flywheel specification]
    G --> C
```

### Practical Considerations

- **[Inference]** In practical design iterations, if the computed flywheel moment of inertia (and hence its physical size/weight) is judged too large for the application's space or cost constraints, designers typically revisit either the target $C_s$ (accepting somewhat more speed variation) or seek ways to reduce $\Delta E$ itself (e.g., through engine or multi-cylinder design changes), rather than treating the initially computed $I$ as immutable.
- The approximation $(\omega_{max}+\omega_{min}) \approx 2\omega_{mean}$ used in deriving the standard $\Delta E \approx I\omega_{mean}^2 C_s$ formula holds well for the typically small $C_s$ values used in practice, but for unusually large permissible speed swings, the more exact energy relation should be used instead to avoid compounding approximation error.
- $C_s$ characterizes fluctuation **within a single working cycle** under steady-state operating conditions; it is distinct from transient speed changes due to sudden load changes or governor response, which are addressed by separate governing/speed-control system analysis rather than by flywheel sizing alone.
- Since $C_s$ appears in the denominator of the required-$I$ formula, very small (tight) speed-regulation targets can lead to disproportionately large flywheel requirements, which is why extremely stringent speed regulation is sometimes achieved through a combination of flywheel sizing and additional governing/control mechanisms rather than flywheel inertia alone.

### Next Steps

- Fluctuation of energy and speed (foundational energy-based derivation of $C_s$)
- Turning moment diagrams for engines (source of $\Delta E$ used in the sizing equation)
- Flywheel design: from moment of inertia to physical rim dimensions
- Coefficient of fluctuation of energy and its distinction from $C_s$
- Governor systems and their complementary role alongside flywheel speed regulation
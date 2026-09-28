## Turning Moment Diagrams for Engines


### Overview

A turning moment diagram is a graphical plot of the crankshaft turning moment (torque) delivered by an engine against crank angle (or, equivalently, against time) over one complete working cycle. Because gas pressure on the piston varies continuously through each stroke while the mechanical advantage of the slider-crank linkage also changes with crank position, the resulting turning moment fluctuates significantly rather than remaining constant — the turning moment diagram is the fundamental tool used to visualize this fluctuation and forms the basis for flywheel sizing calculations.

### Torque Generation in the Slider-Crank Mechanism

**Key Points**

The turning moment (torque) $T$ delivered to the crankshaft at any instant is the product of the piston's net effective force $F_P$ (gas force on the piston minus inertia and friction effects) and the **virtual (or equivalent) crank arm**, which accounts for the connecting rod's obliquity:

$$T = F_P \cdot r\left(\sin\theta + \frac{\sin2\theta}{2\sqrt{n^2 - \sin^2\theta}}\right)$$

where $r$ is the crank radius, $\theta$ is the crank angle, and $n = l/r$ is the ratio of connecting rod length to crank radius. This expression arises from resolving the connecting rod force into a tangential component acting on the crank pin, accounting for the connecting rod's angular obliquity as a function of $\theta$.

**Key Points**

- The turning moment is **zero** at the dead centres ($\theta = 0°$ and $\theta = 180°$), since the tangential component of the connecting rod force vanishes when the crank, rod, and cylinder axis are aligned.
- The turning moment reaches its **maximum** at some intermediate crank angle (commonly, though not universally, near $\theta \approx 90°$–$120°$ depending on the specific pressure-crank-angle relationship and $n$ ratio), where both the piston force and the geometric leverage combine favorably.
- The exact shape of the turning moment curve for a **single cylinder** depends on the type of engine (single-acting vs. double-acting, four-stroke vs. two-stroke) because these determine how many power/working strokes occur, and at what crank angle intervals, within one complete cycle.

### Four-Stroke Single-Cylinder Engine Turning Moment Diagram

**Key Points**

- A four-stroke cycle spans **two full crankshaft revolutions** ($720°$), comprising four distinct strokes: suction, compression, expansion (power), and exhaust.
- Only the **expansion (power) stroke** produces a large positive turning moment, since gas pressure is high only during this stroke; the suction and exhaust strokes produce comparatively small or even slightly negative torque (as the piston does work against gas resistance and friction), and the compression stroke requires torque input **from** the crankshaft (negative turning moment, since the piston is doing work against the compressing gas).
- This produces a turning moment diagram with **one large positive loop** (corresponding to the power stroke) and **smaller regions of negative or reduced torque** during the other three strokes, over the full $720°$ cycle — a highly non-uniform pattern for a single cylinder.
- Because of this pronounced non-uniformity, a single-cylinder four-stroke engine requires a comparatively **large flywheel** to smooth out the wide swings between the power stroke and the remaining three strokes.

### Multi-Cylinder Engine Turning Moment Diagram

**Key Points**

- In a multi-cylinder engine, each cylinder's individual turning moment curve is offset in crank angle according to that cylinder's crank position (and, for four-stroke engines, its firing order), and the **net turning moment diagram is the algebraic sum** of all individual cylinder contributions at each instant.
- With multiple cylinders firing at evenly staggered intervals, the power strokes of different cylinders overlap in time such that while one cylinder's torque contribution is falling, another's is rising, **reducing the overall fluctuation** of the combined turning moment compared to a single cylinder alone.
- As the number of evenly-phased cylinders increases, the combined turning moment diagram becomes progressively **smoother** (smaller peak-to-mean fluctuation), which is a major reason multi-cylinder engines require proportionally smaller flywheels than single-cylinder engines of comparable power output.

### Key Quantities Derived from the Turning Moment Diagram

**Key Points**

- **Mean turning moment ($T_{mean}$)**: The average torque over the complete cycle, found as the total area under the turning moment curve (accounting for sign) divided by the total crank angle of the cycle. This mean value corresponds to the (approximately) constant resisting/load torque the engine must overcome on average.
- **Fluctuation of energy**: At any crank angle, the **instantaneous turning moment** may exceed or fall short of $T_{mean}$; when it exceeds $T_{mean}$, surplus energy is available (which the flywheel absorbs, speeding up); when it falls short, a deficit exists (which the flywheel supplies, slowing down). The areas between the turning moment curve and the mean-torque line, taken cumulatively, define the energy fluctuation used directly in flywheel sizing.
- **Points of maximum and minimum speed**: These occur where the turning moment curve **crosses** the mean-torque line (i.e., where instantaneous torque equals mean torque), since it is at these crossing points that the cumulative net energy surplus/deficit reaches a local maximum or minimum.

### Constructing a Turning Moment Diagram

**Key Points**

- **Step 1**: Obtain (or assume, for an idealized problem) the pressure-crank-angle ($p$–$\theta$) relationship for the cylinder, typically derived from an indicator diagram (pressure-volume diagram) converted to a pressure-crank-angle basis using the slider-crank displacement relationship.
- **Step 2**: Compute the net piston force $F_P$ at each crank angle from the gas pressure (accounting for piston area) minus any specified inertia or friction allowances.
- **Step 3**: Compute the turning moment $T(\theta)$ at each crank angle using the torque formula above, which incorporates the virtual crank-arm term.
- **Step 4**: Plot $T$ against $\theta$ over the full cycle to obtain the turning moment diagram for a single cylinder.
- **Step 5**: For multi-cylinder engines, repeat the single-cylinder diagram at the appropriate crank-angle phase offset for each cylinder and sum all curves algebraically at each crank angle to obtain the combined engine turning moment diagram.

### Worked Example (Simplified Single-Cylinder Case)

**Example**

A single-cylinder engine has crank radius $r = 0.15$ m, connecting rod length $l = 0.6$ m (so $n = l/r = 4$), and at a particular crank angle $\theta = 45°$ during the power stroke, the net piston force is $F_P = 12{,}000$ N.

**Step 1 — Virtual crank arm term:**

$$\sin\theta + \frac{\sin2\theta}{2\sqrt{n^2 - \sin^2\theta}} = \sin45° + \frac{\sin90°}{2\sqrt{16 - \sin^245°}}$$



$$= 0.7071 + \frac{1}{2\sqrt{16 - 0.5}} = 0.7071 + \frac{1}{2\sqrt{15.5}} = 0.7071 + \frac{1}{7.874} \approx 0.7071 + 0.1270 = 0.8341$$

**Step 2 — Turning moment:**

$$T = F_P \cdot r \times 0.8341 = 12{,}000 \times 0.15 \times 0.8341 \approx 1{,}501 \text{ N·m}$$

**Output**

At $\theta = 45°$ during the power stroke, this single cylinder delivers approximately **1501 N·m** of turning moment to the crankshaft — this value would be one point plotted on the full turning moment diagram, which would be repeated at all crank angles throughout the cycle using the corresponding $F_P(\theta)$ values from the indicator diagram to build the complete curve.

### Turning Moment Diagram Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300">
<text x="70" y="20" font-size="14" font-weight="bold">Turning Moment Diagram: Single-Cylinder 4-Stroke (svg_diagram)</text>
<line x1="40" y1="180" x2="490" y2="180" stroke="#999" stroke-width="1" />
<text x="495" y="185" font-size="10">theta</text>
<line x1="40" y1="40" x2="40" y2="260" stroke="#999" stroke-width="1" />
<text x="10" y="45" font-size="10">Torque</text>

<path d="M 40,185 Q 80,195 120,183" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<text x="55" y="215" font-size="9" fill="#1f77b4">Suction</text>

<path d="M 120,183 Q 160,220 200,180" fill="none" stroke="#ff7f0e" stroke-width="2.5" />
<text x="130" y="235" font-size="9" fill="#ff7f0e">Compression</text>

<path d="M 200,180 Q 260,50 320,180" fill="none" stroke="#2ca02c" stroke-width="3" />
<text x="245" y="70" font-size="9" fill="#2ca02c">Power (expansion)</text>

<path d="M 320,180 Q 360,195 400,183" fill="none" stroke="#d62728" stroke-width="2.5" />
<text x="335" y="215" font-size="9" fill="#d62728">Exhaust</text>
<line x1="40" y1="165" x2="490" y2="165" stroke="#9467bd" stroke-width="1" stroke-dasharray="4,2" />
<text x="420" y="160" font-size="9" fill="#9467bd">Mean torque line</text>

<text x="35" y="280" font-size="9">0</text>

<text x="195" y="280" font-size="9">360</text>

<text x="470" y="280" font-size="9">720 deg</text>

</svg>

### Construction and Analysis Flow

```mermaid
flowchart TD
    A[Obtain pressure vs crank angle data from indicator diagram] --> B[Compute net piston force F_P at each crank angle]
    B --> C[Compute virtual crank arm term using n = l/r ratio]
    C --> D[Compute turning moment T = F_P times r times virtual crank arm term]
    D --> E[Plot T vs theta for single cylinder over full cycle]
    E --> F{Multi-cylinder engine?}
    F -->|Yes| G[Offset each cylinder curve by its crank phase angle]
    G --> H[Sum all cylinder curves algebraically at each theta]
    H --> I[Combined turning moment diagram]
    F -->|No| I
    I --> J[Compute mean torque = area under curve divided by cycle angle]
    J --> K[Identify crossing points of T with mean torque line]
    K --> L[Determine energy fluctuation between crossing points for flywheel sizing]
```

### Practical Considerations

- **[Inference]** The turning moment diagram's shape is highly sensitive to the actual indicator diagram (pressure-crank-angle relationship) of the specific engine, so while the general four-stroke single-cylinder pattern (one large positive loop, smaller/negative regions elsewhere) is broadly representative, precise peak torque values, crank angle of peak torque, and negative-torque magnitudes vary by engine design and should be obtained from that engine's actual indicator data rather than assumed from the generic pattern alone.
- Two-stroke engines have a power stroke occurring **every revolution** (rather than every second revolution as in four-stroke engines), which fundamentally changes the turning moment diagram's periodicity and generally produces a less severe fluctuation pattern per cycle, though the specific magnitude still depends on the engine's pressure characteristics.
- The turning moment diagram is the essential input to flywheel design: the areas between the torque curve and the mean-torque line directly determine the "fluctuation of energy," which combines with the desired coefficient of fluctuation of speed to size the flywheel's moment of inertia.
- **[Unverified]** The specific crank angle at which peak torque occurs, and the exact ratio of peak-to-mean torque, are engine-specific values that depend on bore/stroke ratio, compression ratio, combustion characteristics, and connecting rod ratio $n$, and should not be treated as fixed constants across different engine designs.

### Next Steps

- Fluctuation of energy and flywheel sizing
- Coefficient of fluctuation of speed and coefficient of fluctuation of energy
- Flywheel moment of inertia calculation from the turning moment diagram
- Indicator diagrams and pressure-crank-angle conversion
- Multi-cylinder crank phasing and its effect on combined turning moment smoothness
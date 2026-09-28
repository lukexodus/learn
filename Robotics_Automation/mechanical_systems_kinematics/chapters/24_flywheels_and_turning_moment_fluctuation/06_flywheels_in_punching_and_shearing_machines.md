## Flywheels in Punching and Shearing Machines

### Overview

Flywheels in punching and shearing machines address a fundamentally different energy-fluctuation problem than engine flywheels: rather than smoothing out the periodic torque variation of a combustion cycle, these flywheels store energy during a long, low-torque motor-driven interval and then release a large burst of energy over a very short, high-load punching or shearing operation. This application is a classic and instructive example of flywheel energy storage because the load itself — not an internal combustion process — dictates the highly non-uniform energy demand.

### The Punching/Shearing Load Cycle

**Key Points**

- A punching or shearing machine operates in a repeating cycle consisting of a **short, high-force operation** (the actual punching or shearing stroke, during which a hole is punched through sheet metal or a shear cut is made) followed by a much **longer idle period** (during which the machine simply awaits the next stroke, or advances/positions the workpiece).
- The punching operation itself typically requires a very large force applied over a very short travel distance and short time duration, resulting in a large **energy demand concentrated into a brief interval** of the overall cycle.
- Because the driving motor is sized for the machine's **average** power demand (much lower than the instantaneous peak power required during the punch), the motor alone cannot supply the punching energy fast enough during the brief punching interval — this is precisely the gap that the flywheel is designed to bridge.

### Role of the Flywheel

**Key Points**

- During the idle portion of the cycle, the motor continuously supplies power to the flywheel, which **accelerates** and stores this energy as rotational kinetic energy: $E = \tfrac{1}{2}I\omega^2$.
- When the punching stroke occurs, the flywheel **decelerates rapidly**, releasing a large fraction of its stored kinetic energy to perform the punching work almost instantaneously, supplementing the motor's continuous but comparatively small power input.
- After the punch is complete, the motor gradually re-accelerates the flywheel back toward its normal operating speed during the following idle period, ready for the next stroke.
- This operating pattern allows a **comparatively small, inexpensive motor** (sized for average power) to drive a machine capable of delivering a **much larger peak force** during each punching stroke — the flywheel effectively acts as an energy reservoir bridging the gap between continuous motor input and intermittent, high-power-demand output.

### Energy and Speed Drop During Punching

**Key Points**

If the flywheel's speed drops from $\omega_1$ (just before the punch) to $\omega_2$ (just after the punch), the energy released to perform the punching work is:

$$E_{punch} = \frac{1}{2}I\left(\omega_1^2 - \omega_2^2\right)$$

- Because the punching operation happens very quickly relative to the flywheel's overall speed-recovery period, this equation is typically applied directly using the **known energy required to complete the punch** (from the material's shear/punch strength and the hole geometry) to solve for the resulting speed drop, or conversely, to size the flywheel's $I$ so that the speed drop remains within an acceptable percentage.
- The **percentage speed drop** during the punching stroke plays an analogous role to the coefficient of fluctuation of speed $C_s$ in engine flywheel design, though here it characterizes speed recovery between successive individual strokes rather than a continuous periodic fluctuation within a repeating torque cycle.
- A larger flywheel moment of inertia results in a **smaller** speed drop for the same punching energy demand, allowing the machine to return to near-full operating speed more quickly and sustain a higher punching (stroke) rate.

### Energy Required for Punching Operations

**Key Points**

The work required to punch (shear) a hole through a sheet of thickness $t$ using a punch of perimeter $p$ (e.g., $p = \pi d$ for a circular hole of diameter $d$) and material ultimate shear strength $\tau_u$ is commonly approximated as:

$$W_{punch} = \frac{1}{2} \times F_{max} \times t = \frac{1}{2}\left(p \times t \times \tau_u\right) \times t = \frac{1}{2}\,p\,t^2\,\tau_u$$

reflecting the fact that the punching force decreases roughly linearly from a maximum value (as the punch first engages the full material thickness) to near zero as the punch completes penetration — the factor of $\tfrac{1}{2}$ accounts for this approximately triangular force-versus-penetration-depth profile. This work value $W_{punch}$ is precisely the $E_{punch}$ term drawn from the flywheel's stored kinetic energy during each stroke.

### Worked Example

**Example**

A punching machine is used to punch circular holes of diameter $d = 25$ mm through steel plate of thickness $t = 12$ mm. The plate's ultimate shear strength is $\tau_u = 350$ MPa. The flywheel operates at a mean speed of $N_1 = 250$ rpm just before each punch, and the design requires the speed drop during each punch not to exceed 10% of this speed.

**Step 1 — Punch perimeter:**

$$p = \pi d = \pi \times 0.025 = 0.0785 \text{ m}$$

**Step 2 — Maximum punching force:**

$$F_{max} = p \times t \times \tau_u = 0.0785 \times 0.012 \times 350\times10^6 \approx 329{,}700 \text{ N}$$

**Step 3 — Work done per punch:**

$$W_{punch} = \frac{1}{2}F_{max}\times t = \frac{1}{2}\times 329{,}700 \times 0.012 \approx 1978 \text{ J}$$

**Step 4 — Speed before and after the punch:**

$$\omega_1 = \frac{2\pi \times 250}{60} = 26.18 \text{ rad/s}$$

With a maximum permitted 10% speed drop: $\omega_2 = 0.9 \times \omega_1 = 23.56 \text{ rad/s}$.

**Step 5 — Required flywheel moment of inertia**, from $W_{punch} = \tfrac{1}{2}I(\omega_1^2-\omega_2^2)$:

$$I = \frac{2W_{punch}}{\omega_1^2-\omega_2^2} = \frac{2\times1978}{26.18^2 - 23.56^2} = \frac{3956}{685.4 - 555.1} = \frac{3956}{130.3} \approx 30.36 \text{ kg·m}^2$$

**Output**

To punch this 25 mm hole through 12 mm steel plate while limiting the flywheel's speed drop to 10% per stroke, a flywheel moment of inertia of approximately **30.4 kg·m²** is required — a value the designer would then convert into rim mass and radius using the same rim-sizing procedure applied to engine flywheels, while also checking that the motor can restore this energy during the available idle interval between successive strokes at the desired production (stroke) rate.

### Punching Cycle Energy Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 280">
<text x="60" y="20" font-size="14" font-weight="bold">Flywheel Speed During Punching Cycle (svg_diagram)</text>
<line x1="40" y1="200" x2="460" y2="200" stroke="#999" stroke-width="1" />
<text x="465" y="205" font-size="10">time</text>
<line x1="40" y1="60" x2="40" y2="240" stroke="#999" stroke-width="1" />
<text x="10" y="65" font-size="10">omega</text>

<path d="M 40,150 C 100,100 180,90 250,85" fill="none" stroke="#2ca02c" stroke-width="2.5" />
<text x="80" y="80" font-size="9" fill="#2ca02c">Idle: motor accelerates flywheel</text>

<line x1="250" y1="85" x2="270" y2="180" stroke="#d62728" stroke-width="3" />
<text x="275" y="140" font-size="9" fill="#d62728">Punch stroke: rapid energy release</text>

<path d="M 270,180 C 330,130 400,95 460,85" fill="none" stroke="#2ca02c" stroke-width="2.5" />
<text x="330" y="220" font-size="9" fill="#2ca02c">Idle: recovery to operating speed</text>
<line x1="40" y1="85" x2="460" y2="85" stroke="#9467bd" stroke-width="1" stroke-dasharray="3,2" />
<text x="400" y="80" font-size="9" fill="#9467bd">omega_1</text>
<line x1="40" y1="180" x2="270" y2="180" stroke="#1f77b4" stroke-width="1" stroke-dasharray="3,2" />
<text x="45" y="195" font-size="9" fill="#1f77b4">omega_2</text>
</svg>

### Sizing Procedure Flow

```mermaid
flowchart TD
    A[Determine punch/shear geometry: perimeter, thickness, material shear strength] --> B[Compute max punching force F_max = perimeter times thickness times shear strength]
    B --> C[Compute work per punch W_punch = half times F_max times thickness]
    C --> D[Determine flywheel speed just before punch, omega_1]
    D --> E[Choose maximum acceptable speed drop, e.g. 10 percent, giving omega_2]
    E --> F[Solve I = 2 times W_punch divided by omega_1 squared minus omega_2 squared]
    F --> G[Convert I to rim mass and radius using standard rim sizing procedure]
    G --> H[Verify motor can restore flywheel speed within available idle interval]
    H --> I{Production stroke rate achievable?}
    I -->|No| J[Increase I, reduce speed drop tolerance, or increase motor power]
    I -->|Yes| K[Finalize flywheel and motor specification]
```

### Practical Considerations

- **[Inference]** The triangular force-versus-penetration approximation used to derive $W_{punch} = \tfrac{1}{2}F_{max}t$ is a simplified idealization of the actual punching force profile; real punching operations may exhibit a somewhat different force-penetration curve depending on material ductility and punch/die clearance, so the factor of $\tfrac{1}{2}$ should be treated as a standard first-approximation rather than an exact universal value for all materials and punch geometries.
- Unlike an engine flywheel (which experiences a continuously repeating, relatively small fluctuation every cycle), a punching-machine flywheel experiences a **large, abrupt** single energy withdrawal per stroke followed by a comparatively long recovery period — this fundamentally different loading pattern is why the design check here centers on a single-event permissible speed drop rather than a continuous coefficient of fluctuation of speed applied to a periodic torque curve.
- The achievable production (stroke) rate of the machine is constrained not only by the flywheel's energy storage capacity but also by how quickly the motor can restore the flywheel's speed during the idle interval — this coupling between flywheel size, motor power, and cycle rate is an important practical constraint beyond the pure energy-balance calculation shown here.
- **[Unverified]** Specific permissible speed-drop percentages for punching/shearing machine flywheels, and specific material shear strength values for particular metals and thicknesses, vary by machine design practice and material specification, and should be confirmed against the relevant manufacturer data or design standard rather than assumed as fixed universal figures.

### Next Steps

- Flywheel sizing calculations (general rim-sizing procedure applicable after $I$ is determined)
- Fluctuation of energy and speed (foundational energy-storage principle shared with engine flywheels)
- Coefficient of fluctuation of speed (analogous but distinct concept from single-event speed drop)
- Motor sizing and power-cycle matching for intermittent-load machinery
- Punch and die design: force, clearance, and shear strength considerations
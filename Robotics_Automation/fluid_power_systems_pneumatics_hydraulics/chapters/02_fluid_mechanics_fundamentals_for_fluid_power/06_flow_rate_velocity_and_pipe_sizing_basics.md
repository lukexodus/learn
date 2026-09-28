## Flow Rate, Velocity, and Pipe Sizing Basics


### Fundamental Relationship

Pipe and hose sizing in fluid power systems is governed by the same continuity relationship underlying actuator speed calculations, applied here in the reverse direction: given a required flow rate and a target (or maximum permissible) fluid velocity, the designer solves for the minimum acceptable internal conduit diameter.

$$Q = A \times v \quad \Longrightarrow \quad A = \frac{Q}{v} \quad \Longrightarrow \quad D = \sqrt{\frac{4A}{\pi}} = \sqrt{\frac{4Q}{\pi v}}$$

where:

- $Q$ = volumetric flow rate
- $A$ = internal cross-sectional flow area of the conduit
- $v$ = target fluid velocity
- $D$ = required internal conduit diameter

This relationship is the starting point for essentially all hose, pipe, and tube sizing decisions in hydraulic and pneumatic circuit design.

### Why Velocity Limits Drive Pipe Sizing (Not the Reverse)

It is important to recognize the design logic direction: engineers do not typically size pipes to a fixed diameter and calculate resulting velocity; rather, they select a target maximum velocity appropriate to the circuit function (suction, pressure, or return line) and back-calculate the minimum diameter needed to stay within that velocity limit at the required flow rate. This is because excessive fluid velocity in a conduit produces several compounding, undesirable effects:

- **Increased pressure loss**: since head loss scales with velocity in laminar flow and with velocity squared in turbulent flow (per the Darcy-Weisbach relationship), oversized velocity in an undersized pipe disproportionately wastes pump power as pressure drop.
- **Heat generation**: pressure drop energy is ultimately dissipated as heat in the fluid, so excessive velocity contributes to elevated system operating temperature, accelerating fluid degradation and seal wear.
- **Noise**: high-velocity flow, particularly through fittings and valves, generates audible noise and can excite vibration in piping.
- **Erosion and cavitation risk**: very high local velocities, especially in suction lines, can drop local static pressure (per Bernoulli's principle) below the fluid's vapor pressure, triggering cavitation, which causes pitting damage to pump components and valve surfaces over time.

### Standard Velocity Design Guidelines by Circuit Section

Industry practice commonly specifies distinct maximum velocity targets for different sections of a hydraulic circuit, reflecting the different risk profiles at each location:

| Circuit Section | Typical Velocity Range | Rationale |
| --- | --- | --- |
| Pump suction line | ~0.5–1.5 m/s | Minimize risk of cavitation at pump inlet, where pressure is already lowest in the circuit |
| Pressure (delivery) line | ~3–6 m/s (higher end for higher-pressure systems) | Balance pressure loss against conduit size/cost; higher-pressure-rated hose tolerates higher velocity |
| Return line | ~2–4 m/s | Moderate velocity; return-side pressure is typically low, giving more margin than suction, but excessive velocity still generates heat and noise |

[Inference: exact recommended velocity figures vary by industry reference source, application type (mobile vs. industrial), and system operating pressure; these ranges are widely cited representative guidelines rather than fixed universal values.]

For pneumatic systems, similar principles apply, though the compressibility of air and comparatively lower operating pressures generally permit somewhat higher practical velocities in delivery lines; pneumatic circuit sizing places particular emphasis on minimizing pressure drop to preserve actuator force and speed performance at the point of use, since compressed air pressure loss cannot easily be recovered downstream.

### Worked Example — Pressure Line Sizing

A hydraulic pump delivers $Q = 80 \text{ L/min}$, and the design target for the pressure line is a maximum velocity of $v = 4.5 \text{ m/s}$.

**Step 1 — Convert flow rate to consistent SI units:**

$$Q = 80 \text{ L/min} = \frac{80 \times 0.001 \text{ m}^3}{60 \text{ s}} = 1.333 \times 10^{-3} \text{ m}^3/\text{s}$$

**Step 2 — Calculate required cross-sectional area:**

$$A = \frac{Q}{v} = \frac{1.333 \times 10^{-3}}{4.5} = 2.963 \times 10^{-4} \text{ m}^2$$

**Step 3 — Calculate minimum required internal diameter:**

$$D = \sqrt{\frac{4A}{\pi}} = \sqrt{\frac{4 \times 2.963 \times 10^{-4}}{\pi}} = \sqrt{3.774 \times 10^{-4}} \approx 0.01943 \text{ m} \approx 19.4 \text{ mm}$$

The designer would then select the next standard hose or pipe size **at or above** this calculated minimum internal diameter (e.g., a standard -20 SAE dash size hose, or the nearest metric standard tube size), since selecting a size smaller than the calculated minimum would exceed the target velocity.

**Step 4 — Verify actual velocity in the selected standard size:** If the nearest standard hose has an actual internal diameter of $D_{actual} = 20 \text{ mm}$ (i.e., $A_{actual} \approx 3.14 \times 10^{-4} \text{ m}^2$), the resulting actual velocity is:

$$v_{actual} = \frac{Q}{A_{actual}} = \frac{1.333 \times 10^{-3}}{3.14 \times 10^{-4}} \approx 4.25 \text{ m/s}$$

confirming the selected hose keeps actual velocity below the 4.5 m/s design target.

### Worked Example — Suction Line Sizing

For the same pump ($Q = 80 \text{ L/min} = 1.333 \times 10^{-3} \text{ m}^3/\text{s}$), sizing the suction line to a stricter target of $v = 1 \text{ m/s}$ to avoid cavitation risk:

$$A = \frac{Q}{v} = \frac{1.333 \times 10^{-3}}{1} = 1.333 \times 10^{-3} \text{ m}^2$$



$$D = \sqrt{\frac{4 \times 1.333 \times 10^{-3}}{\pi}} \approx 0.0412 \text{ m} \approx 41.2 \text{ mm}$$

Note that the suction line diameter (≈41 mm) is substantially larger than the pressure line diameter (≈19–20 mm) for the identical flow rate — a direct consequence of the much stricter velocity limit applied to suction lines to protect against cavitation, and a common point of confusion for those new to hydraulic circuit design who might otherwise assume a single pipe size serves the whole circuit.

### Standard Sizing Conventions

In practice, engineers rarely calculate a bespoke diameter and manufacture custom conduit; instead, standard sizing systems are used:

- **SAE dash sizes**: a common U.S. industry convention expressing hose/fitting size in sixteenths of an inch of nominal internal diameter (e.g., "-8" ≈ 1/2 inch, "-12" ≈ 3/4 inch), widely used for hydraulic hose and fitting specification.
- **Metric tube/pipe OD sizing**: common in European and Asian equipment, specifying nominal outside diameter and wall thickness (e.g., 22 mm OD × 2 mm wall).
- **Nominal pipe size (NPS) / Schedule ratings**: used for rigid steel pipe in larger industrial hydraulic and pneumatic installations, specifying nominal bore and wall thickness (schedule) rating.

Selecting from these standard size tables, rather than a purely calculated arbitrary diameter, ensures compatibility with standard fittings, seals, and manufacturer component interfaces.

### Pipe Sizing Logic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 300" font-family="Arial, sans-serif">
<text x="370" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Suction vs. Pressure Line Sizing (svg_diagram)</text>

<text x="180" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a3a5c`">Suction Line</text>

<circle cx="180" cy="150" r="70" fill="`#dfe9f5`" stroke="`#3b6ea5`" stroke-width="2" />

<text x="180" y="155" text-anchor="middle" font-size="12" fill="`#1a1a1a`">D ≈ 41 mm</text>

<text x="180" y="240" text-anchor="middle" font-size="11" fill="`#1a1a1a`">v_target ≈ 1 m/s</text>

<text x="180" y="258" text-anchor="middle" font-size="11" fill="`#a53b3b`">Strict limit: cavitation risk</text>

<text x="560" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a3a5c`">Pressure Line</text>

<circle cx="560" cy="150" r="34" fill="`#dfe9f5`" stroke="`#3b6ea5`" stroke-width="2" />

<text x="560" y="155" text-anchor="middle" font-size="11" fill="`#1a1a1a`">D ≈ 20 mm</text>

<text x="560" y="240" text-anchor="middle" font-size="11" fill="`#1a1a1a`">v_target ≈ 4.5 m/s</text>

<text x="560" y="258" text-anchor="middle" font-size="11" fill="`#1a5c33`">Looser limit: cost/size trade-off</text>

<text x="370" y="285" text-anchor="middle" font-size="10" font-style="italic" fill="#555">Same flow rate Q — different diameter due to different velocity targets</text>

</svg>

### Pipe Sizing Workflow

```mermaid
flowchart TD
    A[Determine required flow rate Q<br/>from pump/actuator spec] --> B[Select target velocity v<br/>based on circuit section:<br/>suction, pressure, or return]
    B --> C[Calculate minimum area<br/>A = Q / v]
    C --> D[Calculate minimum diameter<br/>D = sqrt of 4A/pi]
    D --> E[Round up to nearest<br/>standard hose/pipe/tube size]
    E --> F[Verify actual velocity<br/>at selected standard size]
    F --> G{Actual v within target?}
    G -->|Yes| H[Size confirmed]
    G -->|No, too high| E
```

### Key Points

- Pipe and hose sizing is calculated by rearranging the continuity equation ($Q = Av$) to solve for the minimum diameter that keeps fluid velocity within an appropriate target for the specific circuit section.
- Suction lines require much stricter (lower) velocity limits than pressure lines to avoid cavitation risk, resulting in noticeably larger suction-line diameters than pressure-line diameters for the same flow rate.
- Excessive fluid velocity in an undersized conduit causes disproportionate pressure loss, heat generation, noise, and erosion/cavitation risk — the practical reasons velocity limits, not arbitrary size choices, drive the sizing calculation.
- After calculating a theoretical minimum diameter, engineers select the nearest standard hose, tube, or pipe size at or above that value (SAE dash sizes, metric OD sizing, or NPS/Schedule ratings) rather than specifying a custom size.
- Pneumatic circuit sizing follows the same underlying velocity-driven logic, with particular emphasis on minimizing pressure drop since compressed air pressure loss is difficult to recover downstream of the loss point.

**Next Steps**

- Darcy-Weisbach head loss calculation applied to sized conduit and standard fitting configurations
- Cavitation: physical mechanism, damage patterns, and suction-side design prevention
- SAE dash size, metric tube, and NPS/Schedule standard reference tables
- Pressure drop calculation across standard hydraulic fittings and valve manifolds
- Hose and tube material selection: pressure rating, temperature range, and fluid compatibility
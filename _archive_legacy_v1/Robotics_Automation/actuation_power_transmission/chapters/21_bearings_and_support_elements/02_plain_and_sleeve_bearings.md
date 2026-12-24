## Plain and Sleeve Bearings


### Overview

Plain (sliding contact) bearings support a rotating or reciprocating shaft through direct sliding contact between the shaft surface and a bearing bore, relying on a lubricant film — or, in some designs, a low-friction solid material — to separate the surfaces and minimize wear, in contrast to the rolling contact used by the ball and roller bearings discussed under Rolling Element Bearings: Ball and Roller Types. Sleeve bearings (bushings) are the simplest and most common plain bearing form: a cylindrical sleeve fitted into a housing bore, supporting the shaft along its cylindrical surface.

### Fundamental Operating Principle

**Key Points**

- Plain bearings carry load through direct surface contact between shaft and bearing bore, distinguishing them from rolling element bearings' point or line contact between discrete rolling elements and races.
- Depending on operating conditions, a plain bearing can operate in boundary lubrication (thin, incomplete lubricant film, some asperity contact), mixed lubrication (partial film), or full hydrodynamic/hydrostatic lubrication (complete fluid film separation, effectively zero metal-to-metal contact) — the lubrication regime achieved strongly affects friction, wear rate, and achievable service life.
- Because the fundamental failure/wear mechanism differs from rolling contact fatigue, plain bearing life is generally governed by wear rate under actual operating lubrication conditions rather than a statistical fatigue-life (L10) calculation as used for rolling element bearings.

### Sleeve (Bushing) Bearing Construction

**Key Points**

- A cylindrical sleeve, typically a dissimilar (softer, more wear-tolerant) material than the shaft, is pressed or otherwise fitted into a housing bore, providing the sliding surface against which the shaft rotates.
- Simple, low-cost, and compact, sleeve bearings are widely used for low-to-moderate speed, moderate-load applications where the cost and complexity of a rolling element bearing is not justified, or where the sliding contact's inherent shock/vibration damping and quiet operation is advantageous.
- Sleeve bearings can be split (two half-shells) for ease of installation/removal around an existing shaft without axial disassembly, common in larger industrial machinery main bearings (e.g., some engine and large pump/compressor crankshaft bearings).

### Diagram — Sleeve Bearing and Hydrodynamic Film

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260" font-family="sans-serif">
<text x="260" y="24" font-size="16" text-anchor="middle" font-weight="bold">Hydrodynamic Lubricant Wedge (svg_diagram)</text>
<circle cx="260" cy="150" r="90" fill="none" stroke="#333" stroke-width="3" />
<circle cx="272" cy="150" r="62" fill="none" stroke="#333" stroke-width="3" />
<path d="M 210 150 Q 240 120 300 150 Q 260 180 210 150 Z" fill="#2980b9" fill-opacity="0.3" stroke="#2980b9" stroke-width="2" />
<line x1="272" y1="150" x2="272" y2="200" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowF)" />
<text x="272" y="220" font-size="11" fill="#c0392b" text-anchor="middle">Load</text>
<text x="260" y="255" font-size="11" text-anchor="middle" fill="#2980b9">Converging oil wedge supports shaft, off-center</text>
</svg>

### Hydrodynamic Lubrication Principle

**Key Points**

- As the shaft rotates within a slightly larger bearing bore, it drags lubricant into a converging wedge-shaped gap on the loaded side, generating hydrodynamic pressure that lifts and supports the shaft, physically separating it from the bearing surface once sufficient speed is reached.
- This self-generating pressure film means the shaft center operates slightly eccentric to (offset from) the bearing bore center under load, with the eccentricity decreasing as speed increases and lubricant film thickness grows.
- Hydrodynamic lubrication requires adequate relative sliding speed to generate the wedge effect; at startup, low speed, or reversing conditions, the bearing may operate in boundary or mixed lubrication with higher friction and wear until sufficient speed develops full film separation — a condition of particular concern for machines with frequent starts/stops or very low operating speed.

### Hydrostatic Lubrication (Externally Pressurized)

**Key Points**

- Unlike hydrodynamic bearings, which generate their own lubricant film pressure purely from shaft rotation, hydrostatic bearings use an external pump to supply pressurized lubricant directly into the bearing clearance, providing full film separation even at zero or very low shaft speed.
- This eliminates the boundary-lubrication startup wear concern inherent to hydrodynamic bearings, at the cost of requiring a continuously operating external pressurization system, adding cost, complexity, and a dependency on that system's reliability.
- Used in applications demanding extremely high precision, very low friction at low/zero speed, or heavy loads at low speed where hydrodynamic film generation would be inadequate (e.g., large telescope mounts, some heavy machine tool ways, large turbine/generator thrust bearings during startup).

### Plain Bearing Material Types

**Key Points**

- **Babbitt (white metal)**: A soft tin- or lead-based alloy bonded to a steel or bronze backing shell; excellent embeddability (tolerates small contaminant particles by absorbing them into the soft surface rather than scoring the shaft) and conformability, historically and still widely used in large industrial hydrodynamic bearings (turbines, generators, large compressors).
- **Bronze/brass alloys**: Harder and more wear-resistant than Babbitt, often used as solid bushings or thin liner layers; suited to higher-load, lower-precision applications where some boundary lubrication contact is expected in normal operation.
- **Sintered (oil-impregnated) bronze/iron bushings**: Manufactured with interconnected porosity impregnated with lubricating oil during production, providing continuous low-level self-lubrication without external oil supply; common in light-duty, low-maintenance applications (small motors, appliances, light machinery).
- **Polymer/composite bearings (e.g., PTFE-lined, acetal, nylon)**: Offer inherently low friction coefficient, often suitable for dry-running (no external lubrication) operation, corrosion resistance, and quiet operation; common in food-grade, washdown, or lubrication-averse environments, generally at lower load and temperature capability than metallic bearing materials.
- **Carbon-graphite bearings**: Self-lubricating through the material's own low-friction graphite structure, tolerant of high temperature and some chemical exposure; used in specialized high-temperature or chemically aggressive applications.

### Plain Bearing vs. Rolling Element Bearing Comparison

| Attribute | Plain (Sleeve) Bearing | Rolling Element Bearing |
| --- | --- | --- |
| Friction at startup/low speed | Higher (boundary lubrication) | Lower (rolling contact throughout) |
| Friction at design speed (hydrodynamic) | Very low (full film) | Low |
| Load capacity per size | High (large bearing area) | Moderate-high (contact-stress limited) |
| Shock/vibration damping | Good (fluid film cushions) | Limited |
| Noise | Low | Moderate (rolling/impact noise) |
| Precision/stiffness | Lower (film compliance) | Higher (more rigid) |
| Radial space required | Can be compact | Often requires more radial space for equivalent load |
| Lubrication dependency | Often critical (hydrodynamic types) | Important but generally more tolerant of brief interruption |
| Typical life-limiting mechanism | Wear (lubrication-dependent) | Rolling contact fatigue (statistically rated) |

[Inference] These comparisons reflect general, widely cited engineering characterizations; specific plain and rolling bearing designs can significantly outperform or underperform these generalizations depending on the exact application, so detailed manufacturer data should govern critical selection decisions.

### Clearance and Fit Considerations

**Key Points**

- Plain bearings require a deliberately designed radial clearance between shaft and bore (larger than a typical rolling bearing's internal clearance) to allow lubricant film formation and accommodate thermal expansion of the shaft relative to the bearing during operation.
- Excessive clearance reduces hydrodynamic film pressure-generating capability and increases vibration/instability risk (including a phenomenon known as oil whirl in some high-speed hydrodynamic bearings); insufficient clearance risks metal-to-metal contact and overheating from inadequate film thickness, particularly as the shaft thermally grows during warm-up.
- Manufacturer or industry-standard clearance tables (based on shaft diameter, speed, and load) are typically used to specify appropriate running clearance rather than an arbitrary value, since both excessive and insufficient clearance degrade performance.

### Selection Workflow

```mermaid
flowchart TD
    A[Define load, speed,<br/>and operating environment] --> B{Continuous rotation<br/>at adequate speed<br/>for hydrodynamic film?}
    B -- Yes --> C{External lubrication<br/>system available/acceptable?}
    C -- Yes --> D[Hydrodynamic plain bearing<br/>Babbitt or bronze]
    C -- No --> E[Self-lubricating<br/>sintered or polymer bushing]
    B -- No, frequent<br/>start-stop or low speed --> F{Precision/zero-friction<br/>at low speed critical?}
    F -- Yes --> G[Hydrostatic plain bearing]
    F -- No --> H[Rolling element bearing<br/>generally preferred]
    D --> I[Verify clearance and<br/>lubrication supply adequacy]
    E --> I
    G --> I
```

### Applications

**Key Points**

- Large industrial turbines, generators, and compressors: hydrodynamic Babbitt-lined sleeve or tilting-pad bearings are standard for main shaft support, valued for high load capacity, vibration damping, and long service life under continuous high-speed rotation.
- Engine crankshaft and connecting rod bearings: split Babbitt or bronze-lined shell bearings operate hydrodynamically under the cyclic loading of internal combustion engines.
- Small motors, fans, and light appliances: sintered oil-impregnated bronze bushings provide low-cost, low-maintenance support where rolling bearing cost or precision is unnecessary.
- Food-grade, washdown, and corrosive environments: polymer/composite plain bearings avoid the lubrication and corrosion concerns that would affect metallic rolling element or plain bearings in these settings.
- Precision machine tool ways and heavy low-speed rotating equipment: hydrostatic bearings provide the near-zero friction and high stiffness needed at low or zero speed where hydrodynamic film generation would be inadequate.

### Example — Hydrodynamic Bearing Selection Consideration

A large industrial fan shaft, continuously operating at 1200 rpm with moderate radial load, is being evaluated for main bearing support, with the plant favoring proven, low-maintenance technology and having existing centralized oil lubrication infrastructure.

1. Continuous operation at adequate speed favors hydrodynamic film formation, making a plain sleeve bearing a technically viable alternative to a rolling element bearing for this shaft.
2. Existing centralized oil lubrication infrastructure removes what would otherwise be a practical barrier (dedicated lubrication system cost) to selecting a hydrodynamic bearing design.
3. A Babbitt-lined sleeve bearing is selected, sized per the bearing manufacturer's load-speed-clearance tables for the shaft diameter, load, and speed, with oil supply pressure and flow rate specified to maintain adequate film thickness and cooling.
4. Startup/shutdown wear at low speed (before hydrodynamic film fully develops) is accepted as a normal, low-frequency boundary-lubrication event given the fan's continuous-duty operating profile with infrequent stop/start cycles.

### Conclusion

Plain (sleeve) bearings support shafts through direct sliding contact separated by a lubricant film, most commonly generated hydrodynamically by shaft rotation itself, or in specialized applications by external hydrostatic pressurization. They offer advantages in load capacity per size, vibration damping, and quiet operation compared to the rolling element bearings discussed under Rolling Element Bearings: Ball and Roller Types, but depend more critically on adequate lubrication and sliding speed to avoid boundary-lubrication wear, making material selection, clearance design, and lubrication system adequacy central to successful application.

**Related Topics**

- Rolling Element Bearings: Ball and Roller Types
- Bearing Lubrication Methods
- Bearing Mounting and Fit Tolerances
- Bearing Failure Analysis and Diagnosis
- Shaft Alignment Methods (Dial Indicator and Laser)
- Hydrodynamic and Hydrostatic Fluid Film Theory
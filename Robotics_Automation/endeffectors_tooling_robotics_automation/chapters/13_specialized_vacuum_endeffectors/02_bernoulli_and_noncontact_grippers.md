## Bernoulli and Non-Contact Grippers


### Overview

Non-contact grippers hold, lift, and transport workpieces without mechanical clamping or sealed vacuum contact on the handled surface. Instead, they rely on a controlled fluid film (usually compressed air) or other fields (acoustic, electrostatic, magnetic) to generate a holding force. They are used where conventional suction cups or fingers would damage, contaminate, or deform the part: silicon wafers, solar cells, thin glass, OLED/LCD substrates, thin foils, and coated or polished surfaces.

**Key Points**

- A Bernoulli gripper creates a **radial air flow** between the gripper face and the workpiece; the flow produces a low-pressure region that pulls the part toward the gripper while a repulsive air cushion keeps it from touching.
- The workpiece floats at an equilibrium gap, typically on the order of 0.05 to 0.5 mm (design-dependent).
- Lateral restraint is required because the air film provides little friction; retaining pins, edge guides, or a recessed pocket are used.
- Non-contact does not mean zero contact risk: transient touch can occur during pickup, release, acceleration, and fault conditions.

### Classification of Non-Contact Grippers

| Type | Holding Mechanism | Typical Payloads | Typical Applications |
| --- | --- | --- | --- |
| Bernoulli (radial-flow) | Low pressure from high-velocity radial air flow | Wafers, solar cells, thin sheets, foils | Semiconductor, PV, packaging |
| Vortex (cyclonic) | Swirling air creates a low-pressure core | Wafers, glass, flat parts | Semiconductor, display |
| Ultrasonic (acoustic levitation) | Squeeze-film / near-field acoustic levitation | Very light, small, flat parts | Micro-assembly, MEMS, optics |
| Electrostatic | Coulomb / Johnsen-Rahbek force | Films, wafers, non-conductive sheets | Wafer handling, film transport |
| Magnetic levitation | Controlled magnetic field | Ferromagnetic or conductive parts | Cleanroom, contamination-free transport |

### Physics of the Bernoulli Effect

#### Bernoulli's Principle

For steady, incompressible, inviscid flow along a streamline:

$$p + \tfrac{1}{2}\rho v^2 + \rho g h = \text{constant}$$

where $p$ is static pressure, $\rho$ is fluid density, $v$ is flow velocity, $g$ is gravitational acceleration, and $h$ is elevation. In gripper geometries $\rho g h$ is negligible, so an increase in velocity $v$ corresponds to a drop in static pressure $p$.

#### Radial Flow Between Parallel Plates

Air is injected through a central orifice or nozzle and flows radially outward through the narrow gap $h$ between the gripper face and the workpiece. Continuity for a radial flow of volumetric rate $Q$ at radius $r$ gives:

$$v(r) = \frac{Q}{2\pi r h}$$

Because the flow area $2\pi r h$ grows with $r$, velocity falls as the air moves outward. Near the center, velocity is high and static pressure is low. Viscous losses in the thin gap are significant, so an inviscid model is only a first approximation.

#### Viscous Radial Flow (Lubrication Approximation)

For a small gap, laminar flow, and low Reynolds number, the pressure distribution across the gap follows a lubrication-type relation:

$$\frac{dp}{dr} = -\frac{6\mu Q}{\pi r h^3}$$

Integrating from the gripper outer radius $R$ (where $p = p_{atm}$) inward yields:

$$p(r) - p_{atm} = \frac{6\mu Q}{\pi h^3}\ln\!\left(\frac{R}{r}\right)$$

where $\mu$ is dynamic viscosity. This viscous term produces **positive** (repulsive) pressure near the center, while inertial acceleration near the inlet produces the **negative** (attractive) region. The net force is the balance of these two effects, which is why real Bernoulli grippers show both a suction zone and a repulsive cushion.

[Inference] The exact crossover radius and net force depend strongly on nozzle geometry, gap, and Reynolds number, and simple closed-form models are only approximate. CFD or experimental calibration is standard practice.

#### Net Lifting Force

The net force on the workpiece is the integral of the gauge pressure over the workpiece area facing the gripper:

$$F = \int_0^{R} \left(p(r) - p_{atm}\right) 2\pi r \, dr$$

For stable holding, this force must balance the workpiece weight (plus any dynamic loads):

$$F_{net} \geq m\,(g + a)\,S_f$$

where $m$ is the workpiece mass, $a$ is the acceleration during motion, and $S_f$ is a safety factor (commonly 1.5 to 2 or more depending on process risk).

#### Self-Centering and Gap Stability

As the workpiece moves closer to the gripper face, the gap $h$ decreases, the viscous repulsion rises steeply (proportional to $1/h^3$), and the part is pushed back out. As the gap grows, the attractive force falls and gravity pulls the part down. This produces a stable **equilibrium gap** $h_{eq}$ where lift and weight balance.

### Gripper Architecture

#### Main Components

- **Air inlet port**: connects to regulated compressed air supply.
- **Flow-distribution chamber (plenum)**: equalizes pressure before the nozzles.
- **Nozzle(s) or annular slot**: forms the radial flow; geometry sets performance.
- **Gripper face plate**: the surface facing the workpiece, often with a controlled flatness and finish.
- **Retaining features**: pins, ring, or pocket to restrain lateral motion.
- **Mounting interface**: flange or adapter to the robot wrist.

#### Nozzle Configurations

| Configuration | Description | Characteristics |
| --- | --- | --- |
| Single central nozzle | One orifice at the gripper center | Simple; strong center suction; less uniform on large parts |
| Multiple nozzles | Array of orifices distributed across the face | Better force distribution; higher air consumption |
| Annular (ring) slot | Circular slot generating inward or outward radial flow | Uniform flow; common in wafer grippers |
| Porous face | Sintered or porous medium spreading airflow | Very uniform, soft airflow; more contamination-prone |
| Angled nozzles | Nozzles inclined to create tangential swirl | Basis of vortex-type grippers |

#### Diagram: Bernoulli Gripper Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Bernoulli Gripper Cross-Section (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Bernoulli Gripper Cross-Section (svg_diagram)</text>

<rect x="140" y="50" width="360" height="70" fill="#d0d7de" stroke="#333" />
<text x="320" y="90" text-anchor="middle">Gripper Body</text>

<rect x="300" y="30" width="40" height="20" fill="#9ec5fe" stroke="#333" />
<text x="320" y="45" text-anchor="middle" font-size="10">Air In</text>

<rect x="312" y="120" width="16" height="10" fill="#9ec5fe" stroke="#333" />

<rect x="130" y="120" width="10" height="60" fill="#666" stroke="#333" />
<rect x="500" y="120" width="10" height="60" fill="#666" stroke="#333" />
<text x="80" y="155" text-anchor="middle" font-size="10">Retaining Pin</text>
<text x="565" y="155" text-anchor="middle" font-size="10">Retaining Pin</text>

<rect x="150" y="150" width="340" height="12" fill="#f4b183" stroke="#333" />
<text x="320" y="190" text-anchor="middle">Workpiece (floating)</text>

<line x1="200" y1="120" x2="200" y2="150" stroke="#c00" stroke-dasharray="3,2" />
<text x="235" y="140" font-size="10" fill="#c00">Gap h</text>

<line x1="320" y1="135" x2="200" y2="135" stroke="#0066cc" marker-end="url(#arr)" />
<line x1="320" y1="135" x2="440" y2="135" stroke="#0066cc" marker-end="url(#arr)" />
<text x="320" y="230" text-anchor="middle" fill="#0066cc">Radial air flow outward through gap</text>
<text x="320" y="260" text-anchor="middle" font-size="11">Low pressure region draws workpiece up; viscous cushion prevents contact</text>
</svg>

### Vortex Grippers

Vortex (cyclonic) grippers use angled or tangential nozzles to inject air into a shallow cylindrical cavity, producing a rotating flow. Centrifugal effects push air outward, creating a low-pressure core that pulls the workpiece toward the gripper.

**Key Points**

- Compared to standard Bernoulli grippers, vortex designs can generate higher holding force for a given air consumption. [Inference] The advantage varies with cavity geometry and gap.
- The swirling flow can exert a slight tangential (rotational) force on the workpiece; some designs balance this with counter-rotating nozzle patterns.
- Vortex grippers tolerate small surface irregularities and slightly warped parts better than simple single-nozzle designs. [Unverified] Tolerance depends on vendor design.
- They are widely used for wafer handling and thin, fragile sheet material.

### Ultrasonic (Acoustic Levitation) Grippers

A transducer vibrates the gripper face at ultrasonic frequency (commonly 20 kHz or higher). In the narrow gap between the vibrating face and the workpiece, the **squeeze-film effect** creates a time-averaged positive pressure that levitates the part.

**Key Points**

- Suited to small, lightweight, flat parts (MEMS chips, optical components, small wafers).
- No airflow is required, which reduces particle disturbance and air consumption.
- Levitation gap is typically very small (tens of micrometers) and load capacity is low compared with Bernoulli grippers.
- Lateral stiffness is low, so parts can drift; some designs add acoustic potential wells or mechanical guides.

### Electrostatic Grippers

Electrostatic grippers use electrodes to induce charge separation and generate an attractive force between the gripper and the workpiece. The force follows a parallel-plate-style relationship:

$$F = \frac{\varepsilon_0 \varepsilon_r A V^2}{2 d^2}$$

where $\varepsilon_0$ is vacuum permittivity, $\varepsilon_r$ is relative permittivity of the dielectric, $A$ is the effective electrode area, $V$ is applied voltage, and $d$ is the dielectric thickness or gap.

**Key Points**

- Strictly, most electrostatic chucks and grippers touch the workpiece through a thin dielectric layer, so they are "contactless" only in the sense of no vacuum seal or clamping. True gap-based electrostatic levitation is rarer and requires active control.
- Works in vacuum, where suction and Bernoulli grippers cannot operate.
- Requires high voltage (hundreds to thousands of volts) and careful charge-release handling to prevent sticking. Residual charge can delay release.
- Suitable for wafers, thin films, and some non-conductive sheets.

### Magnetic Levitation Grippers

Magnetic levitation uses electromagnets and position sensing in a closed control loop to hold a ferromagnetic or conductive workpiece at a fixed gap.

**Key Points**

- Offers truly contamination-free transport with no fluid flow or mechanical contact.
- Requires active feedback control (gap sensors plus a fast current-driver loop) because open-loop magnetic levitation is inherently unstable (Earnshaw's theorem).
- Limited to materials that respond to magnetic fields, unless a carrier or susceptor is used.
- Common in cleanroom and vacuum-chamber transport systems.

### Design Parameters and Trade-Offs

| Parameter | Effect | Design Consideration |
| --- | --- | --- |
| Supply pressure | Higher pressure raises flow and force | Limited by regulator, noise, and part fragility |
| Flow rate $Q$ | Governs film stiffness and force | Increases air consumption and cost |
| Nozzle diameter | Sets exit velocity and flow | Too small increases pressure drop; too large reduces velocity |
| Gap $h$ | Sets equilibrium and stiffness | Very small gaps raise stiffness but risk contact |
| Face plate diameter | Larger area increases integrated force | Should match workpiece size |
| Face flatness | Affects gap uniformity | Tight tolerance needed for thin wafers |
| Workpiece mass and stiffness | Determines needed force and deflection | Thin flexible parts may bow or flutter |
| Retaining pin clearance | Limits lateral drift | Too tight risks contact; too loose allows sliding |

#### Force Estimation Example

**Example**

Estimate whether a Bernoulli gripper can hold a 200 mm silicon wafer (thickness 0.725 mm) with a safety factor of 2.

1. Wafer volume: $V = \pi (0.1)^2 (0.000725) \approx 2.28 \times 10^{-5}\ \text{m}^3$
2. Silicon density: $\rho_{Si} \approx 2330\ \text{kg/m}^3$
3. Mass: $m = \rho V \approx 2330 \times 2.28 \times 10^{-5} \approx 0.053\ \text{kg}$
4. Weight: $W = m g \approx 0.053 \times 9.81 \approx 0.52\ \text{N}$
5. Required force with safety factor and an assumed horizontal-motion acceleration of $2\ \text{m/s}^2$ in the vertical direction as a conservative bound: $F_{req} = m(g + a) S_f = 0.053 \times 11.81 \times 2 \approx 1.25\ \text{N}$

**Conclusion**

A gripper must deliver a net lifting force of roughly 1.25 N or more for this scenario. Vendor Bernoulli grippers typically provide forces well above this at moderate air pressure, but actual performance must be verified from manufacturer force-versus-gap curves. [Unverified] Specific force values depend on the model and supply pressure.

#### Lateral Force Consideration

Because the air film has very low friction, horizontal acceleration must be limited or the part will slide against the retaining pins:

$$a_{max} \approx \frac{F_{lateral,allow}}{m}$$

For a wafer against pins, the allowable lateral load is governed by pin contact stress and edge-chipping risk, not by friction.

### Air Supply and Pneumatic Circuit

**Key Points**

- Use filtered, dry, oil-free compressed air. Filtration of 0.01 to 1 micron (depending on cleanliness class) is typical for cleanroom applications.
- A precision regulator stabilizes pressure; pressure fluctuation directly changes gap and force.
- A flow controller or mass-flow meter can monitor consumption and detect a dropped or missing part.
- A fast solenoid valve provides pick and release control. Bernoulli grippers release by cutting air supply, with an optional brief pressure pulse or wait time for the part to settle.
- Exhaust noise can be significant; diffusers or mufflers reduce it.

#### Diagram: Pneumatic Circuit and Control Flow

```mermaid
flowchart LR
    A[Compressed Air Source] --> B[Filter / Dryer]
    B --> C[Precision Regulator]
    C --> D[Flow Sensor]
    D --> E[Solenoid Valve]
    E --> F[Bernoulli Gripper]
    F --> G[Workpiece]
    H[Robot Controller] --> E
    D --> H
    I[Presence Sensor] --> H
```

### Sensing and Control

- **Part-presence detection**: a common technique is monitoring back-pressure or flow. When a workpiece is present, the restricted gap raises upstream pressure and reduces flow relative to the open condition.
- **Optical or capacitive gap sensors**: can confirm floating height and detect tilt.
- **Vision**: locates the workpiece before pickup and verifies alignment after placement.
- **Force feedback**: not common for non-contact grippers, but load cells at the wrist can detect unexpected contact.

**Example**

Pseudocode for a pick cycle:

```plaintext
1. Move gripper to approach height above the workpiece (gap approx. 2 to 5 mm)
2. Open air valve; wait for pressure stabilization
3. Lower slowly until gap reaches the pickup height
4. Monitor back-pressure; confirm rise indicating part capture
5. Lift and transfer with acceleration limits
6. At the destination, lower to placement height
7. Close valve; allow part to settle onto the support
8. Retract; verify part-released condition via sensor
```

### Applications

| Industry | Use Case | Why Non-Contact |
| --- | --- | --- |
| Semiconductor | Wafer transfer between cassettes and process tools | Avoids backside particle and scratch damage |
| Photovoltaics | Solar cell and wafer handling | Reduces micro-cracks in thin cells |
| Flat panel display | Glass substrate handling | Prevents surface marking on coated glass |
| Electronics | Thin PCB, flex circuit, and foil handling | Avoids deformation |
| Food and packaging | Handling delicate films or sheets | Avoids contamination or crushing |
| Optics | Lens and mirror handling | Protects polished surfaces |
| Battery manufacturing | Electrode foil and separator handling | Prevents damage and contamination |

### Advantages and Limitations

#### Advantages

- Minimal surface contact, reducing scratches, particles, and stress
- No suction cup marks or seal wear
- Can handle porous, rough, or slightly uneven surfaces that defeat vacuum cups (within limits)
- Works on one side only, with top or bottom access
- Simple, no moving parts in the basic design

#### Limitations

- Continuous compressed-air consumption, which raises energy cost
- Low lateral holding force; parts need guides or pins
- Lift capacity is modest and depends on part area and mass
- Sensitive to airflow disturbances, pressure fluctuation, and part flutter for very thin or warped parts
- Air blast may disturb loose particles; cleanliness requires filtered air
- Not usable in vacuum environments (except electrostatic or magnetic types)
- Noise from high-velocity air

### Design Guidelines and Best Practices

1. **Match gripper diameter to part size**: for wafers, the gripper face is often slightly smaller than the wafer diameter, with edge retaining features.
2. **Control the gap**: use mechanical stops or standoffs to prevent full contact under fault conditions.
3. **Limit acceleration**: keep lateral and vertical accelerations within the retaining-feature and force-margin limits.
4. **Use compliant, low-particle retaining pins**: PEEK, PTFE, or ceramic tips are typical choices.
5. **Add fail-safes**: if air supply is lost, the part drops. Consider a backup mechanical support, low-pressure alarm, or a design that keeps the part within a recessed pocket.
6. **Validate with testing**: measure force versus gap and supply pressure on the actual workpiece, including thin, warped, or coated variants.
7. **Consider environmental factors**: humidity, temperature, and air purity affect both flow behavior and cleanliness.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Part not lifted | Insufficient pressure or flow, gap too large | Raise pressure, lower approach height, verify nozzle clear |
| Part flutters or vibrates | Excess flow, thin flexible part, resonance | Reduce pressure, add damping, adjust nozzle pattern |
| Part slides laterally | Insufficient restraint, high acceleration | Add or adjust pins, reduce motion acceleration |
| Part drops mid-transfer | Supply pressure drop, valve failure | Add pressure monitoring and interlocks |
| Scratches or particles on part | Contact with pins, contaminated air | Change pin material, upgrade filtration |
| Inconsistent hold force | Regulator drift, worn or clogged nozzle | Service regulator, clean or replace nozzle |

### Related Topics

- Vacuum suction cup selection and sealing lip design
- Vortex and cyclonic gripper design and CFD modeling
- Ultrasonic near-field acoustic levitation modeling
- Electrostatic chuck physics and charge-release management
- Cleanroom compatibility, ISO classes, and particle generation testing
- Wafer-handling end-effector edge-grip designs
- Pneumatic circuit design, regulators, and mass-flow sensing for grippers
- Computational fluid dynamics (CFD) for radial-flow gripper optimization
- Safety, fail-safe design, and drop-protection strategies for end-effectors
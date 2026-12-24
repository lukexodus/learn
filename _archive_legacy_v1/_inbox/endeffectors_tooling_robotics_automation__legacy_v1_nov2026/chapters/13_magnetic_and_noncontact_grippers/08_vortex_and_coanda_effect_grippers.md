## Vortex and Coanda Effect Grippers

### Overview

**Noncontact grippers** hold a workpiece without a mechanical clamp, vacuum seal, or magnetic force. They use a controlled airflow to create a pressure deficit between the gripper and the part. The two airflow-based families covered here are:

- **Coanda (Bernoulli-type) grippers.** A jet of compressed air flows radially outward through a thin gap between the gripper face and the workpiece. The resulting low-pressure region produces lift, and the part floats at a small stand-off distance.
- **Vortex grippers.** Compressed air is injected tangentially into a shallow cylindrical cup. The swirling flow produces a low-pressure core that attracts the workpiece, also across a small gap.

Both grippers handle fragile, thin, polished, or contamination-sensitive parts such as silicon wafers, thin glass, solar cells, foils, and electrode sheets. They suit materials of any type, magnetic or not. Both depend on continuous airflow, so holding force exists only while compressed air is supplied.

**Key Points**

- Net lift is the integral of the pressure deficit over the workpiece area, and the part floats at a stand-off gap where lift balances weight.
- Coanda grippers rely on jet attachment to a curved surface and radial gap flow. Vortex grippers rely on centrifugal pressure drop in a swirl.
- Lateral (sideways) holding is weak in the floating state. Practical designs add locating pins, rings, or edge stops.
- Air consumption is substantial, because nozzles run choked at typical supply pressures.
- Quantitative force prediction is difficult. Idealized models give trends, and real values come from measurement or CFD.

### Noncontact Holding Principle

The vertical force on the workpiece is the pressure difference between the ambient air on its far face and the air in the gap:

$$F_L = \int_A \left(p_{atm} - p(r)\right)\,dA$$

The part floats at the gap $h$ where $F_L = mg$ (plus any dynamic load). Because both gripper types use flow-induced pressure rather than a seal, the part does not touch the pole face and surface contamination or damage is minimized.

### Bernoulli and Coanda Fundamentals

**Bernoulli principle.** For steady, low-Mach, incompressible flow along a streamline, $p + \tfrac{1}{2}\rho v^2 = \text{constant}$. Faster flow corresponds to lower static pressure. At the high velocities reached in thin gaps, compressibility and viscosity both matter, so this relation gives a qualitative picture.

**Coanda effect.** A jet flowing near a curved surface tends to follow that surface. Across the curved jet, the pressure gradient normal to the surface balances centrifugal acceleration:

$$\frac{\partial p}{\partial n} = \frac{\rho v^2}{R_c}$$

where $R_c$ is the local streamline radius of curvature. The jet also entrains ambient air along its free boundary, which lowers the pressure in the region it bounds. Together these effects hold the jet to the profile and produce a pressure below ambient.

**Terminology note.** Industry usage is not uniform. Many commercial "Bernoulli grippers" use a Coanda-type annular or central nozzle profile that turns the jet outward. This reference treats "Coanda gripper" as the nozzle profile that attaches and redirects the jet, and "Bernoulli effect" as the pressure-velocity relationship in the resulting radial gap flow.

(svg_diagram) The figure below shows the cross-section of a Coanda/Bernoulli gripper holding a flat workpiece. The gap is exaggerated.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Coanda Bernoulli gripper cross-section (svg_diagram)">

<title>Coanda Bernoulli Gripper Cross-Section (svg_diagram)</title>

<rect x="0" y="0" width="640" height="330" fill="`#ffffff`" />

<text x="320" y="22" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Coanda Bernoulli Gripper Cross-Section (svg_diagram)</text>

<text x="320" y="44" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Compressed air supply</text>



<path d="M200,52 L300,52 L300,112 Q300,130 282,130 L200,130 Z" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<path d="M440,52 L340,52 L340,112 Q340,130 358,130 L440,130 Z" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<text x="245" y="95" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Gripper body</text>



<rect x="150" y="170" width="340" height="16" fill="`#6c7a89`" stroke="`#333333`" stroke-width="2" />

<text x="320" y="204" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Workpiece</text>



<line x1="320" y1="56" x2="320" y2="118" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arrCoanda)" />

<line x1="312" y1="148" x2="204" y2="148" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arrCoanda)" />

<line x1="328" y1="148" x2="436" y2="148" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#arrCoanda)" />



<line x1="222" y1="132" x2="222" y2="168" stroke="`#333333`" stroke-width="1.2" />

<text x="230" y="160" font-family="sans-serif" font-size="12" fill="`#222222`">gap h</text>



<line x1="172" y1="166" x2="172" y2="136" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrForce)" />

<text x="128" y="128" font-family="sans-serif" font-size="12" fill="`#1e6b3a`">net lift F_L</text>

<line x1="320" y1="212" x2="320" y2="258" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrForce)" />

<text x="332" y="244" font-family="sans-serif" font-size="12" fill="`#1e6b3a`">weight m·g</text>



<text x="500" y="150" font-family="sans-serif" font-size="12" fill="`#222222`">p &lt; p_atm in gap</text>

<text x="130" y="82" font-family="sans-serif" font-size="12" fill="`#222222`">Coanda profile</text>

<line x1="185" y1="86" x2="292" y2="124" stroke="`#333333`" stroke-width="1" stroke-dasharray="3 3" />

<text x="320" y="300" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#c0392b`">Red = airflow (axial down the bore, then radial outward)</text>

</svg>

**Stand-off stability.** Two effects compete as the gap changes:

- Viscous radial flow between parallel plates produces an overpressure that scales approximately as $p - p_{atm} \propto \dfrac{\mu Q}{h^3}$.
- Inertial (Bernoulli-type) suction scales approximately with $\rho v^2$, where $v = Q/(2\pi r h)$, so as $\propto Q^2/h^2$.

At larger gaps the inertial suction dominates and the part is attracted. At very small gaps the viscous term grows faster and the net force becomes repulsive. The sign change gives a **stable equilibrium stand-off**: if the part moves closer, repulsion pushes it back, and if it moves away, attraction pulls it in. These scalings are laminar, incompressible idealizations. At the high velocities in real gaps the flow can be turbulent or compressible, so absolute pressures and stand-off values should come from measurement or CFD. [Inference] Stand-off distances on the order of a few tenths of a millimeter are common for flat, light parts, but this varies by design.

### Vortex Gripper Fundamentals

In a vortex gripper, compressed air enters the cup tangentially and swirls. In a vortex, the radial pressure gradient balances centripetal acceleration:

$$\frac{dp}{dr} = \frac{\rho v_\theta^2}{r}$$

so pressure decreases toward the axis. A common idealization is the **Rankine vortex**: solid-body rotation inside a core radius $r_c$ ($v_\theta = \Omega r$) and a free vortex outside it ($v_\theta \propto 1/r$). With core swirl speed $v_c$ at $r = r_c$, the center pressure deficit relative to the far field is:

$$\Delta p_{center} = \rho v_c^2$$

For a bounded cup of radius $R$, with the deficit measured relative to the rim pressure, integrating the profile gives the lift:

$$F = \pi \rho v_c^2 r_c^2\left[\tfrac{1}{4} + \ln\frac{R}{r_c}\right]$$

Lift scales with the **square of swirl speed**, with $r_c^2$, and weakly (logarithmically) with the cup-to-core ratio. This is an idealization. It neglects viscous decay of the swirl, the radial gap outflow that modifies the profile, and non-uniform nozzle injection, so real force can deviate and should be verified experimentally.

(svg_diagram) The figure below shows the top view of a vortex cup with tangential inlets.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" role="img" aria-label="Vortex gripper cup top view (svg_diagram)">

<title>Vortex Gripper Cup Top View (svg_diagram)</title>

<rect x="0" y="0" width="640" height="390" fill="`#ffffff`" />

<text x="320" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Vortex Gripper Cup Top View (svg_diagram)</text>

<circle cx="320" cy="195" r="125" fill="`#e8edf2`" stroke="`#333333`" stroke-width="3" />

<circle cx="320" cy="195" r="45" fill="`#cfd8e0`" stroke="`#333333`" stroke-width="1.5" stroke-dasharray="5 4" />

<text x="320" y="199" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Core</text>



<line x1="425" y1="213" x2="425" y2="177" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arrVortex)" />

<line x1="338" y1="90" x2="302" y2="90" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arrVortex)" />

<line x1="215" y1="177" x2="215" y2="213" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arrVortex)" />

<line x1="302" y1="300" x2="338" y2="300" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arrVortex)" />



<text x="320" y="62" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Cup wall (radius R)</text>

<text x="505" y="186" font-family="sans-serif" font-size="12" fill="`#c0392b`">Tangential</text>

<text x="505" y="202" font-family="sans-serif" font-size="12" fill="`#c0392b`">air inlets</text>

<text x="320" y="345" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Swirl velocity v_θ; pressure is lowest at the core (radius r_c)</text>

<text x="320" y="365" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Workpiece sits below the open cup face, separated by a small gap</text>

</svg>

### Comparison of Coanda and Vortex Grippers

| Attribute | Coanda / Bernoulli Gripper | Vortex Gripper |
| --- | --- | --- |
| Lift mechanism | Radial gap flow, jet attached to curved profile | Centrifugal pressure drop in swirl |
| Typical flow path | Axial feed turned radially outward | Tangential injection into a cup |
| Stand-off [Inference] | Small, often a few tenths of a millimeter | Often larger than Coanda types |
| Lateral restraint | Weak; locating pins or ring normally required | Weak; locating pins or ring normally required |
| Tolerance to non-flat or porous parts [Inference] | Lower; sensitive to gap leakage | Somewhat better; sensitive to cup rim leakage |
| Best suited to | Flat, smooth, rigid thin parts (wafers, glass, cells) | Thin, flexible, light sheets, foils, fabrics, small parts |
| Air consumption | Moderate to high | Moderate to high |
| Noise | Jet noise at the outlet; increases with flow | Swirl and exhaust noise |

Choices vary by manufacturer and geometry, so these distinctions are guidelines. Verify with supplier data for a specific part.

### Holding Force Dependencies

**Supply pressure and flow.** Higher supply pressure raises jet or swirl velocity and, in the unsaturated range, lift scales roughly with velocity squared. Nozzles are usually choked at typical supply pressures, so mass flow increases about linearly with absolute supply pressure.

**Nozzle geometry.** Slot width, nozzle diameter and count, inlet angle, and Coanda radius set the jet velocity, attachment, and swirl strength. For Coanda profiles, a smaller radius raises the normal pressure gradient $\rho v^2/R_c$ but can cause the jet to detach if the curvature is too sharp.

**Gap and stand-off.** Lift varies strongly with gap. Part thickness, weight, warp, and tilt change the equilibrium gap.

**Gripper diameter and active area.** For the vortex model, lift scales with $r_c^2$ and with a logarithmic term in $R/r_c$. For Coanda grippers, a larger working face spreads the pressure deficit over more area.

**Workpiece mass and stiffness.** Heavy parts need a smaller equilibrium gap, which pushes the gap toward the repulsive regime, so there is an upper payload limit per gripper. Thin flexible parts can deform toward the low-pressure region, which changes the gap distribution and may cause fluttering.

**Surface and porosity.** Perforated, porous, or textured parts leak flow and lose pressure deficit. Very rough surfaces change the effective gap.

**Edge overhang and size.** If the part is smaller than the active area, the pressure deficit acts only on part of the face and force drops.

**Air density and temperature.** Lift scales with $\rho v^2$, so changes in air density, altitude, humidity, and temperature shift performance.

**Contamination and wear.** Particles or condensate clog small nozzles and change the jet. Nozzle wear modifies flow.

**Dynamic loads.** Acceleration, vibration, and sudden airflow disturbances shift the equilibrium gap and can cause lateral drift.

### Air Consumption and Energy

For a nozzle at supply pressure above about twice ambient, the flow is choked and the mass flow is:

$$\dot m = C_d \, 0.0404\,\frac{A\,p_0}{\sqrt{T_0}}$$

with $A$ in m², $p_0$ the absolute supply pressure in Pa, $T_0$ in K, and $\dot m$ in kg/s. The constant $0.0404$ applies to air. Using $C_d = 0.8$, $T_0 = 293$ K, and $p_0 = 6.013 \times 10^5$ Pa (5 bar gauge):

| Nozzle Configuration | Mass Flow (g/s) | Volume Flow (NL/min) |
| --- | --- | --- |
| 1 × 1.0 mm | 0.89 | 44.4 |
| 2 × 1.0 mm | 1.78 | 88.9 |
| 2 × 1.5 mm | 4.01 | 199.9 |
| 1 × 2.0 mm | 3.57 | 177.7 |

[Inference] Compressed air energy is commonly estimated at around 0.1 kWh per normal cubic meter, so 50 NL/min of continuous flow (3 Nm³/h) corresponds to roughly 300 W of compressor input, and 100 NL/min to roughly 600 W. Actual compressor efficiency varies. Because the airflow is continuous while holding, noncontact grippers can cost more to operate than vacuum cups. Pulsing the supply only during transfer, using sensor-triggered shutoff, and choosing efficient nozzle geometries reduce consumption.

### Worked Example: Handling a 300 mm Silicon Wafer

**Example**

A 300 mm wafer (775 µm thick, silicon density 2330 kg/m³) is held by several 60 mm vortex cups ($R = 30$ mm, core radius $r_c = 10$ mm) with a safety factor of 2 on weight.

```python
import math

RHO = 1.204   # air density, kg/m^3
G = 9.80665

def vortex_lift(v_c, r_core, r_cup):
    """Idealized Rankine-vortex lift of one bounded cup (N)."""
    return math.pi * RHO * v_c**2 * r_core**2 * (0.25 + math.log(r_cup / r_core))

def required_swirl(weight, safety, n_cups, r_core, r_cup):
    """Swirl speed at the core radius needed for the target lift (m/s)."""
    per_cup = safety * weight / n_cups
    k = vortex_lift(1.0, r_core, r_cup)
    return math.sqrt(per_cup / k)

def choked_mass_flow(area, p0_abs, t0=293.15, cd=0.8):
    """Choked air mass flow through a nozzle (kg/s)."""
    return cd * 0.0404 * area * p0_abs / math.sqrt(t0)

mass = math.pi * 0.15**2 * 775e-6 * 2330        # 300 mm wafer, 775 um, silicon
weight = mass * G
print(f"wafer mass {mass*1e3:.1f} g, weight {weight:.3f} N")
for n in (1, 3, 4, 6):
    v = required_swirl(weight, 2.0, n, 0.010, 0.030)
    print(f"{n} cup(s) of 60 mm: core swirl needed ~ {v:5.1f} m/s")

a = 2 * math.pi * (0.5e-3) ** 2                  # two 1.0 mm nozzles
md = choked_mass_flow(a, 6.013e5)
print(f"per cup, 2 x 1.0 mm nozzles @ 5 bar(g): {md*1e3:.2f} g/s = {md/1.204*6e4:.1f} NL/min")
```

**Output**



```
wafer mass 127.6 g, weight 1.252 N
1 cup(s) of 60 mm: core swirl needed ~  70.1 m/s
3 cup(s) of 60 mm: core swirl needed ~  40.4 m/s
4 cup(s) of 60 mm: core swirl needed ~  35.0 m/s
6 cup(s) of 60 mm: core swirl needed ~  28.6 m/s
per cup, 2 x 1.0 mm nozzles @ 5 bar(g): 1.78 g/s = 88.9 NL/min
```

Interpretation: a single 60 mm cup would need an impractically high idealized swirl speed, while four cups reduce the requirement to about 35 m/s each. The consumption for four cups is about $4 \times 88.9 \approx 356$ NL/min, which is large. The model is idealized. Measure the actual lift and flow on the real hardware before committing to a design, because real cups can differ substantially from the Rankine estimate.

### Lateral Restraint and Positioning

A floating part has little resistance to sideways motion, because there is no solid contact and the centering effect of the flow is small. Reliable handling therefore adds mechanical constraint:

- **Locating pins or posts** around the part perimeter, usually made of soft or low-particle material for wafers.
- **Edge rings or rails** that surround the part and limit drift.
- **Contact pads** with friction at specific zones for vertical or inverted gripping.
- Limiting horizontal acceleration so the part does not travel far in the stop-to-stop interval.

For inverted or vertical handling, the gripper must overcome the full weight and rely on stops or contact points to resist the load, since the pressure deficit acts normal to the face. Use a larger safety factor and test the failure case.

### Design and Integration Considerations

- **Air quality.** Use filtered, dry, oil-free compressed air to avoid nozzle clogging and workpiece contamination. For cleanroom or semiconductor use, specify filtration and particle limits appropriate to the process.
- **Pressure regulation.** A precision regulator stabilizes lift, since lift depends on supply pressure.
- **Valving.** A fast valve close to the gripper limits dead volume and gives quick release.
- **Multiple heads.** Arrays of cups spread load across large or flexible parts. Maintain equal flow and spacing to avoid tilting.
- **Surface compatibility.** Use materials and surface finishes on the gripper face that tolerate occasional contact without marking the part.
- **Static charge.** Dry airflow can generate electrostatic charge on insulating parts. An ionizer may be required for electrostatic-sensitive parts.
- **Noise and exhaust.** Include mufflers or exhaust routing where noise limits apply.
- **Sensing.** Back-pressure or flow sensors, plus proximity or optical sensors, detect part presence and gap changes. A change in supply back-pressure often indicates whether a part is close.

```mermaid
flowchart TD
    A["Define part: mass, thickness, flatness, porosity"] --> B{"Part flat, smooth, non-porous?"}
    B -- "Yes" --> C{"Rigid or thin and flexible?"}
    B -- "No / porous / textured" --> D["Consider vacuum, needle, or other gripper"]
    C -- "Rigid, flat" --> E["Coanda / Bernoulli gripper"]
    C -- "Thin, flexible, light" --> F["Vortex gripper"]
    E --> G["Add lateral stops or pins"]
    F --> G
    G --> H["Size nozzles and supply pressure for worst-case weight x safety factor"]
    H --> I["Check air consumption and noise limits"]
    I --> J["Validate lift and drift experimentally"]
```

### Control and Operation

- **Pickup.** Open the supply valve as the gripper approaches within its working range. The part rises toward the stand-off gap.
- **Hold.** Maintain steady pressure. A supply droop reduces lift, so monitor supply pressure.
- **Release.** Closing the valve ends lift and the part settles onto its support. Release is nearly instantaneous, and no blow-off pulse is needed.
- **Presence detection.** Back-pressure or flow monitoring can confirm that a part is held and flag loss of part.
- **Soft transitions.** Ramping the supply pressure can reduce flutter at pickup of thin parts.

### Typical Applications

- Silicon wafers and solar cells, where contact causes micro-cracks or particles.
- Thin and large-format glass panels.
- Foils, films, and battery electrode sheets.
- Textiles, fabric, and light sheet goods, where vortex grippers are common.
- Printed circuit boards and delicate electronics.
- Food and other surface-sensitive products, with attention to hygiene and air quality.

### Safety and Failure Modes

- **Air supply loss drops the part.** There is no passive holding. Use supply monitoring, backup air reservoirs sized for a safe put-down, or lateral and underside catch features.
- **Part flutter or tilt.** Thin or warped parts may oscillate or contact the gripper. Adjust pressure, add supports, or change the nozzle pattern.
- **Unexpected lateral slide.** Acceleration can move the part beyond the stops.
- **Clogged or worn nozzles.** Flow changes silently reduce lift. Include filtration and periodic checks.
- **Noise.** Check workplace noise limits and mufflers.
- **Airflow disturbance.** Nearby drafts or exhaust flows can disturb a floating part.
- **Safety factors.** [Inference] Safety factors of 2 or higher on weight are common for horizontal handling, with higher factors for vertical or inverted handling. Follow the applicable machinery safety standards for the installation.

### Selection Checklist

1. Record part mass, size, thickness, material, flatness, and porosity.
2. Decide the handling orientation: horizontal, vertical, or inverted.
3. Choose between Coanda-type and vortex-type grippers using the part properties.
4. Size the number of grippers and active area for weight times the safety factor.
5. Estimate nozzle flow with the choked-flow relation and confirm air supply capacity.
6. Define lateral restraint features (pins, rings, edge stops).
7. Specify air filtration, regulation, valve placement, and static control.
8. Measure lift and drift on a prototype at the real supply pressure and temperature.
9. Add presence and supply-pressure monitoring and a safe response to air loss.
10. Review noise and compressed-air cost.

### Common Pitfalls

- Relying on the idealized lift formula without measuring real lift.
- Ignoring lateral restraint and expecting the part to stay centered by itself.
- Applying a single large cup to a heavy part instead of distributing lift across several cups.
- Underestimating air consumption and compressor cost.
- Running with contaminated or wet air, which clogs nozzles and contaminates parts.
- Using noncontact grippers on porous, perforated, or strongly warped parts without testing.
- Forgetting a safe-state design for air supply loss.

**Conclusion**

Coanda and vortex grippers hold parts through flow-induced pressure deficits rather than contact. Coanda grippers create lift from a radial, curved-profile jet in a thin gap and settle at a stable stand-off, while vortex grippers create a low-pressure core with a tangential swirl and lift scales approximately with the square of swirl velocity. Both depend on continuous airflow, provide little lateral restraint on their own, and consume significant compressed air. Reliable designs distribute load across multiple heads, include mechanical locating features, protect against supply loss, and validate force and drift by testing rather than relying only on idealized models.

**Related Topics**

- Bernoulli grippers and radial gap flow analysis
- Ultrasonic (acoustic levitation) noncontact grippers
- Electrostatic and electroadhesion grippers
- Vacuum cups and Venturi/ejector vacuum generation
- Computational fluid dynamics (CFD) of gripper nozzles
- Compressed-air system design, filtration, and energy efficiency
- Semiconductor wafer-handling end-effectors
- Sensing and presence detection for noncontact grippers
- Safety design for pneumatic end-effectors
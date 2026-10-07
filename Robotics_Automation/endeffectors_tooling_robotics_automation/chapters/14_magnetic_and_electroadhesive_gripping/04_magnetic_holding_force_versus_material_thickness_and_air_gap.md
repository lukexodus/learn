## Magnetic Holding Force versus Material Thickness and Air Gap


### Overview

The holding force of a magnetic gripper (permanent, switchable permanent, electro-permanent, or electromagnetic) is not a fixed number. It is the result of a magnetic circuit that includes the gripper, the air gap, and the **workpiece itself**. Two variables dominate real-world performance: the **thickness of the ferromagnetic workpiece**, which determines how much flux the part can carry before saturating, and the **air gap** between the pole faces and the part, which determines how much magnetomotive force is lost before flux reaches the part.

Catalog ratings are normally stated for thick, clean, ground, low-carbon steel at zero air gap. On thin, coated, rough, curved, hardened, or alloyed parts, delivered force is often a small fraction of the rating. Understanding the physics behind the two dependencies allows a designer to read manufacturer derating curves correctly, plan test programs, and select pole geometry for a given part family.

**Key Points**

- Force follows the flux density squared: $F = \frac{B^2 A}{2\mu_0}$. Anything that reduces flux reduces force quadratically.
- **Thickness effect**: force rises with thickness until the part is thick enough to carry all the flux the gripper can deliver, then it plateaus (the saturation-limited to magnet-limited transition).
- **Air-gap effect**: force falls steeply and nonlinearly as the gap grows, because air has a relative permeability of 1 and dominates the reluctance of the circuit.
- The two effects interact: a thin part saturates earlier, so its force-versus-gap curve is lower and, at small gaps, flatter than that of a thick part.
- Material grade, surface finish, contact coverage, and temperature further modify the result.

### Magnetic Circuit Foundation

#### Series Reluctance Model

The flux path passes from the magnet through the gripper poles, across two air gaps into the workpiece, through the workpiece between the poles, and back across the gaps:

$$\Phi = \frac{\mathcal{F}_{mag}}{\mathcal{R}_{int} + 2\mathcal{R}_{g} + \mathcal{R}_{part}}, \qquad \mathcal{R} = \frac{l}{\mu_0 \mu_r A}$$

where $\mathcal{F}_{mag}$ is the effective magnet MMF, $\mathcal{R}_{int}$ is the internal reluctance of the gripper (including any shunt and leakage paths), $\mathcal{R}_g$ is the reluctance of each air gap, and $\mathcal{R}_{part}$ is the workpiece reluctance. Because $\mu_r \approx 1$ in the gap and $\mu_r$ is in the hundreds to thousands in iron, even a small gap can equal or exceed the reluctance of a long iron path.

#### Force from Flux

$$F = \frac{B_g^2 A_p}{2\mu_0}, \qquad B_g = \frac{\Phi_g}{A_p}$$

where $B_g$ is gap flux density and $A_p$ is the pole-face area in contact. For a two-pole gripper the total force is the sum over both pole faces.

#### Magnet Operating Point

A permanent magnet does not supply a fixed MMF. It operates at the intersection of its demagnetization curve and the load line set by the circuit permeance:

$$B_m = B_r + \mu_0 \mu_{rec} H_m, \qquad \text{(linear recoil region approximation)}$$

Increasing gap lowers circuit permeance, which moves the operating point toward lower flux and higher demagnetizing field. This is why permanent-magnet force loss with gap is generally softer than the inverse-square ideal, while an electromagnet with fixed coil MMF behaves closer to the ideal law until saturation. [Inference] The relationship is design-specific; measured data are the most reliable source.

### Effect of Workpiece Thickness

#### Saturation Mechanism

The workpiece cross-section between the poles limits the flux that can pass through it:

$$\Phi_{part,max} \approx B_{sat} \cdot t \cdot w_{eff}$$

where $B_{sat}$ is the saturation flux density of the material (about 1.5 to 2.1 T for common steels; [Unverified] grade-dependent), $t$ is thickness, and $w_{eff}$ is the effective width of the flux path in the part. When the gripper attempts to push more flux than this limit, the workpiece saturates: its permeability collapses toward that of air, its reluctance rises sharply, and surplus flux leaks around the poles instead of passing through the part.

#### Regimes

| Regime | Condition | Behavior |
| --- | --- | --- |
| Saturation-limited (thin) | $\Phi_{avail} > B_{sat} t\, w_{eff}$ | Force proportional to what the part can carry; rises roughly with thickness; flux leaks or penetrates to sheets below |
| Transitional | $\Phi_{avail} \approx B_{sat} t\, w_{eff}$ | Force rises with diminishing slope |
| Magnet-limited (thick) | $\Phi_{avail} < B_{sat} t\, w_{eff}$ | Force plateaus at the gripper's rated value; further thickness adds nothing |

#### Approximate Thickness Scaling

In the saturation-limited regime, with the part carrying its saturation flux and that flux concentrated across the pole area:

$$F \approx \frac{(B_{sat}\, t\, w_{eff} / A_p)^2 A_p}{2\mu_0} \cdot k_{leak}$$

so force scales roughly with $t^2$ at small thickness, softened by leakage and by the fact that only part of the flux is usable. [Inference] Measured curves are typically between linear and quadratic in this region and flatten smoothly into the plateau rather than showing a sharp corner.

#### Practical Thickness Guidance

- A **minimum thickness** for full rated force is usually published; for a given gripper it depends on pole pitch (wider pitch needs thicker material because flux runs deeper).
- **Critical thickness** can be estimated by equating flux supply and part capacity:

$$t_{crit} \approx \frac{\Phi_{gripper}}{B_{sat}\, w_{eff}}$$

- Narrow pole pitch reduces $t_{crit}$ by confining flux near the surface, which is why fine-pitch multipole faces are preferred for thin sheet.

**Example**

A gripper delivers a usable flux of $\Phi = 0.6\ \text{mWb}$ through a part between two poles, with effective flux-path width $w_{eff} = 30\ \text{mm}$ and steel saturation $B_{sat} = 1.7\ \text{T}$. Estimate the thickness above which force plateaus.

1. Critical thickness: $t_{crit} = \frac{\Phi}{B_{sat} w_{eff}} = \frac{0.6 \times 10^{-3}}{1.7 \times 0.030} \approx 1.18 \times 10^{-2}\ \text{m}$
2. So $t_{crit} \approx 11.8\ \text{mm}$

**Conclusion**

Below roughly 12 mm the part limits the force, and above it the gripper does. A 2 mm sheet therefore uses only about $2/11.8 \approx 17\%$ of the flux-carrying capacity needed to reach full rating, so delivered force is strongly reduced (and, with a flux-quadratic relationship, potentially reduced even more). [Unverified] The assumed flux and width are illustrative; use manufacturer data for a real gripper.

#### Consequences for Thin Sheet

- **Reduced holding force** relative to the catalog rating.
- **Flux penetration** into the sheet beneath, promoting **double picks** in stacks.
- **Local deformation** or dimpling of very thin sheet under concentrated flux.
- **Lower shear capacity**, since friction depends on the normal force.

### Effect of Air Gap

#### Ideal Relationship

With negligible iron reluctance and total gap $2g$:

$$B_g \approx \frac{\mu_0 \mathcal{F}_{mag}}{2g}, \qquad F \approx \frac{\mu_0 A_p \mathcal{F}_{mag}^2}{8 g^2} \propto \frac{1}{g^2}$$

This shows the trend: doubling the gap cuts force to roughly a quarter in the linear regime.

#### Realistic Behavior

- **Near zero gap**, the iron reluctance and saturation dominate, so force is limited by material rather than gap and the curve is relatively flat.
- **At moderate gaps**, the inverse-square-like decline appears.
- **At large gaps**, fringing and leakage flux dominate, and the effective pole area is larger than the geometric area, so force falls more slowly than $1/g^2$ but is very small in absolute terms.

[Inference] Manufacturer curves for permanent-magnet grippers commonly show a steeper drop than a naive linear model at small gaps and a slower decay at larger gaps; the exact shape depends on pole geometry and magnet grade.

#### Sources of Effective Air Gap

| Source | Typical Effect |
| --- | --- |
| Paint, powder coat, or plating | Adds a non-magnetic layer equal to coating thickness |
| Mill scale, rust, or oxide | Irregular gap, often 0.05 to 0.3 mm or more |
| Oil, coolant, or dirt film | Adds gap and reduces friction |
| Burrs and edge roll-over | Prevent flat seating; local gaps |
| Surface roughness | Effective gap on the order of the roughness amplitude |
| Curvature or warp | Line or point contact instead of area contact |
| Wear plates on the gripper | Fixed additional gap by design |
| Sheet-to-sheet gaps in a stack | Reduce flux reaching lower sheets |
| Tilt at touch-down | Wedge-shaped gap, partial coverage |

[Unverified] Typical gap values vary widely by material, process, and cleanliness; measure them on production parts.

#### Gap Sensitivity Index

A convenient measure is the fractional force loss per unit gap:

$$S_g = -\frac{1}{F}\frac{dF}{dg}$$

In the ideal inverse-square regime $S_g = 2/g$, so the relative sensitivity is greatest at small gaps. This is why the first tenths of a millimeter of paint or scale cost more force than later increments.

**Example**

Using the ideal relationship, compare force at two gaps for a permanent magnet gripper whose total effective gap (each pole) is $g_1 = 0.1\ \text{mm}$ versus $g_2 = 0.4\ \text{mm}$ with all else equal (and away from saturation).

1. Ratio: $\frac{F_2}{F_1} = \left(\frac{g_1}{g_2}\right)^2 = \left(\frac{0.1}{0.4}\right)^2 = 0.0625$
2. So force falls to about 6 % of its value for a 4x larger gap

**Conclusion**

The ideal model overstates the loss for real grippers because of saturation at small gaps and fringing at larger gaps, but it correctly indicates the severity: a few tenths of a millimeter of paint, oil, or scale can remove most of the holding force. Practical designs therefore use supplier derating curves and include cleaning or wiping stations in the process.

### Combined Thickness and Air-Gap Interaction

The two variables are not independent:

- **Thin part, small gap**: the part saturates first; force is limited by the part and is lower than rating even at zero gap.
- **Thin part, larger gap**: the gap reduces flux below the saturation threshold, so the part is no longer saturated but force is small because flux is low.
- **Thick part, small gap**: force approaches the gripper rating.
- **Thick part, larger gap**: gap-limited; force decays as the gap grows.

Consequently the force-versus-gap curves for different thicknesses cluster together at large gaps (gap-limited) and separate at small gaps (thickness-limited).

#### Diagram: Force versus Air Gap for Different Thicknesses (Schematic)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="12">
<title>Holding Force versus Air Gap (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Holding Force versus Air Gap (svg_diagram)</text>

<line x1="80" y1="300" x2="580" y2="300" stroke="#333" stroke-width="2" />
<line x1="80" y1="300" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="330" y="335" text-anchor="middle">Air gap (mm)</text>
<text x="30" y="175" text-anchor="middle" transform="rotate(-90 30 175)">Holding force (% of rating)</text>

<text x="80" y="318" text-anchor="middle" font-size="10">0</text>
<text x="205" y="318" text-anchor="middle" font-size="10">0.25</text>
<text x="330" y="318" text-anchor="middle" font-size="10">0.5</text>
<text x="455" y="318" text-anchor="middle" font-size="10">0.75</text>
<text x="580" y="318" text-anchor="middle" font-size="10">1.0</text>
<text x="70" y="304" text-anchor="end" font-size="10">0</text>
<text x="70" y="55" text-anchor="end" font-size="10">100</text>

<path d="M80,55 C120,80 160,130 220,190 C300,240 420,275 580,290" fill="none" stroke="#1565c0" stroke-width="2.5" />
<text x="140" y="90" fill="#1565c0" font-size="11">Thick plate (10 mm)</text>

<path d="M80,130 C120,150 170,185 230,220 C310,255 430,280 580,293" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="140" y="150" fill="#2e7d32" font-size="11">Medium (3 mm)</text>

<path d="M80,220 C120,232 170,250 230,265 C310,278 430,290 580,297" fill="none" stroke="#c62828" stroke-width="2.5" />
<text x="140" y="212" fill="#c62828" font-size="11">Thin sheet (1 mm)</text>
<text x="330" y="355" text-anchor="middle" font-size="10">Schematic only; real curves depend on gripper design, pole pitch, and material</text>
</svg>

### Diagram: Force versus Thickness

```mermaid
flowchart LR
    A[Very thin sheet] -->|Part saturates first| B[Force limited by part; low; flux leaks and penetrates stack]
    B -->|Thickness increases| C[Transitional: force rises, slope decreasing]
    C -->|Thickness exceeds critical| D[Magnet-limited plateau: rated force reached]
    D -->|Gap or coating added| E[Gap-limited: force drops with gap]
```

### Other Modifiers of Holding Force

| Factor | Effect | Notes |
| --- | --- | --- |
| Material grade | Low-carbon steel gives highest force; alloy, tool, and high-carbon steels reduce it; hardened material lowers permeability | Manufacturers publish material factors, often 0.6 to 1.0 or lower for hard or high-alloy steels ([Unverified] values vary) |
| Cast iron | Lower saturation and permeability than mild steel | Substantial derating |
| Stainless steels | Ferritic and martensitic are magnetic; most austenitic are weak or non-magnetic | Test the actual grade and condition (cold work can induce magnetism) |
| Contact coverage | Force scales with the fraction of pole area actually seated | Holes, edges, narrow parts, and small parts reduce coverage |
| Surface finish | Ground or smooth surfaces give near-zero effective gap; rough surfaces add gap | Rough sawn or flame-cut edges perform poorly |
| Temperature | Magnet strength falls with temperature; permeability of steel changes; Curie point limits absolute range | NdFeB grades commonly have limits between about 80 and 200 °C; SmCo higher ([Unverified] grade-specific) |
| Part size and geometry | Small parts cannot span the poles; long parts overhang | Force depends on how many poles are covered |
| Pole pitch | Sets flux penetration depth | Match to thickness |
| Residual magnetism | Can add or reduce apparent force and affect release | Track after magnetization or demagnetization |

### Derating Model for Design

Combine effects into a practical estimate:

$$F_{hold} = F_{rated} \cdot k_t \cdot k_g \cdot k_m \cdot k_c \cdot k_T \cdot k_s$$

where $k_t$ is thickness, $k_g$ is air gap, $k_m$ is material, $k_c$ is contact coverage, $k_T$ is temperature, and $k_s$ is a surface-finish or condition factor if not already captured in $k_g$. Factors are multiplied because each reduces flux or usable area, though they are not strictly independent (thickness and gap interact as described above), so multiplication can misestimate combined losses. [Inference] Multiplication is a conservative planning convention when factors come from independent vendor charts; combined testing is preferred.

#### Required Force Check

$$F_{req} = S_f \cdot m\,(g_0 + a_v), \qquad \mu\, F_{hold} \geq S_f \cdot m \cdot a_h$$

where $g_0 = 9.81\ \text{m/s}^2$, $S_f$ is the safety factor, $\mu$ is the friction coefficient (often 0.1 to 0.5 and lower on oily surfaces), and $a_v$, $a_h$ are vertical and horizontal accelerations.

**Example**

A 4 mm thick, lightly oiled mild steel blank of 6 kg is lifted vertically with $a_v = 3\ \text{m/s}^2$, $S_f = 3$. The gripper is rated at 400 N. Supplier charts give $k_t = 0.55$ for 4 mm at the selected pole pitch, and $k_g = 0.75$ for the expected oil and scale gap. Assume $k_m = 1.0$, $k_c = 1.0$, $k_T = 1.0$.

1. Effective force per gripper: $400 \times 0.55 \times 0.75 = 165\ \text{N}$
2. Required vertical force: $F_{req} = 3 \times 6 \times (9.81 + 3) \approx 230.6\ \text{N}$
3. Gripper count: $N \geq 230.6 / 165 \approx 1.4$, so 2 grippers

**Conclusion**

Two grippers meet the vertical check. The shear check (with low oil-film friction) and stability against tilting of a large blank normally require more contact points or mechanical edge stops. Real qualification should include force measurement on the actual part with the actual surface condition.

### Measurement and Test Methods

| Method | Description | Notes |
| --- | --- | --- |
| Pull-off test with load cell | Gripper on part; measure the force at detachment normal to the surface | Standard method; use consistent pull speed and alignment |
| Shear (slide) test | Pull parallel to the surface until slip | Gives the friction-limited capacity directly |
| Calibrated shim method | Insert non-magnetic shims (paper, brass, plastic) of known thickness to generate a force-versus-gap curve | Practical for building derating data |
| Thickness sweep | Test plates or shims stacked from thin to thick | Reveals the saturation-to-plateau transition |
| Hall-effect flux probe | Measures gap flux density at the pole face | Enables comparison of flux and force |
| Gaussmeter mapping | Maps surface field in OFF and ON states | Checks residual field and uniformity |
| Finite element analysis | Simulates the circuit with nonlinear B-H curves | Useful to explore geometry; verify with measurement |

**Key Points**

- Test on production parts with production surface condition, including oil, coating, and scale.
- Repeat pull-off tests several times and at different positions on the part; report the minimum and the spread, not only the average.
- Record temperature, since magnet strength changes with it.
- Use the lowest observed value with a suitable safety factor for design.

### Modeling with Finite Element Analysis

- Use a **nonlinear B-H curve** for the workpiece and yoke; linear permeability gives wrong saturation behavior.
- Model the **magnet** with its demagnetization curve and recoil permeability, including the operating-point shift with gap.
- Include **fringing and leakage** by modeling surrounding air (open boundary or a sufficiently large air region).
- Sweep **gap** and **thickness** parametrically to generate design charts.
- Compute force by the **Maxwell stress tensor** or virtual work on the workpiece.
- Validate against a small number of measured pull-off points before trusting the model.

```mermaid
flowchart TD
    A[Define gripper geometry, magnet grade, pole pitch] --> B[Assign nonlinear B-H curves to part and yoke]
    B --> C[Parametric sweep: thickness and air gap]
    C --> D[Solve magnetostatic problem]
    D --> E[Compute force via Maxwell stress tensor]
    E --> F[Compare with pull-off test data]
    F --> G{Agreement acceptable?}
    G -- No --> H[Refine mesh, material data, leakage model]
    H --> C
    G -- Yes --> I[Generate derating charts for design]
```

### Design Strategies to Improve Force on Thin or Gapped Parts

| Strategy | Effect |
| --- | --- |
| Narrow pole pitch (multipole faces) | Confines flux near the surface, raising force on thin sheet and reducing penetration into a stack |
| Increase pole area (where the part is thick enough) | Raises force in the magnet-limited regime |
| Add compliance or floating shoes | Reduces gap from tilt and curvature |
| Clean the part | Removes oil and debris gaps; blow-off or wiping before pick |
| Use thin, hard, minimal wear plates | Limits fixed additional gap |
| Use higher-energy magnet grades | Raises available MMF when the gap is significant |
| Use multiple smaller grippers | Better coverage and balance on large or warped parts |
| Use hybrid vacuum-and-magnet tooling | Vacuum covers thin non-ferrous zones; magnets cover ferrous zones |
| Choose electromagnetic grippers with current control | Adjust current to match thickness (lower current reduces double-pick risk) |
| Add mechanical edge stops | Carry shear when friction is uncertain |

### Application Guidelines by Thickness Range

| Thickness Range | Typical Behavior | Recommended Approach |
| --- | --- | --- |
| Below about 1 mm | Strongly saturation-limited; high double-pick risk; dimpling risk | Vacuum preferred; if magnets are used, fine-pitch faces, low field, fanning magnets, double-blank detection |
| 1 to 3 mm | Saturation-limited to transitional | Narrow-pitch poles, generous derating, air knives and separators |
| 3 to 10 mm | Transitional to near plateau | Match pole pitch; verify with test; check shear |
| Above 10 mm | Magnet-limited plateau | Rated force approachable; gap and material factors dominate |

[Unverified] Ranges are indicative only; actual boundaries depend on gripper design and material.

### Safety and Reliability Considerations

- **Never use catalog force for design without derating**: the rating corresponds to ideal conditions.
- **Unexpected gap growth**: burrs, debris, or a tilted approach can drop the force during transfer; add sensing (part presence, weight, or flux) and mechanical backups for suspended loads.
- **Double picks** are a machine-safety concern in press lines; use detection and separation.
- **Environmental drift**: temperature rise reduces magnet strength and steel permeability; account for worst-case conditions.
- **Regulatory context**: lifting attachments and robot cells fall under applicable machinery and lifting standards (for example EN 13155 for non-fixed load lifting attachments, ISO 10218 for robots, and ISO 13849 for safety-related control functions). Verify current versions and regional requirements.
- **Strong magnetic fields**: interference with pacemakers and other implants; establish exclusion zones and signage.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Force well below rating on thin sheet | Part saturation | Use narrow pitch, check thickness against critical value, consider vacuum |
| Force varies between parts of the same batch | Different coating, scale, or surface condition | Clean parts, standardize surface, retest with worst case |
| Sudden force loss during transfer | Tilt, debris, or slip of the gripper on the part | Add compliance, guides, state and weight sensing |
| Force drops over weeks or months | Magnet demagnetization, corrosion, wear plate growth | Inspect coating and wear plates, check temperature exposure, retest |
| Two sheets lifted | Flux penetration | Narrow pitch, lower field (electromagnetic), fanning magnets, air knife, detection |
| Force differs from FEA prediction | Wrong B-H data, missing leakage, gap not modeled | Update material data, add gap and leakage, calibrate with test points |
| Weak grip on stainless parts | Austenitic grade, low permeability | Verify magnetic response, switch to vacuum or clamps |
| Part slips despite adequate normal force | Oil film, low friction | Add edge stops, reduce acceleration, higher-friction faces |
| Inconsistent pull-off test results | Misalignment, varying gap, temperature | Standardize fixtures, pull normal to surface, control temperature |

### Related Topics

- Magnetic circuit analysis with nonlinear B-H curves and finite element modelling
- Pole pitch design and multipole face optimization for thin sheet
- Electro-permanent and electromagnetic gripper current control by thickness recipe
- Fanning magnets, destacking, and double-blank detection
- Residual magnetism, remanence, and demagnetization techniques
- Magnet grades, temperature coefficients, and demagnetization limits
- Friction, shear capacity, and edge-stop design for oily sheet handling
- Flux and force sensing for closed-loop gripper monitoring
- Safety standards for magnetic lifting attachments and robotic end-effectors
## Switchable Permanent Magnet Grippers


### Overview

Switchable permanent magnet grippers hold ferromagnetic workpieces with permanent magnets whose external field can be turned ON and OFF by a **mechanical change of the internal flux path**. In the ON state, flux exits the pole faces, passes through the workpiece, and returns (a closed circuit through the part). In the OFF state, the flux is shunted inside the gripper body, so little field reaches the workpiece. No electrical current is needed to hold, and switching needs only a small mechanical or pneumatic action.

They are used in sheet-metal press lines, laser and punch unloading, welding and fixturing cells, machine tending, steel service centers, and manual or crane-based lifting of plate, blanks, bars, tubes, and castings.

**Key Points**

- The hold is **passive and fail-safe** with respect to power and air loss: the magnetic state persists without energy, provided the switching mechanism is not disturbed.
- Switching is done by **rotating or sliding** magnet elements, or by moving a pole/shunt element, using a handle, a pneumatic actuator, or a small motor or solenoid.
- Force depends strongly and nonlinearly on **material, thickness, air gap, surface condition, contact coverage, and temperature**; catalog ratings apply to thick, clean, ground, low-carbon steel at zero gap.
- The OFF state is **never perfectly zero**: a residual field remains and can attract thin parts, chips, or debris.
- Only ferromagnetic workpieces are gripped; most austenitic stainless steels, aluminum, copper, brass, glass, and plastics are not.

### Operating Principle

#### Magnetic Circuit in ON and OFF States

The gripper is a magnetic circuit with magnets as the MMF source and iron paths, air gaps, and the workpiece as reluctances:

$$\Phi = \frac{\mathcal{F}_{mag}}{\mathcal{R}_{int} + \mathcal{R}_{gap} + \mathcal{R}_{part}}, \qquad \mathcal{R} = \frac{l}{\mu_0 \mu_r A}$$

where $\Phi$ is flux, $\mathcal{F}_{mag}$ is the effective magnet MMF, $\mathcal{R}_{int}$ is the internal (shunt) reluctance, $\mathcal{R}_{gap}$ is the air-gap reluctance, and $\mathcal{R}_{part}$ is the workpiece reluctance.

- **ON**: the internal shunt path is high-reluctance, so flux is forced through the pole faces into the workpiece.
- **OFF**: a low-reluctance internal path closes the flux inside the housing, so little flux crosses the gap.

Switching works by changing which path has lower reluctance.

#### Holding Force

For normal flux density $B$ across pole area $A$:

$$F = \frac{B^2 A}{2\mu_0}$$

At $B = 1\ \text{T}$ this is roughly 0.4 MPa; at $B = 1.5\ \text{T}$ roughly 0.9 MPa. Practical grippers deliver less because flux is non-uniform, leaks around the poles, and is limited by workpiece saturation. [Unverified] Actual rated forces depend on design and should be taken from manufacturer data.

#### Air Gap and Saturation

With gap length $g$ dominating the reluctance:

$$B \approx \frac{\mu_0 \mathcal{F}_{mag}}{2g}, \qquad F \propto \frac{1}{g^2}$$

[Inference] Real grippers show a milder drop than the ideal inverse-square law because of magnet operating-point behavior and iron saturation, but paint, scale, oil, burrs, curvature, and non-magnetic wear plates of a few tenths of a millimeter still cut capacity severely.

The workpiece carries the flux between poles and saturates when its section is small:

$$\Phi_{max} \approx B_{sat} \cdot t \cdot w_{eff}$$

with $B_{sat}$ about 1.5 to 2.1 T for common steels ([Unverified] grade-dependent). Thin sheet saturates early, which limits force and lets flux penetrate to sheets below (double-pick risk).

### Switching Architectures

| Architecture | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Rotary (two-magnet or cylindrical) | A rotating magnet or magnet set turns 90° or 180° relative to fixed pole pieces | Compact, robust, well-proven, positive detent positions | Torque needed to switch scales with force; wear on bearings |
| Sliding (linear) | A magnet plate translates a few millimeters relative to pole pieces | Flat profile, short stroke, easy pneumatic actuation | Sealing and guiding of the sliding plate; contamination sensitivity |
| Pole-shift (moving shunt) | Magnets fixed; a shunt element moves to bypass or expose the poles | Magnets protected from wear | More parts, alignment critical |
| Manual lever type | Handle rotates the magnet system | No power or air, ideal for lifting and fixturing | Not suited to automation |
| Pneumatic actuation | Cylinder or rotary actuator switches state | Fast, integrates with robot air supply | Requires air for switching, not for holding |
| Motor or solenoid actuation | Small electric drive switches state | Electrical control and feedback | Added electronics, power for switching only |

**Key Points**

- **Detents or mechanical locks** hold the switch in ON or OFF against vibration and magnetic torque. Designs that rely on friction alone can switch unintentionally under shock.
- Some pneumatic units include a **spring return** to a defined state on air loss, either hold-ON or release-OFF depending on the safety concept; verify the design intent for the application.
- Switching torque or force is highest at intermediate positions, where magnetic forces are unbalanced; actuators must be sized with margin.

### Pole and Face Design

- **Flat pole faces** for sheet and plate.
- **V-shaped or prismatic poles** center round bars and tubes.
- **Segmented or split poles** for narrow, perforated, or slotted stock.
- **Articulated or floating shoes** for slightly curved or uneven surfaces.
- **Pole pitch**: the spacing between north and south poles sets how deep flux penetrates the workpiece. Narrow pitch confines flux near the surface (thin sheet); wider pitch penetrates deeper (thick plate). [Inference] Optimal pitch depends on thickness and material and is set with manufacturer curves or finite element analysis.
- **Wear plates**: protect pole faces but add gap; use minimal-thickness hardened steel plates matched to the flux path.
- **Non-magnetic spacers** (brass, aluminum, stainless, or epoxy) between poles prevent flux short-circuiting.

### Magnet Materials

| Material | Strengths | Limitations |
| --- | --- | --- |
| NdFeB | Highest energy product, compact | Corrodes without coating; strength falls with temperature; grade-dependent limits |
| SmCo | Excellent temperature stability, corrosion resistance | Costlier, brittle |
| Ferrite | Low cost, corrosion resistant | Large volume for a given force |
| AlNiCo | High temperature stability | Low coercivity, easily demagnetized; used mainly in specialized designs |

**Key Points**

- Rotating or sliding magnets pass through **opposing-field positions** during switching, which stresses low-coercivity materials; magnet grade and circuit design must prevent demagnetization during the switching cycle.
- Coatings (nickel-copper-nickel, epoxy) must remain intact in wet or corrosive environments.
- [Unverified] Temperature limits and energy products vary by grade and vendor; confirm with datasheets.

### Force Sizing and Derating

#### Required Force

$$F_{req} = S_f \cdot m\,(g + a_v), \qquad \mu\,F_{hold} \geq S_f \cdot m \cdot a_h$$

where $F_{hold}$ is the effective normal force under real conditions, $\mu$ is the friction coefficient between pole face and part (commonly 0.1 to 0.5, and often below 0.2 on oily surfaces), $m$ is workpiece mass, and $a_v$, $a_h$ are vertical and horizontal accelerations.

#### Practical Derating

$$F_{hold} = F_{rated} \cdot k_t \cdot k_g \cdot k_m \cdot k_c \cdot k_T$$

| Factor | Symbol | Cause |
| --- | --- | --- |
| Thickness | $k_t$ | Thin material saturates |
| Air gap | $k_g$ | Paint, scale, oil, roughness, curvature |
| Material | $k_m$ | Alloy, carbon content, hardness, heat treatment |
| Coverage | $k_c$ | Partial pole-face contact, holes, edges |
| Temperature | $k_T$ | Magnet strength loss and reduced permeability |

[Unverified] Suppliers publish derating charts for thickness and air gap; use them and validate on real parts.

**Example**

Size switchable magnet grippers for a 20 kg laser-cut mild steel plate (6 mm thick), vertical lift with $a_v = 3\ \text{m/s}^2$, horizontal acceleration $a_h = 4\ \text{m/s}^2$, safety factor 3.0, and $\mu = 0.25$. Each gripper is rated at 300 N on thick clean steel, with $k_t = 0.9$, $k_g = 0.7$, $k_m = 0.9$, $k_c = 1.0$, $k_T = 1.0$.

1. Effective force per gripper: $F_{hold} = 300 \times 0.9 \times 0.7 \times 0.9 = 170\ \text{N}$
2. Required vertical force: $F_{req} = 3.0 \times 20 \times (9.81 + 3) \approx 769\ \text{N}$
3. Vertical count: $N \geq 769 / 170 \approx 4.5$, so 5 grippers
4. Shear requirement (normal force needed): $\frac{3.0 \times 20 \times 4}{0.25} = 960\ \text{N}$
5. Shear count: $N \geq 960 / 170 \approx 5.6$, so 6 grippers

**Conclusion**

Six grippers satisfy both checks; shear governs because of the low friction and horizontal acceleration. Edge stops or side guides could carry shear load and reduce the gripper count. The plate is large relative to a single gripper, so placement should balance the center of gravity and limit sag.

### Stack Handling and Double-Pick Prevention

Because flux passes through the top sheet, thin sheets in a stack can be lifted together.

| Method | Notes |
| --- | --- |
| Fanning (separator) magnets | Field at stack edges makes sheets repel and fan apart |
| Narrow pole pitch | Confines flux to the top sheet |
| Air knife or air blast | Breaks oil adhesion |
| Double-blank detection | Thickness, weight, ultrasonic, eddy-current, or inductive sensing |
| Adjustable-strength designs | [Unverified] Offered in some products |

**Key Points**

- Oil adhesion, burr interlock, and residual magnetism also cause double picks.
- Double-blank detection is generally recommended in press automation because a double blank can damage dies.

### Structure and Integration

- **Housing**: steel body forms part of the flux return path and protects the magnets; stainless or coated housings for wet environments.
- **Face plates**: replaceable wear plates; account for the added gap.
- **Compliance**: floating or spring-loaded mounts let the poles seat flat on tilted or uneven parts.
- **Locating features**: pins, stops, and side guides align the part and carry shear.
- **Actuation and services**: pneumatic ports, valves, and quick-change couplings; electrical connections for sensors.
- **State sensing**: proximity, magnetic (Hall-effect), or position sensors report ON or OFF state; separate part-presence sensors confirm contact.
- **Tool weight**: robot-mounted units should minimize mass; magnet material is dense and the steel housing is heavy.

#### Diagram: Rotary Switchable Magnet (ON and OFF)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="12">
<title>Rotary Switchable Magnet (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Rotary Switchable Magnet (svg_diagram)</text>

<text x="160" y="45" text-anchor="middle" font-weight="bold">ON state</text>
<rect x="60" y="60" width="200" height="90" fill="#d0d7de" stroke="#333" />
<circle cx="160" cy="105" r="30" fill="#ffffff" stroke="#333" />
<path d="M160,75 A30,30 0 0 1 160,135 L160,75 Z" fill="#e57373" stroke="#333" />
<path d="M160,75 A30,30 0 0 0 160,135 L160,75 Z" fill="#64b5f6" stroke="#333" />
<text x="145" y="108" text-anchor="middle" font-size="10">S</text>
<text x="175" y="108" text-anchor="middle" font-size="10">N</text>
<rect x="60" y="165" width="200" height="10" fill="#f4b183" stroke="#333" />
<text x="160" y="195" text-anchor="middle" font-size="11">Steel workpiece</text>
<path d="M110,150 C110,170 110,170 125,170 L195,170 C210,170 210,170 210,150" fill="none" stroke="#c00" stroke-width="2" />
<text x="160" y="220" text-anchor="middle" fill="#c00" font-size="11">Flux passes through workpiece</text>

<text x="480" y="45" text-anchor="middle" font-weight="bold">OFF state</text>
<rect x="380" y="60" width="200" height="90" fill="#d0d7de" stroke="#333" />
<circle cx="480" cy="105" r="30" fill="#ffffff" stroke="#333" />
<path d="M450,105 A30,30 0 0 1 510,105 L450,105 Z" fill="#e57373" stroke="#333" />
<path d="M450,105 A30,30 0 0 0 510,105 L450,105 Z" fill="#64b5f6" stroke="#333" />
<text x="480" y="95" text-anchor="middle" font-size="10">N</text>
<text x="480" y="125" text-anchor="middle" font-size="10">S</text>
<rect x="380" y="165" width="200" height="10" fill="#f4b183" stroke="#333" />
<text x="480" y="195" text-anchor="middle" font-size="11">Steel workpiece</text>
<path d="M440,80 C440,68 520,68 520,80" fill="none" stroke="#c00" stroke-width="2" />
<text x="480" y="220" text-anchor="middle" fill="#c00" font-size="11">Flux shunted inside housing</text>
<text x="320" y="270" text-anchor="middle" font-size="11">Rotating the magnet 90 degrees redirects flux between pole faces and internal shunt path</text>
<text x="320" y="295" text-anchor="middle" font-size="11">Schematic only; actual geometries vary by manufacturer</text>
</svg>

### Control and Sensing

- **Actuation control**: a 5/2 or 3/2 solenoid valve on a pneumatic switch, or a driver for a motor or solenoid actuator. Use position feedback rather than fixed timers wherever possible.
- **State feedback**: confirm ON and OFF with proximity or Hall sensors on the actuator or magnet; treat a missing confirmation as a fault.
- **Part-presence**: inductive or proximity sensors at the pole face; a flux sensor (Hall element) at the face can indicate contact quality and approximate holding force.
- **Weight and double-pick checks**: robot torque, wrist force-torque sensor, or thickness gauge after a short lift.
- **Interlocks**: prevent switching OFF while the load is suspended and prevent motion until ON is confirmed.
- **Logging**: switch count, fault events, and pick success for maintenance planning.

```mermaid
flowchart TD
    A[Part present, position known] --> B[Approach with gripper OFF]
    B --> C[Lower to contact; pole faces seat flat]
    C --> D[Command switch to ON]
    D --> E{ON sensor confirmed and part detected?}
    E -- No --> F[Retry, re-seat, or alarm]
    E -- Yes --> G[Lift short distance; double-pick and weight check]
    G --> H{Single part and weight OK?}
    H -- No --> I[Return part, alarm]
    H -- Yes --> J[Transfer with limited acceleration]
    J --> K[Lower onto support]
    K --> L[Command switch to OFF]
    L --> M{OFF confirmed and part released?}
    M -- No --> N[Lift-off, stripper, or alarm]
    M -- Yes --> O[Retract]
    O --> A
```

**Example**

Pseudocode for a pneumatically switched permanent magnet gripper:

```plaintext
1. Confirm gripper OFF (state sensor) and part position
2. Move to approach height; lower until contact sensor or touch-off distance
3. Command ON; wait for ON sensor OR timeout
4. If timeout: command OFF, alarm, retry per policy
5. Lift a short distance; check weight or thickness for double pick
6. If double pick: return part to stack or divert, alarm
7. Transfer with jerk-limited motion; monitor ON sensor and load
8. At placement: lower to support; command OFF; wait for OFF sensor
9. Lift tool slightly; verify part stayed on support; retract
```

### Fail-Safe Behavior and Safety

- **Loss of power or air while ON**: the magnetic hold persists. This is the principal safety advantage over electromagnetic grippers.
- **Unintended switching**: shock, vibration, or actuator failure can move the switching element. Use detents, mechanical locks, and spring-return concepts reviewed against the safety case. [Inference] Positive mechanical latching lowers this risk compared with friction-only holding.
- **Residual OFF-state field**: may attract chips, tools, or thin parts; housekeeping and release verification are required.
- **Strong fields**: hazards for pacemakers and other implants, and for magnetic media and sensors; define exclusion zones and signage.
- **Pinch and crush hazards**: strong magnets can attract ferrous objects violently, including during assembly and maintenance.
- **Lifting applications**: hand-operated and crane-mounted units fall under lifting-attachment standards (for example EN 13155 and applicable machinery directives or regulations); robot cells follow ISO 10218 and ISO 13849 for safety-related control functions. Verify current versions and regional requirements.
- **Shipping and storage**: strong magnets have transport restrictions in some regions, especially air freight.
- **Rated capacity verification**: test with representative worst-case parts (thin, oily, rough, hot).

### Environmental and Material Considerations

| Condition | Effect | Mitigation |
| --- | --- | --- |
| Elevated temperature | Loss of magnet strength, lower permeability of hot parts | High-temperature grades (SmCo), heat shields, temperature limits |
| Oil, coolant, chips | Added gap, slip, contamination of poles and switching mechanism | Wipers, blow-off, chip guards, sealed switching mechanism |
| Corrosion and moisture | Degrades NdFeB coatings, seizes mechanism | Sealed and stainless housings, coating checks |
| Stainless steels | Ferritic and martensitic magnetic; most austenitic weak or non-magnetic | Verify actual response; consider vacuum or clamping |
| Hardened and alloy steels | Lower permeability, higher remanence | Derate, test on parts |
| Residual magnetism in part | Parts cling to each other and tooling | Plan release, demagnetize where needed |
| Stray fields near welding or induction | Demagnetization risk, sensor interference | Shielding, distance, magnet grade review |

### Advantages and Limitations

#### Advantages

- Passive holding with no continuous power or air; fail-safe on supply loss
- Works on perforated, slotted, oily, rough, and porous ferrous parts where vacuum fails
- Low energy use (energy only for switching)
- Compact, robust, and low maintenance
- Manual versions need no utilities at all

#### Limitations

- Ferromagnetic workpieces only
- Force strongly dependent on thickness, material, and air gap; difficult to predict without testing
- Fixed force strength in most designs, so thin-sheet double picks need extra measures
- OFF-state residual force and remanent magnetism can hinder release of small or thin parts
- Shear capacity limited by friction, especially on oily surfaces
- Heavy compared with vacuum tooling
- Safety hazards from strong magnetic fields

### Design Guidelines

1. **Characterize the part**: material grade, thickness, surface finish, coating, hardness, oil condition, temperature, mass, and cycle time.
2. **Select the switching architecture**: rotary or sliding for automation, manual lever for lifting and fixturing.
3. **Match pole pitch and geometry** to workpiece thickness and shape.
4. **Derate conservatively** with supplier charts and validate on real parts.
5. **Check shear and peel**, not only vertical lift; add stops and guides where friction is uncertain.
6. **Prevent double picks** with fanning magnets, air knives, narrow pitch, and sensing.
7. **Add state sensing** for ON, OFF, and part presence, and interlock the robot to those signals.
8. **Protect magnets and mechanism** from heat, corrosion, chips, and shock.
9. **Plan release**: verify OFF, use lift-off or strippers for thin parts, manage residual magnetism.
10. **Document safety**: magnetic-field exposure, unintended switching, and fail-safe state.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Weak grip on thin sheet | Saturation, wide pole pitch, gap | Use narrow-pitch poles, remove gap, increase contact area |
| Part slips in motion | Oil film, low friction, shear overload | Add edge stops, reduce acceleration, use higher-friction faces |
| Two sheets picked | Flux penetration, oil adhesion | Fanning magnets, air knife, narrower pitch, double-blank detection |
| Part does not release | OFF-state residual force, remanent magnetism | Lift-off or stripper, demagnetize, verify full switch travel |
| Switch does not reach ON or OFF | Contamination, actuator weakness, misalignment | Clean, check air pressure and actuator size, inspect mechanism |
| Unintended switching | Weak detent, vibration, shock | Add mechanical lock, check detents, review mounting |
| Force lower than rated | Scale, coating, rough surface, hardened alloy | Clean surface, remove gap, retest, derate |
| Force declines over time | Demagnetization from heat or stray fields, corrosion | Check environment, replace or upgrade magnet grade |
| Chips accumulate on face | Residual attraction in OFF state | Wipers, blow-off, scheduled cleaning |
| Inconsistent grip across cycles | Tilted contact, partial coverage | Add compliance and guides, confirm seating before switching ON |

### Related Topics

- Electro-permanent magnet gripper physics and pulse control
- Electromagnetic gripper design, duty cycle, and thermal limits
- Magnetic circuit analysis and finite element modelling
- Halbach arrays and pole-pair optimization
- Magnet materials, grades, coatings, and demagnetization behavior
- Fanning magnets, destacking, and double-blank detection
- Residual magnetism measurement and demagnetization techniques
- Pneumatic actuator sizing and detent design for switching mechanisms
- Safety standards for magnetic lifting attachments and robotic end-effectors
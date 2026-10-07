## Permanent Magnet Gripper Principles


### Overview

Permanent magnet grippers hold ferromagnetic workpieces using the field of permanent magnets (NdFeB, SmCo, ferrite, or AlNiCo) rather than electrical current. Because the field is always present, the gripper must either **switch the flux path** so that the field is directed into the workpiece (ON) or shunted inside the gripper body (OFF), or it must be a **non-switchable** magnet that requires a mechanical stripper, sliding motion, or a separate release mechanism to detach the part.

They are used for handling steel sheets, blanks, plates, tubes, castings, forgings, fasteners, stamped parts, and machined components in press lines, laser-cutting cells, machine tending, welding cells, and warehouse or scrap handling.

Their defining property is **passive, fail-safe holding**: the hold force persists with no electrical power and no compressed air, which makes them attractive for safety-critical handling where power or air loss must not drop the load.

**Key Points**

- Holding force originates from magnetic flux crossing the air gap between the gripper pole faces and the workpiece, and returning through the workpiece (a closed magnetic circuit).
- Force depends strongly and nonlinearly on **material permeability, thickness, air gap, surface condition, contact area, and temperature**.
- Rated lift capacity is normally specified for thick, clean, ground, low-carbon steel at zero air gap; real capacity on thin, coated, rough, hardened, or alloyed parts is a fraction of the rating.
- Switching is achieved by mechanical motion of magnets (rotation or translation), by pneumatic actuation, or by combining magnets with an electrical pulse (electro-permanent design, covered separately).
- Non-ferrous metals (aluminum, copper, brass, austenitic stainless in most grades), glass, plastics, and ceramics are not gripped.

### Magnetic Fundamentals

#### Magnetic Circuit Model

A gripper and workpiece form a magnetic circuit analogous to an electrical circuit. The magnet acts as a source of magnetomotive force (MMF), and the air gaps and iron paths act as reluctances.

$$\Phi = \frac{\mathcal{F}}{\mathcal{R}_{total}}, \qquad \mathcal{R} = \frac{l}{\mu_0 \mu_r A}$$

where $\Phi$ is magnetic flux, $\mathcal{F}$ is the MMF supplied by the magnet, $\mathcal{R}$ is reluctance, $l$ is path length, $A$ is cross-sectional area, $\mu_0$ is the permeability of free space, and $\mu_r$ is relative permeability. Air gaps have $\mu_r = 1$ and therefore dominate total reluctance even at sub-millimeter distances.

#### Holding Force

For a flux density $B$ in the gap acting across a pole area $A$, the normal (attractive) force is approximated by the Maxwell stress relation:

$$F = \frac{B^2 A}{2\mu_0}$$

This gives roughly 0.4 MPa (about 40 N/cm²) at $B = 1\ \text{T}$ and roughly 1.6 MPa at $B = 2\ \text{T}$, which is near the saturation of common steels. Practical grippers do not reach these figures because the flux density across the pole face is lower and non-uniform, and because leakage and gaps reduce it. [Unverified] Practical rated forces vary by design and are best taken from manufacturer data.

**Key Points**

- Force scales with the **square of flux density**, so halving the flux reduces force to roughly one quarter.
- Increasing pole area raises force only if the workpiece can carry the flux, otherwise the part saturates and additional area does not help.

#### Air Gap Sensitivity

Because air gap reluctance dominates, the force falls steeply with separation $g$. For an idealized constant-MMF circuit with negligible iron reluctance:

$$B \approx \frac{\mu_0 \mathcal{F}}{2g}, \qquad F \propto \frac{1}{g^2}$$

A gap from paint, scale, oil, rust, burrs, surface roughness, or a non-magnetic shim of a few tenths of a millimeter can reduce force dramatically. [Inference] In real grippers the reduction is less extreme than the ideal inverse-square law because of magnet operating-point behavior and iron saturation, but it remains severe, so derating curves from the supplier should be used.

#### Workpiece Saturation and Thickness

The workpiece carries flux between the poles. If its cross-section is too small, it saturates, meaning $\mu_r$ collapses toward 1 and additional flux escapes into air instead of passing through the part.

$$\Phi_{max} \approx B_{sat} \cdot A_{part}, \qquad A_{part} \approx t \cdot w_{eff}$$

where $B_{sat}$ is the saturation flux density of the workpiece material (about 1.5 to 2.1 T for common steels), $t$ is thickness, and $w_{eff}$ is the effective width of the flux path. Thin sheets saturate easily, which limits holding force and also allows flux to pass through the top sheet into the sheet beneath, creating a **double-pick risk** in stack handling.

### Permanent Magnet Materials

| Material | Typical Characteristics | Strengths | Limitations |
| --- | --- | --- | --- |
| Neodymium-iron-boron (NdFeB) | Highest energy product among common magnets | Compact, strong, cost-effective | Corrodes without coating; loses strength at elevated temperature; brittle; grade-dependent temperature limits (commonly from about 80 °C to 200 °C for special grades) |
| Samarium-cobalt (SmCo) | High energy product, excellent temperature stability | Operates at higher temperature (up to roughly 250 to 350 °C depending on grade); good corrosion resistance | Costlier; brittle |
| Ferrite (ceramic) | Low energy product, low cost | Corrosion resistant, stable, low cost | Large volume needed for a given force |
| AlNiCo | Good temperature stability, low coercivity | High-temperature use; stable | Easily demagnetized by opposing fields; low force density |

[Unverified] Temperature limits and energy products vary by grade and vendor; confirm with datasheets.

**Key Points**

- **Coating**: NdFeB requires nickel-copper-nickel, epoxy, or similar coatings because bare material corrodes; coating damage in wet or acidic environments degrades magnets over time.
- **Demagnetization risks**: high temperature, strong opposing fields, and mechanical shock can irreversibly reduce magnet strength. Cutting-cell and welding environments should be reviewed for heat and stray fields.
- **Operating point**: the magnet works at a point on its demagnetization curve set by the circuit permeance (the "load line"). Long, thin gaps and thin workpieces move the operating point and change the delivered force.

### Switchable Permanent Magnet Architectures

#### Rotary Switchable Magnet

Two or more magnet segments sit inside a steel housing. Rotating a central magnet (or magnet set) by 90° or 180° changes whether the flux exits through the pole faces (ON) or short-circuits through the housing (OFF).

**Key Points**

- Rotation is typically driven by a handle (manual), a pneumatic rotary actuator, or a small motor.
- In the ON state, poles of opposite polarity sit adjacent to the workpiece, so flux enters and leaves through the part.
- In the OFF state, the flux closes internally, leaving only small residual field at the face. [Unverified] Residual holding force in the OFF state depends on the design and is never exactly zero, so release of thin parts should be verified.
- Fully mechanical designs need no power or air to hold.

#### Sliding (Linear) Switchable Magnet

A magnet plate slides relative to a fixed pole structure, aligning magnets with the pole faces (ON) or with shunt paths (OFF).

**Key Points**

- Compact and robust; travel is typically a few millimeters.
- Often actuated by a small pneumatic cylinder.
- Some designs include spring return to a defined state on air loss (fail-safe hold or fail-safe release, depending on the design and safety requirement).

#### Magnet-and-Stripper (Non-Switchable) Designs

Magnets are fixed at the face, and a mechanical **stripper plate, pushing pin, or shear-off feature** detaches the part.

**Key Points**

- Simple and inexpensive; used for small parts, fasteners, and light sheets.
- Release requires a mechanism, such as a stripper actuated by a cylinder, or sliding the part off a magnetic edge.
- The magnet is always energized, so the tool cannot be placed near ferrous debris without collecting it.

#### Pole-Piece and Shoe Designs

Steel pole shoes extend the field to the workpiece. Their geometry shapes flux distribution:

- **Flat pole faces** for flat sheet and plate.
- **V-shaped or prismatic poles** for round bar and tube, which centre the part.
- **Segmented or split poles** for narrow or perforated stock.
- **Flexible or articulated shoes** for slightly curved or uneven surfaces.

**Key Points**

- The pole pitch (spacing between north and south poles) should be matched to workpiece thickness: flux penetrates deeper into the part as pitch increases, so thick parts favor wider pole spacing and thin sheets favor narrow pitch. [Inference] Optimal pitch depends on material and thickness and is set with manufacturer curves or finite element analysis.

### Holding Force Estimation and Derating

#### Required Force

Vertical lift with the load below the gripper:

$$F_{req} = S_f \cdot m\,(g + a_v)$$

Shear (sliding) loading, resisted by friction:

$$\mu\,F_{hold} \geq S_f \cdot m \cdot a_h$$

where $F_{hold}$ is the effective normal holding force under real conditions, $\mu$ is the friction coefficient between pole face and part (commonly 0.1 to 0.5, and often below 0.2 on oily surfaces), $m$ is workpiece mass, and $S_f$ is a safety factor.

#### Practical Derating

$$F_{hold} = F_{rated} \cdot k_{t} \cdot k_{g} \cdot k_{m} \cdot k_{c} \cdot k_{T}$$

| Factor | Symbol | Cause |
| --- | --- | --- |
| Thickness factor | $k_t$ | Thin material saturates and carries less flux |
| Air-gap factor | $k_g$ | Paint, scale, oil, roughness, curvature |
| Material factor | $k_m$ | Alloy, carbon content, hardness, and heat treatment reduce permeability and saturation |
| Contact-coverage factor | $k_c$ | Partial coverage of pole faces |
| Temperature factor | $k_T$ | Magnet strength falls with temperature |

[Unverified] Typical guidance from suppliers reduces capacity substantially for low-carbon steel of moderate thickness and much more for hardened or high-alloy steels; use vendor derating charts.

**Example**

Size a permanent magnet gripper for a 12 kg laser-cut mild steel plate, vertical lift, $a_v = 3\ \text{m/s}^2$, safety factor 3.0, with a shear check at $a_h = 4\ \text{m/s}^2$ and $\mu = 0.2$. Assume the gripper is rated at 250 N on thick clean steel, with derating factors $k_t = 0.8$, $k_g = 0.7$, $k_m = 0.9$, $k_c = 1.0$, and $k_T = 1.0$.

1. Required vertical force: $F_{req} = 3.0 \times 12 \times (9.81 + 3) \approx 461\ \text{N}$
2. Effective force per gripper: $F_{hold} = 250 \times 0.8 \times 0.7 \times 0.9 \times 1.0 \times 1.0 = 126\ \text{N}$
3. Vertical gripper count: $N \geq 461 / 126 \approx 3.7$, so 4 grippers
4. Shear check: required normal force $= \frac{3.0 \times 12 \times 4}{0.2} = 720\ \text{N}$; four grippers provide $4 \times 126 = 504\ \text{N}$, which is insufficient

**Conclusion**

Four grippers meet the vertical lift check but fail the shear check at $\mu = 0.2$. Options are to add grippers (six grippers give $6 \times 126 = 756\ \text{N}$, which satisfies both), add mechanical edge stops or side guides to carry shear, or reduce horizontal acceleration. Shear and friction, rather than vertical force, frequently govern in oily sheet handling.

### Stack Handling and Double-Pick Prevention

Permanent magnets pass flux through the top sheet into sheets below, especially in thin gauge, so more than one sheet can be lifted.

| Method | Principle | Notes |
| --- | --- | --- |
| Fanning (separator) magnets | Field at the stack edges induces like polarity and repels sheets, fanning them apart | Effective on ferrous blanks; performance depends on thickness and stack condition |
| Pole pitch selection | Narrow pole spacing confines flux near the surface of the top sheet | Reduces flux penetration; suits thin sheet |
| Air knife or air blast | Breaks oil adhesion between sheets | Often combined with magnets |
| Double-blank detection | Thickness, weight, ultrasonic, eddy-current, or inductive sensing | Safety-critical in press lines |
| Reduced field strength | Adjustable or partial-strength designs | [Unverified] Available only in some designs |

**Key Points**

- Oil adhesion, burr interlock, and residual magnetism also cause double picks, and not only flux penetration.
- Double-blank detection is generally required in press automation, because a double blank can damage dies.

### Structure and Integration

- **Housing**: low-carbon steel or stainless steel body forms part of the flux return path and protects magnets from impact.
- **Non-magnetic spacers and brass or aluminum inserts** direct flux and prevent short-circuiting between poles.
- **Wear plates**: replaceable steel or non-magnetic face plates protect pole faces; any non-magnetic plate adds an air gap and lowers force.
- **Compliance**: floating or spring-loaded mounts allow the poles to seat flat on uneven or slightly tilted parts.
- **Positioning**: guide pins, stops, and side guides locate the workpiece and carry shear load.
- **Tool interface**: flange or quick-change coupling to the robot wrist; pneumatic supply for actuated switching.
- **Sensors**: proximity or Hall-effect sensors report the switching state, and part-presence sensors confirm contact.

#### Diagram: Switchable Permanent Magnet Gripper

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="12">
<title>Switchable Permanent Magnet Gripper (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Switchable Permanent Magnet Gripper (svg_diagram)</text>

<text x="160" y="45" text-anchor="middle" font-weight="bold">ON state</text>
<rect x="60" y="60" width="200" height="80" fill="#d0d7de" stroke="#333" />
<rect x="100" y="70" width="30" height="60" fill="#e57373" stroke="#333" />
<text x="115" y="105" text-anchor="middle" font-size="10">N</text>
<rect x="190" y="70" width="30" height="60" fill="#64b5f6" stroke="#333" />
<text x="205" y="105" text-anchor="middle" font-size="10">S</text>
<rect x="60" y="160" width="200" height="10" fill="#f4b183" stroke="#333" />
<text x="160" y="190" text-anchor="middle" font-size="11">Steel workpiece</text>
<path d="M115,140 C115,155 115,155 130,165 L190,165 C205,155 205,150 205,140" fill="none" stroke="#c00" stroke-width="2" />
<text x="160" y="215" text-anchor="middle" fill="#c00" font-size="11">Flux passes through workpiece</text>

<text x="480" y="45" text-anchor="middle" font-weight="bold">OFF state</text>
<rect x="380" y="60" width="200" height="80" fill="#d0d7de" stroke="#333" />
<rect x="425" y="80" width="60" height="30" fill="#e57373" stroke="#333" />
<rect x="485" y="80" width="60" height="30" fill="#64b5f6" stroke="#333" />
<text x="455" y="100" text-anchor="middle" font-size="10">N</text>
<text x="515" y="100" text-anchor="middle" font-size="10">S</text>
<rect x="380" y="160" width="200" height="10" fill="#f4b183" stroke="#333" />
<text x="480" y="190" text-anchor="middle" font-size="11">Steel workpiece</text>
<path d="M455,78 C455,68 515,68 515,78" fill="none" stroke="#c00" stroke-width="2" />
<text x="480" y="215" text-anchor="middle" fill="#c00" font-size="11">Flux shunted inside housing</text>
<text x="320" y="270" text-anchor="middle" font-size="11">Rotating or sliding the magnet set redirects flux between pole faces and internal shunt</text>
<text x="320" y="295" text-anchor="middle" font-size="11">Schematic only; actual geometries vary by manufacturer</text>
</svg>

### Operating Cycle

```mermaid
flowchart TD
    A[Part present, position known] --> B[Approach with gripper in OFF state]
    B --> C[Lower to contact; pole faces seat flat]
    C --> D[Switch magnet ON: rotate, slide, or actuate]
    D --> E{ON state confirmed and part detected?}
    E -- No --> F[Retry, re-seat, or alarm]
    E -- Yes --> G[Lift; optional double-pick check]
    G --> H[Transfer with limited acceleration]
    H --> I[Lower onto support]
    I --> J[Switch magnet OFF]
    J --> K{OFF state confirmed and part released?}
    K -- No --> L[Use stripper, shear, or lift-off; alarm]
    K -- Yes --> M[Retract]
    M --> A
```

**Example**

Pseudocode for a pneumatically switched permanent magnet gripper:

```plaintext
1. Confirm gripper is OFF (switch-state sensor); confirm part position
2. Move to approach height above part
3. Lower until contact sensor triggers or touch-off distance reached
4. Command magnet ON; wait for ON sensor OR timeout
5. If timeout: command OFF, raise alarm, retry per policy
6. Lift a short distance; check weight or thickness for double pick
7. If double pick: return part to stack or divert, alarm
8. Transfer with jerk-limited profile; monitor ON sensor and load
9. At placement: lower to support, command magnet OFF, wait for OFF sensor
10. Lift tool slightly; verify part stayed; retract
```

### Fail-Safe Behavior

- **Power or air loss while ON**: a purely permanent design keeps holding. This is the principal safety advantage. Pneumatically switched designs may hold in the last state or return to a spring-defined state depending on design, and the safety concept should be reviewed for that behavior.
- **Unintended release**: shock, vibration, or actuator failure can move a switching mechanism. Mechanical locks or detents reduce this risk. [Inference] Designs with positive mechanical latches are less prone to unintended switching than those depending on friction.
- **Unintended pick-up**: residual OFF-state force may attract loose ferrous items, chips, or debris and can pick up a part unexpectedly. Housekeeping and verification of release are required.

### Environmental and Material Considerations

| Condition | Effect | Mitigation |
| --- | --- | --- |
| Elevated temperature | Reversible and irreversible loss of magnet strength; hot parts reduce permeability near the Curie point | High-temperature grades (SmCo, AlNiCo), heat shields, cooling |
| Oil, coolant, chips | Add air gap, cause slip, contaminate poles | Wipers, blow-off, chip guards, cleaning routines |
| Corrosion and moisture | Degrades NdFeB coatings | Sealed housings, stainless bodies, coating checks |
| Stainless steels | Ferritic and martensitic grades are magnetic; most austenitic grades are weak or non-magnetic | Verify actual material response, consider vacuum or clamping |
| Hardened and high-alloy steels | Lower permeability and higher residual magnetism | Derate, test on actual parts |
| Residual magnetism in part | Parts cling to each other and tooling after release | Demagnetize where required, plan release strategy |
| Strong stray fields near welding or induction equipment | Demagnetization risk, sensor interference | Shielding, distance, review of magnet grade |

### Safety Considerations

- **Strong fields and pinch hazards**: high-energy magnets can attract tools and ferrous objects violently and cause crush injuries during handling and assembly of the tool.
- **Medical devices**: strong fields may interfere with pacemakers, implanted defibrillators, and other implants; establish exclusion distances and signage per site and regulatory guidance.
- **Electronic and magnetic media**: fields can affect sensors, encoders, and magnetic storage near the tool.
- **Load capacity verification**: test with representative parts, including worst-case thin, oily, rough, and hot conditions.
- **Guarding and standards**: robot cells follow machine and robot safety standards (for example ISO 10218 and ISO 13849 for safety-related control functions); lifting applications may fall under lifting-attachment standards. Verify the current versions and regional requirements.
- **Shipping and storage**: strong magnets have transport restrictions in some regions, especially air freight; follow carrier rules.

### Advantages and Limitations

#### Advantages

- Passive holding with no continuous power or air, fail-safe on supply loss
- Works on perforated, slotted, oily, rough, and porous ferrous parts where vacuum fails
- Compact, robust, low maintenance, and simple control
- Little energy consumption during hold

#### Limitations

- Ferromagnetic workpieces only
- Force strongly depends on thickness, material, and air gap, and is hard to predict without testing
- Double-pick risk on thin sheet
- Residual magnetism and chip attraction
- Limited in high temperature and near strong stray fields
- Shear capacity is limited by friction, especially on oily parts
- Release can be incomplete for thin or small parts in the OFF state
- Safety hazards during handling of strong magnets

### Design Guidelines

1. **Characterize the part**: material grade, thickness, surface finish, coating, hardness, oil condition, and temperature.
2. **Select the switching architecture**: rotary or sliding for automated pick-and-place, stripper designs for simple or small parts.
3. **Match pole geometry and pitch** to workpiece thickness and shape.
4. **Derate conservatively** and use vendor curves and physical tests on real parts.
5. **Check shear and peel loads**, not only vertical lift; add mechanical stops where friction is uncertain.
6. **Design against double picks** with fanning magnets, air knives, pole pitch, and sensing.
7. **Provide state sensing** for ON, OFF, and part presence.
8. **Protect magnets** from heat, corrosion, impact, and chips.
9. **Plan release**: verify OFF state, use strippers or lift-off for thin parts, address residual magnetism.
10. **Document safety** for magnetic field exposure, unintended switching, and fail-safe state.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Weak grip on thin sheet | Saturation, wide pole pitch, air gap | Use narrow pitch poles, reduce gap, add contact area |
| Part slides during motion | Oil film, low friction, shear overload | Add edge stops, reduce acceleration, use higher-friction pole faces |
| Two sheets picked | Flux penetration, oil adhesion | Add fanning magnets or air knife, choose narrower pole pitch, add double-blank detection |
| Part does not release | Residual force in OFF state, residual magnetism | Use stripper or lift-off, demagnetize, verify switch travel |
| Force lower than rated | Coating, scale, rough surface, alloy or hardened steel | Clean surface, remove gap, retest with actual parts, derate |
| Force declines over time | Magnet demagnetization from heat or stray fields, corrosion | Check temperature and environment, replace or upgrade magnet grade |
| Chips accumulate on face | Residual attraction of debris | Add wipers, blow-off, and scheduled cleaning |
| Switching mechanism sticks or fails | Contamination, wear, actuator fault | Clean, lubricate as specified, replace actuator or seals |
| Gripper picks unintended parts | OFF-state residual field | Keep clear of ferrous debris, verify OFF geometry, add shielding |
| Inconsistent force across pick cycles | Tilted contact, partial coverage | Add compliance and guides, verify seating before switching ON |

### Related Topics

- Electro-permanent magnet gripper physics and control electronics
- Electromagnetic gripper design, duty cycle, and thermal limits
- Magnetic circuit analysis and finite element modelling of grippers
- Halbach arrays and pole-pair optimization
- Magnet materials, grades, coatings, and demagnetization behavior
- Destacking, fanning magnets, and double-blank detection
- Residual magnetism and demagnetization techniques
- Electroadhesive gripping principles and surface-charge mechanisms
- Safety standards for magnetic lifting and robotic end-effectors
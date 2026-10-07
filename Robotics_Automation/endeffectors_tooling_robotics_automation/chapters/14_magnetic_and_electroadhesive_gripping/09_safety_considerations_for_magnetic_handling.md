## Safety Considerations for Magnetic Handling


### Overview

Magnetic handling systems use permanent magnets, electromagnets, or switchable permanent magnet (SPM) units mounted on end-effectors to grip ferromagnetic workpieces such as steel sheets, plates, castings, tubes, and fasteners. Because the holding mechanism is a magnetic field rather than a mechanical closure or an air supply, the hazards differ from those of other gripper types. Hazards arise from four sources: **the magnetic field itself**, **the mechanical loads and load-drop behavior**, **the energy source and control system**, and **the workpiece and environment**.

This reference covers hazard identification, risk assessment, engineering controls, control-system safety, personnel exposure, and operating procedures for robotic and automated magnetic end-effectors.

**Key Points**

- Magnetic gripping force falls sharply with air gap, so contact quality, surface condition, and workpiece thickness govern safety margins.
- Permanent magnet grippers keep holding when power is lost. This is a fail-safe property for load retention but a hazard for release and for stray-field exposure.
- Electromagnetic grippers lose holding force on power loss unless backed up, which is a major dropped-load hazard.
- Strong magnets create pinch, crush, and projectile hazards that are independent of whether a workpiece is present.
- Personnel with implanted medical devices need specific exclusion distances and controls.
- Standards, exposure limits, and regional regulations vary. Always verify against the currently applicable versions for the deployment region.

---

### Hazard Classification

| Hazard Category | Source | Typical Consequence |
| --- | --- | --- |
| Dropped load | Loss of power, loss of contact, overload, thin or hot workpiece, lateral shear | Crush injuries, equipment damage |
| Pinch and crush | Sudden attraction of ferrous objects to magnet, magnet-to-magnet attraction | Hand and finger injuries |
| Projectile | Loose ferrous tools or debris pulled into the magnet | Impact injuries, damage |
| Medical device interference | Static and time-varying fields near pacemakers, ICDs, neurostimulators, insulin pumps | Device malfunction or unintended mode changes |
| Electronic media and instruments | Strong fields near sensors, encoders, hard drives, cards, watches | Data loss, sensor error |
| Electrical | High-voltage or high-current coil drives, stored inductive energy | Shock, arc, burns |
| Thermal | Coil heating, hot workpieces, demagnetization by heat | Burns, loss of holding force |
| Stray-field induced effects | Alternating fields in robot motion, eddy currents in nearby conductors | Heating of nearby metal, unexpected forces |
| Mechanical failure | Fatigue, corrosion, cracked magnets, loose fasteners | Loss of gripper integrity |
| Ergonomic and handling | Heavy magnetic units, difficult separation | Musculoskeletal injury |
| Control-system faults | Software errors, sensor failure, unintended actuation | Unexpected release or attraction |

---

### Magnetic Field Physics Relevant to Safety

#### Force Versus Air Gap

The holding force of a magnet against a ferromagnetic workpiece can be approximated by the Maxwell stress at the interface:

$$F = \frac{B^2 A}{2\mu_0}$$

where $B$ is the flux density in the gap (T), $A$ is the pole contact area (m²), and $\mu_0 = 4\pi \times 10^{-7}\ \text{H/m}$.

Because $B$ in the working gap falls rapidly as the gap grows, force can collapse to a fraction of its rated value with small separations. Paint, scale, rust, dirt, surface roughness, and air pockets each add an effective gap. [Inference] Rated capacities published by manufacturers are generally measured on thick, flat, clean, low-carbon steel, so real capacity on a given workpiece can be significantly lower.

#### Workpiece Effects That Reduce Holding Force

| Factor | Effect |
| --- | --- |
| Thin workpiece | Magnetic flux saturates the material, so less flux is carried and force drops |
| High-carbon, alloy, or hardened steel | Lower permeability or altered saturation, reducing force |
| Cast iron | Reduced force relative to low-carbon steel |
| Stainless steel (austenitic) | Little or no attraction |
| Curved or uneven surfaces | Incomplete contact and larger effective gap |
| Surface coatings, rust, oil, scale | Added gap |
| Elevated temperature | Reduced magnetization and possible irreversible loss in some magnets |
| Shear (side) loading | Holding force in shear is a fraction of normal pull force, governed by friction |

Shear capacity can be estimated conservatively as:

$$F_{shear} \approx \mu \cdot F_{normal}$$

where $\mu$ is the friction coefficient between pole faces and workpiece. Steel-on-steel friction can be low when surfaces are oily, so shear load is a frequent cause of slip in robotic motion.

#### Field Decay With Distance

For a dipole-like source, the field decays roughly with the cube of distance:

$$B(r) \propto \frac{1}{r^3}$$

Real gripper geometries are not ideal dipoles, so actual decay must be measured or simulated. Near-field values close to the gripper can be large, while values at a meter or more are commonly small. [Inference] Exact field maps should be obtained by measurement (gaussmeter) or finite element analysis for the specific gripper.

---

### Dropped Load Prevention

#### Safety Factor Selection

Design the required rated force from the load weight and dynamic conditions:

$$F_{rated} \ge SF \cdot m\,(g + a)$$

where $m$ is the workpiece mass, $g$ is gravitational acceleration, $a$ is the peak acceleration of the robot motion, and $SF$ is the safety factor.

Common practice is to apply factors in the range of 2 to 3 for well-defined flat steel conditions, and higher (commonly 3 or more) for uncertain surfaces, thin material, or lifting over personnel. Some lifting standards for magnetic lifters require specific minimum factors. [Unverified] Exact required values depend on the standard and the jurisdiction, so verify against the applicable version.

**Worked Example**

A robot lifts a 12 kg steel plate at a peak upward acceleration of 5 m/s². The plate is 6 mm thick, and the gripper's catalog rating is for thick steel. A derating of 0.6 is applied for plate thickness and surface condition. A safety factor of 3 is used.

Required dynamic load:

$$F_{dyn} = m(g+a) = 12(9.81 + 5) = 177.7\ \text{N}$$

Required rated force with safety factor:

$$F_{req} = 3 \times 177.7 = 533\ \text{N}$$

Required catalog rating after derating:

$$F_{catalog} = \frac{533}{0.6} \approx 889\ \text{N}$$

The selected gripper should therefore have a catalog rating of at least about 890 N (about 91 kgf equivalent) under the manufacturer's test conditions. [Inference] The derating factor of 0.6 is illustrative. Actual derating should be determined by testing with the real workpiece and surface condition.

**Shear check:** with $\mu = 0.3$ (oily steel), a normal force of 889 N would provide only about 267 N of shear capacity, which must be compared against the lateral inertial loads during robot moves.

#### Design Measures

- **Redundant holding force**: use a gripper array where any subset can hold the load, or a secondary mechanical catch (hooks, fingers, or cradles).
- **Load-verification sensing**: confirm contact using proximity sensors, hall-effect sensors that detect the return flux, or force sensors before lifting. A short "test lift" of a few millimeters followed by a hold check is a common practice.
- **Speed and acceleration limits** when carrying loads, especially over personnel or workspaces where people may be present.
- **Restricted paths**: do not route payloads above operator positions. Use guarding and light curtains.
- **Workpiece-aware rules**: maintain a database of allowable materials, thicknesses, and surface conditions for each recipe.
- **Center-of-mass alignment**: keep the center of mass near the gripper center to avoid peel loading, which reduces holding force.

---

### Gripper Type-Specific Considerations

#### Permanent Magnet Grippers

- **Advantage**: hold without power, so power loss does not drop the load.
- **Hazards**: cannot be de-energized without a mechanical process (stripper plate, pneumatic push-off, or shifting the magnet), so the release mechanism becomes a critical safety function.
- **Exposed fields** are always present, including during storage and transport. Keep the unit with a keeper plate (steel plate) on the pole face when not in use.
- **Release failure** can produce a partially held part that swings or falls unexpectedly.

#### Switchable Permanent Magnet (SPM) Grippers

- Use a rotating or sliding internal magnet to switch flux between the working face (ON) and an internal short-circuit path (OFF).
- **Hazards**: incomplete switching (partially ON), actuator faults, and residual holding force in the OFF state.
- **Controls**: position feedback on the switching mechanism, interlocks that only allow motion when the switch state is confirmed ON, and inhibits that prevent switching OFF while the part is unsupported.

#### Electromagnetic Grippers

- **Hazard**: holding force is lost on power failure. This is the highest dropped-load risk among magnetic types.
- **Mitigations**:
  - Uninterruptible or battery backup power sized to complete a controlled lowering of the load.
  - Redundant power feeds and circuit protection.
  - Alarm and load-lowering procedure on power loss.
  - Consider hybrid electro-permanent designs (which use pulsed switching of a magnetic material and retain state without power).
- **Thermal hazard**: coil heating during duty cycles reduces the holding force. Include duty-cycle limits, temperature sensors, and derating.
- **Inductive energy**: switching off a coil creates a voltage spike that can cause arcing and damage drive electronics. Use flyback diodes, snubbers, or controlled discharge.
- **Residual magnetism**: workpieces and gripper cores may retain magnetism after de-energizing, causing sticking. Use demagnetizing cycles (decaying alternating polarity) when required.

The energy stored in a coil is:

$$E = \frac{1}{2} L I^2$$

where $L$ is inductance and $I$ is current. This energy must be safely dissipated at turn-off.

#### Electro-Permanent Magnet (EPM) Grippers

- Use a pulse of current to switch the magnetization of a low-coercivity magnet (such as AlNiCo) relative to a fixed high-coercivity magnet (such as NdFeB), giving on/off behavior with no holding power.
- **Hazards**: intended state must be verified after every pulse. Unintended switching due to external fields or electrical faults is possible. [Inference] Susceptibility varies by design.
- **Controls**: state sensing (Hall sensors), verification after switching, and lockout when the state is uncertain.

---

### Personnel Exposure and Medical Device Safety

#### Static Magnetic Field Exposure

Static magnetic fields from industrial grippers are generally localized, but strong rare-earth magnets can produce fields high enough near the pole face to affect sensitive people or devices. Recommendations and limits are published by organizations such as ICNIRP and, in some regions, adopted into regulation or occupational guidance. [Unverified] Specific numeric limits (for example, general occupational limits on the order of hundreds of mT for head and trunk exposure in some guidance) should be verified against the current published guidance for the applicable jurisdiction.

#### Implanted Medical Devices

- Pacemakers, implantable cardioverter-defibrillators (ICDs), neurostimulators, cochlear implants, insulin pumps, and some metallic implants can be affected by static and alternating magnetic fields.
- A commonly cited practical reference threshold for static field exposure of many cardiac devices is **0.5 mT (5 gauss)**, sometimes used to define an exclusion boundary. Manufacturers and regulatory guidance may specify different values, and newer "MRI-conditional" devices behave differently. [Unverified] Confirm with the device manufacturer's guidance and occupational health professionals.
- **Controls**: mark 0.5 mT contour lines around magnetic equipment, screen employees and visitors, post warnings, and provide medical clearance procedures.

#### Additional Personnel Controls

- Warning signs at the entrance to magnetic handling cells (including "strong magnetic field" and pacemaker warnings).
- Personnel restrictions for those with implants, metallic fragments (for example, in the eye), or certain tattoos and prosthetics where advised by occupational health.
- Removal of ferromagnetic tools, watches, jewelry, credit cards, and electronic devices from the near-field zone.
- Training on pinch hazards when handling loose magnets or magnetic tooling.

---

### Field Zoning and Exclusion Areas

```mermaid
flowchart TD
    A[Measure or simulate field map of gripper] --> B[Define contour lines: high field, 0.5 mT, low field]
    B --> C[Zone 1: Inside gripper reach - no personnel during operation]
    B --> D[Zone 2: Between contours - trained and screened personnel only]
    B --> E[Zone 3: Outside 0.5 mT contour - general access]
    C --> F[Physical guarding, interlocks, light curtains]
    D --> G[Signage, training, tool restrictions]
    E --> H[Periodic verification measurements]
```

Below is a simplified SVG illustration of field zones around a gripper.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 280" width="440" height="280" role="img" aria-label="Magnetic field zoning around a gripper (svg_diagram)">
<title>Magnetic Field Zoning Around a Gripper (svg_diagram)</title>
<rect x="0" y="0" width="440" height="280" fill="#ffffff" stroke="#333" />
<text x="220" y="22" font-size="14" text-anchor="middle" font-family="sans-serif">Magnetic Field Zoning Around a Gripper (svg_diagram)</text>
<circle cx="220" cy="150" r="115" fill="#e8f5e9" stroke="#2e7d32" stroke-dasharray="6 4" />
<circle cx="220" cy="150" r="75" fill="#fff8e1" stroke="#f9a825" stroke-dasharray="6 4" />
<circle cx="220" cy="150" r="38" fill="#ffebee" stroke="#c62828" />
<rect x="200" y="140" width="40" height="20" fill="#455a64" />
<text x="220" y="154" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#ffffff">Gripper</text>
<text x="220" y="196" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#c62828">Zone 1: no access</text>
<text x="220" y="112" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#8d6e00">Zone 2: screened staff</text>
<text x="220" y="52" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#2e7d32">Zone 3: outer boundary at 0.5 mT contour</text>
<text x="220" y="265" font-size="10" text-anchor="middle" font-family="sans-serif">Illustrative only; actual contours are not circular</text>
</svg>

---

### Electrical and Control-System Safety

#### Electrical Hazards

- **Coil supplies**: DC supplies for electromagnets can be high current at moderate voltage. Ensure proper conductor sizing, protective devices, and insulation.
- **Inductive kickback**: mitigate with suppression networks (diodes, TVS devices, varistors) with proper ratings.
- **Grounding and bonding** of the gripper body and robot flange.
- **Ingress protection**: select enclosures for coolant, dust, and weld spatter as needed.
- **Lockout/tagout (LOTO)**: de-energize and lock out power. For permanent magnet units, LOTO must also address mechanical hazards (stored magnetic energy cannot be locked out electrically).

#### Safety-Rated Control Functions

Treat the following as candidates for safety functions and assign performance levels through risk assessment:

| Safety Function | Purpose |
| --- | --- |
| Magnet state monitoring | Confirm ON/OFF state before motion or personnel access |
| Load-hold verification | Prevent lift or high-speed motion if hold not confirmed |
| Power-loss response | Maintain hold (backup) or safely lower load |
| Safe release interlock | Only release when load is supported or over a designated placement location |
| Safe speed / safe limited force | Restrict robot speed near people |
| Emergency stop behavior | Define whether an E-stop keeps the magnet energized to avoid dropping the load |

**Important design decision:** an emergency stop that de-energizes an electromagnet will drop the load. Typical practice is to keep the holding function energized through a stop category that stops robot motion but preserves grip, unless a hazard analysis shows that release is safer. [Inference] The correct choice depends on the specific application and risk assessment.

Relevant standards families commonly used for robots and machinery safety functions include ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative robots), ISO 13849-1 (safety-related control system performance levels), IEC 62061, and ISO 12100 (risk assessment). For magnetic lifting devices, standards such as ISO 9375 or EN 13155 (lifting attachments) and regional equivalents may be relevant. [Unverified] Confirm current editions and scope for the specific region and application.

**Example: Interlock Logic (Pseudocode)**

```python
# Illustrative pseudocode for a magnetic gripper safety supervisor
MIN_HOLD_FORCE_N = 500
MAX_COIL_TEMP_C = 90

def can_lift(gripper, load_est):
    if gripper.state() != "ON":
        return False, "Magnet not confirmed ON"
    if gripper.contact_sensor() is False:
        return False, "No contact detected"
    if gripper.measured_hold_force() < MIN_HOLD_FORCE_N:
        return False, "Hold force below threshold"
    if gripper.coil_temperature() > MAX_COIL_TEMP_C:
        return False, "Coil overtemperature"
    if load_est.mass_kg * 9.81 * 3 > gripper.rated_force():
        return False, "Safety factor not met"
    return True, "OK"

def can_release(gripper, robot):
    # release only at approved place pose with load supported
    return robot.at_place_pose() and robot.load_supported()

def on_power_loss(gripper, robot):
    robot.slow_stop_keep_position()
    if gripper.type == "electromagnet":
        gripper.backup_power_on()
        robot.controlled_lowering()
    raise_alarm("Power loss during magnetic handling")
```

[Inference] Thresholds and logic must be validated against the actual gripper, robot, and risk assessment. Real safety functions should be implemented on certified safety hardware, not general-purpose application code.

---

### Mechanical Hazards: Pinch, Crush, and Projectiles

- **Magnet-to-workpiece snap**: a strong gripper approaching a steel plate can accelerate the plate or the gripper as it nears contact. Use controlled approach speeds and stand-off fixtures.
- **Magnet-to-magnet hazard**: separate magnetic units with non-magnetic spacers during storage and shipping. Use wedges and lever tools, not fingers, to separate them.
- **Tool and debris projectiles**: remove loose ferrous items from the vicinity. Use non-magnetic tools (aluminum, brass, stainless, or composite) near strong fields.
- **Chip and swarf accumulation**: ferrous particles collect on the pole face and increase the gap, reduce force, and can dislodge unexpectedly. Establish cleaning routines, wipers, or covers.
- **Workpiece stack lifting (sheet separation)**: magnetic grippers may lift multiple sheets, and lower sheets may fall later. Use sheet-separation techniques (fanners, permanent magnet separators) and vision or weight verification for single-sheet picks.
- **Magnet fracture**: sintered rare-earth magnets are brittle. Impact or snap-together events can shatter them into sharp fragments. Use protective covers and shock-absorbing mounts.

---

### Thermal Considerations

- **Coil heating** reduces available force in electromagnets due to increased resistance and lower current (for constant-voltage drive).
- **Hot workpieces**: ferromagnetic materials lose their magnetic properties as they approach the Curie temperature (about 770 °C for iron). Much below that, holding force can already decrease markedly. Permanent magnets have maximum operating temperatures depending on grade (NdFeB standard grades are commonly limited to around 80 °C, while higher-coercivity grades and SmCo can operate at higher temperatures). [Unverified] Check the specific grade's data sheet.
- **Irreversible demagnetization** can occur if a permanent magnet exceeds its maximum working temperature or is exposed to a strong opposing field.
- **Mitigations**: temperature sensing, thermal shields, cooling, and workpiece temperature limits in recipes.

---

### Environmental and Compatibility Concerns

| Concern | Consideration |
| --- | --- |
| Electronics and sensors | Strong fields can disturb magnetometers, Hall sensors, encoders, and some motors. Keep distance or shield with high-permeability material (mu-metal) where necessary. |
| Robot components | Magnetic parts near robot joints and cables can cause unintended forces or interfere with sensors. |
| Welding cells | Magnetic fields can cause arc blow, which deflects the weld arc and reduces weld quality. |
| Cleanrooms and semiconductor tools | Strong fields can disturb process equipment such as electron-beam systems. |
| Explosive atmospheres | Sparking from coil switching or magnet-to-steel impact can be an ignition source. Use ATEX or equivalent rated equipment where required. |
| Corrosion | NdFeB magnets corrode without coating. Damaged coatings reduce magnet integrity and can create loose particles. |
| Washdown and coolant | Ingress can degrade insulation and coils. |

---

### Risk Assessment Workflow

```mermaid
flowchart TD
    A[Define intended use, workpieces, environment, users] --> B[Identify hazards: mechanical, magnetic, electrical, thermal]
    B --> C[Estimate risk: severity, exposure, avoidance, probability]
    C --> D{Risk acceptable?}
    D -- No --> E[Apply controls in priority order]
    E --> E1[1. Eliminate or design out: redundancy, lower loads]
    E1 --> E2[2. Engineering controls: guarding, interlocks, sensing, backup power]
    E2 --> E3[3. Administrative controls: procedures, training, signage]
    E3 --> E4[4. PPE: gloves, foot protection, eye protection]
    E4 --> C
    D -- Yes --> F[Validate: force tests, field mapping, safety function verification]
    F --> G[Document, commission, and schedule periodic reassessment]
```

The hierarchy of controls applies: eliminate or reduce the hazard by design first, then use engineering controls, administrative controls, and finally personal protective equipment.

---

### Testing, Validation, and Inspection

- **Pull-off (normal) force tests** on actual workpieces, surface conditions, and temperatures.
- **Shear force and dynamic tests** using representative robot trajectories, including emergency stops.
- **Drop-out behavior tests** for power loss and communication loss under controlled, guarded conditions.
- **Field mapping** with a calibrated gaussmeter at defined distances and orientations. Record ON and OFF states.
- **Switching verification** (SPM and EPM): confirm the state sensor correlates with measured force.
- **Periodic inspection** of pole faces (wear, flatness, cracks), coating condition, fasteners, cables, and coil insulation.
- **Proof load testing** at an overload factor consistent with the applicable lifting or machinery standard. [Unverified] Verify the required proof load factor against the relevant standard.
- **Records**: maintain a log of tests, inspections, incidents, and modifications.

---

### Operating Procedures and Training

**Key Points**

- Train operators on the difference between rated capacity and actual capacity for each workpiece type.
- Require a check of the pole face condition (clean, flat, undamaged) before each shift.
- Define workpiece acceptance criteria: material, minimum thickness, maximum temperature, surface condition.
- Prohibit personnel from standing beneath suspended loads.
- Define handling and storage: keeper plates, non-magnetic spacers, and labeled storage locations for loose magnets.
- Provide emergency procedures for power loss, stuck loads, and gripper malfunction.
- Include first aid for pinch injuries and procedures for escalating incidents.
- Perform a pre-use check of the state indicator and interlock functions.

**Handling of Loose Magnets and Grippers Outside the Robot**

- Two-person handling for heavy units.
- Do not place a strong magnet on steel work surfaces without controlled placement.
- Keep magnets away from personnel with implants, and away from electronics and magnetic media.
- Label shipping crates. Air freight of strong magnets may be subject to regulations (for example, IATA guidance on magnetized materials), so verify with the carrier. [Unverified] Thresholds and rules are updated periodically.

---

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Dropped load on power loss | Electromagnet de-energized | Backup power, EPM/SPM designs, mechanical catches |
| Insufficient holding force | Thin, rough, coated, or hot workpiece | Derating, contact verification, recipe limits |
| Multi-sheet pick | Magnetic flux penetrates stack | Sheet separators, weight and vision checks |
| Incomplete switch state (SPM/EPM) | Actuator fault, debris, wear | State sensing, verification, interlocks |
| Residual magnetism | Core or workpiece retains field | Demagnetization cycle, low-retentivity materials |
| Slip during acceleration | Shear load exceeds friction limit | Lower acceleration, larger contact area, peel-avoiding gripper geometry |
| Coil overheating | High duty cycle, poor ventilation | Duty limits, thermal sensors, cooling |
| Magnet fracture or corrosion | Impact, damaged coating, moisture | Protective covers, inspection, replacement |
| Unexpected interference with electronics | Stray field | Shielding, distance, sensor selection |
| Injury from pinch or projectile | Uncontrolled approach, loose tools | Controlled speeds, tool restrictions, guarding |

---

### Conclusion

Safe magnetic handling depends on treating the gripper as both a lifting device and a source of a persistent magnetic field. The most critical engineering tasks are verifying real holding force with appropriate safety factors and derating for the actual workpiece, ensuring the load is retained or lowered safely on power loss, monitoring magnet state and contact before and during motion, defining and enforcing magnetic field exclusion zones for personnel with medical implants and sensitive equipment, and managing mechanical pinch and projectile hazards through procedures and guarding. A documented risk assessment, validated safety-rated control functions, periodic inspection, and operator training close the loop. Numeric limits and standards vary by region and edition, so verify all requirements against currently applicable regulations before deployment.

---

**Related Topics**

- Holding force calculation and derating for magnetic grippers
- Switchable permanent magnet and electro-permanent magnet gripper design
- Functional safety of end-effectors (ISO 13849, IEC 62061)
- Collaborative robot safety and end-effector risk assessment (ISO/TS 15066)
- Magnetic field mapping and gaussmeter measurement techniques
- Sheet separation and single-sheet pick verification
- Electromagnet drive electronics and inductive energy handling
- Medical device electromagnetic compatibility and occupational exposure limits
- Load-holding backup and fail-safe design for end-effectors
- Lockout/tagout procedures for robotic tooling
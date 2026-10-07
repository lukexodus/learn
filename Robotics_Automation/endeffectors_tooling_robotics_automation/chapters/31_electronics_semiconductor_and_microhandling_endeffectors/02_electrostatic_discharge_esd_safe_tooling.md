## Electrostatic Discharge (ESD) Safe Tooling


### Purpose and Scope

ESD-safe tooling is the set of end-effectors, grippers, vacuum nozzles, tweezers, wafer blades, tool changers, fixtures, hoses, and cabling. These are designed, selected, grounded, and verified so that they neither generate damaging charge nor deliver damaging discharge energy to electrostatic-discharge-sensitive (ESDS) items. ESDS items include bare die, wafers, packaged ICs, MEMS, image sensors, photonic devices, magnetoresistive read heads, and populated PCBs.

Advanced devices increasingly have withstand voltages at or below 100 V (Human Body Model, HBM) and 200 V (Charged Device Model, CDM). Many low-voltage devices cannot be protected by "mostly OK" tooling, so tooling has to be engineered as part of an ESD control program.

Four control strategies underpin all ESD-safe tooling:

1. **Prevent charge generation** by choosing materials, speeds, contact geometry, and release methods that limit triboelectric charging.
2. **Provide a controlled dissipation path** through grounded, dissipative contact elements.
3. **Eliminate isolated conductors and insulators** near ESDS items, or neutralize what cannot be removed (ionization).
4. **Limit discharge severity** with series resistance, soft contact, and shielding so that any event stays below the device's withstand level.

This topic concerns device protection (ESD control) in electronics handling. It is distinct from static-ignition control in explosive atmospheres, which follows different guidance (for example IEC TS 60079-32-1).

### Electrostatic Fundamentals for Tooling

#### Charge Generation Mechanisms

| Mechanism | Description | Typical source in a robotic cell |
| --- | --- | --- |
| Triboelectric charging | Charge transfer when two materials contact and separate | Vacuum cup release, tape peel, tray sliding, finger-to-package friction, tubing airflow |
| Induction | A conductor in an electric field is polarized. If momentarily grounded, it retains net charge | Isolated metal gripper body near a charged insulator, then touching a device |
| Conduction / charge sharing | Direct charge redistribution on contact | Charged tool touching a floating device |
| Ion or corona deposition | Charge carried by ionized gas | Misconfigured ionizer producing imbalance |

**Voltage multiplication on separation.** For a charge $Q$ on a capacitance $C$:

$$V = \frac{Q}{C}$$

When a device separates from a nozzle or tray, $C$ drops and voltage rises for the same charge. For example, 1 nC on 10 pF is 100 V. If separation reduces $C$ to 1 pF, the same charge produces 1000 V.

**Stored energy:**

$$E = \frac{1}{2} C V^{2}$$

#### Discharge Models Relevant to Tooling

| Model | Equivalent circuit (standardized test) | Relevance to end-effectors |
| --- | --- | --- |
| Human Body Model (HBM) | 100 pF through 1.5 kΩ, rise time of a few ns | Manual tweezers, cobot-assisted operations, operator touch |
| Charged Device Model (CDM) | Device's own capacitance (a few pF), very low series resistance, sub-ns rise time | **Dominant for automated handling**: a charged device contacting a grounded conductor |
| Machine Model (MM, legacy) | 200 pF, near 0 Ω | Charged metal tool discharging into a device |

The HBM and CDM tests are specified in ANSI/ESDA/JEDEC JS-001 and JS-002. In robotic handling, the usual damaging event is a charged device (or a charged tool) meeting a conductor at a different potential, with very little resistance to limit the current. This is the reason for the dissipative-contact rule described later.

#### Failure Modes

- **Catastrophic:** gate-oxide rupture, junction burnout, metallization melting. These are usually found at test.
- **Latent:** parametric shift or reduced lifetime, with the part still passing final test. These are the costly failures because they surface in the field.
- SiO₂ gate dielectric breaks down at roughly 10 MV/cm (order of magnitude), so a thin oxide can fail at only a few volts.

### Material Electrical Classes

Resistance classes are defined by surface resistance, measured with methods such as ANSI/ESD STM11.11 (concentric ring) and ANSI/ESD STM11.13 (two-point). Packaging class boundaries come from ANSI/ESD S541.

| Class | Surface resistance | Behavior | Tooling role |
| --- | --- | --- | --- |
| Conductive | < 1×10⁴ Ω | Rapid charge drain | Structural frames, bonded brackets, grounded fixtures |
| Static dissipative | ≥ 1×10⁴ and < 1×10¹¹ Ω | Controlled drain | Contact tips, nozzles, finger pads |
| Insulative | ≥ 1×10¹¹ Ω | Holds charge | Avoid near ESDS, or neutralize |
| Antistatic (low-charging) | Not a resistance class | Reduced triboelectric propensity | Tray liners, bags, wipes |

For tooling that touches ESDS items, the practical working window is often specified as a resistance to ground of about 1×10⁶ to less than 1×10⁹ Ω. The exact lower limit depends on the program, the standard edition, and an electrical safety assessment. Use the program's own specification and verify against the current edition of the governing standard.

**Resistivity and geometry.** Volume resistance follows:

$$R = \rho_v \frac{L}{A}$$

and surface resistance for a strip of length $L$ and width $W$ follows:

$$R_s = \rho_s \frac{L}{W}$$

where $\rho_s$ is in Ω/sq.

**Conduction mechanism matters.** Carbon-filled and carbon-nanotube (CNT)-filled polymers conduct electronically, so their resistance is relatively insensitive to humidity. Inherently dissipative polymers and topical antistats can conduct ionically, so their resistance can shift with humidity and with wear. Behavior varies by formulation, so measure rather than assume.

### Governing Standards and Guidance

| Document | Subject |
| --- | --- |
| ANSI/ESD S20.20 | ESD control program for electronic parts, assemblies, and equipment |
| IEC 61340-5-1 | General requirements for protection of electronic devices from electrostatic phenomena |
| ANSI/ESD S6.1 | Grounding |
| ANSI/ESD SP10.1 | Automated Handling Equipment (AHE) |
| ANSI/ESD S541 | ESD-protective packaging materials |
| ANSI/ESD STM11.11 / STM11.13 | Surface resistance and two-point resistance measurement |
| ANSI/ESD STM4.1 | Worksurface resistance measurements |
| ANSI/ESD STM3.1 | Ionization (decay time, offset voltage) |
| ANSI/ESD TR53 | Compliance verification of ESD protective equipment and materials |
| ANSI/ESD S8.1 | ESD symbols and marking |
| ANSI/ESDA/JEDEC JS-001, JS-002 | HBM and CDM component test methods |
| SEMI E78 | Assessing and controlling ESD hazards in semiconductor manufacturing equipment |
| IEC 61000-4-2 | ESD immunity testing for equipment (relevant to robot and tool electronics) |

Edition numbers, withstand-voltage scope (ANSI/ESD S20.20 is commonly applied to items at or above 100 V HBM and 200 V CDM), and numerical limits are version-dependent. Confirm against the current published edition before writing specifications.

### Design Principles for ESD-Safe End-Effectors

1. **Ground every conductor.** No floating metal. An isolated conductor can accumulate charge by induction. A commonly used process limit for isolated-conductor voltage is 35 V.
2. **Make contact surfaces dissipative, not hard-conductive.** A charged CDM-sensitive device touching bare metal discharges in nanoseconds with little current limiting. A dissipative tip with a resistance in the 10⁶–10⁹ Ω range slows the event dramatically.
3. **Minimize insulators near ESDS.** Where practical, remove them. Typical program guidance keeps process-unessential insulators about 30 cm (12 in) from ESDS items. Neutralize essential insulators with ionization.
4. **Reduce triboelectric generation at the interface.** Use gentle contact, small contact area, no sliding or rubbing, and slow separation or peel.
5. **Use redundant, verified ground paths** across every mechanical interface (flange, tool changer, bracket, tip).
6. **Avoid insulating finishes on structural parts.** Hard-coat anodizing and many paints are insulative. Use conductive chemical-film finishes, plating, or masked bonding lands.
7. **Control the pneumatic path.** Vacuum and blow-off lines made of insulative tubing can charge from airflow. Use dissipative tubing and ionized air at the nozzle.
8. **Harden the tool electronics.** Add shielded cables, TVS diodes and series resistance on tool I/O, and ferrites. ESD events create EMI that can upset sensors and logic even when no device is damaged.
9. **Control particle and outgassing behavior** in cleanrooms. Filler shedding, carbon dust, and coating wear are the cost of many ESD materials.

### Material Selection

| Material | Typical form in tooling | Strengths | Limitations and notes |
| --- | --- | --- | --- |
| ESD-grade PEEK (carbon-filled) | Nozzles, finger pads, wafer-edge grips | High stiffness, heat resistance, low outgassing | Cost; filler can shed under abrasion; resistance varies by grade |
| ESD-grade PEI | Fixtures, nests, lightweight fingers | Machinable, stable | Moderate wear resistance |
| ESD acetal (POM) | Gripper jaws, guides | Low friction, low cost | Not for high-temperature or chemically aggressive steps |
| ESD UHMW-PE or PTFE (carbon-filled) | Wear plates, slides | Very low friction | Plain PTFE is strongly triboelectric. Use only filled ESD grades |
| ESD ABS, PETG, nylon (3D-printed, CNT or carbon filled) | Custom fingers, prototypes | Fast iteration | Layer-direction anisotropy: measure resistance along and across layers. [Inference] Print parameters may shift surface resistance between builds |
| Conductive or dissipative silicone | Vacuum cups | Compliance, seal | Silicone transfer onto devices; filler variations; some grades are very conductive |
| ESD polyurethane | Cups, pads | Wear resistance | Select a dissipative grade, not clear insulative PU |
| Silicon carbide (SiC) | Wafer blades, nozzles | Semi-conductive, rigid, low particle | Cost; brittle |
| High-purity alumina | Wafer blades | Rigid, clean | **Insulative**. Needs ESD-grade ceramic or conductive coating |
| Stainless steel, aluminum | Frames, tweezer bodies | Conductive structural paths | Do not use as a bare device-contact surface for CDM-sensitive items. Do not hard-anodize |

**Decision logic for contact elements:**

```mermaid
flowchart TD
    A["Does the element touch or sit within 30 cm of an ESDS item?"] -->|"No"| B["Standard material, bond to ground if metal"]
    A -->|"Yes"| C{"Does it touch the device directly?"}
    C -->|"Yes"| D["Use dissipative material, 1e6 to under 1e9 ohm to ground"]
    C -->|"No, proximity only"| E{"Is it conductive?"}
    E -->|"Yes"| F["Bond to ground, no isolated metal"]
    E -->|"No"| G{"Insulator removable?"}
    G -->|"Yes"| H["Replace with ESD material"]
    G -->|"No"| I["Keep distance and neutralize with ionization"]
    D --> J["Verify resistance, record, requalify periodically"]
    F --> J
    H --> J
    I --> J
```

### Tool-Type Design Details

#### Vacuum Nozzles and Cups

- Use dissipative tips with a documented resistance range. The vacuum bore and the tip should not be interrupted by an insulative sleeve.
- Prefer dissipative, carbon-filled tubing for the vacuum line. Clear PU or PTFE tubing can charge from airflow and surface friction.
- Release with a controlled vacuum break plus ionized air so the device does not leave the tip with residual charge.
- Minimize the contact area and avoid slide at touchdown.

#### Mechanical Grippers and Finger Pads

- Fit dissipative pads on the jaws, bonded to grounded jaw bodies through a defined resistance path.
- Keep jaw travel clean and avoid rubbing against device packages. Wiping contact between finger and package generates charge.
- Use edge-grip geometry that touches non-active regions where possible.

#### Wafer-Handling Blades and Non-Contact Grippers

- Use SiC or ESD-grade ceramic blades, or conductive-coated ceramics, with a grounded blade root.
- Bernoulli and other non-contact grippers reduce contact charging, but the airflow itself can charge. Use ionized air supply.
- Electrostatic chucks (ESCs) deliberately apply high voltage to hold a substrate. They are a separate topic with their own discharge, de-chucking, and residual-charge considerations.

#### Tweezers and Vacuum Pens (Manual and Cobot-Assisted)

- Use dissipative-tip tweezers or ESD-coated tips on a conductive body, with the operator grounded through a wrist strap or ESD footwear. Hard metal tips on charged devices can produce a sharp discharge.

#### Tool Changers, Compliance Units, Sensors

- Insulating isolation plates are common in other tooling (for example welding). In an ESD cell, bond across them or avoid them.
- Verify continuity across each coupling and across moving or rotating interfaces.
- Housings for force-torque sensors, cameras, and light sources are often plastic. Make sure they do not become charged insulators close to the device.

#### Hoses, Cables, and Carriers

- Use ESD-rated cable carriers and shielded cables with proper shield termination.
- Avoid long runs of insulative tubing or sleeving next to the pick zone.
- Dress cables so they do not rub the tool body in motion.

### Grounding Architecture

The ground path must run from the device-contacting tip to the facility's equipotential bonding point (EBP), passing through every mechanical interface. The tip is deliberately resistive, while the structure behind it is deliberately low resistance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" role="img" aria-label="ESD-safe end-effector grounding path">
<title>ESD-Safe End-Effector Grounding Path (svg_diagram)</title>
<rect width="800" height="460" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">ESD-Safe End-Effector Grounding Path (svg_diagram)</text>
<rect x="20" y="70" width="150" height="80" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="95" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Robot flange</text>
<text x="95" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(grounded frame)</text>
<rect x="220" y="70" width="150" height="80" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="295" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tool changer</text>
<text x="295" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(bonded coupling)</text>
<rect x="420" y="70" width="150" height="80" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="495" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Bracket / body</text>
<text x="495" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(bonded metal)</text>
<rect x="620" y="70" width="150" height="80" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="695" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Dissipative tip</text>
<text x="695" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(nozzle / finger pad)</text>
<line x1="170" y1="110" x2="218" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="370" y1="110" x2="418" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="110" x2="618" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="194" cy="95" r="10" fill="#ffffff" stroke="#333333" />
<text x="194" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1</text>
<circle cx="394" cy="95" r="10" fill="#ffffff" stroke="#333333" />
<text x="394" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2</text>
<circle cx="594" cy="95" r="10" fill="#ffffff" stroke="#333333" />
<text x="594" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3</text>
<line x1="695" y1="150" x2="695" y2="258" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="675" cy="205" r="10" fill="#ffffff" stroke="#333333" />
<text x="675" y="209" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4</text>
<rect x="620" y="260" width="150" height="60" rx="6" fill="#fecaca" stroke="#7f1d1d" stroke-width="2" />
<text x="695" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">ESDS device</text>
<text x="695" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(CDM risk)</text>
<line x1="695" y1="320" x2="695" y2="348" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="620" y="350" width="150" height="60" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="695" y="377" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">ESD tray / nest</text>
<text x="695" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">on grounded surface</text>
<line x1="95" y1="150" x2="95" y2="348" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="350" width="150" height="60" rx="6" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="95" y="377" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Equipotential</text>
<text x="95" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">bonding point (EBP)</text>
<line x1="618" y1="380" x2="172" y2="380" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="395" cy="365" r="10" fill="#ffffff" stroke="#333333" />
<text x="395" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">5</text>
<text x="215" y="205" font-family="Arial, sans-serif" font-size="12" fill="#111111">1 Flange to changer: metal-to-metal bond, verified continuity</text>
<text x="215" y="230" font-family="Arial, sans-serif" font-size="12" fill="#111111">2 Changer to bracket: no insulating plate or anodized barrier</text>
<text x="215" y="255" font-family="Arial, sans-serif" font-size="12" fill="#111111">3 Bracket to tip: dissipative path, about 1×10⁶ to under 1×10⁹ Ω</text>
<text x="215" y="280" font-family="Arial, sans-serif" font-size="12" fill="#111111">4 Tip to device: soft contact, controlled discharge</text>
<text x="215" y="305" font-family="Arial, sans-serif" font-size="12" fill="#111111">5 Tray to EBP: groundable surface, resistance to ground under 1×10⁹ Ω</text>
</svg>

### Charge Control During Pick, Transport, and Place

Most tooling-related ESD damage is a motion and contact problem, not a materials problem alone. The sequence below shows the control points.

```mermaid
flowchart TD
    A["Preconditions: ground path verified, ionizer healthy, humidity in range"] --> B["Approach pick site at moderate speed"]
    B --> C["Slow soft-landing onto dissipative tip"]
    C --> D["Ramp vacuum and confirm pickup"]
    D --> E["Slow vertical lift for controlled separation"]
    E --> F{"Charge monitor within limit?"}
    F -->|"No"| G["Halt, neutralize with ionized air, log event, quarantine device"]
    F -->|"Yes"| H["Transport with ionized airflow over path"]
    H --> I["Soft-landing at place site"]
    I --> J["Vacuum break with ionized air purge"]
    J --> K["Retract slowly and verify post-place field"]
    K --> L["Cycle complete"]
```

Parameters that commonly influence charge generation in practice:

- **Contact speed and force.** Lower impact reduces contact area change and rebound.
- **Separation speed.** Rapid peel or lift (especially from tape, gel packs, or insulative trays) tends to produce higher charge.
- **Vacuum release.** An abrupt break can scatter charged particles and leave residual charge. A timed, ionized purge is the common practice.
- **Humidity.** Charge generation tends to rise at low relative humidity. ANSI/ESD S20.20 does not itself mandate a humidity range, but many site policies specify one. Check the local specification.
- **Surface cleanliness.** Oils, silicone transfer, and dust change both charging behavior and tip resistance.

### Ionization

Ionization neutralizes charge on insulators and isolated conductors that cannot be removed or grounded, and it also treats the device itself during transfer.

| Ionizer type | Notes |
| --- | --- |
| AC corona | Common bench and overhead use. Alternating polarity; emitter points need cleaning |
| Pulsed DC corona | Faster neutralization at distance; more airflow dependence |
| Steady-state DC corona | Generally for specific airflow or tool-integrated cases; balance control matters |
| Soft X-ray | No emitter-point particle generation; used in cleanroom and mini-environments; requires radiation safety management |
| Alpha-emitting (nuclear) | Short range, no electrical supply; regulatory handling requirements |

**Tooling-integrated practice:**

- Place ionized airflow so it covers the contact zone, not just the general area.
- Monitor offset voltage (balance) and decay time per ANSI/ESD STM3.1 using a charged plate monitor. A commonly used acceptance basis is decay from ±1000 V to ±100 V within a defined time, and offset voltage within about ±35 V. Use the limits in the site's program.
- Maintain emitter points. Particle shedding and contamination degrade balance and cleanliness.
- Ion generation can produce ozone with corona devices. Follow the manufacturer's guidance.

### Verification and Testing

| Verification | Method or standard | Instrument | Typical use |
| --- | --- | --- | --- |
| Ground continuity | Low-ohm bond check | Milliohm meter or continuity tester | Flange, changer, brackets |
| Tip resistance to ground | Fixture-defined two-point method aligned with ANSI/ESD STM11.13 and TR53 | High-resistance meter with small probe electrode, documented force | Dissipative contact elements |
| Surface resistance | ANSI/ESD STM11.11 | Concentric-ring probe | Planar stock, flat pads |
| Worksurface resistance | ANSI/ESD STM4.1 | Resistance meter with weighted electrodes | Trays, benches, nests |
| Electrostatic field and voltage | Field-meter measurement | Electrostatic field meter, electrostatic voltmeter | Insulators near ESDS; isolated conductors |
| Ionizer performance | ANSI/ESD STM3.1 | Charged plate monitor | Decay and offset |
| In-cycle charge monitoring | Handling-equipment evaluation per ANSI/ESD SP10.1 and SEMI E78 guidance | Non-contact field sensors, event detectors | Pick-place cycle validation |
| ESD event detection | Antenna-based event detection | ESD event detector | Locating discharge steps in a process |
| Equipment immunity | IEC 61000-4-2 | ESD simulator | Tool electronics robustness |

For small tips, the large weighted electrodes used for worksurface testing do not fit. Use a defined small probe electrode with a documented contact force, and keep the same method for baseline and routine checks so the data is comparable.

**Example: Resistance Compliance Check**

The following Python script evaluates measured resistances against category limits and flags tools for quarantine. The limits are illustrative and site-defined.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Limit:
    low_ohm: float   # inclusive lower bound
    high_ohm: float  # exclusive upper bound


# Illustrative limits; replace with the site's ESD control program values
SPEC = {
    "structural_bond": Limit(0.0, 1.0),   # bonded metal path
    "contact_tip":     Limit(1e6, 1e9),   # dissipative element to ground
}


def evaluate(category: str, measured_ohm: float) -> str:
    lim = SPEC[category]
    if measured_ohm < lim.low_ohm:
        return "FAIL_LOW"
    if measured_ohm >= lim.high_ohm:
        return "FAIL_HIGH"
    return "PASS"


measurements = [
    ("nozzle_01",   "contact_tip",     3.2e7),
    ("nozzle_02",   "contact_tip",     4.5e9),
    ("finger_L",    "contact_tip",     8.0e5),
    ("flange_bond", "structural_bond", 0.3),
]

print(f"{'tool_id':<14}{'category':<17}{'measured':>10}  status")
passed, quarantine = 0, []
for tool, cat, val in measurements:
    status = evaluate(cat, val)
    print(f"{tool:<14}{cat:<17}{val:>10.2e}  {status}")
    if status == "PASS":
        passed += 1
    else:
        quarantine.append(tool)

print(f"Result: {passed}/{len(measurements)} PASS; quarantine: {', '.join(quarantine)}")
```

**Output**

```plaintext
tool_id       category            measured  status
nozzle_01     contact_tip         3.20e+07  PASS
nozzle_02     contact_tip         4.50e+09  FAIL_HIGH
finger_L      contact_tip         8.00e+05  FAIL_LOW
flange_bond   structural_bond     3.00e-01  PASS
Result: 2/4 PASS; quarantine: nozzle_02, finger_L
```

**Example: Interlocked Pick-and-Place Skeleton**

This is a vendor-neutral sketch. The `robot`, `vacuum`, `ionizer`, and `monitor` objects are hypothetical interfaces to be mapped onto the actual robot SDK and sensors.

```python
class EsdInterlockError(RuntimeError):
    pass


def safe_pick_place(robot, vacuum, ionizer, monitor,
                    pick_pose, place_pose,
                    approach_mm_s=100.0, contact_mm_s=5.0, lift_mm_s=10.0,
                    max_abs_field_v=50.0,  # illustrative; derive from device withstand voltage
                    purge_ms=300):
    # Preconditions
    if not ionizer.is_healthy():
        raise EsdInterlockError("ionizer out of balance or decay spec")
    if not monitor.ground_ok():
        raise EsdInterlockError("ground path check failed")

    robot.move_above(pick_pose, speed=approach_mm_s)
    robot.descend_to_contact(pick_pose, speed=contact_mm_s)   # soft landing
    vacuum.on()
    if not vacuum.wait_for_pickup(timeout_s=1.0):
        raise EsdInterlockError("pickup not confirmed")

    robot.lift(speed=lift_mm_s)                               # controlled separation
    if abs(monitor.read_field_v()) > max_abs_field_v:
        ionizer.pulse()
        raise EsdInterlockError("charge above limit after pickup; quarantine device")

    robot.move_above(place_pose, speed=approach_mm_s)
    robot.descend_to_contact(place_pose, speed=contact_mm_s)
    vacuum.break_with_ionized_air(duration_ms=purge_ms)       # neutralized release
    robot.lift(speed=lift_mm_s)

    if abs(monitor.read_field_v()) > max_abs_field_v:
        raise EsdInterlockError("post-place field above limit; flag lot")
```

### Worked Calculations

**1. Stored energy in a charged device (illustrative).**

For a device with $C=5\ \text{pF}$ at $V=200\ \text{V}$:

$$E = \frac{1}{2}(5\times10^{-12})(200)^{2} = 1\times10^{-7}\ \text{J} = 0.1\ \mu\text{J}$$

This is small, but delivered in a nanosecond across a thin oxide, it can exceed the device's withstand level.

**2. Peak current limited by a series resistance.**

Ignoring inductance and contact effects, the first-order peak current is:

$$I_{peak} \approx \frac{V}{R}$$

For $V=200\ \text{V}$:

| Tip resistance | Approximate peak current |
| --- | --- |
| 1×10⁴ Ω | 20 mA |
| 1×10⁶ Ω | 200 µA |
| 1×10⁸ Ω | 2 µA |

Bare metal has no meaningful series resistance. Actual current is then set by contact, package, and parasitic inductance and can reach amperes for a CDM-type event. This is the quantitative reason for specifying dissipative contact elements. Treat the table as an order-of-magnitude comparison, not a prediction.

**3. Charge decay time through the tool.**

$$\tau = R C$$

For $C=5\ \text{pF}$:

- $R=1\times10^{6}\ \Omega$ gives $\tau=5\ \mu\text{s}$.
- $R=1\times10^{8}\ \Omega$ gives $\tau=0.5\ \text{ms}$.
- $R=1\times10^{9}\ \Omega$ gives $\tau=5\ \text{ms}$.

If the resistance is too high, a device can be removed from the tip before it has decayed. If it is too low, the discharge is abrupt. The 10⁶–10⁹ Ω window balances these two risks for typical contact times.

**4. Nozzle resistance from material resistivity.**

For a nozzle with path length $L=3\ \text{cm}$, effective cross-section $A=0.2\ \text{cm}^2$, and volume resistivity $\rho_v=1\times10^{7}\ \Omega\cdot\text{cm}$:

$$R = \rho_v \frac{L}{A} = (1\times10^{7})\frac{3}{0.2} = 1.5\times10^{8}\ \Omega$$

This is within the working window. Real parts have contact resistance at each interface, so the measured value will differ from the bulk calculation.

### Maintenance and Lifecycle

- **Requalification interval:** set by risk and process stability. Verify at installation, after tool changes, after cleaning, and on a periodic schedule.
- **Wear:** abrasion can expose or remove conductive filler and coatings, shifting resistance. Carbon-filled materials can shed particles.
- **Contamination:** oils, silicone transfer, flux, and fingerprints raise surface resistance and change charging behavior.
- **Cleaning:** use cleaners compatible with the material (for example IPA with ESD-safe wipes). Some polymers are attacked by solvents. Avoid topical antistat sprays on tooling, because they wear off and can contaminate devices.
- **Replacement criteria:** out-of-window resistance after cleaning, visible wear, vacuum cup hardening or tearing, or damaged ground straps.
- **Change control:** record the material grade and supplier lot for each contact element. A change in filler or supplier can change resistance. [Inference] Lot-to-lot variation in filled polymers is a practical reason to measure incoming parts.

### Procurement Specification Template

```yaml
esd_tooling_spec:
  item: vacuum_nozzle_assembly
  application: bare_die_pick_and_place
  device_sensitivity:
    hbm_withstand_v: 100
    cdm_withstand_v: 200
  contact_element:
    material: carbon_filled_peek_esd
    resistance_to_ground_ohm: {min: 1.0e6, max: 1.0e9}
    test_method: documented_two_point_fixture
    humidity_rh_for_test: 12_to_50_percent_or_per_site
  structure:
    material: aluminum_6061
    finish: chemical_conversion_conductive   # no hard anodize
    bond_resistance_ohm_max: 1.0
  pneumatics:
    tubing: dissipative_carbon_filled
    ionized_air_release: required
  electronics:
    shielded_cable: true
    io_protection: tvs_and_series_resistor
    immunity_test: iec_61000_4_2
  cleanroom:
    particle_class: per_site
    outgassing: low_required
  documentation:
    certificate_of_conformance: required
    resistance_data_per_lot: required
    marking: ansi_esd_s8_1_protective_symbol
```

### Marking and Documentation

- Mark ESD-protective tooling with the ANSI/ESD S8.1 ESD-protective symbol. The ESD-susceptibility symbol identifies sensitive items and their packaging.
- Color is not a reliable indicator of ESD properties. Black can be conductive or dissipative. Pink often denotes antistatic (low-charging) material, not a resistance class.
- Keep a tooling register covering material grade, installed date, measured resistance history, cleaning events, and disposition.
- Include ESD verification in the cell's commissioning checklist and in change-control for any tool modification.

### Common Pitfalls and Corrective Actions

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Latent failures with no visible damage | CDM events from metal tool contact | Change to a dissipative contact element and soften touchdown |
| Tip resistance above 10⁹ Ω | Contamination, worn filler, wrong grade | Clean and retest; replace; confirm material grade |
| Tip resistance below 10⁶ Ω | Too-conductive grade, metal coating | Select a dissipative grade or add a current-limiting element |
| Floating metal bracket | Anodized interface, insulating washer | Bond strap; masked bonding land; remove insulating barrier |
| Charge after vacuum release | Abrupt break, no ionization | Timed ionized purge; slower separation |
| Charge on trays or covers | Insulative materials near the pick zone | Replace with ESD materials or add ionization |
| Random sensor or I/O resets in cycle | ESD-induced EMI | Shielded cables, ferrites, TVS protection, grounding review |
| Resistance drifts with season | Humidity-sensitive dissipative polymer | Test at multiple humidity levels or switch to a carbon-filled grade |

Behavior varies with material lot, humidity, contact force, motion profile, and the specific device. Validate each tool and process combination rather than relying on generic values.

**Key Points**

- ESD-safe tooling controls charge generation, provides a controlled grounded path, eliminates or neutralizes insulators and isolated conductors, and limits discharge severity.
- For automated handling, CDM is the dominant concern. Specify dissipative contact elements (commonly about 10⁶ to under 10⁹ Ω to ground) rather than bare metal at the device interface.
- Structural parts behind the contact element should be conductive and bonded, with no insulating finishes or isolation plates left unbonded.
- Pneumatic paths, cables, sensors, and housings are also potential charge sources and must be included in the design.
- Motion profile (soft landing, slow separation, ionized release) is part of the ESD design, not an afterthought.
- Verification must be measurable, documented, and repeated. Standards, editions, and numerical limits vary, so confirm them for the specific program.

**Conclusion**

ESD-safe tooling is a system-level discipline. It combines material science, electrical grounding, motion control, pneumatics, ionization, and metrology. A well-designed end-effector has a dissipative contact surface, a verified low-resistance structural path to ground, controlled pick and release dynamics, and a recorded maintenance history. Treating these as a single engineered package, and validating them against the sensitivity of the devices being handled, is what protects both yield and long-term reliability.

**Related Topics**

- Vacuum Gripper and Nozzle Design for Micro-Components
- Wafer Handling End-Effectors and Edge-Grip Design
- Cleanroom-Compatible Tooling and Particle Control
- Ionizer Selection, Placement, and Calibration
- ANSI/ESD S20.20 ESD Control Program Implementation
- Electrostatic Chucks and Residual Charge Management
- Tool Changer Electrical Interfaces and Grounding
- EMC and ESD Immunity of Robot Tool Electronics
- Non-Contact Handling (Bernoulli, Acoustic Levitation)
- Metrology for Surface Resistance and Charge Decay
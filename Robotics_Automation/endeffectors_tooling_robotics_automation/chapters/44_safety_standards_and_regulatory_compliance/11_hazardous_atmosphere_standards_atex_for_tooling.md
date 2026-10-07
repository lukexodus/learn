## Hazardous Atmosphere Standards (ATEX) for Tooling


### Scope and Context

Robotic end-effectors and tooling are increasingly deployed where flammable gases, vapors, mists, or combustible dusts may be present. Typical settings:

- Paint, coating, sealant, and adhesive application booths
- Chemical, pharmaceutical, and petrochemical plants
- Battery manufacturing (solvent vapors, electrolyte, electrode powders)
- Woodworking, grain, food powder, and flour handling
- Metal powder processing and additive manufacturing (aluminum, titanium, magnesium)
- Fuel dispensing, refueling, and fuel-system assembly
- Recycling and waste handling (dust, gas from batteries)
- Mining and tunneling (firedamp and coal dust)

An explosion requires a flammable substance in the right concentration, an oxidizer (usually air), and an effective ignition source. Tooling can supply the ignition source through electrical sparks, hot surfaces, electrostatic discharge, friction or impact sparks, and process energy such as lasers or arcs. ATEX is the European regulatory framework for managing this risk, and related schemes exist elsewhere (IECEx, NEC/CEC in North America).

**Refresher: Explosive atmosphere.** An explosive atmosphere is a mixture of air with flammable gases, vapors, mists, or dusts, under atmospheric conditions, in which combustion spreads to the entire unburned mixture after ignition.

### The ATEX Framework

"ATEX" is shorthand for the two EU directives (from the French *ATmosphères EXplosibles*):

| Directive | Addressed To | Subject |
| --- | --- | --- |
| 2014/34/EU (equipment directive) | Manufacturers, importers, distributors | Equipment and protective systems intended for use in potentially explosive atmospheres; conformity assessment, CE marking, technical file |
| 1999/92/EC (workplace directive) | Employers and operators | Minimum requirements for improving the safety and health protection of workers potentially at risk from explosive atmospheres; risk assessment, zone classification, explosion protection document |

Key obligations:

- **Manufacturers** must design equipment to the Essential Health and Safety Requirements (EHSR) of Directive 2014/34/EU, apply the correct conformity assessment route, issue an EU Declaration of Conformity, and mark the equipment.
- **Employers** must assess explosion risks, classify hazardous areas into zones, document the measures in an Explosion Protection Document (EPD), ensure that equipment installed in each zone has the appropriate category, and train workers.

Directive 2014/34/EU applies to equipment with its own potential ignition source. Purely mechanical equipment is in scope only if it has such an ignition source, which is why mechanical grippers must be assessed individually (see the section on mechanical tooling). Equipment for use in the EU must be CE marked for the zone in which it will be installed, and the requirements are enforced nationally, so confirm local transposition and any national additions.

#### Related Schemes and Standards

| Scheme / Standard | Region / Role | Relevance |
| --- | --- | --- |
| ATEX 2014/34/EU, 1999/92/EC | EU | Legal framework (see above) |
| UKEX (Equipment and Protective Systems Intended for Use in Potentially Explosive Atmospheres Regulations 2016) | UK | UK counterpart with UKCA marking; check current transitional arrangements |
| IECEx | International | Certification scheme based on IEC 60079 standards; facilitates global acceptance |
| IEC 60079 series / EN 60079 series | International / EU | Technical standards for equipment protection concepts, classification, and installation |
| EN ISO 80079-36 / -37 | International / EU | Non-electrical equipment: basic method and requirements, and protection by constructional safety, control of ignition source, and liquid immersion |
| EN 1127-1 | EU | Explosion prevention and protection: basic concepts and methodology |
| EN 14986, EN 13463 series (legacy) | EU | Non-electrical equipment standards; EN 13463 has been superseded by the EN ISO 80079 series, so verify the current designation |
| IEC 60079-10-1 / -10-2 | International | Classification of areas with explosive gas atmospheres / explosive dust atmospheres |
| IEC 60079-14 | International | Electrical installations design, selection, and erection |
| IEC 60079-17 / -19 | International | Inspection and maintenance / equipment repair, overhaul, and reclamation |
| IEC 60079-32-1 | International | Electrostatic hazards: guidance |
| NEC (NFPA 70) Articles 500 to 506; NFPA 497, NFPA 499 | USA | Class/Division and Class/Zone area classification and wiring methods |
| CEC Section 18, Section 20 | Canada | Hazardous location electrical requirements |
| NFPA 33, NFPA 654, NFPA 484 | USA | Spray application, combustible dusts, combustible metals |
| EN 16985 | EU | Spray booths for organic coating materials; safety requirements |
| ISO 13849-1 | International | Safety-related control functions that support explosion protection |

Standards are updated periodically and harmonization status changes, so always verify the current edition for the project.

### Core Concepts

#### Gas, Vapor, Mist, and Dust Behavior

| Property | Gases and Vapors | Combustible Dusts |
| --- | --- | --- |
| Flammable range | Lower and upper explosive limits (LEL, UEL) | Minimum explosible concentration (MEC), usually expressed in g/m³ |
| Ignition energy | Minimum ignition energy (MIE), often very low (for example hydrogen about 0.02 mJ, many solvents about 0.2 to 1 mJ) | MIE varies widely; fine organic and metal dusts can be below 10 mJ |
| Temperature criteria | Autoignition temperature (AIT) | Minimum ignition temperature of dust cloud (MIT) and of dust layer (MIT-layer); layers can smolder and ignite at lower temperatures than clouds |
| Severity | Maximum explosion pressure and rate of rise | Pmax and K$_{St}$ value (dust explosion class St 1, St 2, St 3) |
| Conductivity | Liquid conductivity affects static accumulation | Conductive dusts (metal) differ in ignition behavior from non-conductive dusts |

The dust deflagration index relates to the maximum rate of pressure rise:

$$K_{St} = \left(\frac{dp}{dt}\right)_{max} \cdot V^{1/3}$$

where $V$ is the test vessel volume. A higher K$_{St}$ indicates a more violent explosion, and dust explosion classes St 1 ($K_{St} \le 200$ bar·m/s), St 2 (200 to 300), and St 3 (above 300) are used for design of protection systems.

Gas groups and temperature classes matter for equipment selection (see below). Substance data (MIE, AIT, LEL, K$_{St}$, MIT) should come from reliable safety data sources for the specific substance, not from generic tables, because dust properties depend strongly on particle size, moisture, and composition.

#### Hazardous Area Classification

Employers classify areas by the frequency and duration of explosive atmosphere occurrence:

| Zone (Gas/Vapor/Mist) | Zone (Dust) | Definition | Equipment Category (ATEX) |
| --- | --- | --- | --- |
| Zone 0 | Zone 20 | Explosive atmosphere present continuously, for long periods, or frequently | Category 1 |
| Zone 1 | Zone 21 | Likely to occur occasionally in normal operation | Category 2 (or 1) |
| Zone 2 | Zone 22 | Not likely in normal operation; if it occurs, only for a short time | Category 3 (or 2, or 1) |

Equipment Group and Category:

- **Group I**: mines susceptible to firedamp (categories M1, M2).
- **Group II**: other places with explosive atmospheres (categories 1, 2, 3), with subdivisions: G for gas, D for dust.

Common reference guidance associates Zone 0 with up to roughly 1,000 hours per year of presence, Zone 1 roughly 10 to 1,000 hours, and Zone 2 under 10 hours per year, but these figures are informative guidance rather than binding limits, and classification must follow IEC 60079-10-1/-10-2 and the plant's own assessment [Inference: hour ranges appear in guidance documents but vary by source].

North American Class/Division system:

| Class | Material | Division 1 | Division 2 |
| --- | --- | --- | --- |
| I | Flammable gases and vapors | Ignitable concentrations present in normal operation | Present only in abnormal conditions |
| II | Combustible dust | As above for dust | As above for dust |
| III | Ignitable fibers and flyings | As above | As above |

Zone-based marking is also recognized in NEC Article 505 and 506, and the Zone and Division systems are not directly interchangeable, so equipment certified for one scheme must be checked against the other before use.

#### Equipment Groups and Temperature Classes

| Gas Group (IEC 60079) | Representative Gas | Typical MESG / MIC Characteristics |
| --- | --- | --- |
| IIA | Propane | Least easily ignited |
| IIB | Ethylene | Intermediate |
| IIC | Hydrogen, acetylene | Most easily ignited; strictest equipment |

Gas groups form a hierarchy: equipment certified for IIC may be used where IIB or IIA gases are present, and IIB equipment may be used for IIA.

| Temperature Class | Maximum Surface Temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

The equipment's maximum surface temperature must stay below the autoignition temperature of the gas, with a safety margin. For dust, the maximum surface temperature is stated directly in °C and must remain below a fraction of the dust cloud MIT and well below the layer ignition temperature (commonly the surface temperature must be at most $\tfrac{2}{3}$ of the cloud MIT in °C, and a reduction of 75 K below the layer smoldering temperature for layers up to 5 mm; verify these margins in the current IEC 60079-14 and EN 60079-14 text).

Dust groups: IIIA (combustible flyings), IIIB (non-conductive dust), IIIC (conductive dust).

#### Equipment Protection Level (EPL)

The IEC system uses Equipment Protection Levels, which map to ATEX categories:

| EPL | Zone | ATEX Category |
| --- | --- | --- |
| Ga | 0 | 1G |
| Gb | 1 | 2G |
| Gc | 2 | 3G |
| Da | 20 | 1D |
| Db | 21 | 2D |
| Dc | 22 | 3D |
| Ma / Mb | Mining | M1 / M2 |

### Ignition Sources and Tooling

EN 1127-1 and EN ISO 80079-36 list thirteen types of ignition sources. Those most relevant to end-effectors and tooling:

| Ignition Source | Example in Tooling | Typical Countermeasure |
| --- | --- | --- |
| Hot surfaces | Motor housings, heated tools, friction brakes, welding or laser heads, solenoid coils | Limit surface temperature (T class), thermal protection, cooling |
| Flames and hot gases | Welding, heat tooling, torch tools | Exclude from hazardous zones or separate by distance and barriers |
| Mechanically generated sparks | Grinding, cutting, impact of metal tool on rusty steel or light metal | Non-sparking designs, speed limitation, material pairing, avoidance |
| Electrical apparatus | Servo motors, sensors, valve solenoids, wiring, brushes, switches | Protection concepts (Ex d, Ex p, Ex i, Ex e, Ex n, and others) |
| Stray electric currents and cathodic corrosion protection | Return currents from welding or high-current tooling, ground loops | Equipotential bonding, isolation, current path control |
| Static electricity | Rubber or plastic cups and tubes, non-conductive coatings, hose and cable jackets, flowing powders | Conductive or dissipative materials, bonding and grounding, limits on insulating surface area |
| Lightning | Outdoor installations | Lightning protection, per local standards |
| Radio-frequency (RF) radiation | Wireless links, RFID, radar | Power limitation, distance, certified devices |
| Electromagnetic waves, optical radiation | High-power lasers, intense lamps, fiber ends | Beam enclosure, power density limits, optical radiation protection per EN ISO 80079-36 |
| Ionizing radiation | X-ray inspection tooling | Shielding, exclusion from zone |
| Ultrasonics | Ultrasonic welders and cleaners | Intensity limitation |
| Adiabatic compression and shock waves | Rapid gas compression, pneumatic systems, high-pressure gas release | Pressure rate control, valve design, [Inference: relevant mostly for oxygen-enriched or high-pressure systems] |
| Exothermic reactions | Reactive powders, self-heating layers | Process control, housekeeping, temperature monitoring |

Ignition effectiveness depends on the energy available compared with the substance's MIE and on the temperature relative to the AIT/MIT, so two items of tooling with identical hazards on paper can differ in actual risk.

### Protection Concepts

#### Electrical Equipment Protection Types

| Type | Code | Principle | Typical Use on Tooling |
| --- | --- | --- | --- |
| Flameproof enclosure | Ex d | Enclosure withstands internal explosion and prevents propagation to the outside through flame paths | Motors, servo drives, junction boxes |
| Increased safety | Ex e | Measures to prevent arcs, sparks, and excess temperature in normal operation | Terminal boxes, lighting, motors |
| Intrinsic safety | Ex i (ia, ib, ic) | Limits energy (voltage, current, capacitance, inductance) below ignition level | Sensors, encoders, low-power signal circuits, instrumentation |
| Pressurization | Ex p (px, py, pz) | Protective gas overpressure excludes the atmosphere from the enclosure | Robot arms and controllers in paint zones, large enclosures |
| Encapsulation | Ex m | Ignition sources embedded in compound | Solenoid coils, small electronics |
| Oil immersion | Ex o | Parts immersed in oil | Occasionally for transformers and switchgear |
| Powder filling | Ex q | Quartz sand filling | Capacitors and small components |
| Type of protection n | Ex n (nA, nC, nR, and others) | Simplified protection for Zone 2 | Zone 2 equipment (EPL Gc) |
| Protection by enclosure | Ex t | Dust-tight enclosure with surface temperature control | Zone 21/22 dust equipment |
| Optical radiation | Ex op | Limits optical radiation (inherently safe, protected, or interlocked) | Fiber optic and laser-related signal paths |

Each protection type has a defined range of applicability by EPL and by installation rules.

#### Non-Electrical Equipment Protection (EN ISO 80079-36 / -37)

| Type | Code | Principle | Tooling Example |
| --- | --- | --- | --- |
| Constructional safety | c | Design measures (materials, clearances, lubrication, bearing selection) to avoid ignition from mechanical sources | Pneumatic grippers, mechanical clamps, bearings |
| Control of ignition source | b | Monitoring and shutdown when conditions deviate | Temperature or speed monitoring |
| Liquid immersion | k | Ignition sources immersed in liquid | Oil-immersed gearboxes |
| Flow restricting enclosure | fr | Restricts entry of the atmosphere | Dust-restricting housings |
| Pressurization / flow | p | Protective gas inside enclosures | Purged tool housings |

The marking uses "Ex h" for non-electrical equipment under the current standard series, for example "Ex h IIB T4 Gb". Older markings referenced "c", "b", "k" letters directly, so legacy equipment may show a different format.

### Marking and Certification

An ATEX-marked product carries the CE mark, notified body number (where applicable), the Ex hexagon, equipment group and category, and the type of atmosphere. Typical marking:

```text
CE 0158  ⟨Ex⟩  II 2G Ex db IIB T4 Gb
         ⟨Ex⟩  II 2D Ex tb IIIC T120°C Db
```

| Element | Meaning |
| --- | --- |
| CE 0158 | CE mark and the number of the notified body involved in production quality assurance (the number is an example) |
| ⟨Ex⟩ | Specific marking of explosion protection |
| II | Equipment group (non-mining) |
| 2G / 2D | Category 2, gas / dust atmosphere |
| Ex db | Protection type: flameproof, EPL Gb |
| IIB | Gas group |
| T4 | Temperature class (maximum surface temperature 135 °C) |
| Gb / Db | Equipment protection level |
| IIIC T120°C | Dust group conductive dust, maximum surface temperature 120 °C |

Additional marking: manufacturer name and address, type designation, serial number, year of construction, certificate number (for example "XXX 21 ATEX 1234 X"), and ambient temperature range if outside −20 °C to +40 °C.

A certificate number ending in **X** signals Specific Conditions of Use that the installer must observe; a **U** suffix indicates a component certificate that is not a complete device and cannot be used alone.

#### Conformity Assessment Routes

| Category | Typical Assessment (Group II, Electrical) |
| --- | --- |
| 1 (Zone 0/20) | EU-type examination by a notified body, plus production quality assurance or product verification |
| 2 (Zone 1/21) | EU-type examination by a notified body for electrical equipment and internal combustion engines; for other non-electrical equipment, internal production control with technical file deposited with a notified body |
| 3 (Zone 2/22) | Internal production control by the manufacturer |

The detailed module assignments are set out in Directive 2014/34/EU, which should be consulted for the specific product type, as the route differs for electrical, non-electrical, and protective systems.

### Hazardous Area Design Principles for Tooling

#### Hierarchy of Explosion Protection

1. **Primary prevention**: avoid the explosive atmosphere (substitute substances, reduce concentration, inerting, ventilation, housekeeping to prevent dust accumulation).
2. **Secondary prevention**: avoid ignition sources (the use of certified equipment, control of static, hot surface limits).
3. **Tertiary (constructional) protection**: limit the effects of an explosion (explosion-resistant design, venting, suppression, isolation, decoupling).

Tooling selection follows this order: if the robot or tool can be located outside the classified zone, that removes the need for Ex equipment entirely.

#### Strategies for Placing Robots and Tooling

| Strategy | Description | Considerations |
| --- | --- | --- |
| Move the hazard away | Place the robot outside the classified area, reach in through a wall or opening | Tool reach, sealing of the opening, ventilation |
| Ex-certified robot | Robot built for the zone, often pressurized (Ex p) with purge control and an explosion-protected arm | Certification covers a specific configuration, and adding tooling or cables may void it |
| Pressurized enclosure or cover | Standard robot in a purged protective suit or jacket | Purge flow supervision, pressure monitoring, and leak management |
| Remote process with simple tooling | Only passive, certified or non-ignition-capable tools enter the zone | Needs ignition hazard assessment for the passive tool |
| Purged tool changer and utility lines | Tool coupling with protected electrical contacts | Connectors must be certified, and disconnection under power is not permitted |

#### Pressurized Systems (Ex p)

Pressurized enclosures keep ignitable atmosphere out by maintaining overpressure of clean air or inert gas. A typical operating sequence:

1. **Purge**: flush the enclosure with a minimum volume of protective gas (for example a multiple of the enclosure volume, commonly at least five times, with the exact value taken from the standard and equipment certificate) before power is applied.
2. **Pressurized operation**: maintain minimum overpressure (typically 50 Pa or higher for Ex p, per the standard and certificate) and monitor.
3. **Loss of pressure response**: depending on the zone and the type (px, py, pz), either de-energize the internal equipment or raise an alarm, per certificate.

The required purge volume can be written as:

$$V_{purge} = n \cdot V_{enc} + V_{ducts}$$

where $n$ is the required number of enclosure volumes and $V_{ducts}$ the internal volume of connected ducting, and the purge time follows from the flow rate:

$$t_{purge} = \frac{V_{purge}}{Q}$$

**Example: Purge Time Calculation**

A robot arm housing has internal free volume of 0.12 m³ with 0.03 m³ of ducting. The certificate requires 5 enclosure volumes and the purge flow is 0.5 m³/min.

- $V_{purge} = 5 \times 0.12 + 0.03 = 0.63$ m³
- $t_{purge} = 0.63 / 0.5 = 1.26$ min, about 76 s

**Output**

The control system must hold the robot de-energized for at least this duration (rounded up per the certificate) and verify the flow and pressure before enabling power. The numbers are illustrative; the real values come from the manufacturer's certificate and standard (IEC 60079-2).

#### Pressurization Control Logic (Illustrative)

```python
from enum import Enum, auto

class PurgeState(Enum):
    OFF = auto()
    PURGING = auto()
    PRESSURIZED = auto()
    LOSS_OF_PRESSURE = auto()

P_MIN_PA = 50           # minimum overpressure (from certificate)
PURGE_MIN_S = 76        # minimum purge time (from certificate)
FLOW_MIN_M3_MIN = 0.5   # minimum purge flow (from certificate)

def step(state, pressure_pa, flow_m3_min, t_in_state_s, start_req):
    """Illustrative sequence. A real purge controller is a certified
    Ex p control unit approved for the zone and equipment."""
    if state == PurgeState.OFF and start_req:
        return PurgeState.PURGING
    if state == PurgeState.PURGING:
        # Purge timer restarts if flow or pressure drops
        if pressure_pa < P_MIN_PA or flow_m3_min < FLOW_MIN_M3_MIN:
            return PurgeState.PURGING  # caller must reset t_in_state_s
        if t_in_state_s >= PURGE_MIN_S:
            return PurgeState.PRESSURIZED  # power may be enabled
    if state == PurgeState.PRESSURIZED:
        if pressure_pa < P_MIN_PA:
            return PurgeState.LOSS_OF_PRESSURE
    if state == PurgeState.LOSS_OF_PRESSURE:
        return PurgeState.OFF  # remove power, re-purge before restart
    return state
```

This sketch shows the logic structure only. Real purge systems use certified controllers and sensors, and the safety-related parts are validated under ISO 13849-1 or IEC 62061.

#### Intrinsic Safety on End-Effector Sensors

Intrinsically safe circuits limit available energy. Verification uses the entity concept, where the safe-area barrier or isolator output parameters must be at or below the field device's input limits, and cable parameters are added:

$$U_o \le U_i, \quad I_o \le I_i, \quad P_o \le P_i$$



$$C_o \ge C_i + C_{cable}, \quad L_o \ge L_i + L_{cable}$$

**Example: Entity Check for a Gripper Position Sensor**

- Barrier output: $U_o = 28$ V, $I_o = 93$ mA, $P_o = 0.65$ W, $C_o = 83$ nF, $L_o = 3.6$ mH.
- Sensor input: $U_i = 30$ V, $I_i = 100$ mA, $P_i = 0.75$ W, $C_i = 20$ nF, $L_i = 50\ \mu$H.
- Cable: 30 m at 200 pF/m and 1 µH/m, so $C_{cable} = 6$ nF and $L_{cable} = 30\ \mu$H.

Checks:

- $28 \le 30$, $93 \le 100$, $0.65 \le 0.75$: pass
- $C_i + C_{cable} = 26$ nF $\le 83$ nF: pass
- $L_i + L_{cable} = 80\ \mu$H $\le 3.6$ mH: pass

**Output**

The loop satisfies the entity parameters, provided that the barrier's certificate, the sensor's certificate, and the installation rules of IEC 60079-14 (cable type, segregation, earthing) are also met. The values are illustrative.

### Static Electricity Control for Grippers and Vacuum Tooling

End-effectors often contain polymers and elastomers that accumulate charge, and flowing powders or fluids add charging. Charge accumulation is a real ignition risk in gas atmospheres with low MIE and in dust handling.

Design measures:

- Use conductive or dissipative materials for vacuum cups, tubing, fingers, covers, and hoses where charging could reach incendive levels. Typical resistance guidance for static dissipation is a resistance to earth below $10^{8}\ \Omega$ for conductive components (the specified thresholds, such as $10^{6}\ \Omega$ for earthing of metallic parts, are given in IEC 60079-32-1 and should be checked against that document).
- Bond all conductive parts of the end-effector to equipotential bonding; continuity must survive the tool changer, so the coupling interface needs a reliable bonding path.
- Limit the exposed area of insulating plastics, because the risk depends on surface area, charge generation rate, and discharge type (brush, propagating brush, or spark). In IEC 60079-32-1, maximum permitted areas are listed for Group IIA, IIB, and IIC gases in Zone 0, 1, and 2 (for example the allowed area is smaller for IIC).
- Avoid insulated metal parts that can float to a high potential and discharge as sparks, since an isolated conductor stores energy:

$$E = \tfrac{1}{2} C V^2$$

For an isolated conductive part of 20 pF capacitance charged to 10 kV:

$$E = 0.5 \times 20 \times 10^{-12} \times (10^{4})^2 = 1.0\ \text{mJ}$$

That energy exceeds the MIE of many solvent vapors and dusts (0.2 to 1 mJ range), so such a part would be an incendive spark source. Bonding it to earth removes the stored energy.

- Control humidity where possible, since low relative humidity increases charge retention (but this is not a primary protective measure).
- For electrostatic painting, high-voltage atomizer systems must be certified for the zone, have energy-limited power supplies, and follow EN 50050 series requirements or equivalent [Inference: confirm the exact standard series for the applicator type and region].

### Mechanical and Pneumatic Tooling in ATEX Zones

Grippers, clamps, and pneumatic tools without electrical parts are often assumed to be harmless. Under EN ISO 80079-36, the manufacturer must analyze whether the equipment has its own potential ignition source in normal operation, expected malfunctions, and rare malfunctions.

Typical considerations:

- **Friction**: bearings, sliding jaws, guide rails, and seals can generate hot surfaces or sparks if they run dry or seize. Specify lubrication, material pairings, and monitoring where relevant.
- **Impact**: aluminum, magnesium, titanium, and light metal alloys can produce thermite-type sparks when impacting rusty steel. Restrictions on light metal content in Category 1 and 2 equipment exist in the standards.
- **Pneumatic exhaust**: expanding gas is cold but fast; the main risk is electrostatic discharge from non-conductive tubing and fast particle-laden flows, and ignition by adiabatic compression in specific high-pressure cases.
- **Vacuum cups and polymer parts**: addressed under static control above.
- **Springs and moving metal parts**: contact or impact in a flammable atmosphere is generally low energy but should be assessed.
- **Compressed air quality**: oil carry-over in air systems at high pressure can create ignition hazards in oxygen-enriched settings. Not an issue for ordinary air in most tooling, but relevant near oxygen processes.

Where the assessment concludes that a mechanical tool has no effective ignition source, a documented ignition hazard assessment may support treating it as outside Directive 2014/34/EU scope, but that conclusion must be reached and recorded by a competent person, because plant operators often still require marked equipment. For Zone 0 and Zone 1 use, the requirements are stricter, so verify each case.

### Process Tooling in Hazardous Atmospheres

| Process Tool | Main Issue | Typical Approach |
| --- | --- | --- |
| Paint and sealant applicators | Solvent vapors in classified zone; electrostatics | Ex-rated robot (often Ex p), certified atomizer, grounded fluid path, booth ventilation interlock |
| Dispensing (adhesives, battery electrolyte) | Flammable vapor, static charge in fluid lines | Conductive hoses and fittings, bonding, ventilation, vapor monitoring |
| Powder handling grippers | Dust clouds and layers | Dust-tight (Ex t) housings, surface temperature control, housekeeping, static control |
| Arc and laser welding | Direct ignition sources | Exclude from the zone, or isolate through gas-free enclosure and verified ventilation, hot work permit [Inference: welding is generally not permitted inside classified zones without strict controls] |
| Grinding and deburring | Spark generation, dust | Avoid in classified zones, use dust extraction with explosion protection if needed |
| Refueling and fluid transfer end-effectors | Vapor release | Certified equipment (often Category 2G Ex), grounding, spill and leak management |
| Inspection and measurement probes | Electronics and RF | Intrinsically safe sensors, certified wireless or avoidance |

### Dust Explosion Protection Around Tooling

Dust hazards arise from layers as well as clouds. Disturbance of settled dust by robot motion or air jets creates a cloud, and the layer itself can smolder on hot tool surfaces.

Key measures:

- **Housekeeping**: define cleaning intervals, because layer thickness drives hot surface limits. A layer of 5 mm or more requires a larger temperature margin per the standard.
- **Smooth, dust-shedding design** for end-effectors with minimal horizontal ledges and crevices.
- **Surface temperature control** with margins relative to the dust MIT and layer ignition temperature.
- **Dust-tight enclosures** (Ex t) for any electrical parts.
- **Avoid compressed-air blow-down** for cleaning near robots, which raises dust clouds.
- **Extraction and collection** with explosion venting, suppression, isolation, and grounded conductive ducting where combustible dust is captured.
- **Metal dust** (aluminum, magnesium, titanium) needs extra precautions: reactive with water, high K$_{St}$, and sensitivity to impact and static.

### Installation, Inspection, and Maintenance

#### Installation Requirements

- Verify that every item entering a zone carries marking suitable for the zone, gas or dust group, temperature class or surface temperature, and ambient temperature range.
- Install cables, glands, and conduit with certified Ex components and the specified sealing methods. Unused entries must be closed with certified blanking elements.
- Protect equipotential bonding, including through moving robot axes and tool changers, and check continuity.
- Observe the Specific Conditions of Use listed on certificates marked with X.

#### Inspection and Maintenance (IEC 60079-17)

| Inspection Type | Content |
| --- | --- |
| Initial | Full check of installation against documentation before commissioning |
| Periodic | Visual or close inspection at defined intervals, based on environment and equipment condition |
| Continuous supervision | Regular attendance by trained personnel with surveillance |

Maintenance and repair should follow IEC 60079-19 where applicable. Repairs that affect explosion protection (flame paths, seals, creepage and clearance, surface finish) require competent personnel, and unauthorized modification invalidates certification.

Change management: any modification to tooling, process materials, ventilation, or layout can alter zone classification or equipment suitability, so reassess before implementing.

### Explosion Protection Document (EPD)

Under Directive 1999/92/EC, the employer prepares an EPD, which includes:

1. Identified and assessed explosion risks.
2. Measures taken to meet the directive requirements.
3. Classification of areas into zones, with a hazardous area drawing.
4. Areas where minimum requirements apply (warning signs).
5. Design, operation, and maintenance of the workplace and equipment, including alarm devices, in accordance with safety requirements.
6. Coordination measures where several employers share a workplace.
7. Equipment inventory and verification of suitability (marking, category, group, temperature).

For robotic cells, the EPD should capture the robot and tooling's Ex marking, the purge system, interlocks, static controls, and the maintenance and inspection regime.

### Safety-Related Control Functions Supporting Explosion Protection

Some protective measures rely on control functions that fall under ISO 13849-1 or IEC 62061 (and, for ATEX, under the requirements of Directive 2014/34/EU for safety devices and controlling devices as covered in EN 50495 for devices outside the zone):

| Function | Purpose |
| --- | --- |
| Purge and pressure monitoring (Ex p) | Prevents power-up with ignitable atmosphere inside the enclosure; trips on loss of overpressure |
| Booth ventilation interlock | Stops atomizer or process if airflow drops, keeping concentration below a fraction of LEL |
| Gas detection with shutdown | Detects flammable gas and triggers alarm, ventilation, and power isolation |
| Temperature and speed monitoring | Control of ignition source (non-electrical protection type b) |
| Emergency stop and process isolation | Remove energy from tooling in the hazardous zone |
| Electrostatic high-voltage interlock | Cut HV on door opening or position fault |

EN 50495 covers safety devices required for the safe functioning of equipment with respect to explosion risks, which helps when the control device itself sits outside the zone. The target performance (PL or SIL) is derived from the risk assessment.

### Common Compliance Pitfalls

| Pitfall | Consequence | Better Practice |
| --- | --- | --- |
| Treating a standard robot with a cover as certified | No valid ATEX status | Use certified Ex robots or certified pressurization systems with documented configuration |
| Adding a non-certified sensor, cable, or gripper to a certified robot | Certificate voided, ignition risk | Check approvals of each added item, perform modification assessment |
| Ignoring the zone and temperature class of the actual substance | Surface temperature above AIT | Select equipment by the worst-case substance data |
| Using IIB equipment in a hydrogen (IIC) area | Insufficient flame path or energy limits | Match gas group, IIC equipment for hydrogen or acetylene |
| Overlooking static charge on polymer cups and hoses | Incendive discharge | Conductive or dissipative materials, bonding, area limits |
| Dust layers left to accumulate on tooling | Smoldering and ignition at lower temperature | Housekeeping schedules, smooth design, temperature margins |
| Equating mechanical equipment with automatically safe | Friction and impact ignition missed | Ignition hazard assessment per EN ISO 80079-36 |
| Disregarding X-suffix conditions | Misuse of certified equipment | Read certificates, record special conditions in the EPD |
| Mixing Zone and Division systems carelessly | Unsuitable equipment installed | Verify the certification scheme against the site classification |
| Outdated standard editions | Non-compliance | Track harmonization and edition status |

### Selection and Compliance Workflow

```mermaid
flowchart TD
    A[Identify flammable substances: gas, vapor, mist, dust] --> B[Obtain substance data: LEL, MIE, AIT, MIT, Kst, gas or dust group]
    B --> C[Classify areas into zones per IEC 60079-10-1 and -10-2]
    C --> D{Can robot or tooling stay outside the zone?}
    D -- Yes --> E[Place equipment outside, document separation and sealing]
    D -- No --> F[Determine required category or EPL and T class]
    F --> G[Select protection concept: Ex d, Ex p, Ex i, Ex e, Ex t, Ex h]
    G --> H[Assess non-electrical ignition sources: friction, impact, static, hot surfaces]
    H --> I[Verify certificates, marking, special conditions]
    I --> J[Design bonding, purge, interlocks, and safety functions]
    J --> K[Install, inspect, and record in Explosion Protection Document]
    K --> L[Maintain, re-inspect, and reassess on any change]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 320" width="860" height="320" font-family="Arial, sans-serif" font-size="12">
<rect width="860" height="320" fill="#ffffff" />
<text x="430" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">ATEX Zones and Tooling Equipment Categories (svg_diagram)</text>
<rect x="30" y="45" width="800" height="250" rx="10" fill="#f7f7f7" stroke="#333333" stroke-width="2" />
<text x="430" y="66" text-anchor="middle" fill="#111111" font-weight="bold">Classified area around a robotic process cell</text>
<rect x="60" y="85" width="240" height="190" rx="8" fill="#fde8e8" stroke="#333333" />
<text x="180" y="108" text-anchor="middle" font-weight="bold" fill="#111111">Zone 0 / Zone 20</text>
<text x="180" y="128" text-anchor="middle" fill="#111111">Continuous or frequent</text>
<text x="180" y="146" text-anchor="middle" fill="#111111">Category 1 (EPL Ga / Da)</text>
<text x="180" y="170" text-anchor="middle" fill="#111111">Inside vessels, ducts</text>
<text x="180" y="188" text-anchor="middle" fill="#111111">Tooling rarely placed here</text>
<text x="180" y="212" text-anchor="middle" fill="#111111">Strictest protection</text>
<rect x="320" y="85" width="240" height="190" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="440" y="108" text-anchor="middle" font-weight="bold" fill="#111111">Zone 1 / Zone 21</text>
<text x="440" y="128" text-anchor="middle" fill="#111111">Occasional in normal operation</text>
<text x="440" y="146" text-anchor="middle" fill="#111111">Category 2 (EPL Gb / Db)</text>
<text x="440" y="170" text-anchor="middle" fill="#111111">Paint booth interior</text>
<text x="440" y="188" text-anchor="middle" fill="#111111">Ex p robot, Ex i sensors,</text>
<text x="440" y="206" text-anchor="middle" fill="#111111">conductive cups, bonded</text>
<rect x="580" y="85" width="220" height="190" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="690" y="108" text-anchor="middle" font-weight="bold" fill="#111111">Zone 2 / Zone 22</text>
<text x="690" y="128" text-anchor="middle" fill="#111111">Unlikely, short duration</text>
<text x="690" y="146" text-anchor="middle" fill="#111111">Category 3 (EPL Gc / Dc)</text>
<text x="690" y="170" text-anchor="middle" fill="#111111">Surrounding area</text>
<text x="690" y="188" text-anchor="middle" fill="#111111">Ex n / Ex t equipment,</text>
<text x="690" y="206" text-anchor="middle" fill="#111111">housekeeping, ventilation</text>
<line x1="300" y1="180" x2="320" y2="180" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<line x1="560" y1="180" x2="580" y2="180" stroke="#333333" stroke-width="2" marker-end="url(#arr3)" />
<text x="430" y="262" text-anchor="middle" fill="#111111">Decreasing likelihood of explosive atmosphere, decreasing protection effort</text>
</svg>

### Compliance Checklist

- Hazardous substances are identified, and their properties (LEL, MIE, AIT, MIT, K$_{St}$, gas or dust group) are documented from reliable data.
- Zones are classified per IEC 60079-10-1 and -10-2, and the hazardous area drawing is part of the Explosion Protection Document.
- Every item of tooling, cabling, and sensors in a zone has the required category or EPL, group, and temperature class, with verified certificates.
- Specific Conditions of Use (X suffix) and component-certificate limits (U suffix) are recorded and observed.
- Non-electrical tooling has a documented ignition hazard assessment per EN ISO 80079-36.
- Static control (materials, bonding, area limits) is applied to cups, hoses, covers, and isolated conductors.
- Pressurization systems have certified controllers, verified purge parameters, and defined loss-of-pressure responses.
- Intrinsically safe loops pass entity checks and installation rules.
- Equipotential bonding is continuous across moving axes and tool changers.
- Explosion-related safety functions have target PL or SIL values and are validated.
- Inspection, maintenance, and repair follow IEC 60079-17 and -19 with trained personnel.
- Management of change triggers reassessment for any alteration of tooling, process, or ventilation.

**Key Points**

- ATEX consists of two directives: 2014/34/EU for equipment manufacturers and 1999/92/EC for employers who classify zones and prepare an Explosion Protection Document.
- Zones (0/1/2 for gas, 20/21/22 for dust) determine the required equipment category and EPL; gas group, temperature class, and dust surface temperature must match the substance.
- Tooling creates ignition risk through electrical parts, hot surfaces, friction and impact sparks, static charge, and process energy, so non-electrical and polymer parts need assessment too.
- Protection concepts (Ex d, e, i, p, m, t, n and non-electrical Ex h) are selected by zone and application; pressurization is common for robot arms in paint areas.
- Static control through conductive materials, bonding, and area limits is critical for vacuum cups, hoses, and isolated conductors.
- Placing robots and tooling outside the classified area, where feasible, is the most effective strategy.
- Certification markings and Specific Conditions of Use must be read and respected, and modifications can void certification.
- Standards, editions, and national rules vary by jurisdiction (ATEX, UKEX, IECEx, NEC/CEC), so confirm current requirements for each project.

**Conclusion**

Safe tooling in hazardous atmospheres rests on understanding the substance properties, classifying the area, and eliminating or controlling every effective ignition source with equipment that is certified and installed for its zone. Primary prevention and relocation of equipment outside the classified area reduce both risk and cost, while pressurization, intrinsic safety, static control, and disciplined housekeeping address the cases where tooling must enter the zone. Certification is valid only for the certified configuration, so every added sensor, cable, cup, or tool changer must be assessed, and documentation, inspection, and change management keep the protection effective over the life of the installation. Numerical values and thresholds in this reference are indicative, and the governing standards, certificates, and local regulations decide the actual requirements.

**Related Topics**

- Hazardous area classification methodology (IEC 60079-10-1 and -10-2)
- Pressurized enclosure design and purge control (IEC 60079-2)
- Intrinsic safety and entity or FISCO concept design (IEC 60079-11)
- Electrostatic hazard assessment for polymers, hoses, and vacuum cups (IEC 60079-32-1)
- Non-electrical equipment ignition hazard assessment (EN ISO 80079-36 and -37)
- Dust explosion protection: venting, suppression, isolation, and housekeeping
- Ex-rated painting robots and electrostatic atomizer safety
- Explosion Protection Document preparation and management of change
- IECEx certification and international equipment acceptance
- Safety-related control functions for gas detection, ventilation, and purge interlocks
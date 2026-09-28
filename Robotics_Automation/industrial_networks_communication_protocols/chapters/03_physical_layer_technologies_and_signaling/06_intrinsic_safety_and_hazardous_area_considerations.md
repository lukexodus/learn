## Intrinsic Safety and Hazardous Area Considerations


### Overview

Intrinsic Safety (IS) is a protection technique for electrical equipment operating in hazardous (explosive) atmospheres, designed so that the equipment cannot release enough electrical or thermal energy to ignite a surrounding flammable gas, vapor, dust, or fiber atmosphere — under both normal operating conditions and specified fault conditions. Unlike explosion-containment techniques (e.g., flameproof/explosion-proof enclosures) that allow an ignition to occur but contain it, IS prevents ignition from occurring at all by strictly limiting available energy. This makes IS particularly relevant to industrial networking because field instrumentation, sensors, and fieldbus segments frequently run into classified hazardous locations such as refineries, chemical plants, grain elevators, and oil/gas facilities.

### Hazardous Area Classification Systems

**Key Points**

Two parallel classification frameworks are in common use globally:

**IEC/ATEX Zone System** (used in Europe and most of the world under IEC 60079):

- **Zone 0**: Explosive gas atmosphere present continuously or for long periods
- **Zone 1**: Explosive gas atmosphere likely to occur in normal operation
- **Zone 2**: Explosive gas atmosphere not likely to occur in normal operation, and if it does, only briefly
- **Zone 20/21/22**: Equivalent classifications for combustible dust atmospheres

**North American Class/Division System** (NEC Article 500, historically):

- **Class I**: Gases/vapors, **Class II**: Combustible dust, **Class III**: Ignitable fibers
- **Division 1**: Hazardous atmosphere present under normal operating conditions
- **Division 2**: Hazardous atmosphere present only under abnormal conditions (e.g., equipment failure)

North America has increasingly adopted the Zone system (NEC Article 505/506) as an alternative to Class/Division, particularly for facilities designed to international standards, though Class/Division remains widely used in legacy installations. [Unverified: current adoption rates vary by jurisdiction and industry sector.]

### Protection Techniques Compared

| Technique | Marking | Principle |
| --- | --- | --- |
| Intrinsic Safety | Ex ia / Ex ib / Ex ic | Energy limitation prevents ignition-capable sparks/heat |
| Flameproof Enclosure | Ex d | Enclosure contains internal explosion, prevents propagation |
| Increased Safety | Ex e | Design measures prevent arcs, sparks, excessive temperatures |
| Purged/Pressurized | Ex p | Enclosure purged with protective gas, positive pressure maintained |
| Encapsulation | Ex m | Components embedded in compound preventing contact with atmosphere |
| Non-Incendive | Ex n | Not capable of igniting under normal operation (Zone 2 / Division 2 only) |

Intrinsic Safety is the only technique among these that is inherently safe under multiple fault conditions without relying on enclosure integrity, which is why it is favored for field devices requiring frequent access, maintenance, or calibration without a hot-work permit.

### IS Protection Levels

- **ia**: Safe with two independent faults applied; usable in Zone 0/Division 1 (most stringent)
- **ib**: Safe with one fault applied; usable in Zone 1/Division 1
- **ic**: Safe under normal operation only; usable in Zone 2/Division 2 (least stringent)

### The Barrier Concept

**Key Points**

Because IS relies on strict energy limitation, the interface between hazardous-area field devices and non-hazardous (safe-area) control equipment requires an **IS barrier** — a device that limits voltage, current, and stored energy passed into the hazardous area circuit.

**Zener Diode Barriers**: Shunt excess voltage to ground through Zener diodes and limit current through a series resistor. Require a verified, low-resistance safety ground connection to function correctly — a critical installation dependency.

**Galvanic Isolation Barriers (Isolators)**: Use transformer or optical isolation to separate hazardous-area and safe-area circuits without a dependency on ground continuity, and additionally provide signal isolation benefits (common-mode noise rejection, ground-loop elimination) beyond the base IS function. Increasingly preferred over Zener barriers for new installations. [Inference: preference is driven by simplified grounding requirements and improved noise immunity, not a change in the underlying safety principle.]

### Entity Concept and Parameter Matching

**Key Points**

The **Entity Concept** is the standard method (per IEC 60079-11 and ISA/ANSI-based practice) for verifying that a hazardous-area field device and its associated safe-area apparatus (barrier) form a certified-safe combination without requiring full system-level re-certification. Each side publishes entity parameters that must satisfy these inequalities:

$$V_{oc} \leq V_{max}$$



$$I_{sc} \leq I_{max}$$



$$P_o \leq P_i$$



$$C_i + C_{cable} \leq C_a$$



$$L_i + L_{cable} \leq L_a$$

Where:

- $V_{oc}$, $I_{sc}$, $P_o$ = open-circuit voltage, short-circuit current, and max output power of the **associated apparatus** (barrier/safe-area side)
- $V_{max}$, $I_{max}$, $P_i$ = maximum permitted input voltage, current, and power of the **field device** (hazardous-area side)
- $C_i$, $L_i$ = internal capacitance/inductance of the field device
- $C_{cable}$, $L_{cable}$ = capacitance/inductance contributed by the interconnecting cable
- $C_a$, $L_a$ = maximum permitted external capacitance/inductance of the associated apparatus

**Example**

If a transmitter specifies $C_i = 5\ nF$ and the barrier specifies $C_a = 100\ nF$, and the field cable contributes $C_{cable} = 40\ nF$ over its run length, the check becomes:

$$5\ nF + 40\ nF = 45\ nF \leq 100\ nF \quad \checkmark$$

This confirms the cable-plus-device capacitance stays within the barrier's permitted external reactive load, an essential check because excessive stored energy in cable capacitance/inductance is itself an ignition-energy source under fault conditions.

### Implications for Fieldbus and Network Physical Layers

**Key Points**

Standard fieldbus physical layers were not originally designed with IS energy limits in mind, so specialized variants exist:

- **FISCO (Fieldbus Intrinsically Safe Concept)**: A simplified entity model for FOUNDATION Fieldbus H1 and PROFIBUS PA that defines standard trunk/segment parameters (max voltage, current, cable length, number of devices) allowing multiple IS field devices on a single bus segment without individually verifying entity parameters for every device combination.
- **FNICO (Fieldbus Non-Incendive Concept)**: Equivalent simplified model for Zone 2/Division 2 (non-incendive) applications, permitting higher power budgets than FISCO since the atmosphere is not continuously present.
- **4-20 mA HART loops**: Commonly deployed with IS barriers since the standard loop already operates at low voltage/current; entity parameters are still individually verified unless a FISCO-equivalent scheme applies.
- **Ethernet-APL (Advanced Physical Layer)**: A more recent 2-wire, 10 Mbit/s Ethernet physical layer standard (IEEE 802.3cg 10BASE-T1L) designed explicitly with an IS variant (Ethernet-APL Ex ia) to extend switched Ethernet into hazardous areas, replacing the bandwidth limitations of FISCO-based fieldbus segments. [Inference: represents an evolving area of the standard; consult current IEC/ISA specifications for the latest port-power-class and cable-length parameters, as these details continue to be refined by the standardization bodies.]

### FISCO Segment Design Constraints (Typical Reference Values)

**Key Points**

FISCO-compliant segment design imposes limits such as (illustrative values per common FISCO parameter sets; exact certified values depend on gas group and specific barrier/power-supply model):

- Maximum trunk cable length (Zone 0/1, gas group IIC): typically limited to several hundred meters, substantially shorter than non-IS FOUNDATION Fieldbus H1 segments (~1900 m), due to inductance/capacitance accumulation limits.
- Maximum number of IS field devices per segment: typically fewer than on a non-IS segment, since total load current must remain within the barrier's certified output.
- No additional lightning/surge protection device may be added without re-verifying entity parameters, since such devices themselves have capacitance/inductance.

[Unverified: precise numeric limits are certificate-specific; always reference the specific FISCO parameter table published for the gas group and equipment combination in the actual installation.]

### Illustration: IS Barrier Topology (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
\<style\>
.box { fill: #f0f0f0; stroke: #333; stroke-width: 1.5; }
.hazbox { fill: #fbe3e3; stroke: #c01c28; stroke-width: 2; }
.safebox { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 2; }
.lbl { font-family: monospace; font-size: 13px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
.wire { stroke: #333; stroke-width: 2; fill: none; }
\</style\>
<text x="20" y="25" class="title">Intrinsic Safety Barrier Topology (svg_diagram)</text>
<rect x="20" y="60" width="300" height="180" class="safebox" />
<text x="35" y="85" class="lbl" font-weight="bold">SAFE AREA</text>
<rect x="50" y="110" width="120" height="60" class="box" />
<text x="60" y="145" class="lbl">Control System</text>
<rect x="380" y="60" width="300" height="180" class="hazbox" />
<text x="395" y="85" class="lbl" font-weight="bold">HAZARDOUS AREA (Zone 0/1)</text>
<rect x="520" y="110" width="130" height="60" class="box" />
<text x="535" y="145" class="lbl">Field Transmitter</text>
<rect x="230" y="125" width="90" height="40" class="box" fill="#fdf3d0" stroke="#a87b00" />
<text x="240" y="150" class="lbl">IS Barrier</text>
<path d="M170,140 L230,140" class="wire" />
<path d="M320,140 L380,140" class="wire" stroke-dasharray="5,3" />
<path d="M380,145 L520,145" class="wire" />

<text x="330" y="120" class="lbl" font-size="11">certified boundary</text>

<line x1="350" y1="60" x2="350" y2="240" stroke="`#a87b00`" stroke-width="2" stroke-dasharray="6,4" />

<text x="30" y="270" class="lbl">Entity params: V_oc, I_sc, P_o (barrier) ≤ V_max, I_max, P_i (device)</text>

</svg>

### Documentation Requirements

**Key Points**

IS installations require rigorous system documentation, distinct from general electrical installation practice:

- **Control drawings / entity parameter tables**: Formal documents cross-referencing every certified device's entity parameters against the associated barrier's parameters for that specific loop.
- **Loop schedules**: Record cable type, length, capacitance-per-meter, and inductance-per-meter for every IS circuit, since these directly factor into the entity-concept inequalities.
- **Hazardous area classification drawings**: Facility-wide maps identifying zone/division boundaries that installation and maintenance personnel must reference before any field modification.
- **Certificate of conformity**: Each IS device and barrier carries a certification body mark (e.g., ATEX, IECEx, UL) referencing its specific approved entity parameters; substituting an uncertified or differently-rated component invalidates the loop's IS status.

### Common Design and Installation Pitfalls

- **Ignoring cable capacitance/inductance-per-length**: Long cable runs can silently push $C_i + C_{cable}$ past $C_a$ even when the device itself is well within limits.
- **Grounding a Zener barrier improperly**: An inadequate or missing safety ground defeats the shunt-to-ground fault path the barrier relies on.
- **Mixing IS and non-IS wiring in the same conduit/tray**: Common industry practice and many codes require physical separation (segregation) between IS and non-IS circuits to prevent fault-induced energy transfer.
- **Field modification without re-verifying entity parameters**: Replacing a field transmitter with a similar but not identically-certified model can silently violate the entity concept.
- **Assuming galvanic isolation removes all installation constraints**: Isolators still have entity parameters and cable-length/capacitance limits; only the grounding dependency is removed, not the energy-limiting verification requirement.

### Mermaid Diagram: IS System Verification Workflow

```mermaid
flowchart TD
    A[Select Field Device] --> B[Obtain Device Entity Parameters]
    B --> C[Select Certified IS Barrier]
    C --> D[Obtain Barrier Entity Parameters]
    D --> E[Determine Cable Length and Type]
    E --> F[Calculate Cable C and L Contribution]
    F --> G{Voc <= Vmax AND Isc <= Imax AND Po <= Pi?}
    G -->|No| C
    G -->|Yes| H{Ci + Ccable <= Ca AND Li + Lcable <= La?}
    H -->|No| E
    H -->|Yes| I[Document Loop in Control Drawing]
    I --> J[Install per Segregation Requirements]
    J --> K[System Certified for Hazardous Area Use]
```

**Related Topics**

- FISCO and FNICO Fieldbus Segment Design Rules
- Ethernet-APL Physical Layer for Process Automation
- HART Protocol over Intrinsically Safe 4-20 mA Loops
- Explosion-Proof (Ex d) Enclosure Design Principles
- Hazardous Area Classification and Zone/Division Mapping Procedures
- Galvanic Isolation Techniques in Industrial I/O
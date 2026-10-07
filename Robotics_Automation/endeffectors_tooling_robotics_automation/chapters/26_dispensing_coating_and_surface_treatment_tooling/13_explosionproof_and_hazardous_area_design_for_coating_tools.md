## Explosion-Proof and Hazardous Area Design for Coating Tools


### Overview

**Hazardous area design** is the discipline of preventing ignition of flammable gases, vapors, mists, and combustible dusts in places where coating processes release them. **Explosion-proof design** (in the broad sense) is the set of equipment protection techniques that either keep an ignition source from reaching a flammable atmosphere or contain and withstand an explosion if one occurs.

Coating tools are a classic hazardous-area application. Solvent-borne liquid coatings release flammable vapor and mist, powder coatings form combustible dust clouds, and the applicators add ignition sources: high-voltage electrostatic charging, robot motors and electronics, static accumulation on moving parts, and hot surfaces. A painting robot or applicator end-effector must therefore be engineered so that, under normal operation and defined fault conditions, it cannot ignite the atmosphere around it.

Two terms are often conflated. **Explosion-proof** in North American usage often refers specifically to enclosures that contain an internal explosion and prevent flame propagation (flameproof or Class I Division 1 enclosures). In international usage, "explosion protection" covers many techniques, and robots for painting commonly use **purge/pressurization** rather than flameproof enclosures.

**Key Points**

- An explosion requires fuel (vapor, mist, or dust) in a concentration within explosive limits, an oxidizer (air), and an ignition source with sufficient energy. Design removes or controls one or more of these.
- Areas are classified into zones (or divisions) by the likelihood and duration of a flammable atmosphere; equipment must be certified for the zone in which it is installed.
- Common protection concepts for coating robots are pressurization/purging (Ex p), intrinsic safety (Ex i), flameproof enclosure (Ex d), and increased safety (Ex e), applied in combination.
- Electrostatic applicators require energy-limited high-voltage supplies and strict grounding; stored energy and discharge energy must stay below minimum ignition energy.
- Ventilation and extraction are the primary means of keeping vapor and dust concentrations well below explosive limits.
- Requirements differ by region and standard; certification, marking, and local authority approval are mandatory and must follow the applicable standards for the installation.

### Fundamentals of Ignition and Explosion

#### Explosion Pentagon and Triangle

The classic **fire triangle** (fuel, oxidizer, ignition source) becomes the **explosion pentagon** for dust by adding **dispersion** (suspension in air) and **confinement** (which allows pressure to build).

```mermaid
flowchart TD
    F[Fuel: vapor, mist, or dust] --> E[Explosion]
    O[Oxidizer: air] --> E
    I[Ignition source: spark, arc, hot surface, static] --> E
    D[Dispersion in air: dust only] --> E
    C[Confinement: pressure build-up] --> E
    E --> M1[Mitigation: remove fuel by ventilation]
    E --> M2[Mitigation: exclude ignition sources]
    E --> M3[Mitigation: inert or purge oxidizer]
    E --> M4[Mitigation: vent, suppress, or contain]
```

#### Flammability Limits

A flammable vapor-air mixture ignites only between the **lower explosive limit (LEL)** and **upper explosive limit (UEL)**. Below the LEL the mixture is too lean; above the UEL it is too rich. Dust clouds have an analogous **minimum explosible concentration (MEC)**.

For a solvent evaporating into a booth with ventilation airflow $Q_v$, the steady-state vapor concentration (volume fraction) is approximately:

$$C = \frac{\dot{V}_{vap}}{Q_v + \dot{V}_{vap}} \approx \frac{\dot{V}_{vap}}{Q_v}$$

where $\dot{V}_{vap}$ is the volumetric rate at which solvent vapor enters the air. Ventilation is sized so that $C$ remains a small fraction of the LEL.

**Example**

A cell evaporates solvent producing vapor at 0.002 m³/s. A solvent LEL of 1.0 percent by volume ($0.01$) and a design target of 25 percent of LEL gives an allowed concentration of $0.0025$.

$$Q_v \ge \frac{\dot{V}_{vap}}{C_{target}} = \frac{0.002}{0.0025} = 0.8\ \text{m}^3/\text{s} = 2\,880\ \text{m}^3/\text{h}$$

[Inference] The 25 percent figure is a commonly cited design margin; the required margin, mixing-efficiency factors, and local-concentration allowances are set by applicable standards and the authority having jurisdiction. Real booths must also account for non-uniform mixing and pockets of higher concentration.

#### Minimum Ignition Energy

The **minimum ignition energy (MIE)** is the smallest discharge energy that ignites a given flammable mixture. Typical orders of magnitude: hydrocarbon vapors often fall below 1 mJ, while many dust clouds range from several to hundreds of millijoules, depending on particle size and material. [Inference] MIE depends on composition, concentration, particle size, and temperature, and must be taken from material data for the specific coating.

#### Electrostatic Discharge Energy

A conductive isolated body acts as a capacitor. Its stored energy is:

$$E_s = \tfrac{1}{2}\,C\,V^{2}$$

**Example**

A person or ungrounded part with capacitance 150 pF charged to 10 kV stores:

$$E_s = \tfrac{1}{2}\,(150\times10^{-12})\,(10\,000)^{2} = 7.5\times10^{-3}\ \text{J} = 7.5\ \text{mJ}$$

This exceeds the MIE of most solvent vapors and approaches or exceeds the MIE of many dusts, which is why grounding of all conductive items is required. Insulating surfaces can also release **brush discharges**, which are less energetic but can ignite sensitive vapors, and in rare cases of thick charged insulating layers or large insulating surfaces, **propagating brush discharges** or high-energy **cone discharges** in bulk powder.

#### Hot Surface Ignition

Equipment surfaces must stay below the **autoignition temperature** of the surrounding atmosphere by a margin. Equipment is assigned a **temperature class** (T1 to T6) giving the maximum surface temperature; the class must be lower in temperature than the autoignition temperature of the substances present. Dust layers add a derating requirement because insulating layers allow surface temperatures to rise.

### Area Classification

#### Zone System (IEC/ATEX) and Division System (North America)

| Atmosphere | Zone (IEC / ATEX) | Division (NEC / CEC) | Description |
| --- | --- | --- | --- |
| Gas or vapor, continuous or long periods | Zone 0 | Class I, Division 1 | Flammable atmosphere present continuously or frequently |
| Gas or vapor, likely in normal operation | Zone 1 | Class I, Division 1 | Likely to occur occasionally in normal operation |
| Gas or vapor, unlikely, short duration | Zone 2 | Class I, Division 2 | Not likely in normal operation; only briefly if it occurs |
| Dust, continuous or frequent | Zone 20 | Class II, Division 1 | Dust cloud present continuously or frequently |
| Dust, likely in normal operation | Zone 21 | Class II, Division 1 | Likely to occur occasionally |
| Dust, unlikely, short duration | Zone 22 | Class II, Division 2 | Not likely in normal operation |

[Inference] The mapping between zones and divisions is approximate; North American systems also use the newer Zone method in some jurisdictions (NEC Article 505 and 506). Classification methods and boundaries must be determined per the applicable code and a documented hazardous area classification study.

#### Gas Groups and Temperature Classes

Gases are grouped by ignition sensitivity and flame propagation behavior (for example, IIA, IIB, IIC in the IEC system, with IIC being the most sensitive, such as hydrogen and acetylene). Dusts are grouped by conductivity and type (IIIA combustible flyings, IIIB non-conductive dust, IIIC conductive dust).

| Temperature class | Maximum surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

#### Typical Classification of a Coating Cell

| Location | Typical classification concept |
| --- | --- |
| Inside spray booth, near applicator | Highest classification (for example Zone 1 or Zone 2 for vapor, or Zone 21/22 for powder, depending on ventilation and process) |
| Booth interior volume away from spray | Usually Zone 2 where ventilation controls vapor |
| Exhaust ducts and filters | Often more severe because of accumulation |
| Paint mix room and supply area | Classified according to storage and handling (often Zone 1 or Zone 2) |
| Cure oven | Special requirements: solvent vapor concentration in the oven must be controlled below a fraction of LEL |
| Control cabinets and drive electronics | Placed in an unclassified area where possible |

[Inference] Actual zones depend on the process, ventilation effectiveness, and applicable code; a formal classification study is required rather than reliance on a generic table.

### Equipment Protection Concepts

```mermaid
flowchart TD
    A[Equipment Protection Concepts] --> B[Exclude the atmosphere]
    A --> C[Contain the explosion]
    A --> D[Prevent ignition sources]
    B --> B1[Pressurization / purge Ex p]
    B --> B2[Encapsulation Ex m]
    B --> B3[Oil or powder immersion Ex o / Ex q]
    C --> C1[Flameproof enclosure Ex d]
    D --> D1[Intrinsic safety Ex i]
    D --> D2[Increased safety Ex e]
    D --> D3[Non-sparking Ex nA]
    D --> D4[Protection by enclosure for dust Ex t]
```

| Concept | Principle | Typical use in coating equipment |
| --- | --- | --- |
| Pressurization / purge (Ex p, Ex pxb, Ex pzc) | Enclosure is purged and held at positive pressure with clean air or inert gas, excluding the hazardous atmosphere | Painting robot arm interior, motors, control enclosures near the spray zone |
| Flameproof (Ex d; US explosion-proof) | Enclosure withstands internal explosion and cools escaping gases below ignition | Motors, junction boxes, switches in hazardous locations |
| Intrinsic safety (Ex i) | Limits electrical energy in circuits below that capable of igniting the atmosphere | Sensors, low-power instruments, valve position switches, signals in the booth |
| Increased safety (Ex e) | Extra measures prevent arcs, sparks, and hot surfaces in normal operation | Terminal boxes, certain motors and lights |
| Encapsulation (Ex m) | Potting compound isolates components from the atmosphere | Small electronics, solenoids |
| Non-sparking (Ex nA) | Design avoids sparks in normal operation | Zone 2 equipment |
| Dust enclosure protection (Ex t) | Dust-tight enclosure and surface temperature limitation | Dust zones, powder coating equipment |
| Static dissipative design | Controlled resistance prevents charge accumulation | Hoses, covers, housings, floors |

#### Pressurization and Purge in Detail

Purge/pressurization is the dominant concept for painting robots because motors, encoders, and cables inside the arm are not themselves explosion rated. Principal elements:

1. **Pre-purge:** before power is applied, the enclosure interior is flushed with a defined volume of clean air or inert gas (commonly several enclosure volumes) to remove any flammable atmosphere that has entered.
2. **Positive pressure:** a defined overpressure relative to the outside is maintained during operation; leakage outward prevents ingress.
3. **Monitoring:** pressure and/or flow sensors detect loss of protection.
4. **Interlock:** if pressure falls below a threshold, power to the protected equipment is removed (for Zone 1 type systems) or an alarm is raised (for Zone 2 types, depending on type).
5. **Leakage compensation:** a continuous small flow replaces leakage.

The minimum purge volume is commonly specified as a multiple of the enclosure and connected duct internal volume:

$$V_{purge} \ge k\,V_{enc}$$

where $V_{enc}$ is the internal free volume and $k$ is a factor (often around 5 in common standards, but dependent on the equipment type and standard). **Example**: for an arm interior of 40 L and $k = 5$, the purge volume is at least 200 L.

[Inference] The multiplication factor, minimum overpressure (commonly on the order of tens of pascals), and interlock behavior are fixed by the standard for the protection type (for example, IEC 60079-2) and by the manufacturer's certification; use certified values only.

Typical pressurization types distinguish between levels of protection corresponding to the zone. Systems rated for the more severe zone require automatic power disconnection on pressure loss, while lower levels may allow an alarm.

#### Intrinsic Safety Principles

An intrinsically safe circuit limits voltage, current, power, capacitance, and inductance so a spark or hot spot cannot ignite the atmosphere, even in fault. System design requires entity parameters to be matched between the field device and the associated apparatus (such as a barrier or isolator):

$$U_o \le U_i,\qquad I_o \le I_i,\qquad P_o \le P_i,\qquad C_i + C_{cable} \le C_o,\qquad L_i + L_{cable} \le L_o$$

where subscript $o$ denotes output limits of the associated apparatus and $i$ denotes input limits of the field device. Cable capacitance and inductance are included in the check.

### Electrostatic Hazards in Coating Tools

Electrostatic applicators (bells, guns, powder guns) generate high voltage deliberately, so ignition control is a design requirement.

| Hazard | Source | Control |
| --- | --- | --- |
| Spark from high-voltage electrode | Arc between electrode and grounded part at short standoff | Energy-limited power supply, minimum standoff, arc detection and rapid shutdown |
| Discharge from ungrounded conductors | Isolated parts, tools, containers, personnel | Bonding and grounding of all conductive items, conductive footwear, grounded fixtures |
| Charge on insulating materials | Plastics, paint buildup, hoses, covers | Use of dissipative materials, limits on insulating surface area, antistatic treatment |
| Charged liquid and powder flow | Friction of fluid or powder in hoses | Conductive or dissipative hoses, grounded fittings, flow velocity limits |
| Capacitive storage | Applicator and cable capacitance | Limit capacitance and voltage, controlled discharge |
| Waterborne coating conductivity | Conductive fluid connects to high voltage | Voltage block or isolation systems that prevent a conductive path to ground |

#### Energy-Limited High-Voltage Supply

High-voltage cascades in applicators limit **output current** (microampere range) and **stored energy**. For electrostatic spray systems, the discharge energy must be below the MIE of the atmosphere present under all credible conditions, with the inspection and shutdown logic acting when a fault arises. [Inference] Specific allowable energy limits, test methods, and arc detection thresholds are defined by the applicable standards (for example, IEC 60079-32-1 for static electricity guidance and standards for electrostatic spraying equipment) and by the equipment certification.

#### Grounding and Bonding

- All conductive parts in the hazardous area, including robot structure, fixtures, conveyors, containers, and piping, are bonded to a common ground system.
- A typical grounding criterion is a resistance to earth below a defined value, commonly less than about 1 megohm for dissipative paths and much lower for bonding of metallic parts. [Inference] Required values come from standards and site rules.
- Hanger and part contacts must be kept clean, since insulating paint buildup defeats grounding.
- Personnel wear conductive or dissipative footwear and avoid insulating gloves and clothing in zones where electrostatic discharge is a hazard.

### Design of Explosion-Protected Painting Robots

Painting robots for solvent-borne work are typically certified for installation in the booth hazardous zone. Their distinctive design features:

| Feature | Description |
| --- | --- |
| Sealed and purged arm | Arm links and wrist form a pressurized enclosure; motors and encoders inside are fed by clean purge air through a supply line |
| Remote drive and control | Controller and power electronics are located outside the hazardous area, with cables passing through certified barriers or purge-protected conduits |
| Intrinsically safe sensing | Position or safety signals into the hazardous area are energy-limited |
| Flameproof or purge-protected motors | Where motors are outside the purged volume, they use flameproof or equivalent protection |
| Smooth, cleanable surfaces | Reduce deposit accumulation and ease cleaning; protective covers for overspray |
| Static-dissipative covers | Antistatic jackets prevent charge accumulation |
| Integrated paint and air lines | Coating, solvent, and air lines are routed through the arm with controlled materials |
| Spray-compatible geometry | Compact wrist and low profile to reach inside bodies and cavities |
| Certification marking | Ex marking indicating zone, gas group, temperature class, and protection type |

#### Applicator Isolation from the Robot

The high-voltage applicator is isolated from the robot structure by insulating mounts, and the isolation distance and creepage paths are designed to prevent unintended discharge into the robot. The robot itself is grounded.

### Powder Coating and Dust Explosion Protection

Powder is a combustible dust, so booths, extraction, and reclaim systems need dust-specific design:

| Measure | Purpose |
| --- | --- |
| Airflow design | Keeps average dust concentration well below the minimum explosible concentration, often at a small fraction of it |
| Smooth, sloped surfaces | Limit dust accumulation inside booth and ducts |
| Grounded, conductive or dissipative components | Prevent static ignition |
| Explosion venting | Panels or doors that open at a set pressure to release combustion pressure to a safe location |
| Explosion suppression | Detectors trigger rapid injection of suppressant to extinguish a developing explosion |
| Explosion isolation | Valves or barriers prevent propagation between interconnected equipment (such as between a filter and a booth) |
| Spark and flame detection in ducts | Detects and extinguishes ignition sources before they reach filters |
| Housekeeping | Regular cleaning limits layer thickness and secondary explosions |
| Filters and reclaim in safe locations | Placed outside buildings or in protected enclosures where practical |

Key dust parameters measured by test include **minimum ignition energy (MIE)**, **minimum ignition temperature** for cloud and layer, **maximum explosion pressure** $P_{max}$, and the **dust deflagration index** $K_{st}$:

$$K_{st} = \left(\frac{dP}{dt}\right)_{max} V^{1/3}$$

where $V$ is the test vessel volume. $K_{st}$ is used to size explosion vents and suppression systems. [Inference] Powder-specific test data from the manufacturer or a testing laboratory should be used; generic values can be non-conservative.

### Solvent-Borne and Waterborne Liquid Coating Considerations

| Aspect | Solvent-borne | Waterborne |
| --- | --- | --- |
| Vapor flammability | Significant; classified areas required | Lower solvent content, but still contains some flammable components; classification is often still required |
| Electrostatic charging | External electrodes typical; fluid is a poor conductor | Conductive fluid requires direct-charge isolation (voltage block) or external charging |
| Residue hazards | Overspray and dried films can be flammable; spontaneous combustion of some residues (such as certain oil-based or catalyzed films) | Less flammable residue |
| Ventilation | Large airflows to stay below LEL | Moderate airflows, but humidity control matters |
| Cleaning solvents | Flammable solvents handled in classified areas | Solvents for cleaning remain a flammability concern |

**Spontaneous combustion of residues:** certain coating residues, rags, and filters (particularly those containing drying oils or certain catalyzed systems) can self-heat and ignite. Waste handling should use metal containers with lids, water immersion where appropriate, and prompt removal.

### Ventilation, Interlocks, and Monitoring

```mermaid
flowchart LR
    V[Booth Ventilation Airflow Sensor] --> SPLC[Safety PLC]
    G[Flammable Gas Detector] --> SPLC
    PR[Robot Purge Pressure Monitor] --> SPLC
    FD[Flame / Fire Detector] --> SPLC
    GR[Ground Continuity Monitor] --> SPLC
    DR[Doors and Access Interlocks] --> SPLC
    SPLC --> HV[Enable / Trip High Voltage]
    SPLC --> RB[Enable / Stop Robot]
    SPLC --> PM[Enable / Stop Coating Pumps]
    SPLC --> FS[Trigger Fire Suppression and Alarm]
    SPLC --> EX[Control Exhaust and Make-up Air]
```

Typical safety functions:

- **Ventilation interlock:** coating flow and high voltage are enabled only when airflow is above a minimum value and shut off on loss of airflow.
- **Gas detection:** flammable vapor detectors alarm at a fraction of LEL (for example, first alarm around 10 to 25 percent of LEL, with trip at a higher fraction) and trigger shutdown. [Inference] Alarm setpoints are set by site rules and standards.
- **Purge monitoring:** robot enclosure pressure and purge sequence must be confirmed before power-up; pressure loss triggers an action according to the protection type.
- **Ground monitoring:** continuous or periodic check of fixture and part grounding.
- **Flame and fire detection:** UV/IR flame detectors and heat detectors in booths and ducts; automatic suppression (water mist, dry chemical, or other approved systems).
- **Emergency stop and fire alarm:** immediate stop of high voltage, coating supply, and robot motion.
- **Door and access interlocks:** prevent entry while high voltage or hazardous operation is active.

Safety-related control functions should be designed and validated using a functional safety method, such as determining the required performance level or safety integrity level and verifying the architecture and diagnostic coverage. [Inference] The required level depends on risk assessment and the applicable machinery and process standards.

### Certification, Marking, and Standards Framework

| Framework | Typical scope |
| --- | --- |
| ATEX (European Union) | Directives for equipment in explosive atmospheres (equipment and worker safety) |
| IECEx (international) | Certification scheme for Ex equipment, services, and personnel competence |
| IEC 60079 series | International standards for Ex protection concepts, classification, and installation |
| NEC / CEC (North America) | Electrical codes with Class/Division and Zone methods, plus NFPA 33 (spray application with flammable or combustible materials) and NFPA 654 or NFPA 652 (combustible dust) |
| FM, UL standards | Approvals and testing for hazardous location equipment and spray equipment |
| EN 50050 series, EN 16985 | European standards for electrostatic spraying and spray booths |
| Local regulations | National and local authority requirements |

[Inference] Standard numbers, editions, and applicability change over time and by jurisdiction; designers should confirm the current edition and local requirements before relying on any listed document.

#### Marking Example

An Ex marking combines symbols for protection type, gas or dust group, temperature class, and equipment protection level. A typical IEC-style gas marking reads like:



```
Ex pxb IIB T4 Gb
```

meaning: Ex (explosion protected), pxb (pressurization, level), IIB (gas group), T4 (maximum surface temperature 135 °C), Gb (equipment protection level suited to Zone 1). [Inference] This is illustrative; actual markings follow the certificate for each product and must be read from the certification documents.

### Design Workflow

```mermaid
flowchart TD
    A[Identify coating materials: solvents, powders, flash point, LEL, MIE, Kst] --> B[Perform hazardous area classification]
    B --> C[Define zones and equipment requirements]
    C --> D[Select equipment protection concepts]
    D --> E[Design ventilation and extraction to hold concentration below limits]
    E --> F[Design grounding, bonding, and static control]
    F --> G[Design safety interlocks and monitoring]
    G --> H[Specify certified robots, applicators, and electrical equipment]
    H --> I[Document: explosion protection document, risk assessment]
    I --> J[Commission: verify airflow, purge, grounding, interlocks]
    J --> K[Operate: inspection, maintenance, housekeeping, management of change]
```

1. **Characterize materials.** Collect safety data: flash point, LEL/UEL, autoignition temperature, MIE, gas or dust group, and for powder the $P_{max}$ and $K_{st}$.
2. **Classify the area.** Perform and document the classification with sources of release, ventilation effectiveness, and extent of zones.
3. **Select protection concepts.** Match each item of equipment to its zone, gas or dust group, and temperature class.
4. **Engineer ventilation.** Size airflow for the maximum release rate, with margin, and verify distribution.
5. **Control static.** Bond and ground all conductors, specify dissipative materials, and limit insulating surfaces.
6. **Implement interlocks.** Link ventilation, purge, gas detection, fire detection, and grounding to shutdown of high voltage, coating supply, and robot power.
7. **Specify certified equipment.** Use equipment certified and marked for the zone; avoid unapproved modifications.
8. **Document.** Prepare an explosion protection or hazardous area document and risk assessment.
9. **Commission and verify.** Test airflow, purge sequences, grounding resistance, and every interlock before startup.
10. **Maintain and manage change.** Inspect, test, and control modifications, since changes to materials, ventilation, or equipment can alter the classification.

### Installation and Maintenance Requirements

| Item | Practice |
| --- | --- |
| Cabling and glands | Use certified glands and cable types for the protection concept; seal conduits where required |
| Segregation | Place non-rated electrical equipment (drives, controllers, power supplies) outside the classified area |
| Purge air supply | Clean, dry, oil-free air or inert gas, sourced from a safe location, with filtration and monitoring |
| Inspection | Periodic visual, close, and detailed inspections per the applicable inspection standard; log findings |
| Housekeeping | Prevent buildup of overspray, powder, and residues on equipment and surfaces |
| Spare parts | Use certified or approved replacement parts only |
| Repairs | Perform by competent personnel; repaired Ex equipment may require re-certification or verification |
| Calibration and testing | Test gas detectors, pressure switches, airflow sensors, flame detectors, and ground monitors on a schedule |
| Training | Personnel working in hazardous areas need training on hazards, permits, and procedures |
| Hot work and permits | Control welding, cutting, and other ignition-capable work with a permit system |
| Management of change | Review and approve modifications to coating materials, equipment, ventilation, and layout |

### Common Problems and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Robot will not power up (purge fault) | Insufficient purge air supply, leakage, blocked exhaust, pressure sensor fault | Check supply pressure and flow, inspect seals and fittings, test sensors, confirm purge timing |
| Robot trips during operation | Pressure loss, leak, sensor drift | Inspect seals and covers, check regulator, recalibrate pressure monitor |
| High voltage trips repeatedly | Arcing, standoff too small, contaminated insulators, poor ground | Increase standoff, clean insulation, check ground path, inspect electrode |
| Ground resistance out of limit | Paint buildup on hangers, loose connections | Clean or strip contacts, retighten bonds, test regularly |
| Gas alarm in booth | Insufficient ventilation, high release rate, clogged filters | Check airflow and filters, reduce release rate, investigate leaks |
| Airflow interlock nuisance trips | Dirty filters, sensor fouling, fan issues | Replace filters, clean or recalibrate sensor, service fan |
| Powder accumulation in ducts | Low velocity, poor design, inadequate cleaning | Verify duct velocity, redesign low spots, schedule cleaning |
| Static shocks to operators | Insulating clothing, poor flooring, ungrounded tools | Use conductive footwear, bond tools, check floor resistance |
| Flame or spark detector false alarms | Dust on lens, reflective surfaces, ambient light | Clean lens, reposition, adjust sensitivity per manufacturer |
| Water or solvent ingress into enclosure | Damaged seals, improper cleaning | Replace seals, follow approved cleaning methods, avoid directed high-pressure spray on enclosures |
| Hot surfaces above rating | Overload, blocked cooling, insulating layer of dust | Reduce load, clear obstructions, clean surfaces |
| Cable or gland damage | Wear, bending beyond rating | Replace with certified parts, reroute with strain relief |

### Safety Considerations

- **Competence:** only trained and authorized people should design, install, inspect, or repair equipment in classified areas.
- **No unapproved modification:** altering enclosures, adding holes, changing cables, or fitting uncertified accessories can void certification and compromise safety.
- **Energized work:** de-energize and verify before opening Ex equipment; many enclosures must not be opened while energized in a classified area unless a gas-free certificate or permit allows it.
- **Purge-protected equipment:** do not defeat or bypass purge interlocks; apply the full pre-purge before every start.
- **Fire fighting and rescue:** train staff on suppression systems and emergency response; know the hazards of the coating materials and extinguishing agents.
- **Dust layers:** do not use compressed air to clean settled combustible dust in a way that creates a cloud; use approved vacuum systems.
- **Verification:** requirements vary by region, equipment, and coating; consult the manufacturer, the applicable standards, and the authority having jurisdiction for the installation.

### Conclusion

Explosion-proof and hazardous area design for coating tools rests on a layered strategy: eliminate or dilute flammable atmospheres through ventilation, exclude ignition sources through certified protection concepts such as purged robot arms, intrinsic safety, and energy-limited high-voltage supplies, and control static through bonding, grounding, and dissipative materials. For dust, venting, suppression, isolation, and housekeeping add mitigation against consequences. Area classification links the process to equipment requirements, and safety interlocks tie ventilation, gas and fire detection, purge status, and grounding to shutdown of the coating tool. Because the standards, certification schemes, and local rules differ by region and change over time, every installation needs a documented risk assessment, certified equipment, verified commissioning, and ongoing inspection and change management.

**Related Topics**

- Purge and pressurization systems for painting robots
- Intrinsically safe circuit design and barrier selection
- Electrostatic discharge physics and static control in spray cells
- Combustible dust testing (MIE, Kst, Pmax) and explosion venting design
- Hazardous area classification studies and documentation
- Functional safety (SIL/PL) for coating cell interlocks
- Booth ventilation design and LEL control
- Waterborne coating voltage block and isolation systems
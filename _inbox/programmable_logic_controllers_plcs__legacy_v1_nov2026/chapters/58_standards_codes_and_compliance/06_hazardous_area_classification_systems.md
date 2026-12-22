## Hazardous Area Classification Systems


Hazardous area classification is the engineering discipline of identifying where flammable gases, vapors, mists, combustible dusts, or ignitable fibers may be present in quantities that could cause a fire or explosion. It also determines how likely and how long those atmospheres are to persist. The results drive equipment selection, wiring methods, enclosure choices, inspection regimes, and the architecture of PLC and I/O systems in oil and gas, chemicals, pharmaceuticals, grain handling, wastewater, paint finishing, battery manufacturing, and similar facilities.

Two families of systems exist worldwide: the **Class/Division** system (traditional North American practice) and the **Zone** system (IEC, ATEX, and increasingly North American practice). Both feed into equipment certification schemes that define which electrical and automation hardware may be installed in each classified location.

**Key Points**

- Area classification describes the **environment** (probability and duration of an explosive atmosphere). Equipment protection describes the **device** (how it avoids becoming an ignition source). The two must be matched.
- The explosion pentagon consists of fuel, oxidizer, ignition source, correct concentration (between LFL and UFL), and mixing/confinement. Classification removes or controls the ignition source side by restricting equipment in the places where the fuel side may be present.
- Zone 0/1/2 (gas) and Zone 20/21/22 (dust) classify by **frequency and duration**. Class I/II/III with Division 1/2 classifies by **material type and normal vs. abnormal conditions**.
- Equipment must be matched on four attributes: **area type** (zone or division), **gas or dust group**, **temperature class or maximum surface temperature**, and **ambient temperature range** (plus ingress protection for dust).
- A PLC CPU is usually placed in a **safe (unclassified) area**. Field devices in classified areas are connected through **intrinsically safe** barriers or isolators, or through remote I/O certified for Zone 2/Division 2 (or purged/flameproof enclosures for higher-risk locations).
- Classification must be documented, reviewed on every process or layout change, and carried out by competent persons using the codes adopted by the local authority having jurisdiction (AHJ).

**Important Note:** Codes, editions, and national deviations change. Zone extents, table values, and the adopted edition of NFPA 70 (NEC), IEC 60079, EN 60079, and related standards vary by jurisdiction and over time. Verify the current edition and local requirements for any real installation. Classification decisions are safety-critical and must be made and approved by qualified personnel.

---

### Explosion Fundamentals

#### Explosive Atmosphere Definition

An explosive atmosphere is a mixture with air, under atmospheric conditions, of flammable substances in the form of gases, vapors, mists, or dusts in which, after ignition, combustion spreads to the entire unburned mixture.

| Parameter | Meaning | Relevance to classification |
| --- | --- | --- |
| LFL / LEL | Lower flammable (explosive) limit, the minimum concentration in air that can propagate flame | Basis for gas detector alarm setpoints and ventilation dilution calculations |
| UFL / UEL | Upper flammable limit, above which the mixture is too rich | Defines the flammable range together with LFL |
| Flash point | Lowest liquid temperature at which sufficient vapor forms to ignite | Liquids with flash point well above process and ambient temperature may not form explosive atmospheres (unless misted or heated) |
| Autoignition temperature (AIT) | Lowest temperature at which a substance ignites without an external spark or flame | Determines the **temperature class** (T-class) |
| Minimum ignition energy (MIE) | Lowest spark energy that ignites the most easily ignited mixture | Determines the **gas group** (IIA/IIB/IIC) and dust sensitivity |
| MESG | Maximum experimental safe gap, the largest gap in a standard test chamber that stops flame propagation | Gas grouping for flameproof (Ex d) equipment |
| MIC ratio | Minimum igniting current ratio relative to methane | Gas grouping for intrinsic safety |
| Vapor density | Density relative to air | Dense gases accumulate at low points (pits, trenches), which extends zones downward |
| Kst, Pmax | Dust explosion severity parameters | Dust hazard evaluation and explosion protection |
| Minimum cloud ignition temperature / layer ignition temperature | Dust ignition thresholds | Maximum equipment surface temperature for dust areas |

#### Mixture Concentration Conversion

Gas concentration in volume percent can be converted to mass per volume (used in ventilation calculations) at approximately 293 K and atmospheric pressure:

$$LFL_m = \frac{LFL_v}{100}\cdot\frac{M}{24.04}$$

where $LFL_m$ is in $kg/m^3$, $LFL_v$ is in vol%, and $M$ is the molar mass in g/mol. For methane, with $LFL_v = 5$ and $M = 16.04$, this gives $LFL_m \approx 0.033\ kg/m^3$.

---

### Substance Characteristics: Groups and Temperature Classes

#### Gas and Vapor Groups

| IEC/ATEX group | Typical MESG | Typical MIC ratio | Representative gases | NEC Class I group (approx.) |
| --- | --- | --- | --- | --- |
| I | n/a | n/a | Methane (firedamp in underground mines) | n/a (mining) |
| IIA | > 0.9 mm | > 0.8 | Propane, methane (surface industry), acetone, ammonia, butane | D |
| IIB | 0.5 to 0.9 mm | 0.45 to 0.8 | Ethylene, diethyl ether | C |
| IIC | < 0.5 mm | < 0.45 | Hydrogen, acetylene, carbon disulfide | A (acetylene), B (hydrogen) |

Equipment certified for a more demanding group may be used with less demanding groups: IIC covers IIB and IIA, and IIB covers IIA. The converse is not allowed. The NEC group letters and IEC subdivisions correspond approximately but not exactly, and individual substances may be assigned differently by different standards.

#### Temperature Classes

Equipment is marked with a T-class that expresses the **maximum surface temperature** it can reach under rated conditions (including fault conditions defined by its protection type). This temperature must be **below** the autoignition temperature of the gas present.

| T-class | Max surface temperature | Gas AIT range | Example gases (typical AIT) |
| --- | --- | --- | --- |
| T1 | 450 °C | > 450 °C | Hydrogen (about 560 °C), methane (about 537 °C), propane (about 470 °C) |
| T2 | 300 °C | > 300 to 450 °C | Ethylene (about 425 °C), butane (about 365 °C), acetylene (about 305 °C) |
| T3 | 200 °C | > 200 to 300 °C | n-Hexane (about 225 °C), many gasolines |
| T4 | 135 °C | > 135 to 200 °C | Acetaldehyde (about 175 °C), diethyl ether (about 160 °C) |
| T5 | 100 °C | > 100 to 135 °C | Few common gases |
| T6 | 85 °C | > 85 to 100 °C | Carbon disulfide (about 90 °C) |

Values are typical and source-dependent. Use the safety data sheet and the classification standard for the actual substance. The NEC uses the same classes with additional sub-divisions (for example T2A, T2B, T3A) that provide finer temperature steps.

#### Dust and Fiber Groups

| System | Group | Materials |
| --- | --- | --- |
| NEC Class II | E | Combustible metal dusts (aluminum, magnesium) |
| NEC Class II | F | Carbonaceous dusts (coal, carbon black, charcoal) |
| NEC Class II | G | Other combustible dusts (grain, flour, starch, wood, plastics) |
| NEC Class III | none | Easily ignitable fibers and flyings (textiles, wood fines) |
| IEC Group III | IIIA | Combustible flyings |
| IEC Group III | IIIB | Non-conductive dust |
| IEC Group III | IIIC | Conductive dust (resistivity at or below 1000 Ω·m) |

---

### Classification Philosophies

#### Class/Division System

Used historically in the United States and Canada (NEC Articles 500 to 503, and the Canadian Electrical Code Annex J). Locations are classified by:

1. **Class**: the type of hazardous material.
   - Class I: flammable gases, vapors, or liquids
   - Class II: combustible dusts
   - Class III: ignitable fibers or flyings
2. **Division**: the likelihood of the hazard being present.
   - **Division 1**: ignitable concentrations exist under normal operating conditions, or frequently because of maintenance, repair, or leakage. Division 1 also covers locations where equipment breakdown could release ignitable concentrations and simultaneously cause electrical equipment failure that becomes an ignition source.
   - **Division 2**: hazardous materials are normally confined within closed containers or closed systems and escape only through accidental rupture or abnormal operation. Division 2 also covers locations where ignitable concentrations are normally prevented by positive mechanical ventilation and become hazardous only if the ventilation fails. It further covers locations adjacent to Division 1 areas where ignitable concentrations might occasionally be communicated.
3. **Group**: the specific material group (A to D for gases, E to G for dusts).
4. **Temperature code**: T1 to T6 (with subdivisions).

#### Zone System

Used in IEC, ATEX, and (as an alternative or primary approach) NEC Articles 505 and 506 and the Canadian Electrical Code Section 18.

| Zone | Atmosphere | Informative frequency guide |
| --- | --- | --- |
| 0 | Explosive gas atmosphere present continuously, for long periods, or frequently | Often cited as more than 1000 h/year |
| 1 | Likely to occur occasionally in normal operation | Often cited as 10 to 1000 h/year |
| 2 | Not likely in normal operation, and if it occurs persists for a short time only | Often cited as less than 10 h/year |
| 20 | Combustible dust cloud present continuously, for long periods, or frequently | Dust equivalent of Zone 0 |
| 21 | Dust cloud likely to occur occasionally in normal operation | Dust equivalent of Zone 1 |
| 22 | Dust cloud not likely in normal operation, short duration if it occurs | Dust equivalent of Zone 2 |

The hour ranges are **informative guidance derived from earlier standard editions, not normative limits**. Modern classification relies on the release-grade and ventilation methodology described later.

#### Comparison and Approximate Mapping

| Aspect | Class/Division | Zone |
| --- | --- | --- |
| Primary US/Canada reference | NEC 500 to 503, CEC Annex J | NEC 505/506, CEC Section 18, API RP 505 |
| Gradations of likelihood | 2 (Division 1, 2) | 3 for gas (0, 1, 2), 3 for dust (20, 21, 22) |
| Gas grouping | A, B, C, D | IIA, IIB, IIC |
| Equipment philosophy | Explosionproof, IS, nonincendive, purged | Wide set of protection types (d, e, i, p, m, n/ec, o, q, t, op, s) with EPL |
| Typical mapping | Class I Div 1 ≈ Zone 0 and 1; Class I Div 2 ≈ Zone 2 | Zone 0 and 1 ≈ Div 1; Zone 2 ≈ Div 2 |
| Dust mapping | Class II Div 1 ≈ Zone 20 and 21; Class II Div 2 ≈ Zone 22 | Class III has no direct zone counterpart |

The mapping is approximate. A Division 2 location can be broader or narrower than a Zone 2 location for the same process, and equipment accepted in one system is not automatically accepted in the other. Many jurisdictions permit zone-certified equipment in division locations, and the reverse, subject to explicit conditions. [Inference: details vary by NEC edition and local amendments, so confirm with the AHJ.]

---

### Regulatory and Standards Landscape

| Region / body | Legal or regulatory driver | Classification standards | Equipment certification |
| --- | --- | --- | --- |
| United States | OSHA 29 CFR 1910.307, NFPA 70 (NEC) Articles 500 to 516 | NFPA 497 (gases, vapors), NFPA 499 (dusts), API RP 500 (Division), API RP 505 (Zone), NFPA 652 and commodity-specific dust standards | NRTL listing (UL, FM Approvals, CSA, Intertek); UL 60079 series, UL 121201 (nonincendive), UL 913 (IS, Division), FM 3600 series |
| Canada | Canadian Electrical Code Part I, Section 18 | CEC Section 18 and Annex J | CSA C22.2 No. 60079 series, CSA C22.2 No. 213 |
| European Union | ATEX Directives 2014/34/EU (equipment) and 1999/92/EC (workplace safety) | EN 60079-10-1 (gas), EN 60079-10-2 (dust), EN 60079-14 (installation) | EU Type Examination by a notified body; CE and Ex marking |
| United Kingdom | DSEAR 2002; Equipment and Protective Systems for Use in Potentially Explosive Atmospheres Regulations 2016 | BS EN 60079-10-1/-10-2, -14 | UKCA marking and approved bodies |
| International | IECEx System | IEC 60079-10-1, -10-2, -14, -17, -19 | IECEx certificates of conformity (equipment, service facilities, personnel competence) |
| Others | National laws | AS/NZS 60079 series (Australia, New Zealand), GB 3836 series (China), TR CU 012/2011 (Eurasian Economic Union), ABNT NBR IEC 60079 (Brazil) | National or regional certification schemes |

#### The IEC 60079 Series (Selected Parts)

| Part | Topic |
| --- | --- |
| 60079-0 | General requirements for equipment |
| 60079-1 | Flameproof enclosures "d" |
| 60079-2 | Pressurized enclosures "p" |
| 60079-5, -6 | Powder filling "q", oil immersion "o" |
| 60079-7 | Increased safety "e" (includes the "ec" level for Zone 2 in recent editions) |
| 60079-10-1 | Classification of areas, explosive gas atmospheres |
| 60079-10-2 | Classification of areas, combustible dust atmospheres |
| 60079-11 | Intrinsic safety "i" |
| 60079-13 | Pressurized rooms "p" and "v" |
| 60079-14 | Electrical installations design, selection, and erection |
| 60079-15 | Type of protection "n" (legacy; content partially consolidated into other parts in recent editions) |
| 60079-17 | Inspection and maintenance |
| 60079-18 | Encapsulation "m" |
| 60079-19 | Equipment repair, overhaul, and reclamation |
| 60079-20-1 | Material characteristics for gas and vapor classification |
| 60079-25 | Intrinsically safe electrical systems (status and content may vary by edition) |
| 60079-26 | Equipment with EPL Ga |
| 60079-29 | Gas detectors |
| 60079-31 | Dust protection by enclosure "t" |
| 60079-47 | 2-wire intrinsically safe Ethernet (2-WISE), used by Ethernet-APL |

The ATEX workplace directive requires employers to classify hazardous areas, mark entrances with the EX warning sign, and produce an **Explosion Protection Document (EPD)**.

---

### Classification Methodology

#### Workflow

```mermaid
flowchart TD
    A["Identify flammable substances and properties"] --> B["Identify sources of release"]
    B --> C["Grade each release: continuous, primary, secondary"]
    C --> D["Estimate release rate and characteristics"]
    D --> E["Assess ventilation: degree of dilution and availability"]
    E --> F["Assign zone type for each source"]
    F --> G["Determine zone extent"]
    G --> H["Document: drawings, schedules, data sheets"]
    H --> I["Select equipment: EPL, group, T-class, ambient"]
    I --> J["Install, inspect, maintain"]
    J --> K{"Process, layout or substance change?"}
    K -- "Yes" --> A
    K -- "No" --> J
```

#### Step 1: Identify Substances and Properties

List every flammable material handled, including intermediates, utilities (fuel gas, hydrogen for cooling), cleaning solvents, battery off-gas, and dusts. Collect flash point, LFL/UFL, AIT, gas group, vapor density, boiling point, and operating temperature and pressure.

#### Step 2: Identify Sources of Release and Grade Them

A **source of release** is a point from which flammable gas, vapor, mist, or liquid may be released into the atmosphere. Typical sources include vents, relief valves, seals, flanges, sample points, open liquid surfaces, drains, and equipment openings.

| Grade of release | Definition (IEC 60079-10-1 concept) | Examples |
| --- | --- | --- |
| Continuous | Continuous release, or release expected for long periods or frequently for short periods | Vapor space above a liquid in a fixed-roof tank, open surface of flammable liquid |
| Primary | Release expected periodically or occasionally during normal operation | Pump or compressor seals designed to weep, sample points, loading arm connections, drains |
| Secondary | Release not expected in normal operation, and if it occurs only infrequently and for short periods | Flange gaskets, valve stem packing, relief valves in good condition |

"Normal operation" means the situation when equipment is operating within its design parameters. Minor releases such as seal weepage are part of normal operation. Failures that require repair or shutdown are not.

#### Step 3: Estimate Release Rate

For a gas release through a small opening, a standard approach uses the choked (sonic) flow equation when the upstream pressure is sufficiently above ambient:

$$\frac{dG}{dt} = C_d\, S\, p \sqrt{\gamma\,\frac{M}{Z R T}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{\gamma-1}}}$$

where $dG/dt$ is the mass release rate in kg/s, $C_d$ is the discharge coefficient, $S$ is the opening area in $m^2$, $p$ is the absolute upstream pressure in Pa, $\gamma$ is the heat capacity ratio, $M$ is the molar mass in kg/mol, $Z$ is the compressibility factor, $R$ is 8.314 J/(mol·K), and $T$ is the absolute temperature in K. Subsonic flow, liquid releases, evaporation from pools, aerosols, and dense gas behavior each use different equations in the standard. Hole sizes for different source types are guided by standard annexes and engineering judgment.

#### Step 4: Evaluate Ventilation

| Ventilation attribute | Categories |
| --- | --- |
| Type | Natural (wind, thermal buoyancy), general artificial (fans), local extraction |
| Degree (dilution) | High, medium, low |
| Availability | Good (virtually continuous), fair (expected in normal operation, short infrequent interruptions allowed), poor (does not meet fair, but long interruptions not expected) |

The minimum fresh-air flow rate needed to dilute a release below a fraction of the LFL is:

$$\left(\frac{dV}{dt}\right)_{min} = \frac{(dG/dt)_{max}}{k\cdot LFL_m}\cdot\frac{T}{293}$$

where $k$ is a safety factor (commonly 0.25 for continuous and primary releases, and 0.5 for secondary releases) and $T$ is the ambient temperature in K.

The **hypothetical volume** of potentially explosive atmosphere is:

$$V_k = \frac{(dV/dt)_{min}}{C} \qquad V_z = f \cdot V_k$$

where $C$ is the number of fresh-air changes per unit time (for example in $s^{-1}$) and $f$ is an efficiency factor (1 for ideal mixing, higher up to about 5 for obstructed or poorly mixed spaces). Comparing $V_z$ with the size of the space (or the cloud volume outdoors) indicates the dilution degree.

The persistence time after the release stops can be estimated as:

$$t = -\frac{f}{C}\ln\left(\frac{k\cdot LFL_v}{X_0}\right)$$

where $LFL_v$ and $X_0$ (initial concentration) are volume fractions. A long persistence time can justify a more severe zone.

#### Step 5: Assign Zone Type

The baseline relationship between release grade and zone is:

| Grade of release | Baseline zone (with adequate ventilation) | Effect of better or worse ventilation |
| --- | --- | --- |
| Continuous | Zone 0 | High dilution with good availability can reduce the extent to negligible ("Zone 0 NE"); low dilution or poor availability enlarges the zone and can add a surrounding Zone 1 or 2 |
| Primary | Zone 1 | High dilution with good availability can reduce the extent to negligible; poor ventilation may add a surrounding Zone 2 |
| Secondary | Zone 2 | High dilution with good availability may reduce the extent to negligible (effectively non-hazardous); low dilution or poor availability can enlarge or escalate the zone |

The exact matrix of release grade versus dilution degree versus availability is in the normative annex of IEC 60079-10-1 and varies by edition. Always use the current edition.

#### Step 6: Determine Zone Extent

Zone extent depends on release rate, release velocity, gas density, obstacles, and ventilation. Practical approaches include:

- Charts and tables in IEC 60079-10-1 (distance versus release rate)
- Model-based methods (dispersion modeling, CFD)
- Prescriptive distances in codes (for example NFPA 497, API RP 500, API RP 505) and industry-specific standards (fuel dispensing, paint spraying, battery rooms)
- Hypothetical volume calculations for enclosed spaces

Dense gases extend zones horizontally and into pits, trenches, and low points. Buoyant gases such as hydrogen and methane rise and may collect under roofs, in ceiling voids, and in high points of enclosures.

#### Step 7: Document

Typical deliverables include:

- **Hazardous area classification drawings** (plan and elevation views) showing zones or divisions, groups, and T-class
- **Area classification schedule** (source of release data sheets, grades, ventilation, rationale)
- **Equipment schedule (Ex register)** listing every Ex device, its certification, marking, location, and inspection history
- **Explosion Protection Document** (EU/UK practice) or equivalent
- **Loop diagrams and control drawings** for intrinsically safe and nonincendive circuits

---

### Dust and Fiber Classification

Dust classification (IEC 60079-10-2, NFPA 499) considers both **clouds** and **layers**, since layers can ignite by hot surfaces, smolder, and become airborne during upsets.

| Factor | Consideration |
| --- | --- |
| Sources of release | Open handling, bag dumping, conveying leaks, filter and cyclone discharges, venting |
| Housekeeping | Good, fair, or poor cleaning regimes change how likely layers are to build up and be disturbed |
| Dust properties | Particle size, moisture, MIE, cloud and layer ignition temperatures, electrical resistivity |
| Zone result | 20 (inside process equipment with continuous cloud), 21 (near frequent releases), 22 (infrequent or short releases, or layers that could be raised) |

The maximum permissible equipment surface temperature for dust must satisfy both of these conditions (consult the current standard for layer-thickness corrections):

$$T_{max} \le \tfrac{2}{3}\,T_{cloud} \qquad T_{max} \le T_{5mm} - 75\ K$$

where $T_{cloud}$ is the minimum ignition temperature of a dust cloud (in °C) and $T_{5mm}$ is the minimum ignition temperature of a 5 mm dust layer.

Dust-rated enclosures also require appropriate ingress protection (typically IP6X) to prevent dust ingress and dust accumulation on hot surfaces.

---

### Equipment Protection Concepts

#### Equipment Protection Levels (EPL) and ATEX Categories

| Zone | EPL | ATEX category | Typical protection concepts |
| --- | --- | --- | --- |
| 0 | Ga | 1G | ia, ma, da, certain op and s types |
| 1 | Gb (or Ga) | 2G | d/db, e/eb, ib, px/py, mb, o, q |
| 2 | Gc (or Gb, Ga) | 3G | ec, nA, nC, nR, ic, pz, mc |
| 20 | Da | 1D | ia, ma, ta |
| 21 | Db (or Da) | 2D | ib, mb, tb, pb |
| 22 | Dc (or Db, Da) | 3D | ic, mc, tc, pc |
| Mining | Ma, Mb | M1, M2 | Group I equipment |

#### Types of Protection

| Symbol | Name | Principle | Automation examples |
| --- | --- | --- | --- |
| Ex d | Flameproof enclosure | An internal explosion is contained, and escaping flame is cooled by joints so that the external atmosphere is not ignited | Cast enclosures for PLC panels, motor starters, junction boxes |
| Ex e | Increased safety | Eliminates arcs, sparks, and excessive temperatures through construction | Terminal boxes, motor terminal compartments, luminaires |
| Ex i | Intrinsic safety | Limits electrical and thermal energy below ignition levels (even under faults) | Transmitters, switches, barriers, isolators, IS I/O modules |
| Ex p | Pressurization (px, py, pz) | Protective gas (air or inert) at overpressure keeps the atmosphere out | Purged control panels, analyzer shelters |
| Ex m | Encapsulation | Ignition sources are embedded in compound | Solenoid coils, sensors, small electronics |
| Ex o | Oil immersion | Parts immersed in oil | Transformers, switchgear |
| Ex q | Powder filling | Parts surrounded by sand or quartz | Capacitors, small electronic components |
| Ex nA/nC/nR (legacy), ec | Non-sparking, enclosed break, restricted breathing | Zone 2 construction for equipment that does not produce ignition sources in normal operation | Remote I/O modules, power supplies, lighting |
| Ex t | Dust protection by enclosure | Dust-tight enclosure with surface temperature limits | Dust-area panels, junction boxes |
| Ex op | Optical radiation | Limits optical power or isolates radiation | Fiber optics, laser or LED sensors |
| Ex s | Special protection | Alternative demonstrated measures | Certain custom equipment |

NEC Division-based protection methods include:

- **Explosionproof** (Division 1, conceptually similar to Ex d)
- **Intrinsically safe** (Division 1 and 2)
- **Nonincendive** (Division 2; equipment and field wiring that cannot ignite in normal operation)
- **Purged and pressurized** (Type X, Y, Z, defined by NFPA 496)
- **Hermetically sealed** (contacts sealed against gas)
- **Dust-ignitionproof** and **dusttight** (Class II and III)

#### Decoding Markings

IECEx/ATEX example:

`CE 0344 Ex II 2 G Ex ib IIC T4 Gb`

| Element | Meaning |
| --- | --- |
| CE 0344 | CE marking with notified body number (example) |
| Ex (hexagon) | Specific explosion protection marking |
| II | Equipment group (surface industry) |
| 2 G | Category 2, for gas atmospheres (Zone 1) |
| Ex ib | Intrinsic safety, level "ib" |
| IIC | Gas group (hydrogen and acetylene) |
| T4 | Maximum surface temperature 135 °C |
| Gb | Equipment protection level for Zone 1 |

North American examples:

- `Class I, Div 2, Groups A, B, C, D, T4`
- `Class I, Zone 2, AEx ec IIC T4 Gc`

The "AEx" prefix indicates US zone certification, and "Ex" is used in Canada. A suffix **"X"** on a certificate number means **special conditions for safe use** apply. A **"U"** marks an Ex **component** that is not complete equipment and requires further assessment.

---

### PLC and Control System Implications

#### Design Strategies

| Strategy | Description | Typical use |
| --- | --- | --- |
| Keep the PLC out of the classified area | Place the CPU, power supplies, and standard I/O in an unclassified control room; connect hazardous-area field devices via IS barriers or isolators | Most economical and common approach |
| Remote I/O in Zone 2/Division 2 | Use I/O racks certified Ex ec (or Ex nA) or Class I Div 2 in the classified area, with field wiring and communications links certified accordingly | Process units where long field cabling is costly |
| IS I/O modules | I/O cards with intrinsically safe field circuits (Ex ia/ib outputs to Zone 0/1) mounted in a safe area or Zone 2 | Direct connection of IS transmitters and solenoids |
| Purged/pressurized enclosure | Standard PLC hardware inside an Ex p enclosure with certified purge control | Zone 1 or Division 1/2 panels where certified Ex hardware is unavailable |
| Flameproof enclosure | PLC in an Ex d (or XP) housing | Harsh or small installations where the PLC itself must be in the area |
| Wireless/mobile devices | Ex-certified tablets, handhelds, and gateways | Field operator interfaces and maintenance |

Many PLC and remote I/O product families carry Zone 2 or Class I Division 2 approvals (with specific group, T-class, and ambient limits), and some provide Zone 1 intrinsically safe I/O. Always rely on the actual certificate and control drawing for the specific module, not on a product family claim.

```mermaid
flowchart TD
    A["Device or panel location"] --> B{"Classified area?"}
    B -- "No" --> C["General-purpose equipment, standard PLC"]
    B -- "Yes" --> D{"Zone or Division?"}
    D -- "Zone 0 or Div 1 vapor space" --> E["Ex ia field device with barrier or isolator in safe area"]
    D -- "Zone 1 or Div 1" --> F["Ex d, Ex ib, Ex p, XP or purged enclosure, or relocate PLC to safe area"]
    D -- "Zone 2 or Div 2" --> G["Ex ec, Ex nA or NI rated remote I/O, or purged enclosure"]
    E --> H["Check gas group, T-class, special conditions of the certificate"]
    F --> H
    G --> H
    H --> I["Verify entity parameters, IP rating, ambient range, cable and sealing"]
```

#### Intrinsic Safety Entity Concept

Intrinsic safety (Ex i) limits energy so that no spark or thermal effect can ignite the atmosphere. In the **entity concept**, the safety barrier or isolator (associated apparatus) and the field device (intrinsically safe apparatus) are matched by certified parameters. The subscript "o" refers to the output limits of the associated apparatus, and "i" refers to the input limits of the field device. The connection is acceptable only if:

$$U_o \le U_i \qquad I_o \le I_i \qquad P_o \le P_i$$



$$C_o \ge C_i + C_{cable} \qquad L_o \ge L_i + L_{cable}$$

For a linear (resistive-limited) source, the maximum output power is approximately:

$$P_o = \frac{U_o I_o}{4}$$

**Example**

A 28 V, 300 Ω Zener barrier feeds a 4 to 20 mA transmitter in a Zone 1 gas group IIC area.

| Parameter | Barrier (output) | Transmitter (input) | Check |
| --- | --- | --- | --- |
| Voltage | $U_o$ = 28 V | $U_i$ = 30 V | 28 ≤ 30, pass |
| Current | $I_o = 28/300 \approx 93$ mA | $I_i$ = 100 mA | 93 ≤ 100, pass |
| Power | $P_o = (28 \times 0.093)/4 \approx 0.65$ W | $P_i$ = 0.75 W | 0.65 ≤ 0.75, pass |
| Capacitance | $C_o$ = 83 nF (IIC) | $C_i$ = 10 nF, cable 200 m × 0.2 nF/m = 40 nF | 50 nF ≤ 83 nF, pass |
| Inductance | $L_o$ = 3.5 mH (IIC) | $L_i$ = 0.1 mH, cable 200 m × 1 µH/m = 0.2 mH | 0.3 mH ≤ 3.5 mH, pass |

**Output**

The loop satisfies the entity parameters. The values are illustrative; real designs must use the values printed on the actual certificates, control drawings, and cable data sheets. IS circuits also require attention to segregation of IS wiring (blue cable or labeling by convention), earthing of Zener barriers (dedicated, low-impedance earth), and separation distances from non-IS circuits.

The related **FISCO/FNICO** models apply to IS fieldbus segments (PROFIBUS PA, FOUNDATION Fieldbus H1), and **2-WISE** (IEC TS 60079-47) supports intrinsically safe Ethernet-APL for Zone 0/1 and Division 1/2 field devices. [Version-dependent: availability of products and the exact standard status vary by edition and vendor.]

#### Nonincendive Field Wiring and Division 2 Practice

In Division 2, nonincendive circuits are limited so that normal operation (including opening, closing, or shorting field wiring) cannot ignite the atmosphere. Parameters (Vmax, Imax, Ci, Li, Ca, La) are provided by the equipment's control drawing and evaluated similarly to entity parameters. Division 2 locations require:

- Equipment that does not produce arcs, sparks, or hot surfaces in normal operation, or equipment in an appropriate enclosure
- Wiring methods defined by the NEC (for example threaded rigid metal conduit, Type MI cable, or certain Type TC-ER cables in permitted situations)
- Conduit seals at defined boundaries and at enclosures containing arcing devices

Relay outputs, contactors, and push buttons in PLC panels are the typical arcing parts. Options are hermetically sealed relays, solid-state outputs, or placing the arcing equipment in an explosionproof or purged enclosure.

#### Cable Entries and Sealing

| Method | Purpose |
| --- | --- |
| Ex d cable gland or barrier gland | Maintains flameproof integrity of Ex d enclosures at cable entries |
| Ex e cable gland | Maintains IP rating and cable retention for increased safety enclosures |
| Conduit seal fitting (NEC 501.15) | Prevents flame propagation through the conduit and limits passage of gas/vapor, installed near enclosures and at area boundaries |
| Unused entry plugs | Certified blanking plugs only; never non-certified plugs |

#### Purged Enclosure Logic

Pressurized enclosures (Ex p, NFPA 496) exclude flammable atmospheres by maintaining overpressure of clean air or inert gas. A typical sequence is:

1. Confirm protective gas supply and flow.
2. Purge the enclosure with a minimum number of enclosure volumes (standards differ, commonly 4 to 5 volumes) at a certified flow, before electrical power is allowed.
3. Maintain minimum overpressure (typically in the range of 25 to 50 Pa depending on the standard and type).
4. Monitor pressure and flow continuously.
5. On loss of pressure, alarm (for Type Z or Ex pz in Zone 2/Division 2 applications), or remove power (for Type X/Y or Ex px/py), per the type.

The purge time is:

$$t_{purge} = \frac{n\cdot V_{enc}}{Q_{purge}}$$

where $n$ is the number of enclosure volumes required, $V_{enc}$ is the enclosure volume (including ducts), and $Q_{purge}$ is the purge flow rate. For a 0.5 m³ enclosure, $n = 5$, and $Q_{purge}$ = 0.01 m³/s, $t_{purge} = 250$ s.

In practice, purge control is performed by a **certified purge controller or pressurization system** that is itself approved for the application. The following Structured Text is **illustrative only** and does not replace a certified implementation.

**Example**

```pascal
(* Illustrative purge sequence and power permissive for a pressurized enclosure.
   NOT a certified implementation. Use a certified purge controller where required. *)
FUNCTION_BLOCK FB_PurgeSequence
VAR_INPUT
    bStart          : BOOL;   (* Start request *)
    bReset          : BOOL;   (* Fault reset *)
    rEncPressurePa  : REAL;   (* Enclosure overpressure from certified sensor *)
    bFlowOK         : BOOL;   (* Purge flow proven *)
    bInletGas       : BOOL;   (* Flammable gas detected at purge air intake *)
END_VAR
VAR_OUTPUT
    bPurging        : BOOL;
    bPowerPermit    : BOOL;   (* Enables the power contactor for protected equipment *)
    bFault          : BOOL;
END_VAR
VAR
    iState          : INT := 0;
    tonPurge        : TON;
    rMinPressurePa  : REAL := 50.0;      (* From enclosure certificate *)
    tPurgeTime      : TIME := T#250s;    (* n x Venc / Q, from enclosure documentation *)
    bPressFlowOK    : BOOL;
END_VAR

bPressFlowOK := bFlowOK AND (rEncPressurePa >= rMinPressurePa);
tonPurge(IN := (iState = 1) AND bPressFlowOK, PT := tPurgeTime);

CASE iState OF
    0: (* Idle *)
        bPurging := FALSE; bPowerPermit := FALSE; bFault := FALSE;
        IF bStart AND NOT bInletGas THEN iState := 1; END_IF;

    1: (* Purging - timer restarts if flow or pressure is lost *)
        bPurging := TRUE;
        IF bInletGas THEN
            iState := 3;
        ELSIF tonPurge.Q THEN
            iState := 2;
        END_IF;

    2: (* Pressurized, power permitted *)
        bPurging := FALSE; bPowerPermit := TRUE;
        (* Type Z / Ex pz: may alarm only; Type X, Y / Ex px, py: remove power *)
        IF (rEncPressurePa < rMinPressurePa) OR bInletGas THEN
            bPowerPermit := FALSE;
            iState := 3;
        END_IF;

    3: (* Fault, latched until reset and new purge *)
        bPurging := FALSE; bPowerPermit := FALSE; bFault := TRUE;
        IF bReset AND NOT bInletGas THEN iState := 0; END_IF;
END_CASE;
```

#### Gas Detection Logic

Fixed gas detection often supports area classification as a mitigation (detect, alarm, ventilate, isolate). Common practice uses percent LEL setpoints defined by site risk assessment (for example low alarm around 20% LEL and high alarm or trip around 40 to 60% LEL), with voting logic to reduce spurious trips.

**Example**

```pascal
(* 2-out-of-3 voting for gas detectors with fault supervision (illustrative) *)
FUNCTION_BLOCK FB_GasVote2oo3
VAR_INPUT
    rLEL1, rLEL2, rLEL3 : REAL;   (* Scaled gas readings, %LEL *)
    rmA1, rmA2, rmA3    : REAL;   (* Raw 4-20 mA values for fault detection *)
    rHighSetpoint       : REAL := 40.0;
END_VAR
VAR_OUTPUT
    bTrip   : BOOL;
    bFault  : BOOL;
END_VAR
VAR
    iVotes  : INT;
    bF1, bF2, bF3 : BOOL;
END_VAR

(* Under-range and over-range current indicates a detector or wiring fault *)
bF1 := (rmA1 < 3.6) OR (rmA1 > 21.0);
bF2 := (rmA2 < 3.6) OR (rmA2 > 21.0);
bF3 := (rmA3 < 3.6) OR (rmA3 > 21.0);
bFault := bF1 OR bF2 OR bF3;

iVotes := BOOL_TO_INT(rLEL1 >= rHighSetpoint OR bF1)
        + BOOL_TO_INT(rLEL2 >= rHighSetpoint OR bF2)
        + BOOL_TO_INT(rLEL3 >= rHighSetpoint OR bF3);

bTrip := (iVotes >= 2);
```

Safety-rated fire and gas functions require a SIL assessment, certified logic solvers where applicable, proof testing, and detector placement based on gas density, release locations, and airflow studies.

#### Ventilation Interlocks

Because ventilation availability (good, fair, poor) affects zone classification, loss of ventilation in enclosed Division 2/Zone 2 spaces (analyzer shelters, compressor buildings, battery rooms) is commonly monitored by the PLC. Typical logic includes fan status, differential pressure or airflow switches, standby fan changeover, alarms on ventilation failure, and optional shutdown of non-Ex equipment. The classification dossier should state the assumptions on ventilation availability, and the control system must support those assumptions.

#### Static Electricity

Non-metallic enclosures, cable sheaths, and labels in classified areas can accumulate electrostatic charge. Certificates may require specific cleaning methods (for example "clean only with a damp cloth"), limited surface areas for plastics, or antistatic materials. Conductive parts must be bonded, and earthing/bonding networks must be inspected.

---

### Documentation and Lifecycle

#### Inspection and Maintenance

IEC 60079-17 defines three inspection grades:

| Grade | Description |
| --- | --- |
| Visual | Detects defects visible without access equipment or tools (for example missing bolts, damaged cables) |
| Close | Includes visual plus checks with access equipment and tools (for example tightness of terminals and fasteners) |
| Detailed | Includes close inspection plus opening enclosures and using test equipment (for example insulation resistance, internal condition) |

Inspections include an **initial** inspection before commissioning, **periodic** inspections at defined intervals, and **sample** inspections. Repair and overhaul follow IEC 60079-19 (or equivalent), and modifications to Ex equipment can void its certification.

#### Management of Change

Any change to process materials, pressures, temperatures, equipment, layout, ventilation, or housekeeping can alter the classification. Typical triggers include new tie-ins, added sample points, relocated vents, modified building ventilation, and new gas detection configurations. Classification review should be part of the facility's management-of-change procedure.

#### Competence

IECEx and other schemes provide competence frameworks for personnel who select, install, inspect, and maintain Ex equipment (commonly referred to as "Ex competent persons"). Classification itself should be performed by people with knowledge of process hazards, the applicable standards, and the plant, often through a multidisciplinary team.

---

### Illustrative Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Zone Layout Around a Vented Flammable Liquid Tank (svg_diagram)</text>
<line x1="20" y1="370" x2="780" y2="370" stroke="#555555" stroke-width="2" />
<rect x="50" y="62" width="300" height="308" rx="50" fill="#fff59d" stroke="#b59b00" stroke-dasharray="6 4" />
<text x="62" y="90" fill="#111111">Zone 2</text>
<ellipse cx="200" cy="118" rx="75" ry="48" fill="#ffcc80" stroke="#e65100" stroke-dasharray="4 3" />
<text x="282" y="112" fill="#111111">Vent outlet:</text>
<text x="282" y="127" fill="#111111">Zone 1 envelope</text>
<rect x="110" y="170" width="180" height="200" fill="#eceff1" stroke="#37474f" stroke-width="2" />
<rect x="112" y="172" width="176" height="108" fill="#ef9a9a" />
<rect x="112" y="280" width="176" height="88" fill="#90caf9" />
<text x="200" y="224" text-anchor="middle" fill="#111111">Zone 0</text>
<text x="200" y="240" text-anchor="middle" fill="#111111">(vapour space)</text>
<text x="200" y="326" text-anchor="middle" fill="#111111">Flammable liquid</text>
<rect x="194" y="128" width="12" height="42" fill="#78909c" stroke="#37474f" />
<rect x="186" y="120" width="28" height="8" fill="#78909c" stroke="#37474f" />
<rect x="290" y="200" width="26" height="30" fill="#bbdefb" stroke="#0d47a1" />
<text x="303" y="219" text-anchor="middle" font-size="11" fill="#111111">LT</text>
<text x="303" y="246" text-anchor="middle" font-size="11" fill="#111111">Ex ia</text>
<rect x="360" y="305" width="110" height="65" rx="12" fill="#fff59d" stroke="#b59b00" stroke-dasharray="6 4" />
<line x1="290" y1="350" x2="400" y2="350" stroke="#546e7a" stroke-width="4" />
<circle cx="415" cy="350" r="20" fill="#b0bec5" stroke="#37474f" stroke-width="2" />
<text x="415" y="298" text-anchor="middle" fill="#111111">Pump seal</text>
<text x="415" y="322" text-anchor="middle" fill="#111111">Zone 2</text>
<line x1="520" y1="62" x2="520" y2="370" stroke="#424242" stroke-width="2" stroke-dasharray="8 5" />
<text x="512" y="58" text-anchor="end" fill="#111111">Hazardous area</text>
<text x="528" y="58" fill="#111111">Safe area</text>
<polyline points="316,215 520,215 520,334" fill="none" stroke="#1565c0" stroke-width="2" />
<text x="420" y="207" text-anchor="middle" fill="#1565c0">IS cable</text>
<rect x="505" y="334" width="30" height="34" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="520" y="355" text-anchor="middle" font-size="11" fill="#111111">IS</text>
<text x="520" y="388" text-anchor="middle" fill="#111111">IS barrier</text>
<rect x="550" y="170" width="225" height="200" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="662" y="192" text-anchor="middle" fill="#111111">Control room (unclassified)</text>
<polyline points="535,351 560,351 560,290 585,290" fill="none" stroke="#2e7d32" stroke-width="2" />
<rect x="585" y="255" width="110" height="70" fill="#c8e6c9" stroke="#1b5e20" stroke-width="2" />
<text x="640" y="284" text-anchor="middle" font-weight="bold" fill="#111111">PLC</text>
<text x="640" y="302" text-anchor="middle" font-size="11" fill="#111111">CPU and I/O</text>
<rect x="60" y="405" width="14" height="14" fill="#ef9a9a" stroke="#555555" />
<text x="80" y="417" fill="#111111">Zone 0</text>
<rect x="150" y="405" width="14" height="14" fill="#ffcc80" stroke="#555555" />
<text x="170" y="417" fill="#111111">Zone 1</text>
<rect x="240" y="405" width="14" height="14" fill="#fff59d" stroke="#555555" />
<text x="260" y="417" fill="#111111">Zone 2</text>
<rect x="330" y="405" width="14" height="14" fill="#e8f5e9" stroke="#555555" />
<text x="350" y="417" fill="#111111">Unclassified</text>
<line x1="450" y1="412" x2="480" y2="412" stroke="#1565c0" stroke-width="2" />
<text x="488" y="417" fill="#111111">Intrinsically safe circuit</text>
</svg>

---

### Worked Example: Compressor Shelter with PLC Remote I/O

**Scenario**

A natural gas compressor sits in a ventilated shelter of 120 m³. The only sources of release are flanged connections and valve packing on a 10 bar(g) methane line, classified as **secondary** releases. The mechanical ventilation provides 1.2 m³/s, giving $C = 1.2/120 = 0.01\ s^{-1}$ (36 air changes per hour). Duty and standby fans have automatic changeover and low-flow alarms, so availability is considered good. The obstructed layout suggests $f = 2$.

**Step 1: Release rate**

For a 1 mm² leak ($S = 10^{-6}\ m^2$), $p = 1.1\times10^6$ Pa absolute, $C_d = 0.75$, $\gamma = 1.31$, $M = 0.01604$ kg/mol, $Z \approx 1$, $T = 293$ K, the choked flow equation gives:

$$\frac{dG}{dt} \approx 1.4\times10^{-3}\ kg/s$$

**Step 2: Dilution flow**

With $LFL_m = 0.0334\ kg/m^3$ and $k = 0.5$ (secondary release):

$$\left(\frac{dV}{dt}\right)_{min} = \frac{0.0014}{0.5\times0.0334}\times\frac{293}{293} \approx 0.084\ m^3/s$$

**Step 3: Hypothetical volume**

$$V_k = \frac{0.084}{0.01} \approx 8.4\ m^3 \qquad V_z = 2\times8.4 \approx 16.8\ m^3$$

**Step 4: Persistence time**

Using $LFL_v = 0.05$, $k = 0.5$, and $X_0 = 1.0$ (conservative, pure gas):

$$t = -\frac{2}{0.01}\ln(0.025) \approx 738\ s \approx 12\ min$$

**Output**

| Result | Value |
| --- | --- |
| Hypothetical volume | About 17 m³ (about 14% of the 120 m³ shelter), so dilution is not negligible |
| Ventilation availability | Good (duty/standby fans with alarms) |
| Zone | **Zone 2** (secondary release); the conservative approach classifies the entire shelter interior as Zone 2, with the extent around individual sources refined by release geometry |
| Equivalent Division | Class I, Division 2, Group D |
| Gas group and T-class | Methane is IIA with AIT about 537 °C (T1). Standardizing on **IIC T4** equipment gives flexibility for other gases and avoids rework if the process changes |
| Minimum equipment marking | Ex ec IIC T4 Gc (or Class I Div 2 Groups A to D T4) within the specified ambient range |

**PLC architecture decisions**

- Mount remote I/O inside the shelter using modules certified Ex ec IIC T4 Gc (or Class I Div 2), with the certified ambient range verified against the shelter's maximum internal temperature.
- Connect the Zone 0/1 level and pressure transmitters (if any are in vapor spaces or hazardous vessel connections) through Ex ia barriers or IS I/O.
- Use Ex ec or Division 2 wiring practice, certified cable glands, and conduit seals where required.
- Wire fixed gas detectors with 2oo3 voting, alarm at low LEL, trip and ventilation boost at high LEL, and monitor fan status, so the ventilation availability assumption remains valid.
- Record the assumptions (ventilation rate, fan availability, release sizes) in the classification dossier and revisit them if fans, enclosure openings, or process pressures change.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating Division 2 and Zone 2 as identical | Incorrect equipment acceptance, especially for equipment certified only under one system | Verify certificate scope and AHJ acceptance for the specific installation |
| Ignoring gas group and T-class | Equipment ignites the atmosphere through hot surfaces or insufficient safe-gap performance | Check group and T-class against the most demanding substance present, including potential process changes |
| Overlooking ambient temperature range | Equipment surface temperature rises above certified limits | Compare the equipment's rated Ta with the actual maximum, including solar gain and enclosure heating |
| Missing special conditions ("X" certificates) | Non-compliant installation | Read every certificate and carry the conditions into installation instructions |
| Mixing IS and non-IS wiring | Loss of intrinsic safety | Segregate IS circuits, label clearly, and use IS-rated terminals and marshalling |
| Not maintaining ventilation assumptions | Zone extents are larger than designed | Monitor fans and airflow, alarm on failure, and revise classification when ventilation changes |
| Reclassifying after the fact | Expensive rework | Perform classification early in design (typically during FEED or basic design) |
| Ignoring dust layers | Hot surfaces ignite settled dust | Include housekeeping, layer thickness, and surface temperature limits in selection |
| Uncertified field modifications | Voided certification | Use certified components, follow repair standards, and update the Ex register |
| Inadequate documentation | Unable to demonstrate compliance during audits | Maintain current drawings, schedules, loop diagrams, and inspection records |

---

**Conclusion**

Hazardous area classification is the foundation of safe electrical and automation design in facilities that handle flammable materials. The Zone and Class/Division systems both aim to match the **likelihood of an explosive atmosphere** with an **adequate level of equipment protection**, but they differ in terminology, grouping, and certification routes. A robust program combines a rigorous classification study (sources of release, ventilation, extent), correctly selected and certified equipment (group, T-class, EPL, ambient, IP), disciplined installation (glands, seals, bonding), and ongoing inspection and management of change. For PLC systems, the practical implications include placing controllers in safe areas where possible, using intrinsically safe interfaces for field devices, specifying Zone 2/Division 2 rated remote I/O where needed, applying purged enclosures where certified hardware is unavailable, and designing ventilation and gas detection logic that supports the assumptions behind the classification.

**Related Topics**

- Intrinsic safety design: entity parameters, FISCO/FNICO, Ethernet-APL and 2-WISE
- Explosionproof and flameproof enclosure design and conduit sealing
- Pressurization and purging systems (NFPA 496, IEC 60079-2, IEC 60079-13)
- Combustible dust hazard analysis (NFPA 652 and commodity-specific standards)
- Fire and gas detection system design and SIL verification
- Safety instrumented systems and functional safety (IEC 61508, IEC 61511)
- Dispersion modeling and CFD for zone extent determination
- Inspection, maintenance, and repair of Ex equipment (IEC 60079-17, -19)
- Ex equipment certification schemes (ATEX, IECEx, NRTL, national schemes)
- Electrostatic hazards and bonding/earthing in classified areas
- Process hazard analysis (HAZOP, LOPA) and its relationship to area classification
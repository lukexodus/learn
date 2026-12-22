## NEC and NFPA 79


### Overview

The **National Electrical Code (NEC)**, published as NFPA 70, is the United States installation code for electrical wiring and equipment in buildings and structures. **NFPA 79, Electrical Standard for Industrial Machinery**, is the companion standard for the electrical and electronic equipment of industrial machines, starting at the point where supply power connects to the machine. A Programmable Logic Controller (PLC), its power supplies, I/O, drives, motor starters, and operator devices usually sit inside a machine's electrical equipment, so both documents shape how a PLC system is designed, built, labeled, tested, and installed.

A rough division of responsibility:

- **NEC:** the building and plant side, meaning service entrance, feeders, branch circuits, grounding electrodes, disconnecting means, working space, hazardous (classified) locations, and the installation of equipment as a whole. Its Article 409 (industrial control panels) and Article 670 (industrial machinery) also reach into the equipment itself.
- **NFPA 79:** the machine side, meaning disconnecting means, protection, grounding, control circuits and stop functions, operator interface, wiring practices, marking, documentation, and testing.
- **UL 508A:** the product standard used by listing agencies to evaluate industrial control panels, including their short-circuit current rating.

**Key Points**

- The NEC and NFPA 79 are consensus standards developed by the National Fire Protection Association (NFPA). They become legally binding only when a jurisdiction adopts them, so the **Authority Having Jurisdiction (AHJ)** and the contract specification decide what applies on a project.
- NFPA 79 is written for machines. The NEC applies to the installation, and Article 670 explicitly covers industrial machinery. A compliant machine must be installed on a supply that the NEC allows and that matches the machine nameplate.
- **Short-circuit current rating (SCCR)** is the most common point where panel design and plant installation meet. The marked SCCR must be at least the available fault current at the point of installation.
- Programmable logic is not a substitute for hardwired or safety-rated stop functions. Emergency stop and safety functions have their own requirements.
- Editions change on a cycle (NEC every three years, NFPA 79 on a similar cycle). Article, section, and table numbers shift between editions. The clause numbers here follow the general layout of recent editions and carry a [Unverified] tag where they must be confirmed against the edition in force.
- This material is an engineering reference, not legal or code-compliance advice. Final decisions belong to the licensed designer, the listing agency, and the AHJ.

---

### Terminology

| Term | Meaning |
| --- | --- |
| **Authority Having Jurisdiction (AHJ)** | The organization or individual who enforces the code and approves equipment and installations (for example an electrical inspector, fire marshal, or insurer). |
| **Listed / Labeled** | Equipment evaluated by a Nationally Recognized Testing Laboratory (NRTL) and marked to show it meets a standard. |
| **NRTL** | An organization recognized by OSHA to test and certify products (examples include UL, CSA, and Intertek). |
| **Industrial control panel (NEC Article 409)** | An assembly of two or more power circuit components (motor controllers, overload relays, disconnects, breakers) and/or control circuit components (pushbuttons, relays, timers), with associated wiring and terminals. It does not include the machine it controls. |
| **Industrial machinery (NEC Article 670, NFPA 79)** | A power-driven machine or group of coordinated machines (not portable by hand in use) that processes material, including associated equipment for transfer, assembly, test, or packaging. |
| **Short-circuit current rating (SCCR)** | The maximum prospective short-circuit current, at a stated voltage, that equipment can safely withstand until an overcurrent device opens. |
| **Interrupting rating (AIC)** | The highest current an overcurrent protective device can interrupt at rated voltage without destruction. It is a property of a device, not of an assembly. |
| **Available fault current** | The prospective short-circuit current at a given point in the electrical system. |
| **Full-load current (FLC) / full-load amps (FLA)** | The motor current at rated load. NEC motor tables give FLC for sizing, and the nameplate gives FLA for overload protection. |
| **Overcurrent protective device (OCPD)** | A fuse or circuit breaker that opens on overload or short circuit. |
| **Equipment grounding conductor (EGC)** | The conductor that bonds non-current-carrying metal parts to the system ground and carries fault current back to the source. |
| **Separately derived system** | A source of power, such as a transformer secondary, with no direct electrical connection (including to the grounded circuit conductor) to another system's supply. |
| **Class 1, 2, and 3 circuits (NEC Article 725)** | Remote-control, signaling, and power-limited circuits with their own wiring rules. Class 2 and 3 are power-limited. |

---

### How the Documents Fit Together

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" role="img" aria-label="Scope boundaries of the NEC, NFPA 79, and UL 508A">
<rect x="0" y="0" width="760" height="460" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Code Scope Boundaries for a PLC-Controlled Machine (svg_diagram)</text>
<rect x="20" y="50" width="200" height="300" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="120" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Plant electrical system</text>
<text x="120" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">NEC (NFPA 70) governs</text>
<text x="120" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Service and feeders</text>
<text x="120" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Branch circuit to machine</text>
<text x="120" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Grounding electrode system</text>
<text x="120" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Available fault current</text>
<text x="120" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Working space (110.26)</text>
<text x="120" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Hazardous location rules</text>
<text x="120" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">(Articles 500 to 506)</text>
<line x1="220" y1="200" x2="270" y2="200" stroke="#343a40" stroke-width="3" marker-end="url(#arrS)" />
<rect x="222" y="150" width="46" height="40" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="1.5" />
<text x="245" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1a1a1a">Point of</text>
<text x="245" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#1a1a1a">supply</text>
<rect x="270" y="50" width="470" height="300" rx="8" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="2" />
<text x="505" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Industrial machine</text>
<text x="505" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">NFPA 79 and NEC Article 670 govern the electrical equipment</text>
<rect x="290" y="108" width="240" height="170" rx="6" fill="#fff4e0" stroke="#e8590c" stroke-width="2" />
<text x="410" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Industrial control panel</text>
<text x="410" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">NEC 409, UL 508A listing, SCCR marking</text>
<rect x="304" y="158" width="100" height="26" rx="4" fill="#ffffff" stroke="#868e96" />
<text x="354" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Disconnect, OCPD</text>
<rect x="416" y="158" width="100" height="26" rx="4" fill="#ffffff" stroke="#868e96" />
<text x="466" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Control transformer</text>
<rect x="304" y="192" width="100" height="26" rx="4" fill="#ffffff" stroke="#868e96" />
<text x="354" y="209" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">PLC and I/O</text>
<rect x="416" y="192" width="100" height="26" rx="4" fill="#ffffff" stroke="#868e96" />
<text x="466" y="209" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Starters and drives</text>
<rect x="304" y="226" width="100" height="26" rx="4" fill="#ffffff" stroke="#868e96" />
<text x="354" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Safety relay</text>
<rect x="416" y="226" width="100" height="26" rx="4" fill="#ffffff" stroke="#868e96" />
<text x="466" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Terminals, PE bar</text>
<rect x="550" y="108" width="170" height="170" rx="6" fill="#f3e8ff" stroke="#7048e8" stroke-width="2" />
<text x="635" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Machine-mounted</text>
<text x="635" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">equipment</text>
<text x="635" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Motors</text>
<text x="635" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Sensors and actuators</text>
<text x="635" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Operator stations, E-stops</text>
<text x="635" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Machine wiring and cables</text>
<rect x="290" y="292" width="430" height="44" rx="6" fill="#ffffff" stroke="#2b8a3e" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="505" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Machine nameplate: voltage, phase, frequency, FLC,</text>
<text x="505" y="327" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">max supply OCPD, SCCR, diagram number</text>

<text x="380" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">The nameplate is the contract between the two sides: the installation must supply what the machine is rated for.</text>

<text x="380" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">Available fault current at the point of supply must not exceed the marked SCCR.</text>

</svg>

#### Related Documents

| Document | Role | Relationship to NEC and NFPA 79 |
| --- | --- | --- |
| **NFPA 70 (NEC)** | Installation code for premises wiring | Governs the installation. Articles 409 and 670 address control panels and machinery. |
| **NFPA 79** | Machine electrical equipment standard | Governs design and construction of machine electrical equipment. |
| **UL 508A** | Product safety standard for industrial control panels | Used by NRTLs to list panels. Defines SCCR determination methods used by NEC 409. |
| **NFPA 70E** | Workplace electrical safety | Governs employee safety practices and arc-flash risk assessment. It does not set design rules. |
| **NFPA 70B** | Electrical equipment maintenance | Recommended maintenance practice. |
| **NFPA 496, 497, 499** | Purged enclosures, area classification | Supports hazardous (classified) location work. |
| **ISO 12100, ISO 13849-1, IEC 62061, IEC 61508** | Machine risk assessment and functional safety | Referenced for safety-related control functions. |
| **IEC 60204-1** | International machine electrical standard | Counterpart to NFPA 79. Differences are summarized below. |
| **CSA C22.1 (CEC), CSA C22.2 No. 286, No. 301** | Canadian installation and product standards | Canadian counterparts. |
| **OSHA 29 CFR 1910 Subpart S** | US workplace electrical regulation | Legally binding, and it references NRTL listing and installation requirements. |

---

### Editions, Adoption, and Enforcement

- **Cycle.** The NEC is revised every three years (recent editions: 2020, 2023, and 2026). NFPA 79 follows a similar multi-year cycle (recent editions: 2018, 2021, and 2024). Confirm which edition applies, because a jurisdiction can adopt an older edition and add amendments.
- **Adoption.** NFPA publishes the documents, and states, cities, and counties adopt them by law with local amendments. NFPA 79 is often applied by contract, insurer requirement, or customer specification even where no law names it directly. OSHA enforces workplace electrical safety through 29 CFR 1910 Subpart S, and it accepts NRTL-listed equipment.
- **Retroactivity.** NFPA codes are generally not intended to apply retroactively to existing installations, but new work and modifications are expected to comply [Unverified: confirm the retroactivity clause of the edition in force]. A significant modification to a machine usually triggers re-evaluation of the affected circuits and their documentation.
- **Listing and field evaluation.** An AHJ may require a **listed** panel or a **field evaluation** by an NRTL when a machine arrives unlisted. Field evaluations add cost and delay, so building to the listing standard from the start is cheaper.
- **Contracts.** Specifications typically say "per NFPA 79 and UL 508A" and add customer requirements for color codes, brands, and documentation. When a specification and a code conflict, the stricter requirement usually governs, and the conflict should be resolved in writing.

---

### NEC (NFPA 70) Requirements for Industrial Control

#### Structure of the NEC

| Part of the Code | Content |
| --- | --- |
| Chapter 1 | General: definitions, requirements for electrical installations (Articles 90, 100, 110) |
| Chapter 2 | Wiring and protection: grounded conductors, branch circuits, feeders, overcurrent protection, grounding and bonding, overvoltage protection |
| Chapter 3 | Wiring methods and materials: conductors, cables, raceways, boxes, cabinets, cable trays |
| Chapter 4 | Equipment for general use: cords, switches, panelboards, motors, transformers, batteries |
| Chapter 5 | Special occupancies: hazardous (classified) locations, health care, and others |
| Chapter 6 | Special equipment: industrial control panels, industrial machinery, and others |
| Chapter 7 | Special conditions: emergency, standby, Class 1/2/3 circuits, fire alarm |
| Chapter 8 | Communications systems |
| Chapter 9 and annexes | Tables (conductor properties, power-limited source limits) and informational annexes |

#### Articles Most Relevant to PLC Installations

| Article | Subject | Why It Matters for PLC Systems |
| --- | --- | --- |
| 110 | Requirements for electrical installations | Listing, termination temperature and torque, interrupting rating, short-circuit ratings, working space, arc-flash labeling |
| 240 | Overcurrent protection | Standard ratings, protection of conductors, motor circuits by reference to Article 430 |
| 242 (formerly 285) | Overvoltage protection / SPDs | Surge protective devices for panels and signal protection [Unverified: article renumbering depends on edition] |
| 250 | Grounding and bonding | EGC sizing, separately derived systems, bonding of enclosures, grounding of control circuits |
| 300, 310, 336, 392 | Wiring methods, conductors, Type TC cable, cable trays | Field wiring between panel and machine |
| 408 | Switchboards, panelboards | Distribution upstream of control panels |
| 409 | Industrial control panels | Marking, SCCR, conductors, spacing, grounding |
| 430 | Motors, motor circuits, controllers | Conductor sizing, short-circuit protection, overload protection, disconnects |
| 450 | Transformers | Control transformer protection |
| 500 to 506 | Hazardous (classified) locations | Class/Division and Zone systems, protection techniques |
| 670 | Industrial machinery | Nameplate, supply conductor ampacity, disconnecting means, SCCR, surge protection |
| 725 | Class 1, 2, and 3 circuits | Control and signal circuit wiring, separation from power, power-limited sources |
| 727 | Instrumentation tray cable | Tray cable for instrument and control wiring |
| 800 and 770 | Communications and optical fiber | Network cabling |

#### Article 110: General Requirements

- **110.3(B)** requires listed or labeled equipment to be installed and used per its listing and instructions.
- **110.9 and 110.10** require overcurrent devices to have adequate interrupting ratings and the circuit components to withstand the available fault current until the protective device clears it.
- **110.14** covers terminations, including temperature limits (circuits of 100 A or less generally use the 60°C column unless equipment is marked for 75°C) and the use of a calibrated torque tool where a torque value is specified [Unverified: confirm thresholds in the edition].
- **110.16** requires arc-flash hazard warning labels on equipment such as industrial control panels that is likely to be serviced while energized.
- **110.24** requires available fault current marking at service equipment.
- **110.26** sets working space around electrical equipment. For 151 V to 600 V to ground, the minimum depth is 3 ft (condition 1), 3.5 ft (condition 2), or 4 ft (condition 3). Width is at least 30 in or the equipment width, and headroom is at least 6.5 ft. Additional egress and entrance rules apply to larger equipment.

#### Article 250: Grounding and Bonding

- The main rule for AC systems of 50 V to 1000 V is system grounding and bonding of all metal parts that could become energized.
- The grounded conductor (neutral) is bonded to ground at the service or at a separately derived system, and not again downstream.
- The EGC is sized from the rating of the overcurrent device ahead of the circuit (Table 250.122). For example, a device of up to 15 A needs 14 AWG copper, up to 20 A needs 12 AWG, up to 60 A needs 10 AWG, and up to 100 A needs 8 AWG.
- The EGC must be at least as large as the table requires, and larger conductors may be needed where the circuit conductors are enlarged for voltage drop.

#### Article 409: Industrial Control Panels

Article 409 covers panels used for motor and process control. Its main requirements, with section numbers to be confirmed per edition, are:

| Requirement | Summary |
| --- | --- |
| Supply conductor ampacity | At least 125% of the full-load current of the largest motor, plus 100% of the other loads that may operate at the same time (and 125% of resistive heating loads) |
| Overcurrent protection | Panel supply is protected to suit its conductors and components |
| Disconnecting means | A means to disconnect all ungrounded supply conductors, in sight or lockable, depending on the application |
| Grounding | Metal parts bonded, and multi-section panels bonded to each other |
| Spacings and enclosures | Minimum spacings and suitable enclosure ratings |
| **Marking and SCCR** | Panel marked with manufacturer, supply voltage, phases, frequency, full-load current, **SCCR**, wiring diagram or index number, and enclosure type. SCCR must be determined by an approved method, such as a listed assembly or UL 508A Supplement SB. |
| SCCR installation rule | A panel must not be installed where the available fault current exceeds its marked SCCR. Calculations behind the SCCR must be documented and available to authorized people. |

#### Article 430: Motor Circuits (Used Inside Nearly Every Machine Panel)

Article 430 sizes the conductors, short-circuit protection, overload protection, and disconnects for motors, and it uses different current values for different jobs:

| Job | Current Basis | Rule |
| --- | --- | --- |
| Branch-circuit conductors | Table full-load current (FLC) | At least $1.25 \times FLC$ |
| Short-circuit and ground-fault protection | Table FLC | Maximum percentage set by Table 430.52 (for example 250% for an inverse-time breaker, 175% for a dual-element time-delay fuse, 300% for a non-time-delay fuse, 800% for an instantaneous-trip breaker, with the next standard size permitted if the value is not a standard rating) |
| Overload protection | Motor nameplate FLA | Typically up to 125% for motors with service factor of 1.15 or more, or temperature rise of 40°C or less, and up to 115% for others (allowed to increase if the motor will not start) |
| Disconnecting means | Table FLC | Ampere rating at least 115% of FLC, with a horsepower rating suited to the motor |

**Example**

A machine has a 10 hp, 460 V three-phase motor. Table 430.250 gives $FLC = 14\ \text{A}$. The nameplate shows $FLA = 13.0\ \text{A}$ and a service factor of 1.15.

| Item | Calculation | Result |
| --- | --- | --- |
| Minimum branch conductor ampacity | $1.25 \times 14$ | 17.5 A |
| Conductor choice | 14 AWG copper is 20 A in the 75°C column (terminals must be rated 75°C). Many designers choose 12 AWG for mechanical strength and voltage drop. | 14 AWG minimum, 12 AWG typical |
| Maximum inverse-time breaker | $2.50 \times 14$ | 35 A |
| Maximum dual-element fuse | $1.75 \times 14 = 24.5$, next standard size | 25 A |
| Maximum overload setting | $1.25 \times 13.0$ | 16.25 A |
| Minimum disconnect rating | $1.15 \times 14$ | 16.1 A |

Selecting a smaller breaker or fuse than the maximum is allowed and often better for protection, as long as the motor starts without nuisance trips.

#### Article 670: Industrial Machinery

Article 670 is the NEC's bridge to NFPA 79. Its main requirements, with section numbers to be confirmed per edition, are:

| Requirement | Summary |
| --- | --- |
| Nameplate | Permanent marking of supply voltage, phase, frequency, full-load current, maximum rating of the supply short-circuit and ground-fault protective device, ampacity of the largest motor or load, SCCR, and the electrical diagram number |
| Supply conductor ampacity | At least 125% of the largest motor or group of motors on any single motor circuit, plus 100% of all other connected motors and apparatus that may operate at the same time |
| Disconnecting means | Required for the machine supply, with rules for type and rating |
| SCCR | Machine not installed where available fault current exceeds the marked SCCR |
| Overvoltage protection | Machines with safety interlock circuits are required to have surge protection [Unverified: depends on edition] |
| Supply protection | The marked maximum protective device rating must not be exceeded by the installation |

**Example**

A machine has three motors (10 hp, 5 hp, and 3 hp at 460 V) and a 1 kVA 480 V to 120 V control transformer. Table full-load currents are 14 A, 7.6 A, and 4.8 A. The transformer primary current is $\frac{1000}{480} = 2.08\ \text{A}$ at full rated load.

$$I_{supply} = 1.25(14) + 7.6 + 4.8 + 2.08 = 31.98\ \text{A}$$

The supply conductors need an ampacity of about 32 A. 10 AWG copper carries 35 A in the 75°C column, so it works if every termination is rated for 75°C. Otherwise 8 AWG (40 A in the 60°C column) is needed. For the supply protective device, the largest branch device is 35 A, plus the other loads $7.6 + 4.8 + 2.08 = 14.48\ \text{A}$, so the maximum is $35 + 14.48 = 49.48\ \text{A}$. The largest standard size not exceeding that is 45 A, though a smaller device such as 40 A may be used if it does not interfere with motor starting. The EGC for a 45 A device is 10 AWG copper under Table 250.122. This example ignores non-motor loads and demand factors, and the load-calculation method and current sources should be confirmed against the edition adopted.

#### Article 725: Class 1, 2, and 3 Circuits

PLC I/O at 24 V dc often falls into Article 725, with these main points:

- **Class 2 and Class 3** circuits are power-limited by the source. A source must be listed (or marked) as Class 2 to qualify, and a general-purpose 24 V dc supply that can deliver more than the Class 2 power limit (roughly 100 VA in the 20 V to 60 V range, so about 4 A at 24 V) is treated as Class 1 or as machine control wiring [Unverified: confirm limits in Chapter 9, Tables 11(A) and 11(B)].
- **Separation:** Class 2 and 3 conductors are generally separated from power and Class 1 conductors, unless they are insulated for the highest voltage present or a barrier is used. Inside machine panels, NFPA 79 provides its own wiring rules.
- **Cable types:** Class 2 and 3 cables have markings (such as CL2, CL3, and their plenum and riser versions) that set where they can be installed.

#### Articles 500 to 506: Hazardous (Classified) Locations

| System | Classification | Examples |
| --- | --- | --- |
| Class/Division | Class I (flammable gas or vapor), Class II (combustible dust), Class III (ignitable fibers); Division 1 (hazard present normally) and Division 2 (hazard present only abnormally) | Article 500 and following |
| Zone | Zones 0, 1, 2 (gas and vapor), and 20, 21, 22 (dust) | Articles 505 and 506 |

PLC equipment in or near classified areas needs a suitable protection method: explosion-proof enclosures, purge and pressurization (NFPA 496), intrinsic safety barriers, or equipment marked for the classification (such as Class I, Division 2 rated I/O). NFPA 79 refers to the NEC for these requirements rather than replacing them.

---

### NFPA 79 Requirements for Industrial Machinery

#### Scope

NFPA 79 applies to the electrical and electronic equipment, apparatus, and systems of industrial machines operating from a nominal supply of 1000 V ac (60 Hz or less) or 1500 V dc or less, starting at the point where the supply connects to the machine's electrical equipment [Unverified: confirm the voltage limits in the edition]. It does not replace the NEC for the building or for hazardous locations. It also does not apply to every machine, since certain machines (for example, those covered by other NFPA documents, or non-industrial equipment) are outside its scope.

#### Chapter Layout

The chapter structure is similar across recent editions [Unverified: titles and numbering may differ slightly].

| Chapter | Subject |
| --- | --- |
| 1 | Administration (scope, purpose, retroactivity) |
| 2, 3 | Referenced publications, definitions |
| 4 | General operating conditions (environment, supply, power quality) |
| 5 | Incoming supply terminations and devices for disconnecting and removing power |
| 6 | Protection from electrical hazards (direct contact, residual voltage) |
| 7 | Protection of equipment (overcurrent, overload, abnormal temperature, SCCR) |
| 8 | Grounding and bonding |
| 9 | Control circuits and control functions (stop functions, restart, failure behavior) |
| 10 | Operator interface and control devices (colors, emergency stop devices) |
| 11 | Control equipment: location, mounting, and enclosures |
| 12 | Conductors, cables, and flexible cords |
| 13 | Wiring practices (identification, raceways, ducts) |
| 14 | Electric motors and associated equipment |
| 15 | Accessories and lighting |
| 16 | Marking and safety signs (warning labels, nameplate) |
| 17 | Technical documentation |
| 18 | Testing and verification |
| Annexes | Explanatory material, example machines, safety function guidance, and examples of documentation |

#### Chapter 4: General Operating Conditions

Equipment is designed for stated normal conditions unless the purchaser specifies otherwise. Typical values are an ambient temperature range of +5°C to +40°C, relative humidity of 20% to 95% non-condensing, and altitude up to 1000 m, with supply voltage within ±10% and frequency within ±1% (continuous) and ±2% (short time) [Unverified: confirm values]. Panels outside these limits (hot foundry, cold-storage, high altitude) need derated or specially rated components and thermal design.

#### Chapter 5: Disconnecting Means

- Each supply circuit to the machine needs a disconnecting means that removes power from the electrical equipment.
- Permitted types include horsepower-rated motor-circuit switches, molded-case circuit breakers, molded-case switches, and listed combination controllers, among others [Unverified: confirm the list].
- The disconnect handle must be externally operable, clearly indicate ON and OFF, and be lockable in the OFF position. Handle height is limited to keep it reachable (commonly cited as 0.6 m to 1.9 m above the working surface) [Unverified].
- Enclosure doors with disconnects are normally interlocked to prevent opening while ON, with a defeat mechanism for authorized people.
- The ampere rating is typically not less than 115% of the total full-load current of loads that operate simultaneously, and the interrupting rating must suit the available fault current [Unverified].
- A control circuit that remains energized after the main disconnect is opened (for example, a circuit supplied from another source) must be identified, with warning labels and separate color coding.

#### Chapter 6: Protection from Electrical Hazards

Live parts are protected by enclosures or barriers. Where capacitors (drives, filters) can retain hazardous voltage after disconnection, the machine must discharge them to a safe level within a stated time or carry warning labels. Commonly cited limits are 60 V within 5 seconds [Unverified: confirm in the edition].

#### Chapter 7: Protection of Equipment

| Protection | Principle |
| --- | --- |
| Supply overcurrent protection | Machine marked with the maximum supply OCPD rating. The installer must not exceed it. |
| Motor and branch-circuit protection | Per NEC 430 methods, with listed combination motor controllers where used |
| Control-circuit protection | Overcurrent protection for control conductors and for control transformer primary and secondary circuits |
| Overload protection | Required for motors and for conductors of resistance heating |
| **SCCR** | The machine's electrical equipment is marked with an SCCR. Panels use UL 508A Supplement SB or equivalent methods. The SCCR must be at least the available fault current at the point of supply. |
| Abnormal temperature, phase loss, overvoltage | Additional protection where hazard or damage is possible |
| Surge protection | Considered for safety circuits and sensitive electronics, and required in some editions |

**Control transformer example**

A 1 kVA, 480 V primary, 120 V secondary control transformer has a rated primary current of $\frac{1000}{480} = 2.08\ \text{A}$ and a rated secondary current of $\frac{1000}{120} = 8.33\ \text{A}$. The secondary protective device is limited to 125% of the secondary rating, which is $1.25 \times 8.33 = 10.4\ \text{A}$, so a 10 A time-delay fuse is a common choice. The primary device is limited by the transformer protection rules (Table 450.3(B), with notes). In practice a primary fuse of about 3 A to 6 A with a time delay to ride through inrush is typical, and the exact rule and size must be confirmed against the edition and transformer data [Unverified].

#### Chapter 8: Grounding and Bonding

- **Equipment grounding conductor:** a dedicated EGC runs with the supply conductors and terminates on a PE (protective earth) terminal or bus in the panel. The EGC is sized from the supply overcurrent device rating, using a table equivalent to NEC Table 250.122 [Unverified: table number].
- **Neutral and ground separation:** the neutral is not bonded to ground inside the machine unless the machine contains a separately derived system. The bond is made once, at the source.
- **Bonding of metal parts:** doors, panels, mounting plates, rails, and device frames are bonded by conductors or reliable metal-to-metal contact, and the paint or coating is removed at bonding points.
- **Control-circuit grounding:** NFPA 79 describes grounded control circuits and ungrounded control circuits. Ungrounded circuits generally require ground-fault detection that alarms or interrupts, so that a first ground fault does not cause unexpected operation [Unverified: confirm requirement and clause].
- **Identification:** EGC conductors are green with yellow stripe or bare (and green is not used for other conductors).

#### Chapter 9: Control Circuits and Control Functions

| Topic | Summary |
| --- | --- |
| Control circuit supply | AC control circuits are supplied from a transformer, and voltage is limited (commonly 120 V ac or less). Control power supply is separated from the power circuit [Unverified: confirm voltage limit]. |
| Stop functions | Stop categories 0, 1, and 2 (the same system as IEC 60204-1). Category 0 removes power immediately. Category 1 allows a controlled stop and then removes power. Category 2 keeps power available while stopped. |
| Emergency stop | Must be category 0 or category 1. Emergency stop devices are red mushroom actuators on a yellow background, latching, and not dependent on software logic for the primary action. Earlier editions required hardwired electromechanical means. Later editions allow suitably rated safety-related electronic means [Unverified: confirm edition]. |
| Stop dominance | Stop commands override start commands. |
| Restart after power loss | Restoration of power must not cause hazardous restarts. A deliberate action is normally required to resume. |
| Operating modes | Manual, automatic, and maintenance modes with defined behavior and, where needed, mode selection by key or password |
| Control functions in event of failure | Failures of components, wiring, or power must not produce a hazardous condition. Safety-related control functions use design methods from standards such as ISO 13849-1 or IEC 62061 [Unverified: confirm the edition's clause and reference list]. |

#### Chapter 10: Operator Interface and Control Devices

NFPA 79 sets color meanings for actuators and indicator lights [Unverified: confirm in the edition's tables].

| Device | Typical Color Assignment |
| --- | --- |
| Start / On | Green (also white, gray, or black) |
| Stop / Off | Red (also black, gray, or white), and green is not used |
| Emergency stop | Red, on a yellow background |
| Reset | Blue, white, gray, or black |
| Indicator: danger, emergency | Red |
| Indicator: abnormal, warning | Yellow (amber) |
| Indicator: normal, safe | Green |
| Indicator: mandatory action | Blue |
| Indicator: neutral | White |

Emergency stop devices must be accessible at each operator station where needed, and unobstructed, and they must remain latched until manually reset. Reset must not itself restart the machine.

#### Chapter 11: Location, Mounting, and Enclosures

- Equipment is mounted for access, maintenance, and cooling. Commonly cited rules put adjustable or replaced devices roughly 0.4 m to 2.0 m above the servicing level, and terminals at least about 0.2 m above it [Unverified: confirm in the edition].
- Enclosures are chosen for the environment using NEMA types (for example Type 12 for indoor dust and oil, Type 4 or 4X for washdown or corrosion).
- Enclosure doors must open far enough for access (commonly 95° or more for wide doors), and opening hardware and strength must suit door size [Unverified].
- Machine-mounted panels still must consider working space for service, and where installed as free-standing equipment in a plant the NEC 110.26 working space applies.

#### Chapters 12 and 13: Conductors and Wiring Practices

NFPA 79 allows wiring inside machines that is not allowed by general building wiring rules, within stated limits. A summary:

- **Ampacity** comes from NFPA 79 tables for machine wiring, which differ from the NEC building-wire tables. Machine tools and enclosures often use Type MTW or UL AWM styles.
- **Minimum size** depends on the circuit type. Power conductors are commonly 14 AWG or larger, and control conductors inside the enclosure are commonly 18 AWG, with smaller sizes for electronic circuits when protected suitably [Unverified: confirm sizes].
- **Color identification** is commonly as follows [Unverified: confirm in the edition]:

| Conductor | Color |
| --- | --- |
| Equipment grounding | Green with yellow stripe (or green) |
| Ungrounded power (AC and DC) | Black |
| Grounded (neutral) AC conductor | White or gray |
| Ungrounded AC control | Red |
| Ungrounded DC control | Blue |
| Grounded DC control conductor | White with blue stripe |
| Control conductors energized from a source other than the machine disconnect | Yellow |

- **Separation:** different voltage levels are separated, or insulated for the highest voltage, and power and control circuits are routed apart where noise or safety requires it.
- **Termination and identification:** conductors are numbered or tagged at both ends to match the diagrams, and terminals are suited to the conductor and torqued to the maker's value.
- **Flexing:** conductors on moving parts use flexible stranded conductors and flexible cable with strain relief and bend radius control.

#### Chapter 14: Motors and Associated Equipment

This chapter covers motor enclosures, mounting, overload protection, motor controllers, and disconnecting means for machine motors, working with Article 430 of the NEC. It also covers motor thermal protection (thermistors, thermal switches), and brakes.

#### Chapter 16: Marking and Safety Signs

- **Warning marks** for shock hazards, arc-flash hazards, and circuits that remain energized with the main disconnect off.
- **Machine nameplate** with manufacturer name, supply voltage, phases, frequency, full-load current, maximum rating of the supply overcurrent device, SCCR, and the diagram number [Unverified: confirm the exact list].
- **Device identification** that matches the diagrams, placed on or next to the device and not on removable parts.

#### Chapter 17: Technical Documentation

The machine must be accompanied by documentation that lets users install, operate, and maintain it:

| Document | Content |
| --- | --- |
| Circuit diagrams | One-line and schematic diagrams with device tags, wire numbers, and symbols |
| Installation information | Supply requirements, cable entries, mounting and clearance data |
| Operation information | Procedures, mode descriptions, safety instructions |
| Maintenance information | Settings, spares, adjustment and test procedures |
| Parts list | Manufacturer and catalog numbers |
| Software and configuration | Program, parameters, and backups, as agreed by contract |

#### Chapter 18: Testing and Verification

Tests are recommended to be performed in a safe sequence, and a typical set is:

| Test | Typical Practice |
| --- | --- |
| Verification of documentation | Machine matches the drawings and parts list |
| Continuity of the equipment bonding circuit | Verified by resistance or voltage-drop measurement between the PE terminal and exposed conductive parts |
| Insulation resistance | Commonly 500 V dc, with a minimum of 1 megohm between power circuits and the protective bonding circuit, with sensitive devices disconnected [Unverified: confirm in the edition] |
| Voltage (dielectric withstand) test | Where applied, commonly $1000\ \text{V} + 2 \times V_{rated}$, with a minimum of 1500 V for at least 1 second, with sensitive devices disconnected [Unverified: confirm formula, duration, and exemptions] |
| Protection against residual voltage | Discharge time confirmed |
| Functional tests | Operation, interlocks, emergency stop, and safety functions verified |
| Retest after modification | Affected circuits are retested after any change |

---

### PLC-Specific Considerations

| Area | What the Codes Mean for a PLC System |
| --- | --- |
| **Power supply** | A 24 V dc supply is fed from a protected branch circuit or control transformer. Its protection, grounding of the 0 V (if used), and Class 2 status must be documented. |
| **Emergency stop** | The primary emergency stop action is a hardwired or safety-rated function. The PLC can monitor and display the state, but standard PLC logic is not the stop path unless a safety-rated PLC is designed and validated for the function. |
| **Safety PLCs** | Safety functions in a PLC must be designed to the required performance level (ISO 13849-1) or safety integrity level (IEC 62061, IEC 61508), with validation and documentation. |
| **Restart behavior** | The PLC program must not restart motion automatically after power loss or after an emergency stop reset. |
| **Fail-safe wiring** | Stop and interlock inputs use normally closed contacts, so a broken wire or lost power reads as a stop. |
| **I/O protection** | Output and sensor circuits are fused or protected to match the conductor and device ratings. |
| **Surge protection** | Surge protective devices protect power and signal entry points. Safety interlock circuits may require them. |
| **Marking and documentation** | I/O addresses, device tags, and wire numbers match the schematics and the PLC program documentation. |
| **Network and security cabling** | Wiring methods follow Articles 725, 770, and 800 and NFPA 79 wiring rules. |

**Example: stop-dominant motor control with no automatic restart (IEC 61131-3 Structured Text)**

This function block shows the control behavior that NFPA 79 expects of standard logic: stop dominance, fail-safe stop input, and no retained run state after power loss. It is a standard-control example only. The emergency stop and safety functions of a real machine are implemented in hardwired circuits or in a safety-rated device.

```iecst
FUNCTION_BLOCK FB_MotorStartStop
VAR_INPUT
    StartPB   : BOOL;   // N.O. start pushbutton: TRUE = pressed
    StopOK    : BOOL;   // N.C. stop pushbutton: TRUE = not pressed and wiring intact
    SafetyOK  : BOOL;   // feedback from the hardwired safety relay (monitoring only)
    FaultOK   : BOOL;   // TRUE = no overload, drive, or protection fault
END_VAR
VAR_OUTPUT
    RunCmd    : BOOL;   // to the motor controller through an output or interposing relay
END_VAR
VAR
    RunLatch   : BOOL;  // not RETAIN: clears on every power-up or cold start
    StartRTrig : R_TRIG;
END_VAR

StartRTrig(CLK := StartPB);

// Stop-dominant seal-in: any loss of a permissive drops the latch.
IF NOT (StopOK AND SafetyOK AND FaultOK) THEN
    RunLatch := FALSE;
ELSIF StartRTrig.Q THEN
    RunLatch := TRUE;       // a new press is needed after any stop, fault, or power loss
END_IF;

RunCmd := RunLatch AND StopOK AND SafetyOK AND FaultOK;
END_FUNCTION_BLOCK
```

**Output**

| Condition | RunLatch | RunCmd |
| --- | --- | --- |
| Power-up, all permissives OK, no start pressed | FALSE | FALSE |
| Start pressed (new rising edge), all permissives OK | TRUE | TRUE |
| Stop pressed, or stop wire broken (StopOK = FALSE) | FALSE | FALSE |
| Stop released while still latched off | FALSE | FALSE until a new start edge |
| Safety relay drops out (SafetyOK = FALSE) | FALSE | FALSE |
| Power loss and restoration while running | FALSE after restart | FALSE until a new start edge |

**Notes:** A real design also handles a start pushbutton stuck closed or held during power-up (for example by requiring the start input to be seen FALSE before accepting a rising edge), and it reports the reason for each stop on the HMI. Behavior of retentive memory differs between PLC platforms, so confirm that the latch is non-retentive on the target controller [Unverified: platform-specific].

---

### Short-Circuit Current Rating in Practice

SCCR is the point where NEC Article 409, Article 670, NFPA 79, and UL 508A meet, and it is a frequent cause of failed inspections.

#### Available Fault Current

For a three-phase transformer, the full-load secondary current is:

$$I_{FL} = \frac{kVA \times 1000}{\sqrt{3}\, V_{LL}}$$

and the fault current at the secondary terminals, assuming an infinite (zero impedance) source, is:

$$I_{sc} = \frac{I_{FL}}{Z_{pu}}$$

where $Z_{pu}$ is the transformer impedance as a decimal (5.75% is 0.0575). Conductor impedance reduces the current at points farther from the transformer, and motor contribution can add to it. Utility source impedance lowers the value, so the infinite-bus figure is conservative. The available fault current at the machine supply point comes from the plant's short-circuit study.

**Example**

A 500 kVA, 480 V transformer with 5.75% impedance:

$$I_{FL} = \frac{500 \times 1000}{1.732 \times 480} = 601.4\ \text{A}, \qquad I_{sc} = \frac{601.4}{0.0575} \approx 10{,}459\ \text{A}$$

The available fault current at the transformer secondary is about 10.5 kA, so a panel installed close by needs an SCCR of at least that value.

#### Panel SCCR by the Weakest-Link Method

A panel's SCCR cannot exceed the lowest rating among its power circuit components, unless the components are protected by a tested current-limiting device or a tested combination that supports a higher value. UL 508A Supplement SB gives the assignment methods, including default ratings for components without marked values.

```python
import math

def transformer_fault_current(kva, v_ll, z_percent):
    """Return (full-load amps, infinite-bus fault amps) for a 3-phase transformer."""
    i_fl = kva * 1000.0 / (math.sqrt(3) * v_ll)
    return i_fl, i_fl / (z_percent / 100.0)

# Illustrative component ratings in kA. Use marked ratings or UL 508A SB values in real work.
components_ka = {
    "Main fused disconnect (Class J fuses)": 100.0,
    "Power distribution block": 10.0,
    "Branch breaker, 24 VDC supply": 10.0,
    "Motor starter (combination, tested)": 65.0,
    "VFD (unprotected input)": 5.0,
    "Terminal blocks": 10.0,
}

i_fl, i_sc = transformer_fault_current(500, 480, 5.75)
i_sc_ka = i_sc / 1000.0
sccr = min(components_ka.values())
weakest = [name for name, v in components_ka.items() if v == sccr]

print(f"Transformer full-load current : {i_fl:7.1f} A")
print(f"Available fault current (inf. bus): {i_sc_ka:6.2f} kA")
print(f"Panel SCCR (weakest link)     : {sccr:6.1f} kA -> {', '.join(weakest)}")
print("RESULT:", "PASS" if sccr >= i_sc_ka else "FAIL - raise SCCR or reduce fault current")
```

**Output (illustrative)**

```text
Transformer full-load current :   601.4 A
Available fault current (inf. bus):  10.46 kA
Panel SCCR (weakest link)     :    5.0 kA -> VFD (unprotected input)
RESULT: FAIL - raise SCCR or reduce fault current
```

**Remedies:** place current-limiting fuses or a manufacturer-tested breaker and drive combination ahead of the weak component, choose components with higher marked ratings, add impedance (a line reactor or a higher-impedance transformer, with a revised study), or reduce the available fault current at the source. The calculation and the method used must be documented, because NEC Article 409 requires that it be available to authorized people.

---

### NEC, NFPA 79, and IEC 60204-1 Compared

| Topic | NEC (with Articles 409 and 670) | NFPA 79 | IEC 60204-1 |
| --- | --- | --- | --- |
| Scope | Premises wiring, plus panel and machine articles | Machine electrical equipment from the supply connection | Machine electrical equipment (international) |
| Legal status | Adopted by law in most US jurisdictions | Applied by contract, insurers, customers, and some adoptions | Used for CE marking via harmonized EU standards, and contractually elsewhere |
| Conductor ampacity | NEC Table 310.16 | Machine wiring tables | IEC tables |
| Conductor colors | NEC rules for premises (grounded white or gray, EGC green) | Detailed machine color code (red AC control, blue DC control) | Black power, blue neutral, green-yellow PE, other colors for control by agreement |
| Emergency stop | Not specified in detail | Stop categories 0 and 1, red on yellow | Stop categories 0, 1, and 2 (the same family), with emergency stop and emergency switching off defined |
| Short-circuit rating | Required marking and installation rule (409, 670) | Required marking and design rule | Requires verification of short-circuit protection and conditions (marking practices differ) |
| Documentation | Wiring diagrams required by marking rules | Dedicated chapter | Dedicated clause |
| Testing | Not a design standard | Verification chapter | Verification clause with detailed test methods |
| Units | US customary | US customary | SI |

A machine meant for both markets is often designed to the stricter of the two for each item and documented with both marking sets. Where NFPA 79 and IEC 60204-1 differ (for example conductor colors, ampacity tables, or SCCR marking), the target market's code decides.

---

### Compliance Workflow

```mermaid
flowchart TD
    A["Define machine, site, and customer requirements"] --> B["Identify jurisdiction and edition of NEC and NFPA 79 in force"]
    B --> C["Select listing route: UL 508A panel, listed components, or field evaluation"]
    C --> D["Get available fault current at point of supply"]
    D --> E["Design power circuits: motors, OCPD, conductors, EGC, disconnect"]
    E --> F["Design control circuits: PLC, E-stop, safety, restart behavior, operator devices"]
    F --> G["Determine panel SCCR and select components to meet it"]
    G --> H{"SCCR at least equal to available fault current?"}
    H -- "No" --> I["Change components, add current limiting, or revise design"]
    I --> G
    H -- "Yes" --> J["Prepare drawings, nameplate data, labels, and calculations"]
    J --> K["Build panel and machine, label, and document"]
    K --> L["Test and verify: bonding, insulation, functional, safety"]
    L --> M{"All tests pass and records complete?"}
    M -- "No" --> N["Correct and retest"]
    N --> L
    M -- "Yes" --> O["Ship with documentation, nameplate, and test records"]
    O --> P["Installation: confirm supply, fault current, grounding, and working space"]
    P --> Q["AHJ inspection and acceptance"]
```

---

### Verification and Documentation Package

| Item | Why It Matters |
| --- | --- |
| Drawings at the as-built revision | Required for NFPA 79 documentation and NEC marking (diagram number) |
| Nameplate data sheet | Matches nameplate and supply requirements |
| SCCR calculation and method | Required to be available under NEC 409 |
| Short-circuit and overload coordination notes | Shows protective devices were selected within code limits |
| Listing or field evaluation records | Evidence for the AHJ |
| Test records (bonding, insulation, functional, safety) | Shows verification was done and by whom |
| Bill of materials with ratings | Ties each component to a listing and rating |
| Program and parameter backups with version | Supports restart behavior and safety validation records |
| Arc-flash and shock warning label data | Required labeling for energized work hazards |
| Operating and maintenance instructions | Required technical documentation |

---

### Design Checklist

| Area | Check |
| --- | --- |
| Applicability | Edition, jurisdiction, AHJ, and contract documents identified |
| Supply | Voltage, phase, frequency, and tolerance match the plant supply |
| Fault current | Available fault current obtained, SCCR determined, and SCCR at least equal to it |
| Disconnect | Type, rating, lockability, handle height, and door interlock confirmed |
| Supply conductors | Ampacity computed (125% largest motor plus others), and termination temperature checked |
| Motor circuits | Conductors, short-circuit protection, overload, and disconnect sized with the correct current source |
| Control power | Transformer or supply protected, grounding method defined, and Class 2 status documented |
| Grounding | EGC sized, PE bus provided, neutral not rebonded, and metal parts bonded |
| Stop and safety | Emergency stop and safety functions designed, hardwired or safety-rated, and validated |
| Restart | No hazardous automatic restart after power loss or emergency stop reset |
| Operator devices | Colors and labels follow the standard |
| Wiring | Wire types, sizes, colors, separation, and identification suit the standard |
| Hazardous locations | Classification identified and equipment marked suitably |
| Marking | Nameplate, warnings, device tags, and arc-flash labels applied |
| Documentation | Drawings, manuals, calculations, and test records complete |
| Testing | Bonding, insulation, dielectric (if required), and functional tests done and recorded |
| Installation | Working space, supply match, and fault current rechecked on site |

---

### Common Pitfalls

- **Panel SCCR below the available fault current:** the most frequent inspection failure. Cause: unrated or default-rated components, such as a VFD or terminal blocks, set the weakest link.
- **Using nameplate FLA to size conductors and short-circuit devices:** Article 430 uses table values for those jobs and nameplate values for overload protection.
- **Assuming NFPA 79 replaces the NEC:** the installation, plant supply, grounding electrode system, working space, and hazardous-location rules still come from the NEC.
- **Rebonding neutral to ground downstream:** this puts neutral current on the grounding system and enclosures.
- **Relying on PLC logic for emergency stop:** standard PLC outputs are not a safety stop path.
- **Retentive run bits:** the machine restarts after power loss, which violates restart requirements.
- **Wrong control wire colors or unlabeled wires:** this is easy to inspect and slow to fix in the field.
- **Treating a 24 V dc supply as Class 2 without checking its listing and power limit.**
- **No documentation of SCCR calculations or method.**
- **Out-of-date edition:** a design to one edition may not satisfy the edition the AHJ has adopted.
- **Field modifications without re-evaluation:** added drives, motors, or supplies change the SCCR, protection, and diagrams.
- **Missing or illegible nameplate and warning labels.**
- **Ignoring hazardous (classified) location boundaries when placing PLC equipment.**
- **Skipping tests or recording them incompletely.**

---

**Conclusion**

The NEC and NFPA 79 work as a pair. The NEC governs the electrical installation and sets rules for control panels (Article 409) and industrial machinery (Article 670). NFPA 79 governs how the machine's electrical equipment is designed, protected, grounded, controlled, marked, documented, and tested. For a PLC-based system, the practical points are the same on every project: determine which editions and approvals apply, find the available fault current and make the panel SCCR meet it, size motor and supply circuits with the correct current values, keep neutral and ground bonding correct, implement stop and safety functions with hardwired or safety-rated means, prevent hazardous restarts in the PLC program, label and document the machine, and test and record the results. Clause numbers, limits, and tables change between editions and jurisdictions, so every project should confirm the edition adopted by the AHJ and the requirements in the contract before design is frozen.

**Related Topics**

- UL 508A panel construction, component ratings, and SCCR determination
- Short-circuit and arc-flash studies and NFPA 70E
- Motor circuit design under NEC Article 430
- Hazardous (classified) location equipment and protection methods
- Machine safety standards (ISO 12100, ISO 13849-1, IEC 62061, IEC 61508)
- IEC 60204-1 and CE marking for machinery
- CSA C22.1 and C22.2 requirements for Canadian installations
- Control panel labeling, nameplate data, and technical documentation
- Surge protection and overvoltage protection for control systems
- Inspection, field evaluation, and AHJ acceptance processes
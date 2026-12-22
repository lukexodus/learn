## IEC 60204 Part 1 Electrical Equipment of Machines


### Overview

IEC 60204-1 is the international standard for the electrical, electronic, and programmable electronic equipment of machines. Its full title is *Safety of machinery – Electrical equipment of machines – Part 1: General requirements*. It is prepared by IEC Technical Committee 44 (Safety of machinery – Electrotechnical aspects). In Europe it is adopted by CENELEC as EN 60204-1.

The standard covers how the electrical equipment of a machine is supplied, protected, wired, controlled, marked, documented, and verified. It defines how supply disconnection, emergency stop, protective bonding, control circuit design, and electrical testing must be done so that people are protected from electrical hazards and from hazards caused by electrical control malfunction. It does **not** define how to design a safety function to a target reliability. That is the job of ISO 13849-1 (Performance Level, PL) and IEC 62061 (Safety Integrity Level, SIL).

For robotics and automation engineers, IEC 60204-1 applies to the electrical design of robot cells, robot controller cabinets, gantries, conveyors, end-of-arm tooling power, automated lines, and most automated machinery. It is the "electrical cabinet and wiring rulebook" that sits beside the functional safety standards.

**Key Points**

- The equipment covered by this part begins at the point where the supply connects to the machine's electrical equipment. Plant-level distribution upstream of that point is outside the scope. [iec](https://webstore.iec.ch/en/publication/71256)
- It is a generic (Type B) machinery safety standard in the ISO 12100 hierarchy. Machine-specific (Type C) standards, such as those for industrial robots, may add to or modify its requirements.
- It defines three stop categories (0, 1, 2), the emergency stop and emergency switching off functions, and the actuator colour conventions.
- It sets numeric environmental, supply-quality, bonding, insulation, and verification criteria.
- Safety-related control functions must meet ISO 13849-1 or IEC 62061 requirements. IEC 60204-1 points to those standards for the reliability of safety functions.
- Technical documentation and verification tests are mandatory parts of compliance, not optional extras.

### Edition and Status

The sixth edition (IEC 60204-1:2016 with Amendment 1:2021, published as a consolidated 6.1 version in September 2021) is listed as valid, and it superseded the fifth edition of 2009. This sixth edition cancelled and replaced the fifth edition of 2005. [iec](https://webstore.iec.ch/en/publication/1020)[iec](https://webstore.iec.ch/en/publication/71256)

The European and national adoptions are published separately:

- CENELEC approved the amendment text as EN 60204-1:2018/A1:2025 through the IEC-CENELEC parallel vote. [gov](https://normy.normoff.gov.sk/norma/140585/nahlad)
- National adoptions of EN 60204-1:2018 + A1:2025 are appearing, for example DIN EN 60204-1 (VDE 0113-1) of June 2026, with earlier DIN editions shown as withdrawn. [dinmedia](https://www.dinmedia.de/de/norm/din-en-60204-1/400530593)

[Unverified] A further IEC edition may be in preparation. Check TC 44 maintenance information and the status in your market before choosing a reference edition. Subclause numbers in this document follow the sixth edition. Verify them in the consolidated text before citing them in a compliance file.

### Related Parts of the Series

The series includes Part 11 for equipment above 1 000 V a.c. or 1 500 V d.c. and not exceeding 36 kV, Part 31 for sewing machines, and Part 33 for semiconductor fabrication equipment. Part 32 covers hoisting machines, with a 2023 edition listed. Part 1 is the general baseline. The particular parts add or modify requirements for specific machine families. [accuristech](https://store.accuristech.com/sa/subgroups/8065)[gov](https://normy.normoff.gov.sk/norma/140858/nahlad)

### Scope and Applicability

IEC 60204-1 applies to electrical, electronic, and programmable electronic equipment and systems for machines that are not portable by hand while working. This includes groups of machines working together in a coordinated way. Its voltage envelope is rated supply voltages up to 1 000 V a.c. or 1 500 V d.c. and frequencies up to 200 Hz. Above that, Part 11 applies.

What it covers:

- Supply connection, disconnection, and isolation
- Protection against electric shock, overcurrent, overheating, and supply disturbances
- Equipotential (protective) bonding
- Control circuits, control functions, and operator interface devices
- Controlgear, enclosures, conductors, cables, and wiring practices
- Motors and associated equipment, accessories, and lighting
- Marking, technical documentation, and verification

What is out of scope or handled elsewhere:

| Topic | Where It Is Handled |
| --- | --- |
| Reliability and architecture of safety functions | ISO 13849-1 (PL) or IEC 62061 (SIL) |
| Risk assessment and risk reduction method | ISO 12100 |
| Emergency stop function design principles | ISO 13850 |
| Machine-specific requirements | Type C standards (for example ISO 10218-1/-2 for industrial robots, ISO 3691-4 for driverless industrial trucks) |
| Explosive atmospheres | IEC 60079 series |
| Hand-held power tools | IEC 62841 series |
| Low-voltage switchgear assemblies | IEC 61439 series |
| Electrical installation of the building or plant | IEC 60364 series |

### Role in the Regulatory and Standards Landscape

**Standards hierarchy.** In the ISO 12100 structure, Type A standards give basic concepts, Type B standards cover generic safety aspects or safeguards, and Type C standards address a specific machine type. IEC 60204-1 is a Type B standard. If a Type C standard covers the machine and differs from it, the Type C requirement generally takes precedence for that machine.

**EU law.** Under the Machinery Directive 2006/42/EC, EN 60204-1 is a harmonized standard. Applying a harmonized standard cited in the Official Journal gives a presumption of conformity with the corresponding essential health and safety requirements, including those on electrical hazards. The Machinery Regulation (EU) 2023/1230 is scheduled to replace the Directive from 20 January 2027. [Unverified] Confirm the citation status of the harmonized standards under the Regulation in the Official Journal for your date of placing on the market.

**Other regions.** In North America, NFPA 79 (Electrical Standard for Industrial Machinery) and UL 508A (industrial control panels) address similar ground with different requirements. Do not assume equivalence. Many robot and machine builders design to both and document the deltas.

**Related functional safety standards.** Several standards complete the picture. IEC 62061 is the machinery sector standard for functional safety (SIL-based). An amendment (Amendment 2) to IEC 62061 appears with a 2026 date in standards listings. ISO 13849-1 is the PL-based standard, and IEC 61800-5-2 defines safety functions of power drive systems (PDS), such as Safe Torque Off (STO). [accuristech](https://store.accuristech.com/ashrae/subgroups/26441)

### Document Structure

| Clause | Topic |
| --- | --- |
| 1 to 3 | Scope, normative references, terms and definitions |
| 4 | General requirements: supply, physical environment, EMC, transport and storage |
| 5 | Incoming supply terminations, disconnecting and switching-off devices |
| 6 | Protection against electric shock |
| 7 | Protection of equipment: overcurrent, overload, abnormal temperature, supply loss and restoration |
| 8 | Equipotential bonding |
| 9 | Control circuits and control functions |
| 10 | Operator interface and machine-mounted control devices |
| 11 | Controlgear: location, mounting, enclosures |
| 12 | Conductors and cables |
| 13 | Wiring practices |
| 14 | Electric motors and associated equipment |
| 15 | Accessories and lighting |
| 16 | Marking, warning signs, and item identification |
| 17 | Technical documentation |
| 18 | Verification |
| Annexes | Including an enquiry form for the electrical equipment, guidance on conductor sizing, and an explanation of emergency operation functions [verify annex lettering] |

(svg_diagram) The figure below shows a typical machine electrical architecture and the clause areas that govern each element.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" role="img" aria-label="Typical machine electrical architecture (svg_diagram)">
<title>Typical Machine Electrical Architecture (svg_diagram)</title>
<rect width="800" height="370" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Typical Machine Electrical Architecture (svg_diagram)</text>
<text x="400" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power path (top row) and control path (bottom row)</text>
<rect x="20" y="80" width="130" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="85" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Supply</text>
<text x="85" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TN-S, 400 V a.c.</text>
<rect x="170" y="80" width="130" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="235" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Supply disconnect</text>
<text x="235" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">lockable OFF/ON</text>
<rect x="320" y="80" width="130" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="385" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Short-circuit and</text>
<text x="385" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">overload protection</text>
<rect x="470" y="80" width="130" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="535" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Servo drives</text>
<text x="535" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">with STO function</text>
<rect x="620" y="80" width="130" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="685" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Motors</text>
<text x="685" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and brakes</text>
<rect x="320" y="190" width="130" height="50" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="385" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control supply</text>
<text x="385" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">24 V d.c. (PELV)</text>
<rect x="470" y="190" width="130" height="50" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="535" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety logic</text>
<text x="535" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">relay or safety PLC</text>
<rect x="620" y="190" width="130" height="50" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="685" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">E-stop, interlocks,</text>
<text x="685" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">enabling device</text>
<line x1="150" y1="105" x2="168" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="300" y1="105" x2="318" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="450" y1="105" x2="468" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="600" y1="105" x2="618" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="385" y1="130" x2="385" y2="188" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="450" y1="215" x2="468" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="620" y1="215" x2="602" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="535" y1="190" x2="535" y2="132" stroke="#333333" stroke-width="1.5" marker-end="url(#marr)" />
<line x1="20" y1="300" x2="760" y2="300" stroke="#2e7d32" stroke-width="3" />
<line x1="85" y1="130" x2="85" y2="300" stroke="#2e7d32" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="385" y1="240" x2="385" y2="300" stroke="#2e7d32" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="535" y1="240" x2="535" y2="300" stroke="#2e7d32" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="685" y1="240" x2="685" y2="300" stroke="#2e7d32" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="400" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Protective bonding circuit (PE) connects all exposed conductive parts</text>
<text x="400" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Solid arrows: power or signal flow. Dashed lines: protective bonding connections.</text>
</svg>

### General Requirements (Clause 4)

#### Supply Conditions

The equipment must work correctly under the supply quality that the standard assumes. The commonly cited a.c. limits are:

| Parameter | Typical Assumed Range |
| --- | --- |
| Steady-state voltage | 0.9 to 1.1 of nominal |
| Frequency | 0.99 to 1.01 of nominal continuously, 0.98 to 1.02 for short periods |
| Harmonic distortion | Total harmonic voltage up to 10 % of the r.m.s. voltage for the 2nd to 5th harmonics, with a further allowance for the 6th to 30th |
| Voltage interruption | Supply interrupted or at zero for no more than 3 ms at any point of the cycle, with at least 1 s between events |
| Voltage dip | Not exceeding 20 % of the peak supply voltage for more than one cycle, with at least 1 s between events |

[Unverified] These figures are summarized from the sixth edition. Confirm exact values and the d.c. supply limits in the clause text, and in any user-supplier agreement that tightens them.

#### Physical Environment and Operating Conditions

| Condition | Standard Assumption (unless agreed otherwise) |
| --- | --- |
| Ambient temperature in operation | +5 °C to +40 °C |
| Humidity | Not exceeding 50 % at +40 °C, with higher relative humidity allowed at lower temperatures |
| Altitude | Up to 1 000 m above sea level |
| Transport and storage temperature | −25 °C to +55 °C, and up to +70 °C for periods not exceeding 24 h |
| EMC | Equipment must operate in its intended electromagnetic environment without causing disturbance above the allowed levels |
| Contaminants and radiation | Equipment is selected for the actual environment, including dust, coolant, chemicals, vibration, and shock |

If a robot cell is installed in a hot foundry, at altitude, or in a washdown zone, the electrical components must be derated or selected for those conditions. The user and supplier agree on them through the enquiry form.

### Supply Connection and Disconnection (Clause 5)

- **Incoming supply terminations.** Each incoming supply must terminate at the supply disconnecting device where practicable. A separate terminal marked PE must be provided for the external protective conductor.
- **Neutral conductor.** If a neutral is used, it must be separate from the protective conductor inside the equipment and insulated accordingly. There is no PEN terminal inside the machine, so the equipment is designed for TN-S style internal separation.
- **Supply disconnecting device.** Each incoming supply must have a manually operated disconnecting device. The principal requirements are:
  - It isolates the electrical equipment from the supply, and has one OFF and one ON position with clear markings (O and I).
  - It can be locked in the OFF position (for example with a padlock) for lockout during maintenance.
  - Suitable device types include a disconnector (IEC 60947-3), a circuit-breaker suitable for isolation (IEC 60947-2), and, for small loads within the limits stated in the standard, a plug and socket combination.
  - Its handle is typically black or grey. If it also serves as an emergency switching-off device, it uses a red handle on a yellow background.
- **Devices for removal of power to prevent unexpected start-up.** Additional isolation provisions may be needed for maintenance tasks that are performed with power removed.
- **Excepted circuits.** Some circuits may remain live when the disconnector is OFF (for example, lighting, test sockets, or PLC memory supplies). They must be separated and identified, typically by orange conductors and a warning.

### Protection Against Electric Shock (Clause 6)

IEC 60204-1 requires both **basic protection** (against direct contact with live parts) and **fault protection** (against indirect contact when basic insulation fails).

**Basic protection** is typically provided by enclosures (with a minimum degree of protection for accessible surfaces) or by insulation of live parts. Doors that give access to live parts without a tool or key must be interlocked with the disconnecting device, or the live parts must be protected to at least a finger-safe degree (IP2X). Interlock defeat provisions are allowed for qualified persons under defined conditions.

**Fault protection** commonly uses automatic disconnection of the supply. For a TN system, the condition is:

$$Z_s \cdot I_a \le U_0$$

Here $Z_s$ is the fault loop impedance, $I_a$ is the current that makes the protective device disconnect within the required time, and $U_0$ is the nominal phase-to-earth voltage. [Unverified] The maximum disconnection time to apply in the standard is stated in the verification and annex text. Check it for your supply system.

PELV (Protective Extra-Low Voltage) circuits are the usual means of fault protection for control circuits. The PELV supply must be separated from the mains by a safety isolating transformer or equivalent source.

**Protection against residual voltage.** Live parts with a residual voltage above 60 V after disconnection must be discharged to 60 V or below within 5 s. Components that store very little charge (the standard sets a charge threshold of 60 µC) are exempt. Where the function of the equipment prevents quick discharge, a warning sign and, where appropriate, a means for measuring or discharging are required. [Unverified] Confirm the exact thresholds and the exceptions for plug-and-socket cases in the clause text.

For drives with large DC-link capacitors, the drive manufacturer's stated discharge time and warning requirements must be reflected on the machine.

### Protection of Equipment (Clause 7)

| Protection | Requirement Summary |
| --- | --- |
| Overcurrent | Short-circuit and overload protection for power circuits, control circuits, and conductors. Protection devices must have an adequate breaking capacity at the point of installation. |
| Motor overload | Overload protection for each motor above 0.5 kW. Motors with automatic restart require extra care. |
| Abnormal temperature | Protection where overheating can occur, such as thermistors or thermal sensors in motors and heaters. |
| Supply interruption or voltage reduction | Equipment must not restart unexpectedly or become unsafe when supply returns, and it must stop safely if under-voltage creates a hazard. |
| Motor overspeed | Protection where overspeed would cause a hazard, typically via drive limits or additional monitoring. |
| Earth fault and residual current | Additional protection where required by the earthing system or risk. |
| Phase sequence | Protection where wrong phase sequence would cause a hazard, for example reverse rotation of a pump or fan. |
| Overvoltage | Surge protection where lightning or switching surges are a concern. |
| Short-circuit current rating | The sixth edition emphasizes short-circuit current rating (SCCR), which the equipment's marking and the protection design need to address. [iteh](https://standards.iteh.ai/catalog/standards/iec/ce9c4b09-1552-4cae-a57f-b1652e9052ea/iec-60204-1-2016) |

The available short-circuit current at the supply point must be compared with the rating of the equipment. The user supplies the available fault current. The machine builder marks the equipment with the rating it can withstand.

### Equipotential Bonding (Clause 8)

The protective bonding circuit connects all exposed conductive parts of the machine and the electrical equipment to the incoming PE terminal. It includes the PE terminal, protective conductors, and the conductive structural parts used as bonding paths.

**Minimum protective conductor size.** For copper protective conductors related to the phase conductor cross-section $S$ in mm²:

| Phase Conductor $S$ (mm²) | Minimum Protective Conductor (mm², copper) |
| --- | --- |
| $S \le 16$ | $S$ |
| $16 < S \le 35$ | 16 |
| $S > 35$ | $S/2$ |

**High leakage current.** When the touch current in the protective conductor can exceed 10 mA a.c. or d.c. (typical with many drives with EMC filters), the standard requires enhanced protective bonding, such as a larger protective conductor (the standard specifies a minimum cross-section) or a duplicated conductor, and requires a warning marking. [Unverified] Verify the exact minimum cross-section and clause in the text.

**Functional bonding** (for EMC and signal reference) is distinct from protective bonding. A functional bond must never be the only protective path.

### Control Circuits and Control Functions (Clause 9)

#### Control Circuits

- Control circuits are normally supplied through a control transformer with separate windings, or from an isolated power supply.
- The nominal control circuit voltage is limited. [Unverified] For a.c. the upper bound is 277 V, and many designs use 24 V d.c. for PELV.
- Control circuit conductors and devices must be protected against overcurrent.

#### Stop Functions and Categories

The standard defines three stop categories. The choice is made by risk assessment, and Category 0 and 1 stops must operate regardless of the operating mode.

| Category | Definition | Typical Implementation |
| --- | --- | --- |
| 0 | Uncontrolled stop by immediate removal of power to the machine actuators, or by mechanical disconnection | Contactors de-energized, or a drive Safe Torque Off (STO) with brake engagement |
| 1 | Controlled stop with power available to the actuators to reach standstill, then power removed | Drive ramps down (a safe stop 1 style function), then STO |
| 2 | Controlled stop with power left available to the actuators | Drive holds position under monitoring (a safe stop 2 or safe operating stop style function) |

Stop functions override related start functions. Emergency stop must be Category 0 or Category 1. The sixth edition recognizes a power drive system with an STO function conforming to IEC 61800-5-2 as a means to achieve a Category 0 stop, where the required PL or SIL is met. [Unverified] Check the exact wording on permitted components for Category 0 in the clause text.

```mermaid
flowchart TD
    A["Hazard analysis (ISO 12100)"] --> B{"Can motion produce a hazard when stopped abruptly?"}
    B -- "No" --> C["Stop Category 0: immediate removal of power (STO)"]
    B -- "Yes" --> D{"Is controlled deceleration required to avoid a hazard?"}
    D -- "Yes" --> E["Stop Category 1: controlled stop, then remove power"]
    D -- "No, but position or load holding is needed" --> F["Stop Category 2: controlled stop, power remains available"]
    C --> G["Emergency stop allowed (Category 0 or 1 only)"]
    E --> G
    F --> H["Not allowed as the emergency stop function"]
```

#### Emergency Operations

The standard distinguishes two emergency functions:

| Function | Purpose | Typical Use |
| --- | --- | --- |
| Emergency stop | Stop hazardous motion as quickly as possible | Almost all machines, including robot cells |
| Emergency switching off | Remove electrical energy where there is a risk of electric shock or another electrical hazard | Cases with accessible live parts, collector wires, or large energy sources |

Key emergency stop requirements:

- It must be available and functional at all times, regardless of the operating mode.
- Resetting the emergency stop device must not restart the machine. A separate, deliberate restart command is needed.
- It is a complementary protective measure, not a substitute for guarding or other primary protective measures.
- The device design (mushroom push-button, wire, bar, or foot pedal without guard) must allow quick actuation. The design principles are in ISO 13850.

#### Operating Modes and Special Control Devices

- **Operating modes** (automatic, manual, setup, teach) must be selected deliberately. The selection must not itself start a motion, and safety-related functions must remain effective in all modes.
- **Hold-to-run** controls require continuous actuation for the hazardous motion to continue.
- **Enabling devices** (typically three-position switches) allow motion only when held in the middle position. Releasing the switch or squeezing it fully (panic) must stop the motion.
- **Two-hand control** requires simultaneous use of both hands. Detailed requirements are in ISO 13851.
- **Cableless (wireless) control.** There are requirements for loss of communication, limiting control to the intended machine, and stop functions. [Unverified] The subclause is in clause 9.2 of the sixth edition. Confirm the number.

#### Protective Interlocks and Failure Behavior

- Restoring (closing) an interlocked guard must not by itself restart the hazardous machine function.
- The control system must minimize risk in the event of failure, using measures such as proven circuit techniques, redundancy, diversity, and functional tests.
- Earth faults, voltage interruptions, and loss of circuit continuity must not cause an unintended start or prevent a stop. Typical measures are to switch both poles or use earth-fault monitoring in d.c. control circuits.
- Safety functions such as STO and emergency stop that are implemented by control systems and power drive systems are a primary application area of the standard. Programmable electronics used for safety functions must satisfy ISO 13849-1 or IEC 62061 requirements. [iteh](https://standards.iteh.ai/catalog/standards/iec/ce9c4b09-1552-4cae-a57f-b1652e9052ea/iec-60204-1-2016)

### Operator Interface Devices (Clause 10)

#### Colours of Push-Button Actuators

| Colour | Meaning | Typical Use |
| --- | --- | --- |
| Red | Emergency | Emergency stop, emergency switching off |
| Yellow | Abnormal condition | Intervention to suppress an abnormal condition |
| Green | Normal condition | Initiate normal conditions (with start also allowed in white, grey, or black) |
| Blue | Mandatory action | Reset or a required action |
| White, grey, black | No specific meaning | General functions, except emergency devices |

Preferred colours for common functions: Start/On is white (preferred), grey, black, or green. Stop/Off is black (preferred), grey, or white. Red is permitted for Stop/Off, but it should not be used close to emergency devices, to avoid confusion.

#### Colours of Indicator Lights

| Colour | Meaning |
| --- | --- |
| Red | Emergency, a hazardous condition requiring immediate action |
| Yellow | Abnormal condition, approaching a critical state |
| Blue | Mandatory action required |
| Green | Normal condition |
| White | Neutral or other conditions |

#### Emergency Stop Devices

- The actuator is red. The background is yellow where practicable.
- The device is placed so it is quickly accessible at each operator control station and at other locations where needed.
- The device must latch and require a deliberate action to reset.

### Controlgear, Conductors, and Wiring (Clauses 11 to 13)

**Location and enclosures.**

- Controlgear is mounted for access, maintenance, and protection against ingress and mechanical damage.
- Enclosures are selected for the required IP degree of protection (IEC 60529) and, where relevant, the NEMA or UL type.
- Enclosure doors and openings must preserve the protection class.

**Conductors and cables.**

- Copper conductors are normally used. Aluminium needs special care.
- Current-carrying capacity depends on the installation method and ambient temperature, with derating at higher temperatures.
- Voltage drop from the supply point to the load in normal service should not exceed 5 % of the nominal voltage. The formula for a three-phase circuit (neglecting reactance) is:

$$\Delta V \approx \sqrt{3} \cdot I \cdot R_{cond}, \quad R_{cond} = \frac{\rho L}{A}$$

- Flexible cables designed for continuous flexing must be used for moving parts such as robot arms. The bend radius, strain relief, and cable guidance (drag chains or dress packs) must suit the motion profile.

**Conductor colours** (clause 13 identification):

| Circuit | Colour |
| --- | --- |
| Protective conductor | Green-yellow |
| Neutral | Light blue |
| a.c. and d.c. power circuits | Black |
| a.c. control circuits | Red |
| d.c. control circuits | Blue |
| Excepted circuits that remain live when the disconnector is OFF | Orange |

Terminals and wires are identified to match the circuit diagrams. Wiring routes keep power and sensitive signal cables separated for EMC.

### Motors, Accessories, and Marking (Clauses 14 to 16)

- Motors and their protective devices, brakes, and encoders are selected for the duty and environment. Motor protection includes overload and overtemperature measures.
- Accessories, such as socket outlets and local lighting, have limits on voltage and separate protection. Local machine lighting should be supplied at low voltage, with the maximum value set in the standard.
- Warning signs (for example for electric shock, residual voltage, or automatic restart), functional identification of devices, and equipment nameplates are mandatory. The nameplate shows information such as the supplier name, serial number, rated voltage, number of phases, frequency, full-load current, and short-circuit current rating.

### Technical Documentation (Clause 17)

The machine builder must supply the documentation needed to install, operate, and maintain the electrical equipment:

| Document | Content |
| --- | --- |
| Installation diagram | Where devices and cables are located, supply connection data |
| Block (system) diagrams and function diagrams | System overview and functional relationships |
| Circuit diagrams | Complete schematics with consistent item designations, using graphical symbols (IEC 60617) and a reference designation system (IEC 81346-1) |
| Operating manual | Operating procedures, modes, and emergency procedures |
| Maintenance manual | Maintenance, adjustment, and test procedures, including periodic functional testing of safety functions |
| Parts list | Items with type, ratings, and supplier data |

Documentation must be consistent across documents, use consistent identifiers, and be maintained under revision control. For a robotics project, that includes the software and parameter versions for drive and safety configuration, as these affect the safety behavior that the electrical documentation describes.

### Verification (Clause 18)

Verification confirms that the delivered equipment matches the documentation and the standard. The typical checks, with example criteria, are:

| Verification | Purpose | Typical Criterion |
| --- | --- | --- |
| Conformance to technical documentation | Confirm the as-built equipment matches the documents | Documented deviations only |
| Continuity of the protective bonding circuit | Confirm all exposed parts are connected | Low resistance, with the allowable voltage drop dependent on conductor size |
| Fault loop impedance and protective device operation | Confirm automatic disconnection under fault | $Z_s \cdot I_a \le U_0$, or equivalent methods |
| Insulation resistance | Confirm insulation of power circuits | At least 1 MΩ measured at 500 V d.c. between power circuit conductors and the protective bonding circuit |
| Voltage test | Confirm dielectric strength | Test voltage of twice the rated supply voltage or 1 000 V, whichever is greater [verify duration and exceptions] |
| Protection against residual voltage | Confirm discharge times | Within 5 s to 60 V or less, or warning provided |
| Functional tests | Confirm correct operation of controls and safety functions, including emergency stop and interlocks | All specified functions pass |
| Retesting | After modification or repair | Repeat the affected tests |

Verification results are recorded in a test report that is part of the technical file. Sensitive electronic equipment, such as drives, is typically disconnected or protected during insulation and voltage tests in line with the manufacturer's instructions.

### Worked Example: Robot Cell Cabinet Design Checks

A robot cell is supplied from a 400 V three-phase TN-S system (phase-to-earth voltage 230 V). The cabinet uses a 16 A circuit with a 4 mm² copper cable run of 25 m to a servo drive group. The drives have a DC-link capacitance of 2000 µF at 565 V d.c. (the rectified peak of a 400 V supply). The engineer needs to check protective conductor sizing, maximum loop impedance, voltage drop, and bleeder discharge against the 5 s and 60 V criteria.

The discharge condition follows an RC decay:

$$V(t) = V_0 e^{-t/RC} \;\Rightarrow\; R_{max} = \frac{t_{max}}{C \ln(V_0 / V_{safe})}$$

```python
import math

def pe_min_area_mm2(phase_mm2: float) -> float:
    """Minimum copper protective conductor area for a given phase conductor area."""
    if phase_mm2 <= 16:
        return phase_mm2
    if phase_mm2 <= 35:
        return 16.0
    return phase_mm2 / 2.0

def max_loop_impedance_ohm(u0_v: float, trip_current_a: float) -> float:
    """Maximum fault loop impedance so that Zs * Ia <= U0."""
    return u0_v / trip_current_a

def voltage_drop_3ph_v(i_a: float, length_m: float, area_mm2: float,
                       rho_ohm_mm2_per_m: float = 0.0225) -> float:
    """Approximate 3-phase voltage drop, neglecting reactance, conservative copper resistivity."""
    r = rho_ohm_mm2_per_m * length_m / area_mm2
    return math.sqrt(3) * i_a * r

def max_bleeder_ohm(c_f: float, v0: float, v_safe: float = 60.0,
                    t_max_s: float = 5.0) -> float:
    """Largest discharge resistance that reaches v_safe within t_max_s."""
    return t_max_s / (c_f * math.log(v0 / v_safe))

if __name__ == "__main__":
    for s in (10, 25, 70):
        print(f"PE for {s} mm2 phase: {pe_min_area_mm2(s):.0f} mm2")

    # Magnetic trip upper bound: B curve 5 x In, C curve 10 x In
    print(f"Max Zs (B16, 80 A): {max_loop_impedance_ohm(230, 80):.2f} ohm")
    print(f"Max Zs (C32, 320 A): {max_loop_impedance_ohm(230, 320):.2f} ohm")

    dv = voltage_drop_3ph_v(16, 25, 4)
    print(f"Voltage drop: {dv:.2f} V ({100 * dv / 400:.2f} %)")

    c, v0 = 2000e-6, 565.0
    print(f"Stored charge: {c * v0:.2f} C -> discharge required")
    r = max_bleeder_ohm(c, v0)
    print(f"Max bleeder R: {r:.0f} ohm")
    print(f"Bleeder dissipation at 565 V: {v0**2 / r:.0f} W")
```

**Output**

```text
PE for 10 mm2 phase: 10 mm2
PE for 25 mm2 phase: 16 mm2
PE for 70 mm2 phase: 35 mm2
Max Zs (B16, 80 A): 2.88 ohm
Max Zs (C32, 320 A): 0.72 ohm
Voltage drop: 3.90 V (0.97 %)
Stored charge: 1.13 C -> discharge required
Max bleeder R: 1115 ohm
Bleeder dissipation at 565 V: 286 W
```

**Interpretation**

- The 25 mm² phase conductor needs at least a 16 mm² protective conductor, and a 70 mm² phase conductor needs 35 mm².
- The loop impedance limits depend strongly on the protective device. The C32 breaker with a 10 × In trip bound is much more demanding than the B16 breaker. The trip bound used is an assumption. Use the manufacturer's tripping characteristic for the real device.
- The 0.97 % voltage drop is well inside the 5 % guideline.
- A bleeder resistor sized to guarantee the 5 s discharge from 565 V would dissipate about 286 W if left connected continuously. This is why real drives use internal discharge circuits with manufacturer-stated discharge times, and why the standard allows a warning sign where fast discharge is impractical. The calculation shows the physics. It is not a design to copy.

These checks are part of the electrical design. The functional safety of the emergency stop and STO circuits must still be verified against ISO 13849-1 or IEC 62061.

### Compliance Workflow

```mermaid
flowchart TD
    A["Risk assessment and risk reduction (ISO 12100)"] --> B["Define electrical requirements and user-supplier agreement (enquiry form)"]
    B --> C["Electrical design to IEC 60204-1: supply, protection, bonding, control, interface"]
    A --> D["Define safety functions and required PL or SIL"]
    D --> E["Design and validate safety functions (ISO 13849-1 or IEC 62061)"]
    E --> C
    C --> F["Build, wiring, marking, documentation (clauses 11 to 17)"]
    F --> G["Verification tests (clause 18)"]
    G --> H{"All tests and documents conform?"}
    H -- "No" --> I["Correct design or build, retest"]
    I --> G
    H -- "Yes" --> J["Technical file and conformity declaration (for example CE marking)"]
```

### Robotics and Automation Considerations

- **Industrial robot cells.** The robot standard ISO 10218-2 sets requirements for robot systems and integration, and it points to IEC 60204-1 for the electrical equipment. [Unverified] Confirm the cross-references in the current ISO 10218 editions, since both parts were revised recently.
- **Teach pendants.** A three-position enabling device, an emergency stop, and a mode selector are standard. If the pendant is wireless, loss of link must cause a safe stop, and the pendant must only control the machine it is paired with.
- **Safe Torque Off in servo drives.** STO is the common implementation of a Category 0 stop. A Category 1 stop uses a ramp-down followed by STO. Their PL or SIL claims come from the drive's safety manual and the safety circuit architecture.
- **Collaborative applications.** The risk assessment may require speed and separation monitoring or power and force limiting. These are safety functions designed under the functional safety standards, and the electrical equipment must still comply with IEC 60204-1.
- **Mobile robots and AGVs.** Battery-powered driverless vehicles are usually governed by their own Type C standard (for example ISO 3691-4), with IEC 60204-1 applied where its scope fits. Batteries, chargers, and on-board bus systems carry additional requirements.
- **Software-defined robots.** A PC running ROS or a Linux stack is not a safety-rated controller. Safety functions are placed in certified hardware (safety relays, safety PLCs, drive safety modules) with the general-purpose compute outside the safety chain.
- **Cable management on moving axes.** Continuous-flex cables, minimum bend radii, strain relief, and shielding terminations should be defined in design, and inspected regularly, because wear in dress packs is a frequent cause of intermittent faults.
- **EMC.** Servo drives and switching power supplies are noise sources. Shielded motor cables, proper 360-degree shield terminations, filter placement, and separation of power from signal cables are all part of meeting the environmental and EMC provisions.

### Comparison With Related Standards

| Standard | Focus | Relationship to IEC 60204-1 |
| --- | --- | --- |
| ISO 12100 | Risk assessment and design principles for machinery | Defines the risk process that identifies the stop category and the safety functions |
| ISO 13849-1 | Safety-related control parts, Performance Level (PL a to e) | Defines the reliability and architecture for the safety functions that IEC 60204-1 requires |
| IEC 62061 | Functional safety of control systems for machinery, SIL 1 to 3 | Alternative to ISO 13849-1 for the same safety functions |
| IEC 61800-5-2 | Functional safety of power drive systems (STO, SS1, SS2, SLS) | Supplies the drive safety functions used for stop categories |
| ISO 13850 | Emergency stop function | Provides the design principles for the emergency stop device and function |
| IEC 60947 series | Low-voltage switchgear and controlgear | Provides the device standards for disconnectors, contactors, and breakers |
| IEC 60529 | IP degrees of protection | Used to specify enclosure ingress protection |
| IEC 61439 series | Low-voltage switchgear and controlgear assemblies | May apply to power distribution assemblies within the machine |
| NFPA 79 | North American industrial machinery electrical standard | Regional counterpart with differences |
| ISO 10218-1/-2 | Industrial robots and robot systems | Type C standard that refers to IEC 60204-1 for electrical equipment |

### Common Pitfalls

- Treating IEC 60204-1 as a substitute for the functional safety calculation. It requires safety functions but does not prove their PL or SIL.
- Using a Stop Category 2 stop for the emergency stop, which is not permitted.
- Allowing an emergency stop reset or a guard closing to restart the machine automatically.
- Colour coding errors: red buttons used for ordinary stop near an emergency stop, or conductors not following the colour code.
- No lockable supply disconnect, or a disconnect that is not clearly marked and accessible.
- Ignoring high touch current from drive EMC filters, leading to undersized protective conductors.
- Unchecked short-circuit current rating, with the available fault current at the site higher than the equipment rating.
- Not discharging DC-link capacitors, or missing residual voltage warnings.
- Mismatch between wiring, drawings, and software configuration, especially after commissioning changes.
- Skipping the retest after modification, or missing documentation updates.
- Assuming a PLC or general-purpose PC can serve as the emergency stop chain.
- Overlooking environmental limits such as temperature, humidity, altitude, or contamination when selecting equipment.

### Compliance Evidence Checklist

| Area | Evidence |
| --- | --- |
| Agreement | Completed enquiry form or user-supplier agreement covering supply, environment, and special requirements |
| Risk assessment | Risk assessment, stop category decisions, safety function list with required PL or SIL |
| Design | Circuit diagrams, installation diagram, block diagram, parts list, conductor and protection calculations |
| Supply and bonding | Disconnector selection and lockout provisions, protective conductor sizing, short-circuit current rating data |
| Safety functions | Safety function specifications and validation reports per ISO 13849-1 or IEC 62061, drive safety function data |
| Interface | Emergency stop, enabling device, operating mode, and colour code conformity |
| Marking | Nameplate, warning signs, functional identification |
| Manuals | Operating and maintenance manuals, including periodic test instructions |
| Verification | Test reports for bonding continuity, loop impedance, insulation, voltage tests, residual voltage, and functional tests |
| Regulatory | Technical file, declaration of conformity, and a current citation check for the harmonized standard |

**Conclusion**

IEC 60204-1 is the baseline electrical safety standard for machines, covering the path from the supply connection to the actuators and operator devices. Its main contributions are a disciplined approach to disconnection and isolation, protective bonding, emergency stop and stop categories, interface conventions, wiring and marking rules, documentation, and verification testing. It works alongside the risk assessment standard ISO 12100 and the functional safety standards ISO 13849-1 and IEC 62061, which provide the reliability evidence for safety functions. For robotic and automated systems, it provides the electrical foundation that Type C standards such as ISO 10218 and ISO 3691-4 build on. Teams should confirm the current edition and its regional status, and use the standard's own verification clause to produce auditable test evidence.

**Related Topics**

- ISO 12100 risk assessment and risk reduction
- ISO 13849-1 Performance Level determination and architectures (categories, MTTFd, DC, CCF)
- IEC 62061 SIL-based functional safety for machinery
- IEC 61800-5-2 drive safety functions (STO, SS1, SS2, SLS, SDI)
- ISO 13850 emergency stop and ISO 13851 two-hand control
- ISO 10218-1/-2 industrial robot safety and collaborative operation
- ISO 3691-4 driverless industrial trucks and AGV safety
- IEC 60204-11 for high-voltage machine equipment and the particular parts (31, 32, 33)
- EU Machinery Regulation (EU) 2023/1230 and harmonized standards
- NFPA 79 and UL 508A for North American compliance
- EMC design for drives and servo systems, shielding, and filtering
- Safe wireless control and wireless emergency stop design
- Lockout/tagout and energy isolation practices
- Short-circuit current rating (SCCR) calculation and marking
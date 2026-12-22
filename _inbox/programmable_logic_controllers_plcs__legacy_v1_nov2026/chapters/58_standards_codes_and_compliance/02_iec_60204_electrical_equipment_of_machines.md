## IEC 60204 Electrical Equipment of Machines


### Overview

IEC 60204 is the international standards series, prepared by IEC Technical Committee 44, that defines how the electrical, electronic, and programmable electronic equipment of machines must be designed, built, documented, and verified. Its main part is **IEC 60204-1 (General requirements)**. It is the primary reference for the design of PLC control panels, machine wiring, operator devices, emergency stop circuits, and acceptance testing on industrial machinery.

The standard covers equipment starting at the point where the supply connects to the machine's electrical equipment. It addresses these hazard areas:

- Electric shock
- Short-circuit, overload, and overheating damage
- Unexpected start-up and loss of control function
- Fire from electrical faults
- Electromagnetic disturbance affecting machine control
- Insufficient documentation and verification

**Key Points**

- It applies to machines, including groups of machines working together in a coordinated way, with supply voltages up to 1000 V AC or 1500 V DC and frequencies up to 200 Hz.
- It sets prescriptive requirements: disconnecting devices, protective bonding, control circuit design, colour coding, enclosure and wiring practice, marking, documentation, and verification tests.
- It does not define safety performance levels for safety-related control functions. Those come from ISO 13849-1 and IEC 62061, which IEC 60204-1 references.
- In the EU, the harmonised version (EN 60204-1) is used to demonstrate conformity with machinery safety legislation. Whether a particular edition gives a presumption of conformity depends on its listing in the Official Journal of the EU.

### Edition and Series Status

The current valid edition of Part 1 is the sixth edition consolidated with Amendment 1 (IEC 60204-1:2016+AMD1:2021, designated Edition 6.1), and a seventh edition is under development with a forecast publication date of April 2028. The European counterpart EN 60204-1:2018 was amended by EN 60204-1:2018/A1:2025, with national implementation required by 30 April 2026. Consolidated editions combining the EN base standard with the amendment appeared in German-speaking countries in mid-2026. [Share by email +2](https://webstore.iec.ch/en/publication/1020)

Publication forecasts and national adoption dates change, and clause numbering or wording can differ between editions and national versions. Always confirm the exact edition cited in the contract, the conformity declaration, or the applicable regulation.

| Part | Subject | Typical scope |
| --- | --- | --- |
| IEC 60204-1 | General requirements | Machines up to 1000 V AC / 1500 V DC |
| IEC 60204-11 | Requirements for HV equipment | Above 1000 V AC or 1500 V DC, not exceeding 36 kV |
| IEC 60204-31 | Particular safety and EMC requirements | Sewing machines, units, and systems |
| IEC 60204-32 | Requirements for hoisting machines | Cranes and hoists |
| IEC 60204-33 | Requirements for semiconductor fabrication equipment | Semiconductor manufacturing machinery |

### Relationship to Other Standards and Regulations

IEC 60204-1 sits inside a larger framework. The table shows how related standards divide the responsibilities.

| Standard / Regulation | Role relative to IEC 60204-1 |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles that determine which protective measures are needed |
| ISO 13849-1 / IEC 62061 | Required performance (Performance Level / SIL) of safety-related control functions, including those implemented in a safety PLC |
| ISO 13850 | Emergency stop function design principles |
| IEC 61131-2 | PLC equipment requirements and tests (environmental, EMC, electrical) |
| IEC 61439 | Low-voltage switchgear and controlgear assemblies |
| IEC 60947 series | Low-voltage switching devices (contactors, disconnectors, motor starters, pushbuttons) |
| IEC 60529 | Degrees of protection (IP code) for enclosures |
| IEC 61140 / IEC 60364 | Shock protection fundamentals and installation rules |
| IEC 61800-5-2 | Safety functions of power drive systems (Safe Torque Off, SS1, SS2) |
| IEC 61000-6-2 / 6-4 | EMC immunity and emission in industrial environments |
| EU Machinery Directive 2006/42/EC | Legal framework through which the harmonised EN 60204-1 is applied |
| EU Machinery Regulation (EU) 2023/1230 | Successor regulation, applying from 20 January 2027 |
| NFPA 79 | North American counterpart for industrial machinery electrical equipment |

### Core Concepts Refresher

- **Supply disconnecting device (isolator):** the lockable device that isolates the entire machine's electrical equipment from the supply.
- **Protective bonding circuit:** the assembly of protective conductors and conductive parts that connects exposed conductive parts to the earthing system for fault protection.
- **PELV (Protective Extra-Low Voltage):** an extra-low-voltage circuit that is earthed and safely separated from higher-voltage circuits. It is the standard basis for 24 V DC PLC control supplies.
- **Stop categories:** a classification of how the machine stops. The three categories are defined in a later section.
- **Excepted circuit:** a circuit that stays energised when the supply disconnecting device is open, for example a maintenance socket or interlocking circuit.
- **SCCR (short-circuit current rating):** the maximum prospective short-circuit current the electrical equipment can withstand and interrupt safely, which must be marked on the equipment.

### Structure of IEC 60204-1

The following overview follows the clause layout of the sixth edition. Subclause numbers can shift between editions.

| Clause | Title / Topic | Relevance to PLC panel design |
| --- | --- | --- |
| 1–3 | Scope, normative references, definitions | Establishes applicability |
| 4 | General requirements | Supply conditions, ambient conditions, EMC, transport and storage |
| 5 | Incoming supply terminations, disconnecting and switching-off devices | Main isolator, lockout, unexpected start-up prevention |
| 6 | Protection against electric shock | Enclosures, residual voltage, PELV |
| 7 | Protection of equipment | Overcurrent, overload, overtemperature, supply loss and restoration |
| 8 | Equipotential bonding | Protective bonding, high leakage current, functional bonding |
| 9 | Control circuits and control functions | Control voltages, stop functions, operating modes, interlocks, behavior under faults |
| 10 | Operator interface and machine-mounted control devices | Colours, markings, emergency stop devices, enabling devices |
| 11 | Controlgear: location, mounting, enclosures | Panel layout, accessibility, IP degrees |
| 12 | Conductors and cables | Sizing, voltage drop, flexible cables |
| 13 | Wiring practices | Colour coding, routing, terminations |
| 14 | Electric motors and associated equipment | Motor selection and protection |
| 15 | Accessories and lighting | Sockets, local lighting |
| 16 | Marking, warning signs, item identification | Nameplates, warning signs, device labelling |
| 17 | Technical documentation | Diagrams, manuals, parts list |
| 18 | Verification | Tests and inspections before delivery |

The informative and normative annexes cover shock protection methods, a user/supplier enquiry form, an example machine, conductor current-carrying capacity, explanatory notes on emergency functions, and a usage guide. Annex lettering may vary by edition.

### Machine Electrical Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" role="img" aria-label="Machine electrical architecture (svg_diagram)">
<title>Machine Electrical Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="20" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Machine Electrical Architecture (svg_diagram)</text>
<rect x="20" y="45" width="140" height="55" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="90" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply</text>
<text x="90" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">L1 L2 L3 N PE (4.3)</text>
<rect x="200" y="45" width="150" height="55" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="275" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply disconnect</text>
<text x="275" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">lockable OFF (5.3)</text>
<rect x="390" y="45" width="150" height="55" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="465" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Overcurrent protection</text>
<text x="465" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SCPD, SCCR (7.2)</text>
<line x1="160" y1="72" x2="198" y2="72" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="72" x2="388" y2="72" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="465" y1="100" x2="465" y2="130" stroke="#333333" stroke-width="2" />
<line x1="110" y1="130" x2="465" y2="130" stroke="#333333" stroke-width="2" />
<line x1="465" y1="130" x2="465" y2="168" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="110" y1="130" x2="110" y2="268" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="400" y="170" width="150" height="55" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="475" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Contactors / drives</text>
<text x="475" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">STO capable (9.2.2)</text>
<rect x="600" y="170" width="130" height="55" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="665" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Motors</text>
<text x="665" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(Clause 14)</text>
<line x1="550" y1="197" x2="598" y2="197" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="30" y="270" width="160" height="55" rx="6" fill="#efe8fe" stroke="#333333" />
<text x="110" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">24 V DC PELV supply</text>
<text x="110" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(6.4, 9.1)</text>
<rect x="230" y="270" width="110" height="55" rx="6" fill="#efe8fe" stroke="#333333" />
<text x="285" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC</text>
<text x="285" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IEC 61131-2</text>
<line x1="190" y1="297" x2="228" y2="297" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="380" y="270" width="150" height="55" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="455" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety relay / safety PLC</text>
<text x="455" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ISO 13849-1 (9.4)</text>
<rect x="580" y="270" width="150" height="55" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="655" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">E-stop, guard switches</text>
<text x="655" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(10.7)</text>
<line x1="580" y1="297" x2="532" y2="297" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="455" y1="270" x2="480" y2="227" stroke="#b00020" stroke-width="2.5" marker-end="url(#arr)" />
<text x="520" y="252" font-family="Arial, sans-serif" font-size="11" fill="#b00020">hardwired stop path</text>
<polyline points="285,270 285,246 430,246 430,227" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="300" y="240" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC run command (non-safety)</text>
<rect x="20" y="365" width="720" height="22" rx="4" fill="#cfe8a8" stroke="#333333" />
<text x="380" y="381" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Protective bonding circuit PE (Clause 8)</text>
</svg>

### Supply Conditions and Environment (Clause 4)

The standard assumes defined supply and environmental conditions. Equipment, including PLCs, must work correctly within them unless the user and supplier agree otherwise (Annex B).

**AC supply (typical limits)**

| Parameter | Typical limit |
| --- | --- |
| Steady-state voltage | 0.9 to 1.1 of nominal |
| Frequency | 0.99 to 1.01 of nominal continuously; 0.98 to 1.02 for a short time |
| Harmonic distortion | Not exceeding 10 % of the total RMS voltage between live conductors (2nd to 5th harmonic), 2 % (6th to 30th harmonic) |
| Voltage unbalance | Not exceeding 3 % of the positive sequence component |
| Voltage interruption | Up to 3 ms at any random time in the supply cycle, with at least 1 s between interruptions |
| Voltage dips | Not exceeding 20 % of peak supply for more than one cycle, with at least 1 s between dips |

**Physical environment (typical baseline)**

- Ambient temperature range is +5 °C to +40 °C.
- Relative humidity is limited to 50 % at +40 °C, with higher humidity permitted at lower temperatures (for example 90 % at +20 °C).
- Altitude is up to 1000 m above sea level.
- Equipment must also tolerate the expected contaminants, radiation, vibration, shock, and transport and storage conditions.

Values may differ between editions and when special agreements apply, so check the edition in use. For PLC panels, these conditions drive component derating (temperature and altitude), enclosure thermal design, and UPS or ride-through decisions.

**Electromagnetic compatibility (EMC).** Electrical equipment must not generate disturbances beyond acceptable limits, and it must operate under the disturbances expected in its environment. In practice this means:

- Choose PLCs, drives, and power supplies with industrial-environment EMC compliance (IEC 61000-6-2 immunity, IEC 61000-6-4 emissions).
- Segregate power, control, and signal cabling, and use shielded cables with correct shield termination.
- Use functional bonding to reduce high-frequency disturbance. Functional bonding does not replace protective bonding.

### Supply Disconnecting Device (Clause 5)

Each machine must have a supply disconnecting device that isolates all its electrical equipment from the supply. The main requirements are:

- It disconnects all live conductors of the supply.
- It has a single OFF position and a single ON position, clearly marked with the symbols **O** and **I**.
- Its contacts are visibly separated, or a position indicator shows OFF only when the contact gap is genuinely achieved.
- It has an external operating handle and can be locked in the OFF position (for example with padlocks) so maintenance personnel can protect themselves from unexpected re-energisation.
- Its breaking capacity can interrupt the stalled-motor current of the largest motor together with the full load of all other connected equipment.
- The handle is typically mounted between 0.6 m and 1.9 m above the servicing level, with 1.7 m the recommended upper limit.

Permitted device types include a switch-disconnector (utilisation category AC-23B or DC-23B), a disconnector with an auxiliary contact that forces the load switching devices to open before the main contacts separate, and a circuit breaker suitable for isolation. A plug/socket arrangement is also allowed for small machines (limited current and power ratings in the standard).

**Excepted circuits.** Certain circuits may remain energised when the supply disconnecting device is open, such as maintenance lighting, service sockets, undervoltage protection circuits, and interlocking circuits to other equipment. They need one of the following:

- Their own disconnecting device
- Clear marking and warning near the main disconnecting device
- Distinct wire identification (orange, see the wiring section)

### Protection Against Electric Shock (Clause 6)

The standard requires both **basic protection** (against direct contact with live parts) and **fault protection** (against indirect contact when insulation fails).

- **Basic protection by enclosure:** live parts inside enclosures must be protected to at least IP2X or IPXXB. Readily accessible top surfaces of enclosures must be protected to at least IP4X or IPXXD.
- **Protection by insulation:** insulation must withstand the mechanical, chemical, electrical, and thermal stresses expected in service.
- **Protection against residual voltage:** after disconnection, stored charge in capacitors (drive DC links, filters, power supplies) must decay to 60 V or less within 5 seconds. If this cannot be achieved, a warning and discharge delay information must be provided.
- **Fault protection:** achieved through measures such as automatic disconnection of supply (in TN, TT, or IT systems), double or reinforced insulation, electrical separation, or PELV.
- **PELV circuits:** nominal voltage must not exceed 30 V AC RMS, 42 V peak, or 60 V ripple-free DC. A PELV circuit requires safe separation from higher-voltage circuits and an earthed connection (for example, one pole or midpoint connected to the protective bonding circuit).

**Example**

A 24 V DC PLC supply fed from a double-insulated, isolating switch-mode power supply is typically implemented as PELV, with the 0 V pole connected to the protective bonding circuit at one defined point. Both the PLC and its field devices can then be treated as a low-risk circuit with respect to shock hazard.

### Protection of Equipment (Clause 7)

**Overcurrent protection (7.2).** Protective devices must be placed where the conductor cross-section decreases or a change in current-carrying capacity requires it. The following circuits each need protection:

- Supply conductors
- Power circuits
- Control circuits
- Socket outlets
- Lighting circuits
- Transformers

Overcurrent devices must have rated breaking capacity at least equal to the prospective short-circuit current at their point of installation. The equipment's short-circuit current rating (SCCR) must be marked and must be at least the prospective fault current at the supply terminals.

**Motor overload protection (7.3).** Motors rated above about 0.5 kW and any motor with a continuous duty cycle that could overheat must have overload protection (thermal relay, electronic motor protection, PTC thermistors, or drive-internal thermal model).

**Supply interruption, voltage reduction, and restoration (7.5).** When the supply is lost or drops, the equipment must not create a hazard by restarting uncontrolled when it returns. For PLC systems, this means:

- Run states and motion commands must not be stored in retentive memory in a way that causes an unexpected restart after power restoration.
- A fresh start command must be required for hazardous operations.
- The machine must be able to maintain safe conditions (for example, hold brakes applied) when undervoltage occurs.

Other protections in Clause 7 include abnormal temperature, motor overspeed, residual current devices where required, phase sequence, and overvoltage (lightning and switching surges).

**Example: voltage drop check.** The standard recommends limiting voltage drop from supply terminals to the load under normal operating conditions (typically 5 % of nominal voltage). For a three-phase circuit:

$$\Delta U \approx \sqrt{3} \cdot I \cdot L \cdot R' \cdot \cos\varphi$$

where $R'$ is the conductor resistance per metre at operating temperature, and reactance is neglected for small cross-sections.

Given a 400 V, 20 A motor feeder, 30 m of 2.5 mm² copper at about 70 °C ($R' \approx 8.25 \times 10^{-3}\ \Omega/\text{m}$), and $\cos\varphi = 0.85$:

$$\Delta U \approx 1.732 \times 20 \times 30 \times 0.00825 \times 0.85 \approx 7.3\ \text{V}$$



$$\frac{7.3}{400} \approx 1.8\ \% < 5\ \%$$

The voltage drop is acceptable, assuming the thermal and short-circuit requirements are also met.

### Equipotential Bonding (Clause 8)

**Protective bonding circuit.** All exposed conductive parts must be connected to the protective bonding circuit. The main rules are:

- The protective conductor cross-section follows the phase conductor size. For phase conductors up to 16 mm², the protective conductor equals the phase size. For phase conductors above 16 mm² and up to 35 mm², it is 16 mm². Above 35 mm², it is half the phase size.
- A protective conductor that is not part of a multicore cable has a minimum cross-section (typically 2.5 mm² Cu if mechanically protected, 4 mm² if not) as set out in the standard.
- No switching device or overcurrent device may be inserted in a protective conductor.
- Continuity must be maintained across hinged doors, panels, and removable parts, using dedicated bonding conductors rather than hinges.
- The external protective conductor terminal must be identified with the letters PE or the protective earth symbol, and the bi-colour green-yellow marking must be used for the protective conductor.

**Example**

| Phase conductor $S$ | Minimum protective conductor |
| --- | --- |
| 10 mm² | 10 mm² |
| 25 mm² | 16 mm² |
| 70 mm² | 35 mm² |

**High leakage current.** Equipment such as variable frequency drives and filters can produce high protective conductor currents. When the protective conductor current exceeds the threshold given in the standard (commonly 10 mA), additional measures apply, for example increased protective conductor cross-section, a duplicate protective conductor, or a dedicated connection with warning label. Confirm the thresholds in the edition applied.

**Functional bonding.** Used for EMC and signal integrity (for example, bonding mounting plates and cable shields). It supplements, and never replaces, protective bonding.

### Control Circuits and Control Functions (Clause 9)

This clause is the most relevant to PLC programmers and control designers.

#### Control Circuit Supply and Voltages

- Control circuits should be supplied by a transformer with separate windings (not an autotransformer) or a power supply providing isolation from the mains.
- AC control voltages are limited (the standard gives a maximum nominal value of 277 V at 50 Hz, with a corresponding limit for other frequencies). Lower voltages are preferred.
- DC control circuits at 24 V are typically PELV and are the usual choice for PLC I/O.
- Control circuits must have overcurrent protection sized for the conductors and devices they supply.

#### Stop Functions

The standard defines three **stop categories**. The category selected depends on risk assessment.

| Stop Category | Definition | Typical implementation |
| --- | --- | --- |
| 0 | Uncontrolled stop: immediate removal of power to the machine actuators | Opening a contactor, Safe Torque Off (STO) on a drive |
| 1 | Controlled stop with power available to the actuators to achieve the stop, then power removed once stopped | Drive-controlled deceleration followed by STO or contactor drop-out (SS1) |
| 2 | Controlled stop with power left available to the actuators | Drive ramp to standstill with position hold (SS2), no power removal |

Emergency stop must operate as either category 0 or category 1.

The general stop requirements state that category 0 stops must be achieved by removing power through electromechanical components and must not depend on non-safety electronic logic (hardware or software) or on commands transmitted over a communications network. [Inference] Safety-related electronic implementations (safety relays, safety PLCs, safe drive functions such as STO) are generally accepted when they meet the performance requirements of ISO 13849-1 or IEC 62061 under the clause on control functions in the event of failure. The exact wording on electromechanical versus safety-related electronic means differs between editions, so confirm it for the edition applied.

```mermaid
flowchart TD
    A["Stop or emergency event"] --> B{"Hazard from electric shock or fire?"}
    B -- "Yes" --> C["Emergency switching off: remove power with electromechanical switching devices"]
    B -- "No" --> D{"Hazardous machine motion?"}
    D -- "No" --> H["Normal stop: category 2 or 1 as designed"]
    D -- "Yes" --> E{"Can actuators be safely stopped by immediate power removal?"}
    E -- "Yes" --> F["Emergency stop category 0"]
    E -- "No" --> G["Emergency stop category 1: controlled stop, then power removal"]
    F --> I["Latch stop, require deliberate reset and separate start command"]
    G --> I
    C --> I
```

#### Emergency Operations

Two different emergency functions exist and must not be confused:

| Function | Purpose | Action |
| --- | --- | --- |
| **Emergency stop** | Stop hazardous motion as quickly as possible | Category 0 or 1 stop of the affected actuators |
| **Emergency switching off** | Remove electrical power to eliminate shock or fire hazards | Disconnect power through electromechanical devices |

Requirements for emergency stop include:

- It must override all other functions and all operating modes.
- The actuator must latch. Releasing it must not restart the machine, and resetting it must not by itself restart the machine. A separate deliberate start command is always required.
- Resetting is only possible by manual action at the location where the stop was initiated.
- Emergency stop devices must be dedicated hardware (palm or mushroom-head pushbutton, pull-wire, or pedal without guard) with direct opening action. Touch-screen soft buttons and standard PLC inputs alone are not acceptable as emergency stop devices.
- The actuator is red on a yellow background, positioned where it can be reached quickly from each operator station and wherever else the risk assessment requires.

#### Operating Modes and Suspension of Safety Functions

- When a machine has several operating modes (for example automatic, manual, setup), each mode must be selected by a mode selector that can be locked in each position (for example with a key or access code).
- Selecting a mode must not itself start the machine. A separate start command is required.
- Where a mode requires temporarily suspending a safety function or protective measure (for example setup with guards open), additional measures are required such as hold-to-run control, enabling devices, reduced speed, and limited motion range.
- A mode indication should be available to operators.

#### Interlocks and Reset Behaviour

- Reclosing or resetting an interlocking safeguard must not itself restart the machine.
- Interlocks must prevent contrary motions (for example forward and reverse contactors energised at the same time) and ensure correct sequencing of auxiliary functions.
- Exceeding operating limits (for example overtravel or overspeed) must be detected and acted upon.

#### Control Functions Under Failure

The standard requires that a single fault in the control system must not cause a hazardous situation. The risk reduction measures it lists include:

- Using proven circuit techniques and well-tried components
- Redundancy and diversity
- Functional tests
- De-energise-to-stop (fail-safe) principles
- Protection against unintended operation caused by earth faults, voltage interruptions, and loss of circuit continuity

Safety-related control functions implemented with programmable electronic systems must comply with ISO 13849-1 or IEC 62061, and their required performance is established through risk assessment.

**Practical implications for PLC circuit design**

- Wire stop and emergency stop contacts normally closed so a broken wire causes a stop.
- Connect output coils and loads to the earthed side of the control supply, and place switching contacts and PLC outputs on the live side. A short circuit to earth on the live side then trips the overcurrent device rather than energising a load.
- Use a PLC output only as a non-safety run permissive. Place the safety chain (safety relay or safety PLC outputs) in series with the contactors or drive STO.
- Monitor the status of the safety relay and the feedback contacts of contactors (mirror contacts) to detect welded contacts.

**Example**

Non-safety supervisory logic for a conveyor motor, written in IEC 61131-3 Structured Text. The safety chain is implemented separately in a safety relay and is not shown. This code illustrates fresh-start behaviour, mode change handling, and contactor feedback monitoring.

```pascal
PROGRAM ConveyorControl
VAR_INPUT
    PB_Start     : BOOL;  // NO contact, TRUE while pressed
    PB_Stop      : BOOL;  // NC contact, TRUE = not pressed and wiring intact
    PB_Reset     : BOOL;  // Fault reset pushbutton
    SafetyOK     : BOOL;  // Monitoring contact of safety relay, TRUE = safety circuit closed
    OverloadOK   : BOOL;  // Motor protection healthy
    ModeAuto     : BOOL;  // Mode selector: AUTO
    ModeSetup    : BOOL;  // Mode selector: SETUP
    K1_Feedback  : BOOL;  // Mirror/NC auxiliary contact of K1, TRUE = K1 released
END_VAR
VAR_OUTPUT
    K1_Command   : BOOL;  // Run permissive to contactor K1 (in series with safety chain)
    FaultLamp    : BOOL;
END_VAR
VAR
    Run            : BOOL;     // Non-retentive: cleared at power-up
    FaultLatched   : BOOL;
    StartArmed     : BOOL;     // Prevents start from a button held during power-up
    StartEdge      : R_TRIG;
    FeedbackTimer  : TON;
    ModeAutoPrev   : BOOL;
    ModeSetupPrev  : BOOL;
    ModeChanged    : BOOL;
END_VAR

// Allow start only after the start button has been released at least once
IF NOT PB_Start THEN
    StartArmed := TRUE;
END_IF;

StartEdge(CLK := PB_Start);

// Mode change detection: a mode change never starts the machine and drops the run state
ModeChanged := (ModeAuto <> ModeAutoPrev) OR (ModeSetup <> ModeSetupPrev);
ModeAutoPrev := ModeAuto;
ModeSetupPrev := ModeSetup;

// Contactor feedback plausibility: command and feedback must be opposite
FeedbackTimer(IN := (K1_Command = K1_Feedback), PT := T#500ms);
IF FeedbackTimer.Q THEN
    FaultLatched := TRUE;
END_IF;
IF PB_Reset AND NOT FeedbackTimer.Q THEN
    FaultLatched := FALSE;
END_IF;

// Run logic: any stop condition clears Run; a new start edge is always required
IF (NOT PB_Stop) OR (NOT SafetyOK) OR (NOT OverloadOK)
   OR FaultLatched OR ModeChanged THEN
    Run := FALSE;
ELSIF StartEdge.Q AND StartArmed AND ModeAuto AND (NOT ModeSetup) THEN
    Run := TRUE;
END_IF;

K1_Command := Run;
FaultLamp  := FaultLatched;
END_PROGRAM
```

**Output**

| Situation | Resulting behaviour |
| --- | --- |
| Supply restored after outage | `Run` is FALSE (non-retentive), so the motor does not restart without a new start command |
| Emergency stop reset while `Run` was previously TRUE | `Run` was already cleared when `SafetyOK` dropped, so the machine waits for a deliberate start |
| Start button held at power-up | `StartArmed` stays FALSE until the button is released, so no start occurs |
| Mode selector changed during operation | `Run` is cleared and a new start is required |
| K1 contact welded | Feedback mismatch after 500 ms latches a fault and blocks restart |
| Stop button wire broken | NC input reads FALSE, so `Run` is cleared |

This logic is not a safety function. The hazardous stop path remains in the hardwired or safety-rated chain. Behaviour on real hardware also depends on scan time, input filtering, and the PLC runtime's retention settings.

### Operator Interface and Control Devices (Clause 10)

**Pushbutton actuator colours**

| Colour | Meaning | Typical use |
| --- | --- | --- |
| RED | Emergency / stop or off | Emergency stop, Stop/Off |
| YELLOW | Abnormal condition | Intervention to suppress an abnormal condition |
| GREEN | Safe condition / start or on | Start/On (white, grey, or black also permitted) |
| BLUE | Mandatory action | Reset |
| WHITE | No specific meaning | Start/On (preferred), hold-to-run |
| GREY | No specific meaning | Start/On, Stop/Off |
| BLACK | No specific meaning | Stop/Off (preferred), start/on |

Red may be used for Stop/Off, but it must not be used near emergency devices where it could be confused with emergency stop.

**Indicator light colours**

| Colour | Meaning |
| --- | --- |
| RED | Emergency or hazardous condition requiring immediate action |
| YELLOW | Abnormal condition or impending critical condition |
| GREEN | Normal condition |
| BLUE | Condition requiring mandatory operator action |
| WHITE | Neutral or other information |

Flashing lights are used to draw attention or indicate a higher information priority. Because colours alone must not carry safety information, they are supplemented by labels or symbols.

**Other requirements**

- Start/On and Stop/Off devices use the symbols **I** and **O** where marked.
- Enabling devices (three-position) are used for hold-to-run or setup modes. They permit motion only in the middle position and stop on release or full-press (panic).
- Two-hand control devices follow the relevant standard (ISO 13851).
- Portable and pendant stations must include their own emergency stop and robust cabling or a defined wireless safeguard.
- Cableless (wireless) control must have clear identification of the controlled machine, automatic stop on loss of signal, and an emergency stop function.

### Controlgear: Location, Mounting, and Enclosures (Clause 11)

- Mount controlgear so it is accessible for operation, maintenance, and replacement. Terminals are typically at least 0.2 m above the servicing level, and handles or operating devices are typically between 0.4 m and 2.0 m above it (1.7 m recommended maximum).
- Separate or group circuits by voltage type and function. Provide thermal management (ventilation, filters, air conditioning) for heat-generating equipment.
- Degree of protection must suit the environment. Enclosures commonly used on factory floors are IP54 in general industrial areas and IP65 or higher in washdown or dusty environments.
- Doors giving access to live parts are typically no wider than 0.9 m, hinged on a vertical axis, and able to open at least 95°.
- Enclosure doors should require a key or tool to open unless interlocked with the supply disconnecting device.

### Conductors and Cables (Clause 12)

- Copper is the preferred conductor material. Aluminium is permitted only above a minimum cross-section (16 mm²).
- Select cross-section based on current-carrying capacity (installation method, ambient temperature, grouping), protection coordination, voltage drop, and mechanical strength. Annex D provides guidance.
- Use finely stranded flexible conductors for moving parts. Continuous flexing applications (cable carriers) need appropriate cables (typically class 6 conductors per IEC 60228).
- Minimum cross-sections depend on the circuit type and installation method. Use the standard's table for exact values.

### Wiring Practices (Clause 13)

**Conductor identification by colour.** Where colour coding is used for identification, the following are standard:

| Circuit | Colour |
| --- | --- |
| AC and DC power circuits (line conductors) | Black |
| AC control circuits | Red |
| DC control circuits | Blue |
| Excepted circuits (energised when main disconnect is open, supplied from external source) | Orange |
| Neutral conductor | Light blue |
| Protective conductor | Green-yellow (bi-colour, throughout its length) |

Colour use must be consistent across the machine. If light blue is used for the neutral, avoid confusion with blue DC control conductors by applying the colour consistently and using additional labels where needed.

**Other wiring practices**

- Run conductors from terminal to terminal without splices.
- Terminate only the number of conductors a terminal is designed to accept.
- Identify conductors and terminals according to the documentation.
- Segregate power cables from signal and communication cables for EMC.
- Provide strain relief, mechanical protection, and ingress protection at cable entries.
- Mark connection boxes and ducts, and keep spare capacity as needed for future modification.

### Marking, Warning Signs, and Item Identification (Clause 16)

- **Warning sign for electric shock:** required on enclosures containing live parts unless the enclosure can only be opened with a key or tool and carries other protection.
- **Functional identification:** controls, indicators, and devices are labelled according to their function in a way that matches the documentation.
- **Equipment nameplate** (typically on or near the supply disconnecting device) shows:
  - Supplier name or trademark
  - Certification mark (where applicable)
  - Serial number
  - Rated voltage, number of phases, and frequency
  - Full-load current at the supply terminals
  - Short-circuit current rating of the equipment
  - Main document number
- **Item identification:** each item carries a reference designation matching the diagrams (see the documentation section for the related reference-designation standards).

### Technical Documentation (Clause 17)

The documentation set typically contains:

| Document | Purpose |
| --- | --- |
| Installation diagram / installation information | Supply connection, foundations, ducts, cable routes |
| Overview (block) diagrams and function diagrams | Show the system structure and control functions |
| Circuit diagrams | Complete power and control schematics with terminal numbers, device references, and cross-references |
| Operating manual | Programming, operating, and safety instructions |
| Maintenance manual | Maintenance, adjustment, and repair guidance |
| Parts list | Component identification and ordering data |
| PLC program documentation | Annotated program listing, I/O assignment, and version identification as agreed |

Documents follow recognised conventions: IEC 60617 graphical symbols, IEC 81346 reference designation, IEC 61082 document preparation, and IEC 82079-1 instructions for use. For PLC systems, the I/O list should link each address to its device reference, terminal, wire number, and function so verification and fault finding are traceable.

### Verification (Clause 18)

Before delivery, the manufacturer must verify the electrical equipment. The expected sequence is:

```mermaid
flowchart TD
    A["Start verification"] --> B["Check compliance with technical documentation"]
    B --> C["Test 1: continuity of protective bonding circuit"]
    C --> D["Test 2: fault loop impedance and protective device check, where automatic disconnection is used"]
    D --> E["Insulation resistance test"]
    E --> F["Voltage withstand test"]
    F --> G["Residual voltage discharge check"]
    G --> H["Functional tests including emergency stop, interlocks, safety functions"]
    H --> I{"All results satisfactory?"}
    I -- "Yes" --> J["Record results and release equipment"]
    I -- "No" --> K["Correct fault and repeat affected tests"]
    K --> C
```

| Test | Purpose | Typical criteria |
| --- | --- | --- |
| Documentation check | Confirm the machine matches the diagrams | All items and wiring conform |
| Protective bonding continuity (Test 1) | Verify low-resistance connection of exposed parts | Measured values within the limits in the standard's table, using a low-voltage, high-current test method |
| Fault loop impedance (Test 2) | Confirm protective devices disconnect a fault in time | $Z_s \times I_a \le U_0$, where $I_a$ is the current causing disconnection within the required time (commonly 5 s for equipment), $U_0$ is the nominal phase-to-earth voltage |
| Insulation resistance | Check insulation integrity | Typically at least 1 MΩ at 500 V DC between power circuits and the protective bonding circuit (lower values allowed for items such as busbars and collector systems) |
| Voltage withstand | Dielectric strength | Typically twice rated supply voltage or 1000 V, whichever is greater, at supply frequency for a short duration |
| Residual voltage | Confirm stored energy decays safely | 60 V or less within 5 s |
| Functional test | Verify correct operation | Operation of controls, interlocks, emergency stop, mode selection, safety functions, and fault reactions |
| Retesting | After modification or repair | Repeat affected tests |

Consider the following during voltage and insulation tests:

- Components not designed to withstand the test voltage (PLC I/O modules, drive electronics, surge suppressors, EMC filters) may need to be disconnected for the test.
- Document any disconnected equipment and restore it before functional testing.
- Retest the circuit after reconnecting.

Test values, durations, and measuring methods differ between editions, so use the exact figures in the edition applied.

### Machine Builder Compliance Checklist for PLC Control Panels

| Area | Check | Clause |
| --- | --- | --- |
| Supply | Supply voltage, frequency, earthing system, and prospective fault current agreed and documented | 4, Annex B |
| Disconnect | Lockable disconnecting device, correct type and rating, operating handle height | 5 |
| Shock protection | IP2X/IPXXB inside, PELV for 24 V DC, discharge to 60 V or less within 5 s | 6 |
| Overcurrent | Protection for each circuit, SCCR at least prospective fault current | 7 |
| Bonding | Protective conductors sized, continuous across doors and plates, no switching devices in PE | 8 |
| Control supply | Isolated source, protected, control voltage within limits | 9.1 |
| Stop functions | Stop categories defined, emergency stop category 0 or 1, latched, no auto-restart | 9.2 |
| Modes | Lockable mode selector, mode change does not start machine | 9.2 |
| Fault behaviour | NC stop circuits, earth fault does not cause start, safety functions meet ISO 13849-1 / IEC 62061 | 9.4 |
| Operator devices | Colour and symbol conformity, emergency stop dedicated hardware | 10 |
| Panel design | Accessibility, thermal design, enclosure IP rating | 11 |
| Wiring | Cross-section and voltage drop, colour code, terminal-to-terminal routing | 12, 13 |
| Marking | Nameplate with SCCR, warning signs, device labels | 16 |
| Documentation | Complete set including PLC program and I/O list | 17 |
| Verification | All tests performed and recorded | 18 |

### Comparison with NFPA 79

The North American standard NFPA 79 covers similar scope but differs in several conventions. Always check the current edition of each.

| Topic | IEC 60204-1 | NFPA 79 |
| --- | --- | --- |
| Control circuit voltage | AC control voltage up to 277 V at 50 Hz is allowed | AC control voltage limited to 120 V |
| Control circuit grounding | Either grounded or isolated, with earth-fault protection measures | Grounded control circuits are the norm |
| Conductor colours | Black power, red AC control, blue DC control, orange excepted circuits | Similar for power and control; yellow for interlock voltage from external source |
| Enclosure rating | IP code (IEC 60529) | NEMA type |
| Stop categories | Categories 0, 1, 2 | Categories 0, 1, 2 |
| Short-circuit rating | Must be marked | Must be marked |

Equipment built for global markets often needs to satisfy both standards, which affects control voltage choice, device listings, and marking.

### Common Pitfalls

- Implementing emergency stop only through standard PLC inputs and outputs without a safety-rated chain.
- Using touch-screen buttons as emergency stop devices.
- Allowing a reset of the emergency stop, or supply restoration, to restart the machine automatically.
- Storing run commands in retentive memory.
- Using a non-PELV 24 V DC supply or leaving the PELV reference unearthed.
- Placing switching contacts on the earthed side of a load, so an earth fault can energise it.
- Omitting short-circuit current rating marking or exceeding the supply's prospective fault current.
- Mixing conductor colours, or forgetting the orange identification of excepted circuits.
- Leaving protective bonding discontinuous across painted mounting plates or hinged doors.
- Applying voltage withstand tests without disconnecting sensitive electronics.
- Providing incomplete documentation, especially missing I/O lists and program versions.

**Conclusion**

IEC 60204-1 gives machine builders a consistent, auditable basis for designing the electrical equipment around a PLC. It sets rules for isolation, shock protection, control circuit behaviour, operator devices, wiring, marking, documentation, and verification. PLC programmers must also understand its requirements on fresh-start behaviour, mode handling, stop categories, and emergency functions, and keep safety-related functions in separately assessed safety-rated devices designed to ISO 13849-1 or IEC 62061. Because editions, amendments, and national adoptions change, always work from the exact edition named in the project requirements.

**Related Topics**

- ISO 13849-1 performance levels and safety-related control system design
- IEC 62061 SIL-based safety function design
- ISO 13850 emergency stop principles
- IEC 61131-2 PLC hardware requirements and tests
- IEC 61800-5-2 drive safety functions (STO, SS1, SS2)
- ISO 12100 risk assessment for machinery
- IEC 61439 low-voltage switchgear and controlgear assemblies
- IEC 60947 low-voltage switching device families
- IEC 60529 IP code selection for enclosures
- NFPA 79 and UL 508A for North American panels
- IEC 61000-6 series EMC requirements
- IEC 81346 reference designation and IEC 61082 documentation practice
- EU Machinery Directive 2006/42/EC and Machinery Regulation (EU) 2023/1230 conformity routes